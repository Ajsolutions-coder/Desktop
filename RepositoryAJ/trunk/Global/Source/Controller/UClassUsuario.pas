unit UClassUsuario;

interface

uses UClassGlobal, UDMUsuario, DB, FireDAC.Comp.Client, UDMBase, SysUtils, Dialogs, Controls, UClassEmpresa;

Type
  TUsuario = Class
  Protected
    FUsuId: Integer;
    FUsuNome: String;
    FUsuLogin: String;
    FUsuSenha: String;
    FUsuVendedor: Integer;
    FUsuDescMax: Currency;
    FUsuTipoDescMax: String;
    FUsuEmailHost: string;
    FUsuEmailPorta: string;
    FUsuEmailUsuario: string;
    FUsuEmailSenha: string;
    FUsuEmailNome: string;
    FUsuEmailAssunto: string;
    FUsuEmailSSL: string;
    FUsuEmailTSL: string;
    FUsuEmailConfirma: string;
    FUsuEmailThread: string;
    FUsuEmailReplay: string;
    FUsuEmailReplayNome: string;

  Published
    property UsuId : Integer read FUsuId write FUsuId;
    property UsuNome : string read FUsuNome write FUsuNome;
    property UsuLogin : string read FUsuLogin write FUsuLogin;
    property UsuSenha : string read FUsuSenha write FUsuSenha;
    property UsuVendedor : Integer read FUsuVendedor write FUsuVendedor;
    property UsuDescMax : Currency read FUsuDescMax write FUsuDescMax;
    property UsuTipoDescMax : string read FUsuTipoDescMax write FUsuTipoDescMax;
    property UsuEmailHost: string read FUsuEmailHost write FUsuEmailHost;
    property UsuEmailPorta: string read FUsuEmailPorta write FUsuEmailPorta;
    property UsuEmailUsuario: string read FUsuEmailUsuario write FUsuEmailUsuario;
    property UsuEmailSenha: string read FUsuEmailSenha write FUsuEmailSenha;
    property UsuEmailNome: string read FUsuEmailNome write FUsuEmailNome;
    property UsuEmailAssunto: string read FUsuEmailAssunto write FUsuEmailAssunto;
    property UsuEmailSSL: string read FUsuEmailSSL write FUsuEmailSSL;
    property UsuEmailTSL: string read FUsuEmailTSL write FUsuEmailTSL;
    property UsuEmailConfirma: string read FUsuEmailConfirma write FUsuEmailConfirma;
    property UsuEmailThread: string read FUsuEmailThread write FUsuEmailThread;
    property UsuEmailReplay: string read FUsuEmailReplay write FUsuEmailReplay;
    property UsuEmailReplayNome: string read FUsuEmailReplayNome write FUsuEmailReplayNome;
  End;
  TUsuarioLogin = Class
  Protected
    FUsulEmpresa : TEmpresa;
    FUsulId      : Integer;
    FUsulUsuario : TUsuario;
    FUsulDtLogin : TDateTime;
    FUsulDtSaida : TDateTime;
    FUsulNomePC  : string;
    FUsulSerieHD : string;
    FUsulStatus  : string;

  Published
    property UsulEmpresa : TEmpresa  read FUsulEmpresa  write FUsulEmpresa      ;
    property UsulId      : Integer   read FUsulId       write FUsulId      ;
    property UsulUsuario : TUsuario  read FUsulUsuario  write FUsulUsuario ;
    property UsulDtLogin : TDateTime read FUsulDtLogin  write FUsulDtLogin ;
    property UsulDtSaida : TDateTime read FUsulDtSaida  write FUsulDtSaida ;
    property UsulNomePC  : string    read FUsulNomePC   write FUsulNomePC  ;
    property UsulSerieHD : string    read FUsulSerieHD  write FUsulSerieHD ;
    property UsulStatus  : string    read FUsulStatus   write FUsulStatus  ;

  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  function ProximoID(): Integer;
  procedure FiltrarQuery(pCampo, pValor: String; TodaParte: Boolean);
  function RetornarDadosUsuario(pUsuarioId: integer): TUsuario;
  procedure AbrirQueryPesquisa();
  procedure FecharQueryPesquisa();
  procedure AbrirQueryListaLogin(pAbertura: TParametro);
  procedure FecharQueryListaLogin();

  // Permissoes
  procedure AbrirQueryListaPermissoes(pAbertura: TParametro);
  procedure FecharQueryListaPermissoes();
  procedure AbrirQueryPermissoes(pAbertura: TParametro);
  procedure IniciarCadastroPermissoes (Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastroPermissoes(Botao, Acao: string);
  procedure IncluirFormularioPermissao(pFormulario: integer; pIncluir, pAlterar, pExcluir, pCancelar: String);
  procedure MarcarTodos(pCon:String);
  procedure ExcluirUsuarioPermissoes(pUsuario, pEmpresa: integer);
  function VerificarExistenciaUsuario(pUsuario: Integer; pLogin: string): Boolean;

  procedure AbrirQueryHabilitado(pAbertura: TParametro);
  procedure FecharQueryHabilitado();
  procedure MarcarTodosForms(pCon:String);

  procedure ImportarPermissoesPerfil(pPerfil, pUsuario, pEmpresa: Integer);

  // Registro Login
  procedure IncluirUsuarioLogin(pID: integer);
  procedure FinalizarUsuarioLogin();
  procedure CancelarUsuarioLogin(pEmpresa, pId: Integer);
  function RetornarUltimoLogin(): TUsuarioLogin;


implementation


{ TUsuario }

uses UClassUsuPerfil, UClassImpressoras, UDMImpressora;

procedure AbrirQuery(pAbertura: TParametro);
begin
  AbrirQueryListaPermissoes(pAbertura);
  AbrirQueryListaLogin(pAbertura);
  UClassUsuPerfil.AbrirQueryPesquisa;
  UClassImpressoras.AbrirQueryPesquisa;
  DMUsuario.fdqryTB_USUARIO.Close;
  DMUsuario.fdqryTB_USUARIO.ParamByName('usu_id').AsInteger := pAbertura.pInteger01;
  DMUsuario.fdqryTB_USUARIO.Open;
end;

procedure AbrirQueryLista;
begin
  DMUsuario.fdqryLISTA_USUARIO.Close();
  DMUsuario.fdqryLISTA_USUARIO.Open();
  DMUsuario.fdqryLISTA_USUARIO.Filtered := False;
  if TGlobal.GetInstance.Demo then
    DMUsuario.fdqryLISTA_USUARIO.Filter := 'usu_demo = ''S'''
  else
    DMUsuario.fdqryLISTA_USUARIO.Filter := 'usu_demo <> ''S''';

  DMUsuario.fdqryLISTA_USUARIO.Filtered := True;
end;

procedure FecharQueryLista;
begin
  FecharQueryListaPermissoes();
  DMUsuario.fdqryLISTA_USUARIO.Close;
  DMImpressora.fdqryLISTA_IMPRESSORA.Close;
  if (DMUsuario.fdtrnsUsuario.Active) then
    DMUsuario.fdtrnsUsuario.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; TodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMUsuario.fdqryLISTA_USUARIO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMUsuario.fdqryLISTA_USUARIO);
  DMUsuario.fdqryLISTA_USUARIO.SQL.Clear;
  DMUsuario.fdqryLISTA_USUARIO.SQL.Add(SqlPadrao);
  if (pValor <> EmptyStr) then
    DMUsuario.fdqryLISTA_USUARIO.SQL.Add(' where (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(TodaParte, '%'+pValor, pValor))+ '%')+')');
  DMUsuario.fdqryLISTA_USUARIO.SQL.Add(' order by tb_usuario.usu_id desc');
  DMUsuario.fdqryLISTA_USUARIO.Open();
