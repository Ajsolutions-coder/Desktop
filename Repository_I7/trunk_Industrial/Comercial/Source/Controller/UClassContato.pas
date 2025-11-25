unit UClassContato;

interface

uses UDMContato, UClassGlobal, System.SysUtils, FireDAC.Comp.Client, db;

Type
  TContato = Class
  Protected
    FConId: Integer;
    FConNome: string;
    FConTelefone: string;
    FConEmail: string;
    FConCliente: Integer;
    FConFornecedor: Integer;
  Published
    property ConId : Integer read FConId write FConId;
    property ConNome : string read FConNome write FConNome;
    property ConTelefone : string read FConTelefone write FConTelefone;
    property ConEmail : string read FConEmail write FConEmail;
    property ConCliente : Integer read FConCliente write FConCliente;
    property ConFornecedor : Integer read FConFornecedor write FConFornecedor;
  End;

procedure AbrirQueryLista();
procedure FecharQueryLista();
procedure AbrirQueryLookup();
procedure FecharQueryLookup();
procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
procedure FinalizarCadastro(Botao, Acao: string);
procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
function RetornaDadosContato(pContato: Integer): TContato;
function RetornarQueryPesquisa(pCliente: Integer = 0; pFornecedor: integer = 0): TFDQuery;

implementation

uses UClassCidade, UDMBase, UClassAuditoria, UClassCliente, UClassFornecedor;

var
  QryAnterior, QryNovo: TFDQuery;


