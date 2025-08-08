unit UClassAssuntoEmail;

interface

uses UClassGlobal, UDMAssuntoEmail, DB, FireDAC.Comp.Client, UDMBase, SysUtils, System.Classes, vcl.Controls;

Type
  TAssuntoEmail= Class
  Protected
    FMailId: Integer;
    FMailStatus: string;
    FMailAssunto: string;
    FMailMensagem: string;
    FMailTabela: string;
    FMailTabelaDesc: string;

  Published
    property MailId : Integer read FMailId write FMailId;
    property MailStatus : string read FMailStatus write FMailStatus;
    property MailAssunto : string read FMailAssunto write FMailAssunto;
    property MailMensagem : string read FMailMensagem write FMailMensagem;
    property MailTabela : string read FMailTabela write FMailTabela;
    property MailTabelaDesc : string read FMailTabelaDesc write FMailTabelaDesc;
  End;
  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure AbrirQuery(pAbertura: TParametro);
  procedure AbrirQueryPesquisa(pTabela: string);
  procedure FecharQueryPesquisa;
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pFiltro: String = ''; pOrder: String = '');
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  function RetornaDadosAssunto(pID: Integer): TAssuntoEmail;
  function AbrirAssunto(AOwner: TComponent; pAcao: String; pAbertura: TParametro): integer;

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UManAssuntoEmail;

procedure AbrirQueryLista;
begin
  DMAssuntoEmail.fdqryLISTA_ASSUNTO_EMAIL.Close;
  DMAssuntoEmail.fdqryLISTA_ASSUNTO_EMAIL.Open();
end;

procedure FecharQueryLista;
begin
  DMAssuntoEmail.fdqryLISTA_ASSUNTO_EMAIL.Close;
  if (DMAssuntoEmail.fdtrnsAssuntoEmail.Active) then
    DMAssuntoEmail.fdtrnsAssuntoEmail.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMAssuntoEmail.fdqryTB_ASSUNTO_EMAIL.Close;
  DMAssuntoEmail.fdqryTB_ASSUNTO_EMAIL.ParamByName('mail_id').AsInteger := pAbertura.pInteger01;
  DMAssuntoEmail.fdqryTB_ASSUNTO_EMAIL.Open;
end;

procedure AbrirQueryPesquisa(pTabela: string);
begin
  DMAssuntoEmail.fdqryPESQUISA_ASSUNTO_EMAIL.Close;
  DMAssuntoEmail.fdqryPESQUISA_ASSUNTO_EMAIL.Filtered := False;
  DMAssuntoEmail.fdqryPESQUISA_ASSUNTO_EMAIL.ParamByName('mail_tabela').AsString := pTabela;
  DMAssuntoEmail.fdqryPESQUISA_ASSUNTO_EMAIL.Open();
end;

procedure FecharQueryPesquisa;
begin
  DMAssuntoEmail.fdqryPESQUISA_ASSUNTO_EMAIL.Close;
end;

procedure FiltrarQuery(pFiltro: String = ''; pOrder: String = '');
var
  SqlPadrao: String;
begin
  DMAssuntoEmail.fdqryLISTA_ASSUNTO_EMAIL.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMAssuntoEmail.fdqryLISTA_ASSUNTO_EMAIL);
  DMAssuntoEmail.fdqryLISTA_ASSUNTO_EMAIL.SQL.Clear;
  DMAssuntoEmail.fdqryLISTA_ASSUNTO_EMAIL.SQL.Add(SqlPadrao);

  if (pFiltro <> EmptyStr) then
    DMAssuntoEmail.fdqryLISTA_ASSUNTO_EMAIL.SQL.Add(' where (' + pFiltro + ')');

  if (pOrder <> EmptyStr) then
    DMAssuntoEmail.fdqryLISTA_ASSUNTO_EMAIL.SQL.Add(pOrder)
  else
    DMAssuntoEmail.fdqryLISTA_ASSUNTO_EMAIL.SQL.Add(' order by tb_assunto_email.mail_assunto');
  DMAssuntoEmail.fdqryLISTA_ASSUNTO_EMAIL.Open();
end;



procedure FinalizarCadastro(Botao, Acao: string);
var
  vAssuntoID, vAssunto: string; // Variavel para armazenar ID e Nome para Auditoria
  vId: Integer;
