unit UClassCliente;

interface

//      Testando Diego

uses UClassGlobal, UDMCliente, DB, FireDAC.Comp.Client, UDMBase, SysUtils, UClassCidade, System.Classes,
     Controls, Vcl.Dialogs, System.StrUtils, System.Variants, ACBrPosPrinter;
Type
  TCliente = Class
  Protected
    FCliId                   : Integer;
    FCliRSocialNome          : string;
    FCliTipoPessoa           : string;
    FCliFantasiaApelido      : string;
    FCliCnpjCpf              : string;
    FCliIeRg                 : string;
    FCliEndereco             : string;
    FCliComplemento          : string;
    FCliNumero               : string;
    FCliBairro               : string;
    FCliCidade               : TCidade;
    FCliCep                  : string;
    FCliTelefone             : string;
    FCliFax                  : string;
    FCliCelular              : string;
    FCliEmail                : string;
    FCliContato              : string;
    FCliObservacao           : string;
    FCliMsgAlerta            : string;
    FCliDtCadastro           : TDate;
    FCliDtNascimento         : TDate;
    FCliStatus               : string;
    FCliLimiteCredito        : Currency;
    FCliLimiteDisponivel     : Currency;
    FCliAutorizado1          : string;
    FCliAutorizado2          : string;
    FCliTelAut1              : string;
    FCliTelAut2              : string;
    FCliFormaPagto           : Integer;
    FCliFormaPagtoTablet     : Integer;
    FCliAlterarFormaPagto    : string;
    FCliAjuste               : Currency;
    FCliAjustar              : String;
    FCliEspPercDesconto      : Currency;
    FCliEspecial             : string;
    FCliVendedor             : Integer;
    FCliTabelaPreco          : Integer;
    FCliGrupo                : Integer;
    FCliNrParcelas           : Integer;
    FCliIntervalo            : Integer;
    FCliRegime               : String;
    FCliPermiteDesconto      : String;
    FCliPrecoVendaCusto      : String;
    FCliValorMensalidade     : Currency;

  Published
    property CliId               : Integer  read FCliId                 write FCliId               ;
    property CliRSocialNome      : string   read FCliRSocialNome        write FCliRSocialNome      ;
    property CliTipoPessoa       : string   read FCliTipoPessoa         write FCliTipoPessoa       ;
    property CliFantasiaApelido  : string   read FCliFantasiaApelido    write FCliFantasiaApelido  ;
    property CliCnpjCpf          : string   read FCliCnpjCpf            write FCliCnpjCpf          ;
    property CliIeRg             : string   read FCliIeRg               write FCliIeRg             ;
    property CliEndereco         : string   read FCliEndereco           write FCliEndereco         ;
    property CliComplemento      : string   read FCliComplemento        write FCliComplemento      ;
    property CliNumero           : string   read FCliNumero             write FCliNumero           ;
    property CliBairro           : string   read FCliBairro             write FCliBairro           ;
    property CliCidade           : TCidade  read FCliCidade             write FCliCidade           ;
    property CliCep              : string   read FCliCep                write FCliCep              ;
    property CliTelefone         : string   read FCliTelefone           write FCliTelefone         ;
    property CliFax              : string   read FCliFax                write FCliFax              ;
    property CliCelular          : string   read FCliCelular            write FCliCelular          ;
    property CliEmail            : string   read FCliEmail              write FCliEmail            ;
    property CliContato          : string   read FCliContato            write FCliContato          ;
    property CliObservacao       : string   read FCliObservacao         write FCliObservacao       ;
    property CliMsgAlerta        : string   read FCliMsgAlerta          write FCliMsgAlerta       ;
    property CliDtCadastro       : TDate    read FCliDtCadastro         write FCliDtCadastro       ;
    property CliDtNascimento     : TDate    read FCliDtNascimento       write FCliDtNascimento     ;
    property CliStatus           : string   read FCliStatus             write FCliStatus           ;
    property CliLimiteCredito    : Currency read FCliLimiteCredito      write FCliLimiteCredito    ;
    property CliLimiteDisponivel : Currency read FCliLimiteDisponivel   write FCliLimiteDisponivel ;
    property CliAutorizado1      : string   read FCliAutorizado1        write FCliAutorizado1      ;
    property CliAutorizado2      : string   read FCliAutorizado2        write FCliAutorizado2      ;
    property CliTelAut1          : string   read FCliTelAut1            write FCliTelAut1          ;
    property CliTelAut2          : string   read FCliTelAut2            write FCliTelAut2          ;
    property CliFormaPagto       : Integer  read FCliFormaPagto         write FCliFormaPagto       ;
    property CliFormaPagtoTablet : Integer  read FCliFormaPagtoTablet   write FCliFormaPagtoTablet ;
    property CliAlterarFormaPagto: string   read FCliAlterarFormaPagto  write FCliAlterarFormaPagto;
    property CliAjuste           : Currency read FCliAjuste             write FCliAjuste           ;
    property CliAjustar          : string   read FCliAjustar            write FCliAjustar          ;
    property CliEspPercDesconto  : Currency read FCliEspPercDesconto    write FCliEspPercDesconto  ;
    property CliEspecial         : string   read FCliEspecial           write FCliEspecial         ;
    property CliVendedor         : Integer  read FCliVendedor           write FCliVendedor         ;
    property CliTabelaPreco      : Integer  read FCliTabelaPreco        write FCliTabelaPreco      ;
    property CliGrupo            : Integer  read FCliGrupo              write FCliGrupo            ;
    property CliNrParcelas       : Integer  read FCliNrParcelas         write FCliNrParcelas       ;
    property CliIntervalo        : Integer  read FCliIntervalo          write FCliIntervalo        ;
    property CliRegime           : string   read FCliRegime             write FCliRegime           ;
    property CliPermiteDesconto  : string   read FCliPermiteDesconto    write FCliPermiteDesconto  ;
    property CliValorMensalidade : Currency read FCliValorMensalidade   write FCliValorMensalidade  ;
    property CliPrecoVendaCusto  : string   read FCliPrecoVendaCusto    write FCliPrecoVendaCusto  ;
  End;

  TProdPrecoLicitacao = Class
  Protected
    FPrplEmpresa     : Integer;
    FPrplId          : Integer;
    FPrplProduto     : Integer;
    FPrplCliente     : Integer;
    FPrplTipoServico : Integer;
    FPrplDataInicio  : TDate;
    FPrplDataTermino : TDate;
    FPrplPrecoVenda  : Currency;
  Published
    property PrplEmpresa     : integer  read FPrplEmpresa      write FPrplEmpresa;
    property PrplId          : integer  read FPrplId           write FPrplId;
    property PrplProduto     : integer  read FPrplProduto      write FPrplProduto;
    property PrplCliente     : integer  read FPrplCliente      write FPrplCliente;
    property PrplTipoServico : integer  read FPrplTipoServico  write FPrplTipoServico;
    property PrplDataInicio  : TDate    read FPrplDataInicio   write FPrplDataInicio;
    property PrplDataTermino : TDate    read FPrplDataTermino  write FPrplDataTermino;
    property PrplPrecoVenda  : Currency read FPrplPrecoVenda   write FPrplPrecoVenda;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure AbrirQueryPesquisa();
  procedure FecharQueryPesquisa();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function ExisteCNPJCPF(pCliente: Integer; pCNPJ: string): Boolean;
  function RetornarDadosCliente(pCliente: Integer): TCliente;
  function RetornaQueryPesquisa : TFDQuery;
  procedure IncluirCliente(pObjCliente: TCliente);

  procedure AbrirQueryHistorico(pCliente: Integer);


  //Update vendedor cliente
  procedure AtualizarVendedorClientes(pCidade, pVendedor: Integer);

  //Relatorio
  function QtdeClientesAtivos(pQuebra: String; pCodigo: Integer): Integer; // Quebra: V - VENDEDOR, C - CIDADE, R - REGIAO

  //Filtrar
  procedure FiltrarQueryCliente(pCodigo, pStatus, pTipoPessoa, pIeRg, pCnpjCpf, pCidade, pTabelaPreco, pVendedor: string);

  var
    QryProdPrecoLicitacaoAnterior, QryProdPrecoLicitacaoNovo : TFDQuery;
    QryAnterior, QryNovo, QryAnteriorConf, QryNovoConf: TFDQuery;
    vAcaoConf, vDescRecebimento: string;
    vBorderoRecebimento: Integer;
    vHint: THintWindow;
    vImpRel: TStrings;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa;

