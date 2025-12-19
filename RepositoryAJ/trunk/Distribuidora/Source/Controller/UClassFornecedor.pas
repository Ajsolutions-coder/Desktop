unit UClassFornecedor;

interface

uses UClassGlobal, UDMFornecedor, DB, FireDAC.Comp.Client, UDMBase, SysUtils, UClassCidade;

Type
  TFornecedor = Class
  Protected
    FForId                   : Integer;
    FForRSocialNome          : string;
    FForTipoPessoa           : string;
    FForFantasiaApelido      : string;
    FForCnpjCpf              : string;
    FForIeRg                 : string;
    FForEndereco             : string;
    FForComplemento          : string;
    FForNumero               : string;
    FForBairro               : string;
    FForCidade               : TCidade;
    FForCep                  : string;
    FForTelefone             : string;
    FForFax                  : string;
    FForCelular              : string;
    FForEmail                : string;
    FForContato              : string;
    FForObservacao           : string;
    FForDtCadastro           : TDate;
    FForDtNascimento         : TDate;
    FForStatus               : string;
    FForPlanoContas          : Integer;
    FForDocExterior          : string;
    FForExterior             : string;
    FForMultiplicador        : Currency;
    FForRegimeTributario     : string;
    FForFunrural             : real;

  Published
    property ForId              : Integer read FForId                 write FForId               ;
    property ForRSocialNome     : string  read FForRSocialNome        write FForRSocialNome      ;
    property ForTipoPessoa      : string  read FForTipoPessoa         write FForTipoPessoa       ;
    property ForFantasiaApelido : string  read FForFantasiaApelido    write FForFantasiaApelido  ;
    property ForCnpjCpf         : string  read FForCnpjCpf            write FForCnpjCpf          ;
    property ForIeRg            : string  read FForIeRg               write FForIeRg             ;
    property ForEndereco        : string  read FForEndereco           write FForEndereco         ;
    property ForComplemento     : string  read FForComplemento        write FForComplemento      ;
    property ForNumero          : string  read FForNumero             write FForNumero           ;
    property ForBairro          : string  read FForBairro             write FForBairro           ;
    property ForCidade          : TCidade read FForCidade             write FForCidade           ;
    property ForCep             : string  read FForCep                write FForCep              ;
    property ForTelefone        : string  read FForTelefone           write FForTelefone         ;
    property ForFax             : string  read FForFax                write FForFax              ;
    property ForCelular         : string  read FForCelular            write FForCelular          ;
    property ForEmail           : string  read FForEmail              write FForEmail            ;
    property ForContato         : string  read FForContato            write FForContato          ;
    property ForObservacao      : string  read FForObservacao         write FForObservacao       ;
    property ForDtCadastro      : TDate   read FForDtCadastro         write FForDtCadastro       ;
    property ForDtNascimento    : TDate   read FForDtNascimento       write FForDtNascimento     ;
    property ForStatus          : string  read FForStatus             write FForStatus           ;
    property ForPlanoContas     : Integer read FForPlanoContas        write FForPlanoContas      ;
    property ForDocExterior     : string  read FForDocExterior        write FForDocExterior      ;
    property ForExterior        : string  read FForExterior           write FForExterior         ;
    property ForMultiplicador   : Currency read FForMultiplicador     write FForMultiplicador    ;
    property ForRegimeTributario: string  read FForRegimeTributario   write FForRegimeTributario ;
    property ForFunrural        : real    read FForFunrural           write FForFunrural        ;
  End;
  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure AbrirQueryPesquisa;
  procedure FecharQueryPesquisa;
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function ExisteCNPJCPF(pEmpresa: Integer; pCNPJ: string): Boolean;
  function RetornarDadosFornecedor(pFornecedor: Integer; pCNPJ: string = ''): TFornecedor;
  function IncluirFornecedor(pObjFornecedor: TFornecedor; pTransacao: TFDTransaction): integer;
  function RetornaQueryPesquisa : TFDQuery;

  // Contatos
  procedure AbrirQueryContato(pFornecedor: integer);

  // Financeiro
  procedure AbrirQueryPagamentosAbertos(pFornecedor: integer);
  procedure AbrirQueryPagamentosBaixados(pFornecedor: integer);
  procedure AbrirQueryCheques(pFornecedor: integer);

  procedure ExportarFornecedorEmpresasHeranca();
  procedure ExcluirFornecedorEmpresaHeranca();

  //Filtrar
  procedure FiltrarQueryFornecedor(pCodigo, pStatus, pTipoPessoa, pIeRg, pCnpjCpf, pCidade: string);

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa, UClassExportarCadastro;

