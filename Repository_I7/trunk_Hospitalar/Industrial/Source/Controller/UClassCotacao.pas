unit UClassCotacao;

interface

uses UClassGlobal, UDMCotacao, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TCotacao = Class
  Protected
    FCtcId: Integer;
    FCtcData: TDate;
    FCtcValor: Currency;

  Published
    property CtcId: Integer read FCtcId write FCtcId;
    property CtcData: TDate read FCtcData write FCtcData;
    property CtcValor: Currency read FCtcValor write FCtcValor;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosCotacao(pCotacao: Integer; pData: TDate): TCotacao;
  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa;

procedure AbrirQueryLista;
begin
  DMCotacao.fdqryLISTA_COTACAO.Close;
  DMCotacao.fdqryLISTA_COTACAO.Open();
end;

procedure FecharQueryLista;
begin
  DMCotacao.fdqryLISTA_COTACAO.Close;
  if (DMCotacao.fdtrnsCotacao.Active) then
    DMCotacao.fdtrnsCotacao.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMCotacao.fdqryLISTA_COTACAO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMCotacao.fdqryLISTA_COTACAO);
  DMCotacao.fdqryLISTA_COTACAO.SQL.Clear;
  DMCotacao.fdqryLISTA_COTACAO.SQL.Add(SqlPadrao);
  DMCotacao.fdqryLISTA_COTACAO.SQL.Add(' where ( tb_cotacao.ctc_id > 0 )');
  if (pValor <> EmptyStr) then
    DMCotacao.fdqryLISTA_COTACAO.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMCotacao.fdqryLISTA_COTACAO.SQL.Add(' order by tb_cotacao.ctc_data desc, tb_cotacao.ctc_id desc');
  DMCotacao.fdqryLISTA_COTACAO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMCotacao.fdqryTB_COTACAO.Close;
  DMCotacao.fdqryTB_COTACAO.ParamByName('ctc_id').AsInteger := pAbertura.pInteger01;
  DMCotacao.fdqryTB_COTACAO.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vCotacao, vDescCotacao: string; // Variavel para armazenar ID e Nome para Auditoria
  vId: Integer;
begin
  vId := DMCotacao.fdqryTB_COTACAOCTC_ID.AsInteger;
  if (Botao = 'CON') then
  begin
    vCotacao := DMCotacao.fdqryTB_COTACAOCTC_ID.AsString;
    vDescCotacao := DMCotacao.fdqryTB_COTACAOCTC_DATA.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMCotacao.fdqryTB_COTACAO.State in [dsEdit, dsInsert]) then
        DMCotacao.fdqryTB_COTACAO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      DMCotacao.fdqryTB_COTACAO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMCotacao.fdqryTB_COTACAO;
      UClassAuditoria.AuditarQuery('TB_COTACAO', 'COTACAO', vCotacao, vDescCotacao, Acao, getNow, QryAnterior, QryNovo, DMCotacao.fdtrnsCotacao, TGlobal.GetInstance.UsuId);
    end;
    if (DMCotacao.fdtrnsCotacao.Active) then
      DMCotacao.fdtrnsCotacao.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMCotacao.fdqryTB_COTACAO.State in [dsEdit]) then
      DMCotacao.fdqryTB_COTACAO.Cancel;
    if (DMCotacao.fdtrnsCotacao.Active) then
      DMCotacao.fdtrnsCotacao.Rollback;
    if (Acao = 'I') then
      TGlobal.GetInstance.DeletarID('TB_COTACAO', vId, False);
  end;
  DMCotacao.fdqryTB_COTACAO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMCotacao.fdtrnsCotacao.StartTransaction;
  DMCotacao.fdqryTB_COTACAO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMCotacao.fdqryTB_COTACAO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMCotacao.fdqryTB_COTACAOCTC_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_COTACAO', False);

    // 4 - Preecher os campos chave
    DMCotacao.fdqryTB_COTACAOCTC_VALOR.AsCurrency := 0;
    DMCotacao.fdqryTB_COTACAOCTC_DATA.AsDateTime := getDate;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMCotacao.fdtrnsCotacao;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMCotacao.fdqryTB_COTACAO.SQL.Text;
    QryAnterior.ParamByName('ctc_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMCotacao.fdqryTB_COTACAO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaDadosCotacao(pCotacao: Integer; pData: TDate): TCotacao;
var
  Query: TFDQuery;
  vCotacao: TCotacao;
begin
  vCotacao := TCotacao.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCotacao.fdtrnsCotacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select first 1          ');
    Query.SQL.Add('    tb_cotacao.ctc_id,   ');
    Query.SQL.Add('    tb_cotacao.ctc_data, ');
    Query.SQL.Add('    tb_cotacao.ctc_valor ');
    Query.SQL.Add('from tb_cotacao          ');
    Query.SQL.Add('where                    ');
    if (pCotacao > 0) then
    begin
      Query.SQL.Add('   (tb_cotacao.ctc_id = :ctc_id)  ');
      Query.ParamByName('ctc_id').AsInteger := pCotacao;
    end
    else
    if (pData > 0) then
    begin
      Query.SQL.Add('   (tb_cotacao.ctc_data <= :ctc_data) ');
      Query.ParamByName('ctc_data').AsDate := pData;
    end;
    Query.SQL.Add('   order by tb_cotacao.ctc_data desc, tb_cotacao.ctc_id desc ');
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vCotacao.CtcId := Query.FieldByName('ctc_id').AsInteger;
      vCotacao.CtcData := Query.FieldByName('ctc_data').AsDateTime;
      vCotacao.CtcValor := Query.FieldByName('ctc_valor').AsCurrency;
    end
    else
      vCotacao.CtcId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vCotacao;
end;

end.
