unit UClassCliente;

interface

uses UClassGlobal, UDMCliente, DB, FireDAC.Comp.Client, UDMBase, SysUtils, UClassCidade, System.Classes,
     Controls, UClassFornecedor, Vcl.Forms;
Type
  TCliente = Class
  Protected
    FCliEmpresa              : Integer;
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
    FCliEmailCotacao         : string;
    FCliContato              : string;
    FCliObservacao           : string;
    FCliObsNota              : string;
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
    FCliSupervisor           : Integer;
    FCliTabelaPreco          : Integer;
    FCliGrupo                : Integer;
    FCliNrParcelas           : Integer;
    FCliIntervalo            : Integer;
    FCliRegime               : String;
    FCliPermiteDesconto      : String;
    FCliPrecoVendaCusto      : String;
    FCliValorMensalidade     : Currency;
    FCliTributaICMS          : String;
    FCliTributaIPI           : String;
    FCliTransportador        : Integer;
    FCliTipoFrete            : Integer;
    FCliRedespacho           : Integer;
    FCliTipoFreteRed         : Integer;
    FCliEndEntrega           : Integer;
    FCliEndCobranca          : Integer;
    FCliFornecedor           : String;
    FCliDiasDesgarga         : Integer;
    FCliMensagemAlerta       : String;
  Published
    property CliEmpresa          : Integer  read FCliEmpresa            write FCliEmpresa          ;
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
    property CliEmailCotacao     : string   read FCliEmailCotacao       write FCliEmailCotacao     ;
    property CliContato          : string   read FCliContato            write FCliContato          ;
    property CliObservacao       : string   read FCliObservacao         write FCliObservacao       ;
    property CliObsNota          : string   read FCliObsNota            write FCliObsNota       ;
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
    property CliSupervisor       : Integer  read FCliSupervisor         write FCliSupervisor         ;
    property CliTabelaPreco      : Integer  read FCliTabelaPreco        write FCliTabelaPreco      ;
    property CliTransportador    : Integer  read FCliTransportador      write FCliTransportador ;
    property CliTipoFrete        : Integer  read FCliTipoFrete          write FCliTipoFrete    ;
    property CliRedespacho       : Integer  read FCliRedespacho         write FCliRedespacho ;
    property CliTipoFreteRed     : Integer  read FCliTipoFreteRed       write FCliTipoFreteRed ;
    property CliGrupo            : Integer  read FCliGrupo              write FCliGrupo            ;
    property CliNrParcelas       : Integer  read FCliNrParcelas         write FCliNrParcelas       ;
    property CliIntervalo        : Integer  read FCliIntervalo          write FCliIntervalo        ;
    property CliRegime           : string   read FCliRegime             write FCliRegime           ;
    property CliPermiteDesconto  : string   read FCliPermiteDesconto    write FCliPermiteDesconto  ;
    property CliValorMensalidade : Currency read FCliValorMensalidade   write FCliValorMensalidade  ;
    property CliPrecoVendaCusto  : string   read FCliPrecoVendaCusto    write FCliPrecoVendaCusto  ;
    property CliTributaICMS      : string   read FCliTributaICMS        write FCliTributaICMS  ;
    property CliTributaIPI       : string   read FCliTributaIPI         write FCliTributaIPI  ;
    property CliEndEntrega       : Integer  read FCliEndEntrega         write FCliEndEntrega        ;
    property CliEndCobranca      : Integer  read FCliEndCobranca        write FCliEndCobranca        ;
    property CliFornecedor       : string   read FCliFornecedor         write FCliFornecedor           ;
    property CliDiasDescarga     : Integer  read FCliDiasDesgarga       write FCliDiasDesgarga      ;
    property CliMensagemAlerta   : string  read FCliMensagemAlerta      write FCliMensagemAlerta   ;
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
  function ExisteCNPJCPF(pCliente: Integer; pCNPJ: string): integer;
  function RetornarDadosCliente(pCliente: Integer; pCNPJCPF: String = ''): TCliente;
  function RetornaQueryPesquisa(): TFDQuery;
  procedure IncluirCliente(pObjCliente: TCliente);
  procedure AbrirQueryListaParcelas(pPedidoVenda: Integer);
  procedure FecharQueryListaParcelas();
  function SequencialClienteParcelas(pCliente: Integer): Integer;
  procedure IncluirParcela(pPedido, pDias: Integer; pEspecieMoeda: String);
  procedure ExcluirParcelas(pPedido: integer);
  procedure GerarParcelas(pCliente, pNrParcelas, pIntervaloDias: integer);
  procedure ReplicarFornecedor();

  //Configuração da impressão
  procedure AbrirQueryConf();
  procedure IniciarCadastroConf();
  procedure FinalizarCadastroConf(Botao: string);

  // Contatos
  procedure AbrirQueryContato(pCliente: integer);

  // Financeiro
  procedure AbrirQueryRecebimentosAbertos(pCliente: integer);
  procedure AbrirQueryRecebimentosBaixados(pCliente: integer);
  procedure AbrirQueryChequesAbertos(pCliente: integer);
  procedure AbrirQueryChequesBaixados(pCliente: integer);
  function MensagemAlertaFinanceiro(pCliente: integer; pValorVenda: Currency = 0): TStringList;
  function TotalChequeInadiplente(pCliente: integer): Currency;
  function TotalRecebimentosVencidos(pCliente: integer): Currency;

  // Vendas
  procedure AbrirQueryProdutosVendidos(pCliente: Integer);

  //Update vendedor cliente
  procedure AtualizarVendedorClientes(pCidade, pVendedor: Integer);

  //Relatorio
  procedure FiltrarQueryRelatorio(pStatus, pEspecial, pOrdem, pFiltrar: String; pTempo, pVendedor, pCidade: integer);
  procedure FecharQueryRelatorio();
  procedure FiltrarQueryRelatorioClientePorCidade(pStatus, pCliente, pGrupo, pVendedor, pCidade, pOrdem, pEstado: String; pDataInicial, pDataFinal: TDate);
  procedure FecharQueryRelatorioClientePorCidade();
  procedure AbrirQueryRelItensComprasCliente(pDataInicial, pDataFinal: TDate; pCliente: Integer; pTipo: string = 'R');
  procedure AbrirQueryRelClienteProduto(pDataInicial, pDataFinal: TDate; pStatus, pCliente, pProduto, pFiltro, pSistema: string);
  procedure FecharQueryRelItensComprasCliente;
  procedure AbrirQueryRelPositivacaoCliente(pQuebra, pSituacao: String; pDataInicial, pDataFinal : TDate; pVendedor, pCidade, pGrupoCliente, pRegiao, pGrupoProduto, pMarcaProduto: integer);
  procedure FecharQueryRelPositivacaoCliente;
  procedure AbrirQueryRelPositivacaoSintetico(pQuebra, pSituacao: String; pDataInicial, pDataFinal : TDate; pVendedor, pCidade, pGrupoCliente, pRegiao, pGrupoProduto, pMarcaProduto: integer);
  procedure FecharQueryPositivacaoSintetico();
  function QtdeClientesAtivos(pQuebra: String; pCodigo: Integer): Integer; // Quebra: V - VENDEDOR, C - CIDADE, R - REGIAO

  //Filtrar
  procedure FiltrarQueryCliente(pCodigo, pStatus, pTipoPessoa, pIeRg, pCnpjCpf, pCidade, pTabelaPreco, pVendedor, pSupervisor: string);

  // Preço Exclusivo
  procedure IniciarCadastroProdPrecoLicitacao(Acao: String; pAbertura: TParametro);
  procedure FinalizarCadastroProdPrecoLicitacao(Botao, Acao: string);
  procedure AbrirQueryProdPrecoLicitacao(pAbertura : TParametro);
  function SequencialProdutoPrecoLicitacao(pCliente: integer; pTransacao: TFDTransaction): Integer;
  function RetornarDadosProdPrecoLicitacao(pCliente, pProduto, pTipoServico: integer; pData: TDate): TProdPrecoLicitacao;
  procedure AbrirQueryListaProdPrecoLicitacao(pCliente : integer);
  procedure FecharQueryListaProdPrecoLicitacao;

  // Alterar Varios
  procedure AbrirQueryAlterarVarios(pStatus, pCidade, pGrupo, pRegiao, pTabela, pVendedor: string);
  procedure AlterarSelecaoClientes(pValor: string);
  function AlterarClientesSelecionados(): Integer;

  // limites de creditos
  procedure AbrirListaLimite(pCliente: integer);
  procedure AbrirQueryLimite(pAbertura : TParametro);
  procedure IniciarCadastroLimite(Acao: String; pAbertura: TParametro);
  procedure FinalizarCadastroLimite(Botao, Acao: string);
  procedure AlterarLimiteClientesPorGrupo(pGrupo, pCliente: Integer);

  function IncluirClienteXML(pObjCliente: TCliente): Integer;

  var
    QryProdPrecoLicitacaoAnterior, QryProdPrecoLicitacaoNovo : TFDQuery;
    QryLimiteAnterior, QryLimiteNovo : TFDQuery;
    QryAnterior, QryNovo, QryAnteriorConf, QryNovoConf: TFDQuery;
    vAcaoConf: string;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa;

procedure AbrirQueryLista;
begin
  DMCliente.fdqryLISTA_CLIENTE.Close;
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
  DMCliente.fdqryLISTA_CLIENTE.SQL.Add(' where ( tb_cliente.cli_empresa > 0 )');
  if (pValor <> EmptyStr) then
    DMCliente.fdqryLISTA_CLIENTE.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMCliente.fdqryLISTA_CLIENTE.SQL.Add(' order by tb_cliente.cli_id desc ');
  DMCliente.fdqryLISTA_CLIENTE.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  UClassCidade.AbrirQueryLista;
  DMCliente.fdqryTB_CLIENTE.Close;
  DMCliente.fdqryTB_CLIENTE.ParamByName('cli_id').AsInteger := pAbertura.pInteger01;
  DMCliente.fdqryTB_CLIENTE.Open;

  UClassCliente.AbrirQueryListaParcelas(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger);

  UClassCliente.AbrirListaLimite(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger);
end;

function RetornaQueryPesquisa(): TFDQuery;
var
  SqlPadrao: String;
begin
  DMCliente.fdqryPESQUISA_CLIENTE.Close;

  if (TGlobal.GetInstance.UsuSimularTablet = 'S') then
  begin
    SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMCliente.fdqryPESQUISA_CLIENTE);
    DMCliente.fdqryPESQUISA_CLIENTE.SQL.Clear;
    DMCliente.fdqryPESQUISA_CLIENTE.SQL.Add(SqlPadrao);
    DMCliente.fdqryPESQUISA_CLIENTE.SQL.Add(' where (tb_cliente.cli_status = ''A'') and          ');
    DMCliente.fdqryPESQUISA_CLIENTE.SQL.Add('       (tb_cliente.cli_vendedor = :cli_vendedor)    ');
    DMCliente.fdqryPESQUISA_CLIENTE.SQL.Add(' order by tb_cliente.cli_rsocial_nome               ');
    DMCliente.fdqryPESQUISA_CLIENTE.ParamByName('cli_vendedor').AsInteger := TGlobal.GetInstance.UsuVendedor;
  end;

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
      if (DMCliente.fdqryLISTA_CLIENTE_PARCELAS.State in [dsEdit, dsInsert]) then
        DMCliente.fdqryLISTA_CLIENTE_PARCELAS.Post;

      if (DMCliente.fdqryTB_CLIENTE.State in [dsEdit, dsInsert]) then
      begin
        if (DMCliente.fdqryTB_CLIENTE.Modified) then
          DMCliente.fdqryTB_CLIENTECLI_EDITADO.AsString := 'S';

        DMCliente.fdqryTB_CLIENTECLI_NR_PARCELAS.AsInteger := DMCliente.fdqryLISTA_CLIENTE_PARCELAS.RecordCount;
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

    if ((Acao = 'I') or (Acao = 'A')) and (DMCliente.fdqryTB_CLIENTECLI_FORNECEDOR.AsString = 'S') then
      ReplicarFornecedor();
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      UClassCliente.ExcluirParcelas(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger);
      DMCliente.fdqryTB_CLIENTE.Delete;
      if (DMCliente.fdtrnsCliente.Active) then
        DMCliente.fdtrnsCliente.Commit;
      if (Acao = 'I') then
      TGlobal.GetInstance.DeletarID('TB_CLIENTE', vId, False);
    end
    else
    begin
      if (DMCliente.fdqryTB_CLIENTE.State in [dsEdit]) then
        DMCliente.fdqryTB_CLIENTE.Cancel;
      if (DMCliente.fdtrnsCliente.Active) then
        DMCliente.fdtrnsCliente.Rollback;
    end;

  end;
  // Fechar Querys Financeiro
  DMCliente.fdqryLISTA_REC_ABERTO.Close;
  DMCliente.fdqryLISTA_REC_BAIXADO.Close;
  DMCliente.fdqryLISTA_CHEQUE_ABERTO.Close;
  DMCliente.fdqryLISTA_CHEQUE_BAIXADO.Close;
  DMCliente.fdqryPRODUTOS_VENDIDOS.Close;
  DMCliente.fdqryTB_CLIENTE.Close;
  DMCliente.fdqryLISTA_CONTATO.Close;
  DMCliente.fdqryLISTA_PRECO_LICITACAO.Close;
  DMCliente.fdqryLISTA_CLIENTE_LIMITE.Close;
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
    DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_CLIENTE', False);

    // 4 - Preecher os campos chave
    DMCliente.fdqryTB_CLIENTECLI_DT_CADASTRO.AsDateTime := getDate;
    DMCliente.fdqryTB_CLIENTECLI_TRIBUTA_ICMS.AsString := 'S';
    DMCliente.fdqryTB_CLIENTECLI_TRIBUTA_IPI.AsString := 'S';
    DMCliente.fdqryTB_CLIENTECLI_STATUS.AsString := 'A';
    DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString := 'F';
    DMCliente.fdqryTB_CLIENTECLI_ESPECIAL.AsString := 'N';
    DMCliente.fdqryTB_CLIENTECLI_BLOQUEADO.AsString := 'N';
    DMCliente.fdqryTB_CLIENTECLI_AJUSTAR.AsString := 'S';
    DMCliente.fdqryTB_CLIENTECLI_ALTERAR_FORMA_PAGTO.AsString := 'S';
    DMCliente.fdqryTB_CLIENTECLI_LIMITE_CREDITO.AsFloat := 0;
    DMCliente.fdqryTB_CLIENTECLI_FORNECEDOR.AsString := TGlobal.GetInstance.EmpcCliForUnificados;

    // Gravar Cabeçalho
    if (DMCliente.fdqryTB_CLIENTE.State in [dsEdit, dsInsert]) then
      DMCliente.fdqryTB_CLIENTE.Post;
    if (DMCliente.fdtrnsCliente.Active) then
      DMCliente.fdtrnsCliente.CommitRetaining;
    // Colocar Query Cabeçaljo em edição
    DMCliente.fdqryTB_CLIENTE.Edit;

    // Abrir query Parcelas
    AbrirQueryListaParcelas(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger);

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

