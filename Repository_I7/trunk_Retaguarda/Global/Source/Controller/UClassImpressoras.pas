unit UClassImpressoras;

interface

uses UClassGlobal, UDMImpressora, DB, FireDAC.Comp.Client, UDMBase, SysUtils, System.Classes, vcl.Controls;

Type
  TImpressora= Class
  Protected
    FImpId: Integer;
    FImpStatus: string;
    FImpDescricao: string;
    FImpCaminho: string;

  Published
    property ImpId : Integer read FImpId write FImpId;
    property ImpStatus : string read FImpStatus write FImpStatus;
    property ImpDescricao : string read FImpDescricao write FImpDescricao;
    property ImpCaminho : string read FImpCaminho write FImpCaminho;
  End;
  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure AbrirQueryPesquisa(pAcao: string = '');
  procedure FecharQueryPesquisa;
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pFiltro: String = ''; pOrder: String = '');
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosImpressora(pImp: Integer): TImpressora;
  function AbrirImpressora(AOwner: TComponent; pAcao: String; pAbertura: TParametro): integer;

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UManImpressora;

procedure AbrirQueryLista;
begin
  DMImpressora.fdqryLISTA_IMPRESSORA.Close;
  DMImpressora.fdqryLISTA_IMPRESSORA.Open();
end;

procedure FecharQueryLista;
begin
  DMImpressora.fdqryLISTA_IMPRESSORA.Close;
  if (DMImpressora.fdtrnsImpressora.Active) then
    DMImpressora.fdtrnsImpressora.Commit;
end;

procedure AbrirQueryPesquisa(pAcao: string = '');
begin
  DMImpressora.fdqryPESQUISA_IMPRESSORA.Close;
  DMImpressora.fdqryPESQUISA_IMPRESSORA.Open();
  DMImpressora.fdqryPESQUISA_IMPRESSORA.Filtered := False;
  if (pAcao = 'A') or (pAcao = 'I') then
  begin
    DMImpressora.fdqryPESQUISA_IMPRESSORA.Filter := 'imp_status = ''A''';
    DMImpressora.fdqryPESQUISA_IMPRESSORA.Filtered := True;
  end;
end;

procedure FecharQueryPesquisa;
begin
  DMImpressora.fdqryPESQUISA_IMPRESSORA.Close;
end;

procedure FiltrarQuery(pFiltro: String = ''; pOrder: String = '');
var
  SqlPadrao: String;
begin
  DMImpressora.fdqryLISTA_IMPRESSORA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMImpressora.fdqryLISTA_IMPRESSORA);
  DMImpressora.fdqryLISTA_IMPRESSORA.SQL.Clear;
  DMImpressora.fdqryLISTA_IMPRESSORA.SQL.Add(SqlPadrao);

  if (pFiltro <> EmptyStr) then
    DMImpressora.fdqryLISTA_IMPRESSORA.SQL.Add(' where (' + pFiltro + ')');

  if (pOrder <> EmptyStr) then
    DMImpressora.fdqryLISTA_IMPRESSORA.SQL.Add(pOrder)
  else
    DMImpressora.fdqryLISTA_IMPRESSORA.SQL.Add(' order by tb_impressora.imp_descricao');
  DMImpressora.fdqryLISTA_IMPRESSORA.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMImpressora.fdqryTB_IMPRESSORA.Close;
  DMImpressora.fdqryTB_IMPRESSORA.ParamByName('imp_id').AsInteger := pAbertura.pInteger01;
  DMImpressora.fdqryTB_IMPRESSORA.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vMarcaID, vMarcaNome: string; // Variavel para armazenar ID e Nome para Auditoria
  vId: Integer;
