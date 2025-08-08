unit UClassTipoApto;

interface

uses UClassGlobal, UDMTipoApto, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TTipoApto = Class
  Protected
    FPTipoId: Integer;
    FPTipoDesc: string;
    FPTipoAbrev: string;

  Published
    property PTipoId : Integer read FPTipoId write FPTipoId;
    property PTipoDesc : string read FPTipoDesc write FPTipoDesc;
    property PTipoAbrev : string read FPTipoAbrev write FPTipoAbrev;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosTipoApto(pTipo: Integer): TTipoApto;
  function RetornarQueryPesquisa(): TFDQuery;
  procedure FecharQueryPesquisa;


  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria;

procedure AbrirQueryLista;
begin
  DMTipoApto.fdqryLISTA_TIPO_APTO.Close;
  DMTipoApto.fdqryLISTA_TIPO_APTO.ParamByName('tap_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMTipoApto.fdqryLISTA_TIPO_APTO.Open();
end;

procedure FecharQueryLista;
begin
  DMTipoApto.fdqryLISTA_TIPO_APTO.Close;
  if (DMTipoApto.fdtrnsTipoApartamento.Active) then
    DMTipoApto.fdtrnsTipoApartamento.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMTipoApto.fdqryLISTA_TIPO_APTO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMTipoApto.fdqryLISTA_TIPO_APTO);
  DMTipoApto.fdqryLISTA_TIPO_APTO.SQL.Clear;
  DMTipoApto.fdqryLISTA_TIPO_APTO.SQL.Add(SqlPadrao);
  DMTipoApto.fdqryLISTA_TIPO_APTO.SQL.Add(' where ( tb_tipo_ap.tap_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMTipoApto.fdqryLISTA_TIPO_APTO.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMTipoApto.fdqryLISTA_TIPO_APTO.SQL.Add(' order by tb_tipo_ap.tap_descricao');
  DMTipoApto.fdqryLISTA_TIPO_APTO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMTipoApto.fdqryTB_TIPO_APTO.Close;
  DMTipoApto.fdqryTB_TIPO_APTO.ParamByName('tap_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMTipoApto.fdqryTB_TIPO_APTO.ParamByName('tap_id').AsInteger := pAbertura.pInteger01;
  DMTipoApto.fdqryTB_TIPO_APTO.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vTapID, vTapNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vTapID := DMTipoApto.fdqryTB_TIPO_APTOTAP_ID.AsString;
    vTapNome := DMTipoApto.fdqryTB_TIPO_APTOTAP_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMTipoApto.fdqryTB_TIPO_APTO.State in [dsEdit, dsInsert]) then
        DMTipoApto.fdqryTB_TIPO_APTO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      DMTipoApto.fdqryTB_TIPO_APTO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMTipoApto.fdqryTB_TIPO_APTO;
      UClassAuditoria.AuditarQuery('TB_TIPO_AP', 'TIPO APARTAMENTO', vTapID, vTapNome, Acao, getNow, QryAnterior, QryNovo, DMTipoApto.fdtrnsTipoApartamento, TGlobal.GetInstance.UsuId);
    end;
    if (DMTipoApto.fdtrnsTipoApartamento.Active) then
      DMTipoApto.fdtrnsTipoApartamento.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMTipoApto.fdqryTB_TIPO_APTO.State in [dsEdit]) then
      DMTipoApto.fdqryTB_TIPO_APTO.Cancel;
    if (DMTipoApto.fdtrnsTipoApartamento.Active) then
      DMTipoApto.fdtrnsTipoApartamento.Rollback;
  end;
  DMTipoApto.fdqryTB_TIPO_APTO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMTipoApto.fdtrnsTipoApartamento.StartTransaction;
  DMTipoApto.fdqryTB_TIPO_APTO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMTipoApto.fdqryTB_TIPO_APTO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMTipoApto.fdqryTB_TIPO_APTOTAP_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMTipoApto.fdqryTB_TIPO_APTOTAP_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_TIPO_AP');

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMTipoApto.fdtrnsTipoApartamento;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMTipoApto.fdqryTB_TIPO_APTO.SQL.Text;
    QryAnterior.ParamByName('tap_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('tap_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMTipoApto.fdqryTB_TIPO_APTO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaDadosTipoApto(pTipo: Integer): TTipoApto;
var
  Query: TFDQuery;
  vTipoAp: TTipoApto;
begin
  vTipoAp := TTipoApto.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMTipoApto.fdtrnsTipoApartamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('    tb_tipo_ap.tap_id,                                    ');
    Query.SQL.Add('    tb_tipo_ap.tap_descricao,                             ');
    Query.SQL.Add('    tb_tipo_ap.tap_abrev                                  ');
    Query.SQL.Add('from tb_tipo_ap                                           ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('      (tb_tipo_ap.tap_empresa  = :tap_empresa)            ');
    Query.SQL.Add('   and (tb_tipo_ap.tap_id = :tap_id)                      ');
    Query.ParamByName('tap_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('tap_id').AsInteger      := pTipo;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vTipoAp.PTipoId    := Query.FieldByName('tap_id').AsInteger;
      vTipoAp.PTipoDesc  := Query.FieldByName('tap_descricao').AsString;
      vTipoAp.PTipoAbrev := Query.FieldByName('tap_abrev').AsString;
    end
    else
      vTipoAp.PTipoId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vTipoAp;
end;

function RetornarQueryPesquisa(): TFDQuery;
begin
  DMTipoApto.fdqryPESQUISA_TIPO_APTO.ParamByName('tap_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMTipoApto.fdqryPESQUISA_TIPO_APTO;
end;

procedure FecharQueryPesquisa;
begin
  DMTipoApto.fdqryPESQUISA_TIPO_APTO.Close;
  if (DMTipoApto.fdtrnsTipoApartamento.Active) then
    DMTipoApto.fdtrnsTipoApartamento.Commit;
end;

end.
