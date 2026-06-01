unit UClassCliente;

interface

uses UClassGlobal, UDMCliente, DB, FireDAC.Comp.Client, UDMBase, UClassCidade, System.Classes,
     Controls, System.SysUtils, Vcl.Forms, ACBrPosPrinter, Vcl.Dialogs, System.StrUtils,
     System.Variants, cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
     cxGrid, Winapi.Windows;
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
    FCliSupervisor           : Integer;
    FCliRedespacho           : Integer;
    FCliTipoFreteRed         : Integer;
    FCliEndEntrega           : Integer;
    FCliEndCobranca          : Integer;
    FCliDiasCarencia         : Integer;
    FCliProfissao            : string;
    FCliTrabRazao            : string;
    FCliTrabComplemento      : string;
    FCliTrabEndereco         : string;
    FCliTrabNumero           : string;
    FCliTrabBairro           : string;
    FCliTrabCidade           : string;
    FCliTrabUf               : string;
    FCliTrabCep              : string;
    FCliTrabTelefone         : string;
    FCliVctoBoleto           : Integer;
    FCliPlanoContas          : Integer;
    FCliInscMunicipal        : string;

    FCliServProduto          : Integer;
    FCliServRespRtencao      : Integer;
    FCliServExigenciaISS     : Integer;
    FCliServNrProcesso       : string;
    FCliServAliqISS          : Currency;
    FCliServIssRetido        : string;
    FCliServAliqPis          : Currency;
    FCliServPisRetido        : string;
    FCliServAliqCofins       : Currency;
    FCliServCofinsRetido     : string;
    FCliServAliqCsll         : Currency;
    FCliServCsllRetido       : string;
    FCliServAliqIr           : Currency;
    FCliServIrRetido         : string;
    FCliServAliqInss         : Currency;
    FCliServInssRetido       : string;
    FCliIncentivadorCultural : string;
    FCliServBuscar           : string;
    FCliServAliqDeducao      : Currency;
    FCliNumeroConsignados    : Integer;
    FCliPisRet               : Currency;
    FCliCofinsRet            : Currency;
    FCliCSLLRet              : Currency;
    FCliIRRet                : Currency;
    FCliPrevRet              : Currency;
    FCliDescontarRetencaoTributos:  string;
    FCliIpiIntegraBCICMS     :  string;

  Published
    property CliId               : Integer  read FCliId                 write FCliId               ;
    property CliRSocialNome      : string   read FCliRSocialNome        write FCliRSocialNome      ;
    property CliTipoPessoa       : string   read FCliTipoPessoa         write FCliTipoPessoa       ;
    property CliFantasiaApelido  : string   read FCliFantasiaApelido    write FCliFantasiaApelido  ;
    property CliCnpjCpf          : string   read FCliCnpjCpf            write FCliCnpjCpf          ;
    property CliIeRg             : string   read FCliIeRg               write FCliIeRg             ;
    property CliInscMunicipal    : string   read FCliInscMunicipal      write FCliInscMunicipal    ;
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
    property CliMsgAlerta        : string  read FCliMsgAlerta           write FCliMsgAlerta       ;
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
    property CliSupervisor       : Integer  read FCliSupervisor         write FCliSupervisor        ;
    property CliRedespacho       : Integer  read FCliRedespacho         write FCliRedespacho        ;
    property CliTipoFreteRed     : Integer  read FCliTipoFreteRed       write FCliTipoFreteRed      ;
    property CliEndEntrega       : Integer  read FCliEndEntrega         write FCliEndEntrega        ;
    property CliEndCobranca      : Integer  read FCliEndCobranca        write FCliEndCobranca       ;
    property CliDiasCarencia     : Integer  read FCliDiasCarencia       write FCliDiasCarencia      ;
    property CliProfissao        : string   read FCliProfissao          write FCliProfissao;
    property CliVctoBoleto       : Integer  read FCliVctoBoleto        write FCliVctoBoleto        ;

    property CliTrabRazao        : string   read FCliTrabRazao          write FCliTrabRazao;
    property CliTrabComplemento  : string   read FCliTrabComplemento    write FCliTrabComplemento;
    property CliTrabEndereco     : string   read FCliTrabEndereco       write FCliTrabEndereco;
    property CliTrabNumero       : string   read FCliTrabNumero         write FCliTrabNumero;
    property CliTrabBairro       : string   read FCliTrabBairro         write FCliTrabBairro;
    property CliTrabCidade       : string   read FCliTrabCidade         write FCliTrabCidade;
    property CliTrabUf           : string   read FCliTrabUf             write FCliTrabUf;
    property CliTrabCep          : string   read FCliTrabCep            write FCliTrabCep;
    property CliTrabTelefone     : string   read FCliTrabTelefone       write FCliTrabTelefone;

    property CliPlanoContas     : Integer read FCliPlanoContas        write FCliPlanoContas      ;

    property CliServProduto               : Integer   read FCliServProduto                 write FCliServProduto      ;
    property CliServRespRetencao          : Integer   read FCliServRespRtencao             write FCliServRespRtencao      ;
    property CliServExigenciaISS          : Integer   read FCliServExigenciaISS            write FCliServExigenciaISS     ;
    property CliServNrProcesso            : string    read FCliServNrProcesso              write FCliServNrProcesso       ;
    property CliServAliqISS               : Currency  read FCliServAliqISS                 write FCliServAliqISS          ;
    property CliServIssRetido             : string    read FCliServIssRetido               write FCliServIssRetido        ;
    property CliServAliqPis               : Currency  read FCliServAliqPis                 write FCliServAliqPis          ;
    property CliServPisRetido             : string    read FCliServPisRetido               write FCliServPisRetido        ;
    property CliServAliqCofins            : Currency  read FCliServAliqCofins              write FCliServAliqCofins       ;
    property CliServCofinsRetido          : string    read FCliServCofinsRetido            write FCliServCofinsRetido     ;
    property CliServAliqCsll              : Currency  read FCliServAliqCsll                write FCliServAliqCsll         ;
    property CliServCsllRetido            : string    read FCliServCsllRetido              write FCliServCsllRetido       ;
    property CliServAliqIr                : Currency  read FCliServAliqIr                  write FCliServAliqIr           ;
    property CliServIrRetido              : string    read FCliServIrRetido                write FCliServIrRetido         ;
    property CliServAliqInss              : Currency  read FCliServAliqInss                write FCliServAliqInss         ;
    property CliServInssRetido            : string    read FCliServInssRetido              write FCliServInssRetido       ;
    property CliIncentivadorCultural      : string    read FCliIncentivadorCultural        write FCliIncentivadorCultural ;
    property CliServBuscar                : string    read FCliServBuscar                  write FCliServBuscar ;
    property CliServAliqDeducao           : Currency  read FCliServAliqDeducao             write FCliServAliqDeducao      ;
    property CliNumeroConsignados         : Integer   read FCliNumeroConsignados           write FCliNumeroConsignados     ;
    property CliPisRet                    : Currency  read FCliPisRet                      write FCliPisRet     ;
    property CliCofinsRet                 : Currency  read FCliCofinsRet                   write FCliCofinsRet  ;
    property CliCSLLRet                   : Currency  read FCliCSLLRet                     write FCliCSLLRet    ;
    property CliIRRet                     : Currency  read FCliIRRet                       write FCliIRRet      ;
    property CliPrevRet                   : Currency  read FCliPrevRet                     write FCliPrevRet    ;
    property CliDescontarRetencaoTributos :  string   read FCliDescontarRetencaoTributos   write FCliDescontarRetencaoTributos ;
    property CliIpiIntegraBCICMS          :  string   read FCliIpiIntegraBCICMS            write FCliIpiIntegraBCICMS ;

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
  procedure AbrirQueryPesquisa(pAcao: string = ''; pFiltro: String = '');
  procedure FecharQueryPesquisa();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(objCliente: TCliente; pValor: String);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function ExisteCNPJCPF(pCliente: Integer; pCNPJ: string): Boolean;
  function RetornarDadosCliente(pCliente: Integer; pCNPJCPF: String = ''; pTipo: string = ''; pConsumidor: Boolean = False): TCliente;
  function RetornaQueryPesquisa : TFDQuery;
  function IncluirCliente(pObjCliente: TCliente): Integer;

  // Permissões
  procedure AbrirQueryPermissaoUsuario();
  procedure FecharQueryPermissaoUsuario();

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
  function MensagemAlertaFinanceiro(pCliente: integer; pLimite: Currency = 0): TStringList;
  function TotalChequeInadiplente(pCliente: integer): Currency;
  function TotalRecebimentosVencidos(pCliente: integer): Currency;

  // Vendas
  procedure AbrirQueryProdutosVendidos(pCliente: Integer);

  //Update vendedor cliente
  procedure AtualizarVendedorClientes(pCidade, pVendedor: Integer);

  //Relatorio
  procedure FiltrarQueryRelatorio(pStatus, pEspecial, pOrdem, pFiltrar: String; pTempo, pVendedor, pCidade: integer);
  procedure FecharQueryRelatorio();
  procedure FiltrarQueryRelatorioClientePorCidade(pStatus, pCliente, pGrupo, pVendedor, pCidade, pOrdem: String; pDataInicial, pDataFinal: TDate);
  procedure FecharQueryRelatorioClientePorCidade();
  procedure AbrirQueryRelItensComprasCliente(pDataInicial, pDataFinal: TDate; pCliente: Integer; pTipo: string = 'R');
  procedure FecharQueryRelItensComprasCliente;
  procedure AbrirQueryRelPositivacaoCliente(pQuebra, pSituacao: String; pDataInicial, pDataFinal : TDate; pVendedor, pCidade, pGrupoCliente, pRegiao, pGrupoProduto, pMarcaProduto: integer);
  procedure FecharQueryRelPositivacaoCliente;
  procedure AbrirQueryRelPositivacaoSintetico(pQuebra, pSituacao: String; pDataInicial, pDataFinal : TDate; pVendedor, pCidade, pGrupoCliente, pRegiao, pGrupoProduto, pMarcaProduto: integer);
  procedure FecharQueryPositivacaoSintetico();
  function QtdeClientesAtivos(pQuebra: String; pCodigo, pVendedor: Integer): Integer; // Quebra: V - VENDEDOR, C - CIDADE, R - REGIAO

  // Exportar
  procedure ExportarCliente(pEmpresa: integer);
  procedure ExportarTodosClientes(pEmpresa: integer);
  procedure ExportarClienteEmpresasHeranca();
  procedure ExcluirClienteEmpresaHeranca();

  //Filtrar
  procedure FiltrarQueryCliente(pCodigo, pStatus, pTipoPessoa, pIeRg, pCnpjCpf, pCidade, pTabelaPreco, pVendedor: string);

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
  procedure AtualizarPrecoTabelaCliente(pCliente: Integer; pTipo: string; pValor: Currency);

  //Bordero recebimento
  procedure IncluirBorderoRecebimento();
  procedure IncluirBorderoRecebimentoItem();
  function SequencialBorderoRecebimentoItem(borderoRecebimento: Integer): Integer;
  procedure PreparaPosPrinter;

  procedure ImprimirRecebimentoCliente(pCliente: integer);
  procedure ImprimirRecebimentoClienteItens(pCliente : Integer);
  procedure ImprimirRecebimentoClienteFast(pCliente: integer; pRegistros: TCxGridDBTableView);
  procedure ImprimirRecebimentoClienteItensFast();
  function SelecionaItensComprasRecebimentos(pCliente: Integer; pRegistros: TCxGridDBTableView): Integer;
  procedure BuscaDadosRecebimento(pRecebimento: integer);

  //Financeiro
  procedure AbrirQueryBorderoRecebimento();
  procedure AbrirQueryImprimirRecebimento(pCliente: Integer; pFiltro: string);
  procedure MarcarRecebimentos(str: string);
  procedure AtualizarCobrarJurosCliente(pRecebimento: integer; pValor: string);

  function VerificarSelecao(pSituacao: String; pRegistros: TCxGridDBTableView; pItens: boolean = False): Boolean;
  procedure IncluirBorderoRecebimentoNovo(pRegistros: TCxGridDBTableView);

  function MontarFiltroIN(pRegistros: TcxGridDBTableView; const ACampo: string): string;



  var
    QryProdPrecoLicitacaoAnterior, QryProdPrecoLicitacaoNovo : TFDQuery;
    QryAnterior, QryNovo, QryAnteriorConf, QryNovoConf: TFDQuery;
    vAcaoConf, vDescRecebimento: string;
    vBorderoRecebimento: Integer;
    vHint: THintWindow;
    vImpRel: TStrings;
    mtSelecionados: TFDMemTable;

implementation

uses UClassAuditoria, UClassExportarCadastro, UClassEmpresa, UDMEmpresa,
   UClassCaixa, UDMBorderoRecebimento, UClassBorderoRecebimento, U_MigracaoPessoa, UClassPessoaUtils, UClassRecebimento, UManBorderoRecebimento;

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

procedure AbrirQueryPesquisa(pAcao: string = ''; pFiltro: String = '');
var
  SqlPadrao: String;
begin
  DMCliente.fdqryPESQUISA_CLIENTE.DisableControls;
  try
    DMCliente.fdqryPESQUISA_CLIENTE.Filter := '';
    DMCliente.fdqryPESQUISA_CLIENTE.Filtered := False;
    DMCliente.fdqryPESQUISA_CLIENTE.Close;

    if (pFiltro <> '') then
    begin
      SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMCliente.fdqryPESQUISA_CLIENTE);
      DMCliente.fdqryPESQUISA_CLIENTE.SQL.Clear;
      DMCliente.fdqryPESQUISA_CLIENTE.SQL.Add(SqlPadrao);
      DMCliente.fdqryPESQUISA_CLIENTE.SQL.Add(' where (' + pFiltro + ')');
    end;

    DMCliente.fdqryPESQUISA_CLIENTE.Open();

    if (pAcao = 'A') or (pAcao = 'I') then
    begin
      DMCliente.fdqryPESQUISA_CLIENTE.Filter := 'cli_status = ''A''';
      DMCliente.fdqryPESQUISA_CLIENTE.Filtered := True;
    end;
  finally
    DMCliente.fdqryPESQUISA_CLIENTE.EnableControls;
  end;
end;

procedure FecharQueryPesquisa;
begin
  DMCliente.fdqryPESQUISA_CLIENTE.Close;
end;

procedure FiltrarQuery(objCliente: TCliente; pValor: String);
var
  SqlPadrao: String;