begin
  vId := DMImpressora.fdqryTB_IMPRESSORAIMP_ID.AsInteger;
  if (Botao = 'CON') then
  begin
    vMarcaID := DMImpressora.fdqryTB_IMPRESSORAIMP_ID.AsString;
    vMarcaNome := DMImpressora.fdqryTB_IMPRESSORAIMP_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMImpressora.fdqryTB_IMPRESSORA.State in [dsEdit, dsInsert]) then
        DMImpressora.fdqryTB_IMPRESSORA.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMImpressora.fdqryTB_IMPRESSORA.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMImpressora.fdqryTB_IMPRESSORA;
      UClassAuditoria.AuditarQuery('TB_IMPRESSORA', 'IMPRESSORA', vMarcaID, vMarcaNome, Acao, getNow, QryAnterior, QryNovo, DMImpressora.fdtrnsImpressora, TGlobal.GetInstance.UsuId);
    end;
    if (DMImpressora.fdtrnsImpressora.Active) then
      DMImpressora.fdtrnsImpressora.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMImpressora.fdqryTB_IMPRESSORA.State in [dsEdit]) then
      DMImpressora.fdqryTB_IMPRESSORA.Cancel;
    if (DMImpressora.fdtrnsImpressora.Active) then
      DMImpressora.fdtrnsImpressora.Rollback;
    if (Acao = 'I') then
      TGlobal.GetInstance.DeletarID('TB_IMPRESSORA', vId, False);
  end;
  DMImpressora.fdqryTB_IMPRESSORA.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMImpressora.fdtrnsImpressora.StartTransaction;
  DMImpressora.fdqryTB_IMPRESSORA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMImpressora.fdqryTB_IMPRESSORA.Insert;

    // 3 - Buscar o ultimo sequencial
    DMImpressora.fdqryTB_IMPRESSORAIMP_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMImpressora.fdqryTB_IMPRESSORAIMP_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_IMPRESSORA', False);
    DMImpressora.fdqryTB_IMPRESSORAIMP_STATUS.AsString := 'A';
    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMImpressora.fdtrnsImpressora;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMImpressora.fdqryTB_IMPRESSORA.SQL.Text;
    QryAnterior.ParamByName('imp_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMImpressora.fdqryTB_IMPRESSORA.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaDadosImpressora(pImp: Integer): TImpressora;
var
  Query: TFDQuery;
  vImp: TImpressora;
begin
  vImp := TImpressora.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMImpressora.fdtrnsImpressora;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                            ');
    Query.SQL.Add('    tb_impressora.imp_id,                          ');
    Query.SQL.Add('    tb_impressora.imp_descricao,                   ');
    Query.SQL.Add('    tb_impressora.imp_caminho,                     ');
    Query.SQL.Add('    tb_impressora.imp_status                       ');
    Query.SQL.Add('from tb_impressora                                 ');
    Query.SQL.Add('where                                              ');
    Query.SQL.Add('   (tb_impressora.imp_id = :imp_id)                ');
    Query.ParamByName('imp_id').AsInteger      := pImp;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vImp.ImpId := Query.FieldByName('imp_id').AsInteger;
      vImp.ImpDescricao := Query.FieldByName('imp_descricao').AsString;
      vImp.ImpCaminho := Query.FieldByName('imp_caminho').AsString;
      vImp.ImpStatus := Query.FieldByName('imp_status').AsString;
    end
    else
      vImp.ImpId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vImp;
end;

function AbrirImpressora(AOwner: TComponent; pAcao: String; pAbertura: TParametro): integer;
var
  Permissao: TPermissao;
begin
  result := 0;
  Permissao := TGlobal.GetInstance.HabilitarFuncoesForm('act_Cad_Impressora');
  if (pAcao = 'I') and not(Permissao.pIncluir = 'S')  then
    raise Exception.Create('Usuário não tem permissão para incluir Impressora');
  if (pAcao = 'A') and not(Permissao.pAlterar = 'S')  then
    raise Exception.Create('Usuário não tem permissão para alterar Impressora');
  if (pAcao = 'E') and not(Permissao.pExcluir = 'S')  then
    raise Exception.Create('Usuário não tem permissão para excluir Impressora');
  try
    FrmManImpressora := TFrmManImpressora.Create(AOwner, pAcao, pAbertura);
    if (FrmManImpressora.ShowModal = mrOk) then
      result := FrmManImpressora.ParametroAbertura.pInteger01
    else
      result := 0;
  finally
    FreeAndNil(FrmManImpressora);
  end;
end;

end.
