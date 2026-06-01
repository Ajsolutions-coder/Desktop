unit UClassDependente;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils, UClassCidade, UDMDependente;

Type
  TDependente = Class
  Protected
    FDepId                   : Integer;
    FDepNome                 : string;    
    FDepCpf                  : string;
    FDepRg                   : string;
    FDepEndereco             : string;
    FDepComplemento          : string;
    FDepNumero               : string;
    FDepBairro               : string;    
    FDepCidade               : TCidade;
    FDepCep                  : string;
    FDepDtCadastro           : TDate;
    FDepDtNascimento         : TDate;
    FDepStatus               : string;
    FDepTitular              : Integer;
    FDepTitEmpresa           : Integer;

  Published
    property DepId            : Integer  read FDepId             write FDepId             ;
    property DepNome          : string   read FDepNome           write FDepNome           ;
    property DepCpf           : string   read FDepCpf            write FDepCpf            ;
    property DepRg            : string   read FDepRg             write FDepRg             ;
    property DepEndereco      : string   read FDepEndereco       write FDepEndereco       ;
    property DepComplemento   : string   read FDepComplemento    write FDepComplemento    ;
    property DepNumero        : string   read FDepNumero         write FDepNumero         ;
    property DepBairro        : string   read FDepBairro         write FDepBairro         ;
    property DepCidade        : TCidade  read FDepCidade         write FDepCidade         ;
    property DepCep           : string   read FDepCep            write FDepCep            ;
    property DepDtCadastro    : TDate    read FDepDtCadastro     write FDepDtCadastro     ;
    property DepDtNascimento  : TDate    read FDepDtNascimento   write FDepDtNascimento   ;
    property DepStatus        : string   read FDepStatus         write FDepStatus         ;
    property DepTitular       : Integer  read FDepTitular        write FDepTitular        ;
    property DepTitEmpresa    : Integer  read FDepTitEmpresa     write FDepTitEmpresa     ;

  End;

  //Procedimentos
  //procedure IncluirCliente(pObjCliente: TCliente);
  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure AbrirQueryPesquisa();
  procedure FecharQueryPesquisa();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);

  //Funções
  function ExisteCPF(pDependente: Integer; pCPF: string): Boolean;
  function RetornarDadosDependente(pDependente: Integer): TDependente;
  function RetornaQueryPesquisa(pSeparador: Boolean = False) : TFDQuery;

  function VerificarExistenciaIDCarteirinha(pId: Integer): Boolean;

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassCliente, UClassDiversos, UDMDiversos, UDMCliente, UClassSequencial;

