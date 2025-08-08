unit UClassTecnico;

interface

uses UClassGlobal, UDMTecnico, DB, FireDAC.Comp.client, UDMBase, SysUtils, UClassCidade;

Type
  TTecnico = Class
  Protected
    FTecId                   : Integer;
    FTeclNome                : string;
    FTecApelido              : string;
    FTecCpf                  : string;
    FTecRg                 : string;
    FTecEndereco             : string;
    FTecComplemento          : string;
    FTecNumero               : string;
    FTecBairro               : string;
    FTecCidade               : TCidade;
    FTecCep                  : string;
    FTecTelefone             : string;
    FTecFax                  : string;
    FTecCelular              : string;
    FTecEmail                : string;
    FTecContato              : string;
    FTecObservacao           : string;
    FTecDtCadastro           : TDate;
    FTecDtNascimento         : TDate;
    FTecStatus               : string;
    FTecComissaoPerc         : Currency;

  Published
    property TecId               : Integer read FTecId                  write FTecId               ;
    property TeclNome            : string   read FTeclNome              write FTeclNome            ;
    property TecApelido          : string   read FTecApelido            write FTecApelido          ;
    property TecCpf              : string   read FTecCpf                write FTecCpf              ;
    property TecRg               : string   read FTecRg                 write FTecRg               ;
    property TecEndereco         : string   read FTecEndereco           write FTecEndereco         ;
    property TecComplemento      : string   read FTecComplemento        write FTecComplemento      ;
    property TecNumero           : string   read FTecNumero             write FTecNumero           ;
    property TecBairro           : string   read FTecBairro             write FTecBairro           ;
    property TecCidade           : TCidade  read FTecCidade             write FTecCidade           ;
    property TecCep              : string   read FTecCep                write FTecCep              ;
    property TecTelefone         : string   read FTecTelefone           write FTecTelefone         ;
    property TecFax              : string   read FTecFax                write FTecFax              ;
    property TecCelular          : string   read FTecCelular            write FTecCelular          ;
    property TecEmail            : string   read FTecEmail              write FTecEmail            ;
    property TecContato          : string   read FTecContato            write FTecContato          ;
    property TecObservacao       : string   read FTecObservacao         write FTecObservacao       ;
    property TecDtCadastro       : TDate    read FTecDtCadastro         write FTecDtCadastro       ;
    property TecDtNascimento     : TDate    read FTecDtNascimento       write FTecDtNascimento     ;
    property TecStatus           : string   read FTecStatus             write FTecStatus           ;
    property TecComissaoPerc     : Currency   read FTecComissaoPerc       write FTecComissaoPerc     ;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure AbrirQueryPesquisa();
  procedure FecharQueryPesquisa();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function ExisteCPF(pTecnico: Integer; pCPF: string): Boolean;
  function RetornarDadosTecnico(pTecnico: Integer): TTecnico;
  function RetornaQueryPesquisa : TFDQuery;

  // Relatorio Comissao Tecnico
  procedure AbrirQueryRelComissaoTecnico(pTecnico, pTipoData: string; pDataInicial, pDataFinal: TDate);
  procedure AbrirQueryRelComissaoTecnicoOrdensServico(pTecnico: Integer);
  procedure FecharQueryRelComissaoTecnico();
  procedure FecharQueryRelComissaoTecnicoOrdensServico();

  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria;

