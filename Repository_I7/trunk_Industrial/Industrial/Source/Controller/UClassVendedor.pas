unit UClassVendedor;

interface

uses UClassGlobal, UDMVendedor, DB, FireDAC.Comp.Client, UDMBase, SysUtils, UClassCidade,
     Vcl.Dialogs, Vcl.Forms;

Type
  TVendedor = Class
  Protected
    FVdrId                : Integer;
    FVdrTipoPessoa        : String;
    FVdrRSocialNome       : string;
    FVdrApelido           : String;
    FVdrCnpjCpf           : String;
    FVdrIERG              : String;
    FVdrEndereco          : String;
    FVdrComplemento       : String;
    FVdrNumero            : String;
    FVdrBairro            : String;
    FVdrCidade            : Integer;
    FVdrCep               : String;
    FVdrTelefone          : String;
    FVdrFax               : String;
    FVdrCelular           : String;
    FVdrEmail             : String;
    FVdrContato           : String;
    FVdrObservacao        : String;
    FVdrDataCadastro      : TDateTime;
    FVdrDataNascimento    : TDateTime;
    FVdrStatus            : String;
    FVdrComissao          : Currency;
    FVdrSupervisor        : String;
    FVdrSenha             : String;
    FVdrLogin             : String;
    FVdrFornecedor        : Integer;

  Published
    property VdrId                 : Integer     read FVdrId                 write FVdrId;
    property VdrTipoPessoa         : String      read FVdrTipoPessoa         write FVdrTipoPessoa;
    property VdrRSocialNome        : String      read FVdrRSocialNome        write FVdrRSocialNome;
    property VdrApelido            : String      read FVdrApelido            write FVdrApelido;
    property VdrCnpjCpf            : String      read FVdrCnpjCpf            write FVdrCnpjCpf;
    property VdrIERG               : String      read FVdrIERG               write FVdrIERG;
    property VdrEndereco           : String      read FVdrEndereco           write FVdrEndereco;
    property VdrComplemento        : String      read FVdrComplemento        write FVdrComplemento;
    property VdrNumero             : String      read FVdrNumero             write FVdrNumero;
    property VdrBairro             : String      read FVdrBairro             write FVdrBairro;
    property VdrCidade             : Integer     read FVdrCidade             write FVdrCidade;
    property VdrCep                : String      read FVdrCep                write FVdrCep;
    property VdrTelefone           : String      read FVdrTelefone           write FVdrTelefone;
    property VdrFax                : String      read FVdrFax                write FVdrFax;
    property VdrCelular            : String      read FVdrCelular            write FVdrCelular;
    property VdrEmail              : String      read FVdrEmail              write FVdrEmail;
    property VdrContato            : String      read FVdrContato            write FVdrContato;
    property VdrObservacao         : String      read FVdrObservacao         write FVdrObservacao;
    property VdrDataCadastro       : TDateTime   read FVdrDataCadastro       write FVdrDataCadastro;
    property VdrDataNascimento     : TDateTime   read FVdrDataNascimento     write FVdrDataNascimento;
    property VdrStatus             : string      read FVdrStatus             write FVdrStatus;
    property VdrComissao           : Currency    read FVdrComissao           write FVdrComissao;
    property VdrSupervisor         : String      read FVdrSupervisor         write FVdrSupervisor;
    property VdrSenha              : String      read FVdrSenha              write FVdrSenha;
    property VdrLogin              : String      read FVdrLogin              write FVdrLogin;
    property VdrFornecedor                 : Integer     read FVdrFornecedor                 write FVdrFornecedor;
  End;

  TVendTabelaServico = class
  protected
    FVtsEmpresa       : Integer;
    FVtsId            : Integer;
    FVtsVendedor      : Integer;
    FVtsSequencia     : Integer;
    FVtsTipoServico   : Integer;
    FVtsValor         : Currency;
  Published
    property VtsEmpresa      : Integer    read   FVtsEmpresa       write  FVtsEmpresa;
    property VtsId           : Integer    read   FVtsId            write  FVtsId;
    property VtsVendedor     : Integer    read   FVtsVendedor      write  FVtsVendedor;
    property VtsSequencia    : Integer    read   FVtsSequencia     write  FVtsSequencia;
    property VtsTipoServico  : Integer    read   FVtsTipoServico   write  FVtsTipoServico;
    property VtsValor        : Currency   read   FVtsValor         write  FVtsValor;
  end;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure AbrirQueryPesquisa();
  procedure FecharQueryPesquisa();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function ExisteCNPJCPF(pVendedor: Integer; pCNPJ: string): Integer;
  function RetornarDadosVendedor(pVendedor: Integer): TVendedor;

  // Relatorio Comissao Vendedor
  procedure AbrirQueryRelComissaoSintetico(pDataInicial, pDataFinal: TDate);
  procedure AbrirQueryRelComissaoAnalitico(pDataInicial, pDataFinal: TDate; pVendedor: Integer);
  procedure AbrirQueryRelComissaoDetalhado(pDataInicial, pDataFinal: TDate; pVendedor: Integer);
  procedure AbrirQueryRelComissaoSinteticoRdPrint(pOrdem, pVendedor, pCarga: string; pDataInicial, pDataFinal: TDate);
  procedure AbrirQueryRelComissaoAnaliticoRdPrint(pVendedor: string; pDataInicial, pDataFinal: TDate);

  //Supervisor
  procedure AbrirQueryRelComissaoSupervisorSinteticoRdPrint(pOrdem, pSupervisor, pCarga: string; pDataInicial, pDataFinal: TDate);
  procedure AbrirQueryRelComissaoSupervisorAnaliticoRdPrint(pSupervisor: string; pDataInicial, pDataFinal: TDate);
  procedure AbrirQueryRelComissaoSupervisorDevolucaoRdPrint(pSupervisor: string; pDataInicial, pDataFinal: TDate);


  procedure AbrirQueryRelComissaoDevolucaoRdPrint(pVendedor: string; pDataInicial, pDataFinal: TDate);
  procedure AbrirQueryRelComissaoNayna(pEmpresa, pVendedor: Integer; pDataInicial, pDataFinal: TDate);
  procedure AbrirQueryRelVendedor(pVendedor, pEmpresa: Integer; pDataInicial, pDataFinal: TDate);
  procedure AbrirQueryRelEmpresa(pVendedor: Integer);
  procedure AbrirQueryRelComissaoVendedorPorRecebimento(pOrdem: Integer; pTipo, pVendedor: string; pDtIniEmissao, pDtFimEmissao, pDataInicial, pDataFinal: TDate);
  procedure AbrirQueryRelComissaoVendedorPorRecebimentoAnalitico(pVendedor: string; pDtIniEmissao, pDtFimEmissao, pDataInicial, pDataFinal: TDate);
  procedure FecharQueryRelComissaoVendedorPorRecebimento();
  procedure FecharQueryRelComissaoSintetico();
  procedure FecharQueryRelComissaoAnalitico();
  procedure FecharQueryRelComissaoDetalhado();
  procedure FecharQueryRelComissaoSinteticoRdPrint();
  procedure FecharQueryRelComissaoAnaliticoRdPrint();

  //Supervisor
  procedure FecharQueryRelComissaoSupervisorSinteticoRdPrint();
  procedure FecharQueryRelComissaoSupervisorAnaliticoRdPrint();

  procedure FecharQueryRelComissaoNayna();
  procedure FecharQueryRelVendedor();
  procedure FecharQueryRelEmpresa();

  function RetornarQueryPesquisa(pSupervisor: string = ''): TFDQuery;

  //Filtro
  procedure FiltrarQueryVendedor(pCodigo, pStatus, pTipoPessoa, pIeRg, pCnpjCpf, pCidade: string);

  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;
    QryTabSevicoAnterior, QryTabServicoNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa;

procedure AbrirQueryLista;
begin
  DMVendedor.fdqryLISTA_VENDEDOR.Close;
  DMVendedor.fdqryLISTA_VENDEDOR.Open();
end;

procedure FecharQueryLista;
begin
  DMVendedor.fdqryLISTA_VENDEDOR.Close;
  if (DMVendedor.fdtrnsVendedor.Active) then
    DMVendedor.fdtrnsVendedor.Commit;
end;

procedure AbrirQueryPesquisa;
begin
  DMVendedor.fdqryPESQUISA_VENDEDOR.Close;
  DMVendedor.fdqryPESQUISA_VENDEDOR.Open();
end;