function ExisteCNPJCPF(pCliente: Integer; pCNPJ: string): integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCliente.fdtrnsCliente;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select tb_cliente.cli_id from tb_cliente ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  (tb_cliente.cli_id <> :cli_id) and ');
    Query.SQL.Add('  (tb_cliente.cli_cnpj_cpf = :cli_cnpj_cpf) ');
    Query.ParamByName('cli_id').AsInteger := pCliente;
    Query.ParamByName('cli_cnpj_cpf').AsString := pCNPJ;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('cli_id').AsInteger
    else
      Result := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarDadosCliente(pCliente: Integer; pCNPJCPF: String = ''): TCliente;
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
    Query.SQL.Add('    tb_cliente.cli_email_cotacao,                         ');
    Query.SQL.Add('    tb_cliente.cli_contato,                               ');
    Query.SQL.Add('    tb_cliente.cli_observacao,                            ');
    Query.SQL.Add('    tb_cliente.cli_obs_nota,                              ');
    Query.SQL.Add('    tb_cliente.cli_mensagem_alerta,                       ');
    Query.SQL.Add('    tb_cliente.cli_dt_cadastro,                           ');
    Query.SQL.Add('    tb_cliente.cli_dt_nascimento,                         ');
    Query.SQL.Add('    (select                                                ');
    Query.SQL.Add('        tb_cliente_limite.clil_limite_credito             ');
    Query.SQL.Add('    from tb_cliente_limite                                ');
    Query.SQL.Add('    where                                                 ');
    Query.SQL.Add('          (tb_cliente_limite.clil_cliente = tb_cliente.cli_id) ');
    Query.SQL.Add('       and                                                     ');
    Query.SQL.Add('          (tb_cliente_limite.clil_empresa = :empresa)) as cli_limite_credito,                        ');
    Query.SQL.Add('    tb_cliente.cli_comprador_autorizado_1,                ');
    Query.SQL.Add('    tb_cliente.cli_comprador_autorizado_2,                ');
    Query.SQL.Add('    tb_cliente.cli_tel_comp_autorizado_1,                 ');
    Query.SQL.Add('    tb_cliente.cli_tel_comp_autorizado_2,                 ');
    Query.SQL.Add('     (select coalesce(valor_disponivel, 0) from sp_limite_disponivel_emp (:empresa, tb_cliente.cli_id, current_date))as limite_disponivel, ');
    Query.SQL.Add('    coalesce(tb_cliente.cli_ajuste, -1) as cli_ajuste ,   ');
    Query.SQL.Add('    tb_cliente.cli_ajustar,                               ');
    Query.SQL.Add('    tb_cliente.cli_endereco_cobranca,                     ');
    Query.SQL.Add('    tb_cliente.cli_endereco_entrega,                      ');
    Query.SQL.Add('    tb_cliente.cli_forma_pgto,                            ');
    Query.SQL.Add('    tb_cliente.cli_forma_pagto_tablet,                    ');
    Query.SQL.Add('    tb_cliente.cli_alterar_forma_pagto,                   ');
    Query.SQL.Add('    tb_cliente.cli_status,                                ');
    Query.SQL.Add('    tb_cliente.cli_ajuste,                                ');
    Query.SQL.Add('    tb_cliente.cli_esp_percentual_desconto,               ');
    Query.SQL.Add('    tb_cliente.cli_especial,                              ');
    Query.SQL.Add('    tb_cliente.cli_tabela_preco,                          ');
    Query.SQL.Add('    tb_cliente.cli_vendedor,                              ');
    Query.SQL.Add('    tb_cliente.cli_supervisor,                            ');
    Query.SQL.Add('    tb_cliente.cli_transportador,                         ');
    Query.SQL.Add('    tb_cliente.cli_tipo_frete,                            ');
    Query.SQL.Add('    tb_cliente.cli_redespacho,                            ');
    Query.SQL.Add('    tb_cliente.cli_tipo_frete_red,                        ');
    Query.SQL.Add('    tb_cliente.cli_regime,                                ');
    Query.SQL.Add('    tb_cliente.cli_permite_desconto,                      ');
    Query.SQL.Add('    tb_cliente.cli_tributa_ipi,                           ');
    Query.SQL.Add('    tb_cliente.cli_tributa_icms,                          ');
    Query.SQL.Add('    tb_cliente.cli_dias_descarga,                          ');
    Query.SQL.Add('    coalesce(tb_cliente.cli_valor_mensalidade, 0) as cli_valor_mensalidade, ');
    Query.SQL.Add('    coalesce(tb_cliente.cli_nr_parcelas, 0) as cli_nr_parcelas,   ');
    Query.SQL.Add('    coalesce(tb_cliente.cli_intervalo, 0) as cli_intervalo, ');
    Query.SQL.Add('    coalesce(tb_cliente.cli_preco_venda_custo, ''V'') as cli_preco_venda_custo ');
    Query.SQL.Add('from tb_cliente                                           ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('      (tb_cliente.cli_empresa > 0)                        ');
    Query.SQL.Add('   and                                                    ');

    if (pCliente > 0) then
      Query.SQL.Add('      (tb_cliente.cli_id = :cli_id)                     ');

    if (TGlobal.GetInstance.UsuSimularTablet = 'S') then
      Query.SQL.Add(' and  (tb_cliente.cli_vendedor =  ' +  QuotedStr(IntToStr(TGlobal.GetInstance.UsuVendedor)) + ')  ');

    if (pCNPJCPF <> EmptyStr) then
    begin
      Query.SQL.Add('      (tb_cliente.cli_cnpj_cpf = :cli_cnpj_cpf)         ');
      Query.SQL.Add(' order by tb_cliente.cli_status                         ');
    end;

    Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;

    if (pCliente > 0) then
      Query.ParamByName('cli_id').AsInteger := pCliente;

    if (pCNPJCPF <> EmptyStr) then
      Query.ParamByName('cli_cnpj_cpf').AsString := pCNPJCPF;

    Query.Open;
    Query.First;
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
      vCliente.CliEmailCotacao     :=   Trim(Query.FieldByName('cli_email_cotacao').AsString);
      vCliente.CliContato          :=   Trim(Query.FieldByName('cli_contato').AsString);
      vCliente.CliObservacao       :=   Trim(Query.FieldByName('cli_observacao').AsString);
      vCliente.CliObsNota          :=   Trim(Query.FieldByName('cli_obs_nota').AsString);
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
      vCliente.CliSupervisor       :=   Query.FieldByName('cli_supervisor').AsInteger;
      vCliente.CliTransportador    :=   Query.FieldByName('cli_transportador').AsInteger;
      vCliente.CliTipoFrete        :=   Query.FieldByName('cli_tipo_frete').AsInteger;
      vCliente.CliRedespacho       :=   Query.FieldByName('cli_redespacho').AsInteger;
      vCliente.CliTipoFreteRed     :=   Query.FieldByName('cli_tipo_frete_red').AsInteger;
      vCliente.CliTabelaPreco      :=   Query.FieldByName('cli_tabela_preco').AsInteger;
      vCliente.CliNrParcelas       :=   Query.FieldByName('cli_nr_parcelas').AsInteger;
      vCliente.CliIntervalo        :=   Query.FieldByName('cli_Intervalo').AsInteger;
      vCliente.CliRegime           :=   Query.FieldByName('cli_regime').AsString;
      vCliente.CliPermiteDesconto  :=   Query.FieldByName('cli_permite_desconto').AsString;
      vCliente.CliValorMensalidade :=   Query.FieldByName('cli_valor_mensalidade').AsCurrency;
      vCliente.CliPrecoVendaCusto  :=   Query.FieldByName('cli_preco_venda_custo').AsString;
      vCliente.CliTributaIPI       :=   Query.FieldByName('cli_tributa_ipi').AsString;
      vCliente.CliTributaICMS      :=   Query.FieldByName('cli_tributa_icms').AsString;
      vCliente.CliEndEntrega       :=   Query.FieldByName('cli_endereco_entrega').AsInteger;
      vCliente.CliEndCobranca      :=   Query.FieldByName('cli_endereco_cobranca').AsInteger;
      vCliente.CliDiasDescarga     :=   Query.FieldByName('cli_dias_descarga').AsInteger;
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
    Query.SQL.Add(' update or insert into tb_cliente (cli_empresa,               ');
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
    Query.SQL.Add('                                cli_celular,               ');
    Query.SQL.Add('                                cli_email,                 ');
    Query.SQL.Add('                                cli_contato,               ');
    Query.SQL.Add('                                cli_dt_nascimento,         ');
    Query.SQL.Add('                                cli_dt_cadastro,           ');
    Query.SQL.Add('                                cli_fornecedor,            ');
    Query.SQL.Add('                                cli_mensagem_alerta,       ');
    Query.SQL.Add('                                cli_observacao,            ');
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
    Query.SQL.Add('                                :cli_celular,              ');
    Query.SQL.Add('                                :cli_email,                ');
    Query.SQL.Add('                                :cli_contato,              ');
    Query.SQL.Add('                                :cli_dt_nascimento,        ');
    Query.SQL.Add('                                :cli_dt_cadastro,          ');
    Query.SQL.Add('                                :cli_fornecedor,           ');
    Query.SQL.Add('                                :cli_mensagem_alerta,       ');
    Query.SQL.Add('                                :cli_observacao,           ');
    Query.SQL.Add('                                :cli_status)               ');
    Query.SQL.Add(' matching (cli_id)                            ');

    if (pObjCliente.CliId > 0) then
      Query.ParamByName('cli_id').AsInteger            := pObjCliente.CliId
    else
      Query.ParamByName('cli_id').AsInteger            := TGlobal.GetInstance.proximoID('TB_CLIENTE', False);

    if (pObjCliente.CliEmpresa > 0) then
      Query.ParamByName('cli_empresa').AsInteger       := pObjCliente.CliEmpresa
    else
      Query.ParamByName('cli_empresa').AsInteger       := TGlobal.GetInstance.EmpId;

    Query.ParamByName('cli_tipo_pessoa').AsString      := pObjCliente.CliTipoPessoa;
    Query.ParamByName('cli_rsocial_nome').AsString     := pObjCliente.CliRSocialNome;
    Query.ParamByName('cli_fantasia_apelido').AsString := pObjCliente.CliFantasiaApelido;
    Query.ParamByName('cli_cnpj_cpf').AsString         := pObjCliente.CliCnpjCpf;
    Query.ParamByName('cli_ie_rg').AsString            := pObjCliente.CliIeRg;
    Query.ParamByName('cli_endereco').AsString         := pObjCliente.CliEndereco;
    Query.ParamByName('cli_complemento').AsString      := pObjCliente.CliComplemento;
    Query.ParamByName('cli_numero').AsString           := pObjCliente.CliNumero;
    Query.ParamByName('cli_bairro').AsString           := pObjCliente.CliBairro;
    if (pObjCliente.CliCidade.CidId > 0) then
      Query.ParamByName('cli_cidade').AsInteger          := pObjCliente.CliCidade.CidId
    else
      Query.ParamByName('cli_cidade').Clear;
    Query.ParamByName('cli_cep').AsString              := pObjCliente.CliCep;
    Query.ParamByName('cli_telefone').AsString         := pObjCliente.CliTelefone;
    Query.ParamByName('cli_celular').AsString          := pObjCliente.CliCelular;
    Query.ParamByName('cli_contato').AsString          := pObjCliente.CliContato;
    Query.ParamByName('cli_email').AsString            := pObjCliente.CliEmail;
    Query.ParamByName('cli_dt_nascimento').AsDateTime  := pObjCliente.CliDtNascimento;
    Query.ParamByName('cli_dt_cadastro').AsDate        := pObjCliente.CliDtCadastro;
    Query.ParamByName('cli_status').AsString           := pObjCliente.CliStatus;
    Query.ParamByName('cli_fornecedor').AsString       := pObjCliente.CliFornecedor;
    Query.ParamByName('cli_observacao').AsString       := pObjCliente.CliObservacao;
    Query.ParamByName('cli_mensagem_alerta').AsString  := pObjCliente.CliMensagemAlerta;

    Query.ExecSQL;
    if (DMCliente.fdtrnsCliente.Active) then
      DMCliente.fdtrnsCliente.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

// Parcelas
procedure AbrirQueryListaParcelas(pPedidoVenda: Integer);
begin
  DMCliente.fdqryLISTA_CLIENTE_PARCELAS.Close;
  DMCliente.fdqryLISTA_CLIENTE_PARCELAS.ParamByName('clip_cliente').AsInteger := pPedidoVenda;
  DMCliente.fdqryLISTA_CLIENTE_PARCELAS.Open();
end;

procedure FecharQueryListaParcelas();
begin
  DMCliente.fdqryLISTA_CLIENTE_PARCELAS.Close;
end;

function SequencialClienteParcelas(pCliente: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCliente.fdtrnsCliente;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_cliente_parcelas.clip_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_cliente_parcelas                                                   ');
    Query.SQL.Add('where                                                                       ');
    Query.SQL.Add('  (tb_cliente_parcelas.clip_cliente = :clip_cliente)             ');
    Query.ParamByName('clip_cliente').AsInteger := pCliente;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure IncluirParcela(pPedido, pDias: Integer; pEspecieMoeda: String);
begin
  DMCliente.fdqryLISTA_CLIENTE_PARCELAS.Insert;
  DMCliente.fdqryLISTA_CLIENTE_PARCELASCLIP_CLIENTE.AsInteger := pPedido;
  DMCliente.fdqryLISTA_CLIENTE_PARCELASCLIP_SEQUENCIA.AsInteger := SequencialClienteParcelas(pPedido);
  DMCliente.fdqryLISTA_CLIENTE_PARCELASCLIP_DIAS.AsInteger := pDias;
  DMCliente.fdqryLISTA_CLIENTE_PARCELASCLIP_ESPECIE_MOEDA.AsString := pEspecieMoeda;
  DMCliente.fdqryLISTA_CLIENTE_PARCELAS.Post;
end;

procedure ExcluirParcelas(pPedido: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCliente.fdtrnsCliente;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_cliente_parcelas       ');
    Query.SQL.Add(' where                                      ');
    Query.SQL.Add('   (clip_cliente = :clip_cliente) ');
    Query.ParamByName('clip_cliente').AsInteger := pPedido;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure GerarParcelas(pCliente, pNrParcelas, pIntervaloDias: integer);
var
  I, vPrazoDias: Integer;
begin
  // Excluir Parcelas
  UClassCliente.ExcluirParcelas(pCliente);
  vPrazoDias := pIntervaloDias;
  DMCliente.fdqryLISTA_CLIENTE_PARCELAS.Refresh;
  // Incluir Parcelas
  for I := 0 to Pred(pNrParcelas) do
  begin
    UClassCliente.IncluirParcela(pCliente, pIntervaloDias, 'IN');
    pIntervaloDias := vPrazoDias + pIntervaloDias;
  end;
end;

procedure ReplicarFornecedor();
var
  objFornecedor: TFornecedor;
begin
  objFornecedor := TFornecedor.Create;
  try
    objFornecedor.ForEmpresa := DMCliente.fdqryTB_CLIENTECLI_EMPRESA.AsInteger;
    objFornecedor.ForId := DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger;
    objFornecedor.ForRSocialNome := DMCliente.fdqryTB_CLIENTECLI_RSOCIAL_NOME.AsString;
    objFornecedor.ForTipoPessoa := DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString;
    objFornecedor.ForFantasiaApelido := DMCliente.fdqryTB_CLIENTECLI_FANTASIA_APELIDO.AsString;
    objFornecedor.ForCnpjCpf := DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.AsString;
    objFornecedor.ForIeRg := DMCliente.fdqryTB_CLIENTECLI_IE_RG.AsString;
    objFornecedor.ForEndereco := DMCliente.fdqryTB_CLIENTECLI_ENDERECO.AsString;
    objFornecedor.ForComplemento := DMCliente.fdqryTB_CLIENTECLI_COMPLEMENTO.AsString;
    objFornecedor.ForNumero := DMCliente.fdqryTB_CLIENTECLI_NUMERO.AsString;
    objFornecedor.ForBairro := DMCliente.fdqryTB_CLIENTECLI_BAIRRO.AsString;
    objFornecedor.ForCidade := UClassCidade.RetornarDadosCidade(DMCliente.fdqryTB_CLIENTECLI_CIDADE.AsInteger);
    objFornecedor.ForCep := DMCliente.fdqryTB_CLIENTECLI_CEP.AsString;
    objFornecedor.ForTelefone := DMCliente.fdqryTB_CLIENTECLI_TELEFONE.AsString;
    objFornecedor.ForFax := DMCliente.fdqryTB_CLIENTECLI_FAX.AsString;
    objFornecedor.ForCelular := DMCliente.fdqryTB_CLIENTECLI_CELULAR.AsString;
    objFornecedor.ForEmail := DMCliente.fdqryTB_CLIENTECLI_EMAIL.AsString;
    objFornecedor.ForContato := DMCliente.fdqryTB_CLIENTECLI_CONTATO.AsString;
    objFornecedor.ForDtCadastro := DMCliente.fdqryTB_CLIENTECLI_DT_CADASTRO.AsDateTime;
    objFornecedor.ForDtNascimento := DMCliente.fdqryTB_CLIENTECLI_DT_NASCIMENTO.AsDateTime;
    objFornecedor.ForStatus := DMCliente.fdqryTB_CLIENTECLI_STATUS.AsString;
    objFornecedor.ForCliente := DMCliente.fdqryTB_CLIENTECLI_FORNECEDOR.AsString;
    objFornecedor.ForObservacao := DMCliente.fdqryTB_CLIENTECLI_OBSERVACAO.AsString;
    objFornecedor.ForMensagemAlerta := DMCliente.fdqryTB_CLIENTECLI_MENSAGEM_ALERTA.AsString;

    UClassFornecedor.IncluirFornecedor(objFornecedor);
  finally
    FreeAndNil(objFornecedor);
  end;
end;

// Contato
procedure AbrirQueryContato(pCliente: integer);
begin
  DMCliente.fdqryLISTA_CONTATO.Close;
  DMCliente.fdqryLISTA_CONTATO.ParamByName('con_cliente').AsInteger := pCliente;
  DMCliente.fdqryLISTA_CONTATO.Open;
end;

// Financeiro
procedure AbrirQueryRecebimentosAbertos(pCliente: integer);
begin
  DMCliente.fdqryLISTA_REC_ABERTO.Close;
  DMCliente.fdqryLISTA_REC_ABERTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCliente.fdqryLISTA_REC_ABERTO.ParamByName('rec_cliente').AsInteger := pCliente;
  DMCliente.fdqryLISTA_REC_ABERTO.Open;
end;

procedure AbrirQueryRecebimentosBaixados(pCliente: integer);
begin
  DMCliente.fdqryLISTA_REC_BAIXADO.Close;
  DMCliente.fdqryLISTA_REC_BAIXADO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCliente.fdqryLISTA_REC_BAIXADO.ParamByName('rec_cliente').AsInteger := pCliente;
  DMCliente.fdqryLISTA_REC_BAIXADO.Open;

  DMCliente.fdqryLISTA_REC_ITEM.Close;
  DMCliente.fdqryLISTA_REC_ITEM.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCliente.fdqryLISTA_REC_ITEM.ParamByName('rec_cliente').AsInteger := pCliente;
  DMCliente.fdqryLISTA_REC_ITEM.Open;
end;

procedure AbrirQueryChequesAbertos(pCliente: integer);
begin
  DMCliente.fdqryLISTA_CHEQUE_ABERTO.Close;
  DMCliente.fdqryLISTA_CHEQUE_ABERTO.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCliente.fdqryLISTA_CHEQUE_ABERTO.ParamByName('chr_cliente').AsInteger := pCliente;
  DMCliente.fdqryLISTA_CHEQUE_ABERTO.Open();
end;

procedure AbrirQueryChequesBaixados(pCliente: integer);
begin
  DMCliente.fdqryLISTA_CHEQUE_BAIXADO.Close;
  DMCliente.fdqryLISTA_CHEQUE_BAIXADO.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCliente.fdqryLISTA_CHEQUE_BAIXADO.ParamByName('chr_cliente').AsInteger := pCliente;
  DMCliente.fdqryLISTA_CHEQUE_BAIXADO.Open();
end;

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
      Query.SQL.Add('  where                                    ');
      Query.SQL.Add('        (CLI_CIDADE = :CLI_CIDADE)         ');
      Query.ParamByName('CLI_VENDEDOR').AsInteger := pVendedor;
      Query.ParamByName('CLI_CIDADE').AsInteger := pCidade;
      Query.ExecSQL;
    finally
      FreeAndNil(Query);
    end;
  end;
end;

function MensagemAlertaFinanceiro(pCliente: integer; pValorVenda: Currency = 0): TStringList;
var
  vMensagem: TStringList;
  Query: TFDQuery;
  vTotalChequeInadiplente, vTotalRecVencidos: Currency;
  vCliente: TCliente;
begin
  vMensagem := TStringList.Create;
  vMensagem.Clear;
  vTotalChequeInadiplente := 0;
  vTotalRecVencidos       := 0;

  vTotalChequeInadiplente := UClassCliente.TotalChequeInadiplente(pCliente);
  if (vTotalChequeInadiplente > 0) then
    vMensagem.Add('CHEQUES DEVOLVIDOS: ' + FormatCurr(',0.00', vTotalChequeInadiplente));

  vTotalRecVencidos := UClassCliente.TotalRecebimentosVencidos(pCliente);
  if (vTotalRecVencidos > 0) then
    vMensagem.Add('RECEBIMENTOS VENCIDOS: ' + FormatCurr(',0.00', vTotalRecVencidos));

  if (pValorVenda > 0) then
  begin
    vCliente := UClassCliente.RetornarDadosCliente(pCliente);
    try
      if (vCliente.CliLimiteCredito > 0) and (pValorVenda > vCliente.CliLimiteDisponivel) then
        vMensagem.Add('VALOR VENDA MAIOR QUE LIMITE DISPONIVEL.' + sLineBreak
                   + 'VENDA: ' + FormatCurr(',0.00', pValorVenda) + sLineBreak
                   + 'LIMITE: ' + FormatCurr(',0.00', vCliente.CliLimiteDisponivel));
    finally
      FreeAndNil(vCliente);
    end;
  end;
  Result := vMensagem;
end;

function TotalChequeInadiplente(pCliente: integer): Currency;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCliente.fdtrnsCliente;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select coalesce(sum(tb_cheque_recebido.chr_valor_cheque),0) as valor_cheque from tb_cheque_recebido ');
    Query.SQL.Add(' where                                                                                             ');
    Query.SQL.Add('       ((tb_cheque_recebido.chr_situacao = ''C1'') or (tb_cheque_recebido.chr_situacao = ''C2'') ) ');
    Query.SQL.Add('     and                                                                                           ');
    Query.SQL.Add('       (tb_cheque_recebido.chr_status = ''AB'')                                                    ');
    Query.SQL.Add('     and                                                                                           ');
    Query.SQL.Add('       (tb_cheque_recebido.chr_cliente = :chr_cliente)                                             ');
    Query.SQL.Add(' group by tb_cheque_recebido.chr_cliente                                                           ');
    Query.ParamByName('chr_cliente').AsInteger              := pCliente;
    Query.Open;
    if (Query.RecordCount = 0) then
      Result := 0
    else
      Result := Query.FieldByName('valor_cheque').AsCurrency;
  finally
    FreeAndNil(Query);
  end;
end;

function TotalRecebimentosVencidos(pCliente: integer): Currency;
var
  Query: TFDQuery;
  vValorTotalRecVencidos: Currency;
begin
  vValorTotalRecVencidos := 0;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCliente.fdtrnsCliente;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                                                                                                  ' );
    Query.SQL.Add('    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)) as VALOR_ABERTO      ' );
    Query.SQL.Add('from tb_recebimento                                                                                                                                     ' );
    Query.SQL.Add('   where                                                                                                                                                ' );
    Query.SQL.Add('      ((tb_recebimento.rec_status = ''AB'') or (tb_recebimento.rec_status = ''PB'') or                         ' );
    Query.SQL.Add('      (tb_recebimento.rec_status = ''PC'') or (tb_recebimento.rec_status = ''BL''))                            ' );
    Query.SQL.Add('   and                                                                                                                                                  ' );
    Query.SQL.Add('      (tb_recebimento.rec_cliente = :rec_cliente)                                                                                                       ' );
    Query.SQL.Add('   and                                                                                                                                                  ' );
    Query.SQL.Add('      (tb_recebimento.rec_tipo <> ''CR'')                                                                                                               ' );
    Query.SQL.Add('   and                                                                                                                                                  ' );
    Query.SQL.Add('      (tb_recebimento.rec_dt_vencimento < current_date)                                                                                                 ' );
    Query.SQL.Add('   order by  tb_recebimento.rec_dt_vencimento                                                                                                           ' );
    Query.ParamByName('rec_cliente').AsInteger         := pCliente;
    Query.Open;
    while not(Query.Eof) do
    begin
      vValorTotalRecVencidos := vValorTotalRecVencidos + Query.FieldByName('VALOR_ABERTO').AsCurrency;
      Query.Next;
    end;
    Result := vValorTotalRecVencidos;
  finally
    FreeAndNil(Query);
  end;
end;

// Vendas
procedure AbrirQueryProdutosVendidos(pCliente: Integer);
begin
  DMCliente.fdqryPRODUTOS_VENDIDOS.Close;
  DMCliente.fdqryPRODUTOS_VENDIDOS.ParamByName('empresa').AsInteger   := TGlobal.GetInstance.EmpId;
  DMCliente.fdqryPRODUTOS_VENDIDOS.ParamByName('Tipo').AsString       := 'CLIENTE';
  DMCliente.fdqryPRODUTOS_VENDIDOS.ParamByName('Ordem').AsString      := 'VENDA';
  DMCliente.fdqryPRODUTOS_VENDIDOS.ParamByName('grupo').AsInteger     := -1;
  DMCliente.fdqryPRODUTOS_VENDIDOS.ParamByName('marca').AsInteger     := -1;
  DMCliente.fdqryPRODUTOS_VENDIDOS.ParamByName('produto').AsInteger   := -1;
  DMCliente.fdqryPRODUTOS_VENDIDOS.ParamByName('cliente').AsInteger   := pCliente;
  DMCliente.fdqryPRODUTOS_VENDIDOS.ParamByName('vendedor').AsInteger  := -1;
  DMCliente.fdqryPRODUTOS_VENDIDOS.ParamByName('cidade').AsInteger    := -1;
  DMCliente.fdqryPRODUTOS_VENDIDOS.ParamByName('natop').AsInteger     := -1;
  DMCliente.fdqryPRODUTOS_VENDIDOS.ParamByName('data_inicial').AsDate := 0;
  DMCliente.fdqryPRODUTOS_VENDIDOS.ParamByName('data_final').AsDate   := getDate;
  DMCliente.fdqryPRODUTOS_VENDIDOS.Open;
end;

//Relatório
procedure FiltrarQueryRelatorio(pStatus, pEspecial, pOrdem, pFiltrar: String; pTempo, pVendedor, pCidade: integer);
var
  SqlPadrao: String;
begin
  DMCliente.fdqryRel_Cliente.Close;
  DMCliente.fdqryRel_Cliente.SQL.Clear;
  DMCliente.fdqryRel_Cliente.SQL.Add('select                                                                                                                                                                                            ');
  DMCliente.fdqryRel_Cliente.SQL.Add('   tb_cliente.cli_id,                                                                                                                                                                             ');
  DMCliente.fdqryRel_Cliente.SQL.Add('   trim(tb_cliente.cli_rsocial_nome) as cli_rsocial_nome,                                                                                                                                         ');
  DMCliente.fdqryRel_Cliente.SQL.Add('   tb_cliente.cli_fantasia_apelido,                                                                                                                                                               ');
  DMCliente.fdqryRel_Cliente.SQL.Add('   tb_cliente.cli_limite_credito,                                                                                                                                                                 ');
  DMCliente.fdqryRel_Cliente.SQL.Add('   case tb_cliente.cli_especial when ''S'' then ''SIM''                                                                                                                                           ');
  DMCliente.fdqryRel_Cliente.SQL.Add('                                else ''NAO''                                                                                                                                                      ');
  DMCliente.fdqryRel_Cliente.SQL.Add('   end as cli_especial,                                                                                                                                                                           ');
  DMCliente.fdqryRel_Cliente.SQL.Add('   tb_cliente.cli_esp_percentual_desconto,                                                                                                                                                        ');
  DMCliente.fdqryRel_Cliente.SQL.Add('   case tb_cliente.cli_status when ''A'' then ''ATIVO''                                                                                                                                           ');
  DMCliente.fdqryRel_Cliente.SQL.Add('                              when ''I'' then ''INATIVO''                                                                                                                                         ');
  DMCliente.fdqryRel_Cliente.SQL.Add('   end as cli_status,                                                                                                                                                                             ');
  DMCliente.fdqryRel_Cliente.SQL.Add('   tb_vendedor.vdr_fantasia_apelido,                                                                                                                                                              ');
  DMCliente.fdqryRel_Cliente.SQL.Add('   coalesce(tb_cliente.cli_endereco, ''ENDERECO NAO INFORMADO'') as cli_endereco,                                                                                                                 ');
  DMCliente.fdqryRel_Cliente.SQL.Add('   tb_cliente.cli_numero,                                                                                                                                                                         ');
  DMCliente.fdqryRel_Cliente.SQL.Add('   coalesce(tb_cliente.cli_bairro, ''BAIRRO NAO INFORMADO'') as cli_bairro,                                                                                                                       ');
  DMCliente.fdqryRel_Cliente.SQL.Add('   coalesce(tb_cidade.cid_nome, ''CIDADE NAO INFORMADA'') as cid_nome,                                                                                                                            ');
  DMCliente.fdqryRel_Cliente.SQL.Add('   coalesce(tb_estado.est_sigla, ''ESTADO NAO INFORMADO'') as est_sigla,                                                                                                                          ');
  DMCliente.fdqryRel_Cliente.SQL.Add('   (coalesce(tb_cliente.cli_limite_credito, 0)) - (select coalesce(valor_disponivel, 0) from sp_limite_disponivel(tb_cliente.cli_id, current_date))as limite_utilizado,   ');

  if (pFiltrar = 'V') then
  begin
    DMCliente.fdqryRel_Cliente.SQL.Add('   (select first 1                                                                                                                                                                                ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       tb_pedido_venda.pev_dt_emissao                                                                                                                                                             ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       from tb_pedido_venda                                                                                                                                                                       ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       left outer join tb_natureza_operacao on (tb_pedido_venda.pev_empresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_venda.pev_natureza_operacao = tb_natureza_operacao.nop_id)         ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       where (tb_pedido_venda.pev_empresa = :cli_empresa)                                                                                                                                         ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_pedido_venda.pev_cliente = tb_cliente.cli_id)                                                                                                                                     ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_pedido_venda.pev_status <> ''C'')                                                                                                                                                 ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_natureza_operacao.nop_gera_financeiro = ''S'')                                                                                                                                    ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       order by tb_pedido_venda.pev_dt_emissao desc) as cli_data_ultima_compra,                                                                                                                   ');
    DMCliente.fdqryRel_Cliente.SQL.Add('   (select first 1                                                                                                                                                                                ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       datediff(day, tb_pedido_venda.pev_dt_emissao, current_date)                                                                                                                                ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       from tb_pedido_venda                                                                                                                                                                       ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       left outer join tb_natureza_operacao on (tb_pedido_venda.pev_empresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_venda.pev_natureza_operacao = tb_natureza_operacao.nop_id)         ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       where (tb_pedido_venda.pev_empresa = :cli_empresa)                                                                                                                                         ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_pedido_venda.pev_cliente = tb_cliente.cli_id)                                                                                                                                     ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_pedido_venda.pev_status <> ''C'')                                                                                                                                                 ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_natureza_operacao.nop_gera_financeiro = ''S'')                                                                                                                                    ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       order by tb_pedido_venda.pev_dt_emissao desc) as cli_tempo,                                                                                                                                ');
    DMCliente.fdqryRel_Cliente.SQL.Add('   (select first 1                                                                                                                                                                                ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       tb_pedido_venda.pev_id                                                                                                                                                                     ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       from tb_pedido_venda                                                                                                                                                                       ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       left outer join tb_natureza_operacao on (tb_pedido_venda.pev_empresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_venda.pev_natureza_operacao = tb_natureza_operacao.nop_id)         ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       where (tb_pedido_venda.pev_empresa = :cli_empresa)                                                                                                                                         ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_pedido_venda.pev_cliente = tb_cliente.cli_id)                                                                                                                                     ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_pedido_venda.pev_status <> ''C'')                                                                                                                                                 ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_natureza_operacao.nop_gera_financeiro = ''S'')                                                                                                                                    ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       order by tb_pedido_venda.pev_dt_emissao desc, tb_pedido_venda.pev_id desc) as cli_id_ultima_compra,                                                                                        ');
    DMCliente.fdqryRel_Cliente.SQL.Add('   (select first 1                                                                                                                                                                                ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       tb_pedido_venda.pev_valor_total                                                                                                                                                            ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       from tb_pedido_venda                                                                                                                                                                       ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       left outer join tb_natureza_operacao on (tb_pedido_venda.pev_empresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_venda.pev_natureza_operacao = tb_natureza_operacao.nop_id)         ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       where (tb_pedido_venda.pev_empresa = :cli_empresa)                                                                                                                                         ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_pedido_venda.pev_cliente = tb_cliente.cli_id)                                                                                                                                     ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_pedido_venda.pev_status <> ''C'')                                                                                                                                                 ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_natureza_operacao.nop_gera_financeiro = ''S'')                                                                                                                                    ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       order by tb_pedido_venda.pev_dt_emissao desc, tb_pedido_venda.pev_id desc) as cli_valor_ultima_compra                                                                                      ');
  end;

  if (pFiltrar = 'O') then
  begin
    DMCliente.fdqryRel_Cliente.SQL.Add('   (select first 1                                                                                                                                                                                ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       tb_ordem_servico.os_dt_emissao                                                                                                                                                             ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       from tb_ordem_servico                                                                                                                                                                      ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       where (tb_ordem_servico.os_empresa = :cli_empresa)                                                                                                                                         ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_ordem_servico.os_cliente = tb_cliente.cli_id)                                                                                                                                     ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_ordem_servico.os_status <> ''C'')                                                                                                                                                 ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       order by tb_ordem_servico.os_dt_emissao desc) as cli_data_ultima_compra,                                                                                                                   ');
    DMCliente.fdqryRel_Cliente.SQL.Add('   (select first 1                                                                                                                                                                                ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       datediff(day, tb_ordem_servico.os_dt_emissao, current_date)                                                                                                                                ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       from tb_ordem_servico                                                                                                                                                                      ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       where (tb_ordem_servico.os_empresa = :cli_empresa)                                                                                                                                         ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_ordem_servico.os_cliente = tb_cliente.cli_id)                                                                                                                                     ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_ordem_servico.os_status <> ''C'')                                                                                                                                                 ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       order by tb_ordem_servico.os_dt_emissao desc) as cli_tempo,                                                                                                                                ');
    DMCliente.fdqryRel_Cliente.SQL.Add('   (select first 1                                                                                                                                                                                ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       tb_ordem_servico.os_id                                                                                                                                                                     ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       from tb_ordem_servico                                                                                                                                                                      ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       where (tb_ordem_servico.os_empresa = :cli_empresa)                                                                                                                                         ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_ordem_servico.os_cliente = tb_cliente.cli_id)                                                                                                                                     ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_ordem_servico.os_status <> ''C'')                                                                                                                                                 ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       order by tb_ordem_servico.os_dt_emissao desc, tb_ordem_servico.os_id desc) as cli_id_ultima_compra,                                                                                        ');
    DMCliente.fdqryRel_Cliente.SQL.Add('   (select first 1                                                                                                                                                                                ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       tb_ordem_servico.os_valor_total                                                                                                                                                            ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       from tb_ordem_servico                                                                                                                                                                      ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       where (tb_ordem_servico.os_empresa = :cli_empresa)                                                                                                                                         ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_ordem_servico.os_cliente = tb_cliente.cli_id)                                                                                                                                     ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_ordem_servico.os_status <> ''C'')                                                                                                                                                 ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       order by tb_ordem_servico.os_dt_emissao desc, tb_ordem_servico.os_id desc) as cli_valor_ultima_compra                                                                                      ');
  end;

  DMCliente.fdqryRel_Cliente.SQL.Add(' from tb_cliente                                                                                                                                                                                  ');
  DMCliente.fdqryRel_Cliente.SQL.Add('    left outer join tb_vendedor on (tb_cliente.cli_vendedor = tb_vendedor.vdr_id) and (tb_cliente.cli_empresa = tb_vendedor.vdr_empresa)                                                          ');
  DMCliente.fdqryRel_Cliente.SQL.Add('    left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id)                                                                                                                       ');
  DMCliente.fdqryRel_Cliente.SQL.Add('    left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id)                                                                                                                        ');

  DMCliente.fdqryRel_Cliente.SQL.Add(' where                                                                                                                                                                                            ');
  DMCliente.fdqryRel_Cliente.SQL.Add('   (                                                                                                                                                                                              ');
  DMCliente.fdqryRel_Cliente.SQL.Add('     (tb_cliente.cli_empresa = :cli_empresa)                                                                                                                                                      ');

  if (pStatus <> EmptyStr) then
  begin
    DMCliente.fdqryRel_Cliente.SQL.Add('   and                                                                                      ');
    DMCliente.fdqryRel_Cliente.SQL.Add('     (tb_cliente.cli_status = ' + QuotedStr(pStatus) + ')                                   ');
  end;

  if (pVendedor > 0) then
  begin
    DMCliente.fdqryRel_Cliente.SQL.Add('   and                                                                                      ');
    DMCliente.fdqryRel_Cliente.SQL.Add('     (tb_cliente.cli_vendedor = ' + IntToStr(pVendedor) + ')                                ');
  end;

  if (pCidade > 0) then
  begin
    DMCliente.fdqryRel_Cliente.SQL.Add('   and                                                                                      ');
    DMCliente.fdqryRel_Cliente.SQL.Add('     (tb_cliente.cli_cidade = ' + IntToStr(pCidade) + ')                                    ');
  end;

  if (pTempo > 0) then
  begin
    if (pFiltrar = 'V') then
    begin
      DMCliente.fdqryRel_Cliente.SQL.Add('   and                                                                                      ');
      DMCliente.fdqryRel_Cliente.SQL.Add('   ((select first 1                                                                                                                                                                               ');
      DMCliente.fdqryRel_Cliente.SQL.Add('       datediff(day, tb_pedido_venda.pev_dt_emissao, current_date)                                                                                                                                ');
      DMCliente.fdqryRel_Cliente.SQL.Add('       from tb_pedido_venda                                                                                                                                                                       ');
      DMCliente.fdqryRel_Cliente.SQL.Add('       left outer join tb_natureza_operacao on (tb_pedido_venda.pev_empresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_venda.pev_natureza_operacao = tb_natureza_operacao.nop_id)         ');
      DMCliente.fdqryRel_Cliente.SQL.Add('       where (tb_pedido_venda.pev_empresa = :cli_empresa)                                                                                                                                         ');
      DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_pedido_venda.pev_cliente = tb_cliente.cli_id)                                                                                                                                     ');
      DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_pedido_venda.pev_status <> ''C'')                                                                                                                                                 ');
      DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_natureza_operacao.nop_gera_financeiro = ''S'')                                                                                                                                    ');
      DMCliente.fdqryRel_Cliente.SQL.Add('       order by tb_pedido_venda.pev_dt_emissao desc) >= :cli_dias_tempo)                                                                                                                          ');
    end;
    if (pFiltrar = 'O') then
    begin
      DMCliente.fdqryRel_Cliente.SQL.Add('   and                                                                                      ');
      DMCliente.fdqryRel_Cliente.SQL.Add('   ((select first 1                                                                                                                                                                               ');
      DMCliente.fdqryRel_Cliente.SQL.Add('       datediff(day, tb_ordem_servico.os_dt_emissao, current_date)                                                                                                                                ');
      DMCliente.fdqryRel_Cliente.SQL.Add('       from tb_ordem_servico                                                                                                                                                                       ');
      DMCliente.fdqryRel_Cliente.SQL.Add('       where (tb_ordem_servico.os_empresa = :cli_empresa)                                                                                                                                         ');
      DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_ordem_servico.os_cliente = tb_cliente.cli_id)                                                                                                                                     ');
      DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_ordem_servico.os_status <> ''C'')                                                                                                                                                 ');
      DMCliente.fdqryRel_Cliente.SQL.Add('       order by tb_ordem_servico.os_dt_emissao desc) >= :cli_dias_tempo)                                                                                                                          ');
    end;
  end;

  DMCliente.fdqryRel_Cliente.SQL.Add('   )                                                                                          ');
  DMCliente.fdqryRel_Cliente.SQL.Add(' order by tb_cliente.cli_rsocial_nome ');

  DMCliente.fdqryRel_Cliente.ParamByName('cli_empresa').AsInteger         := TGlobal.GetInstance.EmpId;
  if (pTempo > 0) then
    DMCliente.fdqryRel_Cliente.ParamByName('cli_dias_tempo').AsInteger    := pTempo;