end;

procedure FinalizarCadastro(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMUsuario.fdqryTB_USUARIO.State in [dsEdit, dsInsert]) then
        DMUsuario.fdqryTB_USUARIO.Post;
      if (DMUsuario.fdtrnsUsuario.Active) then
        DMUsuario.fdtrnsUsuario.Commit;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Permissoes
      ExcluirUsuarioPermissoes(DMUsuario.fdqryTB_USUARIOUSU_ID.AsInteger, 0);
      // Excluir Usuairio
      DMUsuario.fdqryTB_USUARIO.Delete;
      if (DMUsuario.fdtrnsUsuario.Active) then
        DMUsuario.fdtrnsUsuario.Commit;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMUsuario.fdqryTB_USUARIO.State in [dsEdit]) then
      DMUsuario.fdqryTB_USUARIO.Cancel;
    if (DMUsuario.fdtrnsUsuario.Active) then
      DMUsuario.fdtrnsUsuario.Rollback;
  end;
  FecharQueryListaPermissoes();
  UClassUsuPerfil.FecharQueryPesquisa;
  DMUsuario.fdqryTB_USUARIO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMUsuario.fdtrnsUsuario.StartTransaction;
  DMUsuario.fdqryTB_USUARIO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMUsuario.fdqryTB_USUARIO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMUsuario.fdqryTB_USUARIOUSU_ID.AsInteger := ProximoID;
    // Informar se é usuario DEMO
    if (TGlobal.GetInstance.Demo) then
      DMUsuario.fdqryTB_USUARIOUSU_DEMO.AsString := 'S'
    else
      DMUsuario.fdqryTB_USUARIOUSU_DEMO.AsString := 'N';

    // 4 - Preecher os campos chave

    // 5 - Aplicar um commit não cíclico
    //DMCliente.fdqryCliente.Post;
    //if (DMCliente.fdtrnsCliente.Active) then
    //  DMCliente.fdtrnsCliente.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    //DMCliente.fdqryCliente.Edit;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMUsuario.fdqryTB_USUARIO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function ProximoID: Integer;