procedure FecharQueryPesquisa;
begin
  DMVendedor.fdqryPESQUISA_VENDEDOR.Close;
  if (DMVendedor.fdtrnsVendedor.Active) then
    DMVendedor.fdtrnsVendedor.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMVendedor.fdqryLISTA_VENDEDOR.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMVendedor.fdqryLISTA_VENDEDOR);
  DMVendedor.fdqryLISTA_VENDEDOR.SQL.Clear;
  DMVendedor.fdqryLISTA_VENDEDOR.SQL.Add(SqlPadrao);
  DMVendedor.fdqryLISTA_VENDEDOR.SQL.Add(' where ( tb_vendedor.vdr_empresa > 0 )');
  if (pValor <> EmptyStr) then
    DMVendedor.fdqryLISTA_VENDEDOR.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMVendedor.fdqryLISTA_VENDEDOR.SQL.Add(' order by tb_vendedor.vdr_rsocial_nome');
  DMVendedor.fdqryLISTA_VENDEDOR.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  UClassCidade.AbrirQueryLista;
  DMVendedor.fdqryTB_VENDEDOR.Close;
  DMVendedor.fdqryTB_VENDEDOR.ParamByName('vdr_id').AsInteger := pAbertura.pInteger01;
  DMVendedor.fdqryTB_VENDEDOR.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vVendedorID, vVendedorNome: string; // Variavel para armazenar ID e Nome para Auditoria
  vId: Integer;
