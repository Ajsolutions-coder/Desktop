unit UClassProgramasRadio;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
TProgramasRadio = Class
  Protected
    FPrgEmpresa      : Integer;
    FPrglId          : Integer;
    FPrgDescricao    : String;
  Published
    property PrgEmpresa     : integer  read FPrgEmpresa      write FPrgEmpresa;
    property PrglId         : integer  read FPrglId          write FPrglId;
    property PrgDescricao   : String   read FPrgDescricao    write FPrgDescricao;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaQueryPesquisa : TFDQuery;
  procedure FecharQueryPesquisa;
  function RetornarDadosPrograma(pId: Integer): TProgramasRadio;

  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UDMProgramasRadio;

procedure AbrirQueryLista;
begin
  DMProgramasRadio.fdqryLISTA_PROGRAMAS_RADIO.Close();
  DMProgramasRadio.fdqryLISTA_PROGRAMAS_RADIO.ParamByName('grr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProgramasRadio.fdqryLISTA_PROGRAMAS_RADIO.Open();
end;

procedure FecharQueryLista;
begin
  DMProgramasRadio.fdqryLISTA_PROGRAMAS_RADIO.Close;
  if (DMProgramasRadio.fdtrnsProgamasRadio.Active) then
    DMProgramasRadio.fdtrnsProgamasRadio.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMProgramasRadio.fdqryLISTA_PROGRAMAS_RADIO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMProgramasRadio.fdqryLISTA_PROGRAMAS_RADIO);
  DMProgramasRadio.fdqryLISTA_PROGRAMAS_RADIO.SQL.Clear;
  DMProgramasRadio.fdqryLISTA_PROGRAMAS_RADIO.SQL.Add(SqlPadrao);

  DMProgramasRadio.fdqryLISTA_PROGRAMAS_RADIO.SQL.Add(' where (tb_grade_radio.grr_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMProgramasRadio.fdqryLISTA_PROGRAMAS_RADIO.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMProgramasRadio.fdqryLISTA_PROGRAMAS_RADIO.SQL.Add(' order by tb_grade_radio.grr_id');
  DMProgramasRadio.fdqryLISTA_PROGRAMAS_RADIO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMProgramasRadio.fdqryTB_PROGRAMAS_RADIO.Close;
  DMProgramasRadio.fdqryTB_PROGRAMAS_RADIO.ParamByName('grr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProgramasRadio.fdqryTB_PROGRAMAS_RADIO.ParamByName('grr_id').AsInteger := pAbertura.pInteger01;
  DMProgramasRadio.fdqryTB_PROGRAMAS_RADIO.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vGrupoID, vGrupoNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vGrupoID := DMProgramasRadio.fdqryTB_PROGRAMAS_RADIOGRR_ID.AsString;
    vGrupoNome := DMProgramasRadio.fdqryTB_PROGRAMAS_RADIOGRR_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMProgramasRadio.fdqryTB_PROGRAMAS_RADIO.State in [dsEdit, dsInsert]) then
        DMProgramasRadio.fdqryTB_PROGRAMAS_RADIO.Post;
    end
    else
    if (Acao = 'E') then
      DMProgramasRadio.fdqryTB_PROGRAMAS_RADIO.Delete;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMProgramasRadio.fdqryTB_PROGRAMAS_RADIO;
      UClassAuditoria.AuditarQuery('TB_GRADE_RADIO',
                                   'PROGRAMAS DA RÁDIO',
                                   vGrupoID,
                                   vGrupoNome,
                                   Acao,
                                   getNow,
                                   QryAnterior,
                                   QryNovo,
                                   DMProgramasRadio.fdtrnsProgamasRadio,
                                   TGlobal.GetInstance.UsuId);
    end;
    if (DMProgramasRadio.fdtrnsProgamasRadio.Active) then
      DMProgramasRadio.fdtrnsProgamasRadio.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMProgramasRadio.fdqryTB_PROGRAMAS_RADIO.State in [dsEdit, dsInsert]) then
      DMProgramasRadio.fdqryTB_PROGRAMAS_RADIO.Cancel;
    if (DMProgramasRadio.fdtrnsProgamasRadio.Active) then
      DMProgramasRadio.fdtrnsProgamasRadio.Rollback;
  end;
  DMProgramasRadio.fdqryTB_PROGRAMAS_RADIO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMProgramasRadio.fdtrnsProgamasRadio.StartTransaction;
  DMProgramasRadio.fdqryTB_PROGRAMAS_RADIO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMProgramasRadio.fdqryTB_PROGRAMAS_RADIO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMProgramasRadio.fdqryTB_PROGRAMAS_RADIOGRR_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMProgramasRadio.fdqryTB_PROGRAMAS_RADIOGRR_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_GRADE_RADIO');
    DMProgramasRadio.fdqryTB_PROGRAMAS_RADIOGRR_STATUS.AsString := 'A';

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMProgramasRadio.fdqryTB_PROGRAMAS_RADIO.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMProgramasRadio.fdtrnsProgamasRadio;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMProgramasRadio.fdqryTB_PROGRAMAS_RADIO.SQL.Text;
    QryAnterior.ParamByName('grr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('grr_id').AsInteger := pAbertura.pInteger01;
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
  DMProgramasRadio.fdqryPESQUISA_PROGRAMAS.ParamByName('grr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMProgramasRadio.fdqryPESQUISA_PROGRAMAS;
end;

procedure FecharQueryPesquisa;
begin
  DMProgramasRadio.fdqryPESQUISA_PROGRAMAS.Close;
end;

function RetornarDadosPrograma(pId: Integer): TProgramasRadio;
var
  Query: TFDQuery;
  vProgramas: TProgramasRadio;
begin
  vProgramas := TProgramasRadio.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.SQL.Text := ' select tb_grade_radio.*                            ' +
                      ' from tb_grade_radio                                ' +
                      ' where                                              ' +
                      '    (                                               ' +
                      '       (tb_grade_radio.grr_empresa = :grr_empresa)  ' +
                      '    and                                             ' +
                      '       (tb_grade_radio.grr_id = :grr_id)            ' +
                      '    )                                               ';
    Query.ParamByName('grr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('grr_id').AsInteger := pId;
    Query.Open;
    Query.First;
    if (Query.RecordCount > 0) then
    begin
      vProgramas.PrglId       := Query.FieldByName('grr_id').AsInteger;
      vProgramas.PrgDescricao := Trim(Query.FieldByName('grr_descricao').AsString);
    end
    else
      vProgramas.PrglId := 0;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vProgramas;
end;

end.