var
  Query: TFDQuery;
  proximo_id: Integer;
begin
  proximo_id := 1;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMUsuario.fdtrnsUsuario;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select max(tb_usuario.usu_id) + 1 PROXIMO_ID from tb_usuario ');
    Query.Open;
    if (Query.RecordCount > 0)and(Query.FieldByName('PROXIMO_ID').AsInteger <>0) then
      proximo_id := Query.FieldByName('PROXIMO_ID').AsInteger;
    if (DMUsuario.fdtrnsUsuario.Active) then
      DMUsuario.fdtrnsUsuario.Commit;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

function RetornarDadosUsuario(pUsuarioId: integer): TUsuario;
var
  Query: TFDQuery;
  Usuario: TUsuario;
begin
  Usuario := TUsuario.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMUsuario.fdtrnsUsuario;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                            ');
    Query.SQL.Add('      tb_usuario.usu_id,                                          ');
    Query.SQL.Add('      tb_usuario.usu_nome,                                        ');
    Query.SQL.Add('      tb_usuario.usu_login,                                       ');
    Query.SQL.Add('      tb_usuario.usu_senha,                                       ');
    Query.SQL.Add('      tb_usuario.usu_privilegio_administrador,                    ');
    Query.SQL.Add('      tb_usuario.usu_email_host,                                  ');
    Query.SQL.Add('      tb_usuario.usu_email_porta,                                 ');
    Query.SQL.Add('      tb_usuario.usu_email_login,                                 ');
    Query.SQL.Add('      tb_usuario.usu_email_nome,                                  ');
    Query.SQL.Add('      tb_usuario.usu_email_senha,                                 ');
    Query.SQL.Add('      tb_usuario.usu_email_assunto,                               ');
    Query.SQL.Add('      tb_usuario.usu_email_ssl,                                   ');
    Query.SQL.Add('      tb_usuario.usu_email_tsl,                                   ');
    Query.SQL.Add('      tb_usuario.usu_email_confirma,                              ');
    Query.SQL.Add('      tb_usuario.usu_email_thread,                                ');
    Query.SQL.Add('      tb_usuario.usu_email_replay,                                ');
    Query.SQL.Add('      tb_usuario.usu_email_replay_nome,                           ');
    Query.SQL.Add('      coalesce(tb_usuario.usu_vendedor, 0) as usu_vendedor,       ');
    Query.SQL.Add('      coalesce(tb_usuario.usu_impressora, 0) as usu_impressora    ');
    Query.SQL.Add('    from tb_usuario                                               ');
    Query.SQL.Add('    where                                                         ');
    Query.SQL.Add('      (tb_usuario.usu_id = :Usu_Id)                               ');
    Query.ParamByName('Usu_Id').AsInteger := pUsuarioId;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Usuario.UsuId          := Query.FieldByName('usu_id').AsInteger;
      Usuario.UsuVendedor    := Query.FieldByName('usu_vendedor').AsInteger;
      Usuario.UsuNome        := Trim(Query.FieldByName('usu_nome').AsString);
      Usuario.UsuLogin       := Trim(Query.FieldByName('usu_login').AsString);
      Usuario.UsuEmailHost     := Trim(Query.FieldByName('usu_email_host').AsString);
      Usuario.UsuEmailPorta    := Trim(Query.FieldByName('usu_email_porta').AsString);
      Usuario.UsuEmailUsuario  := Trim(Query.FieldByName('usu_email_login').AsString);
      Usuario.UsuEmailNome     := Trim(Query.FieldByName('usu_email_nome').AsString);
      Usuario.UsuEmailSenha    := Trim(Query.FieldByName('usu_email_senha').AsString);
      Usuario.UsuEmailAssunto  := Trim(Query.FieldByName('usu_email_assunto').AsString);
      Usuario.UsuEmailSSL      := Trim(Query.FieldByName('usu_email_ssl').AsString);
      Usuario.UsuEmailTSL      := Trim(Query.FieldByName('usu_email_tsl').AsString);
      Usuario.UsuEmailConfirma := Trim(Query.FieldByName('usu_email_confirma').AsString);
      Usuario.UsuEmailThread   := Trim(Query.FieldByName('usu_email_thread').AsString);
      Usuario.UsuEmailReplay   := Trim(Query.FieldByName('usu_email_replay').AsString);
      Usuario.UsuEmailReplayNome := Trim(Query.FieldByName('usu_email_replay_nome').AsString);
    end
    else
    begin
      Usuario.UsuId := 0;
      Usuario.UsuEmailHost := '';
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := Usuario;
end;