begin
  DMCliente.fdqryLISTA_CLIENTE.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMCliente.fdqryLISTA_CLIENTE);
  DMCliente.fdqryLISTA_CLIENTE.SQL.Clear;
  DMCliente.fdqryLISTA_CLIENTE.SQL.Add(SqlPadrao);
  DMCliente.fdqryLISTA_CLIENTE.SQL.Add(' where (tb_cliente.cli_empresa = :cli_empresa)    ');

  if not(objCliente.CliStatus = EmptyStr) then
   DMCliente.fdqryLISTA_CLIENTE.SQL.Add(' and (UPPER(cli_status) = ' + QuotedStr(objCliente.CliStatus) + ')');

//  if (pValor <> EmptyStr) then
//    DMCliente.fdqryLISTA_CLIENTE.SQL.Add(' and (UPPER(cli_razao_social) like ' + QuotedStr(objCliente.CliStatus) + ')');

  DMCliente.fdqryLISTA_CLIENTE.SQL.Add(' order by tb_cliente.cli_id desc ');
  DMCliente.fdqryLISTA_CLIENTE.ParamByName('cli_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCliente.fdqryLISTA_CLIENTE.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // abro a configuração do bordero
  UClassBorderoRecebimento.AbrirQueryConf;
  // abro a configuração do cliente
  UClassCliente.AbrirQueryConf;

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
  vId, PesID: Integer;
begin
  vId := DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger;
  if (Botao = 'CON') then
  begin
    vClienteID := DMCliente.fdqryTB_CLIENTECLI_ID.AsString;
    vClienteNome := DMCliente.fdqryTB_CLIENTECLI_RSOCIAL_NOME.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') or (Acao = 'R') then
    begin
      if (DMCliente.fdqryTB_CLIENTE.State in [dsEdit, dsInsert]) then
      begin
        if (DMCliente.fdqryTB_CLIENTE.Modified) then
          DMCliente.fdqryTB_CLIENTECLI_EDITADO.AsString := 'S';
        // Gravar
        DMCliente.fdqryTB_CLIENTE.Post;
      end;

//      /// >>> AQUI (depois do Post e antes do Commit) <<<
//     if (Acao = 'I') or (Acao = 'A') then
//     begin
//       PesID := TPessoaUtils.GetOrCreatePessoaFromDataset(
//                 DMCliente.fdtrnsCliente.Connection,  // <- aqui (mesma conexão da transação do cliente)
//                 DMCliente.fdtrnsCliente,
//                 DMCliente.fdqryTB_CLIENTE,
//                 'CLI_',
//                 True, False, False, False
//               );
//
//        // grava no próprio dataset (pra refletir em tela e ir no commit)
//        DMCliente.fdqryTB_CLIENTE.Edit;
//        DMCliente.fdqryTB_CLIENTE.FieldByName('CLI_PES_ID').AsInteger := PesID;
//        DMCliente.fdqryTB_CLIENTE.Post;
//      end;

      // Exportar cliente para empresas que herdam dessa
      if (Acao = 'I') or (Acao = 'A') then
        UClassCliente.ExportarClienteEmpresasHeranca();
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Cliente das Empresas que herdam dessa
      UClassCliente.ExcluirClienteEmpresaHeranca();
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
  // Fechar Querys Financeiro
  DMCliente.fdqryLISTA_REC_ABERTO.Close;
  DMCliente.fdqryLISTA_REC_BAIXADO.Close;
  DMCliente.fdqryLISTA_CHEQUE_ABERTO.Close;
  DMCliente.fdqryLISTA_CHEQUE_BAIXADO.Close;
  DMCliente.fdqryPRODUTOS_VENDIDOS.Close;
  DMCliente.fdqryTB_CLIENTE.Close;
  DMCliente.fdqryLISTA_CONTATO.Close;
  DMCliente.fdqryLISTA_PRECO_LICITACAO.Close;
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

    pAbertura.pInteger01 := DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger;

    // 4 - Preecher os campos chave
    DMCliente.fdqryTB_CLIENTECLI_DT_CADASTRO.AsDateTime := getDate;
    DMCliente.fdqryTB_CLIENTECLI_STATUS.AsString := 'A';
    DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString := 'F';
    DMCliente.fdqryTB_CLIENTECLI_ESPECIAL.AsString := 'N';
    DMCliente.fdqryTB_CLIENTECLI_BLOQUEADO.AsString := 'N';
    DMCliente.fdqryTB_CLIENTECLI_AJUSTAR.AsString := 'S';
    DMCliente.fdqryTB_CLIENTECLI_ALTERAR_FORMA_PAGTO.AsString := 'S';
    DMCliente.fdqryTB_CLIENTECLI_LIMITE_CREDITO.AsFloat := 0;

    if (pAbertura.pString01 <> EmptyStr) then
    begin
      if Length(pAbertura.pString01) <= 10 then
        DMCliente.fdqryTB_CLIENTECLI_TELEFONE.AsString := pAbertura.pString01
      else
        DMCliente.fdqryTB_CLIENTECLI_CELULAR.AsString := pAbertura.pString01;
    end;
  end;
  if ((Acao = 'A') or (Acao = 'R')) then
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

function RetornarDadosCliente(pCliente: Integer; pCNPJCPF: String = ''; pTipo: string = ''; pConsumidor: Boolean = False): TCliente;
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
    Query.SQL.Add('    tb_cliente.cli_insc_municipal,                        ');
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
    Query.SQL.Add('    tb_cliente.cli_mensagem_alerta,                       ');
    Query.SQL.Add('    tb_cliente.cli_dt_cadastro,                           ');
    Query.SQL.Add('    tb_cliente.cli_dt_nascimento,                         ');
    Query.SQL.Add('    tb_cliente.cli_limite_credito,                        ');
    Query.SQL.Add('    tb_cliente.cli_comprador_autorizado_1,                ');
    Query.SQL.Add('    tb_cliente.cli_comprador_autorizado_2,                ');
    Query.SQL.Add('    tb_cliente.cli_tel_comp_autorizado_1,                 ');
    Query.SQL.Add('    tb_cliente.cli_tel_comp_autorizado_2,                 ');
    Query.SQL.Add('    tb_cliente.cli_trabalho_endereco,                     ');
    Query.SQL.Add('    tb_cliente.cli_trabalho_numero,                       ');
    Query.SQL.Add('    tb_cliente.cli_trabalho_complemento,                  ');
    Query.SQL.Add('    tb_cliente.cli_trabalho_bairro,                       ');
    Query.SQL.Add('    tb_cliente.cli_trabalho_cep,                          ');
    Query.SQL.Add('    tb_cliente.cli_trabalho_razao,                        ');
    Query.SQL.Add('    tb_cliente.cli_trabalho_telefone,                     ');
    Query.SQL.Add('    tb_cliente.cli_trabalho_cidade,                       ');
    Query.SQL.Add('    tb_cliente.cli_trabalho_uf,                           ');

    if ((pTipo <> 'NFCE') and (pTipo <> '65')) then
    begin
      if (pConsumidor = False) then
        Query.SQL.Add('    (select coalesce(valor_disponivel, 0) from sp_limite_disponivel(tb_cliente.cli_empresa, tb_cliente.cli_id, current_date))as limite_disponivel, ')
      else
        Query.SQL.Add('    (0) as limite_disponivel, ');
    end
    else
    begin
      Query.SQL.Add('    (0) as limite_disponivel, ');
    end;

    Query.SQL.Add('    coalesce(tb_cliente.cli_ajuste, -1) as cli_ajuste ,                                     ');
    Query.SQL.Add('    tb_cliente.cli_ajustar,                                                                 ');
    Query.SQL.Add('    tb_cliente.cli_endereco_cobranca,                                                       ');
    Query.SQL.Add('    tb_cliente.cli_endereco_entrega,                                                        ');
    Query.SQL.Add('    tb_cliente.cli_forma_pgto,                                                              ');
    Query.SQL.Add('    tb_cliente.cli_forma_pagto_tablet,                                                      ');
    Query.SQL.Add('    tb_cliente.cli_alterar_forma_pagto,                                                     ');
    Query.SQL.Add('    tb_cliente.cli_status,                                                                  ');
    Query.SQL.Add('    tb_cliente.cli_ajuste,                                                                  ');
    Query.SQL.Add('    tb_cliente.cli_esp_percentual_desconto,                                                 ');
    Query.SQL.Add('    tb_cliente.cli_especial,                                                                ');
    Query.SQL.Add('    tb_cliente.cli_tabela_preco,                                                            ');
    Query.SQL.Add('    tb_cliente.cli_supervisor,                                                              ');
    Query.SQL.Add('    tb_cliente.cli_redespacho,                                                              ');
    Query.SQL.Add('    tb_cliente.cli_tipo_frete_red,                                                          ');
    Query.SQL.Add('    tb_cliente.cli_vendedor,                                                                ');
    Query.SQL.Add('    tb_cliente.cli_regime,                                                                  ');
    Query.SQL.Add('    tb_cliente.cli_permite_desconto,                                                        ');
    Query.SQL.Add('    tb_cliente.cli_trabalho_endereco,                                                       ');
    Query.SQL.Add('    tb_cliente.cli_trabalho_numero,                                                         ');
    Query.SQL.Add('    tb_cliente.cli_trabalho_complemento,                                                    ');
    Query.SQL.Add('    tb_cliente.cli_trabalho_bairro,                                                         ');
    Query.SQL.Add('    tb_cliente.cli_trabalho_cep,                                                            ');
    Query.SQL.Add('    tb_cliente.cli_trabalho_razao,                                                          ');
    Query.SQL.Add('    tb_cliente.cli_trabalho_telefone,                                                       ');
    Query.SQL.Add('    tb_cliente.cli_trabalho_cidade,                                                         ');
    Query.SQL.Add('    tb_cliente.cli_trabalho_uf,                                                             ');
    Query.SQL.Add('    tb_cliente.cli_plano_contas,                                                            ');
    Query.SQL.Add('    coalesce(tb_cliente.cli_vcto_boleto, 0) as cli_vcto_boleto,                             ');
    Query.SQL.Add('    coalesce(tb_cliente.cli_valor_mensalidade, 0) as cli_valor_mensalidade,                 ');
    Query.SQL.Add('    coalesce(tb_cliente.cli_nr_parcelas, 0) as cli_nr_parcelas,                             ');
    Query.SQL.Add('    coalesce(tb_cliente.cli_intervalo, 0) as cli_intervalo,                                 ');
    Query.SQL.Add('    coalesce(tb_cliente.cli_preco_venda_custo, ''V'') as cli_preco_venda_custo,             ');
    Query.SQL.Add('    tb_cliente.cli_serv_produto,                                                            ');
    Query.SQL.Add('    tb_cliente.cli_serv_resp_retencao,                                                      ');
    Query.SQL.Add('    tb_cliente.cli_serv_exigencia_iss,                                                      ');
    Query.SQL.Add('    tb_cliente.cli_serv_nr_processo,                                                        ');
    Query.SQL.Add('    coalesce(tb_cliente.cli_serv_aliq_iss, 0) as cli_serv_aliq_iss,                         ');
    Query.SQL.Add('    tb_cliente.cli_serv_iss_retido,                                                         ');
    Query.SQL.Add('    coalesce(tb_cliente.cli_serv_aliq_pis, 0) as cli_serv_aliq_pis,                         ');
    Query.SQL.Add('    tb_cliente.cli_serv_pis_retido,                                                         ');
    Query.SQL.Add('    coalesce(tb_cliente.cli_serv_aliq_cofins, 0) as cli_serv_aliq_cofins,                   ');
    Query.SQL.Add('    tb_cliente.cli_serv_cofins_retido,                                                      ');
    Query.SQL.Add('    coalesce(tb_cliente.cli_serv_aliq_csll, 0) as cli_serv_aliq_csll,                       ');
    Query.SQL.Add('    tb_cliente.cli_serv_csll_retido,                                                        ');
    Query.SQL.Add('    coalesce(tb_cliente.cli_serv_aliq_ir, 0) as cli_serv_aliq_ir,                           ');
    Query.SQL.Add('    tb_cliente.cli_serv_ir_retido,                                                          ');
    Query.SQL.Add('    coalesce(tb_cliente.cli_serv_aliq_inss, 0) as cli_serv_aliq_inss,                       ');
    Query.SQL.Add('    tb_cliente.cli_serv_inss_retido,                                                        ');
    Query.SQL.Add('    tb_cliente.cli_incentivador_cultural,                                                   ');
    Query.SQL.Add('    tb_cliente.cli_serv_buscar,                                                             ');
    Query.SQL.Add('    coalesce(tb_cliente.cli_serv_aliq_deducao, 0) as cli_serv_aliq_deducao,                 ');
    Query.SQL.Add('    coalesce(tb_cliente.cli_pis_ret, 0) as cli_pis_ret,                                     ');
    Query.SQL.Add('    coalesce(tb_cliente.cli_cofins_ret, 0) as cli_cofins_ret,                               ');
    Query.SQL.Add('    coalesce(tb_cliente.cli_ir_ret, 0) as cli_ir_ret,                                       ');
    Query.SQL.Add('    coalesce(tb_cliente.cli_csll_ret, 0) as cli_csll_ret,                                   ');
    Query.SQL.Add('    coalesce(tb_cliente.cli_prev_ret, 0) as cli_prev_ret,                                   ');
    Query.SQL.Add('    tb_cliente.cli_ipi_integra_bc_icms,                                                     ');
    Query.SQL.Add('    tb_cliente.cli_descontar_retencao_tributos                                              ');
    Query.SQL.Add('from tb_cliente                                                                            ');
    Query.SQL.Add('where                                                                                      ');
    Query.SQL.Add('      (tb_cliente.cli_empresa = :cli_empresa)                                              ');

    if (pCliente > 0) then
      Query.SQL.Add('   and (tb_cliente.cli_id = :cli_id)                     ');

    if (pCNPJCPF <> EmptyStr) then
    begin
      Query.SQL.Add('   and (tb_cliente.cli_cnpj_cpf = :cli_cnpj_cpf)         ');
      Query.SQL.Add(' order by tb_cliente.cli_status                          ');
    end;

    Query.ParamByName('cli_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    if (pCliente > 0) then
      Query.ParamByName('cli_id').AsInteger := pCliente;
    if (pCNPJCPF <> EmptyStr) then
      Query.ParamByName('cli_cnpj_cpf').AsString := pCNPJCPF;

    //ery.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlclientenota.txt');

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
      vCliente.CliInscMunicipal    :=   Trim(Query.FieldByName('cli_insc_municipal').AsString);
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
      vCliente.CliSupervisor       :=   Query.FieldByName('cli_supervisor').AsInteger;
      vCliente.CliRedespacho       :=   Query.FieldByName('cli_redespacho').AsInteger;
      vCliente.CliTipoFreteRed     :=   Query.FieldByName('cli_tipo_frete_red').AsInteger;
      vCliente.CliTabelaPreco      :=   Query.FieldByName('cli_tabela_preco').AsInteger;
      vCliente.CliNrParcelas       :=   Query.FieldByName('cli_nr_parcelas').AsInteger;
      vCliente.CliIntervalo        :=   Query.FieldByName('cli_Intervalo').AsInteger;
      vCliente.CliRegime           :=   Query.FieldByName('cli_regime').AsString;
      vCliente.CliPermiteDesconto  :=   Query.FieldByName('cli_permite_desconto').AsString;
      vCliente.CliValorMensalidade :=   Query.FieldByName('cli_valor_mensalidade').AsCurrency;
      vCliente.CliPrecoVendaCusto  :=   Query.FieldByName('cli_preco_venda_custo').AsString;
      vCliente.CliEndEntrega       :=   Query.FieldByName('cli_endereco_entrega').AsInteger;
      vCliente.CliEndCobranca      :=   Query.FieldByName('cli_endereco_cobranca').AsInteger;
      vCliente.CliVctoBoleto       :=   Query.FieldByName('cli_vcto_boleto').AsInteger;

      vCliente.CliTrabEndereco     :=   Query.FieldByName('cli_trabalho_endereco').AsString;
      vCliente.CliTrabNumero       :=   Query.FieldByName('cli_trabalho_numero').AsString;
      vCliente.CliTrabComplemento  :=   Query.FieldByName('cli_trabalho_complemento').AsString;
      vCliente.CliTrabBairro       :=   Query.FieldByName('cli_trabalho_bairro').AsString;
      vCliente.CliTrabCep          :=   Query.FieldByName('cli_trabalho_cep').AsString;
      vCliente.CliTrabRazao        :=   Query.FieldByName('cli_trabalho_razao').AsString;
      vCliente.CliTrabTelefone     :=   Query.FieldByName('cli_trabalho_telefone').AsString;
      vCliente.CliTrabCidade       :=   Query.FieldByName('cli_trabalho_cidade').AsString;
      vCliente.CliTrabUf           :=   Query.FieldByName('cli_trabalho_uf').AsString;

      vCliente.CliPlanoContas      :=   Query.FieldByName('cli_plano_contas').AsInteger;

      vCliente.CliServProduto                :=   Query.FieldByName('cli_serv_produto').AsInteger;
      vCliente.CliServRespRetencao           :=   Query.FieldByName('cli_serv_resp_retencao').AsInteger;
      vCliente.CliServExigenciaISS           :=   Query.FieldByName('cli_serv_exigencia_iss').AsInteger;
      vCliente.CliServNrProcesso             :=   Query.FieldByName('cli_serv_nr_processo').AsString;
      vCliente.CliServAliqISS                :=   Query.FieldByName('cli_serv_aliq_iss').AsCurrency;
      vCliente.CliServIssRetido              :=   Query.FieldByName('cli_serv_iss_retido').AsString;
      vCliente.CliServAliqPis                :=   Query.FieldByName('cli_serv_aliq_pis').AsCurrency;
      vCliente.CliServPisRetido              :=   Query.FieldByName('cli_serv_pis_retido').AsString;
      vCliente.CliServAliqCofins             :=   Query.FieldByName('cli_serv_aliq_cofins').AsCurrency;
      vCliente.CliServCofinsRetido           :=   Query.FieldByName('cli_serv_cofins_retido').AsString;
      vCliente.CliServAliqCsll               :=   Query.FieldByName('cli_serv_aliq_csll').AsCurrency;
      vCliente.CliServCsllRetido             :=   Query.FieldByName('cli_serv_csll_retido').AsString;
      vCliente.CliServAliqIr                 :=   Query.FieldByName('cli_serv_aliq_ir').AsCurrency;
      vCliente.CliServIrRetido               :=   Query.FieldByName('cli_serv_ir_retido').AsString;
      vCliente.CliServAliqInss               :=   Query.FieldByName('cli_serv_aliq_inss').AsCurrency;
      vCliente.CliServInssRetido             :=   Query.FieldByName('cli_serv_inss_retido').AsString;
      vCliente.CliIncentivadorCultural       :=   Query.FieldByName('cli_incentivador_cultural').AsString;
      vCliente.CliServBuscar                 :=   Query.FieldByName('cli_serv_buscar').AsString;
      vCliente.CliServAliqDeducao            :=   Query.FieldByName('cli_serv_aliq_deducao').AsCurrency;
      vCliente.CliPisRet                     :=   Query.FieldByName('cli_pis_ret').AsCurrency;
      vCliente.CliCofinsRet                  :=   Query.FieldByName('cli_cofins_ret').AsCurrency;
      vCliente.CliCSLLRet                    :=   Query.FieldByName('cli_csll_ret').AsCurrency;
      vCliente.CliIRRet                      :=   Query.FieldByName('cli_ir_ret').AsCurrency;
      vCliente.CliPrevRet                    :=   Query.FieldByName('cli_prev_ret').AsCurrency;
      vCliente.CliDescontarRetencaoTributos  :=   Query.FieldByName('cli_descontar_retencao_tributos').AsString;
      vCliente.CliIpiIntegraBCICMS           :=   Query.FieldByName('cli_ipi_integra_bc_icms').AsString;
    end
    else
      vCliente.CliId := 0;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vCliente;
end;

function IncluirCliente(pObjCliente: TCliente): Integer;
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

// Contato
procedure AbrirQueryContato(pCliente: integer);
begin
  DMCliente.fdqryLISTA_CONTATO.Close;
  DMCliente.fdqryLISTA_CONTATO.ParamByName('con_empresa').AsInteger := TGlobal.GetInstance.EmpId;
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

function MensagemAlertaFinanceiro(pCliente: integer; pLimite: Currency = 0): TStringList;
var
  vMensagem: TStringList;
  Query: TFDQuery;
  vTotalChequeInadiplente, vTotalRecVencidos: Currency;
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

  if (pLimite < 0) then
    vMensagem.Add('LIMITE EXCEDIDO: ' + FormatCurr(',0.00', pLimite));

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
    Query.SQL.Add('       (tb_cheque_recebido.chr_empresa = :chr_empresa)                                             ');
    Query.SQL.Add('     and                                                                                           ');
    Query.SQL.Add('       ((tb_cheque_recebido.chr_situacao = ''C1'') or (tb_cheque_recebido.chr_situacao = ''C2'') ) ');
    Query.SQL.Add('     and                                                                                           ');
    Query.SQL.Add('       (tb_cheque_recebido.chr_cliente = :chr_cliente)                                             ');
    Query.SQL.Add(' group by tb_cheque_recebido.chr_cliente                                                           ');
    Query.ParamByName('chr_empresa').AsInteger         := TGlobal.GetInstance.EmpId;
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
    Query.SQL.Add('      (tb_recebimento.rec_empresa = :rec_empresa)                                                                                                       ' );
    Query.SQL.Add('   and                                                                                                                                                  ' );
    Query.SQL.Add('      ((tb_recebimento.rec_status = ''AB'') or (tb_recebimento.rec_status = ''PB'') or (tb_recebimento.rec_status = ''PC'') or (tb_recebimento.rec_status = ''BL'')) ' );
    Query.SQL.Add('   and                                                                                                                                                  ' );
    Query.SQL.Add('      (tb_recebimento.rec_cliente = :rec_cliente)                                                                                                       ' );
    Query.SQL.Add('   and                                                                                                                                                  ' );
    Query.SQL.Add('      (tb_recebimento.rec_tipo <> ''CR'')                                                                                                               ' );
    Query.SQL.Add('   and                                                                                                                                                  ' );
    Query.SQL.Add('      (tb_recebimento.rec_dt_vencimento < current_date)                                                                                                 ' );
    Query.SQL.Add('   order by  tb_recebimento.rec_dt_vencimento                                                                                                           ' );
    Query.ParamByName('rec_empresa').AsInteger         := TGlobal.GetInstance.EmpId;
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
  DMCliente.fdqryRel_Cliente.SQL.Add('   (coalesce(tb_cliente.cli_limite_credito, 0)) - (select coalesce(valor_disponivel, 0) from sp_limite_disponivel(tb_cliente.cli_empresa, tb_cliente.cli_id, current_date))as limite_utilizado,   ');
  DMCliente.fdqryRel_Cliente.SQL.Add('   (select first 1                                                                                                                                                                                ');
  DMCliente.fdqryRel_Cliente.SQL.Add('       (current_date - (select(DATA) from SP_PROXIMO_DIA_UTIL(tb_recebimento.rec_dt_vencimento)))                                                                                                 ');
  DMCliente.fdqryRel_Cliente.SQL.Add('       from tb_recebimento                                                                                                                                                                        ');
  DMCliente.fdqryRel_Cliente.SQL.Add('       where ((tb_recebimento.rec_empresa = :cli_empresa)                                                                                                                                         ');
  DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_recebimento.rec_cliente = tb_cliente.cli_id)                                                                                                                                      ');
  DMCliente.fdqryRel_Cliente.SQL.Add('       and  ((tb_recebimento.rec_status = ''AB'') or (tb_recebimento.rec_status = ''PB''))                                                                                                        ');
  DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_recebimento.rec_tipo = ''DP''))                                                                                                                                                   ');
  DMCliente.fdqryRel_Cliente.SQL.Add('       order by tb_recebimento.rec_dt_emissao) as rec_dias_atraso,                                                                                                                                ');
  DMCliente.fdqryRel_Cliente.SQL.Add('   (select                                                                                                                                                                                        ');
  DMCliente.fdqryRel_Cliente.SQL.Add('       sum((select coalesce(valor_aberto, 0) from sp_recebimento_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)))                                                        ');
  DMCliente.fdqryRel_Cliente.SQL.Add('       from tb_recebimento                                                                                                                                                                        ');
  DMCliente.fdqryRel_Cliente.SQL.Add('       where ((tb_recebimento.rec_empresa = :cli_empresa)                                                                                                                                         ');
  DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_recebimento.rec_cliente = tb_cliente.cli_id)                                                                                                                                      ');
  DMCliente.fdqryRel_Cliente.SQL.Add('       and  ((tb_recebimento.rec_status = ''AB'') or (tb_recebimento.rec_status = ''PB''))                                                                                                        ');
  DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_recebimento.rec_tipo = ''DP''))                                                                                                                                                   ');
  DMCliente.fdqryRel_Cliente.SQL.Add('       and  ((current_date - tb_recebimento.rec_dt_vencimento) > 0)) as rec_valor_vencido,                                                                                                        ');

  if (pFiltrar = 'P') then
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

  if (pFiltrar = 'V') then
  begin
    DMCliente.fdqryRel_Cliente.SQL.Add('   (select first 1                                                                                                            ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       tb_orcamento.orc_dt_emissao                                                                                            ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       from tb_orcamento                                                                                                      ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       where (tb_orcamento.orc_empresa = :cli_empresa)                                                                        ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_orcamento.orc_cliente = tb_cliente.cli_id)                                                                    ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_orcamento.orc_status <> ''C'')                                                                                ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       order by tb_orcamento.orc_dt_emissao desc) as cli_data_ultima_compra,                                                  ');
    DMCliente.fdqryRel_Cliente.SQL.Add('   (select first 1                                                                                                            ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       datediff(day, tb_orcamento.orc_dt_emissao, current_date)                                                               ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       from tb_orcamento                                                                                                      ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       where (tb_orcamento.orc_empresa = :cli_empresa)                                                                        ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_orcamento.orc_cliente = tb_cliente.cli_id)                                                                    ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_orcamento.orc_status <> ''C'')                                                                                ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       order by tb_orcamento.orc_dt_emissao desc) as cli_tempo,                                                               ');
    DMCliente.fdqryRel_Cliente.SQL.Add('   (select first 1                                                                                                            ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       tb_orcamento.orc_id                                                                                                    ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       from tb_orcamento                                                                                                      ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       where (tb_orcamento.orc_empresa = :cli_empresa)                                                                        ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_orcamento.orc_cliente = tb_cliente.cli_id)                                                                    ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_orcamento.orc_status <> ''C'')                                                                                ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       order by tb_orcamento.orc_dt_emissao desc, tb_orcamento.orc_id desc) as cli_id_ultima_compra,                          ');
    DMCliente.fdqryRel_Cliente.SQL.Add('   (select first 1                                                                                                            ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       tb_orcamento.orc_valor_total                                                                                           ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       from tb_orcamento                                                                                                      ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       where (tb_orcamento.orc_empresa = :cli_empresa)                                                                        ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_orcamento.orc_cliente = tb_cliente.cli_id)                                                                    ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_orcamento.orc_status <> ''C'')                                                                                ');
    DMCliente.fdqryRel_Cliente.SQL.Add('       order by tb_orcamento.orc_dt_emissao desc, tb_orcamento.orc_id desc) as cli_valor_ultima_compra                        ');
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
    if (pFiltrar = 'P') then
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
    if (pFiltrar = 'V') then
    begin
      DMCliente.fdqryRel_Cliente.SQL.Add('   and                                                                                      ');
      DMCliente.fdqryRel_Cliente.SQL.Add('   ((select first 1                                                                                                                                                                               ');
      DMCliente.fdqryRel_Cliente.SQL.Add('       datediff(day, tb_orcamento.orc_dt_emissao, current_date)                                                                                                                                ');
      DMCliente.fdqryRel_Cliente.SQL.Add('       from tb_orcamento                                                                                                                                                                           ');
      DMCliente.fdqryRel_Cliente.SQL.Add('       where (tb_orcamento.orc_empresa = :cli_empresa)                                                                                                                                         ');
      DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_orcamento.orc_cliente = tb_cliente.cli_id)                                                                                                                                     ');
      DMCliente.fdqryRel_Cliente.SQL.Add('       and  (tb_orcamento.orc_status <> ''C'')                                                                                                                                                 ');
      DMCliente.fdqryRel_Cliente.SQL.Add('       order by tb_orcamento.orc_dt_emissao desc) >= :cli_dias_tempo)                                                                                                                          ');
    end;
  end;

  DMCliente.fdqryRel_Cliente.SQL.Add('   )                                                                                          ');
  DMCliente.fdqryRel_Cliente.SQL.Add(' order by tb_cliente.cli_rsocial_nome ');

  DMCliente.fdqryRel_Cliente.ParamByName('cli_empresa').AsInteger         := TGlobal.GetInstance.EmpId;
  if (pTempo > 0) then
    DMCliente.fdqryRel_Cliente.ParamByName('cli_dias_tempo').AsInteger    := pTempo;