procedure AbrirQueryLista;
begin
  DMTecnico.fdqryLISTA_TECNICO.ParamByName('tec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMTecnico.fdqryLISTA_TECNICO.Open();
end;

procedure FecharQueryLista;
begin
  DMTecnico.fdqryLISTA_TECNICO.Close;
  if (DMTecnico.fdtrnsTecnico.Active) then
    DMTecnico.fdtrnsTecnico.Commit;
end;

procedure AbrirQueryPesquisa;
begin
  DMTecnico.fdqryPESQUISA_TECNICO.ParamByName('tec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMTecnico.fdqryPESQUISA_TECNICO.Open();
end;

procedure FecharQueryPesquisa;
begin
  DMTecnico.fdqryPESQUISA_TECNICO.Close;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMTecnico.fdqryLISTA_TECNICO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMTecnico.fdqryLISTA_TECNICO);
  DMTecnico.fdqryLISTA_TECNICO.SQL.Clear;
  DMTecnico.fdqryLISTA_TECNICO.SQL.Add(SqlPadrao);
  DMTecnico.fdqryLISTA_TECNICO.SQL.Add(' where ( tb_tecnico.tec_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMTecnico.fdqryLISTA_TECNICO.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMTecnico.fdqryLISTA_TECNICO.SQL.Add(' order by tb_tecnico.tec_id desc ');
  DMTecnico.fdqryLISTA_TECNICO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  UClassCidade.AbrirQueryLista;
  DMTecnico.fdqryTB_TECNICO.Close;
  DMTecnico.fdqryTB_TECNICO.ParamByName('tec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMTecnico.fdqryTB_TECNICO.ParamByName('tec_id').AsInteger := pAbertura.pInteger01;
  DMTecnico.fdqryTB_TECNICO.Open;
end;

function RetornaQueryPesquisa : TFDQuery;
begin
  DMTecnico.fdqryPESQUISA_TECNICO.ParamByName('tec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMTecnico.fdqryPESQUISA_TECNICO;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vTecnicoID, vTecnicoNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vTecnicoID := DMTecnico.fdqryTB_TECNICOTEC_ID.AsString;
    vTecnicoNome := DMTecnico.fdqryTB_TECNICOTEC_NOME.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMTecnico.fdqryTB_TECNICO.State in [dsEdit, dsInsert]) then
        DMTecnico.fdqryTB_TECNICO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMTecnico.fdqryTB_TECNICO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMTecnico.fdqryTB_TECNICO;
      UClassAuditoria.AuditarQuery('TB_TECNICO', 'TECNICOS', vTecnicoID, vTecnicoNome, Acao, getNow, QryAnterior, QryNovo, DMTecnico.fdtrnsTecnico, TGlobal.GetInstance.UsuId);
    end;
    if (DMTecnico.fdtrnsTecnico.Active) then
      DMTecnico.fdtrnsTecnico.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMTecnico.fdqryTB_TECNICO.State in [dsEdit]) then
      DMTecnico.fdqryTB_TECNICO.Cancel;
    if (DMTecnico.fdtrnsTecnico.Active) then
      DMTecnico.fdtrnsTecnico.Rollback;
  end;
  DMTecnico.fdqryTB_TECNICO.Close;
  UClassCidade.FecharQueryLista;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMTecnico.fdtrnsTecnico.StartTransaction;
  DMTecnico.fdqryTB_TECNICO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMTecnico.fdqryTB_TECNICO.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMTecnico.fdqryTB_TECNICOTEC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMTecnico.fdqryTB_TECNICOTEC_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_TECNICO');

    // 4 - Preecher os campos chave
    DMTecnico.fdqryTB_TECNICOTEC_DT_CADASTRO.AsDateTime := getDate;
    DMTecnico.fdqryTB_TECNICOTEC_STATUS.AsString := 'A';
    DMTecnico.fdqryTB_TECNICOTEC_COMISSAO_PERC.AsCurrency := 0;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMTecnico.fdqryTB_TECNICO.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMTecnico.fdtrnsTecnico;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMTecnico.fdqryTB_TECNICO.SQL.Text;
    QryAnterior.ParamByName('tec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('tec_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function ExisteCPF(pTecnico: Integer; pCPF: string): Boolean;
var
  Query: TFDQuery;
  existe: Boolean;
begin
  Query := TFDQuery.Create(nil);
  existe := False;
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMTecnico.fdtrnsTecnico;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select '''' from tb_tecnico ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  (tb_tecnico.tec_empresa = :tec_empresa) and ');
    Query.SQL.Add('  (tb_tecnico.tec_id <> :tec_id) and ');
    Query.SQL.Add('  (tb_tecnico.tec_cpf = :tec_cpf) ');
    Query.ParamByName('tec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('tec_id').AsInteger := pTecnico;
    Query.ParamByName('tec_cpf').AsString := pCPF;
    Query.Open;
    if (Query.RecordCount > 0) then
      existe := True;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := existe;
end;

function RetornarDadosTecnico(pTecnico: Integer): TTecnico;
var
  Query: TFDQuery;
  vTecnico: TTecnico;
begin
  vTecnico := TTecnico.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMTecnico.fdtrnsTecnico;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                    ');
    Query.SQL.Add('    tb_tecnico.tec_empresa,                               ');
    Query.SQL.Add('    tb_tecnico.tec_id,                                    ');
    Query.SQL.Add('    tb_tecnico.tec_nome,                                  ');
    Query.SQL.Add('    tb_tecnico.tec_apelido,                               ');
    Query.SQL.Add('    tb_tecnico.tec_cpf,                                   ');
    Query.SQL.Add('    tb_tecnico.tec_rg,                                    ');
    Query.SQL.Add('    tb_tecnico.tec_endereco,                              ');
    Query.SQL.Add('    tb_tecnico.tec_complemento,                           ');
    Query.SQL.Add('    tb_tecnico.tec_numero,                                ');
    Query.SQL.Add('    tb_tecnico.tec_bairro,                                ');
    Query.SQL.Add('    tb_tecnico.tec_cidade,                                ');
    Query.SQL.Add('    tb_tecnico.tec_cep,                                   ');
    Query.SQL.Add('    tb_tecnico.tec_telefone,                              ');
    Query.SQL.Add('    tb_tecnico.tec_fax,                                   ');
    Query.SQL.Add('    tb_tecnico.tec_celular,                               ');
    Query.SQL.Add('    tb_tecnico.tec_email,                                 ');
    Query.SQL.Add('    tb_tecnico.tec_contato,                               ');
    Query.SQL.Add('    tb_tecnico.tec_observacao,                            ');
    Query.SQL.Add('    tb_tecnico.tec_dt_cadastro,                           ');
    Query.SQL.Add('    tb_tecnico.tec_dt_nascimento,                         ');
    Query.SQL.Add('    tb_tecnico.tec_status,                                ');
    Query.SQL.Add('    tb_tecnico.tec_comissao_perc                          ');
    Query.SQL.Add('from tb_tecnico                                           ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('   (                                                      ');
    Query.SQL.Add('      (tb_tecnico.tec_empresa = :tec_empresa)             ');
    Query.SQL.Add('   and                                                    ');
    Query.SQL.Add('      (tb_tecnico.tec_id = :tec_id)                       ');
    Query.SQL.Add('   )                                                      ');

    Query.ParamByName('tec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('tec_id').AsInteger := pTecnico;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vTecnico.TecId               :=   Query.FieldByName('tec_id').AsInteger;
      vTecnico.TeclNome            :=   Query.FieldByName('tec_nome').AsString;
      vTecnico.TecApelido          :=   Query.FieldByName('tec_apelido').AsString;
      vTecnico.TecCpf              :=   Query.FieldByName('tec_cpf').AsString;
      vTecnico.TecRg               :=   Query.FieldByName('tec_rg').AsString;
      vTecnico.TecEndereco         :=   Query.FieldByName('tec_endereco').AsString;
      vTecnico.TecComplemento      :=   Query.FieldByName('tec_complemento').AsString;
      vTecnico.TecNumero           :=   Query.FieldByName('tec_numero').AsString;
      vTecnico.TecBairro           :=   Query.FieldByName('tec_bairro').AsString;
      vTecnico.TecCidade           :=   UClassCidade.RetornarDadosCidade(Query.FieldByName('tec_cidade').AsInteger, EmptyStr);
      vTecnico.TecCep              :=   Query.FieldByName('tec_cep').AsString;
      vTecnico.TecTelefone         :=   Query.FieldByName('tec_telefone').AsString;
      vTecnico.TecFax              :=   Query.FieldByName('tec_fax').AsString;
      vTecnico.TecCelular          :=   Query.FieldByName('tec_celular').AsString;
      vTecnico.TecEmail            :=   Query.FieldByName('tec_email').AsString;
      vTecnico.TecContato          :=   Query.FieldByName('tec_contato').AsString;
      vTecnico.TecObservacao       :=   Query.FieldByName('tec_observacao').AsString;
      vTecnico.TecDtCadastro       :=   Query.FieldByName('tec_dt_cadastro').AsDateTime;
      vTecnico.TecDtNascimento     :=   Query.FieldByName('tec_dt_nascimento').AsDateTime;
      vTecnico.TecStatus           :=   Query.FieldByName('tec_status').AsString;
      vTecnico.TecComissaoPerc     :=   Query.FieldByName('tec_comissao_perc').AsCurrency;
    end
    else
      vTecnico.TecId := 0;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vTecnico;
end;

procedure AbrirQueryRelComissaoTecnico(pTecnico, pTipoData: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMTecnico.fdqryRel_Comissao_Tecnico.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMTecnico.fdqryRel_Comissao_Tecnico);
  DMTecnico.fdqryRel_Comissao_Tecnico.SQL.Clear;
  DMTecnico.fdqryRel_Comissao_Tecnico.SQL.Add(SqlPadrao);

  DMTecnico.fdqryRel_Comissao_Tecnico.SQL.Add(' where (tb_ordem_servico.os_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  DMTecnico.fdqryRel_Comissao_Tecnico.SQL.Add(' and (tb_ordem_servico.os_status = ''E'') or (tb_ordem_servico.os_status = ''F'')');

  if (pTecnico <> EmptyStr) then
    DMTecnico.fdqryRel_Comissao_Tecnico.SQL.Add(' and (tb_ordem_servico.os_tecnico = ' + pTecnico + ')' );

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
  begin
    if (pTipoData = 'EMISSAO') then
      DMTecnico.fdqryRel_Comissao_Tecnico.SQL.Add(' and (tb_ordem_servico.os_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')')
    else
    if (pTipoData = 'ENTREGA') then
      DMTecnico.fdqryRel_Comissao_Tecnico.SQL.Add(' and (tb_ordem_servico.os_dt_entrega between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')');
  end;

  DMTecnico.fdqryRel_Comissao_Tecnico.SQL.Add(' group by tb_ordem_servico.os_tecnico, tb_tecnico.tec_nome, tb_tecnico.tec_comissao_perc ');
  DMTecnico.fdqryRel_Comissao_Tecnico.SQL.Add(' order by valor_comissao desc ');

  DMTecnico.fdqryRel_Comissao_Tecnico.Open;
end;

procedure AbrirQueryRelComissaoTecnicoOrdensServico(pTecnico: Integer);
begin
  DMTecnico.fdqryRel_Comissao_Tecnico_OS.Close;
  DMTecnico.fdqryRel_Comissao_Tecnico_OS.ParamByName('os_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMTecnico.fdqryRel_Comissao_Tecnico_OS.ParamByName('os_tecnico').AsInteger := pTecnico;
  DMTecnico.fdqryRel_Comissao_Tecnico_OS.Open;
end;

procedure FecharQueryRelComissaoTecnico();
begin
  DMTecnico.fdqryRel_Comissao_Tecnico.Close;
  if (DMTecnico.fdtrnsTecnico.Active) then
    DMTecnico.fdtrnsTecnico.Commit;
end;

procedure FecharQueryRelComissaoTecnicoOrdensServico();
begin
  DMTecnico.fdqryRel_Comissao_Tecnico_OS.Close;
end;
end.