//  DMCliente.fdqryRel_Cliente.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/clienteresumo.txt');

  DMCliente.fdqryRel_Cliente.Open();
end;

procedure FecharQueryRelatorio();
begin
  DMCliente.fdqryRel_Cliente.Close;
  if (DMCliente.fdtrnsCliente.Active) then
    DMCliente.fdtrnsCliente.Commit;
end;

procedure FiltrarQueryRelatorioClientePorCidade(pStatus, pCliente, pGrupo, pVendedor, pCidade, pOrdem, pEstado: String; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMCliente.fdqryRel_Cliente_Endereco.Close;
  DMCliente.fdqryRel_Cliente_Endereco.SQL.Clear;
  DMCliente.fdqryRel_Cliente_Endereco.SQL.Add(' select                                                                                                                                                ');
  DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('     tb_cidade.cid_nome,                                                                                                                               ');
  DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('     tb_cliente.cli_dt_cadastro,                                                                                                                       ');
  DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('     tb_cliente.cli_id,                                                                                                                                ');
  DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('     tb_cliente.cli_rsocial_nome,                                                                                                                      ');
  DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('     tb_cliente.cli_fantasia_apelido,                                                                                                                  ');
  DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('     tb_cliente.cli_cnpj_cpf,                                                                                                                          ');
  DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('     tb_cliente.cli_ie_rg,                                                                                                                             ');
  DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('     tb_cliente.cli_endereco,                                                                                                                          ');
  DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('     tb_cliente.cli_numero,                                                                                                                            ');
  DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('     tb_cliente.cli_bairro,                                                                                                                            ');
  DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('     tb_cliente.cli_cep,                                                                                                                               ');
  DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('     tb_cliente.cli_telefone,                                                                                                                          ');
  DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('     tb_cliente.cli_celular,                                                                                                                           ');
  DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('     tb_cliente.cli_email,                                                                                                                             ');
  DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('     tb_cliente.cli_contato,                                                                                                                           ');
  DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('     tb_cliente.cli_observacao,                                                                                                                        ');
  DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('     tb_cliente.cli_limite_credito,                                                                                                                    ');
  DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('     tb_estado.est_sigla,                                                                                                                              ');
  DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('     tb_vendedor.vdr_fantasia_apelido                                                                                                                  ');
  DMCliente.fdqryRel_Cliente_Endereco.SQL.Add(' from tb_cliente                                                                                                                                       ');
  DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('     left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id)                                                                           ');
  DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('     left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id)                                                                            ');
  DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('     left outer join tb_vendedor on (tb_cliente.cli_empresa = tb_vendedor.vdr_empresa) and (tb_cliente.cli_vendedor = tb_vendedor.vdr_id)              ');
  DMCliente.fdqryRel_Cliente_Endereco.SQL.Add(' where                                                                                                                                                 ');
  DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('   (                                                                                                                                                   ');
  DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('     (tb_cliente.cli_empresa = :cli_empresa)                                                                                                           ');
//  DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('   and                                                                                      ');
//  DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('     (tb_cidade.cid_nome <> '''')                                                           ');

  if (pStatus <> EmptyStr) then
  begin
    DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('   and                                                                                      ');
    DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('     (tb_cliente.cli_status = ' + QuotedStr(pStatus) + ')                                   ');
  end;

  if (pCliente <> EmptyStr) then
  begin
    DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('   and                                                                                      ');
    DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('     (tb_cliente.cli_id = ' + pCliente + ')                                   ');
  end;

  if (pGrupo <> EmptyStr) then
  begin
    DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('   and                                                                                      ');
    DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('     (tb_cliente.cli_grupo = ' + pGrupo + ')                                   ');
  end;

  if (pVendedor <> EmptyStr) then
  begin
    DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('   and                                                                                      ');
    DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('     (tb_cliente.cli_vendedor = ' + pVendedor + ')                                          ');
  end;

  if (pCidade <> EmptyStr) then
  begin
    DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('   and                                                                                      ');
    DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('     (tb_cliente.cli_cidade = ' + pCidade + ')                                              ');
  end;

  if (pEstado <> EmptyStr) then
  begin
    DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('   and                                                                                      ');
    DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('     (tb_estado.est_id = ' + pEstado + ')                                                   ');
  end;

  if (pDataFinal > 0) then
  begin
    DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('   and                                                                                      ');
    DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('     (tb_cliente.cli_dt_cadastro between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')');
  end;

  DMCliente.fdqryRel_Cliente_Endereco.SQL.Add('   )                                                                                          ');

  if (pOrdem = 'A') then
    DMCliente.fdqryRel_Cliente_Endereco.SQL.Add(' order by tb_cidade.cid_nome, tb_cliente.cli_rsocial_nome, tb_cliente.cli_bairro')
  else
    DMCliente.fdqryRel_Cliente_Endereco.SQL.Add(' order by tb_cidade.cid_nome, tb_cliente.cli_bairro, tb_cliente.cli_rsocial_nome');

  DMCliente.fdqryRel_Cliente_Endereco.ParamByName('cli_empresa').AsInteger         := TGlobal.GetInstance.EmpId;
  DMCliente.fdqryRel_Cliente_Endereco.Open();
end;

procedure FecharQueryRelatorioClientePorCidade();
begin
  DMCliente.fdqryRel_Cliente_Endereco.Close;
  if (DMCliente.fdqryRel_Cliente_Endereco.Active) then
    DMCliente.fdtrnsCliente.Commit;
end;

procedure AbrirQueryRelItensComprasCliente(pDataInicial, pDataFinal: TDate; pCliente: Integer; pTipo: string = 'R');
begin
  if (pTipo = 'R') then
  begin
    with dmcliente.fdqryImprimeItensComprasECF do
    begin
      Close;
      ParamByName('data_inicial').AsDate := pDataInicial;
      ParamByName('data_final').AsDate := pDataFinal;
      ParamByName('cfi_cliente').AsInteger := pCliente;
      Open;
    end;

    with dmcliente.fdqryImprimeItensComprasORC do
    begin
      Close;
      ParamByName('data_inicial').AsDate := pDataInicial;
      ParamByName('data_final').AsDate := pDataFinal;
      ParamByName('orc_cliente').AsInteger := pCliente;
      Open;
    end;
  end
  else
  begin
    //Dados do cliente
    DMCliente.fdqryDADOS_CLIENTE_ITENS.Close;
    DMCliente.fdqryDADOS_CLIENTE_ITENS.ParamByName('cli_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMCliente.fdqryDADOS_CLIENTE_ITENS.ParamByName('cli_id').AsInteger := pCliente;
    DMCliente.fdqryDADOS_CLIENTE_ITENS.Open;
    //Filtro os itens comprados
    DMCliente.fdqryREL_ITENS_COMPRADOS.Close;
    DMCliente.fdqryREL_ITENS_COMPRADOS.ParamByName('pEmpresa').AsInteger  := TGlobal.GetInstance.EmpId;
    DMCliente.fdqryREL_ITENS_COMPRADOS.ParamByName('pCodigo').AsInteger   := pCliente;
    DMCliente.fdqryREL_ITENS_COMPRADOS.ParamByName('pDataInicial').AsDate := pDataInicial;
    DMCliente.fdqryREL_ITENS_COMPRADOS.ParamByName('pDataFinal').AsDate   := pDataFinal;
    DMCliente.fdqryREL_ITENS_COMPRADOS.ParamByName('pFiltrarCF').AsString := DMCliente.fdqryCLIENTE_CONFIGCLIC_IMP_CUPOM.AsString;
    DMCliente.fdqryREL_ITENS_COMPRADOS.ParamByName('pFiltrarOR').AsString := DMCliente.fdqryCLIENTE_CONFIGCLIC_IMP_ORCAMENTO.AsString;
    DMCliente.fdqryREL_ITENS_COMPRADOS.ParamByName('pFiltrarPV').AsString := DMCliente.fdqryCLIENTE_CONFIGCLIC_IMP_PEDIDO_VENDA.AsString;
    DMCliente.fdqryREL_ITENS_COMPRADOS.Open;
  end;
end;

procedure FecharQueryRelItensComprasCliente;
begin
  DMCliente.fdqryImprimeItensComprasECF.Close;
  DMCliente.fdqryImprimeItensComprasORC.Close;
  DMCliente.fdqryDADOS_CLIENTE_ITENS.Close;
  DMCliente.fdqryREL_ITENS_COMPRADOS.Close;
  DMCliente.fdqryCLIENTE_CONFIG.Close;
end;

//Filtro
procedure FiltrarQueryCliente(pCodigo, pStatus, pTipoPessoa, pIeRg, pCnpjCpf, pCidade, pTabelaPreco, pVendedor, pSupervisor: string);
var
  SqlPadrao: String;
begin
  DMCliente.fdqryLISTA_CLIENTE.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMCliente.fdqryLISTA_CLIENTE);
  DMCliente.fdqryLISTA_CLIENTE.SQL.Clear;
  DMCliente.fdqryLISTA_CLIENTE.SQL.Add(SqlPadrao);
  DMCliente.fdqryLISTA_CLIENTE.SQL.Add(' where ( tb_cliente.cli_empresa > 0)');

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

  if (pSupervisor <> EmptyStr) then
    DMCliente.fdqryLISTA_CLIENTE.SQL.Add(' and (tb_cliente.cli_supervisor = ' + pSupervisor + ')');

  DMCliente.fdqryLISTA_CLIENTE.SQL.Add(' order by tb_cliente.cli_id desc ');
  DMCliente.fdqryLISTA_CLIENTE.Open();
end;

{Impressão dos Itens dos Recebimentos}
//procedure AbrirQueryImpressao(pDocumento: Integer);
//begin
//  {Abrir query de filtro dos Itens dos Documentos da Impressão}
//  BorderoRecebimento.AbrirQueryImpressaoItens(pDocumento);
//
//  {Abrir query de filtro de Documentos da Impressão}
//  DMcliente.fdqryImprimeItensComprasECF.Close;
//  DMBorderoRecebimento.fdqryImprimeComprasRecebimentos.ParamByName('cfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//  DMBorderoRecebimento.fdqryImprimeComprasRecebimentos.ParamByName('cfi_id').AsInteger := pDocumento;
//  DMBorderoRecebimento.fdqryImprimeComprasRecebimentos.Open;
//end;
//
//procedure AbrirQueryImpressaoItens(pDocumento: Integer);
//begin
//  {Abrir query de filtro de Itens Documentos da Impressão}
//  DMBorderoRecebimento.fdqryImprimeItensComprasRecebimentos.Close;
//  DMBorderoRecebimento.fdqryImprimeItensComprasRecebimentos.ParamByName('cfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//  DMBorderoRecebimento.fdqryImprimeItensComprasRecebimentos.ParamByName('cfi_id').AsInteger := pDocumento;
//  DMBorderoRecebimento.fdqryImprimeItensComprasRecebimentos.Open;
//end;

procedure AbrirQueryProdPrecoLicitacao(pAbertura : TParametro);
begin
  DmCliente.fdqryTB_PRECO_LICITACAO.Close;
  DmCliente.fdqryTB_PRECO_LICITACAO.ParamByName('prpl_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DmCliente.fdqryTB_PRECO_LICITACAO.ParamByName('prpl_cliente').AsInteger := pAbertura.pInteger01;
  DmCliente.fdqryTB_PRECO_LICITACAO.ParamByName('prpl_id').AsInteger := pAbertura.pInteger02;
  DmCliente.fdqryTB_PRECO_LICITACAO.Open;
end;

procedure AbrirQueryListaProdPrecoLicitacao(pCliente : integer);
begin
  DmCliente.fdqryLISTA_PRECO_LICITACAO.Close;
  DmCliente.fdqryLISTA_PRECO_LICITACAO.ParamByName('prpl_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DmCliente.fdqryLISTA_PRECO_LICITACAO.ParamByName('prpl_cliente').AsInteger := pCliente;
  DmCliente.fdqryLISTA_PRECO_LICITACAO.Open();
end;

procedure FecharQueryListaProdPrecoLicitacao;
begin
  DmCliente.fdqryLISTA_PRECO_LICITACAO.Close;
end;


procedure IniciarCadastroProdPrecoLicitacao(Acao: String; pAbertura: TParametro);
begin
  DmCliente.fdqryTB_PRECO_LICITACAO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryProdPrecoLicitacao(pAbertura);

    // 2 - Incluir o novo registro
    DmCliente.fdqryTB_PRECO_LICITACAO.Insert;

    // 3 - Buscar o ultimo sequencial
    DmCliente.fdqryTB_PRECO_LICITACAOPRPL_ID.AsInteger := UClassCliente.SequencialProdutoPrecoLicitacao(DmCliente.fdqryTB_PRECO_LICITACAOPRPL_CLIENTE.AsInteger, DmCliente.fdtrnsCliente);
    DmCliente.fdqryTB_PRECO_LICITACAOPRPL_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DmCliente.fdqryTB_PRECO_LICITACAOPRPL_CLIENTE.AsInteger := pAbertura.pInteger01;
    DmCliente.fdqryTB_PRECO_LICITACAOPRPL_DATA_INICIO.AsDateTime := UClassGlobal.getDate;
  end;
  if (Acao = 'A') or (Acao = 'B') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryProdPrecoLicitacao(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DmCliente.fdqryTB_PRECO_LICITACAO.Edit;

    // Copiar Query para Auditar
    QryProdPrecoLicitacaoAnterior := TFDQuery.Create(nil);
    QryProdPrecoLicitacaoAnterior.Connection := DMBase.fdconBase;
    QryProdPrecoLicitacaoAnterior.Transaction := DmCliente.fdtrnsCliente;
    QryProdPrecoLicitacaoAnterior.Close;
    QryProdPrecoLicitacaoAnterior.SQL.Clear;
    QryProdPrecoLicitacaoAnterior.SQL.Text := DmCliente.fdqryTB_PRECO_LICITACAO.SQL.Text;
    QryProdPrecoLicitacaoAnterior.ParamByName('prpl_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryProdPrecoLicitacaoAnterior.ParamByName('prpl_cliente').AsInteger := pAbertura.pInteger01;
    QryProdPrecoLicitacaoAnterior.ParamByName('prpl_id').AsInteger  := pAbertura.pInteger02;
    QryProdPrecoLicitacaoAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryProdPrecoLicitacao(pAbertura);
  end;
end;

procedure FinalizarCadastroProdPrecoLicitacao(Botao, Acao: string);
var
  vPreco : string;
begin
  vPreco := 'SEQ. :'  + DmCliente.fdqryTB_PRECO_LICITACAOPRPL_ID.AsString;
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') then
    begin
      if (DmCliente.fdqryTB_PRECO_LICITACAO.State in [dsInsert, dsEdit]) then
        DmCliente.fdqryTB_PRECO_LICITACAO.Post;
    end
    else
    if (Acao = 'A') or (Acao = 'V') then
    begin
      if (DmCliente.fdqryTB_PRECO_LICITACAO.State in [dsInsert, dsEdit]) then
        DmCliente.fdqryTB_PRECO_LICITACAO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      if (DmCliente.fdqryTB_PRECO_LICITACAO.Active) then
        DmCliente.fdqryTB_PRECO_LICITACAO.Delete;
    end;
    if (Acao <> 'V') then
    begin
      QryProdPrecoLicitacaoNovo := DmCliente.fdqryTB_PRECO_LICITACAO;
      UClassAuditoria.AuditarQuery('TB_CLIENTE', 'PRECO LICITACAO', DmCliente.fdqryTB_PRECO_LICITACAOPRPL_CLIENTE.AsString, vPreco, Acao, getNow, QryProdPrecoLicitacaoAnterior, QryProdPrecoLicitacaoNovo, DmCliente.fdtrnsCliente, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DmCliente.fdqryTB_PRECO_LICITACAO.State in [dsEdit, dsInsert]) then
      DmCliente.fdqryTB_PRECO_LICITACAO.Cancel;
  end;
  DmCliente.fdqryTB_PRECO_LICITACAO.Close;
end;

function SequencialProdutoPrecoLicitacao(pCliente: integer; pTransacao: TFDTransaction): Integer;
var
  Query: TFDQuery;
  proximo_id: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_prod_preco_licitacao.prpl_id), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_prod_preco_licitacao                                            ');
    Query.SQL.Add('where                                                                   ');
    Query.SQL.Add('  (tb_prod_preco_licitacao.prpl_empresa = :prpl_empresa)                ');
    //Query.SQL.Add('  (tb_prod_preco_licitacao.prpl_cliente = :prpl_cliente)                ');
    Query.ParamByName('prpl_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    //Query.ParamByName('prpl_cliente').AsInteger := pCliente;
    Query.Open;
    proximo_id := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

function RetornarDadosProdPrecoLicitacao(pCliente, pProduto, pTipoServico: integer; pData: TDate): TProdPrecoLicitacao;
var
  Query: TFDQuery;
  vProdPrecoLicitacao: TProdPrecoLicitacao;
begin
  vProdPrecoLicitacao := TProdPrecoLicitacao.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DmCliente.fdtrnsCliente;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select first 1                                              ');
    Query.SQL.Add('     tb_prod_preco_licitacao.prpl_empresa,                   ');
    Query.SQL.Add('     tb_prod_preco_licitacao.prpl_id,                        ');
    Query.SQL.Add('     tb_prod_preco_licitacao.prpl_produto,                   ');
    Query.SQL.Add('     tb_prod_preco_licitacao.prpl_cliente,                   ');
    Query.SQL.Add('     tb_prod_preco_licitacao.prpl_preco_venda,               ');
    Query.SQL.Add('     tb_prod_preco_licitacao.prpl_data_inicio,               ');
    Query.SQL.Add('     tb_prod_preco_licitacao.prpl_data_termino,              ');
    Query.SQL.Add('     tb_prod_preco_licitacao.prpl_tipo_servico               ');
    Query.SQL.Add(' from tb_prod_preco_licitacao                                ');
    Query.SQL.Add('where                                                        ');
    Query.SQL.Add('   (                                                         ');
    Query.SQL.Add('      (tb_prod_preco_licitacao.prpl_empresa = :prpl_empresa) ');
    Query.SQL.Add('  and (tb_prod_preco_licitacao.prpl_cliente = :prpl_cliente) ');
    Query.SQL.Add('  and (tb_prod_preco_licitacao.prpl_produto = :prpl_produto) ');
    if (pTipoServico > 0) then
      Query.SQL.Add('  and (tb_prod_preco_licitacao.prpl_tipo_servico = :prpl_tipo_servico) ')
    else
      Query.SQL.Add('  and (tb_prod_preco_licitacao.prpl_tipo_servico is null) ');

    Query.SQL.Add('  and (:data between tb_prod_preco_licitacao.prpl_data_inicio and tb_prod_preco_licitacao.prpl_data_termino) ');
    Query.SQL.Add('   )                                                         ');

    Query.ParamByName('prpl_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prpl_cliente').AsInteger := pCliente;
    Query.ParamByName('prpl_produto').AsInteger := pProduto;
    Query.ParamByName('data').AsDate            := pData;
    if (pTipoServico > 0) then
      Query.ParamByName('prpl_tipo_servico').AsInteger := pTipoServico;
    Query.ParamByName('data').AsDate := pData;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vProdPrecoLicitacao.PrplId          := Query.FieldByName('prpl_id').AsInteger;
      vProdPrecoLicitacao.PrplProduto     := Query.FieldByName('prpl_produto').AsInteger;
      vProdPrecoLicitacao.PrplCliente     := Query.FieldByName('prpl_cliente').AsInteger;
      vProdPrecoLicitacao.PrplPrecoVenda  := Query.FieldByName('prpl_preco_venda').AsCurrency;
      vProdPrecoLicitacao.PrplDataInicio  := Query.FieldByName('prpl_data_inicio').AsDateTime;
      vProdPrecoLicitacao.PrplDataTermino := Query.FieldByName('prpl_data_termino').AsDateTime;
      vProdPrecoLicitacao.PrplTipoServico := Query.FieldByName('prpl_tipo_servico').AsInteger;
    end
    else
      vProdPrecoLicitacao.PrplId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vProdPrecoLicitacao;
end;

procedure AbrirQueryListaPecas(pCliente: integer);
begin
end;

// Alterar Varios
procedure AbrirQueryAlterarVarios(pStatus, pCidade, pGrupo, pRegiao, pTabela, pVendedor: string);
var
  SqlPadrao: String;
begin
  DMCliente.fdqryLISTA_CLIENTE_ALTERAR.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMCliente.fdqryLISTA_CLIENTE_ALTERAR);
  DMCliente.fdqryLISTA_CLIENTE_ALTERAR.SQL.Clear;
  DMCliente.fdqryLISTA_CLIENTE_ALTERAR.SQL.Add(SqlPadrao);
  DMCliente.fdqryLISTA_CLIENTE_ALTERAR.SQL.Add(' where (tb_cliente.cli_empresa > 0 )');

  if (pStatus <> EmptyStr) then
    DMCliente.fdqryLISTA_CLIENTE_ALTERAR.SQL.Add(' and (tb_cliente.cli_status = ' + QuotedStr(pStatus) + ' )');

  if (pCidade <> EmptyStr) then
    DMCliente.fdqryLISTA_CLIENTE_ALTERAR.SQL.Add(' and (tb_cliente.cli_cidade = ' + pCidade + ' )');

  if (pGrupo <> EmptyStr) then
    DMCliente.fdqryLISTA_CLIENTE_ALTERAR.SQL.Add(' and (tb_cliente.cli_grupo = ' + pGrupo + ' )');

  if (pRegiao <> EmptyStr) then
    DMCliente.fdqryLISTA_CLIENTE_ALTERAR.SQL.Add(' and (tb_cliente.cli_regiao = ' + pRegiao + ' )');

  if (pTabela <> EmptyStr) then
    DMCliente.fdqryLISTA_CLIENTE_ALTERAR.SQL.Add(' and (tb_cliente.cli_tabela_preco = ' + pTabela + ' )');

  if (pVendedor <> EmptyStr) then
    DMCliente.fdqryLISTA_CLIENTE_ALTERAR.SQL.Add(' and (tb_cliente.cli_vendedor = ' + pVendedor + ' )');

  DMCliente.fdqryLISTA_CLIENTE_ALTERAR.SQL.Add(' order by tb_cliente.cli_rsocial_nome ');

  //raise Exception.Create(DMCliente.fdqryLISTA_CLIENTE_ALTERAR.SQL.Text);

  DMCliente.fdqryLISTA_CLIENTE_ALTERAR.Open();
end;

procedure AlterarSelecaoClientes(pValor: string);
var
  registro: TBookmark;
begin
  if not(DMCliente.fdqryLISTA_CLIENTE_ALTERAR.Active) then
    Exit;
  registro := DMCliente.fdqryLISTA_CLIENTE_ALTERAR.GetBookmark;
  DMCliente.fdqryLISTA_CLIENTE_ALTERAR.DisableControls;
  try
    DMCliente.fdqryLISTA_CLIENTE_ALTERAR.First;
    while not(DMCliente.fdqryLISTA_CLIENTE_ALTERAR.Eof) do
    begin
      if (DMCliente.fdqryLISTA_CLIENTE_ALTERARCLI_SELECIONADO.AsString <> pValor) then
      begin
        DMCliente.fdqryLISTA_CLIENTE_ALTERAR.Edit;
        DMCliente.fdqryLISTA_CLIENTE_ALTERARCLI_SELECIONADO.AsString := pValor;
        DMCliente.fdqryLISTA_CLIENTE_ALTERAR.Post;
      end;
      DMCliente.fdqryLISTA_CLIENTE_ALTERAR.Next;
    end;
  finally
    if (registro <> nil) and (DMCliente.fdqryLISTA_CLIENTE_ALTERAR.RecordCount > 0) then
    begin
      DMCliente.fdqryLISTA_CLIENTE_ALTERAR.GotoBookmark(registro);
      DMCliente.fdqryLISTA_CLIENTE_ALTERAR.FreeBookmark(registro);
    end;
    DMCliente.fdqryLISTA_CLIENTE_ALTERAR.Refresh;
    DMCliente.fdqryLISTA_CLIENTE_ALTERAR.EnableControls;
  end;
end;

function AlterarClientesSelecionados(): Integer;
var
  registro: TBookmark;
  vParametro: TParametro;
  vHint: THintWindow;
  vNumeroAlterados: Integer;
  procedure PreencherCamposAlterados();
  begin
    // Status
    if (DMCliente.fdmtbCLIENTE_ALTERARCLI_STATUS.AsString <> EmptyStr) then
      DMCliente.fdqryTB_CLIENTECLI_STATUS.AsString := DMCliente.fdmtbCLIENTE_ALTERARCLI_STATUS.AsString;
    // Regiao
    if (DMCliente.fdmtbCLIENTE_ALTERARCLI_REGIAO.AsString <> EmptyStr) then
      DMCliente.fdqryTB_CLIENTECLI_REGIAO.AsString := DMCliente.fdmtbCLIENTE_ALTERARCLI_REGIAO.AsString;
    // Grupo
    if (DMCliente.fdmtbCLIENTE_ALTERARCLI_GRUPO.AsString <> EmptyStr) then
      DMCliente.fdqryTB_CLIENTECLI_GRUPO.AsString := DMCliente.fdmtbCLIENTE_ALTERARCLI_GRUPO.AsString;
    // Cidade
    if (DMCliente.fdmtbCLIENTE_ALTERARCLI_CIDADE.AsString <> EmptyStr) then
      DMCliente.fdqryTB_CLIENTECLI_CIDADE.AsString := DMCliente.fdmtbCLIENTE_ALTERARCLI_CIDADE.AsString;
    // Limite de Crédito
    if (DMCliente.fdmtbCLIENTE_ALTERARCLI_LIMITE_CREDITO.AsString <> EmptyStr) then
      DMCliente.fdqryTB_CLIENTECLI_LIMITE_CREDITO.AsString := DMCliente.fdmtbCLIENTE_ALTERARCLI_LIMITE_CREDITO.AsString;
    // Prazo PDV
    if (DMCliente.fdmtbCLIENTE_ALTERARCLI_INTERVALO.AsString <> EmptyStr) then
      DMCliente.fdqryTB_CLIENTECLI_INTERVALO.AsString := DMCliente.fdmtbCLIENTE_ALTERARCLI_INTERVALO.AsString;
    // Tabela de Preço
    if (DMCliente.fdmtbCLIENTE_ALTERARCLI_TABELA_PRECO.AsString <> EmptyStr) then
      DMCliente.fdqryTB_CLIENTECLI_TABELA_PRECO.AsString := DMCliente.fdmtbCLIENTE_ALTERARCLI_TABELA_PRECO.AsString;
    // Vendedor
    if (DMCliente.fdmtbCLIENTE_ALTERARCLI_VENDEDOR.AsString <> EmptyStr) then
      DMCliente.fdqryTB_CLIENTECLI_VENDEDOR.AsString := DMCliente.fdmtbCLIENTE_ALTERARCLI_VENDEDOR.AsString;
    // Permitir Desconto
    if (DMCliente.fdmtbCLIENTE_ALTERARCLI_PERMITE_DESCONTO.AsString <> EmptyStr) then
      DMCliente.fdqryTB_CLIENTECLI_PERMITE_DESCONTO.AsString := DMCliente.fdmtbCLIENTE_ALTERARCLI_PERMITE_DESCONTO.AsString;
    // Forma Pgto Loja
    if (DMCliente.fdmtbCLIENTE_ALTERARCLI_FORMA_PGTO.AsString <> EmptyStr) then
      DMCliente.fdqryTB_CLIENTECLI_FORMA_PGTO.AsString := DMCliente.fdmtbCLIENTE_ALTERARCLI_FORMA_PGTO.AsString;
    // Forma Pgto Tablet
    if (DMCliente.fdmtbCLIENTE_ALTERARCLI_FORMA_PAGTO_TABLET.AsString <> EmptyStr) then
      DMCliente.fdqryTB_CLIENTECLI_FORMA_PAGTO_TABLET.AsString := DMCliente.fdmtbCLIENTE_ALTERARCLI_FORMA_PAGTO_TABLET.AsString;
    // Alterar Forma Pgto
    if (DMCliente.fdmtbCLIENTE_ALTERARCLI_ALTERAR_FORMA_PAGTO.AsString <> EmptyStr) then
      DMCliente.fdqryTB_CLIENTECLI_ALTERAR_FORMA_PAGTO.AsString := DMCliente.fdmtbCLIENTE_ALTERARCLI_ALTERAR_FORMA_PAGTO.AsString;
    // Regime Tributário
    if (DMCliente.fdmtbCLIENTE_ALTERARCLI_REGIME.AsString <> EmptyStr) then
      DMCliente.fdqryTB_CLIENTECLI_REGIME.AsString := DMCliente.fdmtbCLIENTE_ALTERARCLI_REGIME.AsString;
    // Ajustar
    if (DMCliente.fdmtbCLIENTE_ALTERARCLI_AJUSTAR.AsString <> EmptyStr) then
      DMCliente.fdqryTB_CLIENTECLI_AJUSTAR.AsString := DMCliente.fdmtbCLIENTE_ALTERARCLI_AJUSTAR.AsString;
    // Ajuste
    if (DMCliente.fdmtbCLIENTE_ALTERARCLI_AJUSTE.AsString <> EmptyStr) then
      DMCliente.fdqryTB_CLIENTECLI_AJUSTE.AsString := DMCliente.fdmtbCLIENTE_ALTERARCLI_AJUSTE.AsString;
    // Especial
    if (DMCliente.fdmtbCLIENTE_ALTERARCLI_ESPECIAL.AsString <> EmptyStr) then
      DMCliente.fdqryTB_CLIENTECLI_ESPECIAL.AsString := DMCliente.fdmtbCLIENTE_ALTERARCLI_ESPECIAL.AsString;
    // Desconto
    if (DMCliente.fdmtbCLIENTE_ALTERARCLI_ESP_PERCENTUAL_DESCONTO.AsString <> EmptyStr) then
      DMCliente.fdqryTB_CLIENTECLI_ESP_PERCENTUAL_DESCONTO.AsString := DMCliente.fdmtbCLIENTE_ALTERARCLI_ESP_PERCENTUAL_DESCONTO.AsString;
    // Bloqueado
    if (DMCliente.fdmtbCLIENTE_ALTERARCLI_BLOQUEADO.AsString <> EmptyStr) then
      DMCliente.fdqryTB_CLIENTECLI_BLOQUEADO.AsString := DMCliente.fdmtbCLIENTE_ALTERARCLI_BLOQUEADO.AsString;
  end;
begin
  if not(DMCliente.fdqryLISTA_CLIENTE_ALTERAR.Active) then
    Exit;
  registro := DMCliente.fdqryLISTA_CLIENTE_ALTERAR.GetBookmark;
  DMCliente.fdqryLISTA_CLIENTE_ALTERAR.DisableControls;
  try
    vNumeroAlterados := 0;
    DMCliente.fdqryLISTA_CLIENTE_ALTERAR.First;
    while not(DMCliente.fdqryLISTA_CLIENTE_ALTERAR.Eof) do
    begin
      if (DMCliente.fdqryLISTA_CLIENTE_ALTERARCLI_SELECIONADO.AsString = 'S') then
      begin
        vHint := TGlobal.GetInstance.MensagemAviso('Alterando Cliente: ' + DMCliente.fdqryLISTA_CLIENTE_ALTERARCLI_ID.AsString + ' - ' + DMCliente.fdqryLISTA_CLIENTE_ALTERARCLI_RSOCIAL_NOME.AsString, 0);
        try
          vNumeroAlterados := vNumeroAlterados + 1;
          vParametro.pInteger01 := DMCliente.fdqryLISTA_CLIENTE_ALTERARCLI_ID.AsInteger;
          UClassCliente.IniciarCadastro('A', vParametro);
          try
            PreencherCamposAlterados;
            UClassCliente.FinalizarCadastro('CON', 'A');
          except
            on E : Exception do
            begin
              UClassCliente.FinalizarCadastro('CAN', 'A');
              raise Exception.Create('Erro ao alterar Cliente: ' + DMCliente.fdqryLISTA_CLIENTE_ALTERARCLI_ID.AsString + ' - ' + DMCliente.fdqryLISTA_CLIENTE_ALTERARCLI_RSOCIAL_NOME.AsString + sLineBreak + E.Message);
            end;
          end;
        finally
          FreeAndNil(vHint);
        end;
      end;
      DMCliente.fdqryLISTA_CLIENTE_ALTERAR.Next;
    end;
    Result := vNumeroAlterados;
  finally
    if (registro <> nil) and (DMCliente.fdqryLISTA_CLIENTE_ALTERAR.RecordCount > 0) then
    begin
      DMCliente.fdqryLISTA_CLIENTE_ALTERAR.GotoBookmark(registro);
      DMCliente.fdqryLISTA_CLIENTE_ALTERAR.FreeBookmark(registro);
    end;
    DMCliente.fdqryLISTA_CLIENTE_ALTERAR.Refresh;
    DMCliente.fdqryLISTA_CLIENTE_ALTERAR.EnableControls;
  end;
end;

//Configuração da impressão
procedure AbrirQueryConf();
begin
  // Abrir Query para manutenção das configurações de impressão.
  DMCliente.fdqryCLIENTE_CONFIG.Close;
  DMCliente.fdqryCLIENTE_CONFIG.ParamByName('clic_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCliente.fdqryCLIENTE_CONFIG.Open;
end;

procedure IniciarCadastroConf();
begin
  // Abrir Query Configuração
  UClassCliente.AbrirQueryConf;
  // Se não encontrar registro inclui um registro de configuração
  if (DMCliente.fdqryCLIENTE_CONFIG.RecordCount = 0) then
  begin
    vAcaoConf := 'I';
    DMCliente.fdqryCLIENTE_CONFIG.Insert;
    DMCliente.fdqryCLIENTE_CONFIGCLIC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
  end
  else // Se encontrar coloca em edição
  begin
    DMCliente.fdqryCLIENTE_CONFIG.Edit;
    vAcaoConf := 'A';
    // Copiar Query para Auditar
    QryAnteriorConf := TFDQuery.Create(nil);
    QryAnteriorConf.Connection := DMBase.fdconBase;
    QryAnteriorConf.Transaction := DMCliente.fdtrnsCliente;
    QryAnteriorConf.Close;
    QryAnteriorConf.SQL.Clear;
    QryAnteriorConf.SQL.Text := DMCliente.fdqryCLIENTE_CONFIG.SQL.Text;
    QryAnteriorConf.ParamByName('clic_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnteriorConf.Open;
  end;
end;

procedure FinalizarCadastroConf(Botao: string);
begin
  if (Botao = 'CON') then
  begin
    // Gravar Auditoria
    QryNovoConf := DMCliente.fdqryCLIENTE_CONFIG;
    UClassAuditoria.AuditarQuery('TB_CLIENTE_CONFIG', 'CLIENTE CONFIG', DMCliente.fdqryCLIENTE_CONFIGCLIC_EMPRESA.AsString, 'CONFIGURACAO CLIENTE', vAcaoConf, getNow, QryAnteriorConf, QryNovoConf, DMCliente.fdtrnsCliente, TGlobal.GetInstance.UsuId);
    // Gravar configuração
    if (DMCliente.fdqryCLIENTE_CONFIG.State in [dsEdit, dsInsert]) then
    DMCliente.fdqryCLIENTE_CONFIG.Post;
    // Comitar e fechar Transação
    if (DMCliente.fdtrnsCliente.Active) then
      DMCliente.fdtrnsCliente.Commit;
  end
  else
  if (Botao = 'CAN') then
  begin
    if (DMCliente.fdqryCLIENTE_CONFIG.State in [dsEdit]) then
      DMCliente.fdqryCLIENTE_CONFIG.Cancel;
    if (DMCliente.fdtrnsCliente.Active) then
      DMCliente.fdtrnsCliente.Rollback;
  end;
  DMCliente.fdqryCLIENTE_CONFIG.Close;
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure AbrirQueryRelPositivacaoCliente(pQuebra, pSituacao: String; pDataInicial, pDataFinal : TDate; pVendedor, pCidade, pGrupoCliente, pRegiao, pGrupoProduto, pMarcaProduto: integer);
begin
  DMCliente.fdqryREL_POSITIVACAO.Close;
  DMCliente.fdqryREL_POSITIVACAO.SQL.Clear;
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('select                                                                                                                                                                                                    ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('    tb_cliente.cli_id,                                                                                                                                                                                    ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('    tb_cliente.cli_rsocial_nome,                                                                                                                                                                          ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('    tb_cliente.cli_vendedor,                                                                                                                                                                              ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('    (select first 1                                                                                                                                                                                       ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('         tb_pedido_venda.pev_dt_faturamento                                                                                                                                                               ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('     from tb_pedido_venda                                                                                                                                                                                 ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('     where                                                                                                                                                                                                ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('        (                                                                                                                                                                                                 ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('           (tb_pedido_venda.pev_empresa = :empresa)                                                                                                                                                   ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('          and                                                                                                                                                                                             ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('           (tb_pedido_venda.pev_status = ''F'')                                                                                                                                                             ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('          and                                                                                                                                                                                             ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('           (tb_pedido_venda.pev_cliente = tb_cliente.cli_id)                                                                                                                                              ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('          and                                                                                                                                                                                             ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('           (tb_pedido_venda.pev_dt_faturamento between :DataInicial and :DataFinal)                                                                                                                       ');
  if (pVendedor > 0) then
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('     and (tb_pedido_venda.pev_vendedor = ' + IntToStr(pVendedor)+ ')                                                                                                                         ');
  if (pGrupoProduto > 0) or (pMarcaProduto > 0) then
  begin
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('          and                                                                                                                                                                                             ');
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('           (tb_pedido_venda.pev_id in(select                                                                                                                                                              ');
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                                            tb_pedido_venda_item.pevi_pedido_venda                                                                                                                        ');
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                                        from tb_pedido_venda_item                                                                                                                                         ');
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                                           inner join tb_produto on (tb_pedido_venda_item.pevi_empresa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id)              ');
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                                        where                                                                                                                                                             ');
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                                              (tb_pedido_venda_item.pevi_empresa = :empresa)                                                                                                              ');
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                                           and                                                                                                                                                            ');
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                                              (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda.pev_id)                                                                                           ');
    if (pGrupoProduto > 0) then
      DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                                           and (tb_produto.prd_grupo = ' + IntToStr(pGrupoProduto)+ ')                                                                                                                             ');
    if (pMarcaProduto > 0) then
      DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                                           and (tb_produto.prd_marca = ' + IntToStr(pMarcaProduto)+ ')                                                                                                                             ');
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                                       )                                                                                                                                                                  ');
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('           )                                                                                                                                                                                              ');
  end;
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('        )                                                                                                                                                                                                 ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('        order by tb_pedido_venda.pev_dt_faturamento desc                                                                                                                                                  ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('    ) as pev_ultimo_faturamento,                                                                                                                                                                          ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('    (select first 1                                                                                                                                                                                       ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('         (coalesce(tb_pedido_venda.pev_valor_total,0) - coalesce(tb_pedido_venda.pev_desp_acessoria,0))                                                                                                   ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('     from tb_pedido_venda                                                                                                                                                                                 ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('     where                                                                                                                                                                                                ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('        (                                                                                                                                                                                                 ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('           (tb_pedido_venda.pev_empresa = :empresa)                                                                                                                                                       ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('         and                                                                                                                                                                                              ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('           (tb_pedido_venda.pev_status = ''F'')                                                                                                                                                           ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('         and                                                                                                                                                                                              ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('           (tb_pedido_venda.pev_cliente = tb_cliente.cli_id)                                                                                                                                              ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('         and                                                                                                                                                                                              ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('           (tb_pedido_venda.pev_dt_faturamento between :DataInicial and :DataFinal)                                                                                                                       ');
  if (pVendedor > 0) then
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('     and (tb_pedido_venda.pev_vendedor = ' + IntToStr(pVendedor)+ ')                                                                                                                         ');
  if (pGrupoProduto > 0) or (pMarcaProduto > 0) then
  begin
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('          and                                                                                                                                                                                             ');
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('           (tb_pedido_venda.pev_id in(select                                                                                                                                                              ');
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                                            tb_pedido_venda_item.pevi_pedido_venda                                                                                                                        ');
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                                        from tb_pedido_venda_item                                                                                                                                         ');
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                                           inner join tb_produto on (tb_pedido_venda_item.pevi_empresa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id)              ');
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                                        where                                                                                                                                                             ');
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                                              (tb_pedido_venda_item.pevi_empresa = :empresa)                                                                                                              ');
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                                           and                                                                                                                                                            ');
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                                              (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda.pev_id)                                                                                           ');
    if (pGrupoProduto > 0) then
      DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                                           and (tb_produto.prd_grupo = ' + IntToStr(pGrupoProduto)+ ')                                                                                                                             ');
    if (pMarcaProduto > 0) then
      DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                                           and (tb_produto.prd_marca = ' + IntToStr(pMarcaProduto)+ ')                                                                                                                             ');
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                                       )                                                                                                                                                                  ');
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('           )                                                                                                                                                                                              ');
  end;
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('        )                                                                                                                                                                                                 ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('        order by tb_pedido_venda.pev_dt_faturamento desc                                                                                                                                                  ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('    ) as pev_total_ultimo_faturamento,                                                                                                                                                                    ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('    (select first 1                                                                                                                                                                                       ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('         (current_date - tb_pedido_venda.pev_dt_faturamento)                                                                                                                                              ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('     from tb_pedido_venda                                                                                                                                                                                 ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('     where                                                                                                                                                                                                ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('        (                                                                                                                                                                                                 ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('           (tb_pedido_venda.pev_empresa = :empresa)                                                                                                                                                   ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('         and                                                                                                                                                                                              ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('           (tb_pedido_venda.pev_cliente = tb_cliente.cli_id)                                                                                                                                              ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('         and                                                                                                                                                                                              ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('           (tb_pedido_venda.pev_dt_faturamento between :DataInicial and :DataFinal)                                                                                                                       ');
  if (pVendedor > 0) then
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('     and (tb_pedido_venda.pev_vendedor = ' + IntToStr(pVendedor)+ ')                                                                                                                         ');
  if (pGrupoProduto > 0) or (pMarcaProduto > 0) then
  begin
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('         and                                                                                                                                                                                              ');
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('           (tb_pedido_venda.pev_id in(select                                                                                                                                                              ');
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                                            tb_pedido_venda_item.pevi_pedido_venda                                                                                                                        ');
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                                        from tb_pedido_venda_item                                                                                                                                         ');
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                                           inner join tb_produto on (tb_pedido_venda_item.pevi_empresa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id)              ');
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                                        where                                                                                                                                                             ');
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                                              (tb_pedido_venda_item.pevi_empresa = :empresa)                                                                                                              ');
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                                           and                                                                                                                                                            ');
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                                              (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda.pev_id)                                                                                           ');

    if (pGrupoProduto > 0) then
      DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                                           and (tb_produto.prd_grupo = ' + IntToStr(pGrupoProduto)+ ')                                                                                                                             ');

    if (pMarcaProduto > 0) then
      DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                                           and (tb_produto.prd_marca = ' + IntToStr(pMarcaProduto)+ ')                                                                                                                             ');

    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                                       )                                                                                                                                                               ');
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('           )                                                                                                                                                                                            ');
  end;
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('        )                                                                                                                                                                                                 ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('        order by tb_pedido_venda.pev_dt_faturamento desc                                                                                                                                                  ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('    ) as pev_tempo,                                                                                                                                                                                       ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('    (select                                                                                                                                                                                               ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('         round(sum(coalesce(tb_pedido_venda_item.pevi_valor_total,0)), 2)                                                                                                                                 ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('   from tb_pedido_venda_item                                                                                                                                                                              ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('   inner join tb_produto on (tb_pedido_venda_item.pevi_empresa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id)                                                      ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('   inner join tb_pedido_venda on (tb_pedido_venda_item.pevi_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda.pev_id)                                  ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('   where                                                                                                                                                                                                  ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('      (                                                                                                                                                                                                   ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('          (tb_pedido_venda_item.pevi_empresa = :empresa)                                                                                                                                                  ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('       and                                                                                                                                                                                                ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('          (tb_pedido_venda.pev_cliente = tb_cliente.cli_id)                                                                                                                                              ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('        and                                                                                                                                                                                              ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('          (tb_pedido_venda.pev_dt_faturamento between :DataInicial and :DataFinal)                                                                                                                       ');

  if (pVendedor > 0) then
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('     and (tb_pedido_venda.pev_vendedor = ' + IntToStr(pVendedor)+ ')                                                                                                                         ');

  if (pGrupoProduto > 0) then
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('     and (tb_produto.prd_grupo = ' + IntToStr(pGrupoProduto)+ ')                                                                                                                             ');

  if (pMarcaProduto > 0) then
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('     and (tb_produto.prd_marca = ' + IntToStr(pMarcaProduto)+ ')                                                                                                                             ');

  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('       )                                                                                                                                                                                                  ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('    ) as pev_total_faturamento,                                                                                                                                                                           ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('    (select                                                                                                                                                                                               ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('            coalesce(count(ClientesAtivos.cli_id), 0)                                                                                                                                                     ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('        from tb_cliente as ClientesAtivos                                                                                                                                                                 ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('        where                                                                                                                                                                                             ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('           (                                                                                                                                                                                              ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('              (ClientesAtivos.cli_empresa = :empresa)                                                                                                                                                 ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('           and                                                                                                                                                                                            ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('              (ClientesAtivos.cli_status = ''A'')                                                                                                                                                           ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('           and                                                                                                                                                                                            ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('              (                                                                                                                                                                                           ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                 ((:pQuebra = ''C'') and (ClientesAtivos.cli_cidade = tb_cliente.cli_cidade))                                                                                                               ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('              or                                                                                                                                                                                          ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                 ((:pQuebra = ''V'') and (ClientesAtivos.cli_vendedor = tb_cliente.cli_vendedor))                                                                                                           ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('              or                                                                                                                                                                                          ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                 ((:pQuebra = ''R'') and (ClientesAtivos.cli_regiao = tb_cliente.cli_regiao))                                                                                                               ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('              )                                                                                                                                                                                           ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('           )                                                                                                                                                                                              ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('     ) as Clientes_Ativos,                                                                                                                                                                                ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('    (case :pQuebra when ''C'' then ''Cidade''                                                                                                                                                                 ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                   when ''R'' then ''Região''                                                                                                                                                                ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                   when ''V'' then ''Vendedor''                                                                                                                                                               ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('    end) as pev_quebra,                                                                                                                                                                                   ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('    (case :pQuebra when ''C'' then coalesce(tb_cidade.cid_nome, ''NAO INFORMADA'')                                                                                                                            ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                   when ''R'' then coalesce(tb_regiao.reg_descricao, ''NAO INFORMADA'')                                                                                                                       ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                   when ''V'' then coalesce(tb_vendedor.vdr_fantasia_apelido, ''NAO INFORMADO'')                                                                                                              ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('    end) as desc_quebra,                                                                                                                                                                                  ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('    (case :pQuebra when ''C'' then coalesce(tb_cidade.cid_id, 0)                                                                                                                                            ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                   when ''R'' then coalesce(tb_regiao.reg_id, 0)                                                                                                                                            ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                   when ''V'' then coalesce(tb_vendedor.vdr_id, 0)                                                                                                                                          ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('    end) as cod_quebra                                                                                                                                                                                    ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('from tb_cliente                                                                                                                                                                                           ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id)                                                                                                                                ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regiao.reg_id)                                                                                                                                ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('   left outer join tb_vendedor on (tb_cliente.cli_empresa = tb_vendedor.vdr_empresa) and (tb_cliente.cli_vendedor = tb_vendedor.vdr_id)                                                                   ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('where                                                                                                                                                                                                     ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('   (                                                                                                                                                                                                      ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('      (tb_cliente.cli_empresa = :empresa)                                                                                                                                                             ');

  if (pGrupoCliente > 0) then
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('         and (tb_cliente.cli_grupo = ' + IntToStr(pGrupoCliente)+ ')                                                                         ');

  if (pRegiao > 0) then
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('         and (tb_cliente.cli_regiao = ' + IntToStr(pRegiao) + ')                                                                             ');

  if (pCidade > 0) then
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('         and (tb_cliente.cli_cidade = ' + IntToStr(pCidade)+ ')                                                                              ');

  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('  and (coalesce((select                                                                                                                                                                                               ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('         sum(coalesce(tb_pedido_venda_item.pevi_valor_total,0))                                                                                                                                           ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('   from tb_pedido_venda_item                                                                                                                                                                              ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('   inner join tb_produto on (tb_pedido_venda_item.pevi_empresa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id)                                                      ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('   inner join tb_pedido_venda on (tb_pedido_venda_item.pevi_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda.pev_id)                                  ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('   where                                                                                                                                                                                                  ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('      (                                                                                                                                                                                                   ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('          (tb_pedido_venda_item.pevi_empresa = :empresa)                                                                                                                                                  ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('        and                                                                                                                                                                                              ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('           (tb_pedido_venda.pev_status = ''F'')                                                                                                                                                             ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('       and                                                                                                                                                                                                ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('          (tb_pedido_venda.pev_cliente = tb_cliente.cli_id)                                                                                                                                               ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('       and                                                                                                                                                                                               ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('          (tb_pedido_venda.pev_dt_faturamento between :DataInicial and :DataFinal)                                                                                                                        ');
  if (pVendedor > 0) then
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('   and (tb_pedido_venda.pev_vendedor = ' + IntToStr(pVendedor)+ ')                                                                                                                                      ');
  if (pGrupoProduto > 0) then
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('     and (tb_produto.prd_grupo = ' + IntToStr(pGrupoProduto)+ ')                                                                                                                                                                ');
  if (pMarcaProduto > 0) then
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('     and (tb_produto.prd_marca = ' + IntToStr(pMarcaProduto)+ ')                                                                                                                                                                ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('       )                                                                                                                                                                                                  ');

  if pSituacao = 'A' then   // A - ATENDIDOS
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('      ), 0) > 0 )                                                                                                                          ')
  else
  if pSituacao = 'N' then   // N - NÃO ATENDIDOS
  begin
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('      ), 0) <= 0)                                                                                                                          ');
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('   and (tb_cliente.cli_status = ''A'')                                                                                   ');
  end;

  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('   )                                                                                                                                                                                                      ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('order by desc_quebra                                                                                                                                                                                      ');

  DMCliente.fdqryREL_POSITIVACAO.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCliente.fdqryREL_POSITIVACAO.ParamByName('DataInicial').AsDate := pDataInicial;
  DMCliente.fdqryREL_POSITIVACAO.ParamByName('DataFinal').AsDate := pDataFinal;
  DMCliente.fdqryREL_POSITIVACAO.ParamByName('pQuebra').AsString := pQuebra;

//  raise Exception.Create(DMCliente.fdqryREL_POSITIVACAO.SQL.Text);

  DMCliente.fdqryREL_POSITIVACAO.Open();

end;

procedure FecharQueryRelPositivacaoCliente;
begin
  DMCliente.fdqryREL_POSITIVACAO.Close;
end;

procedure AbrirQueryRelPositivacaoSintetico(pQuebra, pSituacao: String; pDataInicial, pDataFinal : TDate; pVendedor, pCidade, pGrupoCliente, pRegiao, pGrupoProduto, pMarcaProduto: integer);
var
  SqlPadrao: String;
begin
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMCliente.fdqryREL_POSITIVACAO_SINTETICO);
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Clear;
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add(SqlPadrao);
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add(' where                                             ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('    (tb_pedido_venda.pev_empresa = :empresa)       ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('  and                                              ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('    (tb_pedido_venda.pev_status = ''F'')           ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('  and                                              ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('    (tb_pedido_venda.pev_dt_faturamento between :dt_inicial and :dt_final) ');

  if (pVendedor > 0) then
    DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('   and (tb_pedido_venda.pev_vendedor = ' + IntToStr(pVendedor)+ ')');

  if (pGrupoCliente > 0) then
    DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('   and (tb_cliente.cli_grupo = ' + IntToStr(pGrupoCliente)+ ')');

  if (pRegiao > 0) then
    DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('   and (tb_cliente.cli_regiao = ' + IntToStr(pRegiao) + ')');

  if (pCidade > 0) then
    DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('   and (tb_cliente.cli_cidade = ' + IntToStr(pCidade)+ ')');

  if (pGrupoProduto > 0) then
    DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('   and (tb_produto.prd_grupo = ' + IntToStr(pGrupoProduto)+ ')');

  if (pMarcaProduto > 0) then
    DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('   and (tb_produto.prd_marca = ' + IntToStr(pMarcaProduto)+ ')');

  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('    group by cod_quebra, desc_quebra, pev_quebra ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('    order by desc_quebra                         ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.ParamByName('empresa').AsInteger     := TGlobal.GetInstance.EmpId;
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.ParamByName('pQuebra').AsString      := pQuebra;
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.ParamByName('dt_inicial').AsDate := pDataInicial;
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.ParamByName('dt_final').AsDate   := pDataFinal;
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.Open();
end;

procedure FecharQueryPositivacaoSintetico();
begin
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.Close;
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

procedure AbrirQueryRelClienteProduto(pDataInicial, pDataFinal: TDate; pStatus, pCliente, pProduto, pFiltro, pSistema: string);
 var
  SqlPadrao: String;
begin
  DMCliente.fdqryREL_CLIENTE_PRODUTO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMCliente.fdqryREL_CLIENTE_PRODUTO);
  DMCliente.fdqryREL_CLIENTE_PRODUTO.SQL.Clear;
  DMCliente.fdqryREL_CLIENTE_PRODUTO.SQL.Add(SqlPadrao);
  DMCliente.fdqryREL_CLIENTE_PRODUTO.SQL.Add(' where                                                          ');
  DMCliente.fdqryREL_CLIENTE_PRODUTO.SQL.Add('    (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)         ');

  if (pStatus <> 'T') then
  begin
    DMCliente.fdqryREL_CLIENTE_PRODUTO.SQL.Add('  and                                                         ');
    DMCliente.fdqryREL_CLIENTE_PRODUTO.SQL.Add('    (tb_pedido_venda.pev_status = ' + QuotedStr(pStatus) + ') ');
  end;

  if (pFiltro = 'F') then
  begin
    DMCliente.fdqryREL_CLIENTE_PRODUTO.SQL.Add('  and                                              ');
    DMCliente.fdqryREL_CLIENTE_PRODUTO.SQL.Add('    (tb_pedido_venda.pev_dt_faturamento between :datainicial and :datafinal) ');
  end
  else
  begin
    DMCliente.fdqryREL_CLIENTE_PRODUTO.SQL.Add('  and                                              ');
    DMCliente.fdqryREL_CLIENTE_PRODUTO.SQL.Add('    (tb_pedido_venda.pev_dt_emissao between :datainicial and :datafinal) ');
  end;

  if (pCliente <> EmptyStr) then
  begin
    DMCliente.fdqryREL_CLIENTE_PRODUTO.SQL.Add('   and (tb_pedido_venda.pev_cliente = ' + QuotedStr(pCliente) + ')');
  end;

  if (pProduto <> EmptyStr) then
  begin
    DMCliente.fdqryREL_CLIENTE_PRODUTO.SQL.Add('   and (tb_pedido_venda_item.pevi_produto = ' + QuotedStr(pProduto) + ')');
  end;


  DMCliente.fdqryREL_CLIENTE_PRODUTO.SQL.Add(' group by tb_pedido_venda_item.pevi_produto, ');
  DMCliente.fdqryREL_CLIENTE_PRODUTO.SQL.Add('          tb_produto.prd_descricao,          ');
  DMCliente.fdqryREL_CLIENTE_PRODUTO.SQL.Add('          tb_pedido_venda.pev_cliente,       ');
  DMCliente.fdqryREL_CLIENTE_PRODUTO.SQL.Add('          tb_cliente.cli_rsocial_nome,       ');
  DMCliente.fdqryREL_CLIENTE_PRODUTO.SQL.Add('          tb_cliente.cli_telefone            ');

  DMCliente.fdqryREL_CLIENTE_PRODUTO.SQL.Add(' order by tb_produto.prd_descricao,          ');
  DMCliente.fdqryREL_CLIENTE_PRODUTO.SQL.Add('          tb_cliente.cli_rsocial_nome        ');

  DMCliente.fdqryREL_CLIENTE_PRODUTO.ParamByName('pevi_empresa').AsInteger     := TGlobal.GetInstance.EmpId;
  DMCliente.fdqryREL_CLIENTE_PRODUTO.ParamByName('datainicial').AsDate := pDataInicial;
  DMCliente.fdqryREL_CLIENTE_PRODUTO.ParamByName('datafinal').AsDate   := pDataFinal;
  DMCliente.fdqryREL_CLIENTE_PRODUTO.Open();
end;


procedure AbrirQueryLimite(pAbertura : TParametro);
begin
  DmCliente.fdqryTB_CLIENTE_LIMITE.Close;
  DmCliente.fdqryTB_CLIENTE_LIMITE.ParamByName('clil_cliente').AsInteger := pAbertura.pInteger01;
  DmCliente.fdqryTB_CLIENTE_LIMITE.ParamByName('clil_empresa').AsInteger := pAbertura.pInteger02;
  DmCliente.fdqryTB_CLIENTE_LIMITE.Open;
end;

procedure AbrirListaLimite(pCliente : integer);
begin
  DmCliente.fdqryLISTA_CLIENTE_LIMITE.Close;
  DmCliente.fdqryLISTA_CLIENTE_LIMITE.ParamByName('clil_cliente').AsInteger := pCliente;
  DmCliente.fdqryLISTA_CLIENTE_LIMITE.Open();
end;

procedure IniciarCadastroLimite(Acao: String; pAbertura: TParametro);
begin
  DmCliente.fdqryTB_CLIENTE_LIMITE.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryLimite(pAbertura);

    // 2 - Incluir o novo registro
    DmCliente.fdqryTB_CLIENTE_LIMITE.Insert;

    // 3 - Buscar o ultimo sequencial
    DmCliente.fdqryTB_CLIENTE_LIMITECLIL_CLIENTE.AsInteger := pAbertura.pInteger01;
    DmCliente.fdqryTB_CLIENTE_LIMITECLIL_EMPRESA.AsInteger := pAbertura.pInteger02;
    DmCliente.fdqryTB_CLIENTE_LIMITECLIL_LIMITE_CREDITO.AsCurrency := 0;
  end;
  if (Acao = 'A') or (Acao = 'B') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryLimite(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DmCliente.fdqryTB_CLIENTE_LIMITE.Edit;

    // Copiar Query para Auditar
    QrylimiteAnterior := TFDQuery.Create(nil);
    QrylimiteAnterior.Connection := DMBase.fdconBase;
    QrylimiteAnterior.Transaction := DmCliente.fdtrnsCliente;
    QrylimiteAnterior.Close;
    QrylimiteAnterior.SQL.Clear;
    QrylimiteAnterior.SQL.Text := DmCliente.fdqryTB_CLIENTE_LIMITE.SQL.Text;
    QrylimiteAnterior.ParamByName('clil_cliente').AsInteger := pAbertura.pInteger01;
    QrylimiteAnterior.ParamByName('clil_empresa').AsInteger := pAbertura.pInteger02;
    QrylimiteAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryLimite(pAbertura);
  end;
end;

procedure FinalizarCadastroLimite(Botao, Acao: string);
var
  vPreco : string;
begin
  vPreco := 'EMP. :'  + DmCliente.fdqryTB_CLIENTE_LIMITECLIL_EMPRESA.AsString;
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') then
    begin
      if (DmCliente.fdqryTB_CLIENTE_LIMITE.State in [dsInsert, dsEdit]) then
        DmCliente.fdqryTB_CLIENTE_LIMITE.Post;
    end
    else
    if (Acao = 'A') or (Acao = 'V') then
    begin
      if (DmCliente.fdqryTB_CLIENTE_LIMITE.State in [dsInsert, dsEdit]) then
        DmCliente.fdqryTB_CLIENTE_LIMITE.Post;
    end
    else
    if (Acao = 'E') then
    begin
      if (DmCliente.fdqryTB_CLIENTE_LIMITE.Active) then
        DmCliente.fdqryTB_CLIENTE_LIMITE.Delete;
    end;
    if (Acao <> 'V') then
    begin
      QryLimiteNovo := DmCliente.fdqryTB_CLIENTE_LIMITE;
      UClassAuditoria.AuditarQuery('TB_CLIENTE', 'LIMITE CLIENTE', DmCliente.fdqryTB_CLIENTE_LIMITECLIL_CLIENTE.AsString, vPreco, Acao, getNow, QrylimiteAnterior, QrylimiteNovo, DmCliente.fdtrnsCliente, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DmCliente.fdqryTB_CLIENTE_LIMITE.State in [dsEdit, dsInsert]) then
      DmCliente.fdqryTB_CLIENTE_LIMITE.Cancel;
  end;
  DmCliente.fdqryTB_CLIENTE_LIMITE.Close;
end;

procedure AlterarLimiteClientesPorGrupo(pGrupo,pCliente: Integer);
var
  Query, QueryClientes: TFDQuery;
begin
  QueryClientes := TFDQuery.Create(nil);
  try
    QueryClientes.Connection := DMBase.fdconBase;
    QueryClientes.Transaction := DMCliente.fdtrnsCliente;
    QueryClientes.Close;
    QueryClientes.SQL.Clear;

    QueryClientes.SQL.Add('  select                                                 ');
    QueryClientes.SQL.Add('      tb_cliente_grupo_limite.clgl_limite_credito,       ');
    QueryClientes.SQL.Add('      tb_cliente_grupo_limite.clgl_empresa               ');
    QueryClientes.SQL.Add('  from tb_cliente_grupo_limite                           ');
    QueryClientes.SQL.Add('  where                                                  ');
    QueryClientes.SQL.Add('      (tb_cliente_grupo_limite.clgl_grupo = :clgl_grupo) ');
    QueryClientes.ParamByName('clgl_grupo').AsInteger           := pGrupo;
    QueryClientes.open;
    while not(QueryClientes.Eof) do
    begin
      Query := TFDQuery.Create(nil);
      try
        Query.Connection := DMBase.fdconBase;
        Query.Transaction := DMCliente.fdtrnsCliente;
        Query.Close;
        Query.SQL.Clear;

        Query.SQL.Add('  update or insert into TB_CLIENTE_LIMITE (CLIL_CLIENTE,                         ');
        Query.SQL.Add('                                           CLIL_EMPRESA,                         ');
        Query.SQL.Add('                                           CLIL_LIMITE_CREDITO)                  ');
        Query.SQL.Add('                                  values (:CLIL_CLIENTE,                         ');
        Query.SQL.Add('                                          :CLIL_EMPRESA,                         ');
        Query.SQL.Add('                                          :CLIL_LIMITE_CREDITO)                  ');
        Query.SQL.Add('   matching (CLIL_CLIENTE, CLIL_EMPRESA)                                         ');

        Query.ParamByName('CLIL_CLIENTE').AsInteger         :=  pCliente;
        Query.ParamByName('CLIL_EMPRESA').AsInteger         :=  QueryClientes.FieldByName('clgl_empresa').AsInteger ;
        Query.ParamByName('CLIL_LIMITE_CREDITO').AsCurrency :=  QueryClientes.FieldByName('clgl_limite_credito').AsCurrency;
        Query.ExecSQL;
      finally
        FreeAndNil(Query);
      end;
      QueryClientes.Next;
    end;
  finally
    FreeAndNil(QueryClientes);
  end;
end;

function IncluirClienteXML(pObjCliente: TCliente): Integer;
var
  Query: TFDQuery;
  vIdCliente: Integer;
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
    vIdCliente := TGlobal.GetInstance.proximoID('TB_CLIENTE');
    Query.ParamByName('cli_empresa').AsInteger         := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cli_id').AsInteger              := vIdCliente;
    Query.ParamByName('cli_tipo_pessoa').AsString      := pObjCliente.CliTipoPessoa;
    Query.ParamByName('cli_rsocial_nome').AsString     := pObjCliente.CliRSocialNome;
    Query.ParamByName('cli_fantasia_apelido').AsString := pObjCliente.CliFantasiaApelido;
    Query.ParamByName('cli_cnpj_cpf').AsString         := pObjCliente.CliCnpjCpf;
    Query.ParamByName('cli_ie_rg').AsString            := pObjCliente.CliIeRg;
    Query.ParamByName('cli_endereco').AsString         := pObjCliente.CliEndereco;
    Query.ParamByName('cli_complemento').AsString      := pObjCliente.CliComplemento;
    Query.ParamByName('cli_numero').AsString           := pObjCliente.CliNumero;
    Query.ParamByName('cli_bairro').AsString           := pObjCliente.CliBairro;
    if Assigned(pObjCliente.CliCidade) then
      Query.ParamByName('cli_cidade').AsInteger          := pObjCliente.CliCidade.CidId
    else
      Query.ParamByName('cli_cidade').clear;
    Query.ParamByName('cli_cep').AsString              := pObjCliente.CliCep;
    Query.ParamByName('cli_telefone').AsString         := pObjCliente.CliTelefone;
    Query.ParamByName('cli_dt_cadastro').AsDate        := pObjCliente.CliDtCadastro;
    Query.ParamByName('cli_status').AsString           := pObjCliente.CliStatus;
    Query.ExecSQL;
    if (DMCliente.fdtrnsCliente.Active) then
      DMCliente.fdtrnsCliente.Commit;
  finally
    REsult := vIdCliente;
    FreeAndNil(Query);
  end;
end;

end.