//  DMCliente.fdqryRel_Cliente.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlclienteresumo.txt');

  DMCliente.fdqryRel_Cliente.Open();
end;

procedure FecharQueryRelatorio();
begin
  DMCliente.fdqryRel_Cliente.Close;
  if (DMCliente.fdtrnsCliente.Active) then
    DMCliente.fdtrnsCliente.Commit;
end;

procedure FiltrarQueryRelatorioClientePorCidade(pStatus, pCliente, pGrupo, pVendedor, pCidade, pOrdem: String; pDataInicial, pDataFinal: TDate);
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

// Exportar
procedure ExportarCliente(pEmpresa: integer);
var
  i, j, vEmpresa: Integer;
begin
  DMCliente.fdqryEXPORTAR_CLIENTE.Close;
  DMCliente.fdqryEXPORTAR_CLIENTE.ParamByName('cli_empresa').AsInteger := pEmpresa;
  DMCliente.fdqryEXPORTAR_CLIENTE.ParamByName('cli_id').AsInteger := 0;
  DMCliente.fdqryEXPORTAR_CLIENTE.Open();

  vEmpresa := TGlobal.GetInstance.EmpId;
  TGlobal.GetInstance.EmpId := pEmpresa;
  try
    // Verificar se cliente já existe na empresa
    if (UClassCliente.ExisteCNPJCPF(0, DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.AsString)) then
      raise Exception.Create('Já existe cliente com esse CNPJ/CPF cadastrado na empresa informada');

    DMCliente.fdqryEXPORTAR_CLIENTE.Insert;
    for i := 0 to DMCliente.fdqryTB_CLIENTE.Fields.Count - 1 do
    begin // Varre Query antes das Alterações
      for j := 0 to DMCliente.fdqryEXPORTAR_CLIENTE.Fields.Count - 1 do
      begin
        if (DMCliente.fdqryTB_CLIENTE.Fields[i].FieldName = DMCliente.fdqryEXPORTAR_CLIENTE.Fields[j].FieldName) then
        begin
          if not(DMCliente.fdqryTB_CLIENTE.Fields[i].IsNull) then
            DMCliente.fdqryEXPORTAR_CLIENTE.Fields[j].Value := DMCliente.fdqryTB_CLIENTE.Fields[i].Value;
        end;
      end;
    end;
    DMCliente.fdqryEXPORTAR_CLIENTECLI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMCliente.fdqryEXPORTAR_CLIENTECLI_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_CLIENTE');

    DMCliente.fdqryEXPORTAR_CLIENTE.Post;
    UClassAuditoria.AuditarQuery('TB_CLIENTE', 'CLIENTES', DMCliente.fdqryEXPORTAR_CLIENTECLI_ID.AsString, DMCliente.fdqryEXPORTAR_CLIENTECLI_RSOCIAL_NOME.AsString, 'I', getNow, QryAnterior, QryNovo, DMCliente.fdtrnsCliente, TGlobal.GetInstance.UsuId);
  finally
    TGlobal.GetInstance.EmpId := vEmpresa;
  end;
