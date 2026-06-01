unit UClassSituacao;

interface


uses UClassGlobal, UDMSituacao, DB, FireDAC.Comp.Client, UDMBase, SysUtils,
  UClassAuditoria;
Type
  TSituacao = Class
  Protected
    FSitId: Integer;
    FSitDescricao: string;
    FSitCor: string;
    FSitStatus: string;
    FSitWhatsUp: string;
    FSitArquivoImp: string;

  Published
    property SitId : Integer read FSitId write FSitId;
    property SitDescricao : string read FSitDescricao write FSitDescricao;
    property SitWhatsUp : string read FSitWhatsUp write FSitWhatsUp;
    property SitCor : string read FSitCor write FSitCor;
    property SitStatus : string read FSitStatus write FSitStatus;
    property SitArquivoImp : string read FSitArquivoImp write FSitArquivoImp;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pFiltro: String = ''; pOrder: String = '');
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosSituacao(pClassificacao: Integer): TSituacao;
  procedure FecharQueryPesquisa;
  procedure AbrirQueryPesquisa(pAcao, pUsar: string);


  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;

implementation
 procedure AbrirQueryLista;
begin
  DMSituacao.fdqryLISTA_SITUACAO.Close();
  DMSituacao.fdqryLISTA_SITUACAO.Open();
end;

procedure FecharQueryLista;
begin
  DMSituacao.fdqryLISTA_SITUACAO.Close;
  if (DMSituacao.fdtrnsSituacao.Active) then
    DMSituacao.fdtrnsSituacao.Commit;
end;

procedure FiltrarQuery(pFiltro: String = ''; pOrder: String = '');
var
  SqlPadrao: String;
begin
  DMSituacao.fdqryLISTA_SITUACAO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMSituacao.fdqryLISTA_SITUACAO);
  DMSituacao.fdqryLISTA_SITUACAO.SQL.Clear;
  DMSituacao.fdqryLISTA_SITUACAO.SQL.Add(SqlPadrao);

  if (pFiltro <> EmptyStr) then
    DMSituacao.fdqryLISTA_SITUACAO.SQL.Add(' where (' + pFiltro + ')');

  if (pOrder <> EmptyStr) then
    DMSituacao.fdqryLISTA_SITUACAO.SQL.Add(pOrder)
  else
    DMSituacao.fdqryLISTA_SITUACAO.SQL.Add(' order by tb_situacao.sit_descricao');
  DMSituacao.fdqryLISTA_SITUACAO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMSituacao.fdqryTB_SITUACAO.Close;
  DMSituacao.fdqryTB_SITUACAO.ParamByName('sit_id').AsInteger := pAbertura.pInteger01;
  DMSituacao.fdqryTB_SITUACAO.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vGrupoID, vGrupoNome: string; // Variavel para armazenar ID e Nome para Auditoria
  vId: Integer;
begin
  vId := DMSituacao.fdqryTB_SITUACAOSIT_ID.AsInteger;
  if (Botao = 'CON') then
  begin
    vGrupoID := DMSituacao.fdqryTB_SITUACAOSIT_ID.AsString;
    vGrupoNome := DMSituacao.fdqryTB_SITUACAOSIT_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMSituacao.fdqryTB_SITUACAO.State in [dsEdit, dsInsert]) then
        DMSituacao.fdqryTB_SITUACAO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMSituacao.fdqryTB_SITUACAO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMSituacao.fdqryTB_SITUACAO;
      UClassAuditoria.AuditarQuery('TB_SITUACAO', 'SITUAÇÃO', vGrupoID, vGrupoNome, Acao, getNow, QryAnterior, QryNovo, DMSituacao.fdtrnsSituacao, TGlobal.GetInstance.UsuId);
    end;
    if (DMSituacao.fdtrnsSituacao.Active) then
      DMSituacao.fdtrnsSituacao.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMSituacao.fdqryTB_SITUACAO.State in [dsEdit, dsInsert]) then
      DMSituacao.fdqryTB_SITUACAO.Cancel;
    if (DMSituacao.fdtrnsSituacao.Active) then
      DMSituacao.fdtrnsSituacao.Rollback;
    if (Acao = 'I') then
      TGlobal.GetInstance.DeletarID('TB_SITUACAO', vId, False);
  end;
  DMSituacao.fdqryTB_SITUACAO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMSituacao.fdtrnsSituacao.StartTransaction;
  DMSituacao.fdqryTB_SITUACAO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMSituacao.fdqryTB_SITUACAO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMSituacao.fdqryTB_SITUACAOSIT_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMSituacao.fdqryTB_SITUACAOSIT_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_SITUACAO', false);
    DMSituacao.fdqryTB_SITUACAOSIT_STATUS.AsString := 'A';

