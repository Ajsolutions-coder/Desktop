unit UClassOcorrencia;

interface

uses UClassGlobal, System.SysUtils, FireDAC.Comp.Client, db;
Type
  TOcorrencia = Class
  Protected
    FOcoId        : Integer;
    FOcoDescricao : string;
    FOcoTipo      : string;
    FOcoFator     : string;
    FOcoValor     : Currency;
    FOcoStatus    : string;
    FOcoRepetirAnual  : string;
    FOcoTodos_Col     : string;
    FOcoJaneiro       : string;
    FOcoFevereiro     : string;
    FOcoMarco         : string;
    FOcoAbril         : string;
    FOcoMaio          : string;
    FOcoJunho         : string;
    FOcoJulho         : string;
    FOcoAgosto        : string;
    FOcoSetembro      : string;
    FOcoOutubro       : string;
    FOcoNovembro      : string;
    FOcoDezembro      : string;

  Published
    property OcoId        : Integer  read FOcoId                    write FOcoId        ;
    property OcoDescricao : string   read FOcoDescricao             write FOcoDescricao ;
    property OcoTipo      : string   read FOcoTipo                  write FOcoTipo      ;
    property OcoFator     : string   read FOcoFator                 write FOcoFator     ;
    property OcoValor     : Currency read FOcoValor                 write FOcoValor     ;
    property OcoStatus    : string   read FOcoStatus                write FOcoStatus    ;
    property OcoRepetirAnual  : string   read FOcoRepetirAnual         write FOcoRepetirAnual;
    property OcoTodos_Col     : string   read FOcoTodos_Col             write FOcoTodos_Col    ;
    property OcoJaneiro       : string   read FOcoJaneiro               write FOcoJaneiro      ;
    property OcoFevereiro     : string   read FOcoFevereiro             write FOcoFevereiro    ;
    property OcoMarco         : string   read FOcoMarco                 write FOcoMarco        ;
    property OcoAbril         : string   read FOcoAbril                 write FOcoAbril        ;
    property OcoMaio          : string   read FOcoMaio                  write FOcoMaio         ;
    property OcoJunho         : string   read FOcoJunho                 write FOcoJunho        ;
    property OcoJulho         : string   read FOcoJulho                 write FOcoJulho        ;
    property OcoAgosto        : string   read FOcoAgosto                write FOcoAgosto       ;
    property OcoSetembro      : string   read FOcoSetembro              write FOcoSetembro     ;
    property OcoOutubro       : string   read FOcoOutubro               write FOcoOutubro      ;
    property OcoNovembro      : string   read FOcoNovembro              write FOcoNovembro     ;
    property OcoDezembro      : string   read FOcoDezembro              write FOcoDezembro     ;
  End;

procedure AbrirQueryLista();
procedure FecharQueryLista();
procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
procedure FinalizarCadastro(Botao, Acao: string);
procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
function RetornarDadosOcorrencia(pOcorrencia: integer): TOcorrencia;
function RetornaQueryPesquisa : TFDQuery;
procedure FecharQueryPesquisa();
procedure MarcarMeses(pMarcar: string);

implementation

uses UDMBase, UClassAuditoria, UDMOcorrencia;

var
  QryAnterior, QryNovo: TFDQuery;


