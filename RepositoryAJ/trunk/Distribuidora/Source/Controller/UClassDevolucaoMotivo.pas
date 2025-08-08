unit UClassDevolucaoMotivo;

interface

uses UDMBase, UClassGlobal, db, System.SysUtils, FireDAC.Comp.Client, UClassAuditoria, Vcl.Controls;

Type
  TDevolucaoMotivo = Class
  Protected
    FDevmId: Integer;
    FDevmNome: string;
    FDevmPlanoContas: Integer;
  Published
    property DevmId : Integer read FDevmId write FDevmId;
    property DevmNome : string read FDevmNome write FDevmNome;
    property DevmPlanoContas : Integer read FDevmPlanoContas write FDevmPlanoContas;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure AbrirQuery(pAbertura: TParametro);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  function RetornarDadosMotivo(pId: Integer): TDevolucaoMotivo;
  function RetornaQueryPesquisa : TFDQuery;
  function FecharQueryPesquisa : TFDQuery;

  var
  // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;
    vHint: THintWindow;

implementation

uses UDMDevolucaoMotivo;

procedure AbrirQueryLista;
begin
  DMDevolucaoMotivo.fdqryLISTA_DEVOLUCAO_MOTIVO.Close;
  DMDevolucaoMotivo.fdqryLISTA_DEVOLUCAO_MOTIVO.ParamByName('devm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDevolucaoMotivo.fdqryLISTA_DEVOLUCAO_MOTIVO.Open();
end;

procedure FecharQueryLista;
begin
  DMDevolucaoMotivo.fdqryLISTA_DEVOLUCAO_MOTIVO.Close;
  if (DMDevolucaoMotivo.fdtrnsDevolucaoMotivo.Active) then
    DMDevolucaoMotivo.fdtrnsDevolucaoMotivo.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir Query para manutenção da devolução
  DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVO.Close;
  DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVO.ParamByName('devm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVO.ParamByName('devm_id').AsInteger := pAbertura.pInteger01;
  DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVO.Open;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMDevolucaoMotivo.fdtrnsDevolucaoMotivo.StartTransaction;
  DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    pAbertura.pInteger02 := 0;
    UClassDevolucaoMotivo.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVODEVM_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVODEVM_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_DEVOLUCAO_MOTIVO');

    // 5 - Aplicar um commit não cíclico
    if (DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVO.State in [dsEdit, dsInsert]) then
      DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVO.Post;
    if (DMDevolucaoMotivo.fdtrnsDevolucaoMotivo.Active) then
      DMDevolucaoMotivo.fdtrnsDevolucaoMotivo.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVO.Edit;
  end;

  if (Acao = 'A') or (Acao = 'F')then
  begin
    // 1 - Abrir o dataset
    UClassDevolucaoMotivo.AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVO.Edit;
    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMDevolucaoMotivo.fdtrnsDevolucaoMotivo;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVO.SQL.Text;
    QryAnterior.ParamByName('devm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('devm_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassDevolucaoMotivo.AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vStatusNF: string;
  vAudID, vAudDescricao: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vAudID   := DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVODEVM_ID.AsString;
    vAudDescricao := 'MOTIVO DEVOLUÇÃO : ' + DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVODEVM_ID.AsString;
    if ((Acao = 'I') or (Acao = 'A')) then
    begin
      // Gravar Devolução
      if (DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVO.State in [dsEdit, dsInsert]) then
        DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVO.Post;
    end
    else
    if (Acao = 'E') then
    begin
       // Excluir devolução
      DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVO;
      UClassAuditoria.AuditarQuery('TB_DEVOLUCAO_MOTIVO', 'MOTIVO DEVOLUCAO', vAudID, vAudDescricao, Acao, getNow, QryAnterior, QryNovo, DMDevolucaoMotivo.fdtrnsDevolucaoMotivo, TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMDevolucaoMotivo.fdtrnsDevolucaoMotivo.Active) then
      DMDevolucaoMotivo.fdtrnsDevolucaoMotivo.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVO.State in [dsEdit]) then
      DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVO.Cancel;
    if (DMDevolucaoMotivo.fdtrnsDevolucaoMotivo.Active) then
      DMDevolucaoMotivo.fdtrnsDevolucaoMotivo.Rollback;
  end;
  // Fechar Query Manutenção Devolução
  DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVO.Close;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMDevolucaoMotivo.fdqryLISTA_DEVOLUCAO_MOTIVO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMDevolucaoMotivo.fdqryLISTA_DEVOLUCAO_MOTIVO);
  DMDevolucaoMotivo.fdqryLISTA_DEVOLUCAO_MOTIVO.SQL.Clear;
  DMDevolucaoMotivo.fdqryLISTA_DEVOLUCAO_MOTIVO.SQL.Add(SqlPadrao);
  if (pValor <> EmptyStr) then
    DMDevolucaoMotivo.fdqryLISTA_DEVOLUCAO_MOTIVO.SQL.Add(' where (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMDevolucaoMotivo.fdqryLISTA_DEVOLUCAO_MOTIVO.SQL.Add(' order by tb_devolucao_motivo.devm_descricao ');
  DMDevolucaoMotivo.fdqryLISTA_DEVOLUCAO_MOTIVO.Open();
end;

function RetornarDadosMotivo(pId: Integer): TDevolucaoMotivo;
var
  Query: TFDQuery;
  vMotivo: TDevolucaoMotivo;
begin
  vMotivo := TDevolucaoMotivo.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMDevolucaoMotivo.fdtrnsDevolucaoMotivo;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                    ');
    Query.SQL.Add('    tb_devolucao_motivo.devm_empresa,                     ');
    Query.SQL.Add('    tb_devolucao_motivo.devm_id,                          ');
    Query.SQL.Add('    tb_devolucao_motivo.devm_descricao,                   ');
    Query.SQL.Add('    tb_devolucao_motivo.devm_plano_conta                  ');
    Query.SQL.Add(' from tb_devolucao_motivo                                 ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('      (tb_devolucao_motivo.devm_empresa = :devm_empresa)      ');
    Query.SQL.Add('   and (tb_devolucao_motivo.devm_id = :devm_id)               ');
    Query.ParamByName('devm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('devm_id').AsInteger := pId;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vMotivo.DevmId          :=   Query.FieldByName('devm_id').AsInteger;
      vMotivo.DevmNome        :=   Query.FieldByName('devm_descricao').AsString;
      vMotivo.DevmPlanoContas :=   Query.FieldByName('devm_plano_conta').AsInteger;
    end
    else
      vMotivo.DevmId          := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vMotivo;
end;

function RetornaQueryPesquisa : TFDQuery;
begin
  DMDevolucaoMotivo.fdqryPESQUISA_MOTIVO.Close;
  DMDevolucaoMotivo.fdqryPESQUISA_MOTIVO.ParamByName('devm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMDevolucaoMotivo.fdqryPESQUISA_MOTIVO;
end;

function FecharQueryPesquisa : TFDQuery;
begin
  DMDevolucaoMotivo.fdqryPESQUISA_MOTIVO.Close;
end;

end.