procedure AbrirQueryLista;
begin
  DMContato.fdqryLISTA_CONTATO.ParamByName('con_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMContato.fdqryLISTA_CONTATO.Open();
end;

procedure FecharQueryLista;
begin
  DMContato.fdqryLISTA_CONTATO.Close;
  if (DMContato.fdtrnsContato.Active) then
    DMContato.fdtrnsContato.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin

  AbrirQueryLookup;

  DMContato.fdqryTB_CONTATO.Close;
  DMContato.fdqryTB_CONTATO.ParamByName('con_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMContato.fdqryTB_CONTATO.ParamByName('con_id').AsInteger := pAbertura.pInteger01;
  DMContato.fdqryTB_CONTATO.Open;

end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMContato.fdtrnsContato.StartTransaction;
  DMContato.fdqryTB_CONTATO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMContato.fdqryTB_CONTATO.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMContato.fdqryTB_CONTATOCON_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMContato.fdqryTB_CONTATOCON_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_CONTATO');

    // 4 - Preecher os campos chave
    DMContato.fdqryTB_CONTATOCON_DT_CADASTRO.AsDateTime := getDate;
    DMContato.fdqryTB_CONTATOCON_STATUS.AsString := 'A';

    if (pAbertura.pInteger02 > 0) then
      DMContato.fdqryTB_CONTATOCON_CLIENTE.AsInteger := pAbertura.pInteger02;

    if (pAbertura.pInteger03 > 0) then
      DMContato.fdqryTB_CONTATOCON_FORNECEDOR.AsInteger := pAbertura.pInteger03;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMContato.fdtrnsContato;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMContato.fdqryTB_CONTATO.SQL.Text;
    QryAnterior.ParamByName('con_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('con_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

     // 2 - Colocar o dataset em modo de edição
    DMContato.fdqryTB_CONTATO.Edit;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vClienteID, vClienteNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vClienteID := DMContato.fdqryTB_CONTATOCON_ID.AsString;
    vClienteNome := DMContato.fdqryTB_CONTATOCON_NOME.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMContato.fdqryTB_CONTATO.State in [dsEdit, dsInsert]) then
      begin
        // Gravar
        DMContato.fdqryTB_CONTATO.Post;
      end;
    end
    else
    if (Acao = 'E') then
    begin
      DMContato.fdqryTB_CONTATO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMContato.fdqryTB_CONTATO;
      UClassAuditoria.AuditarQuery('TB_CONTATO', 'CONTATO', vClienteID, vClienteNome, Acao, getNow, QryAnterior, QryNovo, DMContato.fdtrnsContato, TGlobal.GetInstance.UsuId);
    end;
    // Comitar
    if (DMContato.fdtrnsContato.Active) then
      DMContato.fdtrnsContato.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMContato.fdqryTB_CONTATO.State in [dsEdit]) then
      DMContato.fdqryTB_CONTATO.Cancel;
    if (DMContato.fdtrnsContato.Active) then
      DMContato.fdtrnsContato.Rollback;
  end;
  DMContato.fdqryTB_CONTATO.Close;
  Uclasscontato.FecharQuerylookup;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMContato.fdqryLISTA_CONTATO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMContato.fdqryLISTA_CONTATO);
  DMContato.fdqryLISTA_CONTATO.SQL.Clear;
  DMContato.fdqryLISTA_CONTATO.SQL.Add(SqlPadrao);
  DMContato.fdqryLISTA_CONTATO.SQL.Add(' where ( tb_contato.con_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMContato.fdqryLISTA_CONTATO.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMContato.fdqryLISTA_CONTATO.SQL.Add(' order by tb_contato.con_id desc ');
  DMContato.fdqryLISTA_CONTATO.Open();
end;

function RetornaDadosContato(pContato: Integer): TContato;
var
  Query: TFDQuery;
  vObjContato: TContato;
begin
  vObjContato := TContato.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMContato.fdtrnsContato;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                    ');
    Query.SQL.Add('     tb_contato.con_empresa,                               ');
    Query.SQL.Add('     tb_contato.con_id,                                    ');
    Query.SQL.Add('     tb_contato.con_nome,                                  ');
    Query.SQL.Add('     tb_contato.con_apelido,                               ');
    Query.SQL.Add('     tb_contato.con_cpf,                                   ');
    Query.SQL.Add('     tb_contato.con_rg,                                    ');
    Query.SQL.Add('     tb_contato.con_endereco,                              ');
    Query.SQL.Add('     tb_contato.con_complemento,                           ');
    Query.SQL.Add('     tb_contato.con_numero,                                ');
    Query.SQL.Add('     tb_contato.con_bairro,                                ');
    Query.SQL.Add('     tb_contato.con_cidade,                                ');
    Query.SQL.Add('     tb_contato.con_cep,                                   ');
    Query.SQL.Add('     tb_contato.con_telefone,                              ');
    Query.SQL.Add('     tb_contato.con_celular,                               ');
    Query.SQL.Add('     tb_contato.con_email,                                 ');
    Query.SQL.Add('     tb_contato.con_observacao,                            ');
    Query.SQL.Add('     tb_contato.con_dt_cadastro,                           ');
    Query.SQL.Add('     tb_contato.con_dt_nascimento,                         ');
    Query.SQL.Add('     tb_contato.con_status,                                ');
    Query.SQL.Add('     tb_contato.con_cargo,                                 ');
    Query.SQL.Add('     tb_contato.con_cliente,                               ');
    Query.SQL.Add('     tb_contato.con_fornecedor                             ');
    Query.SQL.Add(' from tb_contato                                           ');
    Query.SQL.Add(' where                                                     ');
    Query.SQL.Add('      (tb_contato.con_empresa  = :con_empresa)             ');
    Query.SQL.Add('   and (tb_contato.con_id = :con_id)                       ');

    Query.ParamByName('con_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('con_id').AsInteger      := pContato;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vObjContato.ConId         := Query.FieldByName('con_id').AsInteger;
      vObjContato.ConNome       := Query.FieldByName('con_nome').AsString;
      vObjContato.ConTelefone   := Query.FieldByName('con_telefone').AsString;
      vObjContato.ConEmail      := Query.FieldByName('con_email').AsString;
      vObjContato.ConCliente    := Query.FieldByName('con_cliente').AsInteger;
      vObjContato.ConFornecedor := Query.FieldByName('con_fornecedor').AsInteger;
    end
    else
      vObjContato.ConId          := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vObjContato;
end;

procedure AbrirQueryLookup();
begin

  UClassCidade.AbrirQueryLista;
  UClassCliente.AbrirQueryPesquisa;
  UClassFornecedor.AbrirQueryPesquisa;

end;

procedure FecharQueryLookup();
begin
   UClassCidade.FecharQueryLista;
   UClassCliente.FecharQueryPesquisa;
   UClassFornecedor.FecharQueryPesquisa;
end;

function RetornarQueryPesquisa(pCliente: Integer = 0; pFornecedor: integer = 0): TFDQuery;
var
  SqlPadrao: string;
begin
  DMContato.fdqryPESQUISAR_CONTATO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMContato.fdqryPESQUISAR_CONTATO);
  DMContato.fdqryPESQUISAR_CONTATO.SQL.Clear;
  DMContato.fdqryPESQUISAR_CONTATO.SQL.Add(SqlPadrao);
  DMContato.fdqryPESQUISAR_CONTATO.SQL.Add(' where (tb_contato.con_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  DMContato.fdqryPESQUISAR_CONTATO.SQL.Add(' and (tb_contato.con_status <> ''I'' )');
  if (pCliente > 0) then
    DMContato.fdqryPESQUISAR_CONTATO.SQL.Add(' and (tb_contato.con_cliente = ' + IntToStr(pCliente)+ ' )');
  if (pFornecedor > 0) then
    DMContato.fdqryPESQUISAR_CONTATO.SQL.Add(' and (tb_contato.con_fornecedor = ' + IntToStr(pFornecedor)+ ' )');
  DMContato.fdqryPESQUISAR_CONTATO.SQL.Add(' order by tb_contato.con_nome');

  Result := DMContato.fdqryPESQUISAR_CONTATO;
end;
end.
