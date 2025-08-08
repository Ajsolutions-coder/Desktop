unit UClassEtiquetaItens;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, SysUtils;

Type
  TEtiquetaItens = Class
  Protected
    Fetqti_empresa  : Integer;
    Fetqti_id       : Integer;
    Fetqti_etiqueta : Integer;
    Fetqti_barras   : string;
    Fetqti_recolhida: string;
    Fetqti_sequencia: Integer;

    Fetq_pontos     : Double;

    Fcost_nome      : string;
    Fprd_descricao  : string;

  Published
    property etqti_empresa   : Integer  read Fetqti_empresa   write Fetqti_empresa;
    property etqti_id        : Integer  read Fetqti_id        write Fetqti_id;
    property etqti_etiqueta  : Integer  read Fetqti_etiqueta  write Fetqti_etiqueta;
    property etqti_barras    : string   read Fetqti_barras    write Fetqti_barras;
    property etqti_recolhida : string   read Fetqti_recolhida write Fetqti_recolhida;
    property etqti_sequencia : Integer  read Fetqti_sequencia write Fetqti_sequencia;

    property etq_pontos      : Double   read Fetq_pontos      write Fetq_pontos;

    property cost_nome       : string   read Fcost_nome       write Fcost_nome;
    property prd_descricao   : string   read Fprd_descricao   write Fprd_descricao;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  function RetornarQueryPesquisa(): TFDQuery;
  procedure FecharQueryPesquisa();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure ExportarMarcaEmpresasHeranca();
  procedure ExcluirMarcaEmpresaHeranca();
  function BuscarEtiquetaItem(pEtiquetaItens: Integer; pSequenciaItens: Integer): TEtiquetaItens;
  procedure AbrirItensImpressao(pEtiqueta : integer);
  procedure FecharItensImpressao;
  procedure AlterarSelecaoEtiquetas(pValor: string);


  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa, UClassExportarCadastro,
  UDMEtiquetaItens, UDMBase, UClassEtiqueta;

