unit UClassSenhaLiberacao;

interface

  uses UDMSenhaLiberacao, UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

type
    TSenhaConfiguracao = Class
  Protected
    FSenId               : Integer;
    FSenUsuario          : Integer;
    FSenDataCadastro     : TDateTime;
    FSenStatus           : string;
    FSenNomeResponsavel  : string;
    FSenSenha            : string;
    FSenConfSenha        : string;


  Published
    property SenId               : Integer     read FSenId                  write FSenId             ;
    property SenUsuario          : Integer     read FSenUsuario             write FSenUsuario        ;
    property SenDataCadastro     : TDateTime   read FSenDataCadastro        write FSenDataCadastro   ;
    property SenStatus           : string      read FSenStatus              write FSenStatus         ;
    property SenNomeResponsavel  : string      read FSenNomeResponsavel     write FSenNomeResponsavel;
    property SenSenha            : string      read FSenSenha               write FSenSenha          ;
    property SenConfSenha        : string      read FSenConfSenha           write FSenConfSenha      ;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure AbrirQueryLookup();
  procedure FecharQueryLookup();
  procedure AbrirQueryPesquisa();
  procedure FecharQueryPesquisa();
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure AbrirQuery(pAbertura: TParametro);

  //funções

  function RetornarDadosSenha(pSenha: string): TSenhaConfiguracao;
  function VerificaDuplicidadeSenha(pSenha : string) : Boolean;

  //Impressao
  procedure AbrirQueryImpressaoCartao(pID: Integer);

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassUsuario;

procedure AbrirQuery;
begin
  UClassSenhaLiberacao.AbrirQueryLookup;
  DMSenhaLiberacao.fdqryTB_LIB_SENHA.Close;
  DMSenhaLiberacao.fdqryTB_LIB_SENHA.ParamByName('sen_lib_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSenhaLiberacao.fdqryTB_LIB_SENHA.ParamByName('sen_lib_id').AsInteger := pAbertura.pInteger01;
  DMSenhaLiberacao.fdqryTB_LIB_SENHA.Open;
end;

procedure AbrirQueryLista;
begin
  DMSenhaLiberacao.fdqryLISTA_LIB_SENHA.ParamByName('sen_lib_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSenhaLiberacao.fdqryLISTA_LIB_SENHA.Open();
end;

procedure FecharQueryLista;
begin
  DMSenhaLiberacao.fdqryLISTA_LIB_SENHA.Close;
  if (DMSenhaLiberacao.transSenhaLiberacao.Active) then
    DMSenhaLiberacao.transSenhaLiberacao.Commit;
end;

procedure AbrirQueryLookup();
begin
  UClassUsuario.AbrirQueryLista;
end;

procedure FecharQueryLookup();
begin
  UClassUsuario.FecharQueryLista;
end;

procedure AbrirQueryPesquisa;
begin
  DMSenhaLiberacao.fdqryPESQUISA_LIB_SENHA.ParamByName('sen_lib_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSenhaLiberacao.fdqryPESQUISA_LIB_SENHA.Open();
end;

procedure FecharQueryPesquisa;
begin
  DMSenhaLiberacao.fdqryPESQUISA_LIB_SENHA.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMSenhaLiberacao.transSenhaLiberacao.StartTransaction;
  DMSenhaLiberacao.fdqryTB_LIB_SENHA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMSenhaLiberacao.fdqryTB_LIB_SENHA.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMSenhaLiberacao.fdqryTB_LIB_SENHASEN_LIB_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMSenhaLiberacao.fdqryTB_LIB_SENHASEN_LIB_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_SENHA_LIBERACAO');

    // 4 - Preecher os campos chave
    DMSenhaLiberacao.fdqryTB_LIB_SENHASEN_LIB_DATA_CADASTRO.AsDateTime := Date;
    DMSenhaLiberacao.fdqryTB_LIB_SENHASEN_LIB_STATUS.AsString := 'A';

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMSenhaLiberacao.transSenhaLiberacao;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMSenhaLiberacao.fdqryTB_LIB_SENHA.SQL.Text;
    QryAnterior.ParamByName('sen_lib_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('sen_lib_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

     // 2 - Colocar o dataset em modo de edição
    DMSenhaLiberacao.fdqryTB_LIB_SENHA.Edit;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;


procedure FinalizarCadastro(Botao, Acao: string);
var
  vSenhaID, vSenhaNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vSenhaID   := DMSenhaLiberacao.fdqryTB_LIB_SENHASEN_LIB_ID.AsString;
    vSenhaNome := DMSenhaLiberacao.fdqryTB_LIB_SENHASEN_LIB_NOME_RESPONSAVEL.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMSenhaLiberacao.fdqryTB_LIB_SENHA.State in [dsEdit, dsInsert]) then
        DMSenhaLiberacao.fdqryTB_LIB_SENHA.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMSenhaLiberacao.fdqryTB_LIB_SENHA.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMSenhaLiberacao.fdqryTB_LIB_SENHA;
      UClassAuditoria.AuditarQuery('TB_SENHA_LIBERACAO', 'SENHAS', vSenhaID, vSenhaNome, Acao, getNow, QryAnterior, QryNovo, DMSenhaLiberacao.transSenhaLiberacao, TGlobal.GetInstance.UsuId);
    end;
    // Comitar
    if (DMSenhaLiberacao.transSenhaLiberacao.Active) then
      DMSenhaLiberacao.transSenhaLiberacao.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMSenhaLiberacao.fdqryTB_LIB_SENHA.State in [dsEdit]) then
      DMSenhaLiberacao.fdqryTB_LIB_SENHA.Cancel;
    if (DMSenhaLiberacao.transSenhaLiberacao.Active) then
      DMSenhaLiberacao.transSenhaLiberacao.Rollback;
  end;
  UClassSenhaLiberacao.FecharQueryLookup;
  // Fechar Querys Financeiro
  DMSenhaLiberacao.fdqryTB_LIB_SENHA.Close;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;


procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMSenhaLiberacao.fdqryLISTA_LIB_SENHA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMSenhaLiberacao.fdqryLISTA_LIB_SENHA);
  DMSenhaLiberacao.fdqryLISTA_LIB_SENHA.SQL.Clear;
  DMSenhaLiberacao.fdqryLISTA_LIB_SENHA.SQL.Add(SqlPadrao);
  DMSenhaLiberacao.fdqryLISTA_LIB_SENHA.SQL.Add(' where ( tb_senha_liberacao.sen_lib_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  if (pValor <> EmptyStr) then
    DMSenhaLiberacao.fdqryLISTA_LIB_SENHA.SQL.Add(' and (UPPER(' + pCampo + ') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%' + pValor, pValor)) + '%') + ')');
  DMSenhaLiberacao.fdqryLISTA_LIB_SENHA.SQL.Add(' order by tb_senha_liberacao.sen_lib_id desc ');
  DMSenhaLiberacao.fdqryLISTA_LIB_SENHA.Open();