end;


procedure ExportarTodosClientes(pEmpresa: integer);
var
  i, j, vEmpresa: Integer;
begin
  DMCliente.fdqryLISTAR_CLIENTES_EXPORTACAO.Close;
  DMCliente.fdqryLISTAR_CLIENTES_EXPORTACAO.ParamByName('cli_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCliente.fdqryLISTAR_CLIENTES_EXPORTACAO.Open();

  vEmpresa := TGlobal.GetInstance.EmpId;
  TGlobal.GetInstance.EmpId := pEmpresa;
  try
    DMCliente.fdqryLISTAR_CLIENTES_EXPORTACAO.First;
    while not(DMCliente.fdqryLISTAR_CLIENTES_EXPORTACAO.Eof) do
    begin
      if not(UClassCliente.ExisteCNPJCPF(0, DMCliente.fdqryLISTAR_CLIENTES_EXPORTACAOCLI_CNPJ_CPF.AsString)) then
      begin
        with DMCliente.fdqryEXPORTAR_CLIENTE do
        begin
          Close;
          ParamByName('cli_empresa').AsInteger := pEmpresa;
          ParamByName('cli_id').AsInteger := 0;
          Open();
        end;

        DMCliente.fdqryEXPORTAR_CLIENTE.Insert;
        for i := 0 to DMCliente.fdqryLISTAR_CLIENTES_EXPORTACAO.Fields.Count - 1 do
        begin
          for j := 0 to DMCliente.fdqryEXPORTAR_CLIENTE.Fields.Count - 1 do
          begin
            if (DMCliente.fdqryLISTAR_CLIENTES_EXPORTACAO.Fields[i].FieldName = DMCliente.fdqryEXPORTAR_CLIENTE.Fields[j].FieldName) then
            begin
              if not(DMCliente.fdqryLISTAR_CLIENTES_EXPORTACAO.Fields[i].IsNull) then
                DMCliente.fdqryEXPORTAR_CLIENTE.Fields[j].Value := DMCliente.fdqryLISTAR_CLIENTES_EXPORTACAO.Fields[i].Value;
            end;
          end;
        end;

        DMCliente.fdqryEXPORTAR_CLIENTECLI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
        DMCliente.fdqryEXPORTAR_CLIENTECLI_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_CLIENTE');

        DMCliente.fdqryEXPORTAR_CLIENTE.Post;
        UClassAuditoria.AuditarQuery('TB_CLIENTE', 'CLIENTES', DMCliente.fdqryEXPORTAR_CLIENTECLI_ID.AsString, DMCliente.fdqryEXPORTAR_CLIENTECLI_RSOCIAL_NOME.AsString, 'I', getNow, QryAnterior, QryNovo, DMCliente.fdtrnsCliente, TGlobal.GetInstance.UsuId);
      end;
      DMCliente.fdqryLISTAR_CLIENTES_EXPORTACAO.Next;
    end;
  finally
    TGlobal.GetInstance.EmpId := vEmpresa;
    DMCliente.fdqryLISTAR_CLIENTES_EXPORTACAO.Close;
  end;
end;


procedure ExportarClienteEmpresasHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCliente.fdtrnsCliente;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update or insert into TB_CLIENTE (CLI_EMPRESA, CLI_ID, CLI_TIPO_PESSOA, CLI_RSOCIAL_NOME, CLI_FANTASIA_APELIDO,              ');
    Query.SQL.Add('                                   CLI_CNPJ_CPF, CLI_IE_RG, CLI_ENDERECO, CLI_COMPLEMENTO, CLI_NUMERO, CLI_BAIRRO,            ');
    Query.SQL.Add('                                   CLI_CIDADE, CLI_CEP, CLI_TELEFONE, CLI_FAX, CLI_CELULAR, CLI_EMAIL, CLI_CONTATO,           ');
    Query.SQL.Add('                                   CLI_OBSERVACAO, CLI_DT_CADASTRO, CLI_DT_NASCIMENTO, CLI_STATUS, CLI_LIMITE_CREDITO,        ');
    Query.SQL.Add('                                   CLI_NACIONALIDADE, CLI_ESTADO_CIVIL, CLI_PROFISSAO, CLI_EDITADO, CLI_PRAZO, CLI_SALDO,     ');
    Query.SQL.Add('                                   CLI_COMPRADOR_AUTORIZADO_1, CLI_COMPRADOR_AUTORIZADO_2, CLI_TEL_COMP_AUTORIZADO_1,         ');
    Query.SQL.Add('                                   CLI_TEL_COMP_AUTORIZADO_2, CLI_ESP_PERCENTUAL_DESCONTO, CLI_ESPECIAL, CLI_FORMA_PGTO,      ');
    Query.SQL.Add('                                   CLI_AJUSTE, CLI_VENDEDOR, CLI_BLOQUEADO, CLI_AJUSTAR, CLI_REGIME,                          ');
    Query.SQL.Add('                                   CLI_FORMA_PAGTO_TABLET, CLI_ALTERAR_FORMA_PAGTO, CLI_TABELA_PRECO, CLI_GRUPO,              ');
    Query.SQL.Add('                                   CLI_NR_PARCELAS, CLI_INTERVALO, CLI_REGIAO, CLI_TIPO_TRIBUTACAO, CLI_GERAR_BOLETOS,        ');
    Query.SQL.Add('                                   CLI_VCTO_BOLETO, CLI_PORCENTAGEM_MENSALIDADE, CLI_VALOR_MENSALIDADE, CLI_DT_INICIO,        ');
    Query.SQL.Add('                                   CLI_PERMITE_DESCONTO, CLI_COMISSAO_PREPOSTO, CLI_SELECIONADO, CLI_PLANO_CONTAS,            ');
    Query.SQL.Add('                                   CLI_PRECO_VENDA_CUSTO, CLI_MENSAGEM_ALERTA, CLI_NOME_MAE, CLI_GERAR_13,                    ');
    Query.SQL.Add('                                   CLI_ENDERECO_ENTREGA, CLI_ENDERECO_COBRANCA, CLI_DIAS_CARENCIA, CLI_SUPERVISOR,            ');
    Query.SQL.Add('                                   CLI_REDESPACHO, CLI_TIPO_FRETE_RED, CLI_CONTRATO_RESPONSAVEL, CLI_CONTRATO_CPF,            ');
    Query.SQL.Add('                                   CLI_CONTRATO_CI, CLI_CONTRATO, CLI_DT_CONTRATO, CLI_CONVENIO, CLI_REDE,                    ');
    Query.SQL.Add('                                   CLI_TRABALHO_ENDERECO, CLI_TRABALHO_NUMERO, CLI_TRABALHO_COMPLEMENTO,                      ');
    Query.SQL.Add('                                   CLI_TRABALHO_BAIRRO, CLI_TRABALHO_CEP, CLI_TRABALHO_RAZAO, CLI_TRABALHO_TELEFONE,          ');
    Query.SQL.Add('                                   CLI_TRABALHO_CIDADE, CLI_TRABALHO_UF, CLI_GERAR_FINANCEIRO, CLI_REVENDA, CLI_PES_ID,       ');
    Query.SQL.Add('                                   CLI_LATITUDE, CLI_LONGITUDE)                                                               ');
    Query.SQL.Add(' values (:CLI_EMPRESA, :CLI_ID, :CLI_TIPO_PESSOA, :CLI_RSOCIAL_NOME, :CLI_FANTASIA_APELIDO, :CLI_CNPJ_CPF, :CLI_IE_RG,        ');
    Query.SQL.Add('         :CLI_ENDERECO, :CLI_COMPLEMENTO, :CLI_NUMERO, :CLI_BAIRRO, :CLI_CIDADE, :CLI_CEP, :CLI_TELEFONE, :CLI_FAX,           ');
    Query.SQL.Add('         :CLI_CELULAR, :CLI_EMAIL, :CLI_CONTATO, :CLI_OBSERVACAO, :CLI_DT_CADASTRO, :CLI_DT_NASCIMENTO, :CLI_STATUS,          ');
    Query.SQL.Add('         :CLI_LIMITE_CREDITO, :CLI_NACIONALIDADE, :CLI_ESTADO_CIVIL, :CLI_PROFISSAO, :CLI_EDITADO, :CLI_PRAZO,                ');
    Query.SQL.Add('         :CLI_SALDO, :CLI_COMPRADOR_AUTORIZADO_1, :CLI_COMPRADOR_AUTORIZADO_2, :CLI_TEL_COMP_AUTORIZADO_1,                    ');
    Query.SQL.Add('         :CLI_TEL_COMP_AUTORIZADO_2, :CLI_ESP_PERCENTUAL_DESCONTO, :CLI_ESPECIAL, :CLI_FORMA_PGTO, :CLI_AJUSTE,               ');
    Query.SQL.Add('         :CLI_VENDEDOR, :CLI_BLOQUEADO, :CLI_AJUSTAR, :CLI_REGIME, :CLI_FORMA_PAGTO_TABLET, :CLI_ALTERAR_FORMA_PAGTO,         ');
    Query.SQL.Add('         :CLI_TABELA_PRECO, :CLI_GRUPO, :CLI_NR_PARCELAS, :CLI_INTERVALO, :CLI_REGIAO, :CLI_TIPO_TRIBUTACAO,                  ');
    Query.SQL.Add('         :CLI_GERAR_BOLETOS, :CLI_VCTO_BOLETO, :CLI_PORCENTAGEM_MENSALIDADE, :CLI_VALOR_MENSALIDADE, :CLI_DT_INICIO,          ');
    Query.SQL.Add('         :CLI_PERMITE_DESCONTO, :CLI_COMISSAO_PREPOSTO, :CLI_SELECIONADO, :CLI_PLANO_CONTAS, :CLI_PRECO_VENDA_CUSTO,          ');
    Query.SQL.Add('         :CLI_MENSAGEM_ALERTA, :CLI_NOME_MAE, :CLI_GERAR_13, :CLI_ENDERECO_ENTREGA, :CLI_ENDERECO_COBRANCA,                   ');
    Query.SQL.Add('         :CLI_DIAS_CARENCIA, :CLI_SUPERVISOR, :CLI_REDESPACHO, :CLI_TIPO_FRETE_RED, :CLI_CONTRATO_RESPONSAVEL,                ');
    Query.SQL.Add('         :CLI_CONTRATO_CPF, :CLI_CONTRATO_CI, :CLI_CONTRATO, :CLI_DT_CONTRATO, :CLI_CONVENIO, :CLI_REDE,                      ');
    Query.SQL.Add('         :CLI_TRABALHO_ENDERECO, :CLI_TRABALHO_NUMERO, :CLI_TRABALHO_COMPLEMENTO, :CLI_TRABALHO_BAIRRO,                       ');
    Query.SQL.Add('         :CLI_TRABALHO_CEP, :CLI_TRABALHO_RAZAO, :CLI_TRABALHO_TELEFONE, :CLI_TRABALHO_CIDADE, :CLI_TRABALHO_UF,              ');
    Query.SQL.Add('         :CLI_GERAR_FINANCEIRO, :CLI_REVENDA, :CLI_PES_ID, :CLI_LATITUDE, :CLI_LONGITUDE)                                     ');
    Query.SQL.Add(' matching (CLI_EMPRESA, CLI_ID)                                                                                               ');

    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_CLIENTE.AsString = 'S') then
        UClassExportarCadastro.ExportarCadastro(Query, DMCliente.fdqryTB_CLIENTE, 'CLI_EMPRESA', DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirClienteEmpresaHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCliente.fdtrnsCliente;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_CLIENTE               ');
    Query.SQL.Add(' where (CLI_EMPRESA = :empresa) and   ');
    Query.SQL.Add('       (CLI_ID = :codigo)             ');

    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_CLIENTE.AsString = 'S') then
        UClassExportarCadastro.ExcluirCadastro(Query, DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger, DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
    UClassEmpresa.FecharQueryEmpresaHeranca();
  finally
    FreeAndNil(Query);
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
  DMCliente.fdqryLISTA_CLIENTE.SQL.Add(' where ( tb_cliente.cli_empresa = :cli_empresa)    ');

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

  DMCliente.fdqryLISTA_CLIENTE.SQL.Add(' order by tb_cliente.cli_id desc ');
  DMCliente.fdqryLISTA_CLIENTE.ParamByName('cli_empresa').AsInteger := TGlobal.GetInstance.EmpId;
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
  DMCliente.fdqryLISTA_CLIENTE_ALTERAR.SQL.Add(' where (tb_cliente.cli_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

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

// Permissões
procedure AbrirQueryPermissaoUsuario();
begin
  DMCliente.fdqryLISTA_PERMISSAO_USU.Close;
  DMCliente.fdqryLISTA_PERMISSAO_USU.ParamByName('usu_id').AsInteger := TGlobal.GetInstance.UsuId;
  DMCliente.fdqryLISTA_PERMISSAO_USU.Open;
end;

procedure FecharQueryPermissaoUsuario();
begin
  DMCliente.fdqryLISTA_PERMISSAO_USU.Close;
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

  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('    (select ult_faturamento from SP_REL_POSITIVACAO_ULT_FAT(:empresa, tb_cliente.cli_id, :DataFinal)) as pev_ultimo_faturamento,                                              ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('    (select ult_total from SP_REL_POSITIVACAO_ULT_VALOR(:empresa, tb_cliente.cli_id, :DataFinal)) as pev_total_ultimo_faturamento,                                            ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('    (select total_faturado from SP_REL_POSITIVACAO_TOTAL_FAT(:empresa, tb_cliente.cli_id, :DataInicial, :DataFinal)) as pev_total_faturamento,                                ');

  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('    (select                                                                                                                                                                                               ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('            coalesce(count(ClientesAtivos.cli_id), 0)                                                                                                                                                     ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('        from tb_cliente as ClientesAtivos                                                                                                                                                                 ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('        where                                                                                                                                                                                             ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('           (                                                                                                                                                                                              ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('              (ClientesAtivos.cli_empresa = :empresa)                                                                                                                                                     ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('           and                                                                                                                                                                                            ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('              (ClientesAtivos.cli_status = ''A'')                                                                                                                                                         ');

  if (pVendedor > 0) then
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('     and (ClientesAtivos.cli_vendedor = ' + IntToStr(pVendedor)+ ')      ');

  if (pGrupoCliente > 0) then
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('         and (ClientesAtivos.cli_grupo = ' + IntToStr(pGrupoCliente)+ ')                                                                         ');

  if (pRegiao > 0) then
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('         and (ClientesAtivos.cli_regiao = ' + IntToStr(pRegiao) + ')                                                                             ');

  if (pCidade > 0) then
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('         and (ClientesAtivos.cli_cidade = ' + IntToStr(pCidade)+ ')                                                                              ');

  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('           and                                                                                                                                                                                            ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('              (                                                                                                                                                                                           ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                 ((:pQuebra = ''C'') and (coalesce(ClientesAtivos.cli_cidade, 0) = coalesce(tb_cliente.cli_cidade, 0)))                                                                                                               ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('              or                                                                                                                                                                                          ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                 ((:pQuebra = ''V'') and (coalesce(ClientesAtivos.cli_vendedor, 0) = coalesce(tb_cliente.cli_vendedor, 0)))                                                                                                           ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('              or                                                                                                                                                                                          ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                 ((:pQuebra = ''R'') and (coalesce(ClientesAtivos.cli_regiao, 0) = coalesce(tb_cliente.cli_regiao,0)))                                                                                                               ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('              or                                                                                                                                                                                          ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                 ((:pQuebra = ''G'') and (coalesce(ClientesAtivos.cli_grupo, 0) = coalesce(tb_cliente.cli_grupo, 0)))                                                                                                               ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('              )                                                                                                                                                                                           ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('           )                                                                                                                                                                                              ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('     ) as Clientes_Ativos,                                                                                                                                                                                ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('    (case :pQuebra when ''C'' then ''Cidade''                                                                                                                                                                 ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                   when ''R'' then ''Região''                                                                                                                                                                ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                   when ''V'' then ''Vendedor''                                                                                                                                                               ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                   when ''G'' then ''Grupo''                                                                                                                                                               ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('    end) as pev_quebra,                                                                                                                                                                                   ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('    (case :pQuebra when ''C'' then coalesce(tb_cidade.cid_nome, ''NAO INFORMADA'')                                                                                                                            ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                   when ''R'' then coalesce(tb_regiao.reg_descricao, ''NAO INFORMADA'')                                                                                                                       ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                   when ''V'' then coalesce(tb_vendedor.vdr_fantasia_apelido, ''NAO INFORMADO'')                                                                                                              ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                   when ''G'' then coalesce(tb_cliente_grupo.clig_descricao, ''NAO INFORMADO'')                                                                                                              ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('    end) as desc_quebra,                                                                                                                                                                                  ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('    (case :pQuebra when ''C'' then coalesce(tb_cidade.cid_id, 0)                                                                                                                                            ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                   when ''R'' then coalesce(tb_regiao.reg_id, 0)                                                                                                                                            ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                   when ''V'' then coalesce(tb_vendedor.vdr_id, 0)                                                                                                                                          ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('                   when ''G'' then coalesce(tb_cliente_grupo.clig_id, 0)                                                                                                                                          ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('    end) as cod_quebra                                                                                                                                                                                    ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('from tb_cliente                                                                                                                                                                                           ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id)                                                                                                                                ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regiao.reg_id)                                                                                                                                ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('   left outer join tb_vendedor on (tb_cliente.cli_empresa = tb_vendedor.vdr_empresa) and (tb_cliente.cli_vendedor = tb_vendedor.vdr_id)                                                                   ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('   left outer join tb_cliente_grupo on (tb_cliente.cli_empresa = tb_cliente_grupo.clig_empresa) and (tb_cliente.cli_grupo = tb_cliente_grupo.clig_id) ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('where                                                                                                                                                                                                     ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('   (                                                                                                                                                                                                      ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('      (tb_cliente.cli_empresa = :empresa)                              ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('     and (tb_cliente.cli_status <> ''I'')                              ');

  if (pVendedor > 0) then
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('     and (tb_cliente.cli_vendedor = ' + IntToStr(pVendedor)+ ')      ');

  if (pGrupoCliente > 0) then
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('         and (tb_cliente.cli_grupo = ' + IntToStr(pGrupoCliente)+ ')                                                                         ');

  if (pRegiao > 0) then
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('         and (tb_cliente.cli_regiao = ' + IntToStr(pRegiao) + ')                                                                             ');

  if (pCidade > 0) then
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add('         and (tb_cliente.cli_cidade = ' + IntToStr(pCidade)+ ')                                                                              ');


  if (pSituacao = 'A') then
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add(' and ((select ult_total from SP_REL_POSITIVACAO_ULT_VALOR(tb_cliente.cli_empresa, tb_cliente.cli_id, :DataFinal)) > 0)                       ');

  if (pSituacao = 'N') then
    DMCliente.fdqryREL_POSITIVACAO.SQL.Add(' and not((select total_faturado from SP_REL_POSITIVACAO_TOTAL_FAT(tb_cliente.cli_empresa, tb_cliente.cli_id, :DataInicial, :DataFinal)) > 0) ');

  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('   )                                                                                                                                           ');
  DMCliente.fdqryREL_POSITIVACAO.SQL.Add('order by desc_quebra                                                                                                                           ');

  DMCliente.fdqryREL_POSITIVACAO.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCliente.fdqryREL_POSITIVACAO.ParamByName('DataInicial').AsDate := pDataInicial;
  DMCliente.fdqryREL_POSITIVACAO.ParamByName('DataFinal').AsDate := pDataFinal;
  DMCliente.fdqryREL_POSITIVACAO.ParamByName('pQuebra').AsString := pQuebra;

//  DMCliente.fdqryREL_POSITIVACAO.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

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
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Clear;
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add(' Select                                                                                                 ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('    (case :pQuebra when ''C'' then coalesce(tb_cliente.cli_cidade, 0)                                   ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('                   when ''R'' then coalesce(tb_cliente.cli_regiao, 0)                                   ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('                   when ''V'' then coalesce(tb_pedido_venda.pev_vendedor, 0)                            ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('                   when ''G'' then coalesce(tb_cliente.cli_grupo, 0)                                    ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('    end) as cod_quebra,                                                                                 ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('    (case :pQuebra when ''C'' then coalesce(tb_cidade.cid_nome, ''NAO INFORMADA'')                      ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('                   when ''R'' then coalesce(tb_regiao.reg_descricao, ''NAO INFORMADA'')                 ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('                   when ''V'' then coalesce(tb_vendedor.vdr_fantasia_apelido, ''NAO INFORMADO'')        ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('                   when ''G'' then coalesce(tb_cliente_grupo.clig_descricao, ''NAO INFORMADO'')         ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('    end) as desc_quebra,                                                                                ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('    (case :pQuebra when ''C'' then ''Cidade''                                                           ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('                   when ''R'' then ''Região''                                                           ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('                   when ''V'' then ''Vendedor''                                                         ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('                   when ''G'' then ''Grupo''                                                            ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('    end) as pev_quebra,                                                                                 ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('    coalesce(count(distinct tb_pedido_venda.pev_cliente),0) as clientes_atendidos,                      ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('    (select count(*)                                                                                    ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('      from tb_cliente tb_ativos                                                                         ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('      where                                                                                             ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('        (tb_ativos.cli_empresa = :empresa)                                                              ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('      and                                                                                               ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('        (tb_ativos.cli_status = ''A'')                                                                  ');

  if (pVendedor > 0) then
    DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('     and (tb_ativos.cli_vendedor = ' + IntToStr(pVendedor)+ ')');

  if (pGrupoCliente > 0) then
    DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('   and (tb_ativos.cli_grupo = ' + IntToStr(pGrupoCliente)+ ')');

  if (pRegiao > 0) then
    DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('   and (tb_ativos.cli_regiao = ' + IntToStr(pRegiao) + ')');

  if (pCidade > 0) then
    DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('   and (tb_ativos.cli_cidade = ' + IntToStr(pCidade)+ ')');

  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('      ) as clientes_ativos,                                                                             ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('    round(sum(coalesce(tb_pedido_venda_item.pevi_valor_total, 0)), 2) as valor_total                    ');

  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add(' from tb_pedido_venda_item                                                                              ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('    left outer join tb_pedido_venda on (tb_pedido_venda_item.pevi_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda.pev_id) ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('    left outer join tb_cliente on (tb_pedido_venda.pev_empresa = tb_cliente.cli_empresa) and (tb_pedido_venda.pev_cliente = tb_cliente.cli_id)                                 ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('    left outer join tb_cliente_grupo on (tb_cliente.cli_empresa = tb_cliente_grupo.clig_empresa) and (tb_cliente.cli_grupo = tb_cliente_grupo.clig_id)                         ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('    left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id)                                                                                                    ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('    left outer join tb_regiao on (coalesce(tb_cliente.cli_regiao, 0) = coalesce(tb_regiao.reg_id, 0))                                                                          ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('    left outer join tb_vendedor on (tb_pedido_venda.pev_empresa = tb_vendedor.vdr_empresa) and (tb_pedido_venda.pev_vendedor = tb_vendedor.vdr_id)                             ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('    left outer join tb_produto on (tb_pedido_venda_item.pevi_empresa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id)                     ');

  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add(' where                                             ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('    (tb_pedido_venda_item.pevi_empresa = :empresa) ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('  and                                              ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('    (tb_pedido_venda.pev_status = ''F'')           ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('  and                                              ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('    (tb_pedido_venda.pev_dt_faturamento between :dt_inicial and :dt_final) ');

  if (pVendedor > 0) then
  begin
    if pSituacao = 'N' then   // N - NÃO ATENDIDOS
      DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('     and (tb_cliente.cli_vendedor = ' + IntToStr(pVendedor)+ ')      ')
    else
      DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('     and (tb_pedido_venda.pev_vendedor = ' + IntToStr(pVendedor)+ ') ');
  end;

  if (pGrupoCliente > 0) then
    DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('   and (tb_cliente.cli_grupo = ' + IntToStr(pGrupoCliente)+ ')');

  if (pRegiao > 0) then
    DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('   and (tb_cliente.cli_regiao = ' + IntToStr(pRegiao) + ')');

  if (pCidade > 0) then
    DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('   and (tb_cliente.cli_cidade = ' + IntToStr(pCidade)+ ')');

//  if (pGrupoProduto > 0) then
//    DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('   and (tb_produto.prd_grupo = ' + IntToStr(pGrupoProduto)+ ')');
//
//  if (pMarcaProduto > 0) then
//    DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('   and (tb_produto.prd_marca = ' + IntToStr(pMarcaProduto)+ ')');

  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('    group by cod_quebra, desc_quebra, pev_quebra ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.Add('    order by desc_quebra                         ');
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.ParamByName('empresa').AsInteger     := TGlobal.GetInstance.EmpId;
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.ParamByName('pQuebra').AsString      := pQuebra;
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.ParamByName('dt_inicial').AsDate := pDataInicial;
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.ParamByName('dt_final').AsDate   := pDataFinal;

//  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.Open();
end;

procedure FecharQueryPositivacaoSintetico();
begin
  DMCliente.fdqryREL_POSITIVACAO_SINTETICO.Close;
end;

function QtdeClientesAtivos(pQuebra: String; pCodigo, pVendedor: Integer): Integer; // Quebra: V - VENDEDOR, C - CIDADE, R - REGIAO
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
      Query.SQL.Add('  and (coalesce(tb_cliente.cli_vendedor, 0) = :cod_quebra)              ')
    else
    if (pQuebra = 'C') then
    begin
      Query.SQL.Add('  and (coalesce(tb_cliente.cli_cidade, 0) = :cod_quebra)                ');
      if (pVendedor > 0) then
        Query.SQL.Add('  and (coalesce(tb_cliente.cli_vendedor, 0) = ' + IntToStr(pVendedor)+ ') ');
    end
    else
    if (pQuebra = 'R') then
    begin
      Query.SQL.Add('  and (coalesce(tb_cliente.cli_regiao, 0) = :cod_quebra)                ');
      if (pVendedor > 0) then
        Query.SQL.Add('  and (coalesce(tb_cliente.cli_vendedor, 0) = ' + IntToStr(pVendedor)+ ') ');
    end
    else
    if (pQuebra = 'G') then
    begin
      Query.SQL.Add('  and (coalesce(tb_cliente.cli_grupo, 0) = :cod_quebra)                ');
      if (pVendedor > 0) then
        Query.SQL.Add('  and (coalesce(tb_cliente.cli_vendedor, 0) = ' + IntToStr(pVendedor)+ ') ');
    end;

    Query.ParamByName('cli_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cod_quebra').AsInteger  := pCodigo;

//    Query.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlcontpos.txt');

    Query.Open;
    Result := Query.FieldByName('qtde').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarPrecoTabelaCliente(pCliente: Integer; pTipo: string; pValor: Currency);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DmCliente.fdtrnsCliente;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_prod_preco_licitacao                                 ');

    if (pTipo = 'A') then
      Query.SQL.Add(' set tb_prod_preco_licitacao.prpl_preco_venda = (tb_prod_preco_licitacao.prpl_preco_venda + (tb_prod_preco_licitacao.prpl_preco_venda * (cast(:pValor as numeric(15,2)) /100))) ')
    else
      Query.SQL.Add(' set tb_prod_preco_licitacao.prpl_preco_venda = (tb_prod_preco_licitacao.prpl_preco_venda - (tb_prod_preco_licitacao.prpl_preco_venda * (cast(:pValor as numeric(15,2)) /100))) ');

    Query.SQL.Add(' where                                                                                       ');
    Query.SQL.Add('     (tb_prod_preco_licitacao.prpl_empresa = :prpl_empresa)                                  ');
    Query.SQL.Add('   and                                                                                       ');
    Query.SQL.Add('     (tb_prod_preco_licitacao.prpl_cliente = :prpl_cliente)                                  ');
    Query.ParamByName('prpl_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prpl_cliente').AsInteger := pCliente;
    Query.ParamByName('pValor').AsCurrency := pValor;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

// Bordero Recebimento
procedure IncluirBorderoRecebimento();
var
  vobjCaixa: TCaixa;
begin
  try
    //Abrir query tb
    AbrirQueryBorderoRecebimento();

    // 2 - Incluir o novo registro
    DMCliente.fdqryTB_BORDERO_REC.Insert;

    // Pego o número do bordero para chama-lo depois
    vBorderoRecebimento := TGlobal.GetInstance.proximoID('TB_BORDERO_RECEBIMENTO');

    // 3 - Buscar o ultimo sequencial
    DMCliente.fdqryTB_BORDERO_RECBDR_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMCliente.fdqryTB_BORDERO_RECBDR_ID.AsInteger := vBorderoRecebimento;
    DMCliente.fdqryTB_BORDERO_RECBDR_CLIENTE.AsInteger := DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger;

    // 4 - Preecher os campos chave
    DMCliente.fdqryTB_BORDERO_RECBDR_STATUS.AsString := 'A';
    DMCliente.fdqryTB_BORDERO_RECBDR_DT_LANCAMENTO.AsDateTime := getNow;
    DMCliente.fdqryTB_BORDERO_RECBDR_DT_EMISSAO.AsDateTime := getDate;
    DMCliente.fdqryTB_BORDERO_RECBDR_QUANTIDADE_CHEQUE.AsFloat := 0;
    DMCliente.fdqryTB_BORDERO_RECBDR_VALOR_CHEQUE.AsFloat := 0;
    DMCliente.fdqryTB_BORDERO_RECBDR_QUANTIDADE_RECEBIMENTO.AsFloat := 0;
    DMCliente.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIMENTO.AsFloat := 0;
    DMCliente.fdqryTB_BORDERO_RECBDR_QUANTIDADE_CREDITO.AsFloat := 0;
    DMCliente.fdqryTB_BORDERO_RECBDR_VALOR_CREDITO.AsFloat := 0;
    DMCliente.fdqryTB_BORDERO_RECBDR_QUANTIDADE_JUROS.AsFloat := 0;
    DMCliente.fdqryTB_BORDERO_RECBDR_VALOR_JUROS.AsFloat := 0;
    DMCliente.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO.AsFloat := 0;
    DMCliente.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO.AsFloat := 0;
    DMCliente.fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_TOTAL.AsFloat := 0;
    DMCliente.fdqryTB_BORDERO_RECBDR_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;

    // Buscar Caxa Padrão
    if (TGlobal.GetInstance.EmpcCaixaPadrao > 0) then
      DMCliente.fdqryTB_BORDERO_RECBDR_CAIXA.AsInteger := TGlobal.GetInstance.EmpcCaixaPadrao;

    if (TGlobal.GetInstance.EmpcRecPlanoContas > 0) then
      DMCliente.fdqryTB_BORDERO_RECBDR_CONTA.AsInteger := TGlobal.GetInstance.EmpcRecPlanoContas;

    //Pego o caixa do ecf que foi pago
    DMCliente.fdqryTB_BORDERO_RECBDR_ECF.AsInteger := UClassBorderoRecebimento.RetornaCaixaConfigurado;

    // Buscar Caixa vinculado a Usuario
    vobjCaixa := UClassCaixa.RetornaDadosCaixa(0, DMCliente.fdqryTB_BORDERO_RECBDR_USUARIO.AsInteger);
    try
      if (vobjCaixa.PCaxId > 0) then
        DMCliente.fdqryTB_BORDERO_RECBDR_CAIXA.AsInteger := vobjCaixa.PCaxId;
    finally
      FreeAndNil(vobjCaixa);
    end;

    // 5 - Aplicar um commit não cíclico
    DMCliente.fdqryTB_BORDERO_REC.Post;
    if (DMCliente.fdtrnsCliente.Active) then
      DMCliente.fdtrnsCliente.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    DMCliente.fdqryTB_BORDERO_REC.Edit;

    //Incluir recebimentos selecionado na tela do cliente
    UClassCliente.IncluirBorderoRecebimentoItem();

    DMCliente.fdqryTB_BORDERO_REC.Post;

    // 5 - Aplicar um commit não cíclico
    if (DMCliente.fdtrnsCliente.Active) then
      DMCliente.fdtrnsCliente.CommitRetaining;
  except
    on E : Exception do
    begin
      raise Exception.Create('Erro ao Baixar Recebimento' + E.Message);
    end;
  end;
end;

procedure IncluirBorderoRecebimentoItem();
var
  Query: TFDQuery;
begin
  // Incluir Recebimento no Borderô
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DmBase.fdconBase;
    Query.Transaction := DMCliente.fdtrnsCliente;

    DMCliente.fdqryLISTA_REC_ABERTO.First;

    while (not(DMCliente.fdqryLISTA_REC_ABERTO.Eof)) do
    begin
      if (Trim(DMCliente.fdqryLISTA_REC_ABERTOREC_SELECIONADO.AsString) = 'S') then
      begin
        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add('insert into tb_bordero_recebimento_item (bri_empresa, bri_bordero_recebimento, bri_sequencial, bri_recebimento, ');
        Query.SQL.Add('                                         bri_valor_aberto, bri_valor_recebido, bri_valor_juros, bri_valor_multa)                                  ');
        Query.SQL.Add('values (:bri_empresa, :bri_bordero_recebimento, :bri_sequencial, :bri_recebimento, :bri_valor_aberto,           ');
        Query.SQL.Add('        :bri_valor_recebido, :bri_valor_juros, :bri_valor_multa)                                                                                    ');
        Query.ParamByName('bri_empresa').AsInteger := TGlobal.GetInstance.EmpId;
        Query.ParamByName('bri_bordero_recebimento').AsInteger := vBorderoRecebimento;
        Query.ParamByName('bri_sequencial').AsInteger := SequencialBorderoRecebimentoItem(vBorderoRecebimento);
        Query.ParamByName('bri_recebimento').AsInteger := DMCliente.fdqryLISTA_REC_ABERTOREC_ID.AsInteger;
        Query.ParamByName('bri_valor_aberto').AsFloat := DMCliente.fdqryLISTA_REC_ABERTOVALOR_ABERTO.AsFloat;
        if (DMCliente.fdqryLISTA_REC_ABERTOREC_COBRAR_JUROS.AsString = 'S')  and
           (DMCliente.fdqryLISTA_REC_ABERTODIAS_ATRASO.AsInteger > DMCliente.fdqryLISTA_REC_ABERTOREC_DIAS_CARENCIA.AsInteger)
        then
        begin
          Query.ParamByName('bri_valor_juros').AsFloat := DMCliente.fdqryLISTA_REC_ABERTOJUROS_ABERTO.AsFloat;
          Query.ParamByName('bri_valor_multa').AsFloat := DMCliente.fdqryLISTA_REC_ABERTOREC_VALOR_MULTA.AsFloat;
        end
        else
        begin
          Query.ParamByName('bri_valor_juros').AsFloat := 0;
          Query.ParamByName('bri_valor_multa').AsFloat := 0;
        end;
        Query.ParamByName('bri_valor_recebido').AsFloat := 0;
        Query.ExecSQL;
        if (DMCliente.fdtrnsCliente.Active) then
          DMCliente.fdtrnsCliente.CommitRetaining;
      end;
      DMCliente.fdqryLISTA_REC_ABERTO.Next
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function SequencialBorderoRecebimentoItem(borderoRecebimento: Integer): Integer;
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
    Query.SQL.Add('select coalesce(max(tb_bordero_recebimento_item.bri_sequencial), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_bordero_recebimento_item                                                   ');
    Query.SQL.Add('where                                                                              ');
    Query.SQL.Add('  (tb_bordero_recebimento_item.bri_empresa = :bri_empresa) and                     ');
    Query.SQL.Add('  (tb_bordero_recebimento_item.bri_bordero_recebimento = :bri_bordero_recebimento) ');
    Query.ParamByName('bri_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bri_bordero_recebimento').AsInteger := borderoRecebimento;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure ImprimirRecebimentoCliente(pCliente: integer);
var
  vLinha, vQuebra : Integer;
  vTotalItens: Currency;
  objCliente : TCliente;
begin
  try
    try
      //Preparo o relatório
      vImpRel := TStringList.Create;
      //Busco os dados do cliente
      objCliente := UClassCliente.RetornarDadosCliente(pCliente);
      //Abrir Query Filtrando
      UClassCliente.AbrirQueryImprimirRecebimento(pCliente, '');
      //Imprimo os itens
      if (DMCliente.fdqryIMPRIMIR_RECEBIMENTO.RecordCount > 0) then
      begin
        with DMCliente do
        begin
          with ACBrPrinter do
          begin
            //Ativo o componente
            UClassCliente.PreparaPosPrinter;

            //Cabecalho
            vImpRel.Add('</zera>');
            vImpRel.Add('</ce>' + '<e><c>' + Copy(TGlobal.GetInstance.EmpFantasia, 1, 27) + '</e></c>');
            vImpRel.Add(Copy(TGlobal.GetInstance.EmpEndereco + ' ' +
                             TGlobal.GetInstance.EmpNumero, 1, 48));
            vImpRel.Add(Copy(TGlobal.GetInstance.CidNome + ' - ' +
                             TGlobal.GetInstance.EstSigla + ' - ' +
                             TGlobal.GetInstance.EmpCep, 1, 48));
            vImpRel.Add(TGlobal.GetInstance.EmpTelefone + '</ae></fn>');
            vImpRel.Add('------------------------------------------------');

            vImpRel.Add('</ce>' +
                        '<e><c>' +
                        'EXTRATO DA CONTA' +
                        '</e></c>' +
                        '</ae></fn>');

            vImpRel.Add('</zera>');
            vImpRel.Add('------------------------------------------------');
            vImpRel.Add('Data emissao: ' + FormatDateTime('DD/MM/YYYY', UClassGlobal.getDate) + StringOfChar(' ', 2) +
                                           FormatDateTime('HH:MM:SS', UClassGlobal.getNow));
            vImpRel.Add('------------------------------------------------');

            //Dados do Cliente
            vImpRel.Add(Copy('Cliente: ' + IntToStr(objCliente.CliId) + ' - ' + objCliente.CliRSocialNome, 1, 47));
            vImpRel.Add(Copy(objCliente.CliEndereco + ' ' + objCliente.CliNumero, 1, 60));
            vImpRel.Add(Copy(objCliente.CliBairro + ' - ' + objCliente.CliCidade.CidNome, 1, 60));
            vImpRel.Add(Copy(objCliente.CliCidade.CidUF + ' - ' + objCliente.CliCep + ' - ' + 'TEL: ' + objCliente.CliTelefone, 1, 60));
            vImpRel.Add('------------------------------------------------');

            //Cabecalho dos itens
            vImpRel.Add('DOCUMENTO  TP  DT EMISSAO  VENCIMENTO   VL DOCTO');
            vImpRel.Add('------------------------------------------------');

            //Itens
            DMCliente.fdqryIMPRIMIR_RECEBIMENTO.First;
            while not(DMCliente.fdqryIMPRIMIR_RECEBIMENTO.Eof) do
            begin
              //1ª Linha
              vImpRel.Add(FormatFloat('000000000', DMCliente.fdqryIMPRIMIR_RECEBIMENTOREC_ID.AsInteger) + '  ' +
                          Copy(DMCliente.fdqryIMPRIMIR_RECEBIMENTOREC_TIPO.AsString, 1, 2) + '  ' +
                          FormatDateTime('DD/MM/YYYY', DMCliente.fdqryIMPRIMIR_RECEBIMENTOREC_DT_LANCAMENTO.AsDateTime) + '  ' +
                          FormatDateTime('DD/MM/YYYY', DMCliente.fdqryIMPRIMIR_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime) + ' ' +
                          TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('###,##0.00', DMCliente.fdqryIMPRIMIR_RECEBIMENTOVALOR_ABERTO.AsCurrency), ' ', 10));

              vTotalItens := vTotalItens + DMCliente.fdqryIMPRIMIR_RECEBIMENTOVALOR_ABERTO.AsCurrency;

              //Proximo registro
              DMCliente.fdqryIMPRIMIR_RECEBIMENTO.Next;
            end;
            //Rodape
            vImpRel.Add('------------------------------------------------');

            vImpRel.Add('TOTAL DO DEBITO ' +
                        StringOfChar('.', 22) +
                        TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('###,##0.00', vTotalItens), ' ', 10));

            vImpRel.Add('------------------------------------------------');
            vImpRel.Add('</ce>' + '*** OBRIGADO PELA PREFERENCIA ***');
            vImpRel.Add('*** VOLTE SEMPRE! ***' + '</ae></fn>');
            vImpRel.Add(' ');
            vImpRel.Add(' ');
            vImpRel.Add(' ');
            Imprimir(vImpRel.Text);
            CortarPapel(True);
          end;
        end;
      end;
    except
      on E : Exception do
      begin
        raise Exception.Create('Erro Baixar Recebimento' + E.Message);
      end;
    end;
  finally
    FreeAndNil(vImpRel);
    FreeAndNil(objCliente);
  end;
end;

procedure ImprimirRecebimentoClienteItens(pCliente : Integer);
var
  vLinha, vQuebra : Integer;
  vTotalItens: Currency;
  objCliente : TCliente;
begin
  try
    try
      //Preparo o relatório
      vImpRel := TStringList.Create;
      //Busco os dados do cliente
      objCliente := UClassCliente.RetornarDadosCliente(pCliente);
      //Imprimo os itens
      if (DMCliente.fdmmtImprimeItensCompras.RecordCount > 0) then
      begin
        with DMCliente do
        begin
          with ACBrPrinter do
          begin
            //Ativo o componente
            PreparaPosPrinter;
            //Cabecalho
            vImpRel.Add('</zera>');
            vImpRel.Add('</ce>' +
                        '<e><c>' +
                        Copy(TGlobal.GetInstance.EmpFantasia, 1, 27) +
                        '</e></c>');
            vImpRel.Add(Copy(TGlobal.GetInstance.EmpEndereco + ' ' +
                             TGlobal.GetInstance.EmpNumero, 1, 48));
            vImpRel.Add(Copy(TGlobal.GetInstance.CidNome + ' - ' +
                             TGlobal.GetInstance.EstSigla + ' - ' +
                             TGlobal.GetInstance.EmpCep, 1, 48));
            vImpRel.Add(TGlobal.GetInstance.EmpTelefone);
            vImpRel.Add('------------------------------------------------');
            vImpRel.Add('<e><c>' +
                        'LISTAGEM DE ITENS COMPRADOS' +
                        '</e></c>' +
                        '</ae></fn>');

            vImpRel.Add('</zera>');
            vImpRel.Add('------------------------------------------------');
            vImpRel.Add('Data emissao: ' + FormatDateTime('DD/MM/YYYY', UClassGlobal.getDate) + StringOfChar(' ', 2) +
                                           FormatDateTime('HH:MM:SS', UClassGlobal.getNow));
            vImpRel.Add('------------------------------------------------');
            //Dados do Cliente
            vImpRel.Add(Copy('Cliente: ' + IntToStr(objCliente.CliId) + ' - ' + objCliente.CliRSocialNome, 1, 47));
            vImpRel.Add(Copy(objCliente.CliEndereco + ' ' + objCliente.CliNumero, 1, 60));
            vImpRel.Add(Copy(objCliente.CliBairro + ' - ' + objCliente.CliCidade.CidNome, 1, 60));
            vImpRel.Add(Copy(objCliente.CliCidade.CidUF + ' - ' + objCliente.CliCep + ' - ' + 'TEL: ' + objCliente.CliTelefone, 1, 60));
            vImpRel.Add('------------------------------------------------');
            //Cabecalho dos itens
            vImpRel.Add('DT EMISSAO' + StringOfChar(' ', 2) + 'DESCRICAO DO PRODUTO');
            vImpRel.Add('CODIGO' + StringOfChar(' ', 10) + 'QTDE' + StringOfChar(' ', 5) + 'UNITARIO' + StringOfChar(' ', 5) + 'TOTAL ITEM');
            vImpRel.Add('------------------------------------------------');
            //Itens
            fdmmtImprimeItensCompras.FetchAll;
            fdmmtImprimeItensCompras.First;
            while not(fdmmtImprimeItensCompras.Eof) do
            begin
              //1ª Linha
              vImpRel.Add(Copy(FormatDateTime('DD/MM/YYYY', fdqryImprimeItensComprasDT_EMISSAO.AsDateTime) + '  ' +
                          fdqryImprimeItensComprasDESCRICAO.AsString, 1, 48));

              //2ª Linha
              vImpRel.Add(FormatFloat('000000', fdqryImprimeItensComprasCODIGO.AsInteger) +
                          StringOfChar(' ', 4) +
                          TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('###,##0.00', fdqryImprimeItensComprasQUANTIDADE.AsCurrency), ' ', 10) +
                          StringOfChar(' ', 3) +
                          TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('###,##0.00', fdqryImprimeItensComprasVALOR_UNITARIO.AsCurrency), ' ', 10) +
                          StringOfChar(' ', 5) +
                          TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('###,##0.00', fdqryImprimeItensComprasVALOR_TOTAL.AsCurrency), ' ', 10));

              vTotalItens := vTotalItens + fdqryImprimeItensComprasVALOR_TOTAL.AsCurrency;

              //Proximo registro
              fdmmtImprimeItensCompras.Next;
            end;
            //Rodape
            vImpRel.Add('------------------------------------------------');

            vImpRel.Add('VALOR TOTAL ' +
                        StringOfChar(' ', 26) +
                        TGlobal.GetInstance.PreencherEspacoEsquerda(FormatFloat('###,##0.00', vTotalItens), ' ', 10));

            vImpRel.Add('------------------------------------------------');
            vImpRel.Add('</ce>' + '*** OBRIGADO PELA PREFERENCIA ***');
            vImpRel.Add('*** VOLTE SEMPRE! ***' + '</ae></fn>');
            vImpRel.Add(' ');
            vImpRel.Add(' ');
            vImpRel.Add(' ');
            Imprimir(vImpRel.Text);
            CortarPapel(True);
          end;
        end;
      end;
    except
      on E : Exception do
      begin
        raise Exception.Create('Erro Baixar Recebimento' + E.Message);
      end;
    end;
  finally
    FreeAndNil(vImpRel);
    FreeAndNil(objCliente);
  end;
end;

procedure ImprimirRecebimentoClienteFast(pCliente: integer; pRegistros: TCxGridDBTableView);
var
  vFiltro: string;
begin
  try
    vFiltro := UClassCliente.MontarFiltroIN(pRegistros, 'REC_ID');
    try
      //Abrir Query Filtrando
      UClassCliente.AbrirQueryImprimirRecebimento(pCliente, vFiltro);
      //Gerar Relatório
      if (DMCliente.fdqryIMPRIMIR_RECEBIMENTO.RecordCount > 0) then
      begin
        DMCliente.frxIMPRIMIR_RECEBIMENTO.variables['vEmpresa']:= QuotedStr(TGlobal.GetInstance.EmpFantasia);
        DMCliente.frxIMPRIMIR_RECEBIMENTO.variables['vDadosEmpresa']:= TGlobal.GetInstance.EmpEndereco + ', ' +
                                                                    TGlobal.GetInstance.EmpNumero   + sLineBreak +
                                                                    TGlobal.GetInstance.CidNome     + ' - ' +
                                                                    TGlobal.GetInstance.EstSigla    + ' - ' +
                                                                    TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) + sLineBreak +
                                                                    TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone);
        // Mostrar opção para escolher a impressora
        if (DMCliente.fdqryCLIENTE_CONFIGCLIC_MOSTRAR_IMP.AsString = 'N') then
          DMCliente.frxIMPRIMIR_RECEBIMENTO.PrintOptions.ShowDialog := False
        else
          DMCliente.frxIMPRIMIR_RECEBIMENTO.PrintOptions.ShowDialog := True;

        // Mostrar Preview
        if (DMCliente.fdqryCLIENTE_CONFIGCLIC_MOSTRAR_PREVIEW.AsString = 'N') then
        begin
          DMCliente.frxIMPRIMIR_RECEBIMENTO.PrepareReport();
          DMCliente.frxIMPRIMIR_RECEBIMENTO.Print;
        end
        else
          DMCliente.frxIMPRIMIR_RECEBIMENTO.ShowReport();
      end;
    finally
      DMCliente.fdqryIMPRIMIR_RECEBIMENTO.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure ImprimirRecebimentoClienteItensFast();
begin
  if (DMCliente.fdmmtImprimeItensCompras.RecordCount > 0) then
  begin
    try
      if FileExists(DMCliente.fdqryCLIENTE_CONFIGCLIC_ARQUIVO_IMPRESSAO.AsString) then
      begin
        // Abro o arquivo para impressão
        with DMCliente.frxImprimirItensRecibo do
        begin
          Clear;
          LoadFromFile(DMCliente.fdqryCLIENTE_CONFIGCLIC_ARQUIVO_IMPRESSAO.AsString);
          variables['vEmpresa']:= QuotedStr(TGlobal.GetInstance.EmpFantasia);
          variables['vDadosEmpresa']:= TGlobal.GetInstance.EmpEndereco + ', ' +
                                       TGlobal.GetInstance.EmpNumero   + sLineBreak +
                                       TGlobal.GetInstance.CidNome     + ' - ' +
                                       TGlobal.GetInstance.EstSigla    + ' - ' +
                                       TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) + sLineBreak +
                                       TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone);

          // Mostrar opção para escolher a impressora
          if (DMCliente.fdqryCLIENTE_CONFIGCLIC_MOSTRAR_IMP.AsString = 'N') then
            PrintOptions.ShowDialog := False
          else
            PrintOptions.ShowDialog := True;

          // Mostrar Preview
          if (DMCliente.fdqryCLIENTE_CONFIGCLIC_MOSTRAR_PREVIEW.AsString = 'N') then
          begin
            PrepareReport();
            Print;
          end
          else
            ShowReport();
        end;
      end
      else
      begin
        MessageDlg('Impressão não configurada. Faltando o arquivo (.fr3).',  mtError, [mbOK], 0);
      end;
    finally
      DMCliente.fdqryIMPRIMIR_RECEBIMENTO.Close;
    end;
  end;
end;


function SelecionaItensComprasRecebimentos(pCliente: Integer; pRegistros: TCxGridDBTableView): Integer;
var
  Query: TFDQuery;
  vFiltro: string;
begin
  Result := 0;

  vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE. FILTRANDO ITENS COMPRADOS...', 0);

  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMCliente.fdtrnsCliente;

  //Liberando Memory table
  DMCliente.fdmmtImprimeItensCompras.Close;
  DMCliente.fdmmtImprimeItensCompras.Open;
  DMCliente.fdmmtImprimeItensCompras.EmptyDataSet;

  vFiltro := UClassCliente.MontarFiltroIN(pRegistros, 'REC_ID');

  //Filtro os recebimentos marcados
  UClassCliente.AbrirQueryImprimirRecebimento(pCliente, vFiltro);

  try
    with DMCliente do
    begin
      if (fdqryIMPRIMIR_RECEBIMENTO.RecordCount > 0) then
      begin
        fdqryIMPRIMIR_RECEBIMENTO.First;
        while not (fdqryIMPRIMIR_RECEBIMENTO.Eof) do
        begin
          Query.Close;
          Query.SQL.Clear;
          Query.SQL.Add('select                                                                                                                               ');
          Query.SQL.Add('  pcc_dt_emissao,                                                                                                                    ');
          Query.SQL.Add('  pcc_produto,                                                                                                                       ');
          Query.SQL.Add('  pcc_descricao,                                                                                                                     ');
          Query.SQL.Add('  sum(coalesce(pcc_quantidade, 0)) as pcc_quantidade,                                                                                ');
          Query.SQL.Add('  sum(coalesce(pcc_vlr_unitario, 0)) as pcc_vlr_unitario,                                                                            ');
          Query.SQL.Add('  sum(coalesce(pcc_vlr_item, 0)) as pcc_vlr_item                                                                                     ');
          Query.SQL.Add('from sp_produto_comprado_cliente(:pEmpresa, :pCodigo, :pIdOrigem, :pFiltrarCP, :pFiltrarOR, :pFiltrarPV) ');
          Query.SQL.Add('group by pcc_dt_emissao,                                                                                                             ');
          Query.SQL.Add('         pcc_produto,                                                                                                                ');
          Query.SQL.Add('         pcc_descricao                                                                                                               ');
          Query.ParamByName('pEmpresa').AsInteger  := TGlobal.GetInstance.EmpId;
          Query.ParamByName('pCodigo').AsInteger   := fdqryIMPRIMIR_RECEBIMENTOREC_CLIENTE.AsInteger;
          Query.ParamByName('pIdOrigem').AsInteger := fdqryIMPRIMIR_RECEBIMENTOREC_ID_ORIGEM.AsInteger;
          Query.ParamByName('pFiltrarCP').AsString := IfThen(fdqryIMPRIMIR_RECEBIMENTOREC_ORIGEM.AsString = 'CP.FISCAL', 'S', 'N');
          Query.ParamByName('pFiltrarOR').AsString := IfThen(fdqryIMPRIMIR_RECEBIMENTOREC_ORIGEM.AsString = 'ORCAMENTO', 'S', 'N');
          Query.ParamByName('pFiltrarPV').AsString := IfThen(fdqryIMPRIMIR_RECEBIMENTOREC_ORIGEM.AsString = 'VENDA', 'S', 'N');
          Query.Open;
          if (Query.RecordCount > 0) then
          begin
            while not (Query.Eof) do
            begin
              with DMCliente do
              begin
                if not(fdmmtImprimeItensCompras.Locate('ORIGEM; ID_ORIGEM; CODIGO', VarArrayOf([fdqryIMPRIMIR_RECEBIMENTOREC_ORIGEM.AsString,
                                                                                                fdqryIMPRIMIR_RECEBIMENTOREC_ID_ORIGEM.AsInteger,
                                                                                                Query.FieldByName('pcc_produto').AsInteger]), []))
                then
                begin
                  fdmmtImprimeItensCompras.Insert;
                    fdqryImprimeItensComprasDT_EMISSAO.AsDateTime     := fdqryIMPRIMIR_RECEBIMENTOREC_DT_LANCAMENTO.AsDateTime;
                    fdqryImprimeItensComprasORIGEM.AsString           := fdqryIMPRIMIR_RECEBIMENTOREC_ORIGEM.AsString;
                    fdqryImprimeItensComprasID_ORIGEM.AsInteger       := fdqryIMPRIMIR_RECEBIMENTOREC_ID_ORIGEM.AsInteger;
                    fdqryImprimeItensComprasCODIGO.AsInteger          := Query.FieldByName('pcc_produto').AsInteger;
                    fdqryImprimeItensComprasDESCRICAO.AsString        := Query.FieldByName('pcc_descricao').AsString;
                    fdqryImprimeItensComprasQUANTIDADE.AsCurrency     := Query.FieldByName('pcc_quantidade').AsCurrency; {Se usar o valor unitário observa-se diferença no total do item devido a descontos}
                    fdqryImprimeItensComprasVALOR_UNITARIO.AsCurrency := Query.FieldByName('pcc_vlr_item').AsCurrency / Query.FieldByName('pcc_quantidade').AsCurrency;
                    fdqryImprimeItensComprasVALOR_TOTAL.AsCurrency    := Query.FieldByName('pcc_vlr_item').AsCurrency;
                  fdmmtImprimeItensCompras.Post;
                  fdmmtImprimeItensCompras.Refresh;
                end;
              end;
              Query.Next;
            end;
          end
          else
          begin
            with DMCliente do
            begin
              UClassCliente.BuscaDadosRecebimento(fdqryIMPRIMIR_RECEBIMENTOREC_ID.AsInteger);
              fdmmtImprimeItensCompras.Insert;
                fdqryImprimeItensComprasDT_EMISSAO.AsDateTime     := fdqryIMPRIMIR_RECEBIMENTOREC_DT_LANCAMENTO.AsDateTime;
                fdqryImprimeItensComprasORIGEM.AsString           := fdqryIMPRIMIR_RECEBIMENTOREC_ORIGEM.AsString;
                fdqryImprimeItensComprasID_ORIGEM.AsInteger       := fdqryIMPRIMIR_RECEBIMENTOREC_ID.AsInteger;
                fdqryImprimeItensComprasCODIGO.AsInteger          := 9999;
                fdqryImprimeItensComprasDESCRICAO.AsString        := vDescRecebimento;
                fdqryImprimeItensComprasQUANTIDADE.AsCurrency     := 1;
                fdqryImprimeItensComprasVALOR_UNITARIO.AsCurrency := fdqryIMPRIMIR_RECEBIMENTOVALOR_ABERTO.AsCurrency;
                fdqryImprimeItensComprasVALOR_TOTAL.AsCurrency    := fdqryIMPRIMIR_RECEBIMENTOVALOR_ABERTO.AsCurrency;
              fdmmtImprimeItensCompras.Post;
              fdmmtImprimeItensCompras.Refresh;
            end;

          end;
          fdqryIMPRIMIR_RECEBIMENTO.Next;
        end;
      end;
    end;
  finally
    DMCliente.fdmmtImprimeItensCompras.Refresh;
    Result := DMCliente.fdmmtImprimeItensCompras.RecordCount;
    FreeAndNil(Query);
    FreeAndNil(vHint);
  end;
end;

procedure BuscaDadosRecebimento(pRecebimento: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCliente.fdtrnsCliente;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                                            ');
    Query.SQL.Add('     coalesce(tb_bordero_recebimento.bdr_valor_total_receber, 0) as bdr_valor_total_receber,       ');
    Query.SQL.Add('     coalesce(tb_bordero_recebimento.bdr_valor_recebido_total, 0) as bdr_valor_recebido_total,     ');
    Query.SQL.Add('     (coalesce(tb_bordero_recebimento.bdr_valor_total_receber, 0) - coalesce(tb_bordero_recebimento.bdr_valor_recebido_total, 0)) as bdr_valor_restante  ');
    Query.SQL.Add(' from tb_recebimento_item                                                                          ');
    Query.SQL.Add('    left outer join tb_bordero_recebimento on (tb_recebimento_item.rit_empresa = tb_bordero_recebimento.bdr_empresa) and (tb_recebimento_item.rit_origem_numero = tb_bordero_recebimento.bdr_id) ');
    Query.SQL.Add(' where                                                                                             ');
    Query.SQL.Add('    (                                                                                              ');
    Query.SQL.Add('       (tb_recebimento_item.rit_empresa = :rit_empresa)                                            ');
    Query.SQL.Add('    and                                                                                            ');
    Query.SQL.Add('       (tb_recebimento_item.rit_recebimento = :rit_recebimento)                                    ');
    Query.SQL.Add('    )                                                                                              ');
    Query.ParamByName('rit_empresa').AsInteger     := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rit_recebimento').AsInteger := pRecebimento;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vDescRecebimento := 'DEBITO: ' + FormatCurr('#,##0.00', Query.FieldByName('bdr_valor_total_receber').AsCurrency) + ' ' +
                          'PAGO: ' + FormatCurr('#,##0.00', Query.FieldByName('bdr_valor_recebido_total').AsCurrency);
    end
    else
    if not(DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_DESCRICAO_RESTANTE.AsString = EmptyStr) then
      vDescRecebimento := DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_DESCRICAO_RESTANTE.AsString
    else
      vDescRecebimento := 'COMPRA EFETUADA';
  finally
    FreeAndNil(Query);
  end;
end;

procedure PreparaPosPrinter;
begin
  DMCliente.ACBrPrinter.Desativar;
  DMCliente.ACBrPrinter.Modelo := TACBrPosPrinterModelo(TGlobal.GetInstance.ImpModeloPosPrinter);
  DMCliente.ACBrPrinter.Porta  := TGlobal.GetInstance.ImpPadraoPosPrinter;
  DMCliente.ACBrPrinter.Ativar;
end;

//Financeiro
// Financeiro
procedure AbrirQueryBorderoRecebimento();
begin
  // Abrir Query para manutenção do Recebimento
  DMCliente.fdqryTB_BORDERO_REC.Close;
  DMCliente.fdqryTB_BORDERO_REC.ParamByName('bdr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCliente.fdqryTB_BORDERO_REC.Open;
end;

procedure AbrirQueryImprimirRecebimento(pCliente: Integer; pFiltro: string);
var
  SqlPadrao: String;
begin
 if (SqlPadrao = EmptyStr) then
    SqlPadrao := TGlobal.GetInstance.RetornarCorpoSqlNovo(DMCliente.fdqryIMPRIMIR_RECEBIMENTO);

  DMCliente.fdqryIMPRIMIR_RECEBIMENTO.SQL.Clear;
  DMCliente.fdqryIMPRIMIR_RECEBIMENTO.SQL.Add(SqlPadrao);

  DMCliente.fdqryIMPRIMIR_RECEBIMENTO.SQL.Add(' where                                                  ');
  DMCliente.fdqryIMPRIMIR_RECEBIMENTO.SQL.Add('   (                                                    ');
  DMCliente.fdqryIMPRIMIR_RECEBIMENTO.SQL.Add('      (tb_recebimento.rec_empresa = :rec_empresa)       ');
  DMCliente.fdqryIMPRIMIR_RECEBIMENTO.SQL.Add('   and                                                  ');
  DMCliente.fdqryIMPRIMIR_RECEBIMENTO.SQL.Add('      (tb_recebimento.rec_cliente = :rec_cliente)       ');
  DMCliente.fdqryIMPRIMIR_RECEBIMENTO.SQL.Add('   and                                                  ');
  DMCliente.fdqryIMPRIMIR_RECEBIMENTO.SQL.Add('      (tb_recebimento.rec_status in (''AB'',''PB''))    ');
  DMCliente.fdqryIMPRIMIR_RECEBIMENTO.SQL.Add('   and                                                  ');
  DMCliente.fdqryIMPRIMIR_RECEBIMENTO.SQL.Add('      (' + pFiltro + ')                                 ');
  DMCliente.fdqryIMPRIMIR_RECEBIMENTO.SQL.Add('   )                                                    ');
  DMCliente.fdqryIMPRIMIR_RECEBIMENTO.SQL.Add(' order by tb_recebimento.rec_dt_vencimento              ');


  DMCliente.fdqryIMPRIMIR_RECEBIMENTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCliente.fdqryIMPRIMIR_RECEBIMENTO.ParamByName('rec_cliente').AsInteger := pCliente;

  DMCliente.fdqryIMPRIMIR_RECEBIMENTO.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMCliente.fdqryIMPRIMIR_RECEBIMENTO.Open;
end;

procedure MarcarRecebimentos(str: string);
var
  registro: TBookmark;
begin
  if not(DMCliente.fdqryLISTA_REC_ABERTO.active) then
    exit;
  registro := DMCliente.fdqryLISTA_REC_ABERTO.GetBookmark;
  try
    DMCliente.fdqryLISTA_REC_ABERTO.First;
    while not(DMCliente.fdqryLISTA_REC_ABERTO.Eof) do
    begin
      DMCliente.fdqryLISTA_REC_ABERTO.Edit;
      DMCliente.fdqryLISTA_REC_ABERTOREC_SELECIONADO.AsString := str;
      DMCliente.fdqryLISTA_REC_ABERTO.Post;
      DMCliente.fdqryLISTA_REC_ABERTO.Next
    end;
  finally
    if (Registro <> nil) and (DMCliente.fdqryLISTA_REC_ABERTO.RecordCount > 0) then
    begin
      DMCliente.fdqryLISTA_REC_ABERTO.GotoBookmark(Registro);
      DMCliente.fdqryLISTA_REC_ABERTO.FreeBookmark(Registro);
    end;
    DMCliente.fdqryLISTA_REC_ABERTO.EnableControls;
  end;
end;

procedure AtualizarCobrarJurosCliente(pRecebimento: integer; pValor: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DmCliente.fdtrnsCliente;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_recebimento                             ');
    Query.SQL.Add(' set tb_recebimento.rec_cobrar_juros = :pValor     ');
    Query.SQL.Add(' where                                             ');
    Query.SQL.Add('     (tb_recebimento.rec_empresa = :rec_empresa)   ');
    Query.SQL.Add('   and                                             ');
    Query.SQL.Add('     (tb_recebimento.rec_id = :rec_id)             ');
    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_id').AsInteger := pRecebimento;
    Query.ParamByName('pValor').AsString := pValor;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

function VerificarSelecao(pSituacao: String; pRegistros: TCxGridDBTableView; pItens: boolean): Boolean;
var
  registro, vPessoaControle, vContaControle, I, vPSPControle: Integer;
  vValue: Variant;
  vClienteDiferente: Boolean;
  objRecebimento: TRecebimento;
  vDescricaoTipo: String;
begin
  Result := False;

  if not(pRegistros.Controller.SelectedRecordCount > 0) then
    raise Exception.Create('Nenhum recebimento foi selecionado');

  Result := True;

  try
    if (pSituacao <> EmptyStr) then
    begin
      for I := 0 to pRegistros.Controller.SelectedRecordCount - 1 do
      begin
        vValue    := pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('REC_ID').Index];
        objRecebimento := UClassRecebimento.RetornaDadosRecebimento(vValue, Date);

        if (I = 0) then
          vPessoaControle := objRecebimento.RecCliente;

        // Se for receber
        if (pSituacao = 'RECEBER') then
        begin

          // Precisa estar em Aberto
          if (objRecebimento.RecAberto <> 'S') then
          begin
            Result := False;
            try
              raise Exception.Create(
                'Recebimentos devem estar em Aberto!' + sLineBreak +
                'Recebimento: ' + IntToStr(objRecebimento.RecId)
              );
            except
              on E: Exception do
                Application.MessageBox(
                  PChar(E.Message),
                  'ATENÇÃO', // 👈 título aqui
                  MB_ICONERROR
                );
            end;
          end;

          // Vencimento > do que a emissao
          if (objRecebimento.RecDtVencimento < objRecebimento.RecDtEmissao) then
          begin
            Result := False;
            try
              raise Exception.Create(
                'Recebimentos com data de Vencimento Maior do que a de Emissão!' + sLineBreak +
                'Recebimento: ' + IntToStr(objRecebimento.RecId)
              );
            except
              on E: Exception do
                Application.MessageBox(
                  PChar(E.Message),
                  'ATENÇÃO', // 👈 título aqui
                  MB_ICONERROR
                );
            end;
          end;

          // nao baixar tipo boleto
          if not(pItens) then
          begin
            if (objRecebimento.RecTIPO = 'BL') or (objRecebimento.RecStatus = 'BL') then
            begin
              Result := False;
              try
                raise Exception.Create(
                  'Recebimento tipo Boleto Bancário não pode ser baixado!' + sLineBreak +
                  'Recebimento: ' + IntToStr(objRecebimento.RecId)
                );
              except
                on E: Exception do
                  Application.MessageBox(
                    PChar(E.Message),
                    'ATENÇÃO', // 👈 título aqui
                    MB_ICONERROR
                  );
              end;

              break;
            end;
          end;

          // nao baixar tipo PIX
          if (objRecebimento.RecTIPO = 'PX') then
          begin
            Result := False;
            raise Exception.Create('Recebimento tipo Pix não pode ser baixado! Cancele ou Baixe pelo controle de Cobranças Pix!'+ sLineBreak +
                                   'Recebimento: ' + IntToStr(objRecebimento.RecId));
            break;
          end;

        end;
      end;
    end;

  finally
    FreeAndNil(objRecebimento);
  end;
end;

// Incluir Bordero Recebimento e add recebimentos selecionados
procedure IncluirBorderoRecebimentoNovo(pRegistros: TCxGridDBTableView);
var
  AberturaBordero: TParametro;
  registro, I, vDias: Integer;
  vValue: Variant;
  vCobrarJuros: Boolean;
begin
  if not(pRegistros.Controller.SelectedRecordCount > 0) then
    raise Exception.Create('Nenhum recebimento foi selecionado');

  registro :=  DMCliente.fdqryLISTA_REC_ABERTOREC_ID.AsInteger;
  DMCliente.fdqryLISTA_REC_ABERTO.DisableControls;
  try
    AberturaBordero.pInteger01 := 0;
    UClassBorderoRecebimento.IniciarCadastro('I', AberturaBordero);
    try
      AberturaBordero.pInteger01 := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger;

      for I := 0 to pRegistros.Controller.SelectedRecordCount - 1 do
      begin
        vValue    := pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('REC_ID').Index];
        DMCliente.fdqryLISTA_REC_ABERTO.Locate('rec_id', vValue);
        if (I = 0) then
          DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CLIENTE.AsInteger := DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger;

        vCobrarJuros := DMCliente.fdqryLISTA_REC_ABERTOREC_COBRAR_JUROS.AsString = 'S';
        //vDias := DMCliente.fdqryLISTA_REC_ABERTOFC_DIAS_ATRASO.AsInteger;

        if (vDias <= TGlobal.GetInstance.EmpcRecCarenciaDias) then
          vCobrarJuros := False;

        if (vCobrarJuros) Then
          UClassBorderoRecebimento.IncluirBorderoRecebimentoItemNovo(DMCliente.fdqryLISTA_REC_ABERTOREC_ID.AsInteger,
                                                               DMCliente.fdqryLISTA_REC_ABERTOVALOR_ABERTO.AsCurrency,
                                                               iif(vDias > 0, DMCliente.fdqryLISTA_REC_ABERTOREC_VALOR_MULTA.AsFloat, 0),
                                                               DMCliente.fdqryLISTA_REC_ABERTOJUROS_ABERTO.AsCurrency)
        else
          UClassBorderoRecebimento.IncluirBorderoRecebimentoItemNovo(DMCliente.fdqryLISTA_REC_ABERTOREC_ID.AsInteger,
                                                               DMCliente.fdqryLISTA_REC_ABERTOVALOR_ABERTO.AsCurrency,
                                                               0,0);
      end;
    finally
      UClassBorderoRecebimento.FinalizarCadastro('CON', 'I');
    end;

    FrmManBorderoRecebimento := TFrmManBorderoRecebimento.Create(nil, 'A', AberturaBordero);
    try
      FrmManBorderoRecebimento.ShowModal;
    finally
      FreeAndNil(FrmManBorderoRecebimento);
    end;
  finally
    DMCliente.fdqryLISTA_REC_ABERTO.Locate('rec_id', registro);
    DMCliente.fdqryLISTA_REC_ABERTO.EnableControls;
  end;
end;

function MontarFiltroIN(pRegistros: TcxGridDBTableView; const ACampo: string): string;
var
  i: Integer;
  vLista: string;
begin
  vLista := '';

  for i := 0 to pRegistros.Controller.SelectedRowCount - 1 do
  begin
    if vLista <> '' then
      vLista := vLista + ',';

    vLista := vLista +
      VarToStr(
        pRegistros.Controller.SelectedRows[i].Values[
          pRegistros.GetColumnByFieldName(ACampo).Index
        ]
      );
  end;

  if vLista = '' then
    raise Exception.Create('Nenhum registro selecionado.');

  Result := 'tb_recebimento.rec_id IN (' + vLista + ')';
end;
end.