procedure AbrirQueryLista;
begin
  DMCliente.fdqryLISTA_CLIENTE.Close;
  DMCliente.fdqryLISTA_CLIENTE.ParamByName('cli_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCliente.fdqryLISTA_CLIENTE.Open();
end;

procedure FecharQueryLista;
begin
  DMCliente.fdqryLISTA_CLIENTE.Close;
  if (DMCliente.fdtrnsCliente.Active) then
    DMCliente.fdtrnsCliente.Commit;
end;

procedure AbrirQueryPesquisa;
begin
  DMCliente.fdqryPESQUISA_CLIENTE.Close;
  DMCliente.fdqryPESQUISA_CLIENTE.ParamByName('cli_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCliente.fdqryPESQUISA_CLIENTE.Open();
end;

procedure FecharQueryPesquisa;
begin
  DMCliente.fdqryPESQUISA_CLIENTE.Close;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMCliente.fdqryLISTA_CLIENTE.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMCliente.fdqryLISTA_CLIENTE);
  DMCliente.fdqryLISTA_CLIENTE.SQL.Clear;
  DMCliente.fdqryLISTA_CLIENTE.SQL.Add(SqlPadrao);
  DMCliente.fdqryLISTA_CLIENTE.SQL.Add(' where ( tb_cliente.cli_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' ) ');
  DMCliente.fdqryLISTA_CLIENTE.SQL.Add('   and ((coalesce(tb_cliente.cli_rsocial_nome, '''') <> '''')) ');
  if (pValor <> EmptyStr) then
    DMCliente.fdqryLISTA_CLIENTE.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMCliente.fdqryLISTA_CLIENTE.SQL.Add(' order by tb_cliente.cli_rsocial_nome ');
  DMCliente.fdqryLISTA_CLIENTE.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  UClassCidade.AbrirQueryLista;

  DMCliente.fdqryTB_CLIENTE.Close;
  DMCliente.fdqryTB_CLIENTE.ParamByName('cli_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCliente.fdqryTB_CLIENTE.ParamByName('cli_id').AsInteger := pAbertura.pInteger01;
  DMCliente.fdqryTB_CLIENTE.Open;
end;

function RetornaQueryPesquisa : TFDQuery;
begin
//  DMCliente.fdqryPESQUISA_CLIENTE.Close;
  DMCliente.fdqryPESQUISA_CLIENTE.ParamByName('cli_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMCliente.fdqryPESQUISA_CLIENTE;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vClienteID, vClienteNome: string; // Variavel para armazenar ID e Nome para Auditoria
  vId: Integer;
begin
  vId := DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger;
  if (Botao = 'CON') then
  begin
    vClienteID := DMCliente.fdqryTB_CLIENTECLI_ID.AsString;
    vClienteNome := DMCliente.fdqryTB_CLIENTECLI_RSOCIAL_NOME.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMCliente.fdqryTB_CLIENTE.State in [dsEdit, dsInsert]) then
      begin
        if (DMCliente.fdqryTB_CLIENTE.Modified) then
          DMCliente.fdqryTB_CLIENTECLI_EDITADO.AsString := 'S';
        // Gravar
        DMCliente.fdqryTB_CLIENTE.Post;
      end;
    end
    else
    if (Acao = 'E') then
    begin
      DMCliente.fdqryTB_CLIENTE.Delete;
    end;

    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMCliente.fdqryTB_CLIENTE;
      UClassAuditoria.AuditarQuery('TB_CLIENTE', 'CLIENTES', vClienteID, vClienteNome, Acao, getNow, QryAnterior, QryNovo, DMCliente.fdtrnsCliente, TGlobal.GetInstance.UsuId);
    end;

    // Comitar
    if (DMCliente.fdtrnsCliente.Active) then
      DMCliente.fdtrnsCliente.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMCliente.fdqryTB_CLIENTE.State in [dsEdit]) then
      DMCliente.fdqryTB_CLIENTE.Cancel;
    if (DMCliente.fdtrnsCliente.Active) then
      DMCliente.fdtrnsCliente.Rollback;
    if (Acao = 'I') then
      TGlobal.GetInstance.DeletarID('TB_CLIENTE', vId);
  end;
  UClassCidade.FecharQueryLista;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMCliente.fdtrnsCliente.StartTransaction;
  DMCliente.fdqryTB_CLIENTE.Close;

  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMCliente.fdqryTB_CLIENTE.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMCliente.fdqryTB_CLIENTECLI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_CLIENTE');

    // 4 - Preecher os campos chave
    DMCliente.fdqryTB_CLIENTECLI_DT_CADASTRO.AsDateTime := getDate;
    DMCliente.fdqryTB_CLIENTECLI_STATUS.AsString := 'A';
    DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString := 'F';
    DMCliente.fdqryTB_CLIENTECLI_ESPECIAL.AsString := 'N';
    DMCliente.fdqryTB_CLIENTECLI_BLOQUEADO.AsString := 'N';
    DMCliente.fdqryTB_CLIENTECLI_AJUSTAR.AsString := 'S';
    DMCliente.fdqryTB_CLIENTECLI_ALTERAR_FORMA_PAGTO.AsString := 'S';
    DMCliente.fdqryTB_CLIENTECLI_LIMITE_CREDITO.AsFloat := 0;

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
    QryAnterior.SQL.Text := DMCliente.fdqryTB_CLIENTE.SQL.Text;
    QryAnterior.ParamByName('cli_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('cli_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

     // 2 - Colocar o dataset em modo de edição
    DMCliente.fdqryTB_CLIENTE.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function ExisteCNPJCPF(pCliente: Integer; pCNPJ: string): Boolean;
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
    Query.SQL.Add('select '''' from tb_cliente ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  (tb_cliente.cli_empresa = :cli_empresa) and ');
    Query.SQL.Add('  (tb_cliente.cli_id <> :cli_id) and ');
    Query.SQL.Add('  (tb_cliente.cli_cnpj_cpf = :cli_cnpj_cpf) ');
    Query.ParamByName('cli_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cli_id').AsInteger := pCliente;
    Query.ParamByName('cli_cnpj_cpf').AsString := pCNPJ;
    Query.Open;
    if (Query.RecordCount > 0) then
      existe := True;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := existe;
end;

function RetornarDadosCliente(pCliente: Integer): TCliente;
var
  Query: TFDQuery;
  vCliente: TCliente;
begin
  vCliente := TCliente.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCliente.fdtrnsCliente;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                    ');
    Query.SQL.Add('    tb_cliente.cli_empresa,                               ');
    Query.SQL.Add('    tb_cliente.cli_id,                                    ');
    Query.SQL.Add('    tb_cliente.cli_tipo_pessoa,                           ');
    Query.SQL.Add('    tb_cliente.cli_rsocial_nome,                          ');
    Query.SQL.Add('    tb_cliente.cli_fantasia_apelido,                      ');
    Query.SQL.Add('    tb_cliente.cli_cnpj_cpf,                              ');
    Query.SQL.Add('    tb_cliente.cli_ie_rg,                                 ');
    Query.SQL.Add('    tb_cliente.cli_endereco,                              ');
    Query.SQL.Add('    tb_cliente.cli_complemento,                           ');
    Query.SQL.Add('    tb_cliente.cli_numero,                                ');
    Query.SQL.Add('    tb_cliente.cli_bairro,                                ');
    Query.SQL.Add('    tb_cliente.cli_cidade,                                ');
    Query.SQL.Add('    tb_cliente.cli_cep,                                   ');
    Query.SQL.Add('    tb_cliente.cli_telefone,                              ');
    Query.SQL.Add('    tb_cliente.cli_fax,                                   ');
    Query.SQL.Add('    tb_cliente.cli_celular,                               ');
    Query.SQL.Add('    tb_cliente.cli_email,                                 ');
    Query.SQL.Add('    tb_cliente.cli_contato,                               ');
    Query.SQL.Add('    tb_cliente.cli_observacao,                            ');
    Query.SQL.Add('    tb_cliente.cli_mensagem_alerta,                            ');
    Query.SQL.Add('    tb_cliente.cli_dt_cadastro,                           ');
    Query.SQL.Add('    tb_cliente.cli_dt_nascimento,                         ');
    Query.SQL.Add('    tb_cliente.cli_limite_credito,                        ');
    Query.SQL.Add('    tb_cliente.cli_comprador_autorizado_1,                ');
    Query.SQL.Add('    tb_cliente.cli_comprador_autorizado_2,                ');
    Query.SQL.Add('    tb_cliente.cli_tel_comp_autorizado_1,                 ');
    Query.SQL.Add('    tb_cliente.cli_tel_comp_autorizado_2,                 ');
    Query.SQL.Add('     (select coalesce(valor_disponivel, 0) from sp_limite_disponivel(tb_cliente.cli_empresa, tb_cliente.cli_id, current_date))as limite_disponivel, ');
    Query.SQL.Add('    coalesce(tb_cliente.cli_ajuste, -1) as cli_ajuste ,   ');
    Query.SQL.Add('    tb_cliente.cli_ajustar,                               ');
    Query.SQL.Add('    tb_cliente.cli_forma_pgto,                            ');
    Query.SQL.Add('    tb_cliente.cli_forma_pagto_tablet,                    ');
    Query.SQL.Add('    tb_cliente.cli_alterar_forma_pagto,                   ');
    Query.SQL.Add('    tb_cliente.cli_status,                                ');
    Query.SQL.Add('    tb_cliente.cli_ajuste,                                ');
    Query.SQL.Add('    tb_cliente.cli_esp_percentual_desconto,               ');
    Query.SQL.Add('    tb_cliente.cli_especial,                              ');
    Query.SQL.Add('    tb_cliente.cli_tabela_preco,                          ');
    Query.SQL.Add('    tb_cliente.cli_vendedor,                              ');
    Query.SQL.Add('    tb_cliente.cli_regime,                                ');
    Query.SQL.Add('    tb_cliente.cli_permite_desconto,                       ');
    Query.SQL.Add('    coalesce(tb_cliente.cli_valor_mensalidade, 0) as cli_valor_mensalidade, ');
    Query.SQL.Add('    coalesce(tb_cliente.cli_nr_parcelas, 0) as cli_nr_parcelas,   ');
    Query.SQL.Add('    coalesce(tb_cliente.cli_intervalo, 0) as cli_intervalo, ');
    Query.SQL.Add('    coalesce(tb_cliente.cli_preco_venda_custo, ''V'') as cli_preco_venda_custo ');
    Query.SQL.Add('from tb_cliente                                           ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('   (                                                      ');
    Query.SQL.Add('      (tb_cliente.cli_empresa = :cli_empresa)             ');
    Query.SQL.Add('   and                                                    ');
    Query.SQL.Add('      (tb_cliente.cli_id = :cli_id)                       ');
    Query.SQL.Add('   )                                                      ');

    Query.ParamByName('cli_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cli_id').AsInteger := pCliente;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vCliente.CliId               :=   Query.FieldByName('cli_id').AsInteger;
      vCliente.CliRSocialNome      :=   Trim(Query.FieldByName('cli_rsocial_nome').AsString);
      vCliente.CliTipoPessoa       :=   Trim(Query.FieldByName('cli_tipo_pessoa').AsString);
      vCliente.CliFantasiaApelido  :=   Trim(Query.FieldByName('cli_fantasia_apelido').AsString);
      vCliente.CliCnpjCpf          :=   Trim(Query.FieldByName('cli_cnpj_cpf').AsString);
      vCliente.CliIeRg             :=   Trim(Query.FieldByName('cli_ie_rg').AsString);
      vCliente.CliEndereco         :=   Trim(Query.FieldByName('cli_endereco').AsString);
      vCliente.CliComplemento      :=   Trim(Query.FieldByName('cli_complemento').AsString);
      vCliente.CliNumero           :=   Trim(Query.FieldByName('cli_numero').AsString);
      vCliente.CliBairro           :=   Trim(Query.FieldByName('cli_bairro').AsString);
      vCliente.CliCidade           :=   UClassCidade.RetornarDadosCidade(Query.FieldByName('cli_cidade').AsInteger, EmptyStr);
      vCliente.CliCep              :=   Trim(Query.FieldByName('cli_cep').AsString);
      vCliente.CliTelefone         :=   Trim(Query.FieldByName('cli_telefone').AsString);
      vCliente.CliFax              :=   Trim(Query.FieldByName('cli_fax').AsString);
      vCliente.CliCelular          :=   Trim(Query.FieldByName('cli_celular').AsString);
      vCliente.CliEmail            :=   Trim(Query.FieldByName('cli_email').AsString);
      vCliente.CliContato          :=   Trim(Query.FieldByName('cli_contato').AsString);
      vCliente.CliObservacao       :=   Trim(Query.FieldByName('cli_observacao').AsString);
      vCliente.CliMsgAlerta        :=   Trim(Query.FieldByName('cli_mensagem_alerta').AsString);
      vCliente.CliDtCadastro       :=   Query.FieldByName('cli_dt_cadastro').AsDateTime;
      vCliente.CliDtNascimento     :=   Query.FieldByName('cli_dt_nascimento').AsDateTime;
      vCliente.CliLimiteCredito    :=   Query.FieldByName('cli_limite_credito').AsCurrency;
      vCliente.CliLimiteDisponivel :=   Query.FieldByName('limite_disponivel').AsCurrency;
      vCliente.CliAutorizado1      :=   Trim(Query.FieldByName('cli_comprador_autorizado_1').AsString);
      vCliente.CliAutorizado2      :=   Trim(Query.FieldByName('cli_comprador_autorizado_2').AsString);
      vCliente.CliTelAut1          :=   Trim(Query.FieldByName('cli_tel_comp_autorizado_1').AsString);
      vCliente.CliTelAut2          :=   Trim(Query.FieldByName('cli_tel_comp_autorizado_2').AsString);
      vCliente.CliStatus           :=   Trim(Query.FieldByName('cli_status').AsString);
      vCliente.CliAjuste           :=   Query.FieldByName('cli_ajuste').AsCurrency;
      vCliente.CliAjustar          :=   Query.FieldByName('cli_ajustar').AsString;
      vCliente.CliFormaPagto       :=   Query.FieldByName('cli_forma_pgto').AsInteger;
      vCliente.CliFormaPagtoTablet :=   Query.FieldByName('cli_forma_pagto_tablet').AsInteger;
      vCliente.CliAlterarFormaPagto :=   Query.FieldByName('cli_alterar_forma_pagto').AsString;
      vCliente.CliEspPercDesconto  :=   Query.FieldByName('cli_esp_percentual_desconto').AsCurrency;
      vCliente.CliEspecial         :=   Trim(Query.FieldByName('cli_especial').AsString);
      vCliente.CliVendedor         :=   Query.FieldByName('cli_vendedor').AsInteger;
      vCliente.CliTabelaPreco      :=   Query.FieldByName('cli_tabela_preco').AsInteger;
      vCliente.CliNrParcelas       :=   Query.FieldByName('cli_nr_parcelas').AsInteger;
      vCliente.CliIntervalo        :=   Query.FieldByName('cli_Intervalo').AsInteger;
      vCliente.CliRegime           :=   Query.FieldByName('cli_regime').AsString;
      vCliente.CliPermiteDesconto  :=   Query.FieldByName('cli_permite_desconto').AsString;
      vCliente.CliValorMensalidade :=   Query.FieldByName('cli_valor_mensalidade').AsCurrency;
      vCliente.CliPrecoVendaCusto  :=   Query.FieldByName('cli_preco_venda_custo').AsString;
    end
    else
      vCliente.CliId := 0;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vCliente;
end;

procedure IncluirCliente(pObjCliente: TCliente);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCliente.fdtrnsCliente;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('        insert into tb_cliente (cli_empresa,               ');
    Query.SQL.Add('                                cli_id,                    ');
    Query.SQL.Add('                                cli_tipo_pessoa,           ');
    Query.SQL.Add('                                cli_rsocial_nome,          ');
    Query.SQL.Add('                                cli_fantasia_apelido,      ');
    Query.SQL.Add('                                cli_cnpj_cpf,              ');
    Query.SQL.Add('                                cli_ie_rg,                 ');
    Query.SQL.Add('                                cli_endereco,              ');
    Query.SQL.Add('                                cli_complemento,           ');
    Query.SQL.Add('                                cli_numero,                ');
    Query.SQL.Add('                                cli_bairro,                ');
    Query.SQL.Add('                                cli_cidade,                ');
    Query.SQL.Add('                                cli_cep,                   ');
    Query.SQL.Add('                                cli_telefone,              ');
    Query.SQL.Add('                                cli_dt_cadastro,           ');
    Query.SQL.Add('                                cli_status)                ');
    Query.SQL.Add('                        VALUES (:cli_empresa,              ');
    Query.SQL.Add('                                :cli_id,                   ');
    Query.SQL.Add('                                :cli_tipo_pessoa,          ');
    Query.SQL.Add('                                :cli_rsocial_nome,         ');
    Query.SQL.Add('                                :cli_fantasia_apelido,     ');
    Query.SQL.Add('                                :cli_cnpj_cpf,             ');
    Query.SQL.Add('                                :cli_ie_rg,                ');
    Query.SQL.Add('                                :cli_endereco,             ');
    Query.SQL.Add('                                :cli_complemento,          ');
    Query.SQL.Add('                                :cli_numero,               ');
    Query.SQL.Add('                                :cli_bairro,               ');
    Query.SQL.Add('                                :cli_cidade,               ');
    Query.SQL.Add('                                :cli_cep,                  ');
    Query.SQL.Add('                                :cli_telefone,             ');
    Query.SQL.Add('                                :cli_dt_cadastro,          ');
    Query.SQL.Add('                                :cli_status)               ');
    Query.ParamByName('cli_empresa').AsInteger         := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cli_id').AsInteger              := TGlobal.GetInstance.proximoID('TB_CLIENTE');
    Query.ParamByName('cli_tipo_pessoa').AsString      := pObjCliente.CliTipoPessoa;
    Query.ParamByName('cli_rsocial_nome').AsString     := pObjCliente.CliRSocialNome;
    Query.ParamByName('cli_fantasia_apelido').AsString := pObjCliente.CliFantasiaApelido;
    Query.ParamByName('cli_cnpj_cpf').AsString         := pObjCliente.CliCnpjCpf;
    Query.ParamByName('cli_ie_rg').AsString            := pObjCliente.CliIeRg;
    Query.ParamByName('cli_endereco').AsString         := pObjCliente.CliEndereco;
    Query.ParamByName('cli_complemento').AsString      := pObjCliente.CliComplemento;
    Query.ParamByName('cli_numero').AsString           := pObjCliente.CliNumero;
    Query.ParamByName('cli_bairro').AsString           := pObjCliente.CliBairro;
    Query.ParamByName('cli_cidade').AsInteger          := pObjCliente.CliCidade.CidId;
    Query.ParamByName('cli_cep').AsString              := pObjCliente.CliCep;
    Query.ParamByName('cli_telefone').AsString         := pObjCliente.CliTelefone;
    Query.ParamByName('cli_dt_cadastro').AsDate        := pObjCliente.CliDtCadastro;
    Query.ParamByName('cli_status').AsString           := pObjCliente.CliStatus;
    Query.ExecSQL;
    if (DMCliente.fdtrnsCliente.Active) then
      DMCliente.fdtrnsCliente.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

// Contato
procedure AtualizarVendedorClientes(pCidade, pVendedor :Integer);
var
  Query: TFDQuery;
begin
  if (pCidade > 0) And (pVendedor > 0) then
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMCliente.fdtrnsCliente;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('update TB_CLIENTE                          ');
      Query.SQL.Add('  set CLI_VENDEDOR = :CLI_VENDEDOR         ');
      Query.SQL.Add('  where (CLI_EMPRESA = :CLI_EMPRESA) and   ');
      Query.SQL.Add('        (CLI_CIDADE = :CLI_CIDADE)         ');
      Query.ParamByName('CLI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('CLI_VENDEDOR').AsInteger := pVendedor;
      Query.ParamByName('CLI_CIDADE').AsInteger := pCidade;
      Query.ExecSQL;
    finally
      FreeAndNil(Query);
    end;
  end;
end;

//Filtro
procedure FiltrarQueryCliente(pCodigo, pStatus, pTipoPessoa, pIeRg, pCnpjCpf, pCidade, pTabelaPreco, pVendedor: string);
var
  SqlPadrao: String;
begin
  DMCliente.fdqryLISTA_CLIENTE.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMCliente.fdqryLISTA_CLIENTE);
  DMCliente.fdqryLISTA_CLIENTE.SQL.Clear;
  DMCliente.fdqryLISTA_CLIENTE.SQL.Add(SqlPadrao);
  DMCliente.fdqryLISTA_CLIENTE.SQL.Add(' where ( tb_cliente.cli_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  DMCliente.fdqryLISTA_CLIENTE.SQL.Add('   and ((coalesce(tb_cliente.cli_rsocial_nome, '''') <> '''')) ');

  if (pCodigo <> EmptyStr) then
    DMCliente.fdqryLISTA_CLIENTE.SQL.Add(' and (tb_cliente.cli_id = ' + pCodigo + ')' );

  if (pStatus <> EmptyStr) then
    DMCliente.fdqryLISTA_CLIENTE.SQL.Add(' and (tb_cliente.cli_status = ' + QuotedStr(pStatus) + ')');

  if (pTipoPessoa <> EmptyStr) then
    DMCliente.fdqryLISTA_CLIENTE.SQL.Add(' and (tb_cliente.cli_tipo_pessoa = ' + QuotedStr(pTipoPessoa) + ')');

  if (pIeRg <> EmptyStr) then
    DMCliente.fdqryLISTA_CLIENTE.SQL.Add(' and (tb_cliente.cli_ie_rg = ' + QuotedStr(pIeRg) + ')');

  if (pCnpjCpf <> EmptyStr) then
    DMCliente.fdqryLISTA_CLIENTE.SQL.Add(' and (tb_cliente.cli_cnpj_cpf = ' + QuotedStr(pCnpjCpf) + ')');

  if (pCidade <> EmptyStr) then
    DMCliente.fdqryLISTA_CLIENTE.SQL.Add(' and (tb_cliente.cli_cidade = ' + pCidade + ')');

  if (pTabelaPreco <> EmptyStr) then
    DMCliente.fdqryLISTA_CLIENTE.SQL.Add(' and (tb_cliente.cli_tabela_preco = ' + pTabelaPreco + ')');

  if (pVendedor <> EmptyStr) then
    DMCliente.fdqryLISTA_CLIENTE.SQL.Add(' and (tb_cliente.cli_vendedor = ' + pVendedor + ')');

  DMCliente.fdqryLISTA_CLIENTE.SQL.Add(' order by tb_cliente.cli_rsocial_nome ');
  DMCliente.fdqryLISTA_CLIENTE.Open();
end;

function QtdeClientesAtivos(pQuebra: String; pCodigo: Integer): Integer; // Quebra: V - VENDEDOR, C - CIDADE, R - REGIAO
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DmCliente.fdtrnsCliente;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select coalesce(count(tb_cliente.cli_id), 0) as qtde           ');
    Query.SQL.Add(' from tb_cliente                                             ');
    Query.SQL.Add('where                                                        ');
    Query.SQL.Add('      (tb_cliente.cli_empresa = :cli_empresa)                ');
    Query.SQL.Add('  and (tb_cliente.cli_status = ''A'')                        ');
    if (pQuebra = 'V') then
      Query.SQL.Add('  and (tb_cliente.cli_vendedor = :cod_quebra)              ')
    else
    if (pQuebra = 'C') then
      Query.SQL.Add('  and (tb_cliente.cli_cidade = :cod_quebra)                ')
    else
    if (pQuebra = 'R') then
      Query.SQL.Add('  and (tb_cliente.cli_regiao = :cod_quebra)                ');

    Query.ParamByName('cli_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cod_quebra').AsInteger  := pCodigo;
    Query.Open;
    Result := Query.FieldByName('qtde').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

Procedure AbrirQueryHistorico(pCliente: Integer);
begin
  DMCliente.fdqryLISTA_HISTORICO.Close;
  DMCliente.fdqryLISTA_HISTORICO.ParamByName('hos_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCliente.fdqryLISTA_HISTORICO.ParamByName('hos_cliente').AsInteger := pCliente;
  DMCliente.fdqryLISTA_HISTORICO.Open();
end;

end.