end;

function RetornarDadosSenha(pSenha: string): TSenhaConfiguracao;
var
  Query: TFDQuery;
  objSenha: TSenhaConfiguracao;
begin
  objSenha := TSenhaConfiguracao.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMSenhaLiberacao.transSenhaLiberacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                    ');
    Query.SQL.Add('    tb_senha_liberacao.sen_lib_empresa,                   ');
    Query.SQL.Add('    tb_senha_liberacao.sen_lib_id,                        ');
    Query.SQL.Add('    tb_senha_liberacao.sen_lib_usuario,                   ');
    Query.SQL.Add('    tb_senha_liberacao.sen_lib_nome_responsavel,          ');
    Query.SQL.Add('    tb_senha_liberacao.sen_lib_senha,                     ');
    Query.SQL.Add('    tb_senha_liberacao.sen_lib_data_cadastro,             ');
    Query.SQL.Add('    tb_senha_liberacao.sen_lib_confirmacao_senha,         ');
    Query.SQL.Add('    tb_senha_liberacao.sen_lib_status                     ');
    Query.SQL.Add('from tb_senha_liberacao                                   ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('   (                                                      ');
    Query.SQL.Add('      (tb_senha_liberacao.sen_lib_empresa = :sen_lib_empresa) ');
    Query.SQL.Add('   and                                                        ');
    Query.SQL.Add('      (tb_senha_liberacao.sen_lib_senha = :sen_lib_senha)     ');
    Query.SQL.Add('   )                                                          ');

    Query.ParamByName('sen_lib_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('sen_lib_senha').AsString := pSenha;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      objSenha.SenId              :=   Query.FieldByName('sen_lib_id').AsInteger;
      objSenha.SenUsuario         :=   Query.FieldByName('sen_lib_usuario').AsInteger;
      objSenha.SenDataCadastro    :=   Query.FieldByName('sen_lib_data_cadastro').AsDateTime;
      objSenha.SenStatus          :=   Trim(Query.FieldByName('sen_lib_status').AsString);
      objSenha.SenNomeResponsavel :=   Trim(Query.FieldByName('sen_lib_nome_responsavel').AsString);
      objSenha.SenSenha           :=   Trim(Query.FieldByName('sen_lib_senha').AsString);
      objSenha.SenConfSenha       :=   Trim(Query.FieldByName('sen_lib_confirmacao_senha').AsString);
    end
    else
      objSenha.FSenId := 0;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := objSenha;
end;

function VerificaDuplicidadeSenha(pSenha : string) : Boolean;
var
  objSenha: TSenhaConfiguracao;
begin
  objSenha := RetornarDadosSenha(DMSenhaLiberacao.fdqryTB_LIB_SENHASEN_LIB_SENHA.AsString);
  try
    if (DMSenhaLiberacao.fdqryTB_LIB_SENHASEN_LIB_ID.AsInteger <> objSenha.SenId) and (objsenha.SenId > 0) then
    begin
      Result := True;
      raise Exception.Create('Senha já cadastrada! Por favor entre com uma senha diferente!');
    end
    else
      Result := False;
  finally
    objSenha.Free;
  end;
end;

procedure AbrirQueryImpressaoCartao(pID: Integer);
begin
  DMSenhaLiberacao.fdqryCARTAO_SENHA.Close();
  DMSenhaLiberacao.fdqryCARTAO_SENHA.ParamByName('sen_lib_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSenhaLiberacao.fdqryCARTAO_SENHA.ParamByName('sen_lib_id').AsInteger := pID;
  DMSenhaLiberacao.fdqryCARTAO_SENHA.Open();
end;

end.