begin
  vId := DMAssuntoEmail.fdqryTB_ASSUNTO_EMAILMAIL_ID.AsInteger;
  if (Botao = 'CON') then
  begin
    vAssuntoID := DMAssuntoEmail.fdqryTB_ASSUNTO_EMAILMAIL_ID.AsString;
    vAssunto := DMAssuntoEmail.fdqryTB_ASSUNTO_EMAILMAIL_ASSUNTO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMAssuntoEmail.fdqryTB_ASSUNTO_EMAIL.State in [dsEdit, dsInsert]) then
        DMAssuntoEmail.fdqryTB_ASSUNTO_EMAIL.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMAssuntoEmail.fdqryTB_ASSUNTO_EMAIL.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMAssuntoEmail.fdqryTB_ASSUNTO_EMAIL;
      UClassAuditoria.AuditarQuery('TB_ASSUNTO_EMAIL', 'ASSUNTO EMAIL', vAssuntoID, vAssunto, Acao, getNow, QryAnterior, QryNovo, DMAssuntoEmail.fdtrnsAssuntoEmail, TGlobal.GetInstance.UsuId);
    end;
    if (DMAssuntoEmail.fdtrnsAssuntoEmail.Active) then
      DMAssuntoEmail.fdtrnsAssuntoEmail.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMAssuntoEmail.fdqryTB_ASSUNTO_EMAIL.State in [dsEdit]) then
      DMAssuntoEmail.fdqryTB_ASSUNTO_EMAIL.Cancel;
    if (DMAssuntoEmail.fdtrnsAssuntoEmail.Active) then
      DMAssuntoEmail.fdtrnsAssuntoEmail.Rollback;
    if (Acao = 'I') then
      TGlobal.GetInstance.DeletarID('TB_ASSUNTO_EMAIL', vId, False);
  end;
  DMAssuntoEmail.fdqryTB_ASSUNTO_EMAIL.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMAssuntoEmail.fdtrnsAssuntoEmail.StartTransaction;
  DMAssuntoEmail.fdqryTB_ASSUNTO_EMAIL.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMAssuntoEmail.fdqryTB_ASSUNTO_EMAIL.Insert;

    // 3 - Buscar o ultimo sequencial
//    DMAssuntoEmail.fdqryTB_ASSUNTO_EMAILIMP_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMAssuntoEmail.fdqryTB_ASSUNTO_EMAILMAIL_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_ASSUNTO_EMAIL', False);
    DMAssuntoEmail.fdqryTB_ASSUNTO_EMAILMAIL_STATUS.AsString := 'A';
    DMAssuntoEmail.fdqryTB_ASSUNTO_EMAILMAIL_TABELA.AsString           := pAbertura.pString01;
    DMAssuntoEmail.fdqryTB_ASSUNTO_EMAILMAIL_TABELA_DESC.AsString := iif(pAbertura.pString02 <> EmptyStr, pAbertura.pString02, 'TODAS');
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMAssuntoEmail.fdtrnsAssuntoEmail;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMAssuntoEmail.fdqryTB_ASSUNTO_EMAIL.SQL.Text;
    QryAnterior.ParamByName('mail_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMAssuntoEmail.fdqryTB_ASSUNTO_EMAIL.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaDadosAssunto(pID: Integer): TAssuntoEmail;
var
  Query: TFDQuery;
  vImp: TAssuntoEmail;
begin
  vImp := TAssuntoEmail.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMAssuntoEmail.fdtrnsAssuntoEmail;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                   ');
    Query.SQL.Add('    tb_assunto_email.mail_id,             ');
    Query.SQL.Add('    tb_assunto_email.mail_assunto,        ');
    Query.SQL.Add('    tb_assunto_email.mail_mensagem,       ');
    Query.SQL.Add('    tb_assunto_email.mail_status,         ');
    Query.SQL.Add('    tb_assunto_email.mail_tabela,          ');
    Query.SQL.Add('    tb_assunto_email.mail_tabela_desc      ');
    Query.SQL.Add('from tb_assunto_email                     ');
    Query.SQL.Add('where                                     ');
    Query.SQL.Add('   (tb_assunto_email.mail_id = :mail_id)  ');
    Query.ParamByName('mail_id').AsInteger      := pID;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vImp.MailId := Query.FieldByName('mail_id').AsInteger;
      vImp.MailAssunto := Query.FieldByName('mail_assunto').AsString;
      vImp.MailMensagem := Query.FieldByName('mail_mensagem').AsString;
      vImp.MailStatus := Query.FieldByName('mail_status').AsString;
      vImp.MailTabela := Query.FieldByName('mail_tabela').AsString;
      vImp.MailTabelaDesc := Query.FieldByName('mail_tabela_desc').AsString;
    end
    else
      vImp.MailId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vImp;
end;

function AbrirAssunto(AOwner: TComponent; pAcao: String; pAbertura: TParametro): integer;
var
  Permissao: TPermissao;
begin
  result := 0;
  Permissao := TGlobal.GetInstance.HabilitarFuncoesForm('act_Cad_Assunto_Email');
  if (pAcao = 'I') and not(Permissao.pIncluir = 'S')  then
    raise Exception.Create('Usuário não tem permissão para incluir Assunto de E-mail');
  if (pAcao = 'A') and not(Permissao.pAlterar = 'S')  then
    raise Exception.Create('Usuário não tem permissão para alterar Assunto de E-mail');
  if (pAcao = 'E') and not(Permissao.pExcluir = 'S')  then
    raise Exception.Create('Usuário não tem permissão para excluir Assunto de E-mail');
  try
    FrmManAssuntoEmail := TFrmManAssuntoEmail.Create(AOwner, pAcao, pAbertura);
    if (FrmManAssuntoEmail.ShowModal = mrOk) then
      result := FrmManAssuntoEmail.ParametroAbertura.pInteger01
    else
      result := 0;
  finally
    FreeAndNil(FrmManAssuntoEmail);
  end;
end;

end.