procedure AbrirQueryLista;
begin
  DMOcorrencia.fdqryLISTA_OCORRENCIA.Close;
  DMOcorrencia.fdqryLISTA_OCORRENCIA.ParamByName('oco_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOcorrencia.fdqryLISTA_OCORRENCIA.Open();
end;

procedure FecharQueryLista;
begin
  DMOcorrencia.fdqryLISTA_OCORRENCIA.Close;
  if (DMOcorrencia.fdtrnsOcorrencia.Active) then
    DMOcorrencia.fdtrnsOcorrencia.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMOcorrencia.fdqryTB_OCORRENCIA.Close;
  DMOcorrencia.fdqryTB_OCORRENCIA.ParamByName('oco_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOcorrencia.fdqryTB_OCORRENCIA.ParamByName('oco_id').AsInteger := pAbertura.pInteger01;
  DMOcorrencia.fdqryTB_OCORRENCIA.Open;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMOcorrencia.fdtrnsOcorrencia.StartTransaction;
  DMOcorrencia.fdqryTB_OCORRENCIA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMOcorrencia.fdqryTB_OCORRENCIA.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMOcorrencia.fdqryTB_OCORRENCIAOCO_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMOcorrencia.fdqryTB_OCORRENCIAOCO_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_OCORRENCIA');
    // 4 - Preecher os campos chave
    DMOcorrencia.fdqryTB_OCORRENCIAOCO_STATUS.AsString := 'A';
    DMOcorrencia.fdqryTB_OCORRENCIAOCO_VALOR.AsInteger := 0;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMOcorrencia.fdtrnsOcorrencia;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMOcorrencia.fdqryTB_OCORRENCIA.SQL.Text;
    QryAnterior.ParamByName('oco_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('oco_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

     // 2 - Colocar o dataset em modo de edição
    DMOcorrencia.fdqryTB_OCORRENCIA.Edit;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vOcorrenciaID, vOcorrenciaNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vOcorrenciaID := DMOcorrencia.fdqryTB_OCORRENCIAOCO_ID.AsString;
    vOcorrenciaNome := DMOcorrencia.fdqryTB_OCORRENCIAOCO_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMOcorrencia.fdqryTB_OCORRENCIA.State in [dsEdit, dsInsert]) then
      begin
        // Gravar
        DMOcorrencia.fdqryTB_OCORRENCIA.Post;
      end;
    end
    else
    if (Acao = 'E') then
    begin
      DMOcorrencia.fdqryTB_OCORRENCIA.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMOcorrencia.fdqryTB_OCORRENCIA;
      UClassAuditoria.AuditarQuery('TB_OCORRENCIA', 'OCORRÊNCIA', vOcorrenciaID, vOcorrenciaNome, Acao, getNow, QryAnterior, QryNovo, DMOcorrencia.fdtrnsOcorrencia, TGlobal.GetInstance.UsuId);
    end;
    // Comitar
    if (DMOcorrencia.fdtrnsOcorrencia.Active) then
      DMOcorrencia.fdtrnsOcorrencia.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMOcorrencia.fdqryTB_OCORRENCIA.State in [dsEdit]) then
      DMOcorrencia.fdqryTB_OCORRENCIA.Cancel;
    if (DMOcorrencia.fdtrnsOcorrencia.Active) then
      DMOcorrencia.fdtrnsOcorrencia.Rollback;
  end;
  DMOcorrencia.fdqryTB_OCORRENCIA.Close;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMOcorrencia.fdqryLISTA_OCORRENCIA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMOcorrencia.fdqryLISTA_OCORRENCIA);
  DMOcorrencia.fdqryLISTA_OCORRENCIA.SQL.Clear;
  DMOcorrencia.fdqryLISTA_OCORRENCIA.SQL.Add(SqlPadrao);
  DMOcorrencia.fdqryLISTA_OCORRENCIA.SQL.Add(' where (tb_ocorrencia.oco_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMOcorrencia.fdqryLISTA_OCORRENCIA.SQL.Add(' and (UPPER('+ pCampo +') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+ pValor, pValor))+ '%')+')');
  DMOcorrencia.fdqryLISTA_OCORRENCIA.SQL.Add(' order by tb_ocorrencia.coc_id desc ');
  DMOcorrencia.fdqryLISTA_OCORRENCIA.Open();
end;

function RetornarDadosOcorrencia(pOcorrencia: integer): TOcorrencia;
var
  Query: TFDQuery;
  objOcorrencia: TOcorrencia;
