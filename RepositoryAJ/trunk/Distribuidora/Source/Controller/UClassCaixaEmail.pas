unit UClassCaixaEmail;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, System.SysUtils, UDMBase, UClassAuditoria, System.Classes;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure AbrirQuery(pAbertura: TParametro);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);

  procedure AbrirQueryListaItem(pAbertura: TParametro);

  procedure AbrirQueryListaCliente;
  procedure FecharQueryListaCliente;
  procedure IncluirListaClientes();
  procedure ExcluirListaClientes(pCodigo: integer; pCliente: Integer = 0);
  function ValidarEMail(aStr: string): Boolean;
  procedure EnviarEmailCliente(pAssunto, pMensagem: string; pListaDestinatarios: TStringList);

  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;
    QryAnteriorHospede, QryNovoHospede: TFDQuery;
    QryAnteriorProd, QryNovoProd: TFDQuery;
    QryAnteriorConf, QryNovoConf: TFDQuery;
    vAcaoConf: string;

implementation

uses UDMCaixaEmail, UDMHospedagem;

procedure AbrirQueryLista();
begin
  DMCaixaEmail.fdqryLISTA_CX_EMAIL.ParamByName('cxe_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCaixaEmail.fdqryLISTA_CX_EMAIL.Open();
end;

procedure FecharQueryLista();
begin
  DMCaixaEmail.fdqryLISTA_CX_EMAIL.Close;
  if (DMCaixaEmail.fdtrnsCaixaEmail.Active) then
    DMCaixaEmail.fdtrnsCaixaEmail.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  UClassCaixaEmail.AbrirQueryListaItem(pAbertura);

  DMCaixaEmail.fdqryTB_CX_EMAIL.Close;
  DMCaixaEmail.fdqryTB_CX_EMAIL.ParamByName('cxe_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCaixaEmail.fdqryTB_CX_EMAIL.ParamByName('cxe_id').AsInteger := pAbertura.pInteger01;
  DMCaixaEmail.fdqryTB_CX_EMAIL.Open;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMCaixaEmail.fdtrnsCaixaEmail.StartTransaction;
  DMCaixaEmail.fdqryTB_CX_EMAIL.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMCaixaEmail.fdqryTB_CX_EMAIL.Insert;

    // 3 - Buscar o ultimo sequencial
    DMCaixaEmail.fdqryTB_CX_EMAILCXE_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMCaixaEmail.fdqryTB_CX_EMAILCXE_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_CAIXA_EMAIL');

    // 4 - Preecher os campos chave
    DMCaixaEmail.fdqryTB_CX_EMAILCXE_DATA_ENVIO.AsDateTime := getNow;
    DMCaixaEmail.fdqryTB_CX_EMAILCXE_USUARIO.AsInteger     := TGlobal.GetInstance.UsuId;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMCaixaEmail.fdqryTB_CX_EMAIL.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMCaixaEmail.fdtrnsCaixaEmail;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMCaixaEmail.fdqryTB_CX_EMAIL.SQL.Text;
    QryAnterior.ParamByName('cxe_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('cxe_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

  end;
  if (Acao = 'C') or (Acao = 'V') or (Acao = 'E') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vAudID, vAudDesc: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vAudID := DMCaixaEmail.fdqryTB_CX_EMAILCXE_ID.AsString;
    vAudDesc := DMCaixaEmail.fdqryTB_CX_EMAILCXE_ASSUNTO.AsString;
    if (Acao = 'I') or (Acao = 'V') then
    begin
      if (DMCaixaEmail.fdqryTB_CX_EMAIL.State in [dsEdit, dsInsert]) then
        DMCaixaEmail.fdqryTB_CX_EMAIL.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Cliente das Empresas que herdam dessa
      UClassCaixaEmail.ExcluirListaClientes(DMCaixaEmail.fdqryTB_CX_EMAILCXE_ID.AsInteger);
      DMCaixaEmail.fdqryTB_CX_EMAIL.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMCaixaEmail.fdqryTB_CX_EMAIL;
      UClassAuditoria.AuditarQuery('TB_CAIXA_EMAIL',
                                   'CAIXA DE E-MAIL',
                                   vAudID,
                                   vAudDesc,
                                   Acao,
                                   getNow,
                                   QryAnterior,
                                   QryNovo,
                                   DMCaixaEmail.fdtrnsCaixaEmail,
                                   TGlobal.GetInstance.UsuId);
    end;
    if (DMCaixaEmail.fdtrnsCaixaEmail.Active) then
      DMCaixaEmail.fdtrnsCaixaEmail.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMCaixaEmail.fdqryTB_CX_EMAIL.State in [dsEdit, dsInsert]) then
      DMCaixaEmail.fdqryTB_CX_EMAIL.Cancel;
    if (DMCaixaEmail.fdtrnsCaixaEmail.Active) then
      DMCaixaEmail.fdtrnsCaixaEmail.Rollback;
  end;
  DMCaixaEmail.fdqryTB_CX_EMAIL.Close;
end;

procedure AbrirQueryListaItem(pAbertura: TParametro);
begin
  // Abrir Query para manutenção dos Itens do bordero
  DMCaixaEmail.fdqryLISTA_ENVIADOS.Close;
  DMCaixaEmail.fdqryLISTA_ENVIADOS.ParamByName('cxee_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCaixaEmail.fdqryLISTA_ENVIADOS.ParamByName('cxee_caixa_email').AsInteger := pAbertura.pInteger01;
  DMCaixaEmail.fdqryLISTA_ENVIADOS.Open;
end;

procedure AbrirQueryListaCliente;
begin
  DMCaixaEmail.fdqryLISTA_CLIENTES.Close;
  DMCaixaEmail.fdqryLISTA_CLIENTES.ParamByName('cli_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCaixaEmail.fdqryLISTA_CLIENTES.Open();
end;

procedure FecharQueryListaCliente;
begin
  DMCaixaEmail.fdqryLISTA_CLIENTES.Close;
  if (DMCaixaEmail.fdtrnsCaixaEmail.Active) then
    DMCaixaEmail.fdtrnsCaixaEmail.Commit;
end;

// Incluir Recebimento no Borderô
procedure IncluirListaClientes();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DmBase.fdconBase;
    Query.Transaction := DMCaixaEmail.fdtrnsCaixaEmail;
    DMCaixaEmail.fdqryLISTA_CLIENTES.First;
    while (not(DMCaixaEmail.fdqryLISTA_CLIENTES.Eof)) do
    begin

      if ValidarEMail(DMCaixaEmail.fdqryLISTA_CLIENTESCLI_EMAIL.AsString) then
      begin
        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add('insert into tb_caixa_email_enviados (cxee_empresa,               ');
        Query.SQL.Add('                                     cxee_caixa_email,           ');
        Query.SQL.Add('                                     cxee_cliente,               ');
        Query.SQL.Add('                                     cxee_enviado)               ');
        Query.SQL.Add('values                              (:cxee_empresa,              ');
        Query.SQL.Add('                                     :cxee_caixa_email,          ');
        Query.SQL.Add('                                     :cxee_cliente,              ');
        Query.SQL.Add('                                     :cxee_enviado)              ');
        Query.ParamByName('cxee_empresa').AsInteger     := TGlobal.GetInstance.EmpId;
        Query.ParamByName('cxee_caixa_email').AsInteger := DMCaixaEmail.fdqryTB_CX_EMAILCXE_ID.AsInteger;
        Query.ParamByName('cxee_cliente').AsInteger     :=  DMCaixaEmail.fdqryLISTA_CLIENTESCLI_ID.AsInteger;
        Query.ParamByName('cxee_enviado').AsString      :=  'N';
        Query.ExecSQL;
      end;

      DMCaixaEmail.fdqryLISTA_CLIENTES.Next;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirListaClientes(pCodigo: integer; pCliente: Integer = 0);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCaixaEmail.fdtrnsCaixaEmail;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_caixa_email_enviados          ');
    Query.SQL.Add(' where (cxee_empresa = :cxee_empresa) and     ');
    Query.SQL.Add('      (cxee_caixa_email = :cxee_caixa_email)  ');

    if (pCliente > 0) then
    begin
      Query.SQL.Add('  and (cxee_cliente = :cxee_cliente)          ');
      Query.ParamByName('cxee_cliente').AsInteger := pCliente;
    end;

    Query.ParamByName('cxee_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cxee_caixa_email').AsInteger := pCodigo;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function ValidarEMail(aStr: string): Boolean;
begin
 aStr := Trim(UpperCase(aStr));
 if Pos('@', aStr) > 1 then
 begin
   Delete(aStr, 1, pos('@', aStr));
   Result := (Length(aStr) > 0) and (Pos('.', aStr) > 2);
 end
 else
   Result := False;
end;

procedure EnviarEmailCliente(pAssunto, pMensagem: string; pListaDestinatarios: TStringList);
var
  i: integer;
begin
  try
    // Enviar Email
    DMCaixaEmail.ACBrMail.Clear;
    DMCaixaEmail.ACBrMail.Host := DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_EMAIL_HOST.AsString;
    DMCaixaEmail.ACBrMail.Port := DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_EMAIL_PORTA.AsString;
    DMCaixaEmail.ACBrMail.Username := DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_EMAIL_USUARIO.AsString;
    DMCaixaEmail.ACBrMail.Password := DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_EMAIL_SENHA.AsString;
    DMCaixaEmail.ACBrMail.From := DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_EMAIL_USUARIO.AsString;
    DMCaixaEmail.ACBrMail.SetSSL := (DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_EMAIL_SSL.AsString = 'S');
    DMCaixaEmail.ACBrMail.SetTLS := (DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_EMAIL_TSL.AsString = 'S');
    DMCaixaEmail.ACBrMail.ReadingConfirmation := (DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_EMAIL_CONFIRMA.AsString = 'S');
    DMCaixaEmail.ACBrMail.UseThread := False;
    DMCaixaEmail.ACBrMail.Subject := pAssunto;
    DMCaixaEmail.ACBrMail.AltBody.Text := pMensagem;
    DMCaixaEmail.ACBrMail.Body.Text := pMensagem;

    for i := 0 to pListaDestinatarios.Count -1 do
    begin
      DMCaixaEmail.ACBrMail.AddAddress(pListaDestinatarios[i]);
    end;

    DMCaixaEmail.ACBrMail.Send(false);
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Enviar Email: ' + E.Message);
    end;
  end;
end;

end.