// Contato
procedure AbrirQueryContato(pFornecedor: integer);
begin
  DMFornecedor.fdqryLISTA_CONTATO.Close;
  DMFornecedor.fdqryLISTA_CONTATO.ParamByName('con_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFornecedor.fdqryLISTA_CONTATO.ParamByName('con_fornecedor').AsInteger := pFornecedor;
  DMFornecedor.fdqryLISTA_CONTATO.Open;
end;

procedure AbrirQueryLista;
begin
  DMFornecedor.fdqryLISTA_FORNECEDOR.Close;
  DMFornecedor.fdqryLISTA_FORNECEDOR.ParamByName('for_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFornecedor.fdqryLISTA_FORNECEDOR.Open();
end;

procedure FecharQueryLista;
begin
  DMFornecedor.fdqryPESQUISA_FORNECEDOR.Close;
  if (DMFornecedor.fdtrnsFornecedor.Active) then
    DMFornecedor.fdtrnsFornecedor.Commit;
end;

procedure AbrirQueryPesquisa;
begin
  DMFornecedor.fdqryPESQUISA_FORNECEDOR.Close;
  DMFornecedor.fdqryPESQUISA_FORNECEDOR.ParamByName('for_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFornecedor.fdqryPESQUISA_FORNECEDOR.Open();
end;

procedure FecharQueryPesquisa;
begin
  DMFornecedor.fdqryPESQUISA_FORNECEDOR.Close;
  if (DMFornecedor.fdtrnsFornecedor.Active) then
    DMFornecedor.fdtrnsFornecedor.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMFornecedor.fdqryLISTA_FORNECEDOR.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMFornecedor.fdqryLISTA_FORNECEDOR);
  DMFornecedor.fdqryLISTA_FORNECEDOR.SQL.Clear;
  DMFornecedor.fdqryLISTA_FORNECEDOR.SQL.Add(SqlPadrao);
  DMFornecedor.fdqryLISTA_FORNECEDOR.SQL.Add(' where ( tb_fornecedor.for_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMFornecedor.fdqryLISTA_FORNECEDOR.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMFornecedor.fdqryLISTA_FORNECEDOR.SQL.Add(' order by tb_fornecedor.for_id desc');
  DMFornecedor.fdqryLISTA_FORNECEDOR.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  UClassCidade.AbrirQueryLista;
  DMFornecedor.fdqryTB_FORNECEDOR.Close;
  DMFornecedor.fdqryTB_FORNECEDOR.ParamByName('for_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFornecedor.fdqryTB_FORNECEDOR.ParamByName('for_id').AsInteger := pAbertura.pInteger01;
  DMFornecedor.fdqryTB_FORNECEDOR.Open;
end;

function RetornaQueryPesquisa : TFDQuery;
begin
//  DMFornecedor.fdqryLISTA_FORNECEDOR.Close;
  DMFornecedor.fdqryPESQUISA_FORNECEDOR.ParamByName('for_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMFornecedor.fdqryPESQUISA_FORNECEDOR;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vFornID, vFornNome: string;
begin
  if (Botao = 'CON') then
  begin
    vFornID := DMFornecedor.fdqryTB_FORNECEDORFOR_ID.AsString;
    vFornNome := DMFornecedor.fdqryTB_FORNECEDORFOR_RSOCIAL_NOME.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMFornecedor.fdqryTB_FORNECEDOR.State in [dsEdit, dsInsert]) then
        DMFornecedor.fdqryTB_FORNECEDOR.Post;

      // Exportar cliente para empresas que herdam dessa
      if (Acao = 'I') or (Acao = 'A') then
        UClassFornecedor.ExportarFornecedorEmpresasHeranca();
    end
    else
    if (Acao = 'E') then
    begin
      UClassFornecedor.ExcluirFornecedorEmpresaHeranca();
      DMFornecedor.fdqryTB_FORNECEDOR.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMFornecedor.fdqryTB_FORNECEDOR;
      UClassAuditoria.AuditarQuery('TB_FORNECEDOR', 'FORNECEDORES', vFornID, vFornNome, Acao, getNow, QryAnterior, QryNovo, DMFornecedor.fdtrnsFornecedor, TGlobal.GetInstance.UsuId);
    end;
    // Comitar
    if (DMFornecedor.fdtrnsFornecedor.Active) then
      DMFornecedor.fdtrnsFornecedor.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMFornecedor.fdqryTB_FORNECEDOR.State in [dsEdit]) then
      DMFornecedor.fdqryTB_FORNECEDOR.Cancel;
    if (DMFornecedor.fdtrnsFornecedor.Active) then
      DMFornecedor.fdtrnsFornecedor.Rollback;
  end;
  // Fechar Querys Financeiro
  DMFornecedor.fdqryLISTA_PAG_ABERTO.Close;
  DMFornecedor.fdqryLISTA_PAG_BAIXADO.Close;
  DMFornecedor.fdqryLISTA_CHEQUE_EMITIDO.Close;
  DMFornecedor.fdqryTB_FORNECEDOR.Close;
  DMFornecedor.fdqryLISTA_CONTATO.Close;
  UClassCidade.FecharQueryLista;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMFornecedor.fdtrnsFornecedor.StartTransaction;
  DMFornecedor.fdqryTB_FORNECEDOR.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMFornecedor.fdqryTB_FORNECEDOR.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMFornecedor.fdqryTB_FORNECEDORFOR_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMFornecedor.fdqryTB_FORNECEDORFOR_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_FORNECEDOR');

    // 4 - Preecher os campos chave
    DMFornecedor.fdqryTB_FORNECEDORFOR_DT_CADASTRO.AsDateTime := getDate;
    DMFornecedor.fdqryTB_FORNECEDORFOR_STATUS.AsString := 'A';
    DMFornecedor.fdqryTB_FORNECEDORFOR_TIPO_PESSOA.AsString := 'F';

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMFornecedor.fdtrnsFornecedor;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMFornecedor.fdqryTB_FORNECEDOR.SQL.Text;
    QryAnterior.ParamByName('for_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('for_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMFornecedor.fdqryTB_FORNECEDOR.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function ExisteCNPJCPF(pEmpresa: Integer; pCNPJ: string): Boolean;
var
  Query: TFDQuery;
  existe: Boolean;
begin
  Query := TFDQuery.Create(nil);
  existe := False;
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFornecedor.fdtrnsFornecedor;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select '''' from tb_fornecedor ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  (tb_fornecedor.for_empresa = :for_empresa) and ');
    Query.SQL.Add('  (tb_fornecedor.for_id <> :for_id) and ');
    Query.SQL.Add('  (tb_fornecedor.for_cnpj_cpf = :for_cnpj_cpf) ');
    Query.ParamByName('for_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('for_id').AsInteger := pEmpresa;
    Query.ParamByName('for_cnpj_cpf').AsString := pCNPJ;
    Query.Open;
    if (Query.RecordCount > 0) then
      existe := True;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := existe;
end;

function RetornarDadosFornecedor(pFornecedor: Integer; pCNPJ: string = ''): TFornecedor;
var
  Query: TFDQuery;
  vObjFornecedor: TFornecedor;
begin
  vObjFornecedor := TFornecedor.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFornecedor.fdtrnsFornecedor;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                ');
    Query.SQL.Add('    tb_fornecedor.for_empresa,                                        ');
    Query.SQL.Add('    tb_fornecedor.for_id,                                             ');
    Query.SQL.Add('    tb_fornecedor.for_tipo_pessoa,                                    ');
    Query.SQL.Add('    tb_fornecedor.for_rsocial_nome,                                   ');
    Query.SQL.Add('    tb_fornecedor.for_fantasia_apelido,                               ');
    Query.SQL.Add('    tb_fornecedor.for_cnpj_cpf,                                       ');
    Query.SQL.Add('    tb_fornecedor.for_ie_rg,                                          ');
    Query.SQL.Add('    tb_fornecedor.for_endereco,                                       ');
    Query.SQL.Add('    tb_fornecedor.for_complemento,                                    ');
    Query.SQL.Add('    tb_fornecedor.for_numero,                                         ');
    Query.SQL.Add('    tb_fornecedor.for_bairro,                                         ');
    Query.SQL.Add('    coalesce(tb_fornecedor.for_cidade, 0) as for_cidade,              ');
    Query.SQL.Add('    tb_fornecedor.for_cep,                                            ');
    Query.SQL.Add('    tb_fornecedor.for_telefone,                                       ');
    Query.SQL.Add('    tb_fornecedor.for_fax,                                            ');
    Query.SQL.Add('    tb_fornecedor.for_celular,                                        ');
    Query.SQL.Add('    tb_fornecedor.for_email,                                          ');
    Query.SQL.Add('    tb_fornecedor.for_contato,                                        ');
    Query.SQL.Add('    tb_fornecedor.for_observacao,                                     ');
    Query.SQL.Add('    tb_fornecedor.for_dt_cadastro,                                    ');
    Query.SQL.Add('    tb_fornecedor.for_dt_nascimento,                                  ');
    Query.SQL.Add('    tb_fornecedor.for_status,                                         ');
    Query.SQL.Add('    tb_fornecedor.for_doc_exterior,                                   ');
    Query.SQL.Add('    tb_fornecedor.for_exterior,                                       ');
    Query.SQL.Add('    tb_fornecedor.for_regime,                                         ');
    Query.SQL.Add('    coalesce(tb_fornecedor.for_plano_contas, 0) as for_plano_contas,  ');
    Query.SQL.Add('    coalesce(tb_fornecedor.for_multiplicador, 0) as for_multiplicador ');
    Query.SQL.Add('from tb_fornecedor                                                    ');
    Query.SQL.Add('where                                                                 ');
    Query.SQL.Add('      (tb_fornecedor.for_empresa = :for_empresa)                      ');

    if (pFornecedor > 0) then
      Query.SQL.Add('   and (tb_fornecedor.for_id = :for_id)                             ');

    if (pCNPJ <> EmptyStr) then
    begin
      Query.SQL.Add('   and (tb_fornecedor.for_cnpj_cpf = :for_cnpj_cpf)                 ');
      Query.SQL.Add(' order by tb_fornecedor.for_status                                  ');
    end;

    Query.ParamByName('for_empresa').AsInteger := TGlobal.GetInstance.EmpId;

    if (pFornecedor > 0) then
      Query.ParamByName('for_id').AsInteger := pFornecedor;

    if (pCNPJ <> EmptyStr) then
      Query.ParamByName('for_cnpj_cpf').AsString := pCNPJ;

    Query.Open;

    if (Query.RecordCount > 0) then
    begin
      vObjFornecedor.ForId              :=   Query.FieldByName('for_id').AsInteger;
      vObjFornecedor.ForRSocialNome     :=   Trim(Query.FieldByName('for_rsocial_nome').AsString);
      vObjFornecedor.ForTipoPessoa      :=   Trim(Query.FieldByName('for_tipo_pessoa').AsString);
      vObjFornecedor.ForFantasiaApelido :=   Trim(Query.FieldByName('for_fantasia_apelido').AsString);
      vObjFornecedor.ForCnpjCpf         :=   Trim(Query.FieldByName('for_cnpj_cpf').AsString);
      vObjFornecedor.ForIeRg            :=   Trim(Query.FieldByName('for_ie_rg').AsString);
      vObjFornecedor.ForEndereco        :=   Trim(Query.FieldByName('for_endereco').AsString);
      vObjFornecedor.ForComplemento     :=   Trim(Query.FieldByName('for_complemento').AsString);
      vObjFornecedor.ForNumero          :=   Trim(Query.FieldByName('for_numero').AsString);
      vObjFornecedor.ForBairro          :=   Trim(Query.FieldByName('for_bairro').AsString);

      vObjFornecedor.ForCidade          :=   UClassCidade.RetornarDadosCidade(Query.FieldByName('for_cidade').AsInteger, EmptyStr);
      vObjFornecedor.ForCep             :=   Trim(Query.FieldByName('for_cep').AsString);
      vObjFornecedor.ForTelefone        :=   Trim(Query.FieldByName('for_telefone').AsString);
      vObjFornecedor.ForFax             :=   Trim(Query.FieldByName('for_fax').AsString);
      vObjFornecedor.ForCelular         :=   Trim(Query.FieldByName('for_celular').AsString);
      vObjFornecedor.ForEmail           :=   Trim(Query.FieldByName('for_email').AsString);
      vObjFornecedor.ForContato         :=   Trim(Query.FieldByName('for_contato').AsString);
      vObjFornecedor.ForObservacao      :=   Trim(Query.FieldByName('for_observacao').AsString);
      vObjFornecedor.ForDtCadastro      :=   Query.FieldByName('for_dt_cadastro').AsDateTime;
      vObjFornecedor.ForDtNascimento    :=   Query.FieldByName('for_dt_nascimento').AsDateTime;
      vObjFornecedor.ForStatus          :=   Trim(Query.FieldByName('for_status').AsString);
      vObjFornecedor.ForPlanoContas     :=   Query.FieldByName('for_plano_contas').AsInteger;
      vObjFornecedor.ForDocExterior     :=   Trim(Query.FieldByName('for_doc_exterior').AsString);
      vObjFornecedor.ForExterior        :=   Trim(Query.FieldByName('for_exterior').AsString);
      vObjFornecedor.ForMultiplicador   :=   Query.FieldByName('for_multiplicador').AsCurrency;
      vObjFornecedor.ForRegimeTributario:=   Trim(Query.FieldByName('for_regime').AsString);
    end
    else
      vObjFornecedor.ForId := 0;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vObjFornecedor;
end;

function IncluirFornecedor(pObjFornecedor: TFornecedor; pTransacao: TFDTransaction): integer;
var
  Query: TFDQuery;
  vId: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;

    if not(Assigned(pTransacao)) then
      Query.Transaction := DMFornecedor.fdtrnsFornecedor
    else
      Query.Transaction := pTransacao;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('insert into tb_fornecedor (for_empresa,                    ');
    Query.SQL.Add('                                for_id,                    ');
    Query.SQL.Add('                                for_tipo_pessoa,           ');
    Query.SQL.Add('                                for_rsocial_nome,          ');
    Query.SQL.Add('                                for_fantasia_apelido,      ');
    Query.SQL.Add('                                for_cnpj_cpf,              ');
    Query.SQL.Add('                                for_ie_rg,                 ');
    Query.SQL.Add('                                for_endereco,              ');
    Query.SQL.Add('                                for_complemento,           ');
    Query.SQL.Add('                                for_numero,                ');
    Query.SQL.Add('                                for_bairro,                ');
    Query.SQL.Add('                                for_cidade,                ');
    Query.SQL.Add('                                for_cep,                   ');
    Query.SQL.Add('                                for_telefone,              ');
    Query.SQL.Add('                                for_dt_cadastro,           ');
    Query.SQL.Add('                                for_status)                ');
    Query.SQL.Add('                        VALUES (:for_empresa,              ');
    Query.SQL.Add('                                :for_id,                   ');
    Query.SQL.Add('                                :for_tipo_pessoa,          ');
    Query.SQL.Add('                                :for_rsocial_nome,         ');
    Query.SQL.Add('                                :for_fantasia_apelido,     ');
    Query.SQL.Add('                                :for_cnpj_cpf,             ');
    Query.SQL.Add('                                :for_ie_rg,                ');
    Query.SQL.Add('                                :for_endereco,             ');
    Query.SQL.Add('                                :for_complemento,          ');
    Query.SQL.Add('                                :for_numero,               ');
    Query.SQL.Add('                                :for_bairro,               ');
    Query.SQL.Add('                                :for_cidade,               ');
    Query.SQL.Add('                                :for_cep,                  ');
    Query.SQL.Add('                                :for_telefone,             ');
    Query.SQL.Add('                                :for_dt_cadastro,          ');
    Query.SQL.Add('                                :for_status)               ');

    vId := TGlobal.GetInstance.proximoID('TB_FORNECEDOR');

    Query.ParamByName('for_empresa').AsInteger         := TGlobal.GetInstance.EmpId;
    Query.ParamByName('for_id').AsInteger              := vId;
    Query.ParamByName('for_tipo_pessoa').AsString      := pObjFornecedor.ForTipoPessoa;
    Query.ParamByName('for_rsocial_nome').AsString     := pObjFornecedor.ForRSocialNome;
    Query.ParamByName('for_fantasia_apelido').AsString := pObjFornecedor.ForFantasiaApelido;
    Query.ParamByName('for_cnpj_cpf').AsString         := pObjFornecedor.ForCnpjCpf;
    Query.ParamByName('for_ie_rg').AsString            := pObjFornecedor.ForIeRg;
    Query.ParamByName('for_endereco').AsString         := pObjFornecedor.ForEndereco;
    Query.ParamByName('for_complemento').AsString      := pObjFornecedor.ForComplemento;
    Query.ParamByName('for_numero').AsString           := pObjFornecedor.ForNumero;
    Query.ParamByName('for_bairro').AsString           := pObjFornecedor.ForBairro;
    Query.ParamByName('for_cidade').AsInteger          := pObjFornecedor.ForCidade.CidId;
    Query.ParamByName('for_cep').AsString              := pObjFornecedor.ForCep;
    Query.ParamByName('for_telefone').AsString         := pObjFornecedor.ForTelefone;
    Query.ParamByName('for_dt_cadastro').AsDate        := pObjFornecedor.ForDtCadastro;
    Query.ParamByName('for_status').AsString           := pObjFornecedor.ForStatus;
    Query.ExecSQL;

    if (DMFornecedor.fdtrnsFornecedor.Active) then
      DMFornecedor.fdtrnsFornecedor.Commit;

  finally
    FreeAndNil(Query);
    Result := vId;
  end;
end;

// Financeiro
procedure AbrirQueryPagamentosAbertos(pFornecedor: integer);
begin
  DMFornecedor.fdqryLISTA_PAG_ABERTO.Close;
  DMFornecedor.fdqryLISTA_PAG_ABERTO.ParamByName('pag_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFornecedor.fdqryLISTA_PAG_ABERTO.ParamByName('pag_fornecedor').AsInteger := pFornecedor;
  DMFornecedor.fdqryLISTA_PAG_ABERTO.Open;

end;

procedure AbrirQueryPagamentosBaixados(pFornecedor: integer);
begin
  DMFornecedor.fdqryLISTA_PAG_BAIXADO.Close;
  DMFornecedor.fdqryLISTA_PAG_BAIXADO.ParamByName('pag_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFornecedor.fdqryLISTA_PAG_BAIXADO.ParamByName('pag_fornecedor').AsInteger := pFornecedor;
  DMFornecedor.fdqryLISTA_PAG_BAIXADO.Open;
end;

procedure AbrirQueryCheques(pFornecedor: integer);
begin
  DMFornecedor.fdqryLISTA_CHEQUE_EMITIDO.Close;
  DMFornecedor.fdqryLISTA_CHEQUE_EMITIDO.ParamByName('che_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFornecedor.fdqryLISTA_CHEQUE_EMITIDO.ParamByName('che_fornecedor').AsInteger := pFornecedor;
  DMFornecedor.fdqryLISTA_CHEQUE_EMITIDO.Open();
end;

// Exportar
procedure ExportarFornecedorEmpresasHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFornecedor.fdtrnsFornecedor;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update or insert into TB_FORNECEDOR (FOR_EMPRESA, FOR_ID, FOR_TIPO_PESSOA, FOR_RSOCIAL_NOME, FOR_FANTASIA_APELIDO,        ');
    Query.SQL.Add('                                      FOR_CNPJ_CPF, FOR_IE_RG, FOR_ENDERECO, FOR_COMPLEMENTO, FOR_NUMERO, FOR_BAIRRO,      ');
    Query.SQL.Add('                                      FOR_CIDADE, FOR_CEP, FOR_TELEFONE, FOR_FAX, FOR_CELULAR, FOR_EMAIL, FOR_CONTATO,     ');
    Query.SQL.Add('                                      FOR_OBSERVACAO, FOR_DT_CADASTRO, FOR_DT_NASCIMENTO, FOR_STATUS, FOR_REGIME,          ');
    Query.SQL.Add('                                      FOR_PLANO_CONTAS, FOR_DOC_EXTERIOR, FOR_EXTERIOR, FOR_PARTICIPA_COTACAO,             ');
    Query.SQL.Add('                                      FOR_USUARIO_COTACAO, FOR_SENHA_COTACAO, FOR_TIPO_ASSINATURA, FOR_MULTIPLICADOR)      ');
    Query.SQL.Add(' values (:FOR_EMPRESA, :FOR_ID, :FOR_TIPO_PESSOA, :FOR_RSOCIAL_NOME, :FOR_FANTASIA_APELIDO, :FOR_CNPJ_CPF, :FOR_IE_RG,     ');
    Query.SQL.Add('         :FOR_ENDERECO, :FOR_COMPLEMENTO, :FOR_NUMERO, :FOR_BAIRRO, :FOR_CIDADE, :FOR_CEP, :FOR_TELEFONE, :FOR_FAX,        ');
    Query.SQL.Add('         :FOR_CELULAR, :FOR_EMAIL, :FOR_CONTATO, :FOR_OBSERVACAO, :FOR_DT_CADASTRO, :FOR_DT_NASCIMENTO, :FOR_STATUS,       ');
    Query.SQL.Add('         :FOR_REGIME, :FOR_PLANO_CONTAS, :FOR_DOC_EXTERIOR, :FOR_EXTERIOR, :FOR_PARTICIPA_COTACAO, :FOR_USUARIO_COTACAO,   ');
    Query.SQL.Add('         :FOR_SENHA_COTACAO, :FOR_TIPO_ASSINATURA, :FOR_MULTIPLICADOR)                                                     ');
    Query.SQL.Add(' matching (FOR_EMPRESA, FOR_ID)                                                                                            ');

    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_VENDEDOR.AsString = 'S') then
        UClassExportarCadastro.ExportarCadastro(Query, DMFornecedor.fdqryTB_FORNECEDOR, 'FOR_EMPRESA', DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirFornecedorEmpresaHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFornecedor.fdtrnsFornecedor;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_FORNECEDOR               ');
    Query.SQL.Add(' where (FOR_EMPRESA = :empresa) and   ');
    Query.SQL.Add('       (FOR_ID = :codigo)             ');

    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_FORNECEDOR.AsString = 'S') then
        UClassExportarCadastro.ExcluirCadastro(Query, DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger, DMFornecedor.fdqryTB_FORNECEDORFOR_ID.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
    UClassEmpresa.FecharQueryEmpresaHeranca();
  finally
    FreeAndNil(Query);
  end;
end;

//Filtro
  procedure FiltrarQueryFornecedor(pCodigo, pStatus, pTipoPessoa, pIeRg, pCnpjCpf, pCidade: string);
var
  SqlPadrao: String;
begin
  DMFornecedor.fdqryLISTA_FORNECEDOR.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMFornecedor.fdqryLISTA_FORNECEDOR);
  DMFornecedor.fdqryLISTA_FORNECEDOR.SQL.Clear;
  DMFornecedor.fdqryLISTA_FORNECEDOR.SQL.Add(SqlPadrao);
  DMFornecedor.fdqryLISTA_FORNECEDOR.SQL.Add(' where ( tb_fornecedor.for_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');

  if (pCodigo <> EmptyStr) then
    DMFornecedor.fdqryLISTA_FORNECEDOR.SQL.Add(' and (tb_fornecedor.for_id = ' + pCodigo + ')' );

  if (pStatus <> EmptyStr) then
    DMFornecedor.fdqryLISTA_FORNECEDOR.SQL.Add(' and (tb_fornecedor.for_status = ' + QuotedStr(pStatus) + ')');

  if (pTipoPessoa <> EmptyStr) then
    DMFornecedor.fdqryLISTA_FORNECEDOR.SQL.Add(' and (tb_fornecedor.for_tipo_pessoa = ' + QuotedStr(pTipoPessoa) + ')');

  if (pIeRg <> EmptyStr) then
    DMFornecedor.fdqryLISTA_FORNECEDOR.SQL.Add(' and (tb_fornecedor.for_ie_rg = ' + QuotedStr(pIeRg) + ')');

  if (pCnpjCpf <> EmptyStr) then
    DMFornecedor.fdqryLISTA_FORNECEDOR.SQL.Add(' and (tb_fornecedor.for_cnpj_cpf = ' + QuotedStr(pCnpjCpf) + ')');

  if (pCidade <> EmptyStr) then
    DMFornecedor.fdqryLISTA_FORNECEDOR.SQL.Add(' and (tb_fornecedor.for_cidade = ' + pCidade + ')');

  DMFornecedor.fdqryLISTA_FORNECEDOR.SQL.Add(' order by tb_fornecedor.for_id desc ');
  DMFornecedor.fdqryLISTA_FORNECEDOR.Open();
end;

end.