begin
  objOcorrencia := TOcorrencia.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOcorrencia.fdtrnsOcorrencia;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('     tb_ocorrencia.oco_empresa,                           ');
    Query.SQL.Add('     tb_ocorrencia.oco_id,                                ');
    Query.SQL.Add('     tb_ocorrencia.oco_descricao,                         ');
    Query.SQL.Add('     tb_ocorrencia.oco_tipo,                              ');
    Query.SQL.Add('     tb_ocorrencia.oco_fator,                             ');
    Query.SQL.Add('     tb_ocorrencia.oco_valor,                             ');
    Query.SQL.Add('     tb_ocorrencia.oco_status,                            ');
    Query.SQL.Add('     tb_ocorrencia.oco_repetir_anual,                     ');
    Query.SQL.Add('     tb_ocorrencia.oco_todos_col,                         ');
    Query.SQL.Add('     tb_ocorrencia.oco_janeiro,                           ');
    Query.SQL.Add('     tb_ocorrencia.oco_fevereiro,                         ');
    Query.SQL.Add('     tb_ocorrencia.oco_marco,                             ');
    Query.SQL.Add('     tb_ocorrencia.oco_abril,                             ');
    Query.SQL.Add('     tb_ocorrencia.oco_maio,                              ');
    Query.SQL.Add('     tb_ocorrencia.oco_junho,                             ');
    Query.SQL.Add('     tb_ocorrencia.oco_julho,                             ');
    Query.SQL.Add('     tb_ocorrencia.oco_agosto,                            ');
    Query.SQL.Add('     tb_ocorrencia.oco_setembro,                          ');
    Query.SQL.Add('     tb_ocorrencia.oco_outubro,                           ');
    Query.SQL.Add('     tb_ocorrencia.oco_novembro,                          ');
    Query.SQL.Add('     tb_ocorrencia.oco_dezembro                           ');
    Query.SQL.Add(' from tb_ocorrencia                                       ');
    Query.SQL.Add(' where                                                    ');
    Query.SQL.Add('    (                                                     ');
    Query.SQL.Add('       (tb_ocorrencia.oco_empresa = :oco_empresa)         ');
    Query.SQL.Add('    and                                                   ');
    Query.SQL.Add('       (tb_ocorrencia.oco_id = :oco_id)                   ');
    Query.SQL.Add('    )                                                     ');

    Query.ParamByName('oco_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('oco_id').AsInteger := pOcorrencia;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      objOcorrencia.OcoId            :=   Query.FieldByName('oco_id').AsInteger;
      objOcorrencia.OcoDescricao     :=   Trim(Query.FieldByName('oco_descricao').AsString);
      objOcorrencia.OcoTipo          :=   Trim(Query.FieldByName('oco_tipo').AsString);
      objOcorrencia.OcoFator         :=   Trim(Query.FieldByName('oco_fator').AsString);
      objOcorrencia.OcoValor         :=   Query.FieldByName('oco_valor').AsCurrency;
      objOcorrencia.OcoStatus        :=   Trim(Query.FieldByName('oco_status').AsString);
      objOcorrencia.OcoRepetirAnual  :=   Trim(Query.FieldByName('oco_repetir_anual').AsString);
      objOcorrencia.OcoTodos_Col     :=   Trim(Query.FieldByName('oco_todos_col').AsString);
      objOcorrencia.OcoJaneiro       :=   Trim(Query.FieldByName('oco_janeiro').AsString);
      objOcorrencia.OcoFevereiro     :=   Trim(Query.FieldByName('oco_fevereiro').AsString);
      objOcorrencia.OcoMarco         :=   Trim(Query.FieldByName('oco_marco').AsString);
      objOcorrencia.OcoAbril         :=   Trim(Query.FieldByName('oco_abril').AsString);
      objOcorrencia.OcoMaio          :=   Trim(Query.FieldByName('oco_maio').AsString);
      objOcorrencia.OcoJunho         :=   Trim(Query.FieldByName('oco_junho').AsString);
      objOcorrencia.OcoJulho         :=   Trim(Query.FieldByName('oco_julho').AsString);
      objOcorrencia.OcoAgosto        :=   Trim(Query.FieldByName('oco_agosto').AsString);
      objOcorrencia.OcoSetembro      :=   Trim(Query.FieldByName('oco_setembro').AsString);
      objOcorrencia.OcoOutubro       :=   Trim(Query.FieldByName('oco_outubro').AsString);
      objOcorrencia.OcoNovembro      :=   Trim(Query.FieldByName('oco_novembro').AsString);
      objOcorrencia.OcoDezembro      :=   Trim(Query.FieldByName('oco_dezembro').AsString);
    end
    else
      objOcorrencia.OcoId := 0;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := objOcorrencia;
end;

function RetornaQueryPesquisa : TFDQuery;
begin
  DMOcorrencia.fdqryPESQUISAR_OCORRENCIA.Close;
  DMOcorrencia.fdqryPESQUISAR_OCORRENCIA.ParamByName('oco_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMOcorrencia.fdqryPESQUISAR_OCORRENCIA;
end;

procedure FecharQueryPesquisa();
begin
  DMOcorrencia.fdqryPESQUISAR_OCORRENCIA.Close;
end;

procedure MarcarMeses(pMarcar: string);
begin
  DMOcorrencia.fdqryTB_OCORRENCIAOCO_JANEIRO.AsString   := pMarcar;
  DMOcorrencia.fdqryTB_OCORRENCIAOCO_FEVEREIRO.AsString := pMarcar;
  DMOcorrencia.fdqryTB_OCORRENCIAOCO_MARCO.AsString     := pMarcar;
  DMOcorrencia.fdqryTB_OCORRENCIAOCO_ABRIL.AsString     := pMarcar;
  DMOcorrencia.fdqryTB_OCORRENCIAOCO_MAIO.AsString      := pMarcar;
  DMOcorrencia.fdqryTB_OCORRENCIAOCO_JUNHO.AsString     := pMarcar;
  DMOcorrencia.fdqryTB_OCORRENCIAOCO_JULHO.AsString     := pMarcar;
  DMOcorrencia.fdqryTB_OCORRENCIAOCO_AGOSTO.AsString    := pMarcar;
  DMOcorrencia.fdqryTB_OCORRENCIAOCO_SETEMBRO.AsString  := pMarcar;
  DMOcorrencia.fdqryTB_OCORRENCIAOCO_OUTUBRO.AsString   := pMarcar;
  DMOcorrencia.fdqryTB_OCORRENCIAOCO_NOVEMBRO.AsString  := pMarcar;
  DMOcorrencia.fdqryTB_OCORRENCIAOCO_DEZEMBRO.AsString  := pMarcar;
end;
end.