// Permissoes

procedure AbrirQueryListaPermissoes(pAbertura: TParametro);
begin
  DMUsuario.fdqryLISTA_USU_PERMISSOES.ParamByName('uper_usuario').AsInteger := pAbertura.pInteger01;
  DMUsuario.fdqryLISTA_USU_PERMISSOES.Open;
end;

procedure FecharQueryListaPermissoes();
begin
  DMUsuario.fdqryLISTA_USU_PERMISSOES.Close;
end;

procedure AbrirQueryPermissoes(pAbertura: TParametro);
begin
  UClassEmpresa.AbrirQueryLista();
  DMUsuario.fdqryTB_USU_PERMISSOES.Close;
  DMUsuario.fdqryTB_USU_PERMISSOES.ParamByName('uper_usuario').AsInteger := pAbertura.pInteger01;
  DMUsuario.fdqryTB_USU_PERMISSOES.ParamByName('uper_empresa').AsInteger := pAbertura.pInteger02;
  DMUsuario.fdqryTB_USU_PERMISSOES.Open;
end;

procedure IniciarCadastroPermissoes (Acao: string; pAbertura: TParametro);
var
  vIdUsuario: Integer;
begin
  DMUsuario.fdqryTB_USU_PERMISSOES.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    vIdUsuario := pAbertura.pInteger01;
    pAbertura.pInteger01 := 0;
    pAbertura.pInteger02 := 0;
    AbrirQueryPermissoes(pAbertura);

    // 2 - Incluir o novo registro
    DMUsuario.fdqryTB_USU_PERMISSOES.Insert;

    // 3 - Preecher os campos chave
    DMUsuario.fdqryTB_USU_PERMISSOESUPER_USUARIO.AsInteger := vIdUsuario;

    // 5 - Aplicar um commit não cíclico
    //DMCliente.fdqryCliente.Post;
    //if (DMCliente.fdtrnsCliente.Active) then
    //  DMCliente.fdtrnsCliente.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    //DMCliente.fdqryCliente.Edit;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryPermissoes(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMUsuario.fdqryTB_USU_PERMISSOES.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryPermissoes(pAbertura);
  end;
end;

procedure FinalizarCadastroPermissoes(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (DMUsuario.fdqryTB_USU_PERMISSOES.State in [dsEdit, dsInsert]) then
        DMUsuario.fdqryTB_USU_PERMISSOES.Post;
      if (DMUsuario.fdqryTB_USU_PERMISSOES.Active) then
        DMUsuario.fdtrnsUsuario.CommitRetaining;
    end
    else
    if (Acao = 'E') then
    begin
      DMUsuario.fdqryTB_USU_PERMISSOES.First;
      while (not (DMUsuario.fdqryTB_USU_PERMISSOES.Eof)) do
      begin
        DMUsuario.fdqryTB_USU_PERMISSOES.First;
        DMUsuario.fdqryTB_USU_PERMISSOES.Delete;
      end;
      if (DMUsuario.fdtrnsUsuario.Active) then
        DMUsuario.fdtrnsUsuario.CommitRetaining;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'E') or (Acao = 'A') or (Acao = 'V')or (Acao = 'I')then
    begin
      if (DMUsuario.fdqryTB_USU_PERMISSOES.State in [dsEdit, dsInsert]) then
        DMUsuario.fdqryTB_USU_PERMISSOES.Cancel;
      if (DMUsuario.fdtrnsUsuario.Active) then
        DMUsuario.fdtrnsUsuario.RollbackRetaining;
    end;
  end;
  DMUsuario.fdqryTB_USU_PERMISSOES.Close;
  UClassUsuario.FecharQueryListaLogin;
  UClassEmpresa.FecharQueryLista;

