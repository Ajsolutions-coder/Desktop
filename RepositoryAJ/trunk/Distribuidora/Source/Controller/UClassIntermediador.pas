unit UClassIntermediador;

interface

uses UClassGlobal, UDMIntermediador, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TIntermediador = Class
  Protected
    FInterId: Integer;
    FInterStatus: string;
    FInterCNPJ: string;
    FInterRazao: string;

  Published
    property InterId : Integer read FInterId write FInterId;
    property InterStatus : string read FInterStatus write FInterStatus;
    property InterCNPJ : string read FInterCNPJ write FInterCNPJ;
    property InterRazao : string read FInterRazao write FInterRazao;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosIntermediador(pId: Integer): TIntermediador;
  function RetornarCodigoIntermediador(pCNPJ, pNome: string): integer;
  function ProximoIdIntermediador(): Integer;

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria;

procedure AbrirQueryLista;
begin
  DMIntermediador.fdqryLISTA_INTERMEDIADOR.Close;
  //DMIntermediador.fdqryLISTA_INTERMEDIADOR.ParamByName('int_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMIntermediador.fdqryLISTA_INTERMEDIADOR.Open();
end;

procedure FecharQueryLista;
begin
  DMIntermediador.fdqryLISTA_INTERMEDIADOR.Close;
  if (DMIntermediador.fdtrnsIntermediador.Active) then
    DMIntermediador.fdtrnsIntermediador.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMIntermediador.fdqryLISTA_INTERMEDIADOR.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMIntermediador.fdqryLISTA_INTERMEDIADOR);
  DMIntermediador.fdqryLISTA_INTERMEDIADOR.SQL.Clear;
  DMIntermediador.fdqryLISTA_INTERMEDIADOR.SQL.Add(SqlPadrao);
  DMIntermediador.fdqryLISTA_INTERMEDIADOR.SQL.Add(' where ( tb_intermediador.int_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMIntermediador.fdqryLISTA_INTERMEDIADOR.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMIntermediador.fdqryLISTA_INTERMEDIADOR.SQL.Add(' order by tb_intermediador.int_razao_social');
  DMIntermediador.fdqryLISTA_INTERMEDIADOR.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMIntermediador.fdqryTB_INTERMEDIADOR.Close;
//  DMIntermediador.fdqryTB_INTERMEDIADOR.ParamByName('int_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMIntermediador.fdqryTB_INTERMEDIADOR.ParamByName('int_id').AsInteger := pAbertura.pInteger01;
  DMIntermediador.fdqryTB_INTERMEDIADOR.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vIntID, vIntNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vIntID := DMIntermediador.fdqryTB_INTERMEDIADORINT_ID.AsString;
    vIntNome := DMIntermediador.fdqryTB_INTERMEDIADORINT_RAZAO_SOCIAL.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMIntermediador.fdqryTB_INTERMEDIADOR.State in [dsEdit, dsInsert]) then
        DMIntermediador.fdqryTB_INTERMEDIADOR.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      DMIntermediador.fdqryTB_INTERMEDIADOR.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMIntermediador.fdqryTB_INTERMEDIADOR;
      UClassAuditoria.AuditarQuery('TB_INTERMEDIADOR',
                                   'INTERMEDIADOR',
                                   vIntID,
                                   vIntNome,
                                   Acao,
                                   getNow,
                                   QryAnterior,
                                   QryNovo,
                                   DMIntermediador.fdtrnsIntermediador,
                                   TGlobal.GetInstance.UsuId);
    end;
    if (DMIntermediador.fdtrnsIntermediador.Active) then
      DMIntermediador.fdtrnsIntermediador.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMIntermediador.fdqryTB_INTERMEDIADOR.State in [dsEdit]) then
      DMIntermediador.fdqryTB_INTERMEDIADOR.Cancel;
    if (DMIntermediador.fdtrnsIntermediador.Active) then
      DMIntermediador.fdtrnsIntermediador.Rollback;
  end;
  DMIntermediador.fdqryTB_INTERMEDIADOR.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMIntermediador.fdtrnsIntermediador.StartTransaction;
  DMIntermediador.fdqryTB_INTERMEDIADOR.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMIntermediador.fdqryTB_INTERMEDIADOR.Insert;

    // 3 - Buscar o ultimo sequencial
    DMIntermediador.fdqryTB_INTERMEDIADORINT_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMIntermediador.fdqryTB_INTERMEDIADORINT_ID.AsInteger := UClassIntermediador.ProximoIdIntermediador;
    DMIntermediador.fdqryTB_INTERMEDIADORINT_STATUS.AsString := 'A';

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMIntermediador.fdtrnsIntermediador;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMIntermediador.fdqryTB_INTERMEDIADOR.SQL.Text;
    //QryAnterior.ParamByName('int_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('int_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMIntermediador.fdqryTB_INTERMEDIADOR.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaDadosIntermediador(pId: Integer): TIntermediador;
