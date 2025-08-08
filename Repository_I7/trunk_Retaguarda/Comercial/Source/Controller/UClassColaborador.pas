unit UClassColaborador;

interface

uses UClassGlobal, UDMColaborador, DB, FireDAC.Comp.Client, UDMBase, SysUtils, UClassCidade;

Type
  TColaborador = Class
  Protected
    FColId                   : Integer;
    FColNome                 : string;
    FColApelido              : string;
    FColCpf                  : string;
    FColRg                   : string;
    FColEndereco             : string;
    FColComplemento          : string;
    FColNumero               : string;
    FColBairro               : string;
    FColFuncao               : string;
    FColCargo                : string;
    FColProfissao            : string;
    FColSalario              : Currency;
    FColEstadoCivil          : string;
    FColCidade               : TCidade;
    FColCep                  : string;
    FColDtCadastro           : TDate;
    FColDtNascimento         : TDate;
    FColStatus               : string;


  Published
    property ColId            : Integer  read FColId             write FColId             ;
    property ColNome          : string   read FColNome           write FColNome           ;
    property ColApelido       : string   read FColApelido        write FColApelido        ;
    property ColCpf           : string   read FColCpf            write FColCpf            ;
    property ColRg            : string   read FColRg             write FColRg             ;
    property ColEndereco      : string   read FColEndereco       write FColEndereco       ;
    property ColComplemento   : string   read FColComplemento    write FColComplemento    ;
    property ColNumero        : string   read FColNumero         write FColNumero         ;
    property ColBairro        : string   read FColBairro         write FColBairro         ;
    property ColFuncao        : string   read FColFuncao         write FColFuncao         ;
    property ColCargo         : string   read FColCargo          write FColCargo          ;
    property ColProfissao     : string   read FColProfissao      write FColProfissao      ;
    property ColSalario       : Currency read FColSalario        write FColSalario        ;
    property ColEstadoCivil   : string   read FColEstadoCivil    write FColEstadoCivil    ;
    property ColCidade        : TCidade  read FColCidade         write FColCidade         ;
    property ColCep           : string   read FColCep            write FColCep            ;
    property ColDtCadastro    : TDate    read FColDtCadastro     write FColDtCadastro     ;
    property ColDtNascimento  : TDate    read FColDtNascimento   write FColDtNascimento   ;
    property ColStatus        : string   read FColStatus         write FColStatus         ;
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
  function ExisteCPF(pColaborador: Integer; pCPF: string): Boolean;
  function RetornarDadosColaborador(pColaborador: Integer): TColaborador;
  function RetornaQueryPesquisa : TFDQuery;


  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria;