end;

procedure IncluirFormularioPermissao(pFormulario: integer; pIncluir, pAlterar, pExcluir, pCancelar: String);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMUsuario.fdtrnsUsuario;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('insert into TB_USU_PERMISSOES (UPER_USUARIO,        ');
    Query.SQL.Add('                               UPER_EMPRESA,        ');
    Query.SQL.Add('                               UPER_FORMULARIO,     ');
    Query.SQL.Add('                               UPER_INCLUIR,        ');
    Query.SQL.Add('                               UPER_ALTERAR,        ');
    Query.SQL.Add('                               UPER_EXCLUIR,        ');
    Query.SQL.Add('                               UPER_CANCELAR)       ');
    Query.SQL.Add('                      values (:UPER_USUARIO,        ');
    Query.SQL.Add('                              :UPER_EMPRESA,        ');
    Query.SQL.Add('                              :UPER_FORMULARIO,     ');
    Query.SQL.Add('                              :UPER_INCLUIR,        ');
    Query.SQL.Add('                              :UPER_ALTERAR,        ');
    Query.SQL.Add('                              :UPER_EXCLUIR,        ');
    Query.SQL.Add('                              :UPER_CANCELAR)       ');

    Query.ParamByName('UPER_USUARIO').AsInteger := DMUsuario.fdqryTB_USU_PERMISSOESUPER_USUARIO.AsInteger;
    Query.ParamByName('UPER_EMPRESA').AsInteger := DMUsuario.fdqryTB_USU_PERMISSOESUPER_EMPRESA.AsInteger;
    Query.ParamByName('UPER_FORMULARIO').AsInteger := pFormulario;
    Query.ParamByName('UPER_INCLUIR').AsString := pIncluir;
    Query.ParamByName('UPER_ALTERAR').AsString := pAlterar;
    Query.ParamByName('UPER_EXCLUIR').AsString := pExcluir;
    Query.ParamByName('UPER_CANCELAR').AsString := pCancelar;
    Query.ExecSQL;
    if (DMUsuario.fdtrnsUsuario.Active) then
      DMUsuario.fdtrnsUsuario.CommitRetaining;

  finally
    FreeAndNil(Query);
  end;
end;

procedure MarcarTodos(pCon:String);
begin
  DMUsuario.fdqryTB_USU_PERMISSOES.First;
  while (not (DMUsuario.fdqryTB_USU_PERMISSOES.Eof)) do
  begin
    DMUsuario.fdqryTB_USU_PERMISSOES.Edit;
    DMUsuario.fdqryTB_USU_PERMISSOES.FieldByName('uper_incluir').Value:=pCon;
    DMUsuario.fdqryTB_USU_PERMISSOES.FieldByName('uper_excluir').Value:=pCon;
    DMUsuario.fdqryTB_USU_PERMISSOES.FieldByName('uper_alterar').Value:=pCon;
    DMUsuario.fdqryTB_USU_PERMISSOES.FieldByName('uper_cancelar').Value:=pCon;
    DMUsuario.fdqryTB_USU_PERMISSOES.post;
    DMUsuario.fdqryTB_USU_PERMISSOES.Next;
  end;
  if (DMUsuario.fdtrnsUsuario.Active) then
    DMUsuario.fdtrnsUsuario.CommitRetaining;
end;