//    if pAbertura.pString01 = 'OS' then
//      DMSituacao.fdqryTB_SITUACAOSIT_USAR_OS.AsString := 'S'
//    else
//    if pAbertura.pString01 = 'OP' then
//      DMSituacao.fdqryTB_SITUACAOSIT_USAR_OP.AsString := 'S'
//    else
//    if pAbertura.pString01 = 'AL' then
//      DMSituacao.fdqryTB_SITUACAOSIT_ALMOXARIFADO.AsString := 'S'
//    else
    if pAbertura.pString01 = 'PC' then
      DMSituacao.fdqryTB_SITUACAOSIT_PEDIDO_COMPRA.AsString := 'S';

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMSituacao.fdqryTB_SITUACAO.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMSituacao.fdtrnsSituacao;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMSituacao.fdqryTB_SITUACAO.SQL.Text;
    QryAnterior.ParamByName('sit_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaDadosSituacao(pClassificacao: Integer): TSituacao;
var
  Query: TFDQuery;
  vGrupo: TSituacao;
begin
  vGrupo := TSituacao.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMSituacao.fdtrnsSituacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                ');
    Query.SQL.Add('    tb_situacao.sit_id,                                ');
    Query.SQL.Add('    tb_situacao.sit_descricao,                         ');
    Query.SQL.Add('    tb_situacao.sit_status,                            ');
    Query.SQL.Add('    tb_situacao.sit_cor,                               ');
    Query.SQL.Add('    tb_situacao.sit_whatsup,                           ');
    Query.SQL.Add('    tb_situacao.sit_observacao,                        ');
    Query.SQL.Add('    tb_situacao.sit_arquivo_imp                        ');
    Query.SQL.Add('from tb_situacao                                       ');
    Query.SQL.Add('where                                                  ');
    Query.SQL.Add('   (tb_situacao.sit_id = :sit_id)                     ');
    Query.ParamByName('sit_id').AsInteger      := pClassificacao;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vGrupo.SitId        := Query.FieldByName('sit_id').AsInteger;
      vGrupo.SitDescricao := Query.FieldByName('sit_descricao').AsString;
      vGrupo.SitStatus    := Query.FieldByName('sit_status').AsString;
      vGrupo.SitWhatsUp   := Query.FieldByName('sit_whatsup').AsString;

      if (Query.FieldByName('sit_cor').AsString <> EmptyStr) then
        vGrupo.SitCor := Query.FieldByName('sit_cor').AsString
      else
        vGrupo.SitCor := 'clWhite';
      vGrupo.SitArquivoImp := Query.FieldByName('sit_arquivo_imp').AsString;
    end
    else
      vGrupo.SitId        := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vGrupo;
end;

procedure FecharQueryPesquisa;
begin
  DMSituacao.fdqryPESQUISA_SITUACAO.Close;
end;

procedure AbrirQueryPesquisa(pAcao, pUsar: string);
begin
  DMSituacao.fdqryPESQUISA_SITUACAO.Close;
  DMSituacao.fdqryPESQUISA_SITUACAO.Open();
  DMSituacao.fdqryPESQUISA_SITUACAO.Filtered := False;
  if (pAcao = 'A') or (pAcao = 'I') then
  begin
//    if (pUsar = 'OS') then
//      DMSituacao.fdqryPESQUISA_SITUACAO.Filter := 'sit_status = ''A'' and sit_usar_os = ''S'''
//    else
//    if (pUsar = 'OP') then
//      DMSituacao.fdqryPESQUISA_SITUACAO.Filter := 'sit_status = ''A'' and sit_usar_op = ''S'''
//    else
//    if (pUsar = 'AL') then
//      DMSituacao.fdqryPESQUISA_SITUACAO.Filter := 'sit_status = ''A'' and sit_almoxarifado = ''S'''
//    else
    if (pUsar = 'PC') then
      DMSituacao.fdqryPESQUISA_SITUACAO.Filter := 'sit_status = ''A'' and sit_pedido_compra = ''S'''
    else
      DMSituacao.fdqryPESQUISA_SITUACAO.Filter := 'sit_status = ''A''';

    DMSituacao.fdqryPESQUISA_SITUACAO.Filtered := True;
  end;
end;


end.