procedure AbrirQueryLista;
begin
  DMColaborador.fdqryLISTA_COLABORADOR.ParamByName('col_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMColaborador.fdqryLISTA_COLABORADOR.Open();
end;

procedure FecharQueryLista;
begin
  DMColaborador.fdqryLISTA_COLABORADOR.Close;
  if (DMColaborador.transColaborador.Active) then
    DMColaborador.transColaborador.Commit;
end;

procedure AbrirQueryPesquisa;
begin
  DMColaborador.fdqryPESQUISA_COLABORADOR.ParamByName('col_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMColaborador.fdqryPESQUISA_COLABORADOR.Open();
end;

procedure FecharQueryPesquisa;
begin
  DMColaborador.fdqryPESQUISA_COLABORADOR.Close;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMColaborador.fdqryLISTA_COLABORADOR.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMColaborador.fdqryLISTA_COLABORADOR);
  DMColaborador.fdqryLISTA_COLABORADOR.SQL.Clear;
  DMColaborador.fdqryLISTA_COLABORADOR.SQL.Add(SqlPadrao);
  DMColaborador.fdqryLISTA_COLABORADOR.SQL.Add(' where ( tb_colaborador.col_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMColaborador.fdqryLISTA_COLABORADOR.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMColaborador.fdqryLISTA_COLABORADOR.SQL.Add(' order by tb_colaborador.col_id desc ');
  DMColaborador.fdqryLISTA_COLABORADOR.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  UClassCidade.AbrirQueryLista;
  DMColaborador.fdqryTB_COLABORADOR.Close;
  DMColaborador.fdqryTB_COLABORADOR.ParamByName('col_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMColaborador.fdqryTB_COLABORADOR.ParamByName('col_id').AsInteger := pAbertura.pInteger01;
  DMColaborador.fdqryTB_COLABORADOR.Open;
end;

function RetornaQueryPesquisa : TFDQuery;
begin
  DMColaborador.fdqryPESQUISA_COLABORADOR.ParamByName('col_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMColaborador.fdqryPESQUISA_COLABORADOR;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vColaboradorID, vColaboradorNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vColaboradorID := DMColaborador.fdqryTB_COLABORADORCOL_ID.AsString;
    vColaboradorNome := DMColaborador.fdqryTB_COLABORADORCOL_NOME.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMColaborador.fdqryTB_COLABORADOR.State in [dsEdit, dsInsert]) then
      begin
        if (DMColaborador.fdqryTB_COLABORADOR.Modified) then
          DMColaborador.fdqryTB_COLABORADORCOL_EDITADO.AsString := 'S';
        // Gravar
        DMColaborador.fdqryTB_COLABORADOR.Post;
      end;
    end
    else
    if (Acao = 'E') then
    begin
      DMColaborador.fdqryTB_COLABORADOR.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMColaborador.fdqryTB_COLABORADOR;
      UClassAuditoria.AuditarQuery('TB_COLABORADOR', 'COLABORADORES', vColaboradorID, vColaboradorNome, Acao, getNow, QryAnterior, QryNovo, DMColaborador.transColaborador, TGlobal.GetInstance.UsuId);
    end;
    // Comitar
    if (DMColaborador.transColaborador.Active) then
      DMColaborador.transColaborador.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMColaborador.fdqryTB_COLABORADOR.State in [dsEdit]) then
      DMColaborador.fdqryTB_COLABORADOR.Cancel;
    if (DMColaborador.transColaborador.Active) then
      DMColaborador.transColaborador.Rollback;
  end;
  DMColaborador.fdqryTB_COLABORADOR.Close;
  UClassCidade.FecharQueryLista;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMColaborador.transColaborador.StartTransaction;
  DMColaborador.fdqryTB_COLABORADOR.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMColaborador.fdqryTB_COLABORADOR.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMColaborador.fdqryTB_COLABORADORCOL_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMColaborador.fdqryTB_COLABORADORCOL_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_COLABORADOR');

    // 4 - Preecher os campos chave
    DMColaborador.fdqryTB_COLABORADORCOL_DT_CADASTRO.AsDateTime := getDate;
    DMColaborador.fdqryTB_COLABORADORCOL_STATUS.AsString := 'A';

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMColaborador.transColaborador;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMColaborador.fdqryTB_COLABORADOR.SQL.Text;
    QryAnterior.ParamByName('col_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('col_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

     // 2 - Colocar o dataset em modo de edição
    DMColaborador.fdqryTB_COLABORADOR.Edit;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function ExisteCPF(pColaborador: Integer; pCPF: string): Boolean;
var
  Query: TFDQuery;
  existe: Boolean;
begin
  Query := TFDQuery.Create(nil);
  existe := False;
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMColaborador.transColaborador;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select '''' from tb_colaborador ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  (tb_colaborador.col_empresa = :col_empresa) and ');
    Query.SQL.Add('  (tb_colaborador.col_id <> :col_id) and ');
    Query.SQL.Add('  (tb_colaborador.col_cpf = :col_cpf) ');
    Query.ParamByName('col_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('col_id').AsInteger := pColaborador;
    Query.ParamByName('col_cpf').AsString := pCPF;
    Query.Open;
    if (Query.RecordCount > 0) then
      existe := True;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := existe;
end;

function RetornarDadosColaborador(pColaborador: Integer): TColaborador;
var
  Query: TFDQuery;
  objColaborador: TColaborador;
begin
  objColaborador := TColaborador.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMColaborador.transColaborador;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                    ');
    Query.SQL.Add('    tb_colaborador.col_empresa,                           ');
    Query.SQL.Add('    tb_colaborador.col_id,                                ');
    Query.SQL.Add('    tb_colaborador.col_nome,                              ');
    Query.SQL.Add('    tb_colaborador.col_apelido,                           ');
    Query.SQL.Add('    tb_colaborador.col_dt_nascimento,                     ');
    Query.SQL.Add('    tb_colaborador.col_endereco,                          ');
    Query.SQL.Add('    tb_colaborador.col_bairro,                            ');
    Query.SQL.Add('    tb_colaborador.col_numero,                            ');
    Query.SQL.Add('    tb_colaborador.col_complemento,                       ');
    Query.SQL.Add('    tb_colaborador.col_cidade,                            ');
    Query.SQL.Add('    tb_colaborador.col_cep,                               ');
    Query.SQL.Add('    tb_colaborador.col_funcao,                            ');
    Query.SQL.Add('    tb_colaborador.col_salario,                           ');
    Query.SQL.Add('    tb_colaborador.col_status,                            ');
    Query.SQL.Add('    tb_colaborador.col_profissao,                         ');
    Query.SQL.Add('    tb_colaborador.col_cpf,                               ');
    Query.SQL.Add('    tb_colaborador.col_rg,                                ');
    Query.SQL.Add('    tb_colaborador.col_estado_civil,                      ');
    Query.SQL.Add('    tb_colaborador.col_dt_cadastro,                       ');
    Query.SQL.Add('    tb_colaborador.col_editado                            ');
    Query.SQL.Add('from tb_colaborador                                       ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('   (                                                      ');
    Query.SQL.Add('      (tb_colaborador.col_empresa = :col_empresa)         ');
    Query.SQL.Add('   and                                                    ');
    Query.SQL.Add('      (tb_colaborador.col_id = :col_id)                   ');
    Query.SQL.Add('   )                                                      ');

    Query.ParamByName('col_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('col_id').AsInteger := pColaborador;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      objColaborador.ColId           :=   Query.FieldByName('col_id').AsInteger;
      objColaborador.ColNome         :=   Trim(Query.FieldByName('col_nome').AsString);
      objColaborador.ColApelido      :=   Trim(Query.FieldByName('col_apelido').AsString);
      objColaborador.ColCpf          :=   Trim(Query.FieldByName('col_cpf').AsString);
      objColaborador.ColRg           :=   Trim(Query.FieldByName('col_rg').AsString);
      objColaborador.ColEndereco     :=   Trim(Query.FieldByName('col_endereco').AsString);
      objColaborador.ColComplemento  :=   Trim(Query.FieldByName('col_complemento').AsString);
      objColaborador.ColNumero       :=   Trim(Query.FieldByName('col_numero').AsString);
      objColaborador.ColBairro       :=   Trim(Query.FieldByName('col_bairro').AsString);
      objColaborador.ColFuncao       :=   Trim(Query.FieldByName('col_funcao').AsString);
      objColaborador.ColProfissao    :=   Trim(Query.FieldByName('col_cep').AsString);
      objColaborador.ColSalario      :=   Query.FieldByName('col_salario').AsCurrency;
      objColaborador.ColEstadoCivil  :=   Trim(Query.FieldByName('col_estado_civil').AsString);
      objColaborador.ColCidade       :=   UClassCidade.RetornarDadosCidade(Query.FieldByName('col_cidade').AsInteger, EmptyStr);
      objColaborador.FColCep         :=   Trim(Query.FieldByName('col_cep').AsString);
      objColaborador.ColDtCadastro   :=   Query.FieldByName('col_dt_cadastro').AsDateTime;
      objColaborador.ColDtNascimento :=   Query.FieldByName('col_dt_nascimento').AsDateTime;
      objColaborador.ColStatus       :=   Trim(Query.FieldByName('col_status').AsString);
    end
    else
      objColaborador.ColId := 0;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := objColaborador;
end;
end.