var
  Query: TFDQuery;
  vIntermediador: TIntermediador;
begin
  vIntermediador := TIntermediador.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMIntermediador.fdtrnsIntermediador;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                  ');
    Query.SQL.Add('    tb_intermediador.int_status,                         ');
    Query.SQL.Add('    tb_intermediador.int_id,                             ');
    Query.SQL.Add('    tb_intermediador.int_cnpj_cpf,                       ');
    Query.SQL.Add('    tb_intermediador.int_razao_social                    ');
    Query.SQL.Add('from tb_intermediador                                    ');
    Query.SQL.Add('where                                                    ');
//    Query.SQL.Add('    (tb_intermediador.int_empresa  = :ap_empresa)        ');
//    Query.SQL.Add('  and                                                    ');
    Query.SQL.Add('    (tb_intermediador.int_id = :ap_id)                   ');
//    Query.ParamByName('ap_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ap_id').AsInteger      := pId;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vIntermediador.InterId := Query.FieldByName('int_id').AsInteger;
      vIntermediador.InterStatus := Query.FieldByName('int_status').AsString;
      vIntermediador.InterCNPJ := Query.FieldByName('int_cnpj_cpf').AsString;
      vIntermediador.InterRazao := Query.FieldByName('int_razao_social').AsString;
    end
    else
      vIntermediador.InterId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vIntermediador;
end;

function ProximoIdIntermediador(): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMIntermediador.fdtrnsIntermediador;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_intermediador.int_id), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_intermediador                                           ');
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

function RetornarCodigoIntermediador(pCNPJ, pNome: string): integer;
var
  Query: TFDQuery;
  vIntermediador: TIntermediador;
  pParametro: TParametro;
begin
  Result := 0;
  if not(Trim(pCNPJ) = EmptyStr) then
  begin
    vIntermediador := TIntermediador.Create;
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMIntermediador.fdtrnsIntermediador;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' select                                                  ');
      Query.SQL.Add('    tb_intermediador.int_id                              ');
      Query.SQL.Add('from tb_intermediador                                    ');
      Query.SQL.Add('where                                                    ');
      Query.SQL.Add('    (tb_intermediador.int_empresa = :int_empresa)        ');
      Query.SQL.Add('    and                                                  ');
      Query.SQL.Add('    (tb_intermediador.int_cnpj_cpf = :int_cnpj_cpf)      ');
      Query.ParamByName('int_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('int_cnpj_cpf').AsString := pCNPJ;
      Query.Open;
      if (Query.RecordCount > 0) then
        Result := Query.FieldByName('int_id').AsInteger
      else
      begin
        pParametro.pInteger01 := 0;
        UClassIntermediador.IniciarCadastro('I', pParametro);
          Result := DMIntermediador.fdqryTB_INTERMEDIADORINT_ID.AsInteger;
          DMIntermediador.fdqryTB_INTERMEDIADORINT_CNPJ_CPF.AsString := pCNPJ;
          DMIntermediador.fdqryTB_INTERMEDIADORINT_RAZAO_SOCIAL.AsString := pNome;
        UClassIntermediador.FinalizarCadastro('CON', 'I');
      end;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
  end;
end;

end.