procedure ExcluirUsuarioPermissoes(pUsuario, pEmpresa: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMUsuario.fdtrnsUsuario;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_USU_PERMISSOES        ');
    Query.SQL.Add(' where (uper_usuario = :uper_usuario) ');
    if (pEmpresa > 0) then
      Query.SQL.Add(' and (uper_empresa = :uper_empresa) ');
    Query.ParamByName('uper_usuario').AsInteger := pUsuario;
    if (pEmpresa > 0) then
      Query.ParamByName('uper_empresa').AsInteger := pEmpresa;
    Query.ExecSQL;
    if (DMUsuario.fdtrnsUsuario.Active) then
      DMUsuario.fdtrnsUsuario.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

function VerificarExistenciaUsuario(pUsuario: Integer; pLogin: string): Boolean;
var
  Query: TFDQuery;
  vExiste: Boolean;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMUsuario.fdtrnsUsuario;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select tb_usuario.usu_login from tb_usuario ');
    Query.SQL.Add(' where (tb_usuario.usu_login = :usu_login) ');
    Query.SQL.Add('   and (tb_usuario.usu_id <> :usu_id) ');
    Query.ParamByName('usu_login').AsString := pLogin;
    Query.ParamByName('usu_id').AsInteger := pUsuario;
    Query.Open;
    if (Query.RecordCount > 0) then
      vExiste := True
    else
      vExiste := False;

    Result := vExiste;

    if (DMUsuario.fdtrnsUsuario.Active) then
      DMUsuario.fdtrnsUsuario.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryHabilitado(pAbertura: TParametro);
begin
  DMUsuario.fdqryTB_FORMULARIO_HABILITADO.Close;
  DMUsuario.fdqryTB_FORMULARIO_HABILITADO.ParamByName('form_habilitar').AsString := 'S';
  DMUsuario.fdqryTB_FORMULARIO_HABILITADO.ParamByName('uper_usuario').AsInteger := pAbertura.pInteger01;
  DMUsuario.fdqryTB_FORMULARIO_HABILITADO.ParamByName('uper_empresa').AsInteger := pAbertura.pInteger02;
  DMUsuario.fdqryTB_FORMULARIO_HABILITADO.Open;
end;

procedure FecharQueryHabilitado();
begin
  DMUsuario.fdqryTB_FORMULARIO_HABILITADO.Close;
  if (DMUsuario.fdtrnsUsuario.Active) then
    DMUsuario.fdtrnsUsuario.CommitRetaining;
end;

procedure MarcarTodosForms(pCon:String);
begin
  DMUsuario.fdqryTB_FORMULARIO_HABILITADO.First;
  while (not (DMUsuario.fdqryTB_FORMULARIO_HABILITADO.Eof)) do
  begin
    DMUsuario.fdqryTB_FORMULARIO_HABILITADO.Edit;
    DMUsuario.fdqryTB_FORMULARIO_HABILITADO.FieldByName('form_escolher').Value:=pCon;
    DMUsuario.fdqryTB_FORMULARIO_HABILITADO.post;
    DMUsuario.fdqryTB_FORMULARIO_HABILITADO.Next;
  end;
  if (DMUsuario.fdtrnsUsuario.Active) then
     DMUsuario.fdtrnsUsuario.CommitRetaining;
end;

procedure ImportarPermissoesPerfil(pPerfil, pUsuario, pEmpresa: Integer);
var
  QueryPerfil: TFDQuery;
  vForm: integer;
  vIncluir, vAlterar, vExcluir, vCancelar: String;
begin
  QueryPerfil := TFDQuery.Create(nil);
  try
    // Selecionar Permissoes Perfil
    QueryPerfil.Connection := DMBase.fdconBase;
    QueryPerfil.Transaction := DMUsuario.fdtrnsUsuario;
    QueryPerfil.Close;
    QueryPerfil.SQL.Clear;
    QueryPerfil.SQL.Add(' select                                                        ');
    QueryPerfil.SQL.Add('     tb_usu_perfil_form.uplf_formulario,                       ');
    QueryPerfil.SQL.Add('     tb_usu_perfil_form.uplf_incluir,                          ');
    QueryPerfil.SQL.Add('     tb_usu_perfil_form.uplf_alterar,                          ');
    QueryPerfil.SQL.Add('     tb_usu_perfil_form.uplf_excluir,                          ');
    QueryPerfil.SQL.Add('     tb_usu_perfil_form.uplf_cancelar                          ');
    QueryPerfil.SQL.Add(' from tb_usu_perfil_form                                       ');
    QueryPerfil.SQL.Add(' where                                                         ');
    QueryPerfil.SQL.Add('    (                                                          ');
    QueryPerfil.SQL.Add('       (tb_usu_perfil_form.uplf_usu_perfil = :uplf_usu_perfil) ');
    QueryPerfil.SQL.Add('    )                                                          ');
    QueryPerfil.ParamByName('uplf_usu_perfil').AsInteger := pPerfil;
    QueryPerfil.Open;
    // Se Perfil não possuir permissoes retorna mesnsagem
    if (QueryPerfil.RecordCount = 0) then
      raise Exception.Create('Perfil não possui permissões a serem importadas');

    // Se já houver Formulários na permissão do Usuário pedir confirmação para continuar
    if (DMUsuario.fdqryTB_USU_PERMISSOES.RecordCount > 0) then
    begin
      if (MessageDlg('Os Formulários já incluídos serão deletados e o Perfil restaurado. Deseja Continuar?', mtConfirmation, [mbYes, mbCancel], 0) = mrCancel) then
        Exit
      else
        UClassUsuario.ExcluirUsuarioPermissoes(DMUsuario.fdqryTB_USUARIOUSU_ID.AsInteger, DMUsuario.fdqryTB_USU_PERMISSOESUPER_EMPRESA.AsInteger);
    end;
    // Varrer Query Perfil
    QueryPerfil.First;
    while (not(QueryPerfil.Eof)) do
    begin
      vForm     := QueryPerfil.FieldByName('uplf_formulario').AsInteger;
      vIncluir  := QueryPerfil.FieldByName('uplf_incluir').AsString;
      vAlterar  := QueryPerfil.FieldByName('uplf_alterar').AsString;
      vExcluir  := QueryPerfil.FieldByName('uplf_excluir').AsString;
      vCancelar := QueryPerfil.FieldByName('uplf_cancelar').AsString;
      UClassUsuario.IncluirFormularioPermissao(vForm, vIncluir, vAlterar, vExcluir, vCancelar);
      QueryPerfil.Next;
    end;
    if (DMUsuario.fdtrnsUsuario.Active) then
      DMUsuario.fdtrnsUsuario.CommitRetaining;
  finally
    FreeAndNil(QueryPerfil);
  end;
end;

procedure AbrirQueryPesquisa;
begin
  DMUsuario.fdqryPESQUISA_USUARIO.Open();
end;

procedure FecharQueryPesquisa;
begin
  DMUsuario.fdqryPESQUISA_USUARIO.Close;
  if (DMUsuario.fdtrnsUsuario.Active) then
    DMUsuario.fdtrnsUsuario.Commit;
end;

procedure AbrirQueryListaLogin(pAbertura: TParametro);
begin
  DMUsuario.fdqryLISTA_USU_LOGIN.Close;
  DMUsuario.fdqryLISTA_USU_LOGIN.ParamByName('usul_usuario').AsInteger := pAbertura.pInteger01;
  DMUsuario.fdqryLISTA_USU_LOGIN.Open;
end;

procedure FecharQueryListaLogin;
begin
  DMUsuario.fdqryLISTA_USU_LOGIN.Close;
end;


// Registro Login
procedure IncluirUsuarioLogin(pID: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMUsuario.fdtrnsUsuario;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_USU_LOGIN (USUL_EMPRESA, USUL_ID, USUL_USUARIO, USUL_DT_LOGIN, USUL_DT_SAIDA, USUL_NOME_PC,               ');
    Query.SQL.Add('                           USUL_SERIE_HD, USUL_IP, USUL_STATUS)                                                           ');
    Query.SQL.Add(' values (:USUL_EMPRESA, :USUL_ID, :USUL_USUARIO, :USUL_DT_LOGIN, :USUL_DT_SAIDA, :USUL_NOME_PC, :USUL_SERIE_HD, :USUL_IP, ');
    Query.SQL.Add('         :USUL_STATUS)                                                                                                    ');
    Query.ParamByName('USUL_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('USUL_ID').AsInteger        := pID;
    Query.ParamByName('USUL_USUARIO').AsInteger   := TGlobal.GetInstance.UsuId;
    Query.ParamByName('USUL_DT_LOGIN').AsDateTime := getNow;
    Query.ParamByName('USUL_DT_SAIDA').Clear;
    Query.ParamByName('USUL_NOME_PC').AsString    := Copy(TGlobal.GetInstance.getNomePC(), 1, 50);
    Query.ParamByName('USUL_SERIE_HD').AsString   := TGlobal.GetInstance.getSerialHD('C');
    Query.ParamByName('USUL_IP').AsString         := TGlobal.GetInstance.getIPLocal();;
    Query.ParamByName('USUL_STATUS').AsString     := 'A';
    Query.ExecSQL;
    if (DMUsuario.fdtrnsUsuario.Active) then
      DMUsuario.fdtrnsUsuario.Commit;
  finally
    FreeAndNil(Query);
  end;
end;

procedure FinalizarUsuarioLogin();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMUsuario.fdtrnsUsuario;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_USU_LOGIN                        ');
    Query.SQL.Add(' set USUL_DT_SAIDA = :USUL_DT_SAIDA,        ');
    Query.SQL.Add('     USUL_STATUS = :USUL_STATUS             ');
    Query.SQL.Add(' where (USUL_EMPRESA = :USUL_EMPRESA) and   ');
    Query.SQL.Add('       (USUL_ID = :USUL_ID)                 ');
    Query.ParamByName('USUL_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('USUL_ID').AsInteger        := TGlobal.GetInstance.UsulID;
    Query.ParamByName('USUL_DT_SAIDA').AsDateTime := getNow ;
    Query.ParamByName('USUL_STATUS').AsString     := 'F';
    Query.ExecSQL;
    if (DMUsuario.fdtrnsUsuario.Active) then
      DMUsuario.fdtrnsUsuario.Commit;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CancelarUsuarioLogin(pEmpresa, pId: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMUsuario.fdtrnsUsuario;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_USU_LOGIN                        ');
    Query.SQL.Add(' set  USUL_STATUS = :USUL_STATUS             ');
    Query.SQL.Add(' where (USUL_EMPRESA = :USUL_EMPRESA) and   ');
    Query.SQL.Add('       (USUL_ID = :USUL_ID)                 ');
    Query.ParamByName('USUL_EMPRESA').AsInteger   := pEmpresa;
    Query.ParamByName('USUL_ID').AsInteger        := pId;
    Query.ParamByName('USUL_STATUS').AsString     := 'C';
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarUltimoLogin(): TUsuarioLogin;
var
  Query: TFDQuery;
  vObjUsuLogin: TUsuarioLogin;
begin
  vObjUsuLogin := TUsuarioLogin.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMUsuario.fdtrnsUsuario;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select  first 1                                   ');
    Query.SQL.Add('     tb_usu_login.usul_empresa,                    ');
    Query.SQL.Add('     tb_usu_login.usul_id,                         ');
    Query.SQL.Add('     tb_usu_login.usul_usuario,                    ');
    Query.SQL.Add('     tb_usu_login.usul_dt_login,                   ');
    Query.SQL.Add('     tb_usu_login.usul_dt_saida,                   ');
    Query.SQL.Add('     tb_usu_login.usul_nome_pc,                    ');
    Query.SQL.Add('     tb_usu_login.usul_serie_hd,                   ');
    Query.SQL.Add('     tb_usu_login.usul_ip,                         ');
    Query.SQL.Add('     tb_usu_login.usul_status                      ');
    Query.SQL.Add(' from tb_usu_login                                 ');
    Query.SQL.Add(' where                                             ');
    Query.SQL.Add('    (                                              ');
    Query.SQL.Add('       (tb_usu_login.usul_status <> ''C'')         ');
    Query.SQL.Add('    )                                              ');
    Query.SQL.Add(' order by tb_usu_login.usul_dt_login desc          ');
    Query.Open();
    if (Query.RecordCount > 0) then
    begin
      vObjUsuLogin.UsulId      := Query.FieldByName('usul_id').AsInteger;
      vObjUsuLogin.UsulUsuario :=  UClassUsuario.RetornarDadosUsuario(Query.FieldByName('usul_usuario').AsInteger);
      vObjUsuLogin.UsulDtLogin := Query.FieldByName('usul_dt_login').AsDateTime;
      vObjUsuLogin.UsulDtSaida := Query.FieldByName('usul_dt_saida').AsDateTime;
      vObjUsuLogin.UsulNomePC  := Copy(Query.FieldByName('usul_nome_pc').AsString, 1, 50);
      vObjUsuLogin.UsulSerieHD := Query.FieldByName('usul_serie_hd').AsString;
    end;

    Result := vObjUsuLogin;
  finally
    FreeAndNil(Query);
  end;
end;

end.