begin
  vId := DMVendedor.fdqryTB_VENDEDORVDR_ID.AsInteger;
  if (Botao = 'CON') then
  begin
    vVendedorID := DMVendedor.fdqryTB_VENDEDORVDR_ID.AsString;
    vVendedorNome := DMVendedor.fdqryTB_VENDEDORVDR_RSOCIAL_NOME.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMVendedor.fdqryTB_VENDEDOR.State in [dsEdit, dsInsert]) then
        DMVendedor.fdqryTB_VENDEDOR.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMVendedor.fdqryTB_VENDEDOR.Delete;
    end;

    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMVendedor.fdqryTB_VENDEDOR;
      UClassAuditoria.AuditarQuery('TB_VENDEDOR', 'VENDEDORES', vVendedorID, vVendedorNome, Acao, getNow, QryAnterior, QryNovo, DMVendedor.fdtrnsVendedor, TGlobal.GetInstance.UsuId);
    end;
    if (DMVendedor.fdtrnsVendedor.Active) then
      DMVendedor.fdtrnsVendedor.Commit;

  end;
  if (Botao = 'CAN') then
  begin
    if (DMVendedor.fdqryTB_VENDEDOR.State in [dsEdit]) then
      DMVendedor.fdqryTB_VENDEDOR.Cancel;
    if (DMVendedor.fdtrnsVendedor.Active) then
      DMVendedor.fdtrnsVendedor.Rollback;
    if (Acao = 'I') then
      TGlobal.GetInstance.DeletarID('TB_VENDEDOR', vId, False);
  end;
  DMVendedor.fdqryTB_VENDEDOR.Close;
  UClassCidade.FecharQueryLista;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMVendedor.fdtrnsVendedor.StartTransaction;
  DMVendedor.fdqryTB_VENDEDOR.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMVendedor.fdqryTB_VENDEDOR.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMVendedor.fdqryTB_VENDEDORVDR_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMVendedor.fdqryTB_VENDEDORVDR_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_VENDEDOR', false);

    // 4 - Preecher os campos chave
    DMVendedor.fdqryTB_VENDEDORVDR_DT_CADASTRO.AsDateTime := getDate;
    DMVendedor.fdqryTB_VENDEDORVDR_STATUS.AsString := 'A';
    DMVendedor.fdqryTB_VENDEDORVDR_TIPO_PESSOA.AsString := 'F';
    DMVendedor.fdqryTB_VENDEDORVDR_COMISSAO.AsFloat := 0;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMVendedor.fdqryTB_VENDEDOR.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMVendedor.fdtrnsVendedor;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMVendedor.fdqryTB_VENDEDOR.SQL.Text;
    QryAnterior.ParamByName('vdr_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function ExisteCNPJCPF(pVendedor: Integer; pCNPJ: string): Integer;
var
  Query: TFDQuery;
  vId: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMVendedor.fdtrnsVendedor;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select tb_vendedor.vdr_id from tb_vendedor ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  (tb_vendedor.vdr_id <> :vdr_id) and ');
    Query.SQL.Add('  (tb_vendedor.vdr_cnpj_cpf = :vdr_cnpj_cpf) ');
    Query.ParamByName('vdr_id').AsInteger := pVendedor;
    Query.ParamByName('vdr_cnpj_cpf').AsString := pCNPJ;
    Query.Open;
    if (Query.RecordCount > 0) then
      vId := Query.FieldByName('vdr_id').AsInteger
    else
      vId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vId;
end;

function RetornarDadosVendedor(pVendedor: Integer): TVendedor;
var
  Query: TFDQuery;
  vVendedor: TVendedor;
begin
  vVendedor := TVendedor.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMVendedor.fdtrnsVendedor;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                    ');
    Query.SQL.Add('    tb_vendedor.vdr_empresa,                              ');
    Query.SQL.Add('    tb_vendedor.vdr_id,                                   ');
    Query.SQL.Add('    tb_vendedor.vdr_status,                               ');
    Query.SQL.Add('    tb_vendedor.vdr_rsocial_nome,                         ');
    Query.SQL.Add('    tb_vendedor.vdr_comissao,                             ');
    Query.SQL.Add('    tb_vendedor.vdr_fantasia_apelido,                     ');
    Query.SQL.Add('    tb_vendedor.vdr_supervisor,                           ');
    Query.SQL.Add('    tb_vendedor.vdr_fornecedor                            ');
    Query.SQL.Add('from tb_vendedor                                          ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('   (                                                      ');
    Query.SQL.Add('      (tb_vendedor.vdr_id = :vdr_id)                       ');
    Query.SQL.Add('   )                                                      ');

    Query.ParamByName('vdr_id').AsInteger := pVendedor;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vVendedor.VdrId               :=   Query.FieldByName('vdr_id').AsInteger;
      vVendedor.VdrRSocialNome      :=   Trim(Query.FieldByName('vdr_rsocial_nome').AsString);
      vVendedor.VdrApelido          :=   Trim(Query.FieldByName('vdr_fantasia_apelido').AsString);
      vVendedor.VdrStatus           :=   Trim(Query.FieldByName('vdr_status').AsString);
      vVendedor.VdrSupervisor       :=   Trim(Query.FieldByName('vdr_supervisor').AsString);
      vVendedor.VdrComissao         :=   Query.FieldByName('vdr_comissao').AsCurrency;
      vVendedor.VdrFornecedor       :=   Query.FieldByName('vdr_fornecedor').AsInteger;
    end
    else
      vVendedor.VdrId := 0;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vVendedor;
end;

procedure AbrirQueryRelComissaoSintetico(pDataInicial, pDataFinal: TDate);
begin
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.Close();
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.ParamByName('data_inicial').AsDate := pDataInicial;
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.ParamByName('data_final').AsDate := pDataFinal;
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.Open();
end;

procedure AbrirQueryRelComissaoSinteticoRdPrint(pOrdem, pVendedor, pCarga: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMVendedor.fdqryRelComissaoSintetico.Close;
  DMVendedor.fdqryRelComissaoSintetico.SQL.Clear;
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('select                                                                                      ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('    tb_pedido_venda.pev_vendedor,                                                           ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('    tb_vendedor.vdr_fantasia_apelido,                                                       ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('    tb_vendedor.vdr_comissao,                                                               ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('    sum(coalesce(tb_pedido_venda.pev_valor_total,0)) as valor_pedido,                       ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('    sum(coalesce(tb_pedido_venda.pev_valor_comissao,0)) as valor_comissao,                  ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('    count(distinct(tb_pedido_venda.pev_cliente)) as nr_clientes,                            ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('    count(distinct(tb_pedido_venda.pev_id)) as nr_pedidos,                                  ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('    (select                                                                                 ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       coalesce(sum(coalesce(tb_devolucao.dev_valor_comissao,0)),0) as valor_dev            ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('     from tb_devolucao                                                                      ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       left outer join tb_pedido_venda pedido on (tb_devolucao.dev_empresa = pedido.pev_empresa) and (tb_devolucao.dev_pedido = pedido.pev_id) ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       left outer join tb_natureza_operacao on (pedido.pev_natureza_operacao = tb_natureza_operacao.nop_id) ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('     where                                                                                  ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('      (                                                                                     ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('        (tb_devolucao.dev_empresa = :pev_empresa)                                           ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       and                                                                                  ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('        (tb_devolucao.dev_status <> ''A'')                                                  ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       and                                                                                  ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('        (tb_devolucao.dev_vendedor = tb_pedido_venda.pev_vendedor)                          ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       and                                                                                  ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('        (tb_devolucao.dev_dt_emissao between :data_inicial and :data_final)                 ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('       and                                                                                  ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('        (tb_natureza_operacao.nop_gera_financeiro = ''S'')                                  ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('      )                                                                                     ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('     ) as valor_dev                                                                         ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('from tb_pedido_venda                                                                        ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('  left outer join tb_vendedor on (tb_pedido_venda.pev_vendedor = tb_vendedor.vdr_id) ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('  left outer join tb_natureza_operacao on (tb_pedido_venda.pev_natureza_operacao = tb_natureza_operacao.nop_id) ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add(' where                                                                                             ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('    (                                                                                              ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('      (tb_pedido_venda.pev_empresa = :pev_empresa)                                                 ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('     and                                                                                           ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('      (tb_pedido_venda.pev_status <> ''C'')                                                        ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('     and                                                                                           ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('      (tb_natureza_operacao.nop_gera_financeiro = ''S'')                                           ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('     and                                                                                           ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('      (tb_pedido_venda.pev_dt_faturamento between :data_inicial and :data_final)                   ');

  if (pVendedor <> EmptyStr) then
  begin
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('     and                                                                                           ');
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add('      (tb_pedido_venda.pev_vendedor = ' + pVendedor + ')' );
  end;

  DMVendedor.fdqryRelComissaoSintetico.SQL.Add('    )                                                                                              ');
  DMVendedor.fdqryRelComissaoSintetico.SQL.Add(' group by tb_pedido_venda.pev_vendedor, tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_comissao ');

  if (pOrdem = 'VALOR COMISSAO') then
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add(' order by valor_comissao desc  ')
  else
  if (pOrdem = 'TOTAL VENDA') then
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add(' order by valor_pedido desc  ')
  else
  if (pOrdem = 'NR CLIENTES') then
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add(' order by nr_clientes desc  ')
  else
  if (pOrdem = 'NR PEDIDOS') then
    DMVendedor.fdqryRelComissaoSintetico.SQL.Add(' order by nr_pedidos desc  ');

  DMVendedor.fdqryRelComissaoSintetico.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMVendedor.fdqryRelComissaoSintetico.ParamByName('data_inicial').AsDate := pDataInicial;
  DMVendedor.fdqryRelComissaoSintetico.ParamByName('data_final').AsDate := pDataFinal;
//  DMVendedor.fdqryRelComissaoSintetico.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlcomissao.txt');
  DMVendedor.fdqryRelComissaoSintetico.Open();
end;

procedure AbrirQueryRelComissaoAnaliticoRdPrint(pVendedor: string; pDataInicial, pDataFinal: TDate);
begin
  DMVendedor.fdqryRelComissaoAnalitico.Close();
  DMVendedor.fdqryRelComissaoAnalitico.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMVendedor.fdqryRelComissaoAnalitico.ParamByName('data_inicial').AsDate := pDataInicial;
  DMVendedor.fdqryRelComissaoAnalitico.ParamByName('data_final').AsDate := pDataFinal;
  DMVendedor.fdqryRelComissaoAnalitico.ParamByName('pev_vendedor').AsString := pVendedor;
  DMVendedor.fdqryRelComissaoAnalitico.Open();
end;

procedure AbrirQueryRelComissaoDevolucaoRdPrint(pVendedor: string; pDataInicial, pDataFinal: TDate);
begin
  DMVendedor.fdqryRelComissaoDevolucao.Close();
  DMVendedor.fdqryRelComissaoDevolucao.ParamByName('dev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMVendedor.fdqryRelComissaoDevolucao.ParamByName('data_inicial').AsDate := pDataInicial;
  DMVendedor.fdqryRelComissaoDevolucao.ParamByName('data_final').AsDate := pDataFinal;
  DMVendedor.fdqryRelComissaoDevolucao.ParamByName('dev_vendedor').AsString := pVendedor;
  DMVendedor.fdqryRelComissaoDevolucao.Open();
end;

procedure AbrirQueryRelComissaoAnalitico(pDataInicial, pDataFinal: TDate; pVendedor: Integer);
var
  SqlPadrao: String;
begin
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMVendedor.fdqryREL_COMISSAO_ANALITICO);
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Clear;
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add(SqlPadrao);

  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add(' where                                                                                        ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('   (                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('     (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                         ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('     and                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('     (cast(tb_recebimento_item.rit_dt_lancamento as Date) between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ') ' );
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('     and                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('      (tb_recebimento.rec_origem = ''PDV'')                                                     ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('     and                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('     ((tb_recebimento.rec_tipo = ''DP'') and (tb_recebimento_item.rit_acao = ''RC''))             ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('     and                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('     ((tb_recebimento_item.rit_especie_moeda <> ''CR'') and (tb_recebimento_item.rit_especie_moeda <> ''RS''))  ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('     and                                                                                                        ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('       (tb_vendedor.vdr_comissao > 0)                                                                           ');
  if (pVendedor > 0) then
    DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add(' and (tb_pdv.pdv_vendedor = ' + QuotedStr(IntToStr(pVendedor)) + ') ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('   )                                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('   group by                                                                                   ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('   tb_recebimento_item.rit_dt_acao,                                                           ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('   tb_pdv.pdv_id,                                                                             ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('   cli_rsocial_nome,                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('   tb_pdv.pdv_vendedor,                                                                       ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('   tb_vendedor.vdr_fantasia_apelido                                                           ');
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.SQL.Add('   Order by tb_vendedor.vdr_fantasia_apelido, tb_recebimento_item.rit_dt_acao, tb_pdv.pdv_id  ');

  DMVendedor.fdqryREL_COMISSAO_ANALITICO.Open();
end;

procedure AbrirQueryRelComissaoDetalhado(pDataInicial, pDataFinal: TDate; pVendedor: Integer);
var
  SqlPadrao: String;
begin
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMVendedor.fdqryREL_COMISSAO_DETALHADO);
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Clear;
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add(SqlPadrao);

  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add(' where                                                                                        ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   (                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('     (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                         ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('     and                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('     (cast(tb_recebimento_item.rit_dt_lancamento as Date) between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ') ' );
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('     and                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('      (tb_recebimento.rec_origem = ''PDV'')                                                     ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('     and                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('     ((tb_recebimento.rec_tipo = ''DP'') and (tb_recebimento_item.rit_acao = ''RC''))             ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('     and                                                                                      ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('     ((tb_recebimento_item.rit_especie_moeda <> ''CR'') and (tb_recebimento_item.rit_especie_moeda <> ''RS''))  ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('     and                                                                                                        ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('       (tb_vendedor.vdr_comissao > 0)                                                                           ');
  if (pVendedor > 0) then
    DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add(' and (tb_pdv.pdv_vendedor = ' + QuotedStr(IntToStr(pVendedor)) + ') ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   )                                                                                                          ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   group by                                                                                   ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   tb_recebimento_item.rit_dt_acao,                                                           ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   tb_recebimento.rec_id,                                                                             ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   tb_recebimento.rec_documento,                                                                             ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   tb_cliente.cli_rsocial_nome,                                                               ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   tb_pdv.pdv_vendedor,                                                                       ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   tb_vendedor.vdr_fantasia_apelido,                                                          ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   tb_recebimento_item.rit_especie_moeda                                                      ');
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.SQL.Add('   Order by tb_vendedor.vdr_fantasia_apelido, tb_recebimento_item.rit_dt_acao, tb_recebimento.rec_id  ');

  DMVendedor.fdqryREL_COMISSAO_DETALHADO.Open();
end;

procedure AbrirQueryRelComissaoNayna(pEmpresa, pVendedor: Integer; pDataInicial, pDataFinal: TDate);
begin
  DMVendedor.fdqryREL_COMISSAO_NAYNA.Close;
  DMVendedor.fdqryREL_COMISSAO_NAYNA.ParamByName('pev_empresa').AsInteger := pEmpresa;
  DMVendedor.fdqryREL_COMISSAO_NAYNA.ParamByName('pev_vendedor').AsInteger := pVendedor;
  DMVendedor.fdqryREL_COMISSAO_NAYNA.ParamByName('DataInicial').AsDate := pDataInicial;
  DMVendedor.fdqryREL_COMISSAO_NAYNA.ParamByName('DataFinal').AsDate := pDataFinal;
  DMVendedor.fdqryREL_COMISSAO_NAYNA.Open();
end;

procedure AbrirQueryRelComissaoVendedorPorRecebimento(pOrdem: Integer; pTipo, pVendedor: string; pDtIniEmissao, pDtFimEmissao, pDataInicial, pDataFinal: TDate);
var
  QueryRecebimento, QueryDevolvido, QueryJuros, QueryMulta: TFDQuery;
  vIndice: string;
  vComissao, vTotal: Currency;
  vPodePassarDetalhes: Boolean;
begin
  QueryRecebimento := TFDQuery.Create(nil);
  try
    QueryRecebimento.Connection := DMBase.fdconBase;
    QueryRecebimento.Transaction := DMVendedor.fdtrnsVendedor;
    QueryRecebimento.Close;
    QueryRecebimento.SQL.Clear;
    QueryRecebimento.SQL.Add(' select                                                                                                                                                                ');
    QueryRecebimento.SQL.Add('     tb_recebimento.rec_vendedor,                                                                                                                                      ');
    QueryRecebimento.SQL.Add('     tb_vendedor.vdr_fantasia_apelido,                                                                                                                                 ');
//  QueryRecebimento.SQL.Add('     tb_recebimento.rec_perc_comissao,                                                                                                                                 ');
    QueryRecebimento.SQL.Add('     coalesce(sum(tb_recebimento_item.rit_valor),0) as valor_recebido,                                                                                                 ');
    QueryRecebimento.SQL.Add('     coalesce(sum((tb_recebimento_item.rit_valor) * (tb_recebimento.rec_perc_comissao / 100)),0) as valor_comissao                                                     ');
    QueryRecebimento.SQL.Add(' from tb_recebimento_item                                                                                                                                              ');
    QueryRecebimento.SQL.Add('    left outer join tb_recebimento on (tb_recebimento.rec_id = tb_recebimento_item.rit_recebimento) and (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) ');
    QueryRecebimento.SQL.Add('    left outer join tb_vendedor on (tb_recebimento.rec_empresa = tb_vendedor.vdr_empresa) and (tb_recebimento.rec_vendedor = tb_vendedor.vdr_id)                       ');
    QueryRecebimento.SQL.Add(' where                                                                                                                                                                 ');
    QueryRecebimento.SQL.Add('    (                                                                                                                                                                  ');
    QueryRecebimento.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                 ');
    QueryRecebimento.SQL.Add('    and                                                                                                                                                                ');
    QueryRecebimento.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                ');
    QueryRecebimento.SQL.Add('    and                                                                                                                                                                ');
    QueryRecebimento.SQL.Add('       (tb_recebimento_item.rit_acao = ''RC'')                                                                                                                         ');
    QueryRecebimento.SQL.Add('    and                                                                                                                                                                ');
    QueryRecebimento.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                               ');
//    QueryRecebimento.SQL.Add('    and                                                                                                                                                                ');
//    QueryRecebimento.SQL.Add('       (tb_recebimento.rec_origem = ''VENDA'')                                                                                                                         ');

    if (pVendedor = EmptyStr) then
    begin
      QueryRecebimento.SQL.Add('    and                                                                                                                                                              ');
      QueryRecebimento.SQL.Add('       (tb_recebimento.rec_vendedor > 0)                                                                                                                             ');
    end
    else
    begin
      QueryRecebimento.SQL.Add('    and                                                                                                                                                              ');
      QueryRecebimento.SQL.Add('       (tb_recebimento.rec_vendedor = :rec_vendedor)                                                                                                                 ');
      QueryRecebimento.ParamByName('rec_vendedor').AsString := pVendedor;
    end;

    if ((pDtIniEmissao > 0) and (pDtFimEmissao > 0)) then
    begin
      QueryRecebimento.SQL.Add('    and                                                                                                                                                              ');
      QueryRecebimento.SQL.Add('       (tb_recebimento.rec_dt_emissao between ' +  TGlobal.GetInstance.DataSQL(pDtIniEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFimEmissao) + ')            ');
    end;

    QueryRecebimento.SQL.Add('    )                                                                                                                                                                  ');
    QueryRecebimento.SQL.Add(' group by tb_recebimento.rec_vendedor,                                                                                                                                 ');
    QueryRecebimento.SQL.Add('          tb_vendedor.vdr_fantasia_apelido                                                                                                                             ');
//    QueryRecebimento.SQL.Add('          tb_recebimento.rec_perc_comissao                                                                                                                             ');
    QueryRecebimento.SQL.Add('  order by valor_comissao desc                                                                                                                                         ');
//    raise Exception.Create(QueryRecebimento.SQL.Text);

    QueryRecebimento.Open;

    //Preparo o Memory Table
    DMVendedor.fdmComissaoRec.Close;
    DMVendedor.fdmComissaoRec.Open;
    DMVendedor.fdmComissaoRec.EmptyDataSet;

    //Ordena memory table
    case (pOrdem) of
      0 : DMVendedor.fdmComissaoRec.IndexName := 'OrdenarPorRepresentante';
      1 : DMVendedor.fdmComissaoRec.IndexName := 'OrdenarPorComissao';
      2 : DMVendedor.fdmComissaoRec.IndexName := 'OrdenarPorDevolvido';
      3 : DMVendedor.fdmComissaoRec.IndexName := 'OrdenarPorJuros';
      4 : DMVendedor.fdmComissaoRec.IndexName := 'OrdenarPorMulta';
      5 : DMVendedor.fdmComissaoRec.IndexName := 'OrdenarPorTotal';
    end;

    //Termina ordenação Memory table

    if (QueryRecebimento.RecordCount > 0) then
    begin
      QueryRecebimento.First;
      while not(QueryRecebimento.Eof) do
      begin
        vPodePassarDetalhes := False;

        if not(DMVendedor.fdmComissaoRec.Locate('CR_VENDEDOR', QueryRecebimento.FieldByName('rec_vendedor').AsInteger, [])) then
          vPodePassarDetalhes := True;

        DMVendedor.fdmComissaoRec.Insert;
          DMVendedor.fdqryComissaoRecCR_VENDEDOR.AsInteger      := QueryRecebimento.FieldByName('rec_vendedor').AsInteger;
          DMVendedor.fdqryComissaoRecCR_NOME_VENDEDOR.AsString  := QueryRecebimento.FieldByName('vdr_fantasia_apelido').AsString;
          DMVendedor.fdqryComissaoRecCR_VLR_RECEBIDO.AsCurrency := QueryRecebimento.FieldByName('valor_recebido').AsCurrency;

          if (vPodePassarDetalhes) then
          begin
            //Calculo as Devolução
            QueryDevolvido := TFDQuery.Create(nil);
            QueryDevolvido.Connection := DMBase.fdconBase;
            QueryDevolvido.Transaction := DMVendedor.fdtrnsVendedor;
            QueryDevolvido.Close;
            QueryDevolvido.SQL.Clear;
            QueryDevolvido.SQL.Add(' select                                                                                                                                                                ');
            QueryDevolvido.SQL.Add('     coalesce(sum(tb_recebimento_item.rit_valor),0) as valor_devolvido,                                                                                                ');
            QueryDevolvido.SQL.Add('     coalesce(sum((tb_recebimento_item.rit_valor) * (tb_recebimento.rec_perc_comissao / 100)),0) as valor_comissao_devolvido                                           ');
            QueryDevolvido.SQL.Add(' from tb_recebimento_item                                                                                                                                              ');
            QueryDevolvido.SQL.Add('    left outer join tb_recebimento on (tb_recebimento.rec_id = tb_recebimento_item.rit_recebimento) and (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) ');
            QueryDevolvido.SQL.Add(' where                                                                                                                                                                 ');
            QueryDevolvido.SQL.Add('    (                                                                                                                                                                  ');
            QueryDevolvido.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                 ');
            QueryDevolvido.SQL.Add('    and                                                                                                                                                                ');
            QueryDevolvido.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                ');
            QueryDevolvido.SQL.Add('    and                                                                                                                                                                ');
            QueryDevolvido.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                               ');
            QueryDevolvido.SQL.Add('    and                                                                                                                                                                ');
            QueryDevolvido.SQL.Add('       (tb_recebimento.rec_vendedor = ' + QueryRecebimento.FieldByName('rec_vendedor').AsString + ')                                                                                     ');
            QueryDevolvido.SQL.Add('    and                                                                                                                                                                ');
            QueryDevolvido.SQL.Add('       ((tb_recebimento.rec_tipo = ''CR'') and (tb_recebimento_item.rit_acao = ''RC'') and (tb_recebimento.rec_origem = ''DEVOLUÇÃO''))                                ');

            if ((pDtIniEmissao > 0) and (pDtFimEmissao > 0)) then
            begin
              QueryDevolvido.SQL.Add('    and                                                                                                                                                              ');
              QueryDevolvido.SQL.Add('       (tb_recebimento.rec_dt_emissao between ' +  TGlobal.GetInstance.DataSQL(pDtIniEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFimEmissao) + ')            ');
            end;

            QueryDevolvido.SQL.Add('    )                                                                                                                                                                  ');
            QueryDevolvido.Open;
            if (QueryDevolvido.RecordCount > 0) then
            begin
              DMVendedor.fdqryComissaoRecCR_VLR_DEVOLVIDO.AsCurrency          := QueryDevolvido.FieldByName('valor_devolvido').AsCurrency;
              DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_DEVOLVIDO.AsCurrency := QueryDevolvido.FieldByName('valor_comissao_devolvido').AsCurrency;
            end
            else
            begin
              DMVendedor.fdqryComissaoRecCR_VLR_DEVOLVIDO.AsCurrency          := 0;
              DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_DEVOLVIDO.AsCurrency := 0;
            end;

            //Calculo os juros
            QueryJuros := TFDQuery.Create(nil);
            QueryJuros.Connection := DMBase.fdconBase;
            QueryJuros.Transaction := DMVendedor.fdtrnsVendedor;
            QueryJuros.Close;
            QueryJuros.SQL.Clear;
            QueryJuros.SQL.Add(' select                                                                                                                                                                ');
            QueryJuros.SQL.Add('     sum(coalesce(tb_recebimento.rec_valor_juros, 0)) as valor_juros,                                                                                                  ');
            QueryJuros.SQL.Add('     sum(coalesce(tb_recebimento.rec_valor_juros, 0) * (tb_recebimento.rec_perc_comissao / 100)) as valor_comissao_juros                                               ');
            QueryJuros.SQL.Add(' from tb_recebimento_item                                                                                                                                              ');
            QueryJuros.SQL.Add('    left outer join tb_recebimento on (tb_recebimento.rec_id = tb_recebimento_item.rit_recebimento) and (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) ');
            QueryJuros.SQL.Add(' where                                                                                                                                                                 ');
            QueryJuros.SQL.Add('    (                                                                                                                                                                  ');
            QueryJuros.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                 ');
            QueryJuros.SQL.Add('    and                                                                                                                                                                ');
            QueryJuros.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                ');
            QueryJuros.SQL.Add('    and                                                                                                                                                                ');
            QueryJuros.SQL.Add('       (tb_recebimento_item.rit_acao = ''RC'')                                                                                                                         ');
            QueryJuros.SQL.Add('    and                                                                                                                                                                ');
            QueryJuros.SQL.Add('       (tb_recebimento.rec_status = ''BX'')                                                                                                                            ');
            QueryJuros.SQL.Add('    and                                                                                                                                                                ');
            QueryJuros.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                               ');
            QueryJuros.SQL.Add('    and                                                                                                                                                                ');
            QueryJuros.SQL.Add('       (tb_recebimento.rec_vendedor = ' + QueryRecebimento.FieldByName('rec_vendedor').AsString + ')                                                                   ');
            QueryJuros.SQL.Add('    and                                                                                                                                                                ');
            QueryJuros.SQL.Add('       (tb_recebimento.rec_valor_juros > 0)                                                                                                                            ');
            QueryJuros.SQL.Add('    and                                                                                                                                                                ');
            QueryJuros.SQL.Add('       (tb_recebimento.rec_aberto = ''N'')                                                                                                                             ');

            if ((pDtIniEmissao > 0) and (pDtFimEmissao > 0)) then
            begin
              QueryJuros.SQL.Add('    and                                                                                                                                                              ');
              QueryJuros.SQL.Add('       (tb_recebimento.rec_dt_emissao between ' +  TGlobal.GetInstance.DataSQL(pDtIniEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFimEmissao) + ')            ');
            end;

            QueryJuros.SQL.Add('    )                                                                                                                                                                  ');
            QueryJuros.Open;
            if (QueryJuros.RecordCount > 0) then
            begin
              DMVendedor.fdqryComissaoRecCR_VLR_JUROS.AsCurrency          := QueryJuros.FieldByName('valor_juros').AsCurrency;
              DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_JUROS.AsCurrency := QueryJuros.FieldByName('valor_comissao_juros').AsCurrency;
            end
            else
            begin
              DMVendedor.fdqryComissaoRecCR_VLR_JUROS.AsCurrency          := 0;
              DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_JUROS.AsCurrency := 0;
            end;

            //Calculo a multa
            QueryMulta := TFDQuery.Create(nil);
            QueryMulta.Connection := DMBase.fdconBase;
            QueryMulta.Transaction := DMVendedor.fdtrnsVendedor;
            QueryMulta.Close;
            QueryMulta.SQL.Clear;
            QueryMulta.SQL.Add(' select                                                                                                                                                                ');
            QueryMulta.SQL.Add('     sum(coalesce(tb_recebimento.rec_valor_multa, 0)) as valor_multa,                                                                                                  ');
            QueryMulta.SQL.Add('     sum(coalesce(tb_recebimento.rec_valor_multa, 0) * (tb_recebimento.rec_perc_comissao / 100)) as valor_comissao_multa                                               ');
            QueryMulta.SQL.Add(' from tb_recebimento_item                                                                                                                                              ');
            QueryMulta.SQL.Add('    left outer join tb_recebimento on (tb_recebimento.rec_id = tb_recebimento_item.rit_recebimento) and (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) ');
            QueryMulta.SQL.Add(' where                                                                                                                                                                 ');
            QueryMulta.SQL.Add('    (                                                                                                                                                                  ');
            QueryMulta.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                 ');
            QueryMulta.SQL.Add('    and                                                                                                                                                                ');
            QueryMulta.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                ');
            QueryMulta.SQL.Add('    and                                                                                                                                                                ');
            QueryMulta.SQL.Add('       (tb_recebimento_item.rit_acao = ''RC'')                                                                                                                         ');
            QueryMulta.SQL.Add('    and                                                                                                                                                                ');
            QueryMulta.SQL.Add('       (tb_recebimento.rec_status = ''BX'')                                                                                                                            ');
            QueryMulta.SQL.Add('    and                                                                                                                                                                ');
            QueryMulta.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                               ');
            QueryMulta.SQL.Add('    and                                                                                                                                                                ');
            QueryMulta.SQL.Add('       (tb_recebimento.rec_vendedor = ' + QueryRecebimento.FieldByName('rec_vendedor').AsString + ')                                                                   ');
            QueryMulta.SQL.Add('    and                                                                                                                                                                ');
            QueryMulta.SQL.Add('       (tb_recebimento.rec_valor_juros > 0)                                                                                                                            ');
            QueryMulta.SQL.Add('    and                                                                                                                                                                ');
            QueryMulta.SQL.Add('       (tb_recebimento.rec_cobrar_juros = ''S'')                                                                                                                       ');
            QueryMulta.SQL.Add('    and                                                                                                                                                                ');
            QueryMulta.SQL.Add('       (tb_recebimento.rec_aberto = ''N'')                                                                                                                             ');

            if ((pDtIniEmissao > 0) and (pDtFimEmissao > 0)) then
            begin
              QueryMulta.SQL.Add('    and                                                                                                                                                              ');
              QueryMulta.SQL.Add('       (tb_recebimento.rec_dt_emissao between ' +  TGlobal.GetInstance.DataSQL(pDtIniEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFimEmissao) + ')            ');
            end;

            QueryMulta.SQL.Add('    )                                                                                                                                                                  ');

            QueryMulta.Open;

            if (QueryMulta.RecordCount > 0) then
            begin
              DMVendedor.fdqryComissaoRecCR_VLR_MULTA.AsCurrency          := QueryMulta.FieldByName('valor_multa').AsCurrency;
              DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_MULTA.AsCurrency := QueryMulta.FieldByName('valor_comissao_multa').AsCurrency;
            end
            else
            begin
              DMVendedor.fdqryComissaoRecCR_VLR_MULTA.AsCurrency          := 0;
              DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_MULTA.AsCurrency := 0;
            end;
          end
          else
          begin
            DMVendedor.fdqryComissaoRecCR_VLR_DEVOLVIDO.AsCurrency := 0;
            DMVendedor.fdqryComissaoRecCR_VLR_JUROS.AsCurrency     := 0;
            DMVendedor.fdqryComissaoRecCR_VLR_MULTA.AsCurrency     := 0;
          end;

          //Acho o valor da comissão com as deduções
          vComissao := TGlobal.GetInstance.Arredondar((QueryRecebimento.FieldByName('valor_comissao').AsCurrency -
                                                      (DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_DEVOLVIDO.AsCurrency +
                                                       DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_JUROS.AsCurrency +
                                                       DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO_MULTA.AsCurrency)), 2);
          //Acho o valor total com as deduçoes
          vTotal := TGlobal.GetInstance.Arredondar((QueryRecebimento.FieldByName('valor_recebido').AsCurrency -
                                                   (DMVendedor.fdqryComissaoRecCR_VLR_DEVOLVIDO.AsCurrency +
                                                    DMVendedor.fdqryComissaoRecCR_VLR_JUROS.AsCurrency +
                                                    DMVendedor.fdqryComissaoRecCR_VLR_MULTA.AsCurrency)), 2);

          if (vComissao > 0) then
          begin  //Calculo a comissão média
            DMVendedor.fdqryComissaoRecCR_COMISSAO.AsCurrency := TGlobal.GetInstance.Arredondar(((vComissao / vTotal) * 100), 2);
            DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO.AsCurrency := vComissao;
          end
          else
          begin
            DMVendedor.fdqryComissaoRecCR_COMISSAO.AsCurrency := 0;
            DMVendedor.fdqryComissaoRecCR_VLR_COMISSAO.AsCurrency := 0;
          end;

        DMVendedor.fdmComissaoRec.Post;
        QueryRecebimento.Next;
      end;
    end;
    QueryRecebimento.Close;

    //Filtro as tabelas necessarias para o relatório analitico
    if (pTipo = 'A') then
      UClassVendedor.AbrirQueryRelComissaoVendedorPorRecebimentoAnalitico(pVendedor, pDtIniEmissao, pDtFimEmissao, pDataInicial, pDataFinal);

  finally
    DMVendedor.fdmComissaoRec.Refresh;
    FreeAndNil(QueryRecebimento);
  end;
end;

procedure AbrirQueryRelComissaoVendedorPorRecebimentoAnalitico(pVendedor: string; pDtIniEmissao, pDtFimEmissao, pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  //Filtro os recebimentos do período
  DMVendedor.fdqryComissaoRecLista.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMVendedor.fdqryComissaoRecLista);
  DMVendedor.fdqryComissaoRecLista.SQL.Clear;
  DMVendedor.fdqryComissaoRecLista.SQL.Add(SqlPadrao);
  DMVendedor.fdqryComissaoRecLista.SQL.Add(' where                                                                                                                                                                 ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('    (                                                                                                                                                                  ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                 ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento_item.rit_acao = ''RC'')                                                                                                                         ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                               ');
//  DMVendedor.fdqryComissaoRecLista.SQL.Add('    and                                                                                                                                                                ');
//  DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento.rec_origem = ''VENDA'')                                                                                                                         ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento_item.rit_valor > 0)                                                                                                                             ');


  if (pVendedor = EmptyStr) then
  begin
    DMVendedor.fdqryComissaoRecLista.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento.rec_vendedor > 0)                                                                                                                             ');
  end
  else
  begin
    DMVendedor.fdqryComissaoRecLista.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento.rec_vendedor = :rec_vendedor)                                                                                                                 ');
    DMVendedor.fdqryComissaoRecLista.ParamByName('rec_vendedor').AsString := pVendedor;
  end;

  if ((pDtIniEmissao > 0) and (pDtFimEmissao > 0)) then
  begin
    DMVendedor.fdqryComissaoRecLista.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecLista.SQL.Add('       (tb_recebimento.rec_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDtIniEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFimEmissao) + ')            ');
  end;

  DMVendedor.fdqryComissaoRecLista.SQL.Add('    )                                                                                                                                                                  ');
  //Abre a tabela
  DMVendedor.fdqryComissaoRecLista.Open();

  //***********************************************************************************************************************************
  //Filtro devoluções do período
  DMVendedor.fdqryComissaoRecDev.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMVendedor.fdqryComissaoRecDev);
  DMVendedor.fdqryComissaoRecDev.SQL.Clear;
  DMVendedor.fdqryComissaoRecDev.SQL.Add(SqlPadrao);
  DMVendedor.fdqryComissaoRecDev.SQL.Add(' where                                                                                                                                                                 ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('    (                                                                                                                                                                  ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                 ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                               ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecDev.SQL.Add('       ((tb_recebimento.rec_tipo = ''CR'') and (tb_recebimento_item.rit_acao = ''RC'') and (tb_recebimento.rec_origem = ''DEVOLUÇÃO''))                                ');

  if (pVendedor = EmptyStr) then
  begin
    DMVendedor.fdqryComissaoRecDev.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecDev.SQL.Add('       (tb_recebimento.rec_vendedor > 0)                                                                                                                             ');
  end
  else
  begin
    DMVendedor.fdqryComissaoRecDev.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecDev.SQL.Add('       (tb_recebimento.rec_vendedor = :rec_vendedor)                                                                                                                 ');
    DMVendedor.fdqryComissaoRecDev.ParamByName('rec_vendedor').AsString := pVendedor;
  end;

  if ((pDtIniEmissao > 0) and (pDtFimEmissao > 0)) then
  begin
    DMVendedor.fdqryComissaoRecDev.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecDev.SQL.Add('       (tb_recebimento.rec_dt_emissao between ' +  TGlobal.GetInstance.DataSQL(pDtIniEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFimEmissao) + ')            ');
  end;

  DMVendedor.fdqryComissaoRecDev.SQL.Add('    )                                                                                                                                                                  ');

  DMVendedor.fdqryComissaoRecDev.Open();

  //***********************************************************************************************************************************
  //Filtro Juros do período
  DMVendedor.fdqryComissaoRecJuros.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMVendedor.fdqryComissaoRecJuros);
  DMVendedor.fdqryComissaoRecJuros.SQL.Clear;
  DMVendedor.fdqryComissaoRecJuros.SQL.Add(SqlPadrao);
  DMVendedor.fdqryComissaoRecJuros.SQL.Add(' where                                                                                                                                                                 ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('    (                                                                                                                                                                  ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                 ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento_item.rit_acao = ''RC'')                                                                                                                         ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento.rec_status = ''BX'')                                                                                                                            ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                               ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento.rec_valor_juros > 0)                                                                                                                            ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento.rec_aberto = ''N'')                                                                                                                             ');

  if (pVendedor = EmptyStr) then
  begin
    DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento.rec_vendedor > 0)                                                                                                                             ');
  end
  else
  begin
    DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento.rec_vendedor = :rec_vendedor)                                                                                                                 ');
    DMVendedor.fdqryComissaoRecJuros.ParamByName('rec_vendedor').AsString := pVendedor;
  end;

  if ((pDtIniEmissao > 0) and (pDtFimEmissao > 0)) then
  begin
    DMVendedor.fdqryComissaoRecJuros.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecJuros.SQL.Add('       (tb_recebimento.rec_dt_emissao between ' +  TGlobal.GetInstance.DataSQL(pDtIniEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFimEmissao) + ')            ');
  end;

  DMVendedor.fdqryComissaoRecJuros.SQL.Add('    )                                                                                                                                                                  ');

  DMVendedor.fdqryComissaoRecJuros.Open();

  //***********************************************************************************************************************************
  //Filtro Multa do período
  DMVendedor.fdqryComissaoRecMulta.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMVendedor.fdqryComissaoRecMulta);
  DMVendedor.fdqryComissaoRecMulta.SQL.Clear;
  DMVendedor.fdqryComissaoRecMulta.SQL.Add(SqlPadrao);
  DMVendedor.fdqryComissaoRecMulta.SQL.Add(' where                                                                                                                                                                 ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    (                                                                                                                                                                  ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento_item.rit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                                 ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento_item.rit_dt_acao between ' +  TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento_item.rit_acao = ''RC'')                                                                                                                         ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento.rec_status = ''BX'')                                                                                                                            ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento_item.rit_especie_moeda <> ''RS'')                                                                                                               ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento.rec_valor_juros > 0)                                                                                                                            ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento.rec_cobrar_juros = ''S'')                                                                                                                       ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                                ');
  DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento.rec_aberto = ''N'')                                                                                                                             ');

  if (pVendedor = EmptyStr) then
  begin
    DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento.rec_vendedor > 0)                                                                                                                             ');
  end
  else
  begin
    DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento.rec_vendedor = :rec_vendedor)                                                                                                                 ');
    DMVendedor.fdqryComissaoRecMulta.ParamByName('rec_vendedor').AsString := pVendedor;
  end;

  if ((pDtIniEmissao > 0) and (pDtFimEmissao > 0)) then
  begin
    DMVendedor.fdqryComissaoRecMulta.SQL.Add('    and                                                                                                                                                              ');
    DMVendedor.fdqryComissaoRecMulta.SQL.Add('       (tb_recebimento.rec_dt_emissao between ' +  TGlobal.GetInstance.DataSQL(pDtIniEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFimEmissao) + ')            ');
  end;

  DMVendedor.fdqryComissaoRecMulta.SQL.Add('    )                                                                                                                                                                  ');

  DMVendedor.fdqryComissaoRecMulta.Open();

end;

procedure FecharQueryRelComissaoVendedorPorRecebimento();
begin
  DMVendedor.fdmComissaoRec.Close;
  DMVendedor.fdqryComissaoRecLista.Close;
  DMVendedor.fdqryComissaoRecDev.Close;
  DMVendedor.fdqryComissaoRecJuros.Close;
  DMVendedor.fdqryComissaoRecMulta.Close;
  if (DMVendedor.fdtrnsVendedor.Active) then
    DMVendedor.fdtrnsVendedor.Commit;
end;

procedure FecharQueryRelComissaoSintetico();
begin
  DMVendedor.fdqryREL_COMISSAO_SINTETICO.Close;
  if (DMVendedor.fdtrnsVendedor.Active) then
    DMVendedor.fdtrnsVendedor.Commit;
end;

procedure FecharQueryRelComissaoAnalitico();
begin
  DMVendedor.fdqryREL_COMISSAO_ANALITICO.Close;
  if (DMVendedor.fdtrnsVendedor.Active) then
    DMVendedor.fdtrnsVendedor.Commit;
end;

procedure FecharQueryRelComissaoDetalhado();
begin
  DMVendedor.fdqryREL_COMISSAO_DETALHADO.Close;
  if (DMVendedor.fdtrnsVendedor.Active) then
    DMVendedor.fdtrnsVendedor.Commit;
end;

procedure FecharQueryRelComissaoNayna();
begin
  DMVendedor.fdqryREL_COMISSAO_NAYNA.Close;
  if (DMVendedor.fdtrnsVendedor.Active) then
    DMVendedor.fdtrnsVendedor.Commit;
end;

procedure FecharQueryRelComissaoSinteticoRdPrint();
begin
  DMVendedor.fdqryRelComissaoSintetico.Close;
  if (DMVendedor.fdtrnsVendedor.Active) then
    DMVendedor.fdtrnsVendedor.Commit;
end;

procedure FecharQueryRelComissaoAnaliticoRdPrint();
begin
  DMVendedor.fdqryRelComissaoAnalitico.Close;
  if (DMVendedor.fdtrnsVendedor.Active) then
    DMVendedor.fdtrnsVendedor.Commit;
end;

procedure FecharQueryRelComissaoSupervisorSinteticoRdPrint();
begin
  DMVendedor.fdqryRelComissaoSupervisorSintetico.Close;
  if (DMVendedor.fdtrnsVendedor.Active) then
    DMVendedor.fdtrnsVendedor.Commit;
end;

procedure FecharQueryRelComissaoSupervisorAnaliticoRdPrint();
begin
  DMVendedor.fdqryRelComissaoSupervisorAnalitico.Close;
  if (DMVendedor.fdtrnsVendedor.Active) then
    DMVendedor.fdtrnsVendedor.Commit;
end;


function RetornarQueryPesquisa(pSupervisor: string): TFDQuery;
var
  SqlPadrao: String;
begin
  DMVendedor.fdqryPESQUISA_VENDEDOR.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMVendedor.fdqryPESQUISA_VENDEDOR);
  DMVendedor.fdqryPESQUISA_VENDEDOR.SQL.Clear;
  DMVendedor.fdqryPESQUISA_VENDEDOR.SQL.Add(SqlPadrao);

  DMVendedor.fdqryPESQUISA_VENDEDOR.SQL.Add(' where                                         ');
  DMVendedor.fdqryPESQUISA_VENDEDOR.SQL.Add('       (tb_vendedor.vdr_status = ''A'')        ');

  if (pSupervisor <> EmptyStr) then
    DMVendedor.fdqryPESQUISA_VENDEDOR.SQL.Add('   and (tb_vendedor.vdr_supervisor = ''S'')          ');

  DMVendedor.fdqryPESQUISA_VENDEDOR.SQL.Add(' order by tb_vendedor.vdr_rsocial_nome                  ');

  //raise Exception.Create(DMVendedor.fdqryPESQUISA_VENDEDOR.SQL.Text);

  Result := DMVendedor.fdqryPESQUISA_VENDEDOR;
end;

procedure AbrirQueryRelVendedor(pVendedor, pEmpresa: Integer; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.Close;
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Clear;
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add(' select                                                                                                                                                                          ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_empresa,                                                                                                                                                    ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_id,                                                                                                                                                         ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_tipo_pessoa,                                                                                                                                                ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_rsocial_nome,                                                                                                                                               ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_fantasia_apelido,                                                                                                                                           ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_cnpj_cpf,                                                                                                                                                   ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_ie_rg,                                                                                                                                                      ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_endereco,                                                                                                                                                   ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_complemento,                                                                                                                                                ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_numero,                                                                                                                                                     ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_bairro,                                                                                                                                                     ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_cidade,                                                                                                                                                     ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_cep,                                                                                                                                                        ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_telefone,                                                                                                                                                   ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_fax,                                                                                                                                                        ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_celular,                                                                                                                                                    ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_email,                                                                                                                                                      ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_contato,                                                                                                                                                    ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_observacao,                                                                                                                                                 ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_dt_cadastro,                                                                                                                                                ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_dt_nascimento,                                                                                                                                              ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_status,                                                                                                                                                     ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_vendedor.vdr_comissao,                                                                                                                                                   ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     tb_empresa.emp_fantasia                                                                                                                                                     ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add(' from tb_vendedor                                                                                                                                                                ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('    left outer join tb_empresa on (tb_vendedor.vdr_empresa = tb_empresa.emp_id)                                                                                                  ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add(' where                                                                                                                                                                           ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     (                                                                                                                                                                           ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('       (tb_vendedor.vdr_status = ''A'')                                                                                                                                          ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     and                                                                                                                                                                         ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('       (tb_vendedor.vdr_comissao > 0)                                                                                                                                            ');

  if (pEmpresa > 0) then
  begin
    DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     and                                                                                                                                                                       ');
    DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('       (tb_vendedor.vdr_empresa = :vdr_empresa)                                                                                                                                ');
  end;

  if (pVendedor > 0) then
  begin
    DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     and                                                                                                                                                                       ');
    DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('       (tb_vendedor.vdr_id = :vdr_id)                                                                                                                                          ');
  end;

  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('     and                                                                                                                                                                         ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('       ((select                                                                                                                                                                  ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('           sum(tb_pedido_venda.pev_valor_total)                                                                                                                                  ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('       from tb_pedido_venda                                                                                                                                                      ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('           where                                                                                                                                                                 ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('         (                                                                                                                                                                       ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('           (tb_pedido_venda.pev_empresa = tb_vendedor.vdr_empresa)                                                                                                               ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('         and                                                                                                                                                                     ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('           (tb_pedido_venda.pev_vendedor = tb_vendedor.vdr_id)                                                                                                                   ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('         and                                                                                                                                                                     ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('           (tb_pedido_venda.pev_dt_faturamento between :DataInicial and :DataFinal)                                                                                              ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('          )) > 0)                                                                                                                                                                ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('       or                                                                                                                                                                        ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('       ((select                                                                                                                                                                  ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('         Sum(tb_devolucao.dev_total_devolucao)                                                                                                                                   ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('       from tb_pedido_venda                                                                                                                                                      ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('          left outer join tb_devolucao on (tb_pedido_venda.pev_empresa = tb_devolucao.dev_empresa) and (tb_pedido_venda.pev_id = tb_devolucao.dev_pedido) and (tb_pedido_venda.pev_vendedor = tb_devolucao.dev_vendedor)  ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('       where                                                                                                                                                                     ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('         (                                                                                                                                                                       ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('           (tb_pedido_venda.pev_empresa = tb_vendedor.vdr_empresa)                                                                                                               ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('         and                                                                                                                                                                     ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('           (tb_pedido_venda.pev_vendedor = tb_vendedor.vdr_id)                                                                                                                   ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('         and                                                                                                                                                                     ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('           (tb_pedido_venda.pev_dt_faturamento between :DataInicial and :DataFinal)                                                                                              ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('         )) > 0)                                                                                                                                                                 ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add('    )                                                                                                                                                                            ');
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.SQL.Add(' order by tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_empresa                                                                                                              ');

  if (pEmpresa > 0) then
    DMVendedor.fdqryREL_VENDEDOR_NAYNA.ParamByName('vdr_empresa').AsInteger := pEmpresa;

  if (pVendedor > 0) then
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.ParamByName('vdr_id').AsInteger := pVendedor;

  DMVendedor.fdqryREL_VENDEDOR_NAYNA.ParamByName('DataInicial').AsDate := pDataInicial;
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.ParamByName('DataFinal').AsDate := pDataFinal;

  DMVendedor.fdqryREL_VENDEDOR_NAYNA.Open();
end;

procedure FecharQueryRelVendedor();
begin
  DMVendedor.fdqryREL_VENDEDOR_NAYNA.Close;
  if (DMVendedor.fdtrnsVendedor.Active) then
    DMVendedor.fdtrnsVendedor.Commit;
end;

procedure AbrirQueryRelEmpresa(pVendedor: Integer);
begin
  DMVendedor.fdqryREL_EMPRESA_NAYNA.Close;
  DMVendedor.fdqryREL_EMPRESA_NAYNA.ParamByName('vdr_id').AsInteger := pVendedor;
  DMVendedor.fdqryREL_EMPRESA_NAYNA.Open();
end;

procedure FecharQueryRelEmpresa();
begin
  DMVendedor.fdqryREL_EMPRESA_NAYNA.Close;
  if (DMVendedor.fdtrnsVendedor.Active) then
    DMVendedor.fdtrnsVendedor.Commit;
end;

//Filtro
procedure FiltrarQueryVendedor(pCodigo, pStatus, pTipoPessoa, pIeRg, pCnpjCpf, pCidade: string);
var
  SqlPadrao: String;
begin
  DMVendedor.fdqryLISTA_VENDEDOR.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMVendedor.fdqryLISTA_VENDEDOR);
  DMVendedor.fdqryLISTA_VENDEDOR.SQL.Clear;
  DMVendedor.fdqryLISTA_VENDEDOR.SQL.Add(SqlPadrao);
  DMVendedor.fdqryLISTA_VENDEDOR.SQL.Add(' where ( tb_vendedor.vdr_empresa > 0 )');

  if (pCodigo <> EmptyStr) then
    DMVendedor.fdqryLISTA_VENDEDOR.SQL.Add(' and (tb_vendedor.vdr_id = ' + pCodigo + ')' );

  if (pStatus <> EmptyStr) then
    DMVendedor.fdqryLISTA_VENDEDOR.SQL.Add(' and (tb_vendedor.vdr_status = ' + QuotedStr(pStatus) + ')');

  if (pTipoPessoa <> EmptyStr) then
    DMVendedor.fdqryLISTA_VENDEDOR.SQL.Add(' and (tb_vendedor.vdr_tipo_pessoa = ' + QuotedStr(pTipoPessoa) + ')');

  if (pIeRg <> EmptyStr) then
    DMVendedor.fdqryLISTA_VENDEDOR.SQL.Add(' and (tb_vendedor.vdr_ie_rg = ' + QuotedStr(pIeRg) + ')');

  if (pCnpjCpf <> EmptyStr) then
    DMVendedor.fdqryLISTA_VENDEDOR.SQL.Add(' and (tb_vendedor.vdr_cnpj_cpf = ' + QuotedStr(pCnpjCpf) + ')');

  if (pCidade <> EmptyStr) then
    DMVendedor.fdqryLISTA_VENDEDOR.SQL.Add(' and (tb_vendedor.vdr_cidade = ' + pCidade + ')');

  DMVendedor.fdqryLISTA_VENDEDOR.SQL.Add(' order by tb_vendedor.vdr_rsocial_nome');
  DMVendedor.fdqryLISTA_VENDEDOR.Open();
end;


procedure AbrirQueryRelComissaoSupervisorSinteticoRdPrint(pOrdem, pSupervisor, pCarga: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  with DMVendedor.fdqryRelComissaoSupervisorSintetico do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                                                                      ');
    SQL.Add('    tb_pedido_venda.pev_supervisor,                                                           ');
    SQL.Add('    tb_vendedor.vdr_fantasia_apelido,                                                       ');
    SQL.Add('    tb_vendedor.vdr_comissao,                                                               ');
    SQL.Add('    sum(coalesce(tb_pedido_venda.pev_valor_total,0)) as valor_pedido,                       ');
    SQL.Add('    sum(coalesce(tb_pedido_venda.pev_valor_comissao_supervisor,0)) as valor_comissao,                  ');
    SQL.Add('    count(distinct(tb_pedido_venda.pev_cliente)) as nr_clientes,                            ');
    SQL.Add('    count(distinct(tb_pedido_venda.pev_id)) as nr_pedidos,                                  ');
    SQL.Add('    (select                                                                                 ');
    SQL.Add('       coalesce(sum(coalesce(tb_devolucao.dev_valor_comissao,0)),0) as valor_dev            ');
    SQL.Add('     from tb_devolucao                                                                      ');
    SQL.Add('       left outer join tb_pedido_venda pedido on (tb_devolucao.dev_empresa = pedido.pev_empresa) and (tb_devolucao.dev_pedido = pedido.pev_id) ');
    SQL.Add('       left outer join tb_natureza_operacao on (pedido.pev_natureza_operacao = tb_natureza_operacao.nop_id) ');
    SQL.Add('     where                                                                                  ');
    SQL.Add('      (                                                                                     ');
    SQL.Add('        (tb_devolucao.dev_empresa = :pev_empresa)                                           ');
    SQL.Add('       and                                                                                  ');
    SQL.Add('        (tb_devolucao.dev_status <> ''A'')                                                  ');
    SQL.Add('       and                                                                                  ');
    SQL.Add('        (tb_devolucao.dev_vendedor = tb_pedido_venda.pev_supervisor)                          ');
    SQL.Add('       and                                                                                  ');
    SQL.Add('        (tb_devolucao.dev_dt_emissao between :data_inicial and :data_final)                 ');
    SQL.Add('       and                                                                                  ');
    SQL.Add('        (tb_natureza_operacao.nop_gera_financeiro = ''S'')                                  ');
    SQL.Add('      )                                                                                     ');
    SQL.Add('     ) as valor_dev                                                                         ');
    SQL.Add('from tb_pedido_venda                                                                        ');
    SQL.Add('  left outer join tb_vendedor on (tb_pedido_venda.pev_supervisor = tb_vendedor.vdr_id) ');
    SQL.Add('  left outer join tb_natureza_operacao on (tb_pedido_venda.pev_natureza_operacao = tb_natureza_operacao.nop_id) ');
    SQL.Add(' where                                                                                             ');
    SQL.Add('    (                                                                                              ');
    SQL.Add('      (tb_pedido_venda.pev_empresa = :pev_empresa)                                                 ');
    SQL.Add('     and                                                                                           ');
    SQL.Add('      (tb_pedido_venda.pev_status <> ''C'')                                                        ');
    SQL.Add('     and                                                                                           ');
    SQL.Add('      (tb_pedido_venda.pev_supervisor > 0)                                                         ');
    SQL.Add('     and                                                                                           ');
    SQL.Add('      (tb_natureza_operacao.nop_gera_financeiro = ''S'')                                           ');
    SQL.Add('     and                                                                                           ');
    SQL.Add('      (tb_pedido_venda.pev_dt_faturamento between :data_inicial and :data_final)                   ');

    if (pSupervisor <> EmptyStr) then
    begin
      SQL.Add('     and                                                                                           ');
      SQL.Add('      (tb_pedido_venda.pev_supervisor = ' + pSupervisor + ')' );
    end;

    SQL.Add('    )                                                                                              ');
    SQL.Add(' group by tb_pedido_venda.pev_supervisor, tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_comissao ');

    if (pOrdem = 'VALOR COMISSAO') then
      SQL.Add(' order by valor_comissao desc  ')
    else
    if (pOrdem = 'TOTAL VENDA') then
      SQL.Add(' order by valor_pedido desc  ')
    else
    if (pOrdem = 'NR CLIENTES') then
      SQL.Add(' order by nr_clientes desc  ')
    else
    if (pOrdem = 'NR PEDIDOS') then
      SQL.Add(' order by nr_pedidos desc  ');

    ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    ParamByName('data_inicial').AsDate := pDataInicial;
    ParamByName('data_final').AsDate := pDataFinal;
    //raise Exception.Create(DMVendedor.fdqryRelComissaoSupervisorSintetico.SQL.Text);
    Open();
  end;
end;

procedure AbrirQueryRelComissaoSupervisorAnaliticoRdPrint(pSupervisor: string; pDataInicial, pDataFinal: TDate);
begin
  DMVendedor.fdqryRelComissaoSupervisorAnalitico.Close();
  DMVendedor.fdqryRelComissaoSupervisorAnalitico.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMVendedor.fdqryRelComissaoSupervisorAnalitico.ParamByName('data_inicial').AsDate := pDataInicial;
  DMVendedor.fdqryRelComissaoSupervisorAnalitico.ParamByName('data_final').AsDate := pDataFinal;
  DMVendedor.fdqryRelComissaoSupervisorAnalitico.ParamByName('pev_supervisor').AsString := pSupervisor;
  DMVendedor.fdqryRelComissaoSupervisorAnalitico.Open();
end;

procedure AbrirQueryRelComissaoSupervisorDevolucaoRdPrint(pSupervisor: string; pDataInicial, pDataFinal: TDate);
begin
  DMVendedor.fdqryRelComissaoSupervisorDevolucao.Close();
  DMVendedor.fdqryRelComissaoSupervisorDevolucao.ParamByName('dev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMVendedor.fdqryRelComissaoSupervisorDevolucao.ParamByName('data_inicial').AsDate := pDataInicial;
  DMVendedor.fdqryRelComissaoSupervisorDevolucao.ParamByName('data_final').AsDate := pDataFinal;
  DMVendedor.fdqryRelComissaoSupervisorDevolucao.ParamByName('dev_supervisor').AsString := pSupervisor;
  DMVendedor.fdqryRelComissaoSupervisorDevolucao.Open();
end;


end.