procedure AbrirQueryLista;
begin
  DMDependente.fdqryLISTA_DEPENDENTE.Close;
  DMDependente.fdqryLISTA_DEPENDENTE.ParamByName('dep_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDependente.fdqryLISTA_DEPENDENTE.Open();
end;

procedure FecharQueryLista;
begin
  DMDependente.fdqryLISTA_DEPENDENTE.Close;
end;

procedure AbrirQueryPesquisa;
begin
  DMDependente.fdqryPESQUISA_Dependente.ParamByName('dep_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDependente.fdqryPESQUISA_Dependente.Open();
end;

procedure FecharQueryPesquisa;
begin
  DMDependente.fdqryPESQUISA_Dependente.Close;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMDependente.fdqryLISTA_Dependente.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMDependente.fdqryLISTA_Dependente);
  DMDependente.fdqryLISTA_Dependente.SQL.Clear;
  DMDependente.fdqryLISTA_Dependente.SQL.Add(SqlPadrao);
  DMDependente.fdqryLISTA_Dependente.SQL.Add(' where ( tb_Dependente.dep_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMDependente.fdqryLISTA_Dependente.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMDependente.fdqryLISTA_Dependente.SQL.Add(' order by tb_Dependente.dep_id desc ');
  DMDependente.fdqryLISTA_Dependente.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  UClassCidade.AbrirQueryLista;

  UClassCliente.AbrirQueryPesquisa;

  UClassDiversos.AbrirQueryPesquisaEstCivil;

  UClassDiversos.AbrirQueryPesquisaParentesco;

  DMDependente.fdqryTB_Dependente.Close;
  DMDependente.fdqryTB_Dependente.ParamByName('dep_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDependente.fdqryTB_Dependente.ParamByName('dep_id').AsInteger := pAbertura.pInteger01;
  DMDependente.fdqryTB_Dependente.Open;
end;

function RetornaQueryPesquisa(pSeparador: Boolean = False): TFDQuery;
var
  SqlPadrao: String;
begin
  DMDependente.fdqryPESQUISA_Dependente.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMDependente.fdqryPESQUISA_Dependente);
  DMDependente.fdqryPESQUISA_Dependente.SQL.Clear;
  DMDependente.fdqryPESQUISA_Dependente.SQL.Add(SqlPadrao);
  DMDependente.fdqryPESQUISA_Dependente.SQL.Add(' where ( tb_Dependente.dep_empresa = '+IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  DMDependente.fdqryPESQUISA_Dependente.SQL.Add(' and (tb_Dependente.dep_status = ''A'' ) ');
  DMDependente.fdqryPESQUISA_Dependente.SQL.Add(' order by tb_Dependente.dep_nome ');
  Result := DMDependente.fdqryPESQUISA_Dependente;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vDependenteID, vDependenteNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vDependenteID := DMDependente.fdqryTB_DependenteDEP_ID.AsString;
    vDependenteNome := DMDependente.fdqryTB_DependenteDEP_NOME.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMDependente.fdqryTB_Dependente.State in [dsEdit, dsInsert]) then
      begin        
        // Gravar
        DMDependente.fdqryTB_Dependente.Post;
      end;
    end
    else
    if (Acao = 'E') then
    begin
      DMDependente.fdqryTB_Dependente.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMDependente.fdqryTB_Dependente;
      UClassAuditoria.AuditarQuery('TB_DEPENDENTE', 'DEPENDENTE', vDependenteID, vDependenteNome, Acao, getNow, QryAnterior, QryNovo, DMCliente.fdtrnsCliente, TGlobal.GetInstance.UsuId);
    end;
    // Comitar
//    if (DMDependente.fdtrnsDependente.Active) then
//      DMDependente.fdtrnsDependente.Commit;
  end;
  if (Botao = 'CAN') then
  begin
//    if (Acao = 'I') then
//    begin
//      DMDependente.fdqryTB_Dependente.Delete;
//      if (DMDependente.transDependente.Active) then
//        DMDependente.transDependente.Commit;
//    end;
    if (DMDependente.fdqryTB_Dependente.State in [dsEdit]) then
      DMDependente.fdqryTB_Dependente.Cancel;
  end;
  DMDependente.fdqryTB_Dependente.Close;
  DMDiversos.fdqryPESQUISA_PARENTESCO.Close;
  DMDiversos.fdqryPESQUISA_EST_CIVIL.Close;
  UClassCidade.FecharQueryLista;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMDependente.fdqryTB_Dependente.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMDependente.fdqryTB_Dependente.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMDependente.fdqryTB_DEPENDENTEDEP_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMDependente.fdqryTB_DEPENDENTEDEP_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_DEPENDENTE');

    DMDependente.fdqryTB_DependenteDEP_CARTEIRA.AsInteger := TGlobal.GetInstance.proximoID('TB_CARTEIRINHA');

    while VerificarExistenciaIDCarteirinha(DMDependente.fdqryTB_DependenteDEP_CARTEIRA.AsInteger) do
    begin
      DMDependente.fdqryTB_DependenteDEP_CARTEIRA.AsInteger := UClassSequencial.RetornarID('TB_CARTEIRINHA', 0) + 1;
      TGlobal.GetInstance.AtualizarSequencia('TB_CARTEIRINHA', DMDependente.fdqryTB_DependenteDEP_CARTEIRA.AsInteger, True);
    end;

    if (pAbertura.pInteger02 > 0) then
      DMDependente.fdqryTB_DEPENDENTEDEP_CLIENTE.AsInteger := pAbertura.pInteger02;

    // 4 - Preecher os campos chave
    DMDependente.fdqryTB_DEPENDENTEDEP_DT_CADASTRO.AsDateTime := getDate;
    DMDependente.fdqryTB_DEPENDENTEDEP_STATUS.AsString := 'A';
    DMDependente.fdqryTB_DEPENDENTEDEP_EMITIDA.AsString := 'N';

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMCliente.fdtrnsCliente;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMDependente.fdqryTB_Dependente.SQL.Text;
    QryAnterior.ParamByName('dep_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('dep_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

     // 2 - Colocar o dataset em modo de edição
    DMDependente.fdqryTB_Dependente.Edit;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function ExisteCPF(pDependente: Integer; pCPF: string): Boolean;
var
  Query: TFDQuery;
  existe: Boolean;
begin
  Query := TFDQuery.Create(nil);
  existe := False;
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCliente.fdtrnsCliente;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select * from tb_Dependente ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  (tb_Dependente.dep_empresa = :dep_empresa) and ');
    Query.SQL.Add('  (tb_Dependente.dep_id <> :dep_id) and ');
    Query.SQL.Add('  (tb_Dependente.dep_cpf = :dep_cpf) ');
    Query.ParamByName('dep_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('dep_id').AsInteger := pDependente;
    Query.ParamByName('dep_cpf').AsString := pCPF;
    Query.Open;
    if (Query.RecordCount > 0) then
      existe := True;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := existe;
end;

function RetornarDadosDependente(pDependente: Integer): TDependente;
var
  Query: TFDQuery;
  objDependente: TDependente;
begin
  objDependente := TDependente.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCliente.fdtrnsCliente;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                    ');
    Query.SQL.Add('    tb_Dependente.dep_empresa,                           ');
    Query.SQL.Add('    tb_Dependente.dep_id,                                ');
    Query.SQL.Add('    tb_Dependente.dep_nome,                              ');
    Query.SQL.Add('    tb_Dependente.dep_dt_nascimento,                     ');
    Query.SQL.Add('    tb_Dependente.dep_endereco,                          ');
    Query.SQL.Add('    tb_Dependente.dep_bairro,                            ');
    Query.SQL.Add('    tb_Dependente.dep_numero,                            ');
    Query.SQL.Add('    tb_Dependente.dep_complemento,                       ');
    Query.SQL.Add('    tb_Dependente.dep_cidade,                            ');
    Query.SQL.Add('    tb_Dependente.dep_cep,                               ');
    Query.SQL.Add('    tb_Dependente.dep_status,                            ');
    Query.SQL.Add('    tb_Dependente.dep_cpf,                               ');
    Query.SQL.Add('    tb_Dependente.dep_rg,                                ');
    Query.SQL.Add('    tb_Dependente.dep_dt_cadastro,                       ');
    Query.SQL.Add('    tb_cliente.cli_id,                                   ');
    Query.SQL.Add('    tb_cliente.cli_grupo                                 ');
    Query.SQL.Add('from tb_Dependente                                       ');
    Query.SQL.Add('   left outer join tb_cliente on (tb_cliente.cli_empresa = tb_dependente.dep_empresa) and   ');
    Query.SQL.Add('                                 (tb_cliente.cli_id = tb_dependente.dep_cliente)            ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('   (                                                      ');
    Query.SQL.Add('      (tb_Dependente.dep_empresa = :dep_empresa)          ');
    Query.SQL.Add('   and                                                    ');
    Query.SQL.Add('      (tb_Dependente.dep_id = :dep_id)                    ');
    Query.SQL.Add('   )                                                      ');

    Query.ParamByName('dep_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('dep_id').AsInteger := pDependente;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      objDependente.DepId           :=   Query.FieldByName('dep_id').AsInteger;
      objDependente.DepNome         :=   Trim(Query.FieldByName('dep_nome').AsString);
      objDependente.DepCpf          :=   Trim(Query.FieldByName('dep_cpf').AsString);
      objDependente.DepRg           :=   Trim(Query.FieldByName('dep_rg').AsString);
      objDependente.DepEndereco     :=   Trim(Query.FieldByName('dep_endereco').AsString);
      objDependente.DepComplemento  :=   Trim(Query.FieldByName('dep_complemento').AsString);
      objDependente.DepNumero       :=   Trim(Query.FieldByName('dep_numero').AsString);
      objDependente.DepBairro       :=   Trim(Query.FieldByName('dep_bairro').AsString);
      objDependente.DepCidade       :=   UClassCidade.RetornarDadosCidade(Query.FieldByName('dep_cidade').AsInteger, EmptyStr);
      objDependente.DepCep          :=   Trim(Query.FieldByName('dep_cep').AsString);
      objDependente.DepDtCadastro   :=   Query.FieldByName('dep_dt_cadastro').AsDateTime;
      objDependente.DepDtNascimento :=   Query.FieldByName('dep_dt_nascimento').AsDateTime;
      objDependente.DepStatus       :=   Trim(Query.FieldByName('dep_status').AsString);
      objDependente.DepTitular      :=   Query.FieldByName('cli_id').AsInteger;
      objDependente.DepTitEmpresa   :=   Query.FieldByName('cli_grupo').AsInteger;
    end
    else
      objDependente.DepId := 0;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := objDependente;
end;

function VerificarExistenciaIDCarteirinha(pId: Integer): Boolean;
var
  Query: TFDQuery;
  existe: Boolean;
begin
  Query := TFDQuery.Create(nil);
  existe := False;
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCliente.fdtrnsCliente;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                          ');
    Query.SQL.Add('     tb_dependente.dep_carteira                  ');
    Query.SQL.Add(' from tb_dependente                              ');
    Query.SQL.Add(' where                                           ');
    Query.SQL.Add('     (tb_dependente.dep_empresa = :dep_empresa)  ');
    Query.SQL.Add('  and                                            ');
    Query.SQL.Add('     (tb_dependente.dep_id = :dep_carteira)      ');
    Query.ParamByName('dep_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('dep_carteira').AsInteger := pId;
    Query.Open;
    Result := (Query.RecordCount > 0);
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

end.