procedure AbrirQueryLista;
begin
  DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.Close;
  DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.ParamByName('etqti_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.Open();
end;

procedure FecharQueryLista;
begin
  DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.Close;
  if (DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.Active) then
    DMEtiquetasItens.fdtrnsEtiquetasItens.Commit;
end;

procedure AbrirItensImpressao(pEtiqueta : integer);
begin
  DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.Close;
  DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.ParamByName('etqti_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.ParamByName('etqti_etiqueta').AsInteger := pEtiqueta;
  DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.Open();
end;

procedure FecharItensImpressao;
begin
  DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.Close;
  if (DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.Active) then
    DMEtiquetasItens.fdtrnsEtiquetasItens.Commit;
end;

function RetornarQueryPesquisa(): TFDQuery;
begin
  //DMEtiquetasItens.fdqryPESQUISA_ETIQUETA_ITENS.ParamByName('etqti_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  //Result :=  DMEtiquetasItens.fdqryPESQUISA_ETIQUETA_ITENS;
end;

procedure FecharQueryPesquisa;
begin
  //DMEtiquetasItens.fdqryPESQUISA_ETIQUETA_ITENS.Close;
  //if (DMEtiquetasItens.fdtrnsEtiquetasItens.Active) then
  //  DMEtiquetasItens.fdtrnsEtiquetasItens.Commit;
end;


procedure FinalizarCadastro(Botao, Acao: string);
var
  vCasID, vCasNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vCasID := DMEtiquetasItens.fdqryTB_ETIQUETA_ITENSETQTI_ID.AsString;
    //vCasNome := DMEtiquetasItens. .fdqryTB_OBRASOBR_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMEtiquetasItens.fdqryTB_ETIQUETA_ITENS.State in [dsEdit, dsInsert]) then
          DMEtiquetasItens.fdqryTB_ETIQUETA_ITENS.Post;

      // Exportar grupo para empresas que herdam dessa
      if (Acao = 'I') or (Acao = 'A') then
        UClassEtiquetaItens.ExportarMarcaEmpresasHeranca();
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      UClassEtiquetaItens.ExcluirMarcaEmpresaHeranca();
      DMEtiquetasItens.fdqryTB_ETIQUETA_ITENS.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMEtiquetasItens.fdqryTB_ETIQUETA_ITENS;
      UClassAuditoria.AuditarQuery('TB_Etiqueta_Itens', 'Etiqueta_Itens', vCasID, vCasNome, Acao, getNow, QryAnterior, QryNovo, DMEtiquetasItens.fdtrnsEtiquetasItens, TGlobal.GetInstance.UsuId);
    end;
    if (DMEtiquetasItens.fdtrnsEtiquetasItens.Active) then
      DMEtiquetasItens.fdtrnsEtiquetasItens.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMEtiquetasItens.fdqryTB_ETIQUETA_ITENS.State in [dsEdit]) then
      DMEtiquetasItens.fdqryTB_ETIQUETA_ITENS.Cancel;
    if (DMEtiquetasItens.fdtrnsEtiquetasItens.Active) then
      DMEtiquetasItens.fdtrnsEtiquetasItens.Rollback;
  end;
  DMEtiquetasItens.fdqryTB_ETIQUETA_ITENS.Close;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS);
  DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.SQL.Clear;
  DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.SQL.Add(SqlPadrao);
  DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.SQL.Add(' where ( tb_Etiqueta_Itens.etqti_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.SQL.Add(' order by tb_Etiqueta_Itens.etqti_id desc');
  DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.Open();
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMEtiquetasItens.fdtrnsEtiquetasItens.StartTransaction;
  DMEtiquetasItens.fdqryTB_ETIQUETA_ITENS.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMEtiquetasItens.fdqryTB_ETIQUETA_ITENS.Insert;

    // 3 - Buscar o ultimo sequencial
    DMEtiquetasItens.fdqryTB_ETIQUETA_ITENSetqti_empresa.AsInteger := TGlobal.GetInstance.EmpId;
    DMEtiquetasItens.fdqryTB_ETIQUETA_ITENSetqti_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_Etiqueta_Itens');

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMEtiquetasItens.fdtrnsEtiquetasItens;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMEtiquetasItens.fdqryTB_ETIQUETA_ITENS.SQL.Text;
    QryAnterior.ParamByName('etqti_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('etqti_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMEtiquetasItens.fdqryTB_ETIQUETA_ITENS.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMEtiquetasItens.fdqryTB_ETIQUETA_ITENS.Close;
  DMEtiquetasItens.fdqryTB_ETIQUETA_ITENS.ParamByName('etqti_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMEtiquetasItens.fdqryTB_ETIQUETA_ITENS.ParamByName('etqti_id').AsInteger := pAbertura.pInteger01;
  DMEtiquetasItens.fdqryTB_ETIQUETA_ITENS.Open;
end;

procedure ExportarMarcaEmpresasHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEtiquetasItens.fdtrnsEtiquetasItens;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update or insert into TB_Etiqueta_Itens (etqti_empresa, etqti_ID) ');
    Query.SQL.Add('  values (:etqti_empresa, :etqti_ID)                               ');
    Query.SQL.Add('  matching (etqti_empresa, etqti_ID)                               ');

    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_PRODUTO.AsString = 'S') then
        UClassExportarCadastro.ExportarCadastro(Query, DMEtiquetasItens.fdqryTB_ETIQUETA_ITENS, 'etqti_empresa', DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirMarcaEmpresaHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEtiquetasItens.fdtrnsEtiquetasItens;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_Etiqueta_Itens          ');
    Query.SQL.Add(' where (etqti_empresa = :empresa) and   ');
    Query.SQL.Add('       (etqti_ID = :codigo)             ');

    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_PRODUTO.AsString = 'S') then
        UClassExportarCadastro.ExcluirCadastro(Query, DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger, DMEtiquetasItens.fdqryTB_ETIQUETA_ITENSETQTI_ID.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
    UClassEmpresa.FecharQueryEmpresaHeranca();
  finally
    FreeAndNil(Query);
  end;
end;


function BuscarEtiquetaItem(pEtiquetaItens: Integer; pSequenciaItens: Integer): TEtiquetaItens;
var
  Query: TFDQuery;
  vObjEtiquetaItens: TEtiquetaItens;
begin
  vObjEtiquetaItens := TEtiquetaItens.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEtiquetasItens.fdtrnsEtiquetasItens;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                                                                                                            ');
    Query.SQL.Add('    tb_etiqueta_itens.etqti_id,                                                                                                                                   ');
    Query.SQL.Add('    tb_etiqueta_itens.etqti_etiqueta,                                                                                                                             ');
    Query.SQL.Add('    tb_etiqueta_itens.etqti_barras,                                                                                                                               ');
    Query.SQL.Add('    tb_etiqueta_itens.etqti_recolhida,                                                                                                                            ');
    Query.SQL.Add('    tb_etiqueta_itens.etqti_sequencia,                                                                                                                            ');
    Query.SQL.Add('    tb_etiquetas.etiq_pontos,                                                                                                                                     ');
    Query.SQL.Add('    tb_etiquetas.etiq_quantidade,                                                                                                                                 ');
    Query.SQL.Add('    tb_costureiro.cost_nome,                                                                                                                                      ');
    Query.SQL.Add('    tb_produto.prd_descricao                                                                                                                                      ');
    Query.SQL.Add('from tb_etiquetas                                                                                                                                                 ');
    Query.SQL.Add('left outer join tb_produto on (tb_etiquetas.etiq_empresa = tb_produto.prd_empresa) and (tb_etiquetas.etiq_produto = tb_produto.prd_id)                           ');
    Query.SQL.Add('left outer join tb_costureiro on (tb_etiquetas.etiq_empresa = tb_costureiro.cost_empresa) and (tb_etiquetas.etiq_costureiro = tb_costureiro.cost_id)             ');
    Query.SQL.Add('left outer join tb_etiqueta_itens on (tb_etiquetas.etiq_empresa = tb_etiqueta_itens.etqti_empresa) and (tb_etiquetas.etiq_id = tb_etiqueta_itens.etqti_etiqueta) ');
    Query.SQL.Add('where                                                                                                                                                               ');
    Query.SQL.Add('  (tb_etiqueta_itens.etqti_empresa = :etqti_empresa)                                                                                                                ');
    Query.SQL.Add('and                                                                                                                                                                 ');
    Query.SQL.Add('  (tb_etiqueta_itens.etqti_etiqueta = :etqti_etiqueta)                                                                                                              ');
    Query.SQL.Add('and                                                                                                                                                                 ');
    Query.SQL.Add('  (tb_etiqueta_itens.etqti_sequencia = :etqti_sequencia)                                                                                                            ');
    Query.SQL.Add('and                                                                                                                                                                 ');
    Query.SQL.Add('  ((tb_etiqueta_itens.etqti_recolhida <> ''S''))                                                                                                                    ');
    Query.ParamByName('etqti_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('etqti_etiqueta').AsInteger := pEtiquetaItens;
    Query.ParamByName('etqti_sequencia').AsInteger := pSequenciaItens;
    Query.Open;

    if (Query.RecordCount > 0) then
    begin
      vObjEtiquetaItens.etqti_id       := Query.FieldByName('etqti_id').AsInteger;
      vObjEtiquetaItens.etqti_etiqueta  := Query.FieldByName('etqti_etiqueta').AsInteger;
      vObjEtiquetaItens.etqti_barras    := Query.FieldByName('etqti_barras').AsString;
      vObjEtiquetaItens.etqti_recolhida := Query.FieldByName('etqti_recolhida').AsString;
      vObjEtiquetaItens.etqti_sequencia := Query.FieldByName('etqti_sequencia').AsInteger;

      vObjEtiquetaItens.etq_pontos      := Query.FieldByName('etiq_pontos').AsFloat;

      vObjEtiquetaItens.cost_nome       := Query.FieldByName('cost_nome').AsString;
      vObjEtiquetaItens.prd_descricao   := Query.FieldByName('prd_descricao').AsString;
    end
    else
      vObjEtiquetaItens.etqti_id := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vObjEtiquetaItens;
end;

procedure AlterarSelecaoEtiquetas(pValor: string);
var
  registro: TBookmark;
  ParametroAbertura: TParametro;
begin
  if not(DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.Active) then
    Exit;

  registro := DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.GetBookmark;
  DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.DisableControls;

  try
    DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.First;
    while not(DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.Eof) do
    begin
      DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.Edit;
      DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENSETQTI_SELECIONADO.AsString := pValor;

      if (DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.State in [dsEdit]) then
        DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.Post;

      DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.Next;
    end;
  finally
    if (registro <> nil) and (DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.RecordCount > 0) then
    begin
      DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.GotoBookmark(registro);
      DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.FreeBookmark(registro);
    end;
    DMEtiquetasItens.fdqryLISTA_ETIQUETAS_ITENS.EnableControls;
  end;
end;


end.
