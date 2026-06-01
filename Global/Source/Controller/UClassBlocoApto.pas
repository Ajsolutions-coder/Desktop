unit UClassBlocoApto;

interface

uses UClassGlobal, UDMBlocoApto, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TBlocoApto = Class
  Protected
    FBApBloco: Integer;
    FBApDescricao: string;

  Published
    property BApBloco : Integer read FBApBloco write FBApBloco;
    property BApDescricao : string read FBApDescricao write FBApDescricao;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosBlocoApto(pBloco: Integer): TBlocoApto;

  procedure AbrirQueryPesquisa;
  procedure FecharQueryPesquisa;

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa, UClassExportarCadastro;

procedure AbrirQueryLista;
begin
  DMBlocoApto.fdqryLISTA_BLOCO_APTO.Close;
  DMBlocoApto.fdqryLISTA_BLOCO_APTO.ParamByName('bap_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBlocoApto.fdqryLISTA_BLOCO_APTO.Open();
end;

procedure FecharQueryLista;
begin
  DMBlocoApto.fdqryLISTA_BLOCO_APTO.Close;
  if (DMBlocoApto.fdtrnsBlocoApto.Active) then
    DMBlocoApto.fdtrnsBlocoApto.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMBlocoApto.fdqryLISTA_BLOCO_APTO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMBlocoApto.fdqryLISTA_BLOCO_APTO);
  DMBlocoApto.fdqryLISTA_BLOCO_APTO.SQL.Clear;
  DMBlocoApto.fdqryLISTA_BLOCO_APTO.SQL.Add(SqlPadrao);
  DMBlocoApto.fdqryLISTA_BLOCO_APTO.SQL.Add(' where ( tb_bloco_apto.bap_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMBlocoApto.fdqryLISTA_BLOCO_APTO.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMBlocoApto.fdqryLISTA_BLOCO_APTO.SQL.Add(' order by tb_bloco_apto.bap_bloco desc');
  DMBlocoApto.fdqryLISTA_BLOCO_APTO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMBlocoApto.fdqryTB_BLOCO_APTO.Close;
  DMBlocoApto.fdqryTB_BLOCO_APTO.ParamByName('bap_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBlocoApto.fdqryTB_BLOCO_APTO.ParamByName('bap_bloco').AsInteger := pAbertura.pInteger01;
  DMBlocoApto.fdqryTB_BLOCO_APTO.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vBlocoID, vBlocoNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vBlocoID := DMBlocoApto.fdqryTB_BLOCO_APTOBAP_BLOCO.AsString;
    vBlocoNome := DMBlocoApto.fdqryTB_BLOCO_APTOBAP_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMBlocoApto.fdqryTB_BLOCO_APTO.State in [dsEdit, dsInsert]) then
        DMBlocoApto.fdqryTB_BLOCO_APTO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMBlocoApto.fdqryTB_BLOCO_APTO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMBlocoApto.fdqryTB_BLOCO_APTO;
      UClassAuditoria.AuditarQuery('TB_BLOCO_APTO', 'BLOCOS DE APARTAMENTOS', vBlocoID, vBlocoNome, Acao, getNow, QryAnterior, QryNovo, DMBlocoApto.fdtrnsBlocoApto, TGlobal.GetInstance.UsuId);
    end;
    if (DMBlocoApto.fdtrnsBlocoApto.Active) then
      DMBlocoApto.fdtrnsBlocoApto.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMBlocoApto.fdqryTB_BLOCO_APTO.State in [dsEdit]) then
      DMBlocoApto.fdqryTB_BLOCO_APTO.Cancel;
    if (DMBlocoApto.fdtrnsBlocoApto.Active) then
      DMBlocoApto.fdtrnsBlocoApto.Rollback;
  end;
  DMBlocoApto.fdqryTB_BLOCO_APTO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMBlocoApto.fdtrnsBlocoApto.StartTransaction;
  DMBlocoApto.fdqryTB_BLOCO_APTO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMBlocoApto.fdqryTB_BLOCO_APTO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMBlocoApto.fdqryTB_BLOCO_APTOBAP_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMBlocoApto.fdqryTB_BLOCO_APTOBAP_BLOCO.AsInteger := TGlobal.GetInstance.proximoID('TB_BLOCO_APTO');

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMBlocoApto.fdtrnsBlocoApto;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMBlocoApto.fdqryTB_BLOCO_APTO.SQL.Text;
    QryAnterior.ParamByName('bap_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('bap_bloco').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMBlocoApto.fdqryTB_BLOCO_APTO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaDadosBlocoApto(pBloco: Integer): TBlocoApto;
var
  Query: TFDQuery;
  vBloco: TBlocoApto;
begin
  vBloco := TBlocoApto.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBlocoApto.fdtrnsBlocoApto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('    tb_bloco_apto.bap_bloco,                              ');
    Query.SQL.Add('    tb_bloco_apto.bap_descricao                           ');
    Query.SQL.Add('from tb_bloco_apto                                        ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('      (tb_bloco_apto.bap_empresa  = :bap_empresa)         ');
    Query.SQL.Add('   and (tb_bloco_apto.bap_bloco = :bap_bloco)             ');
    Query.ParamByName('bap_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bap_bloco').AsInteger   := pBloco;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vBloco.BApBloco := Query.FieldByName('bap_bloco').AsInteger;
      vBloco.BApDescricao := Query.FieldByName('bap_descricao').AsString;
    end
    else
      vBloco.BApBloco := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vBloco;
end;

procedure AbrirQueryPesquisa;
begin
  DMBlocoApto.fdqryPESQUISAR_BLOCO.Close;

  DMBlocoApto.fdqryPESQUISAR_BLOCO.Open();
end;

procedure FecharQueryPesquisa;
begin
  DMBlocoApto.fdqryPESQUISAR_BLOCO.Close;
end;



end.
