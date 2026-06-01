unit UClassProduto;

interface

uses UClassGlobal, UDMProduto, DB, FireDAC.Comp.Client, UDMBase, SysUtils,
  UClassProdGrupo, UClassProdMarca, UClassProdSubGrupo,
  UClassProdLigacao, UClassProdCor, Controls;

Type
  TProdutoVeiculo = Class
  Protected
    FPrdvProduto         : Integer;
    FPrdvTipoVeiculo     : Integer;
    FPrdvEspecieVeiculo  : Integer;
    FPrdvMarcaModelo     : string;
    FPrdvTipoCombustivel : string;

    FPrdvPotencia        : string;
    FPrdvCilindradas     : string;
    FPrdvCmt             : Currency;
    FPrdvLotacao         : Integer;
    FPrdvDistEntreEixos  : string;

  Published
    property PrdvProduto         :   Integer   read FPrdvProduto         write FPrdvProduto        ;
    property PrdvTipoVeiculo     :   Integer   read FPrdvTipoVeiculo     write FPrdvTipoVeiculo    ;
    property PrdvEspecieVeiculo  :   Integer   read FPrdvEspecieVeiculo  write FPrdvEspecieVeiculo ;
    property PrdvMarcaModelo     :   string    read FPrdvMarcaModelo     write FPrdvMarcaModelo    ;
    property PrdvTipoCombustivel :   string    read FPrdvTipoCombustivel write FPrdvTipoCombustivel;
    property PrdvPotencia        :   string    read FPrdvPotencia        write FPrdvPotencia       ;
    property PrdvCilindradas     :   string    read FPrdvCilindradas     write FPrdvCilindradas    ;
    property PrdvCmt             :   Currency  read FPrdvCmt             write FPrdvCmt            ;
    property PrdvLotacao         :   Integer   read FPrdvLotacao         write FPrdvLotacao        ;
    property PrdvDistEntreEixos  :   string    read FPrdvDistEntreEixos  write FPrdvDistEntreEixos ;
  End;

  TProdutoVeicChassi = Class
  Protected
    FPvchEmpresa          : Integer;
    FPvchProduto          : Integer;
    FPvchChassi           : String;
    FPvchProdCor          : Integer;
    FPvchCondicaoChassi   : string;
    FPvchCorDenatran      : String;
    FPvchCorMontadora     : string;
    FPvchCorDescricao     : string;
    FPvchTipoPintura      : string;
    FPvchAnoFabricacao    : Integer;
    FPvchAnoModelo        : Integer;
    FPvchSerie            : string;
    FPvchNumeroMotor      : string;
    FPvchStatus           : string;
    FPvchOrigem           : string;
    FPvchOrigemNumero     : Integer;
    FPvchSaida            : string;
    FPvchSaidaNumero      : Integer;
    FPvchDtSaida          : TDate;
    FPvchDtOrigem         : TDate;

  Published
    property PvchProduto          :   Integer read FPvchProduto        write  FPvchProduto         ;
    property PvchChassi           :   String  read FPvchChassi         write  FPvchChassi          ;
    property PvchProdCor          :   Integer read FPvchProdCor        write  FPvchProdCor         ;
    property PvchCondicaoChassi   :   string  read FPvchCondicaoChassi write  FPvchCondicaoChassi  ;
    property PvchCorDenatran      :   string  read FPvchCorDenatran    write  FPvchCorDenatran     ;
    property PvchCorMontadora     :   string  read FPvchCorMontadora   write  FPvchCorMontadora    ;
    property PvchCorDescricao     :   string  read FPvchCorDescricao   write  FPvchCorDescricao    ;
    property PvchTipoPintura      :   string read FPvchTipoPintura    write  FPvchTipoPintura     ;
    property PvchAnoFabricacao    :   Integer read FPvchAnoFabricacao  write  FPvchAnoFabricacao   ;
    property PvchAnoModelo        :   Integer read FPvchAnoModelo      write  FPvchAnoModelo       ;
    property PvchSerie            :   string  read FPvchSerie          write  FPvchSerie           ;
    property PvchNumeroMotor      :   string  read FPvchNumeroMotor    write  FPvchNumeroMotor     ;
    property PvchStatus           :   string  read FPvchStatus         write  FPvchStatus          ;
    property PvchOrigem           :   string  read FPvchOrigem         write  FPvchOrigem          ;
    property PvchOrigemNumero     :   integer read FPvchOrigemNumero   write  FPvchOrigemNumero    ;
    property PvchSaida            :   string  read FPvchSaida          write  FPvchSaida           ;
    property PvchSaidaNumero      :   integer read FPvchSaidaNumero    write  FPvchSaidaNumero     ;
  End;

  TProdutoTributo = Class
  Protected
    FPrdtProduto         : integer;
    FPrdtTipoProduto     : string;
    FPrdtIcmsCst         : string;
    FPrdtIcmsAliq        : Currency;
    FPrdtIcmsModBC       : string;
    FPrdtIcmsRedBC       : Currency;
    FPrdtIcmsStAliq      : Currency;
    FPrdtIcmsStModBC     : string;
    FPrdtIcmsStRedBC     : Currency;
    FPrdtIpiCst          : string;
    FPrdtIpiAliq         : Currency;
    FPrdtPisCstSai       : string;
    FPrdtPisNat          : string;
    FPrdtPisAliqSai      : Currency;
    FPrdtPisCstEnt       : string;
    FPrdtPisAliqEnt      : Currency;
    FPrdtConfinsCstSai   : string;
    FPrdtConfinsNat      : string;
    FPrdtConfinsAliqSai  : Currency;
    FPrdtConfinsCstEnt   : string;
    FPrdtConfinsAliqEnt  : Currency;
    FPrdtIcmsOrigem      : string;
    FPrdtIcmsCsosn       : string;
    FPrdtIcmsAliqCred    : Currency;
    FPrdtIcmsMVA         : Currency;
    FPrdtTributacaoECF   : string;
    FPrdtGrupoTrib       : integer;
    FPrdtCest            : string;

  Published
    property PrdtProduto         : integer  read FPrdtProduto                 write FPrdtProduto;
    property PrdtTipoProduto     : string   read FPrdtTipoProduto             write FPrdtTipoProduto;
    property PrdtIcmsCst         : string   read FPrdtIcmsCst                 write FPrdtIcmsCst;
    property PrdtIcmsAliq        : Currency read FPrdtIcmsAliq                write FPrdtIcmsAliq;

    property PrdtIcmsModBC       : string   read FPrdtIcmsModBC     write FPrdtIcmsModBC  ;
    property PrdtIcmsRedBC       : Currency read FPrdtIcmsRedBC     write FPrdtIcmsRedBC  ;
    property PrdtIcmsStAliq      : Currency read FPrdtIcmsStAliq    write FPrdtIcmsStAliq ;
    property PrdtIcmsStModBC     : string   read FPrdtIcmsStModBC   write FPrdtIcmsStModBC;
    property PrdtIcmsStRedBC     : Currency read FPrdtIcmsStRedBC   write FPrdtIcmsStRedBC;

    property PrdtIpiCst          : string   read FPrdtIpiCst                  write FPrdtIpiCst;
    property PrdtIpiAliq         : Currency read FPrdtIpiAliq                 write FPrdtIpiAliq;
    property PrdtPisCstSai       : string   read FPrdtPisCstSai               write FPrdtPisCstSai;
    property PrdtPisNat          : string   read FPrdtPisNat                  write FPrdtPisNat;
    property PrdtPisAliqSai      : Currency read FPrdtPisAliqSai              write FPrdtPisAliqSai;
    property PrdtPisCstEnt       : string   read FPrdtPisCstEnt               write FPrdtPisCstEnt;
    property PrdtPisAliqEnt      : Currency read FPrdtPisAliqEnt              write FPrdtPisAliqEnt;
    property PrdtConfinsCstSai   : string   read FPrdtConfinsCstSai           write FPrdtConfinsCstSai;
    property PrdtConfinsNat      : string   read FPrdtConfinsNat              write FPrdtConfinsNat;
    property PrdtConfinsAliqSai  : Currency read FPrdtConfinsAliqSai          write FPrdtConfinsAliqSai;
    property PrdtConfinsCstEnt   : string   read FPrdtConfinsCstEnt           write FPrdtConfinsCstEnt;
    property PrdtConfinsAliqEnt  : Currency read FPrdtConfinsAliqEnt          write FPrdtConfinsAliqEnt;
    property PrdtIcmsOrigem      : string   read FPrdtIcmsOrigem              write FPrdtIcmsOrigem;
    property PrdtIcmsCsosn       : string   read FPrdtIcmsCsosn               write FPrdtIcmsCsosn;
    property PrdtIcmsAliqCred    : Currency read FPrdtIcmsAliqCred            write FPrdtIcmsAliqCred;
    property PrdtIcmsMVA         : Currency read FPrdtIcmsMVA                 write FPrdtIcmsMVA;
    property PrdtTributacaoECF   : string   read FPrdtTributacaoECF           write FPrdtTributacaoECF;
    property PrdtGrupoTrib       : integer  read FPrdtGrupoTrib               write FPrdtGrupoTrib;
    property PrdtCest            : string   read FPrdtCest                    write FPrdtCest;
  End;

  TProdutoGrade = Class
  Protected
    FPrdgProduto         : integer;
    FPrdgGrade           : integer;
    FPrdgReferencia      : string;
    FPrdgDescGrade       : string;
  Published
    property PrdgProduto        : integer  read FPrdgProduto     write FPrdgProduto;
    property PrdgGrade          : integer  read FPrdgGrade       write FPrdgGrade;
    property PrdgReferencia     : string   read FPrdgReferencia  write FPrdgReferencia;
    property PrdgDescGrade      : string   read FPrdgDescGrade   write FPrdgDescGrade;
  End;

  TProduto = Class
  Protected
    FPrdID          : Integer;
    FPrdCodBarras   : string;
    FPrdDescricao   : string;
    FPrdReferencia  : string;
    FPrdGrupo       : Integer;
    FPrdSubGrupo    : Integer;
    FPrdMarca       : Integer;
    FPrdUNCompra    : string;
    FPrdPrecoCusto  : Currency;
    FPrdUNVenda     : string;
    FPrdPrecoVenda  : Currency;
    FPrdPesoLiquido : Currency;
    FPrdPesoBruto   : Currency;
    FPrdMetragemCubica : Currency;
    FPrdStatus      : string;
    FPrdFoto        : string;
    FPrdNCM         : string;
    FPrdTipoProduto : string;
    FPrdEstoque     : Currency;
    FPrdCalculaComissao : string;
    FPrdPercentualComissao : Currency;
    FPrdCaixaMaster : Currency;
    FPrdEstoqueMinimo: Currency;
    FPrdDtIniProm   : TDate;
    FPrdDtFimProm   : TDate;
    FPrdValorProm   : Currency;
    FPrdObsItem     : String;
    FPrdAplicaDesconto : string;
    FPrdControlaEstoque: string;
    FPrdProdVeiculo : TProdutoVeiculo;
    FPrdProdTributo : TProdutoTributo;
    // Campos para auxiliar na Venda do produto
    FPrdFatorConv : string;
    FPrdQtdeConversao : Currency;
    FPrdQtdeEstoque : Currency;

  Published
    property PrdID          : Integer  read FPrdID          write FPrdID         ;
    property PrdCodBarras   : string   read FPrdCodBarras   write FPrdCodBarras  ;
    property PrdDescricao   : string   read FPrdDescricao   write FPrdDescricao  ;
    property PrdReferencia  : string   read FPrdReferencia  write FPrdReferencia  ;
    property PrdGrupo       : Integer  read FPrdGrupo       write FPrdGrupo      ;
    property PrdSubGrupo    : Integer  read FPrdSubGrupo    write FPrdSubGrupo   ;
    property PrdMarca       : Integer  read FPrdMarca       write FPrdMarca      ;
    property PrdUNCompra    : string   read FPrdUNCompra    write FPrdUNCompra   ;
    property PrdPrecoCusto  : Currency read FPrdPrecoCusto  write FPrdPrecoCusto ;
    property PrdUNVenda     : string   read FPrdUNVenda     write FPrdUNVenda    ;
    property PrdPrecoVenda  : Currency read FPrdPrecoVenda  write FPrdPrecoVenda ;
    property PrdPesoLiquido : Currency read FPrdPesoLiquido  write FPrdPesoLiquido ;
    property PrdPesoBruto   : Currency read FPrdPesoBruto  write FPrdPesoBruto ;
    property PrdMetragemCubica : Currency read FPrdMetragemCubica  write FPrdMetragemCubica ;
    property PrdStatus      : string   read FPrdStatus      write FPrdStatus     ;
    property PrdFoto        : string   read FPrdFoto        write FPrdFoto       ;
    property PrdNCM         : string   read FPrdNCM         write FPrdNCM        ;
    property PrdTipoProduto : string   read FPrdTipoProduto write FPrdTipoProduto;
    property PrdEstoque     : Currency read FPrdEstoque  write FPrdEstoque ;
    property PrdEstoqueMinimo : Currency read FPrdEstoqueMinimo  write FPrdEstoqueMinimo ;
    property PrdCaixaMaster : Currency read FPrdCaixaMaster  write FPrdCaixaMaster ;
    property PrdCalculaComissao : string   read FPrdCalculaComissao write FPrdCalculaComissao;
    property PrdPercentualComissao : Currency   read FPrdPercentualComissao write FPrdPercentualComissao;
    property PrdDtIniProm   : TDate read FPrdDtIniProm  write FPrdDtIniProm ;
    property PrdDtFimProm   : TDate read FPrdDtFimProm  write FPrdDtFimProm ;
    property PrdValorProm   : Currency read FPrdValorProm  write FPrdValorProm ;
    property PrdObsItem     : string read FPrdObsItem  write FPrdObsItem ;
    property PrdAplicaDesconto : string read FPrdAplicaDesconto write FPrdAplicaDesconto;
    property PrdControlaEstoque: string read FPrdControlaEstoque write FPrdControlaEstoque;
    property PrdProdVeiculo : TProdutoVeiculo  read FPrdProdVeiculo write FPrdProdVeiculo;
    property PrdProdTributo : TProdutoTributo  read FPrdProdTributo write FPrdProdTributo;
    // Campos para auxiliar na Venda do produto
    property PrdFatorConv     : string read FPrdFatorConv  write FPrdFatorConv ;
    property PrdQtdeConversao : Currency read FPrdQtdeConversao  write FPrdQtdeConversao ;
    property PrdQtdeEstoque   : Currency read FPrdQtdeEstoque  write FPrdQtdeEstoque ;
  End;

  TProdutoItem = Class
  Protected
    FPrdmProduto           : Integer;
    FPrdmSequencia         : Integer;
    FPrdmTipo              : String;
    FPrdmDtMovimento       : TDate;
    FPrdmQuantidade        : Currency;
    FPrdmCustoUN           : Currency;
    FPrdmCusto             : Currency;
    FPrdmOrigemNumero      : Integer;
    FPrdmOrigemItem        : Integer;
    FPrdmOrigemMovimento   : string;
    FPrdmDtLancamento      : TDateTime;
    FPrdmUsuario           : Integer;
    FPrdmProdCor           : Integer;
    FPrdmProdGrade         : Integer;
    FPrdmHistorico         : string;
  Published
    property PrdmProduto         :   Integer   read FPrdmProduto          write FPrdmProduto          ;
    property PrdmSequencia       :   Integer   read FPrdmSequencia        write FPrdmSequencia        ;
    property PrdmTipo            :   String    read FPrdmTipo             write FPrdmTipo             ;
    property PrdmDtMovimento     :   TDate     read FPrdmDtMovimento      write FPrdmDtMovimento      ;
    property PrdmQuantidade      :   Currency  read FPrdmQuantidade       write FPrdmQuantidade       ;
    property PrdmCustoUN         :   Currency  read FPrdmCustoUN          write FPrdmCustoUN          ;
    property PrdmCusto           :   Currency  read FPrdmCusto            write FPrdmCusto            ;
    property PrdmOrigemNumero    :   Integer   read FPrdmOrigemNumero     write FPrdmOrigemNumero     ;
    property PrdmOrigemItem      :   Integer   read FPrdmOrigemItem       write FPrdmOrigemItem       ;
    property PrdmOrigemMovimento :   string    read FPrdmOrigemMovimento  write FPrdmOrigemMovimento  ;
    property PrdmDtLancamento    :   TDateTime read FPrdmDtLancamento     write FPrdmDtLancamento     ;
    property PrdmUsuario         :   Integer   read FPrdmUsuario          write FPrdmUsuario          ;
    property PrdmProdCor         :   Integer   read FPrdmProdCor          write FPrdmProdCor          ;
    property PrdmProdGrade       :   Integer   read FPrdmProdGrade        write FPrdmProdGrade        ;
    property PrdmHistorico       :   string    read FPrdmHistorico        write FPrdmHistorico        ;
  End;

  TProdutoUnidade = Class
  Protected
    FPrduProduto           : Integer;
    FPrduSequencia         : Integer;
    FPrduUnidade           : String;
    FPrduFatorConversao    : String;
    FPrduCodBarras         : String;
    FPrduQuantidade        : Currency;
    FPrduPrecoVenda        : Currency;

  Published
    property PrduProduto         :   Integer   read FPrduProduto           write FPrduProduto         ;
    property PrduSequencia       :   Integer   read FPrduSequencia         write FPrduSequencia       ;
    property PrduUnidade         :   String   read FPrduUnidade            write FPrduUnidade         ;
    property PrduFatorConversao  :   String   read FPrduFatorConversao     write FPrduFatorConversao  ;
    property PrduCodBarras       :   String   read FPrduCodBarras          write FPrduCodBarras  ;
    property PrduQuantidade      :   Currency   read FPrduQuantidade       write FPrduQuantidade      ;
    property PrduPrecoVenda      :   Currency   read FPrduPrecoVenda       write FPrduPrecoVenda      ;
  End;

  TProdutoCodBarras = Class
  Protected
    FPrdcProduto           : Integer;
    FPrdcSequencia         : Integer;
    FPrdcCodBarras         : String;
    FPrdcPrincipal         : String;
    FPrdcConversao         : String;
  Published
    property PrdcProduto    : Integer read FPrdcProduto   write FPrdcProduto;
    property PrdcSequencia  : Integer read FPrdcSequencia write FPrdcSequencia;
    property PrdcCodBarras  : String  read FPrdcCodBarras write FPrdcCodBarras;
    property PrdcPrincipal  : String  read FPrdcPrincipal write FPrdcPrincipal;
    property PrdcConversao  : String  read FPrdcConversao write FPrdcConversao;
  End;

  TProdutoCusto = Class
  Protected
    FPrdcProduto           : Integer;
    FPrducSequencia        : Integer;
    FPrdcDtMovimento       : TDate;
    FPrdcFornecedor        : Integer;
    FPrdcPrecoCusto        : Currency;
    FPrdcPrecoCustoLiq     : Currency;
    FPrdcCustoAdicional    : Currency;
    FPrdcPrecoNota         : Currency;
    FPrdcLucro             : Currency;
    FPrdcPrecoVenda        : Currency;
    FPrdcOrigem            : string;
    FPrdcOrigemID          : Integer;
    FPrdcOrigemItem        : Integer;
    FPrdcAlterarVenda      : string;
    FPrdcSelecionado       : string;
    FPrdcGondola           : string;
    FPrdcPrecoVendaNovo    : Currency;
    FPrdcPrecoCustoNovo    : Currency;
    FPrdcPrecoVendaSug     : Currency;
    FPrdcLucroNovo         : Currency;

  Published
    property PrdcProduto           : Integer    read   FPrdcProduto         write  FPrdcProduto         ;
    property PrducSequencia        : Integer    read   FPrducSequencia      write  FPrducSequencia      ;
    property PrdcDtMovimento       : TDate      read   FPrdcDtMovimento     write  FPrdcDtMovimento     ;
    property PrdcFornecedor        : Integer    read   FPrdcFornecedor      write  FPrdcFornecedor      ;
    property PrdcPrecoCusto        : Currency   read   FPrdcPrecoCusto      write  FPrdcPrecoCusto      ;
    property PrdcPrecoCustoLiq     : Currency   read   FPrdcPrecoCustoLiq   write  FPrdcPrecoCustoLiq   ;
    property PrdcCustoAdicional    : Currency   read   FPrdcCustoAdicional  write  FPrdcCustoAdicional  ;
    property PrdcPrecoNota         : Currency   read   FPrdcPrecoNota       write  FPrdcPrecoNota       ;
    property PrdcLucro             : Currency   read   FPrdcLucro           write  FPrdcLucro           ;
    property PrdcPrecoVenda        : Currency   read   FPrdcPrecoVenda      write  FPrdcPrecoVenda      ;
    property PrdcOrigem            : string     read   FPrdcOrigem          write  FPrdcOrigem          ;
    property PrdcOrigemID          : Integer    read   FPrdcOrigemID        write  FPrdcOrigemID        ;
    property PrdcOrigemItem        : Integer    read   FPrdcOrigemItem      write  FPrdcOrigemItem      ;
    property PrdcAlterarVenda      : string     read   FPrdcAlterarVenda    write  FPrdcAlterarVenda    ;
    property PrdcSelecionado       : string     read   FPrdcSelecionado     write  FPrdcSelecionado     ;
    property PrdcGondola           : string     read   FPrdcGondola         write  FPrdcGondola    ;
    property PrdcPrecoVendaNovo    : Currency   read   FPrdcPrecoVendaNovo  write  FPrdcPrecoVendaNovo  ;
    property PrdcPrecoCustoNovo    : Currency   read   FPrdcPrecoCustoNovo  write  FPrdcPrecoCustoNovo  ;
    property PrdcPrecoVendaSug     : Currency   read   FPrdcPrecoVendaSug   write  FPrdcPrecoVendaSug   ;
    property PrdcLucroNovo         : Currency   read   FPrdcLucroNovo       write  FPrdcLucroNovo       ;

  End;

  TProdTabelaServico = class
  protected
    FPtsEmpresa       : Integer;
    FPtsId            : Integer;
    FPtsProduto       : Integer;
    FPtsSequencia     : Integer;
    FPtsTipoServico   : Integer;
    FPtsValor         : Currency;
  Published
    property PtsEmpresa      : Integer    read   FPtsEmpresa       write  FPtsEmpresa;
    property PtsId           : Integer    read   FPtsId            write  FPtsId;
    property PtsProduto      : Integer    read   FPtsProduto       write  FPtsProduto;
    property PtsSequencia    : Integer    read   FPtsSequencia     write  FPtsSequencia;
    property PtsTipoServico  : Integer    read   FPtsTipoServico   write  FPtsTipoServico;
    property PtsValor        : Currency   read   FPtsValor         write  FPtsValor;
  end;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure AbrirQueryLookup();
  procedure FecharQueryLookup();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure FiltrarQueryProduto(pCodigo, pStatus, pGrupo, pSubGrupo, pMarca, pTipoProd, pChassi :string);
  procedure FiltrarQueryPesquisaProduto(pValor: string; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornarQueryPesquisa(pNormal, pVeiculo, pServico: boolean): TFDQuery;
  function RetornarQueryPesquisaEstoque(pEstoque:string): TFDQuery;
  procedure FecharQueryPesquisa();
  procedure CalcularPrecoVenda();
  procedure CalcularLucro();
  procedure AtualizarStatusProduto(pAcao: string);
  // enviar gondola
  procedure EnviarProdutoGondola(pProduto: Integer);

  //  function RetornarDadosProduto(pProdutoId: Integer; pCodBarras: string): TProduto;
  function RetornarPromocaoQtde(pProdutoId: Integer; pQtde: Currency): Currency;
  function RetornarDadosProduto(pProdutoId: Integer): TProduto;
  function RetornarDadosProdutoFrenteFiscal(pProdutoId: Integer): TProduto;
  function RetornarDadosProdutoUnidade(pProdutoId: Integer; pUN: string): TProdutoUnidade;
  function RetonarProdutoCodBarras(pCodBarras: string): TProdutoCodBarras;
  function RetonarProdutoCodBalanca(pCodBalanca: string): Integer;
  function RetornarDadosProdutoCompraVenda(pProdutoId: Integer): TProduto;
  function RetornarEstoqueProduto(pProdutoId: Integer): Currency;
  function RetornarEstoqueProdutoNF(pProdutoId: Integer): Currency;

  // Codigo Barras
  procedure AbrirQueryCodBarras(pProduto: integer);
  procedure IncluirCodigoBarras(pCodBarras: string);
  function SequencialProdutoCodBarras(pProduto: integer; pTransacao: TFDTransaction): Integer;
  procedure ExcluirCodigoBarrasProduto(pProduto : integer; pCodigoBarras: string = '');

  // Promocao
  procedure AbrirQueryListaPromocao(pProduto: Integer);
  procedure FecharQueryListaPromocao();
  procedure AbrirQueryPromocao(pAbertura: TParametro);
  procedure IniciarCadastroPromocao(Acao: String; pAbertura: TParametro);
  procedure FinalizarCadastroPromocao(Botao, Acao: string);
  function SequencialProdutoPromocao(pProduto: integer; pTransacao: TFDTransaction): Integer;

  // Tributos
  procedure AbrirQueryTributo(pProduto: Integer);
  function RetornarDadosProdutoTributo(pProdutoId: Integer): TProdutoTributo;
  function RetornarDadosProdutoTributoFrenteFiscal(pProdutoId: Integer): TProdutoTributo;

  // Produto Ntricional
  procedure AbrirQueryNutricional(pAbertura: TParametro);
  procedure IncluirProdutoNutricional(pAbertura: TParametro);

  // Produto Movimentaçoes Nota Fiscal
  procedure AbrirQueryMovNF(pProduto: Integer);
  procedure FecharQueryMovimentacaoNF();
  procedure IncluirMovimentacaoProdutoNF(pProdutoMov: TProdutoItem; pTransacao: TFDTransaction);
  function SequencialProdutoMovNF(pProduto: integer; pTransacao: TFDTransaction): Integer;
  procedure ExcluirProdutoMovNF(pProduto: integer);
  procedure ExcluirMovimentacaoEstoqueNF(pOrigem: string; pNumeroOrigem, pItemOrigem: integer; pTransacao: TFDTransaction);

  // Produto Movimentaçoes
  procedure AbrirQueryMov(pProduto: Integer);
  procedure FecharQueryMovimentacao();
  procedure IncluirMovimentacaoProduto(pProdutoMov: TProdutoItem; pTransacao: TFDTransaction);
  function SequencialProdutoMov(pProduto: integer; pTransacao: TFDTransaction): Integer;
  procedure ExcluirProdutoMov(pProduto: integer);
  procedure ExcluirMovimentacaoEstoque(pOrigem: string; pNumeroOrigem, pItemOrigem: integer; pTransacao: TFDTransaction);
  function RetornarEstoqueInicial(pProduto, pProdutoCor: Integer): Currency;
  procedure AtualizarEstoqueInicial(pProduto, pCor: Integer; pNovoEstoque: Currency);

  // Veiculo
  procedure IncluirProdutoVeiculo(pAbertura: TParametro);
  procedure AbrirQueryVeiculo(pAbertura: TParametro);
  function RetornarDadosProdutoVeiculo(pProdutoId: Integer): TProdutoVeiculo;

  // Cores
  procedure AbrirQueryListaCores(pProduto: Integer);
  function VerificarExistenciaCorProduto(pProduto, pCor: Integer; pTransacao: TFDTransaction): Boolean;
  procedure ExcluirCorProduto();
  procedure ExcluirCoresProduto(pProduto: integer);
  procedure IncluirCorProduto(pProdutoMov: TProdutoItem; pTransacao: TFDTransaction);

  // Grade
  procedure AbrirQueryListaGrade(pProduto: Integer);
  procedure AbrirQueryProdGrade(pAbertura: TParametro);
  procedure IniciarCadastroProdGrade(Acao: String; pAbertura: TParametro);
  procedure FinalizarCadastroProdGrade(Botao, Acao: string);
  function AbrirQueryPesquisaGrade(pProduto: Integer): TFDQuery;
  procedure FecharQueryPesquisaGrade;
  function RetornarDadosProdutoGrade(pProdutoId, pGrade: Integer): TProdutoGrade;

  // Chassi
  procedure IncluirChassi(pProdVeicChassi: TProdutoVeicChassi; pTransacao : TFDTransaction);
  procedure AtualizarChassi(pStatus, pSaida: string; pSaidaNumero: Integer; pProdVeicChassi: TProdutoVeicChassi; pTransacao : TFDTransaction);
  procedure ExcluirChassis(pOrigem:string; pOrigemNumero, pProduto: Integer; pTransacao : TFDTransaction);
  procedure AbrirQueryListaChassi(pProduto, pProdutoCor: integer; pStatus: string);
  procedure FecharQueryChassi();
  function RetornarDadosChassi(pProdutoId: Integer; pChassi: string): TProdutoVeicChassi;
  function VeriicarExistenciaChassi(var msg: string; pChassi, pStatus: String): Boolean;
  procedure AbrirQueryProdChassi(pAbertura: TParametro);
  procedure IniciarCadastroProdChassi(Acao: String; pAbertura: TParametro);
  procedure FinalizarCadastroProdChassi(Botao, Acao: string);

  // Unidade Conversão
  procedure AbrirQueryListaUnidades(pProduto: integer);
  procedure AbrirQueryProdUnidade(pAbertura: TParametro);
  procedure IniciarCadastroProdUnidade(Acao: String; pAbertura: TParametro);
  procedure FinalizarCadastroProdUnidade(Botao, Acao: string);
  function SequencialProdutoUnidade(pProduto: integer; pTransacao: TFDTransaction): Integer;
  function RetornarQueryPesquisaUnidade(pProduto: Integer): TFDQuery;
  procedure FecharQueryPesquisaUnidade;
  function VerificarCodBarrasDisponivel(pProduto, pConversao: Integer; pCodBarras: string): Integer;
  function RetornarDadosConvUN(pProduto, pSequencia: Integer; pCodBarras: string): TProdutoUnidade;

  // Relatorios
  // Relatorio Estoque de Produtos
  procedure AbrirQueryRelProdEstoqueValor(pTipoValor, pStatus, pGrupo, pSubGrupo, pMarca, pTipoProd, pTipoEstoque, pExibeEstoque, pNcm, pCst, pTribECF: string; pData: TDate);
  procedure AbrirQueryRelProdEstoqueVeiculo(pTipoValor, pStatus, pGrupo, pProduto, pMarca: string; pData: TDate);
  procedure AbrirQueryRelProdEstoque(pStatus, pGrupo, pSubGrupo, pMarca, pTipoProd, pEstoque, pTipoEstoque: string; pData: TDate);
  procedure AbrirQueryRelProdCorEstoque(pProduto: Integer; pData: TDate);
  procedure FecharQueryRelProdEstoqueValor;
  procedure FecharQueryRelProdEstoque;
  procedure FecharQueryRelProdCorEstoque;
  procedure AbrirQueryRelProdChassi(pProduto, pCor, pStatus: string);
  procedure FecharQueryRelProdChassi;
  procedure AbrirQueryRelProdutoTabelaPreco(pGrupo, pSubGrupo, pMarca, pTipoProd, pQualEstoque, pMinimo, pOrdemRel, pPosicao: string);
  procedure AbrirQueryRelPromocaoQtde(pProduto: Integer);
  procedure FecharQueryRelProdutoTabelaPreco;

  // Custo de Produtos
  procedure IncluirProdutoCusto(pProdutoCusto: TProdutoCusto; pTransacao: TFDTransaction);
  function SequencialProdutoCusto(pProduto: integer; pTransacao: TFDTransaction): Integer;
  procedure AtualizarCustoVenda(pProdutoCusto: TProdutoCusto; pTransacao: TFDTransaction);
  procedure AbrirQueryListaCusto(pProduto: Integer);

  // Tabela de Serviços
  procedure AbrirQueryListaTabelaServ(pProduto: Integer);
  procedure AbrirQueryTabelaServ(pAberturaTabelaServ: TParametro);
  function SequencialProdTabelaServ(pProduto: integer; pTransacao: TFDTransaction): Integer;
  procedure IniciarCadastroTabelaServ(Acao: string; pAberturaTabelaServ: TParametro);
  procedure FinalizarCadastroTabelaServ(Botao, Acao: string);
  function VerificarExistenciaTipoServico(pProduto, pTipoServico, pSequencia: integer; pTransacao: TFDTransaction): Integer;
  function RetornaDadosTabelaServico(pProduto, pTipoServico: Integer): TProdTabelaServico;

  // ComPlmento
  procedure AbrirQueryListaComplemento(pProduto: Integer);
  procedure FecharQueryListaComplemento;
  procedure AbrirQueryProdComplemento(pAbertura: TParametro);
  procedure IniciarCadastroProdComplemento(Acao: String; pAbertura: TParametro);
  procedure FinalizarCadastroProdComplemento(Botao, Acao: string);

  // Composição de produto
  procedure AbrirQueryListaComposicao(pProduto: Integer);
  procedure AbrirQueryComposicao(pAbertura: TParametro);
  procedure IniciarCadastroComposicao(Acao: String; pAbertura: TParametro);
  procedure FinalizarCadastroComposicao(Botao, Acao: string);

  // Exportar
  procedure ExportarProdutoEmpresasHeranca();
  procedure ExportarProdTributosEmpresasHeranca();
  procedure ExportarProdVeiculoEmpresasHeranca();
  procedure ExportarProdUnidadeEmpresasHeranca();
  procedure ExportarProdGradeEmpresasHeranca();
  procedure ExportarCodigoBarrasEmpresasHeranca(pProduto, pSequencia: Integer; pCodBarras, pPrincipal: string);

  procedure ExcluirProdutoEmpresaHeranca();
  procedure ExcluirProdTributoEmpresaHeranca();
  procedure ExcluirProdVeiculoEmpresaHeranca();
  procedure ExcluirProdUnidadeEmpresaHeranca(pProduto, pSequencia: integer);
  procedure ExcluirProdGradeEmpresaHeranca(pProduto, pGrade: integer);
  procedure ExcluirCodigoBarrasEmpresasHeranca(pProduto: Integer; pCodBarras: string = '');

  // Procedure que inclui ou atuliza a ligação entre os produtos no sistema
  // e os produtos dos emitentes do XML  (ESTOU USANDO TAMBEM PARA LIGAR PRODUTOS EMITIDOS POR EMPRESAS DIFERENTES DESSE SISTEMA)
  procedure AtualizarTabelaProdXMLImportado(pCNPJ_Emitente, pProduto_Emitente: String; pProduto: Integer; pTransacao: TFDTransaction);
  function RetornarProdutoEquivalente(pEmitente, pCodProdEmitente: String; pTransacao: TFDTransaction): Integer;
  function RetornarProdutoMesmaDescricao(pEmpresa: Integer; pDescricao: string; pTransacao: TFDTransaction): Integer;

  function RetornarValorUnitario(pProduto, pCliente, pTipoServico: Integer; pData: TDate; pQtde: Currency): Currency;

  // Alterar Varios
  procedure AbrirQueryAlterarVarios(pStatus, pGrupo, pSubGrupo, pMarca, pTipoProd, pNCM :string; pDataUltimoMov: TDate);
  procedure AlterarSelecaoProdutos(pValor: string);
  function AlterarProdutosSelecionados(): Integer;
  procedure AlteraPrecoLicitacao(pTipo: string; pProduto: integer; pValor: Currency);

  function RetornarCustoMedio(pProduto: Integer; pDate: TDate = 0): Currency;
  function RetornarCustoMedioNF(pProduto: Integer; pDate: TDate = 0): Currency;
  procedure DesmarcarTodos(pTransacao: TFDTransaction);

  //Grade identificação
  procedure AbrirQueryListaGradeIdentificacao(pAbertura: TParametro);
  procedure FecharQueryListaGradeIdentificacao();
  procedure AbrirQueryGradeIdentificacao(pAbertura: TParametro);
  procedure IniciarCadastroGradeIdentificacao(Acao: String; pAbertura: TParametro);
  procedure FinalizarCadastroGradeIdentificacao(Botao, Acao: string);
  function SequencialProdutoGradeIdentificacao(pProduto, pGrade: integer; pTransacao: TFDTransaction): Integer;
  procedure IncluirComplementos(pProduto: integer);
  procedure ExportarComplementosProdutosSel();

  function VerificaCodigoCardapio(pCodigo: integer): Integer;

  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;
    QryTabelaAnterior, QryTabelaNovo: TFDQuery;
    QryTributosAnterior, QryTributosNovo: TFDQuery;
    QryVeiculoAnterior, QryVeiculoNovo: TFDQuery;
    QryChassiAnterior, QryChassiNovo: TFDQuery;
    QryUnidadeAnterior, QryUnidadeNovo: TFDQuery;
    QryTribUFAnterior, QryTribUFNovo: TFDQuery;
    QryComposicaoAnterior, QryComposicaoNovo: TFDQuery;
    QryPromocaoAnt, QryPromocaoNovo: TFDQuery;
    QryNutricionalAnt, QryNutricionalNovo: TFDQuery;
    QryComplementoNovo, QryComplementoAnterior: TFDQuery;

implementation

uses UClassAuditoria, UClassUnidadeMedida, UClassGrade, UClassExportarCadastro,
  UClassEmpresa, UDMEmpresa, UClassCliente, UClassGondola;

procedure AbrirQueryLista;
begin
  DMProduto.fdqryLISTA_PRODUTO.Close;
  DMProduto.fdqryLISTA_PRODUTO.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryLISTA_PRODUTO.Open();
end;

procedure FecharQueryLista;
begin
  DMProduto.fdqryLISTA_PRODUTO.Close;
  if (DMProduto.fdtrnsProduto.Active) then
    DMProduto.fdtrnsProduto.Commit;
end;

procedure AbrirQueryLookup;
begin
  UClassProdSubGrupo.AbrirQueryPesquisa(DMProduto.fdqryTB_PRODUTOPRD_GRUPO.AsInteger);
  UClassProdGrupo.AbrirQueryLista;
  UClassProdMarca.AbrirQueryLista;
  UClassProdLigacao.AbrirQueryLista;
  UClassUnidadeMedida.AbrirQueryPesquisa;
end;

procedure FecharQueryLookup;
begin
  UClassProdSubGrupo.FecharQueryPesquisa;
  UClassProdGrupo.FecharQueryLista;
  UClassProdMarca.FecharQueryLista;
  UClassProdLigacao.FecharQueryLista;
  UClassUnidadeMedida.FecharQueryLista;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMProduto.fdqryLISTA_PRODUTO.Close;
  DMProduto.fdqryLISTA_PRODUTO.SQL.Clear;
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add(' select                                                                                ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_empresa,                                                           ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_id,                                                                ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_status,                                                            ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_selecionado,                                                       ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     (select first 1 tb_prod_codigo_barras.prdc_cod_barras from tb_prod_codigo_barras  ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('         where (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)                     ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('            and (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)               ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('            and (tb_prod_codigo_barras.prdc_principal =  ''S'')                        ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('      ) as prd_cod_barras,                                                             ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_descricao,                                                         ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_grupo,                                                             ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_subgrupo,                                                          ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_marca,                                                             ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_un_compra,                                                         ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_preco_custo,                                                       ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_un_venda,                                                          ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_lucro,                                                             ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_preco_venda,                                                       ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_foto,                                                              ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_ncm,                                                               ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_ligacao,                                                           ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_peso_liquido,                                                      ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_peso_bruto,                                                        ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_controla_estoque,                                                  ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_estoque_minimo,                                                    ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_tipo_produto,                                                      ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_balanca_tecla,                                                     ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_balanca_tipo,                                                      ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_balanca_codigo,                                                    ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_prod_grupo.pgru_descricao,                                                     ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_prod_marca.pmar_descricao,                                                     ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_cest,                                                     ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_icms_cst,                                                 ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_icms_csosn,                                               ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_icms_aliq,                                                ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_grupo_trib,                                               ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_tipo_produto,                                             ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_prod_ligacao.plig_descricao,                                                   ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_unidade_medida.un_descricao,                                                   ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_pis_cst_sai,                                               ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_pis_aliq_sai,                                              ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_pis_cst_ent,                                               ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_pis_aliq_ent,                                              ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_confins_cst_sai,                                           ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_confins_aliq_sai,                                          ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_confins_cst_ent,                                           ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_confins_aliq_ent                                           ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('  from tb_produto                                                                      ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_prod_grupo.pgru_id) and (tb_produto.prd_empresa = tb_prod_grupo.pgru_empresa) ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    left outer join tb_prod_marca on (tb_produto.prd_marca = tb_prod_marca.pmar_id) and (tb_produto.prd_empresa = tb_prod_marca.pmar_empresa) ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto) ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    left outer join tb_prod_ligacao on (tb_produto.prd_empresa = tb_prod_ligacao.plig_empresa) and (tb_produto.prd_ligacao = tb_prod_ligacao.plig_id) ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    left outer join tb_unidade_medida on (tb_produto.prd_un_venda = tb_unidade_medida.un_sigla)                                             ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add(' where (tb_produto.prd_empresa = :prd_empresa)                                                                                              ');
  if (pValor <> EmptyStr) then
  begin
    if (pCampo = 'prd_cod_barras') then
    begin
      DMProduto.fdqryLISTA_PRODUTO.SQL.Add('  and (tb_produto.prd_id in ');
      DMProduto.fdqryLISTA_PRODUTO.SQL.Add('       (select tb_prod_codigo_barras.prdc_produto from tb_prod_codigo_barras ');
      DMProduto.fdqryLISTA_PRODUTO.SQL.Add('         where (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)                      ');
      DMProduto.fdqryLISTA_PRODUTO.SQL.Add('         and (tb_prod_codigo_barras.prdc_cod_barras  like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')))');
    end
    else
      DMProduto.fdqryLISTA_PRODUTO.SQL.Add('  and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  end;
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add(' order by tb_produto.prd_descricao');

  DMProduto.fdqryLISTA_PRODUTO.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryLISTA_PRODUTO.Open();
end;

procedure FiltrarQueryProduto(pCodigo, pStatus, pGrupo, pSubGrupo, pMarca, pTipoProd, pChassi :string);
var
  SqlPadrao: String;
begin
  DMProduto.fdqryLISTA_PRODUTO.Close;
  DMProduto.fdqryLISTA_PRODUTO.SQL.Clear;
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add(' select                                                                               ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_empresa,                                                           ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_id,                                                                ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_status,                                                            ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_selecionado,                                                       ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_balanca_tecla,                                                     ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_balanca_tipo,                                                      ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_balanca_codigo,                                                    ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     (select first 1 tb_prod_codigo_barras.prdc_cod_barras from tb_prod_codigo_barras  ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('         where (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)                     ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('            and (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)               ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('            and (tb_prod_codigo_barras.prdc_principal =  ''S'')                        ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('      ) as prd_cod_barras,                                                             ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_descricao,                                                         ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_grupo,                                                             ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_subgrupo,                                                          ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_marca,                                                             ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_un_compra,                                                         ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_preco_custo,                                                       ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_un_venda,                                                          ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_lucro,                                                             ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_preco_venda,                                                       ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_foto,                                                              ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_ncm,                                                               ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_ligacao,                                                           ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_peso_liquido,                                                      ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_peso_bruto,                                                        ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_controla_estoque,                                                  ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_estoque_minimo,                                                    ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_tipo_produto,                                                      ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_prod_grupo.pgru_descricao,                                                     ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_prod_marca.pmar_descricao,                                                     ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_cest,                                                     ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_icms_cst,                                                 ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_icms_csosn,                                               ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_icms_aliq,                                                ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_grupo_trib,                                               ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_tipo_produto,                                              ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_prod_ligacao.plig_descricao,                                                    ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_unidade_medida.un_descricao,                                                   ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_pis_cst_sai,                                               ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_pis_aliq_sai,                                              ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_pis_cst_ent,                                               ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_pis_aliq_ent,                                              ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_confins_cst_sai,                                           ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_confins_aliq_sai,                                          ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_confins_cst_ent,                                           ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_confins_aliq_ent                                           ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('  from tb_produto                                                                      ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_prod_grupo.pgru_id) and (tb_produto.prd_empresa = tb_prod_grupo.pgru_empresa) ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    left outer join tb_prod_marca on (tb_produto.prd_marca = tb_prod_marca.pmar_id) and (tb_produto.prd_empresa = tb_prod_marca.pmar_empresa) ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto) ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    left outer join tb_prod_ligacao on (tb_produto.prd_empresa = tb_prod_ligacao.plig_empresa) and (tb_produto.prd_ligacao = tb_prod_ligacao.plig_id) ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    left outer join tb_unidade_medida on (tb_produto.prd_un_venda = tb_unidade_medida.un_sigla)                                             ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add(' where (tb_produto.prd_empresa = :prd_empresa)                                                                                              ');

  if (pCodigo <> EmptyStr) then
    DMProduto.fdqryLISTA_PRODUTO.SQL.Add(' and (tb_produto.prd_id = ' + pCodigo + ')' );

  if (pStatus <> EmptyStr) then
    DMProduto.fdqryLISTA_PRODUTO.SQL.Add(' and (tb_produto.prd_status = ' + QuotedStr(pStatus) + ')');

  if (pGrupo <> EmptyStr) then
    DMProduto.fdqryLISTA_PRODUTO.SQL.Add(' and (tb_produto.prd_grupo = ' + pGrupo + ')' );

  if (pSubGrupo <> EmptyStr) then
    DMProduto.fdqryLISTA_PRODUTO.SQL.Add(' and (tb_produto.prd_subgrupo = ' + pSubGrupo + ')' );

  if (pMarca <> EmptyStr) then
    DMProduto.fdqryLISTA_PRODUTO.SQL.Add(' and (tb_produto.prd_marca = ' + pMarca + ')' );

  if (pTipoProd <> EmptyStr) then
    DMProduto.fdqryLISTA_PRODUTO.SQL.Add(' and (tb_produto.prd_tipo_produto = ' + QuotedStr(pTipoProd) + ')' );

  if (pChassi <> EmptyStr) then
  begin
    DMProduto.fdqryLISTA_PRODUTO.SQL.Add(' and (tb_produto.prd_id in (select tb_produto_veic_chassi.pvch_produto ');
    DMProduto.fdqryLISTA_PRODUTO.SQL.Add('                             from tb_produto_veic_chassi               ');
    DMProduto.fdqryLISTA_PRODUTO.SQL.Add('                            where (tb_produto_veic_chassi.pvch_empresa = tb_produto.prd_empresa) ');
    DMProduto.fdqryLISTA_PRODUTO.SQL.Add('                               and (tb_produto_veic_chassi.pvch_chassi = ' + QuotedStr(pChassi) + ' )))');
  end;

  DMProduto.fdqryLISTA_PRODUTO.SQL.Add(' order by tb_produto.prd_descricao');
  DMProduto.fdqryLISTA_PRODUTO.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryLISTA_PRODUTO.Open();
end;

procedure FiltrarQueryPesquisaProduto(pValor: string; pTodaParte: Boolean);
begin
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.Close;
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Clear;
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add(' select                                                                                                                                                          ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('     tb_produto.prd_empresa,                                                                                                                                     ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('     tb_produto.prd_id,                                                                                                                                          ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('     (select first 1 tb_prod_codigo_barras.prdc_cod_barras from tb_prod_codigo_barras                                                                            ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('       where (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)                                                                                                 ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('       and (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)                                                                                              ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('       and (tb_prod_codigo_barras.prdc_principal =  ''S'')                                                                                                       ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('      ) as prd_cod_barras,                                                                                                                                       ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('     tb_produto.prd_descricao,                                                                                                                                   ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('     tb_produto.prd_grupo,                                                                                                                                       ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('     tb_produto.prd_subgrupo,                                                                                                                                    ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('     tb_produto.prd_marca,                                                                                                                                       ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('     tb_produto.prd_un_compra,                                                                                                                                   ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('     tb_produto.prd_preco_custo,                                                                                                                                 ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('     tb_produto.prd_un_venda,                                                                                                                                    ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('     tb_produto.prd_preco_venda,                                                                                                                                 ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('     tb_produto.prd_tipo_produto,                                                                                                                                ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('     tb_produto.prd_status,                                                                                                                                      ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('     tb_produto.prd_lucro,                                                                                                                                      ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('     case :Estoque when ''F'' then (select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, current_date) ) ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('                   when ''R'' then (select coalesce (produto_estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.prd_id, current_date) )    ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('     end as estoque_produto                                                                                                                                      ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add(' from tb_produto                                                                                                                                                 ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add(' where                                                                                                                                                           ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('   (tb_produto.prd_empresa = :prd_empresa)                                                                                                                       ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('  and                                                                                                                                                            ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('   (tb_produto.prd_status <> ''I'')                                                                                                                              ');

//  if (pCampo =  'prd_codigo_barras') then
//  begin
//    DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add(' and (tb_produto.prd_id in '                                                                                  );
//    DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('                     (select tb_prod_codigo_barras.prdc_produto from tb_prod_codigo_barras ');
//    DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('                         where (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)                            ');
////    DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('   and (tb_prod_codigo_barras.prdc_principal =  ''S'')                                  ');
//    DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('                      and (tb_prod_codigo_barras.prdc_cod_barras like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+ Valor, pValor))+ '%') + ')))' );
//  end
//  else
//  if (pCampo <> EmptyStr) then
//  begin
//    DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add(' and (' + pCampo + ' like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%') + ')' );
//  end;


  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add(' order by tb_produto.prd_descricao');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.ParamByName('Estoque').AsString := pEstoque;
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.Open();

end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMProduto.fdqryTB_PRODUTO.Close;
  DMProduto.fdqryTB_PRODUTO.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryTB_PRODUTO.ParamByName('prd_id').AsInteger := pAbertura.pInteger01;
  DMProduto.fdqryTB_PRODUTO.Open;

  // Abri querys Lookup
  UClassProduto.AbrirQueryLookup;

  // Abrir Query Código Baras
  UclassProduto.AbrirQueryCodBarras(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);

  // Abrir Query Promocao
  UclassProduto.AbrirQueryListaPromocao(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);

  // Abrir Query Tributos Produtos
  UclassProduto.AbrirQueryTributo (DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);

  // Abrir Query Unidades
  UclassProduto.AbrirQueryListaUnidades(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);

  // Abrir Query Grades
  UclassProduto.AbrirQueryListaGrade(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);

  // Abrir Query Movimentação Produtos
//  UclassProduto.AbrirQueryMov(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);

  // Abrir Query Movimentação Produtos NF
//  UclassProduto.AbrirQueryMovNF(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);

  // Se Tipo do produto for Igual a VEICULO abrir a Query de Veiculos
  if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'V') then
  begin
    UClassProduto.AbrirQueryVeiculo(pAbertura);
    UClassProduto.AbrirQueryListaChassi(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger, 0, EmptyStr);
  end
  else
  // Se Tipo do produto for Igual a BALANÇA abrir a Query de Informacoes Nutricionais
  if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'B') then
  begin
    UClassProduto.AbrirQueryNutricional(pAbertura);
  end
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vProdutoID, vProdutoDescricao: string; // Variavel para armazenar ID e Nome para Auditoria
  vIdProduto: Integer;
begin
  vIdProduto := DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger;
  if (Botao = 'CON') then
  begin
    vProdutoID := DMProduto.fdqryTB_PRODUTOPRD_ID.AsString;
    vProdutoDescricao := DMProduto.fdqryTB_PRODUTOPRD_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMProduto.fdqryTB_PRODUTO.State in [dsEdit, dsInsert]) then
      begin
        if (DMProduto.fdqryTB_PRODUTO.Modified) then
          DMProduto.fdqryTB_PRODUTOPRD_EDITADO.AsString := 'S';
        DMProduto.fdqryTB_PRODUTO.Post;
      end;
      // Gravar Tributos
      // Se os campos de chave pimaria não estivem preenchidos preenche-los
      if not(DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_EMPRESA.AsInteger > 0) then
        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
      if not(DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PRODUTO.AsInteger > 0) then
        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PRODUTO.AsInteger := DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger;
      if (DMProduto.fdqryTB_PRODUTO_TRIBUTO.State in [dsEdit, dsInsert]) then
        DMProduto.fdqryTB_PRODUTO_TRIBUTO.Post;

      // Gravar Nutricional
      if (DMProduto.fdqryTB_PRODUTO_NUTRICIONAL.State in [dsEdit, dsInsert]) then
        DMProduto.fdqryTB_PRODUTO_NUTRICIONAL.Post;

      // Gravar Veiculo
      if (DMProduto.fdqryTB_PRODUTO_VEIC.State in [dsEdit, dsInsert]) then
        DMProduto.fdqryTB_PRODUTO_VEIC.Post;

      if (Acao = 'I') or (Acao = 'A') then
      begin
        vIdProduto := TGlobal.GetInstance.UltimoSequencial('TB_PRODUTO');
        if (DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger > vIdProduto) then
        begin
          TGlobal.GetInstance.AtualizarSequencia('TB_PRODUTO', DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger, True);
        end;
      end;

      // Exportar Empresasm que herdam
      if (Acao = 'I') or (Acao = 'A') then
      begin
        UClassProduto.ExportarProdutoEmpresasHeranca();
        UClassProduto.ExportarProdTributosEmpresasHeranca();
        // Se query de Veiculo estiver ativa atualiza tb
        if (DMProduto.fdqryTB_PRODUTO_VEIC.Active) then
          UClassProduto.ExportarProdVeiculoEmpresasHeranca();
      end;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Produtos das Empresas que herdam dessa .....................
      UClassProduto.ExcluirProdVeiculoEmpresaHeranca();
      UClassProduto.ExcluirProdTributoEmpresaHeranca();
      UClassProduto.ExcluirCodigoBarrasEmpresasHeranca(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
      UClassProduto.ExcluirProdutoEmpresaHeranca();
     //.......................................................................

      // Excluir cores Produto
      if (DMProduto.fdqryLISTA_PRODUTO_CORES.Active) then
        UClassProduto.ExcluirCoresProduto(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);

      // Excluir Movimentações Produto
      UClassProduto.ExcluirProdutoMov(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
      UClassProduto.ExcluirProdutoMovNF(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);

      // Excluir CHASSIS do Produto
      UClassProduto.ExcluirChassis(EmptyStr, 0, DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger, DMProduto.fdtrnsProduto);

      UClassProduto.ExcluirCodigoBarrasProduto(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);

      // Deletar Nutricional
      if (DMProduto.fdqryTB_PRODUTO_NUTRICIONAL.Active) then
        DMProduto.fdqryTB_PRODUTO_NUTRICIONAL.Delete;

      // Deletar Veiculo
      if (DMProduto.fdqryTB_PRODUTO_VEIC.Active) then
        DMProduto.fdqryTB_PRODUTO_VEIC.Delete;

      // Deletar Tributos
      if (DMProduto.fdqryTB_PRODUTO_TRIBUTO.Active) and (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PRODUTO.AsInteger = DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger)then
        DMProduto.fdqryTB_PRODUTO_TRIBUTO.Delete;

      // Deletar Produto
      DMProduto.fdqryTB_PRODUTO.Delete;
    end;

    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMProduto.fdqryTB_PRODUTO;
      UClassAuditoria.AuditarQuery('TB_PRODUTO', 'PRODUTOS', vProdutoID, vProdutoDescricao, Acao, getNow, QryAnterior, QryNovo, DMProduto.fdtrnsProduto, TGlobal.GetInstance.UsuId);
      // Se Ação for igual ALTERAR Auditar Tabela de Tributos e de Veiculo se o produto for do tipo Veículo
      if (Acao = 'A') then
      begin
        QryTributosNovo := DMProduto.fdqryTB_PRODUTO_TRIBUTO;
        UClassAuditoria.AuditarQuery('TB_PRODUTO', 'PRODUTOS TRIBUTOS', vProdutoID, vProdutoDescricao, Acao, getNow, QryTributosAnterior, QryTributosNovo, DMProduto.fdtrnsProduto, TGlobal.GetInstance.UsuId);
        if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'V') then
        begin
          QryVeiculoNovo := DMProduto.fdqryTB_PRODUTO_VEIC;
          UClassAuditoria.AuditarQuery('TB_PRODUTO', 'PRODUTOS VEICULOS', vProdutoID, vProdutoDescricao, Acao, getNow, QryVeiculoAnterior, QryVeiculoNovo, DMProduto.fdtrnsProduto, TGlobal.GetInstance.UsuId);
        end
        else
        if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'B') then
        begin
          QryVeiculoNovo := DMProduto.fdqryTB_PRODUTO_VEIC;
          UClassAuditoria.AuditarQuery('TB_PRODUTO', 'PRODUTO NUTRICIONAL', vProdutoID, vProdutoDescricao, Acao, getNow, QryVeiculoAnterior, QryVeiculoNovo, DMProduto.fdtrnsProduto, TGlobal.GetInstance.UsuId);
        end;
      end;
    end;
    UClassProduto.FecharQueryMovimentacao;
    UClassProduto.FecharQueryMovimentacaoNF;
    // Comitar
    if (DMProduto.fdtrnsProduto.Active) then
      DMProduto.fdtrnsProduto.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      // Excluir Produtos das Empresas que herdam dessa .....................
      UClassProduto.ExcluirProdVeiculoEmpresaHeranca();
      UClassProduto.ExcluirProdTributoEmpresaHeranca();
      UClassProduto.ExcluirProdutoEmpresaHeranca();
     //.......................................................................

      // Excluir cores Produto
      if (DMProduto.fdqryLISTA_PRODUTO_CORES.Active) then
        UClassProduto.ExcluirCoresProduto(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
      // Excluir CHASSIS do Produto
      UClassProduto.ExcluirChassis(EmptyStr, 0, DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger, DMProduto.fdtrnsProduto);

      UClassProduto.ExcluirCodigoBarrasProduto(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);

      // Deletar Nutricional
      if (DMProduto.fdqryTB_PRODUTO_NUTRICIONAL.Active) then
        DMProduto.fdqryTB_PRODUTO_NUTRICIONAL.Delete;

      // Deletar Veiculo
      if (DMProduto.fdqryTB_PRODUTO_VEIC.Active) then
        DMProduto.fdqryTB_PRODUTO_VEIC.Delete;

      // Excluir Movimentações Produto
      UClassProduto.ExcluirProdutoMov(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
      UClassProduto.ExcluirProdutoMovNF(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
      // Deletar Tributos
      DMProduto.fdqryTB_PRODUTO_TRIBUTO.Delete;
      DMProduto.fdqryTB_PRODUTO.Delete;

      if (DMProduto.fdtrnsProduto.Active) then
        DMProduto.fdtrnsProduto.Commit;

      TGlobal.GetInstance.DeletarID('TB_PRODUTO', vIdProduto)
    end
    else
    begin
      // Cancelar Nutricional
      if (DMProduto.fdqryTB_PRODUTO_NUTRICIONAL.State in [dsEdit, dsInsert]) then
        DMProduto.fdqryTB_PRODUTO_NUTRICIONAL.Cancel;
      // Cancelar Veiculo
      if (DMProduto.fdqryTB_PRODUTO_VEIC.State in [dsEdit, dsInsert]) then
        DMProduto.fdqryTB_PRODUTO_VEIC.Cancel;
      // Cancelar Tributos
      if (DMProduto.fdqryTB_PRODUTO_TRIBUTO.State in [dsEdit, dsInsert]) then
        DMProduto.fdqryTB_PRODUTO_TRIBUTO.Cancel;
      // Cancelar Produto
      if (DMProduto.fdqryTB_PRODUTO.State in [dsEdit, dsInsert]) then
        DMProduto.fdqryTB_PRODUTO.Cancel;
      // Cancelar Movimentações
      if (DMProduto.fdqryLISTA_PRODUTO_MOV.State in [dsEdit, dsInsert]) then
        DMProduto.fdqryLISTA_PRODUTO_MOV.Cancel;
      if (DMProduto.fdqryLISTA_PRODUTO_MOV_NF.State in [dsEdit, dsInsert]) then
        DMProduto.fdqryLISTA_PRODUTO_MOV_NF.Cancel;
      // Cancelar Chassis
      if (DMProduto.fdqryLISTA_PRODUTO_CHASSI.State in [dsEdit, dsInsert]) then
        DMProduto.fdqryLISTA_PRODUTO_CHASSI.Cancel;

      if (DMProduto.fdtrnsProduto.Active) then
        DMProduto.fdtrnsProduto.Rollback;
    end;
  end;
  DMProduto.fdqryTB_PRODUTO.Close;
  DMProduto.fdqryLISTA_CODIGO_BARRAS.Close;
  DMProduto.fdqryTB_PRODUTO_NUTRICIONAL.Close;
  DMProduto.fdqryTB_PRODUTO_TRIBUTO.Close;
  DMProduto.fdqryLISTA_PRODUTO_UNIDADE.Close;
  DMProduto.fdqryTB_PRODUTO_VEIC.Close;
  DMProduto.fdqryLISTA_PRODUTO_CORES.Close;
  DMProduto.fdqryLISTA_PRODUTO_CHASSI.Close;
  DMProduto.fdqryLISTA_PRODUTO_CUSTO.Close;
  DMProduto.fdqryLISTA_PRODUTO_COMPOSICAO.Close;
  DMProduto.fdqryLISTA_PRODUTO_PROMOCAO.Close;
  DMProduto.fdqryLISTA_PROD_TABELA_SERV.Close;
  // Fechar Query Movimentação Produto
  UClassProduto.FecharQueryMovimentacao;
  UClassProduto.FecharQueryMovimentacaoNF;
  // fechar querys Lookups
  UClassProduto.FecharQueryLookup;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
var
  objProdutoMov : TProdutoItem;
begin
  DMProduto.fdtrnsProduto.StartTransaction;
  DMProduto.fdqryTB_PRODUTO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    if not(TGlobal.GetInstance.EmpcInformarCodProduto = 'S') then
      pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMProduto.fdqryTB_PRODUTO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMProduto.fdqryTB_PRODUTOPRD_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    if (TGlobal.GetInstance.EmpcInformarCodProduto = 'S') then
      DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger :=  pAbertura.pInteger01
    else
      DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_PRODUTO');

    // 4 - Preecher os campos chave
    DMProduto.fdqryTB_PRODUTOPRD_STATUS.AsString           := 'A';
    DMProduto.fdqryTB_PRODUTOPRD_CONTROLA_ESTOQUE.AsString := 'S';
    DMProduto.fdqryTB_PRODUTOPRD_CALCULA_COMISSAO.AsString := 'S';
    DMProduto.fdqryTB_PRODUTOPRD_APLICA_DESCONTO.AsString  := 'S';
    DMProduto.fdqryTB_PRODUTOPRD_EXPORTAR.AsString         := 'S';
    DMProduto.fdqryTB_PRODUTOPRD_ESTOQUE_MINIMO.AsFloat    := 0;
    DMProduto.fdqryTB_PRODUTOPRD_PRECO_VENDA.AsFloat       := 0;
    DMProduto.fdqryTB_PRODUTOPRD_UN_COMPRA.AsString        := 'UN';
    DMProduto.fdqryTB_PRODUTOPRD_UN_VENDA.AsString         := 'UN';
    DMProduto.fdqryTB_PRODUTOPRD_PESO_LIQUIDO.AsFloat      := 0;
    DMProduto.fdqryTB_PRODUTOPRD_PESO_BRUTO.AsFloat        := 0;
    DMProduto.fdqryTB_PRODUTOPRD_METRAGEM_CUBICA.AsFloat   := 0;
    DMProduto.fdqryTB_PRODUTOPRD_PRECO_CUSTO.AsFloat       := 0;
    DMProduto.fdqryTB_PRODUTOPRD_PRECO_VENDA.AsFloat       := 0;
    DMProduto.fdqryTB_PRODUTOPRD_LUCRO.AsFloat             := 0;
    DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString     := 'N';

    // Comitar Produto para gravar no banco (pode ser chave estrangeira para cores, veiculo entre outras tabelas)
    if (DMProduto.fdqryTB_PRODUTO.State in [dsEdit, dsInsert]) then
      DMProduto.fdqryTB_PRODUTO.Post;

    // Gravar cabeçalho do produto nas outras empresas
    UClassProduto.ExportarProdutoEmpresasHeranca();

    // Incluir registro Produto Tributos
    DMProduto.fdqryTB_PRODUTO_TRIBUTO.Insert;
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PRODUTO.AsInteger := DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger;
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ORIGEM.AsString := '0';
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_TIPO_PRODUTO.AsString := '00';
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ALIQ.AsCurrency := 0;
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_MVA.AsCurrency := 0;
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_RED_BC.AsCurrency := 0;
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ST_ALIQ.AsCurrency := 0;
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ST_RED_BC.AsCurrency := 0;

    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_CST.AsString            := TGlobal.GetInstance.EmpcIpiCst;
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_ALIQ.AsCurrency         := TGlobal.GetInstance.EmpcIpiAliq;
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_CST_SAI.AsString        := TGlobal.GetInstance.EmpcPisCstSai;
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_ALIQ_SAI.AsCurrency     := TGlobal.GetInstance.EmpcPisAliqSai;
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_CST_ENT.AsString        := TGlobal.GetInstance.EmpcPisCstEnt;
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_ALIQ_ENT.AsCurrency     := TGlobal.GetInstance.EmpcPisAliqEnt;
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_CST_SAI.AsString    := TGlobal.GetInstance.EmpcCofinsCstSai;
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_ALIQ_SAI.AsCurrency := TGlobal.GetInstance.EmpcCofinsAliqSai;
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_CST_ENT.AsString    := TGlobal.GetInstance.EmpcCofinsCstEnt;
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_ALIQ_ENT.AsCurrency := TGlobal.GetInstance.EmpcCofinsAliqEnt;

    // Comitar Produto Tributo para gravar no banco
    if (DMProduto.fdqryTB_PRODUTO_TRIBUTO.State in [dsEdit, dsInsert]) then
      DMProduto.fdqryTB_PRODUTO_TRIBUTO.Post;

    if (DMProduto.fdtrnsProduto.Active) then
      DMProduto.fdtrnsProduto.CommitRetaining;
    // Colocar Query em edição
    DMProduto.fdqryTB_PRODUTO.Edit;
    DMProduto.fdqryTB_PRODUTO_TRIBUTO.Edit;

    // Incluir Movimentação de inclusão
    // Alimentar Objeto RecebimentoItem para inclusão do registro de Movimentação
    objProdutoMov := TProdutoItem.Create;
    try
      objProdutoMov.PrdmProduto          := DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger;
      objProdutoMov.PrdmTipo             := 'IN';
      objProdutoMov.PrdmDtMovimento      := getDate;
      objProdutoMov.PrdmQuantidade       := 0;
      objProdutoMov.PrdmHistorico        := 'INCLUSAO DO PRODUTO';
      objProdutoMov.PrdmDtLancamento     := getNow();
      objProdutoMov.PrdmOrigemMovimento  := 'CADASTRO';
      objProdutoMov.PrdmOrigemNumero     := DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger;
      objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
      // Incluir Movimentação para o Recebimento
      UClassProduto.IncluirMovimentacaoProduto(objProdutoMov, DMProduto.fdtrnsProduto);
      UClassProduto.IncluirMovimentacaoProdutoNF(objProdutoMov, DMProduto.fdtrnsProduto);
    finally
      FreeAndNil(objProdutoMov);
    end;
    UclassProduto.AbrirQueryMov(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);

    // Abrir Query Código Baras
    UclassProduto.AbrirQueryCodBarras(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);

    // Abrir Query Promocao
    UclassProduto.AbrirQueryListaPromocao(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
//
//    // Abrir Query Tributos Produtos
//    UclassProduto.AbrirQueryTributo (DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);

    // Abrir Query Unidades
    UclassProduto.AbrirQueryListaUnidades(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);

    // Abrir Query Grades
    UclassProduto.AbrirQueryListaGrade(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMProduto.fdqryTB_PRODUTO.Edit;
    // 3 - Colocar o dataset em modo de edição
    DMProduto.fdqryTB_PRODUTO_TRIBUTO.Edit;
    // 4 - Colocar o dataset em modo de edição
    if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'V') then
      DMProduto.fdqryTB_PRODUTO_VEIC.Edit;
    // 5 - Colocar o dataset em modo de edição
    if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'B') then
      DMProduto.fdqryTB_PRODUTO_NUTRICIONAL.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMProduto.fdtrnsProduto;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMProduto.fdqryTB_PRODUTO.SQL.Text;
    QryAnterior.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('prd_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // Copiar Query Tributos para Auditar
    QryTributosAnterior := TFDQuery.Create(nil);
    QryTributosAnterior.Connection := DMBase.fdconBase;
    QryTributosAnterior.Transaction := DMProduto.fdtrnsProduto;
    QryTributosAnterior.Close;
    QryTributosAnterior.SQL.Clear;
    QryTributosAnterior.SQL.Text := DMProduto.fdqryTB_PRODUTO_TRIBUTO.SQL.Text;
    QryTributosAnterior.ParamByName('prdt_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryTributosAnterior.ParamByName('prdt_produto').AsInteger := pAbertura.pInteger01;
    QryTributosAnterior.Open;

    // Copiar Query Veiculo para Auditar se Produto for do tipo Veiculo
    if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'V') then
    begin
      QryVeiculoAnterior := TFDQuery.Create(nil);
      QryVeiculoAnterior.Connection := DMBase.fdconBase;
      QryVeiculoAnterior.Transaction := DMProduto.fdtrnsProduto;
      QryVeiculoAnterior.Close;
      QryVeiculoAnterior.SQL.Clear;
      QryVeiculoAnterior.SQL.Text := DMProduto.fdqryTB_PRODUTO_VEIC.SQL.Text;
      QryVeiculoAnterior.ParamByName('prdv_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      QryVeiculoAnterior.ParamByName('prdv_produto').AsInteger := pAbertura.pInteger01;
      QryVeiculoAnterior.Open;
    end
    else
    if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'B') then
    begin
      QryVeiculoAnterior := TFDQuery.Create(nil);
      QryVeiculoAnterior.Connection := DMBase.fdconBase;
      QryVeiculoAnterior.Transaction := DMProduto.fdtrnsProduto;
      QryVeiculoAnterior.Close;
      QryVeiculoAnterior.SQL.Clear;
      QryVeiculoAnterior.SQL.Text := DMProduto.fdqryTB_PRODUTO_NUTRICIONAL.SQL.Text;
      QryVeiculoAnterior.ParamByName('prdn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      QryVeiculoAnterior.ParamByName('prdn_produto').AsInteger := pAbertura.pInteger01;
      QryVeiculoAnterior.Open;
    end
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornarQueryPesquisa(pNormal, pVeiculo, pServico: boolean): TFDQuery;
var
  vTipoDiferente: string;
begin
 // CÒDIGO COMENTADO DEU PROBLEMA MOSTROU OS PRODUTOS DE TODAAS AS EMPRESAS
  //DMProduto.fdqryPESQUISA_PRODUTO.Close;
//  SqlPadraoPesquisa := TGlobal.GetInstance.RetornarCorpoSql(DMProduto.fdqryPESQUISA_PRODUTO);
//  DMProduto.fdqryPESQUISA_PRODUTO.SQL.Clear;
//  DMProduto.fdqryPESQUISA_PRODUTO.SQL.Add(SqlPadraoPesquisa);
//  DMProduto.fdqryPESQUISA_PRODUTO.SQL.Add(' where (tb_produto.prd_empresa = :prd_empresa )');
//  DMProduto.fdqryPESQUISA_PRODUTO.SQL.Add('   and (tb_produto.prd_status = ''A'' )');
//
//  // Se Produtos do Tipo Normal
//  if (pNormal) then
//    DMProduto.fdqryPESQUISA_PRODUTO.SQL.Add('   and (tb_produto.prd_tipo_produto = ''N'' )');
//
//  // Se Produtos do tipo Veiculo
//  if (pVeiculo) and (pNormal) then
//    DMProduto.fdqryPESQUISA_PRODUTO.SQL.Add('   or (tb_produto.prd_tipo_produto = ''V'' )')
//  else
//  if (pVeiculo) and not(pNormal) then
//    DMProduto.fdqryPESQUISA_PRODUTO.SQL.Add('   and (tb_produto.prd_tipo_produto = ''V'' )');
//
//  // Se Produtos do tipo Serviço
//  if (pServico) and ((pNormal) or (pVeiculo)) then
//    DMProduto.fdqryPESQUISA_PRODUTO.SQL.Add('   or (tb_produto.prd_tipo_produto = ''S'' )')
//  else
//  if (pServico) and not((pNormal) or (pVeiculo)) then
//    DMProduto.fdqryPESQUISA_PRODUTO.SQL.Add('   and (tb_produto.prd_tipo_produto = ''S'' )');
//
//  DMProduto.fdqryPESQUISA_PRODUTO.SQL.Add('   order by tb_produto.prd_id desc');

  //  Por enquanto a pesquisa só pode ser diferente de um determinado tipo
//  if not (pNormal) then
//    vTipoDiferente := 'N'
//  else
//  if not (pServico) then
//    vTipoDiferente := 'S'
//  else
//  if not (pVeiculo) then
//    vTipoDiferente := 'V';

  DMProduto.fdqryPESQUISA_PRODUTO.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
 // DMProduto.fdqryPESQUISA_PRODUTO.ParamByName('tipo_produto').AsString := vTipoDiferente;
  Result := DMProduto.fdqryPESQUISA_PRODUTO;
end;

function RetornarQueryPesquisaEstoque(pEstoque:string): TFDQuery;
begin
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.ParamByName('Estoque').AsString := pEstoque;
 // DMProduto.fdqryPESQUISA_PRODUTO.ParamByName('tipo_produto').AsString := vTipoDiferente;
  Result := DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE;
end;

procedure FecharQueryPesquisa();
begin
  DMProduto.fdqryPESQUISA_PRODUTO.Close;
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.Close;
  if (DMProduto.fdtrnsProduto.Active) then
    DMProduto.fdtrnsProduto.Commit;
end;

procedure CalcularPrecoVenda();
begin
  if (DMProduto.fdqryTB_PRODUTOPRD_LUCRO.AsFloat > 0) then
    DMProduto.fdqryTB_PRODUTOPRD_PRECO_VENDA.AsFloat :=  (DMProduto.fdqryTB_PRODUTOPRD_PRECO_CUSTO.AsFloat
                                                           + (DMProduto.fdqryTB_PRODUTOPRD_PRECO_CUSTO.AsFloat
                                                           * (DMProduto.fdqryTB_PRODUTOPRD_LUCRO.AsFloat / 100)));
end;

procedure CalcularLucro();
begin
  if (DMProduto.fdqryTB_PRODUTOPRD_PRECO_CUSTO.AsFloat > 0) then
    DMProduto.fdqryTB_PRODUTOPRD_LUCRO.AsFloat :=  ((DMProduto.fdqryTB_PRODUTOPRD_PRECO_VENDA.AsFloat
                                                    - DMProduto.fdqryTB_PRODUTOPRD_PRECO_CUSTO.AsFloat)
                                                    / DMProduto.fdqryTB_PRODUTOPRD_PRECO_CUSTO.AsFloat * 100);

  if (DMProduto.fdqryTB_PRODUTOPRD_LUCRO.AsFloat <= 0) then
    DMProduto.fdqryTB_PRODUTOPRD_LUCRO.AsFloat := 0;
end;

procedure AtualizarStatusProduto(pAcao: string);
begin
  if (pAcao = 'I') or (pAcao = 'A') then
  begin
    if (DMProduto.fdqryTB_PRODUTOPRD_STATUS.AsString = 'I') then
      exit
    else
    if ((DMProduto.fdqryTB_PRODUTOPRD_DT_INI_PROM.AsDateTime <= getDate) and (DMProduto.fdqryTB_PRODUTOPRD_DT_FIM_PROM.AsDateTime >= getDate)
       and (DMProduto.fdqryTB_PRODUTOPRD_VALOR_PROM.AsCurrency > 0)) or (DMProduto.fdqryLISTA_PRODUTO_PROMOCAO.RecordCount > 0) then
      DMProduto.fdqryTB_PRODUTOPRD_STATUS.AsString := 'P'
    else
    if (DMProduto.fdqryTB_PRODUTOPRD_LIGACAO.AsInteger > 0) then
      DMProduto.fdqryTB_PRODUTOPRD_STATUS.AsString := 'L'
    else
      DMProduto.fdqryTB_PRODUTOPRD_STATUS.AsString := 'A';
  end;
end;

// enviar gondola
procedure EnviarProdutoGondola(pProduto: Integer);
var
  objGondola: TGondola;
  objProduto: TProduto;
begin
  objProduto := UClassProduto.RetornarDadosProduto(pProduto);
  objGondola := TGondola.Create;
  try
    objGondola.GdlProduto          := pProduto;
    objGondola.GdlQuantidade       := 1;
    objGondola.GdlUsuario          := TGlobal.GetInstance.UsuId;
    objGondola.GdlSelecionado      := 'S';
    objGondola.GdlDescricao        := objProduto.PrdDescricao;
    objGondola.GdlValor            := objProduto.PrdPrecoVenda;
    objGondola.GdlUN               := objProduto.PrdUNVenda;
    objGondola.GdlCodigoBarras     := TGlobal.GetInstance.PreencherEspacoEsquerda(objProduto.PrdCodBarras, '0', 13);
    UClassGondola.IncluirGondola(objGondola);
  finally
    FreeAndNil(objGondola);
    FreeAndNil(objProduto);
  end;
end;

function RetornarPromocaoQtde(pProdutoId: Integer; pQtde: Currency): Currency;
var
  Query: TFDQuery;
  vProduto: TProduto;
begin
  vProduto := TProduto.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select first 1                                                                                      ');
    Query.SQL.Add('     tb_produto_promocao.prdm_valor_prom                                                             ');
    Query.SQL.Add(' from tb_produto_promocao                                                                            ');
    Query.SQL.Add(' where                                                                                               ');
    Query.SQL.Add('       (tb_produto_promocao.prdm_empresa = :prdm_empresa)                                            ');
    Query.SQL.Add('    and                                                                                              ');
    Query.SQL.Add('       (tb_produto_promocao.prdm_produto = :prdm_produto)                                            ');
    Query.SQL.Add('    and                                                                                              ');
    Query.SQL.Add('       (:prdm_qtde between tb_produto_promocao.prdm_qtde_ini and tb_produto_promocao.prdm_qtde_fim)  ');
    Query.ParamByName('prdm_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prdm_produto').AsInteger := pProdutoId;
    Query.ParamByName('prdm_qtde').AsCurrency   := pQtde;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result   := Query.FieldByName('prdm_valor_prom').AsCurrency
    else
      Result   := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarDadosProduto(pProdutoId: Integer): TProduto;
var
  Query: TFDQuery;
  vProduto: TProduto;
begin
  vProduto := TProduto.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                            ');
    Query.SQL.Add('    tb_produto.prd_empresa,                                       ');
    Query.SQL.Add('    tb_produto.prd_id,                                            ');
    Query.SQL.Add('    (select first 1 tb_prod_codigo_barras.prdc_cod_barras from tb_prod_codigo_barras   ');
    Query.SQL.Add('            where (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)                  ');
    Query.SQL.Add('               and (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)            ');
    Query.SQL.Add('               and (tb_prod_codigo_barras.prdc_principal =  ''S'')) as prd_cod_barras, ');
    Query.SQL.Add('    tb_produto.prd_descricao,                                     ');
    Query.SQL.Add('    tb_produto.prd_referencia,                                    ');
    Query.SQL.Add('    tb_produto.prd_grupo,                                         ');
    Query.SQL.Add('    tb_produto.prd_subgrupo,                                      ');
    Query.SQL.Add('    tb_produto.prd_marca,                                         ');
    Query.SQL.Add('    tb_produto.prd_un_compra,                                     ');
    Query.SQL.Add('    tb_produto.prd_preco_custo,                                   ');
    Query.SQL.Add('    tb_produto.prd_un_venda,                                      ');
    Query.SQL.Add('    tb_produto.prd_preco_venda,                                   ');
    Query.SQL.Add('    tb_produto.prd_status,                                        ');
    Query.SQL.Add('    tb_produto.prd_foto,                                          ');
    Query.SQL.Add('    tb_produto.prd_ncm,                                           ');
    Query.SQL.Add('    tb_produto.prd_peso_liquido,                                  ');
    Query.SQL.Add('    tb_produto.prd_peso_bruto,                                    ');
    Query.SQL.Add('    tb_produto.prd_metragem_cubica,                               ');
    Query.SQL.Add('    tb_produto.prd_tipo_produto,                                  ');
    Query.SQL.Add('    tb_produto.prd_dt_ini_prom,                                   ');
    Query.SQL.Add('    tb_produto.prd_dt_fim_prom,                                   ');
    Query.SQL.Add('    tb_produto.prd_valor_prom,                                    ');
    Query.SQL.Add('    tb_produto.prd_calcula_comissao,                              ');
    Query.SQL.Add('    coalesce(tb_produto.prd_comissao_perc, 0) as prd_comissao_perc, ');
    Query.SQL.Add('    coalesce(tb_produto.prd_caixa_master, 1) as prd_caixa_master,   ');
    Query.SQL.Add('    tb_produto.prd_estoque_minimo,                                  ');
    Query.SQL.Add('    coalesce(tb_produto.prd_aplica_desconto, ''S'') as prd_aplica_desconto ');
    Query.SQL.Add('from tb_produto                                                     ');
    Query.SQL.Add('where                                                               ');
    Query.SQL.Add('      (tb_produto.prd_empresa = :prd_empresa)                       ');
    Query.SQL.Add('   and (tb_produto.prd_id = :prd_id) ');
    Query.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prd_id').AsInteger := pProdutoId;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vProduto.PrdID                 :=   Query.FieldByName('prd_id').AsInteger;
      vProduto.PrdCodBarras          :=   Query.FieldByName('prd_cod_barras').AsString;
      vProduto.PrdDescricao          :=   Query.FieldByName('prd_descricao').AsString;
      vProduto.PrdReferencia         :=   Query.FieldByName('prd_referencia').AsString;
      vProduto.PrdGrupo              :=   Query.FieldByName('prd_grupo').AsInteger;
      vProduto.PrdSubGrupo           :=   Query.FieldByName('prd_subgrupo').AsInteger;
      vProduto.PrdMarca              :=   Query.FieldByName('prd_marca').AsInteger;
      vProduto.PrdUNCompra           :=   Query.FieldByName('prd_un_compra').AsString;
      vProduto.PrdPrecoCusto         :=   Query.FieldByName('prd_preco_custo').AsCurrency;
      vProduto.PrdUNVenda            :=   Query.FieldByName('prd_un_venda').AsString;
      vProduto.PrdPrecoVenda         :=   Query.FieldByName('prd_preco_venda').AsCurrency;
      vProduto.PrdPesoLiquido        :=   Query.FieldByName('prd_peso_liquido').AsCurrency;
      vProduto.PrdPesoBruto          :=   Query.FieldByName('prd_peso_bruto').AsCurrency;
      vProduto.PrdMetragemCubica     :=   Query.FieldByName('prd_metragem_cubica').AsCurrency;
      vProduto.PrdStatus             :=   Query.FieldByName('prd_status').AsString;
      vProduto.PrdFoto               :=   Query.FieldByName('prd_foto').AsString;
      vProduto.PrdNCM                :=   Query.FieldByName('prd_ncm').AsString;
      vProduto.PrdTipoProduto        :=   Query.FieldByName('prd_tipo_produto').AsString;
      vProduto.PrdCalculaComissao    :=   Query.FieldByName('prd_calcula_comissao').AsString;
      vProduto.PrdTipoProduto        :=   Query.FieldByName('prd_tipo_produto').AsString;
      vProduto.PrdCaixaMaster        :=   Query.FieldByName('prd_caixa_master').AsCurrency;
      if (vProduto.PrdCaixaMaster <= 0) then
        vProduto.PrdCaixaMaster := 1;
      vProduto.PrdEstoqueMinimo      :=   Query.FieldByName('prd_estoque_minimo').AsCurrency;
      vProduto.PrdDtIniProm          :=   Query.FieldByName('prd_dt_ini_prom').AsCurrency;
      vProduto.PrdDtFimProm          :=   Query.FieldByName('prd_dt_fim_prom').AsCurrency;
      vProduto.PrdValorProm          :=   Query.FieldByName('prd_valor_prom').AsCurrency;
      vProduto.PrdCalculaComissao    :=   Query.FieldByName('prd_calcula_comissao').AsString;
      vProduto.PrdPercentualComissao :=   Query.FieldByName('prd_comissao_perc').AsCurrency;
      vProduto.PrdAplicaDesconto     :=   Query.FieldByName('prd_aplica_desconto').AsString;
      if (vProduto.PrdTipoProduto = 'V') then
        vProduto.PrdProdVeiculo := UClassProduto.RetornarDadosProdutoVeiculo(Query.FieldByName('prd_id').AsInteger);
      vProduto.PrdProdTributo := UClassProduto.RetornarDadosProdutoTributo(Query.FieldByName('prd_id').AsInteger);
    end
    else
      vProduto.PrdID          := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vProduto;
end;

function RetornarDadosProdutoUnidade(pProdutoId: Integer; pUN: string): TProdutoUnidade;
var
  Query: TFDQuery;
  vProdutoUnidade: TProdutoUnidade;
begin
  vProdutoUnidade := TProdutoUnidade.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                   ');
    Query.SQL.Add('    tb_produto_unidade.prdu_empresa,                                     ');
    Query.SQL.Add('    tb_produto_unidade.prdu_produto,                                     ');
    Query.SQL.Add('    tb_produto_unidade.prdu_sequencia,                                   ');
    Query.SQL.Add('    tb_produto_unidade.prdu_unidade,                                     ');
    Query.SQL.Add('    tb_produto_unidade.prdu_fator_conversao,                             ');
    Query.SQL.Add('    tb_produto_unidade.prdu_quantidade,                                  ');
    Query.SQL.Add('    tb_produto_unidade.prdu_preco_venda                                  ');
    Query.SQL.Add('from tb_produto_unidade                                                  ');
    Query.SQL.Add('where                                                                    ');
    Query.SQL.Add('      (tb_produto_unidade.prdu_empresa = :prdu_empresa)                  ');
    Query.SQL.Add('   and (tb_produto_unidade.prdu_produto = :prdu_produto)');
    Query.SQL.Add('   and (tb_produto_unidade.prdu_unidade = :prd_unidade)');
    Query.ParamByName('prdu_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prdu_produto').AsInteger := pProdutoId;
    Query.ParamByName('prd_unidade').AsString   := pUN;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vProdutoUnidade.FPrduProduto        :=   Query.FieldByName('prdu_produto').AsInteger;
      vProdutoUnidade.FPrduSequencia      :=   Query.FieldByName('prdu_sequencia').AsInteger;
      vProdutoUnidade.FPrduUnidade        :=   Query.FieldByName('prdu_unidade').AsString;
      vProdutoUnidade.FPrduFatorConversao :=   Query.FieldByName('prdu_fator_conversao').AsString;
      vProdutoUnidade.FPrduQuantidade     :=   Query.FieldByName('prdu_quantidade').AsCurrency;
      vProdutoUnidade.FPrduPrecoVenda     :=   Query.FieldByName('prdu_preco_venda').AsCurrency;
    end
    else
      vProdutoUnidade.FPrduProduto := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vProdutoUnidade;
end;

function RetonarProdutoCodBarras(pCodBarras: string): TProdutoCodBarras;
var
  Query: TFDQuery;
  vProdCodBarras: TProdutoCodBarras;
begin
  vProdCodBarras := TProdutoCodBarras.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                           ');
    Query.SQL.Add('     tb_prod_codigo_barras.prdc_empresa,                          ');
    Query.SQL.Add('     tb_prod_codigo_barras.prdc_produto,                          ');
    Query.SQL.Add('     tb_prod_codigo_barras.prdc_cod_barras,                       ');
    Query.SQL.Add('     tb_prod_codigo_barras.prdc_sequencia,                        ');
    Query.SQL.Add('     tb_prod_codigo_barras.prdc_principal,                        ');
    Query.SQL.Add('     tb_prod_codigo_barras.prdc_conversao                         ');
    Query.SQL.Add(' from tb_prod_codigo_barras                                       ');
    Query.SQL.Add(' where                                                            ');
    Query.SQL.Add('       (tb_prod_codigo_barras.prdc_empresa = :prdc_empresa)       ');
    Query.SQL.Add('   and (lpad(tb_prod_codigo_barras.prdc_cod_barras, 20, ''0'') = :prdc_cod_barras) ');
    Query.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prdc_cod_barras').AsString := TGlobal.GetInstance.PreencherEspacoEsquerda(pCodBarras, '0', 20);
    Query.Open();
    if (Query.RecordCount > 0) then
    begin
      vProdCodBarras.PrdcProduto := Query.FieldByName('prdc_produto').AsInteger;
      vProdCodBarras.PrdcCodBarras := Query.FieldByName('prdc_cod_barras').AsString;
      vProdCodBarras.PrdcSequencia := Query.FieldByName('prdc_sequencia').AsInteger;
      vProdCodBarras.PrdcPrincipal := Query.FieldByName('prdc_principal').AsString;
      vProdCodBarras.PrdcConversao := Query.FieldByName('prdc_conversao').AsString;
    end
    else
    begin
      vProdCodBarras.PrdcProduto := 0;
      vProdCodBarras.PrdcCodBarras := EmptyStr;
    end;

    Result := vProdCodBarras;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

function RetonarProdutoCodBalanca(pCodBalanca: string): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                       ');
    Query.SQL.Add('    tb_produto.prd_id                                        ');
    Query.SQL.Add('from tb_produto                                              ');
    Query.SQL.Add('where                                                        ');
    Query.SQL.Add('   (                                                         ');
    Query.SQL.Add('      (tb_produto.prd_empresa = :prd_empresa)                ');
    Query.SQL.Add('   and                                                       ');
    Query.SQL.Add('      (tb_produto.prd_balanca_codigo = :prd_cod_balanca)     ');
    Query.SQL.Add('   )                                                         ');
    Query.ParamByName('prd_empresa').AsInteger     := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prd_cod_balanca').AsInteger := StrToInt(pCodBalanca);
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('prd_id').AsInteger
    else
      Result := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarDadosProdutoCompraVenda(pProdutoId: Integer): TProduto;
var
  Query: TFDQuery;
  vProduto: TProduto;
begin
  vProduto := TProduto.Create;
  Query := TFDQuery.Create(nil);
  try
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMProduto.fdtrnsProduto;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('select                                                    ');
      Query.SQL.Add('    tb_produto.prd_empresa,                               ');
      Query.SQL.Add('    tb_produto.prd_id,                                    ');
      Query.SQL.Add('    (select first 1 tb_prod_codigo_barras.prdc_cod_barras from tb_prod_codigo_barras   ');
      Query.SQL.Add('            where (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)                  ');
      Query.SQL.Add('               and (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)            ');
      Query.SQL.Add('               and (tb_prod_codigo_barras.prdc_principal =  ''S'')) as prd_cod_barras, ');
      Query.SQL.Add('    tb_produto.prd_descricao,                             ');
      Query.SQL.Add('    tb_produto.prd_un_compra,                             ');
      Query.SQL.Add('    tb_produto.prd_preco_custo,                           ');
      Query.SQL.Add('    tb_produto.prd_preco_custo_armol,                     ');
      Query.SQL.Add('    tb_produto.prd_un_venda,                              ');
      Query.SQL.Add('    tb_produto.prd_preco_venda,                           ');
      Query.SQL.Add('    tb_produto.prd_tipo_produto,                          ');
      Query.SQL.Add('    tb_produto.prd_marca,                                 ');
      Query.SQL.Add('    tb_produto.prd_status,                                ');
      Query.SQL.Add('    tb_produto.prd_dt_ini_prom,                           ');
      Query.SQL.Add('    tb_produto.prd_dt_fim_prom,                           ');
      Query.SQL.Add('    tb_produto.prd_aplica_desconto,                       ');
      Query.SQL.Add('    tb_produto.prd_calcula_comissao,                                 ');
      Query.SQL.Add('    coalesce(tb_produto.prd_comissao_perc, 0) as prd_comissao_perc,  ');
      Query.SQL.Add('    tb_produto.prd_valor_prom                                        ');
      Query.SQL.Add('from tb_produto                                                      ');
      Query.SQL.Add('where                                                                ');
      Query.SQL.Add('      (tb_produto.prd_empresa = :prd_empresa)                        ');
      Query.SQL.Add('   and (tb_produto.prd_id = :prd_id) ');
      Query.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('prd_id').AsInteger := pProdutoId;
      Query.Open;
      if (Query.RecordCount > 0) then
      begin
        vProduto.PrdID                 :=   Query.FieldByName('prd_id').AsInteger;
        vProduto.PrdCodBarras          :=   Query.FieldByName('prd_cod_barras').AsString;
        vProduto.PrdDescricao          :=   Query.FieldByName('prd_descricao').AsString;
        vProduto.PrdUNCompra           :=   Query.FieldByName('prd_un_compra').AsString;
        vProduto.PrdPrecoCusto         :=   Query.FieldByName('prd_preco_custo').AsCurrency;
        vProduto.PrdUNVenda            :=   Query.FieldByName('prd_un_venda').AsString;
        vProduto.PrdPrecoVenda         :=   Query.FieldByName('prd_preco_venda').AsFloat;
        vProduto.PrdTipoProduto        :=   Query.FieldByName('prd_tipo_produto').AsString;
        vProduto.PrdMarca              :=   Query.FieldByName('prd_marca').AsInteger;
        vProduto.PrdStatus             :=   Query.FieldByName('prd_status').AsString;
        vProduto.PrdDtIniProm          :=   Query.FieldByName('prd_dt_ini_prom').AsCurrency;
        vProduto.PrdDtFimProm          :=   Query.FieldByName('prd_dt_fim_prom').AsCurrency;
        vProduto.PrdValorProm          :=   Query.FieldByName('prd_valor_prom').AsCurrency;
        vProduto.PrdAplicaDesconto     :=   Query.FieldByName('prd_aplica_desconto').AsString;
        vProduto.PrdCalculaComissao    :=   Query.FieldByName('prd_calcula_comissao').AsString;
        vProduto.PrdPercentualComissao :=   Query.FieldByName('prd_comissao_perc').AsCurrency;
      end
      else
      begin
        vProduto.PrdID        := 0;
        vProduto.PrdDescricao := EmptyStr;
      end;
      Query.Close;
    except
      on E : Exception do
      begin
        raise Exception.Create('Atenção! Não foi possível localizar o Produto');
      end;
    end;
  finally
    FreeAndNil(Query);
  end;
  Result := vProduto;
end;

function RetornarEstoqueProduto(pProdutoId: Integer): Currency;
var
  Query: TFDQuery;
  vEstoque: Currency;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                    ');
    Query.SQL.Add(' (select coalesce (produto_estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.prd_id, current_date) ) as estoque_produto ');
    Query.SQL.Add('from tb_produto                                           ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('      (tb_produto.prd_empresa = :prd_empresa)             ');
    Query.SQL.Add('   and (tb_produto.prd_id = :prd_id) ');
    Query.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prd_id').AsInteger := pProdutoId;
    Query.Open;
    vEstoque := Query.FieldByName('estoque_produto').AsCurrency;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vEstoque;
end;

function RetornarEstoqueProdutoNF(pProdutoId: Integer): Currency;
var
  Query: TFDQuery;
  vEstoque: Currency;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                    ');
    Query.SQL.Add(' (select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, current_date) ) as estoque_produto ');
    Query.SQL.Add('from tb_produto                                           ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('      (tb_produto.prd_empresa = :prd_empresa)             ');
    Query.SQL.Add('   and (tb_produto.prd_id = :prd_id) ');
    Query.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prd_id').AsInteger := pProdutoId;
    Query.Open;
    vEstoque := Query.FieldByName('estoque_produto').AsCurrency;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vEstoque;
end;

// Codigo Barras
procedure AbrirQueryCodBarras(pProduto: integer);
begin
  DMProduto.fdqryLISTA_CODIGO_BARRAS.Close;
  DMProduto.fdqryLISTA_CODIGO_BARRAS.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryLISTA_CODIGO_BARRAS.ParamByName('prdc_produto').AsInteger := pProduto;
  DMProduto.fdqryLISTA_CODIGO_BARRAS.Open();
end;

procedure IncluirCodigoBarras(pCodBarras: string);
begin
  DMProduto.fdqryLISTA_CODIGO_BARRAS.Insert;
  DMProduto.fdqryLISTA_CODIGO_BARRASPRDC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryLISTA_CODIGO_BARRASPRDC_SEQUENCIA.AsInteger := SequencialProdutoCodBarras(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger, DMProduto.fdtrnsProduto);
  DMProduto.fdqryLISTA_CODIGO_BARRASPRDC_PRODUTO.AsInteger := DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger;
  DMProduto.fdqryLISTA_CODIGO_BARRASPRDC_COD_BARRAS.AsString := pCodBarras;
  if (DMProduto.fdqryLISTA_CODIGO_BARRAS.RecordCount = 0) then
    DMProduto.fdqryLISTA_CODIGO_BARRASPRDC_PRINCIPAL.AsString := 'S'
  else
    DMProduto.fdqryLISTA_CODIGO_BARRASPRDC_PRINCIPAL.AsString := 'N';

  UClassProduto.ExportarCodigoBarrasEmpresasHeranca(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger, DMProduto.fdqryLISTA_CODIGO_BARRASPRDC_SEQUENCIA.AsInteger, pCodBarras, DMProduto.fdqryLISTA_CODIGO_BARRASPRDC_PRINCIPAL.AsString);

  DMProduto.fdqryLISTA_CODIGO_BARRAS.Post;
end;

function SequencialProdutoCodBarras(pProduto: integer; pTransacao: TFDTransaction): Integer;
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
    Query.SQL.Add('select coalesce(max(tb_prod_codigo_barras.prdc_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_prod_codigo_barras                                                    ');
    Query.SQL.Add('where                                                                     ');
    Query.SQL.Add('  (tb_prod_codigo_barras.prdc_empresa = :prdc_empresa) and                ');
    Query.SQL.Add('  (tb_prod_codigo_barras.prdc_produto = :prdc_produto)                    ');
    Query.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prdc_produto').AsInteger := pProduto;
    Query.Open;
    proximo_id := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

procedure ExcluirCodigoBarrasProduto(pProduto : integer; pCodigoBarras: string = '');
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_PROD_CODIGO_BARRAS               ');
    Query.SQL.Add(' where (PRDC_EMPRESA = :PRDC_EMPRESA)            ');
    Query.SQL.Add('       and (PRDC_PRODUTO = :PRDC_PRODUTO)        ');

    if (pCodigoBarras <> '') then
      Query.SQL.Add('       and (PRDC_COD_BARRAS = :PRDC_COD_BARRAS)  ');

    Query.ParamByName('PRDC_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('PRDC_PRODUTO').AsInteger := pProduto;
    if (pCodigoBarras <> '') then
      Query.ParamByName('PRDC_COD_BARRAS').AsString := pCodigoBarras;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;

  UClassProduto.ExcluirCodigoBarrasEmpresasHeranca(pProduto, pCodigoBarras);
end;

// Promocao
procedure AbrirQueryListaPromocao(pProduto: Integer);
begin
  DMProduto.fdqryLISTA_PRODUTO_PROMOCAO.Close;
  DMProduto.fdqryLISTA_PRODUTO_PROMOCAO.ParamByName('prdm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryLISTA_PRODUTO_PROMOCAO.ParamByName('prdm_produto').AsInteger := pProduto;
  DMProduto.fdqryLISTA_PRODUTO_PROMOCAO.Open();
end;

procedure FecharQueryListaPromocao();
begin
  DMProduto.fdqryLISTA_PRODUTO_PROMOCAO.Close;
end;

procedure AbrirQueryPromocao(pAbertura: TParametro);
begin
  DMProduto.fdqryTB_PRODUTO_PROMOCAO.Close;
  DMProduto.fdqryTB_PRODUTO_PROMOCAO.ParamByName('prdm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryTB_PRODUTO_PROMOCAO.ParamByName('prdm_produto').AsInteger := pAbertura.pInteger01;
  DMProduto.fdqryTB_PRODUTO_PROMOCAO.ParamByName('prdm_sequencia').AsInteger := pAbertura.pInteger02;
  DMProduto.fdqryTB_PRODUTO_PROMOCAO.Open();
end;

procedure IniciarCadastroPromocao(Acao: String; pAbertura: TParametro);
begin
  DMProduto.fdqryTB_PRODUTO_PROMOCAO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryPromocao(pAbertura);

    // 2 - Incluir o novo registro
    DMProduto.fdqryTB_PRODUTO_PROMOCAO.Insert;

    // 3 - Preencher Chaves
    DMProduto.fdqryTB_PRODUTO_PROMOCAOPRDM_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMProduto.fdqryTB_PRODUTO_PROMOCAOPRDM_PRODUTO.AsInteger := pAbertura.pInteger01;
    DMProduto.fdqryTB_PRODUTO_PROMOCAOPRDM_SEQUENCIA.AsInteger := UClassProduto.SequencialProdutoPromocao(DMProduto.fdqryTB_PRODUTO_PROMOCAOPRDM_PRODUTO.AsInteger, DMProduto.fdtrnsProduto);
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryPromocao(pAbertura);
  end;
end;

procedure FinalizarCadastroPromocao(Botao, Acao: string);
var
  vUnidade: string;
begin
  vUnidade := 'Qtde Inicial: ' + DMProduto.fdqryTB_PRODUTO_PROMOCAOPRDM_QTDE_INI.AsString + ' Qtde Final: ' + DMProduto.fdqryTB_PRODUTO_PROMOCAOPRDM_QTDE_FIM.AsString + ' Valor: ' + DMProduto.fdqryTB_PRODUTO_PROMOCAOPRDM_VALOR_PROM.AsString;
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') then
    begin
      if (DMProduto.fdqryTB_PRODUTO_PROMOCAO.State in [dsInsert, dsEdit]) then
        DMProduto.fdqryTB_PRODUTO_PROMOCAO.Post;
      // Exportar Empresasm que herdam
      if (Acao = 'I') or (Acao = 'A') then
//        UClassProduto.ExportarProdGradeEmpresasHeranca();
    end
    else
    if (Acao = 'E') then
    begin
      if (DMProduto.fdqryTB_PRODUTO_PROMOCAO.Active) then
        DMProduto.fdqryTB_PRODUTO_PROMOCAO.Delete;
    end;

    if (Acao <> 'V') then
    begin
      QryPromocaoNovo := DMProduto.fdqryTB_PRODUTO_PROMOCAO;
      UClassAuditoria.AuditarQuery('TB_PRODUTO', 'PRODUTOS PROMOCAO', DMProduto.fdqryTB_PRODUTOPRD_ID.AsString, vUnidade, Acao, getNow, QryPromocaoAnt, QryPromocaoNovo, DMProduto.fdtrnsProduto, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMProduto.fdqryTB_PRODUTO_PROMOCAO.State in [dsEdit, dsInsert]) then
      DMProduto.fdqryTB_PRODUTO_PROMOCAO.Cancel;
  end;
  DMProduto.fdqryTB_PRODUTO_PROMOCAO.Close;
end;

function SequencialProdutoPromocao(pProduto: integer; pTransacao: TFDTransaction): Integer;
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
    Query.SQL.Add('select coalesce(max(tb_produto_promocao.prdm_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_produto_promocao                                                   ');
    Query.SQL.Add('where                                                                      ');
    Query.SQL.Add('  (tb_produto_promocao.prdm_empresa = :prdm_empresa) and                     ');
    Query.SQL.Add('  (tb_produto_promocao.prdm_produto = :prdm_produto)                 ');
    Query.ParamByName('prdm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prdm_produto').AsInteger := pProduto;
    Query.Open;
    proximo_id := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

// Tributos
procedure AbrirQueryTributo(pProduto: Integer);
begin
  DMProduto.fdqryTB_PRODUTO_TRIBUTO.Close;
  DMProduto.fdqryTB_PRODUTO_TRIBUTO.ParamByName('prdt_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryTB_PRODUTO_TRIBUTO.ParamByName('prdt_produto').AsInteger := pProduto;
  DMProduto.fdqryTB_PRODUTO_TRIBUTO.Open();
end;

function RetornarDadosProdutoTributo(pProdutoId: Integer): TProdutoTributo;
var
  Query: TFDQuery;
  vProdutoTributo: TProdutoTributo;
begin
  vProdutoTributo := TProdutoTributo.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                   ');
    Query.SQL.Add('    tb_produto_tributo.prdt_produto,                     ');
    Query.SQL.Add('    tb_produto_tributo.prdt_tipo_produto,                ');
    Query.SQL.Add('    tb_produto_tributo.prdt_icms_cst,                    ');
    Query.SQL.Add('    tb_produto_tributo.prdt_icms_aliq,                   ');
    Query.SQL.Add('    tb_produto_tributo.prdt_icms_mva,                    ');
    Query.SQL.Add('    tb_produto_tributo.prdt_icms_mod_bc,                 ');
    Query.SQL.Add('    tb_produto_tributo.prdt_icms_st_mod_bc,              ');
    Query.SQL.Add('    tb_produto_tributo.prdt_icms_st_aliq,                ');
    Query.SQL.Add('    tb_produto_tributo.prdt_icms_st_red_bc,              ');
    Query.SQL.Add('    tb_produto_tributo.prdt_icms_red_bc,                 ');
    Query.SQL.Add('    tb_produto_tributo.prdt_ipi_cst,                     ');
    Query.SQL.Add('    tb_produto_tributo.prdt_ipi_aliq,                    ');
    Query.SQL.Add('    tb_produto_tributo.prdt_pis_cst_sai,                 ');
    Query.SQL.Add('    tb_produto_tributo.prdt_pis_nat,                     ');
    Query.SQL.Add('    tb_produto_tributo.prdt_pis_aliq_sai,                ');
    Query.SQL.Add('    tb_produto_tributo.prdt_pis_cst_ent,                 ');
    Query.SQL.Add('    tb_produto_tributo.prdt_pis_aliq_ent,                ');
    Query.SQL.Add('    tb_produto_tributo.prdt_confins_cst_sai,             ');
    Query.SQL.Add('    tb_produto_tributo.prdt_confins_nat,                 ');
    Query.SQL.Add('    tb_produto_tributo.prdt_confins_aliq_sai,            ');
    Query.SQL.Add('    tb_produto_tributo.prdt_confins_cst_ent,             ');
    Query.SQL.Add('    tb_produto_tributo.prdt_confins_aliq_ent,            ');
    Query.SQL.Add('    tb_produto_tributo.prdt_icms_origem,                 ');
    Query.SQL.Add('    tb_produto_tributo.prdt_icms_csosn,                  ');
    Query.SQL.Add('    tb_produto_tributo.prdt_icms_aliq_cred,              ');
    Query.SQL.Add('    tb_produto_tributo.prdt_grupo_trib,                  ');
    Query.SQL.Add('    tb_produto_tributo.prdt_tributacao_ecf,              ');
    Query.SQL.Add('    tb_produto_tributo.prdt_cest                         ');
    Query.SQL.Add('from tb_produto_tributo                                  ');
    Query.SQL.Add('where                                                    ');
    Query.SQL.Add('      (tb_produto_tributo.prdt_empresa = :prdt_empresa)  ');
    Query.SQL.Add('   and                                                   ');
    Query.SQL.Add('      (tb_produto_tributo.prdt_produto = :prdt_produto)  ');

    Query.ParamByName('prdt_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prdt_produto').AsInteger := pProdutoId;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vProdutoTributo.PrdtProduto          :=   Query.FieldByName('prdt_produto').AsInteger;
      vProdutoTributo.PrdtTipoProduto      :=   Query.FieldByName('prdt_tipo_produto').AsString;
      vProdutoTributo.PrdtIcmsCst          :=   Query.FieldByName('prdt_icms_cst').AsString;
      vProdutoTributo.PrdtIcmsAliq         :=   Query.FieldByName('prdt_icms_aliq').AsCurrency;
      vProdutoTributo.PrdtIcmsModBC        :=   Query.FieldByName('prdt_icms_mod_bc').AsString;
      vProdutoTributo.PrdtIcmsStModBC      :=   Query.FieldByName('prdt_icms_st_mod_bc').AsString;
      vProdutoTributo.PrdtIcmsStAliq       :=   Query.FieldByName('prdt_icms_st_aliq').AsCurrency;
      vProdutoTributo.PrdtIcmsStRedBC      :=   Query.FieldByName('prdt_icms_st_red_bc').AsCurrency;
      vProdutoTributo.PrdtIcmsRedBC        :=   Query.FieldByName('prdt_icms_red_bc').AsCurrency;
      vProdutoTributo.PrdtIcmsMVA          :=   Query.FieldByName('prdt_icms_mva').AsCurrency;
      vProdutoTributo.PrdtIpiCst           :=   Query.FieldByName('prdt_ipi_cst').AsString;
      vProdutoTributo.PrdtIpiAliq          :=   Query.FieldByName('prdt_ipi_aliq').AsCurrency;
      vProdutoTributo.PrdtPisCstSai        :=   Query.FieldByName('prdt_pis_cst_sai').AsString;
      vProdutoTributo.PrdtPisNat           :=   Query.FieldByName('prdt_pis_nat').AsString;
      vProdutoTributo.PrdtPisAliqSai       :=   Query.FieldByName('prdt_pis_aliq_sai').AsCurrency;
      vProdutoTributo.PrdtPisCstEnt        :=   Query.FieldByName('prdt_pis_cst_ent').AsString;
      vProdutoTributo.PrdtPisAliqEnt       :=   Query.FieldByName('prdt_pis_aliq_ent').AsCurrency;
      vProdutoTributo.PrdtConfinsCstSai    :=   Query.FieldByName('prdt_confins_cst_sai').AsString;
      vProdutoTributo.PrdtConfinsNat       :=   Query.FieldByName('prdt_confins_nat').AsString;
      vProdutoTributo.PrdtConfinsAliqSai   :=   Query.FieldByName('prdt_confins_aliq_sai').AsCurrency;
      vProdutoTributo.PrdtConfinsCstEnt    :=   Query.FieldByName('prdt_confins_cst_ent').AsString;
      vProdutoTributo.PrdtConfinsAliqEnt   :=   Query.FieldByName('prdt_confins_aliq_ent').AsCurrency;
      vProdutoTributo.PrdtIcmsOrigem       :=   Query.FieldByName('prdt_icms_origem').AsString;
      vProdutoTributo.PrdtIcmsCsosn        :=   Query.FieldByName('prdt_icms_csosn').AsString;
      vProdutoTributo.PrdtIcmsAliqCred     :=   Query.FieldByName('prdt_icms_aliq_cred').AsCurrency;
      if (Query.FieldByName('prdt_icms_aliq').AsCurrency > 0) then
        vProdutoTributo.PrdtTributacaoECF  :=   Query.FieldByName('prdt_icms_aliq').AsString
      else
        vProdutoTributo.PrdtTributacaoECF  :=   Query.FieldByName('prdt_tributacao_ecf').AsString;
      vProdutoTributo.PrdtGrupoTrib        :=   Query.FieldByName('prdt_grupo_trib').AsInteger;
      vProdutoTributo.PrdtCest             :=   Query.FieldByName('prdt_cest').AsString;
    end
    else
      vProdutoTributo.PrdtProduto          := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vProdutoTributo;
end;

function RetornarDadosProdutoTributoFrenteFiscal(pProdutoId: Integer): TProdutoTributo;
var
  Query: TFDQuery;
  vProdutoTributo: TProdutoTributo;
begin
  vProdutoTributo := TProdutoTributo.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                                          ');
    Query.SQL.Add('    tb_produto_tributo.prdt_produto,                                                            ');
    Query.SQL.Add('    tb_produto_tributo.prdt_icms_aliq,                                                          ');
    Query.SQL.Add('    case When tb_produto_tributo.prdt_icms_aliq > 0 then tb_produto_tributo.prdt_icms_aliq      ');
    Query.SQL.Add('         When tb_produto_tributo.prdt_icms_aliq = 0 then tb_produto_tributo.prdt_tributacao_ecf ');
    Query.SQL.Add('    end as prdt_tributacao,                                                                     ');
    Query.SQL.Add('    tb_produto_tributo.prdt_cest                                                                ');
    Query.SQL.Add('from tb_produto_tributo                                                                         ');
    Query.SQL.Add('where                                                                                           ');
    Query.SQL.Add('   (tb_produto_tributo.prdt_empresa = :prdt_empresa)                                            ');
    Query.SQL.Add('   and                                                                                          ');
    Query.SQL.Add('   (tb_produto_tributo.prdt_produto = :prdt_produto)                                            ');
    Query.ParamByName('prdt_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prdt_produto').AsInteger := pProdutoId;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vProdutoTributo.PrdtProduto       :=   Query.FieldByName('prdt_produto').AsInteger;
      vProdutoTributo.PrdtIcmsAliq      :=   Query.FieldByName('prdt_icms_aliq').AsCurrency;
      vProdutoTributo.PrdtTributacaoECF :=   Query.FieldByName('prdt_tributacao').AsString;
      vProdutoTributo.PrdtCEST          :=   Query.FieldByName('prdt_cest').AsString;
    end
    else
      vProdutoTributo.PrdtProduto       := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vProdutoTributo;
end;

// Produto Ntricional
procedure AbrirQueryNutricional(pAbertura: TParametro);
begin
  DMProduto.fdqryTB_PRODUTO_NUTRICIONAL.Close;
  DMProduto.fdqryTB_PRODUTO_NUTRICIONAL.ParamByName('prdn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryTB_PRODUTO_NUTRICIONAL.ParamByName('prdn_produto').AsInteger := pAbertura.pInteger01;
  DMProduto.fdqryTB_PRODUTO_NUTRICIONAL.Open;
end;

procedure IncluirProdutoNutricional(pAbertura: TParametro);
begin
  // Incluir Codigo de balança
  DMProduto.fdqryTB_PRODUTOPRD_BALANCA_CODIGO.AsInteger := TGlobal.GetInstance.proximoID('TB_PRODUTO_BALANCA');

  DMProduto.fdqryTB_PRODUTO_NUTRICIONAL.Close;

  // 1 - Abrir o dataset
  AbrirQueryNutricional(pAbertura);

  // 2 - Incluir o novo registro
  DMProduto.fdqryTB_PRODUTO_NUTRICIONAL.Insert;

  // 3 - Buscar o ultimo sequencial
  DMProduto.fdqryTB_PRODUTO_NUTRICIONALPRDN_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryTB_PRODUTO_NUTRICIONALPRDN_PRODUTO.AsInteger := pAbertura.pInteger01;

  // 4 - Preecher os campos chave
end;

// Produto Movimentaçoes Nota Fiscal
procedure AbrirQueryMovNF(pProduto: Integer);
begin
  DMProduto.fdqryLISTA_PRODUTO_MOV_NF.Close;
  DMProduto.fdqryLISTA_PRODUTO_MOV_NF.ParamByName('pmnf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryLISTA_PRODUTO_MOV_NF.ParamByName('pmnf_produto').AsInteger := pProduto;
  DMProduto.fdqryLISTA_PRODUTO_MOV_NF.Open();
end;

procedure FecharQueryMovimentacaoNF();
begin
  DMProduto.fdqryLISTA_PRODUTO_MOV_NF.Close;
end;

procedure IncluirMovimentacaoProdutoNF(pProdutoMov: TProdutoItem; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
   Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('insert into TB_PRODUTO_MOVIMENTO_NF (  PMNF_EMPRESA,         ');
    Query.SQL.Add('                                       PMNF_PRODUTO,         ');
    Query.SQL.Add('                                       PMNF_SEQUENCIA,       ');
    Query.SQL.Add('                                       PMNF_TIPO,            ');
    Query.SQL.Add('                                       PMNF_DT_MOVIMENTO,    ');
    Query.SQL.Add('                                       PMNF_QUANTIDADE,      ');
    Query.SQL.Add('                                       PMNF_CUSTO_UN,        ');
    Query.SQL.Add('                                       PMNF_CUSTO,           ');
    Query.SQL.Add('                                       PMNF_ORIGEM_NUMERO,   ');
    Query.SQL.Add('                                       PMNF_ORIGEM_ITEM,     ');
    Query.SQL.Add('                                       PMNF_ORIGEM_MOVIMENTO,');
    Query.SQL.Add('                                       PMNF_DT_LANCAMENTO,   ');
    Query.SQL.Add('                                       PMNF_USUARIO,         ');
    Query.SQL.Add('                                       PMNF_PROD_COR,        ');
    Query.SQL.Add('                                       PMNF_HISTORICO)       ');
    Query.SQL.Add('                            values (:PMNF_EMPRESA,           ');
    Query.SQL.Add('                                    :PMNF_PRODUTO,           ');
    Query.SQL.Add('                                    :PMNF_SEQUENCIA,         ');
    Query.SQL.Add('                                    :PMNF_TIPO,              ');
    Query.SQL.Add('                                    :PMNF_DT_MOVIMENTO,      ');
    Query.SQL.Add('                                    :PMNF_QUANTIDADE,        ');
    Query.SQL.Add('                                    :PMNF_CUSTO_UN,          ');
    Query.SQL.Add('                                    :PMNF_CUSTO,             ');
    Query.SQL.Add('                                    :PMNF_ORIGEM_NUMERO,     ');
    Query.SQL.Add('                                    :PMNF_ORIGEM_ITEM,       ');
    Query.SQL.Add('                                    :PMNF_ORIGEM_MOVIMENTO,  ');
    Query.SQL.Add('                                    :PMNF_DT_LANCAMENTO,     ');
    Query.SQL.Add('                                    :PMNF_USUARIO,           ');
    Query.SQL.Add('                                    :PMNF_PROD_COR,          ');
    Query.SQL.Add('                                    :PMNF_HISTORICO)         ');
    // Prencher Parametros
    Query.ParamByName('PMNF_EMPRESA').AsInteger           := TGlobal.GetInstance.EmpId;
    Query.ParamByName('PMNF_PRODUTO').AsInteger           := pProdutoMov.PrdmProduto;
    Query.ParamByName('PMNF_SEQUENCIA').AsInteger         := UClassProduto.SequencialProdutoMovNF(pProdutoMov.PrdmProduto, pTransacao);
    Query.ParamByName('PMNF_TIPO').AsString               := pProdutoMov.PrdmTipo;
    Query.ParamByName('PMNF_DT_MOVIMENTO').AsDate         := pProdutoMov.PrdmDtMovimento;
    Query.ParamByName('PMNF_QUANTIDADE').AsFloat          := pProdutoMov.PrdmQuantidade;
    Query.ParamByName('PMNF_ORIGEM_NUMERO').AsInteger     := pProdutoMov.PrdmOrigemNumero;

    // Calcular Custo Medio Apenas se já não tiver sido informado
    if not(pProdutoMov.PrdmCustoUN  > 0) then
    begin
      pProdutoMov.PrdmCustoUN                               := UClassProduto.RetornarCustoMedioNF(pProdutoMov.PrdmProduto, pProdutoMov.PrdmDtMovimento);
      pProdutoMov.PrdmCusto                                 := (pProdutoMov.PrdmQuantidade * pProdutoMov.PrdmCustoUN);
    end;
    Query.ParamByName('PMNF_CUSTO_UN').AsFloat            := pProdutoMov.PrdmCustoUN;
    Query.ParamByName('PMNF_CUSTO').AsFloat               := pProdutoMov.PrdmCusto;

    if (pProdutoMov.PrdmOrigemItem > 0) then
      Query.ParamByName('PMNF_ORIGEM_ITEM').AsInteger := pProdutoMov.PrdmOrigemItem
    else
      Query.ParamByName('PMNF_ORIGEM_ITEM').IsNull;

    Query.ParamByName('PMNF_ORIGEM_MOVIMENTO').AsString   := pProdutoMov.PrdmOrigemMovimento;
    Query.ParamByName('PMNF_DT_LANCAMENTO').AsDateTime    := pProdutoMov.PrdmDtLancamento;
    Query.ParamByName('PMNF_USUARIO').AsInteger           := pProdutoMov.PrdmUsuario;

    if (pProdutoMov.PrdmProdCor > 0) then
      Query.ParamByName('PMNF_PROD_COR').AsInteger := pProdutoMov.PrdmProdCor
    else
      Query.ParamByName('PMNF_PROD_COR').IsNull;
    Query.ParamByName('PMNF_HISTORICO').AsString          := pProdutoMov.PrdmHistorico;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function SequencialProdutoMovNF(pProduto: integer; pTransacao: TFDTransaction): Integer;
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
    Query.SQL.Add('select coalesce(max(tb_produto_movimento_nf.pmnf_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_produto_movimento_nf                                                   ');
    Query.SQL.Add('where                                                                      ');
    Query.SQL.Add('  (tb_produto_movimento_nf.pmnf_empresa = :pmnf_empresa) and                     ');
    Query.SQL.Add('  (tb_produto_movimento_nf.pmnf_produto = :pmnf_produto)                 ');
    Query.ParamByName('pmnf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pmnf_produto').AsInteger := pProduto;
    Query.Open;
    proximo_id := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

procedure ExcluirProdutoMovNF(pProduto: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_PRODUTO_MOVIMENTO_NF       ');
    Query.SQL.Add(' where (PMNF_EMPRESA = :PMNF_EMPRESA) and  ');
    Query.SQL.Add('      (PMNF_PRODUTO = :PMNF_PRODUTO)       ');

    Query.ParamByName('PMNF_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('PMNF_PRODUTO').AsInteger := pProduto;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirMovimentacaoEstoqueNF(pOrigem: string; pNumeroOrigem, pItemOrigem: integer; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_produto_movimento_nf                           ');
    Query.SQL.Add(' where (pmnf_empresa = :pmnf_empresa) and                   ');
    Query.SQL.Add('       (pmnf_origem_movimento = :pmnf_origem_movimento) and ');
    Query.SQL.Add('       (pmnf_origem_numero = :pmnf_origem_numero)           ');

    Query.ParamByName('pmnf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pmnf_origem_movimento').AsString := pOrigem;
    Query.ParamByName('pmnf_origem_numero').AsInteger := pNumeroOrigem;
    Query.ExecSQL;
    if (pTransacao.Active) then
      pTransacao.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

// Movimentação Produto
procedure AbrirQueryMov(pProduto: Integer);
begin
  DMProduto.fdqryLISTA_PRODUTO_MOV.Close;
  DMProduto.fdqryLISTA_PRODUTO_MOV.ParamByName('prdm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryLISTA_PRODUTO_MOV.ParamByName('prdm_produto').AsInteger := pProduto;
  DMProduto.fdqryLISTA_PRODUTO_MOV.Open();
end;
procedure FecharQueryMovimentacao();
begin
  DMProduto.fdqryLISTA_PRODUTO_MOV.Close;
end;

procedure IncluirMovimentacaoProduto(pProdutoMov: TProdutoItem; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('insert into TB_PRODUTO_MOVIMENTO(PRDM_EMPRESA,               ');
    Query.SQL.Add('                                 PRDM_PRODUTO,               ');
    Query.SQL.Add('                                 PRDM_SEQUENCIA,             ');
    Query.SQL.Add('                                 PRDM_TIPO,                  ');
    Query.SQL.Add('                                 PRDM_DT_MOVIMENTO,          ');
    Query.SQL.Add('                                 PRDM_QUANTIDADE,            ');
    Query.SQL.Add('                                 PRDM_CUSTO_UN,              ');
    Query.SQL.Add('                                 PRDM_CUSTO,                 ');
    Query.SQL.Add('                                 PRDM_ORIGEM_NUMERO,         ');
    Query.SQL.Add('                                 PRDM_ORIGEM_ITEM,           ');
    Query.SQL.Add('                                 PRDM_ORIGEM_MOVIMENTO,      ');
    Query.SQL.Add('                                 PRDM_DT_LANCAMENTO,         ');
    Query.SQL.Add('                                 PRDM_USUARIO,               ');
    Query.SQL.Add('                                 PRDM_PROD_COR,              ');
    Query.SQL.Add('                                 PRDM_GRADE,                 ');
    Query.SQL.Add('                                 PRDM_HISTORICO)             ');
    Query.SQL.Add('                            values (:PRDM_EMPRESA,           ');
    Query.SQL.Add('                                    :PRDM_PRODUTO,           ');
    Query.SQL.Add('                                    :PRDM_SEQUENCIA,         ');
    Query.SQL.Add('                                    :PRDM_TIPO,              ');
    Query.SQL.Add('                                    :PRDM_DT_MOVIMENTO,      ');
    Query.SQL.Add('                                    :PRDM_QUANTIDADE,        ');
    Query.SQL.Add('                                    :PRDM_CUSTO_UN,          ');
    Query.SQL.Add('                                    :PRDM_CUSTO,             ');
    Query.SQL.Add('                                    :PRDM_ORIGEM_NUMERO,     ');
    Query.SQL.Add('                                    :PRDM_ORIGEM_ITEM,       ');
    Query.SQL.Add('                                    :PRDM_ORIGEM_MOVIMENTO,  ');
    Query.SQL.Add('                                    :PRDM_DT_LANCAMENTO,     ');
    Query.SQL.Add('                                    :PRDM_USUARIO,           ');
    Query.SQL.Add('                                    :PRDM_PROD_COR,          ');
    Query.SQL.Add('                                    :PRDM_GRADE,        ');
    Query.SQL.Add('                                    :PRDM_HISTORICO)         ');
    // Prencher Parametros
    Query.ParamByName('PRDM_EMPRESA').AsInteger           := TGlobal.GetInstance.EmpId;
    Query.ParamByName('PRDM_PRODUTO').AsInteger           := pProdutoMov.PrdmProduto;
    Query.ParamByName('PRDM_SEQUENCIA').AsInteger         := UClassProduto.SequencialProdutoMov(pProdutoMov.PrdmProduto, pTransacao);
    Query.ParamByName('PRDM_TIPO').AsString               := pProdutoMov.PrdmTipo;
    Query.ParamByName('PRDM_DT_MOVIMENTO').AsDate         := pProdutoMov.PrdmDtMovimento;
    Query.ParamByName('PRDM_QUANTIDADE').AsFloat          := pProdutoMov.PrdmQuantidade;

    // Calcular Custo Medio Apenas se já não tiver sido informado
    if not(pProdutoMov.PrdmCustoUN  > 0) then
    begin
      pProdutoMov.PrdmCustoUN                               := UClassProduto.RetornarCustoMedio(pProdutoMov.PrdmProduto, pProdutoMov.PrdmDtMovimento);
      pProdutoMov.PrdmCusto                                 := (pProdutoMov.PrdmQuantidade * pProdutoMov.PrdmCustoUN);
    end;

    Query.ParamByName('PRDM_CUSTO_UN').AsFloat            := pProdutoMov.PrdmCustoUN;
    Query.ParamByName('PRDM_CUSTO').AsFloat               := pProdutoMov.PrdmCusto;

    Query.ParamByName('PRDM_ORIGEM_NUMERO').AsInteger     := pProdutoMov.PrdmOrigemNumero;

    if (pProdutoMov.PrdmOrigemItem > 0) then
      Query.ParamByName('PRDM_ORIGEM_ITEM').AsInteger := pProdutoMov.PrdmOrigemItem
    else
      Query.ParamByName('PRDM_ORIGEM_ITEM').IsNull;

    Query.ParamByName('PRDM_ORIGEM_MOVIMENTO').AsString   := pProdutoMov.PrdmOrigemMovimento;
    Query.ParamByName('PRDM_DT_LANCAMENTO').AsDateTime    := pProdutoMov.PrdmDtLancamento;
    Query.ParamByName('PRDM_USUARIO').AsInteger           := pProdutoMov.PrdmUsuario;

    if (pProdutoMov.PrdmProdCor > 0) then
      Query.ParamByName('PRDM_PROD_COR').AsInteger := pProdutoMov.PrdmProdCor
    else
      Query.ParamByName('PRDM_PROD_COR').Clear;

    if (pProdutoMov.PrdmProdGrade > 0) then
      Query.ParamByName('PRDM_GRADE').AsInteger := pProdutoMov.PrdmProdGrade
    else
      Query.ParamByName('PRDM_GRADE').Clear;

    Query.ParamByName('PRDM_HISTORICO').AsString          := pProdutoMov.PrdmHistorico;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function SequencialProdutoMov(pProduto: integer; pTransacao: TFDTransaction): Integer;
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
    Query.SQL.Add('select coalesce(max(tb_produto_movimento.prdm_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_produto_movimento                                                   ');
    Query.SQL.Add('where                                                                       ');
    Query.SQL.Add('  (tb_produto_movimento.prdm_empresa = :prdm_empresa) and                     ');
    Query.SQL.Add('  (tb_produto_movimento.prdm_produto = :prdm_produto)                        ');
    Query.ParamByName('prdm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prdm_produto').AsInteger := pProduto;
    Query.Open;
    proximo_id := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

procedure ExcluirProdutoMov(pProduto: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_PRODUTO_MOVIMENTO            ');
    Query.SQL.Add(' where (PRDM_EMPRESA = :PRDM_EMPRESA) and     ');
    Query.SQL.Add('      (PRDM_PRODUTO = :PRDM_PRODUTO)  ');

    Query.ParamByName('PRDM_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('PRDM_PRODUTO').AsInteger := pProduto;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirMovimentacaoEstoque(pOrigem: string; pNumeroOrigem, pItemOrigem: integer; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_produto_movimento                           ');
    Query.SQL.Add(' where (prdm_empresa = :prdm_empresa) and                   ');
    Query.SQL.Add('       (prdm_origem_movimento = :prdm_origem_movimento) and ');
    Query.SQL.Add('       (prdm_origem_numero = :prdm_origem_numero)           ');
    if (pItemOrigem > 0) then
      Query.SQL.Add('      and (prdm_origem_item = :prdm_origem_item)           ');

    Query.ParamByName('prdm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prdm_origem_movimento').AsString := pOrigem;
    Query.ParamByName('prdm_origem_numero').AsInteger := pNumeroOrigem;
    if (pItemOrigem > 0) then
      Query.ParamByName('prdm_origem_item').AsInteger := pItemOrigem;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarEstoqueInicial(pProduto, pProdutoCor: Integer): Currency;
var
  Query: TFDQuery;
  vEstoqueInicial: Currency;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select first 1                                                           ');
    Query.SQL.Add('     tb_produto_movimento.prdm_quantidade                                 ');
    Query.SQL.Add(' from tb_produto_movimento                                                ');
    Query.SQL.Add(' where                                                                    ');
    Query.SQL.Add('    (tb_produto_movimento.prdm_empresa = :prdm_empresa)                   ');
    Query.SQL.Add('    and (tb_produto_movimento.prdm_produto = :prdm_produto)               ');
    if (pProdutoCor > 0) then
      Query.SQL.Add('    and (tb_produto_movimento.prdm_prod_cor = :prdm_prod_cor)           ');
    Query.SQL.Add('    and (tb_produto_movimento.prdm_tipo = ''ACE'')                        ');
    Query.SQL.Add(' order by tb_produto_movimento.prdm_sequencia                             ');

    Query.ParamByName('prdm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prdm_produto').AsInteger := pProduto;
    if (pProdutoCor > 0) then
      Query.ParamByName('prdm_prod_cor').AsInteger := pProdutoCor;
    Query.Open;
    vEstoqueInicial := Query.FieldByName('prdm_quantidade').AsCurrency;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vEstoqueInicial;
end;

procedure AtualizarEstoqueInicial(pProduto, pCor: Integer; pNovoEstoque: Currency);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_produto_movimento                             ');
    Query.SQL.Add(' set prdm_quantidade = :prdm_quantidade                  ');
    Query.SQL.Add(' where (prdm_empresa = :prdm_empresa) and                ');
    Query.SQL.Add('       (prdm_produto = :prdm_produto) and                ');
    Query.SQL.Add('       (prdm_prod_cor = :prdm_prod_cor) and              ');
    Query.SQL.Add('       (prdm_tipo = ''ACE'')                             ');

    Query.ParamByName('prdm_quantidade').AsCurrency := pNovoEstoque;
    Query.ParamByName('prdm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prdm_produto').AsInteger := pProduto;
    Query.ParamByName('prdm_prod_cor').AsInteger := pCor;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

  // Veiculo
procedure IncluirProdutoVeiculo(pAbertura: TParametro);
begin
  DMProduto.fdqryTB_PRODUTO_VEIC.Close;

  // 1 - Abrir o dataset
  AbrirQueryVeiculo(pAbertura);

  // 2 - Incluir o novo registro
  DMProduto.fdqryTB_PRODUTO_VEIC.Insert;

  // 3 - Buscar o ultimo sequencial
  DMProduto.fdqryTB_PRODUTO_VEICPRDV_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryTB_PRODUTO_VEICPRDV_PRODUTO.AsInteger := pAbertura.pInteger01;

  // 4 - Preecher os campos chave
  DMProduto.fdqryTB_PRODUTO_VEICPRDV_CMT.AsInteger := 0;
  DMProduto.fdqryTB_PRODUTO_VEICPRDV_POTENCIA.AsInteger := 0;
  DMProduto.fdqryTB_PRODUTO_VEICPRDV_CILINDRADAS.AsInteger := 0;
  DMProduto.fdqryTB_PRODUTO_VEICPRDV_LOTACAO.AsInteger := 0;
  DMProduto.fdqryTB_PRODUTO_VEICPRDV_DIST_ENTRE_EIXOS.AsInteger := 0;

end;

procedure AbrirQueryVeiculo(pAbertura: TParametro);
begin
  DMProduto.fdqryTB_PRODUTO_VEIC.Close;
  DMProduto.fdqryTB_PRODUTO_VEIC.ParamByName('prdv_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryTB_PRODUTO_VEIC.ParamByName('prdv_produto').AsInteger := pAbertura.pInteger01;
  DMProduto.fdqryTB_PRODUTO_VEIC.Open;

  // Abrir Query Cores
  UclassProduto.AbrirQueryListaCores(pAbertura.pInteger01);
  // Abrir Query Chassi
  UclassProduto.AbrirQueryListaChassi(pAbertura.pInteger01, 0, EmptyStr);
end;

function RetornarDadosProdutoVeiculo(pProdutoId: Integer): TProdutoVeiculo;
var
  Query: TFDQuery;
  vProdutoVeiculo: TProdutoVeiculo;
begin
  vProdutoVeiculo := TProdutoVeiculo.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                         ');
    Query.SQL.Add('    tb_produto_veic.prdv_empresa,              ');
    Query.SQL.Add('    tb_produto_veic.prdv_produto,              ');
    Query.SQL.Add('    tb_produto_veic.prdv_tipo_veiculo,         ');
    Query.SQL.Add('    tb_produto_veic.prdv_especie_veiculo,      ');
    Query.SQL.Add('    tb_produto_veic.prdv_marca_modelo,         ');
    Query.SQL.Add('    tb_produto_veic.prdv_tipo_combustivel,     ');
    Query.SQL.Add('    tb_produto_veic.prdv_potencia,             ');
    Query.SQL.Add('    tb_produto_veic.prdv_cilindradas,          ');
    Query.SQL.Add('    tb_produto_veic.prdv_cmt,                  ');
    Query.SQL.Add('    tb_produto_veic.prdv_lotacao,              ');
    Query.SQL.Add('    tb_produto_veic.prdv_dist_entre_eixos      ');
    Query.SQL.Add('from tb_produto_veic                           ');
    Query.SQL.Add('where                                                 ');
    Query.SQL.Add('      (tb_produto_veic.prdv_empresa = :prdv_empresa)  ');
    Query.SQL.Add('   and (tb_produto_veic.prdv_produto = :prdv_produto) ');
    Query.ParamByName('prdv_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prdv_produto').AsInteger := pProdutoId;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vProdutoVeiculo.PrdvProduto         :=   Query.FieldByName('prdv_produto').AsInteger;
      vProdutoVeiculo.PrdvTipoVeiculo     :=   Query.FieldByName('prdv_tipo_veiculo').AsInteger;
      vProdutoVeiculo.PrdvEspecieVeiculo  :=   Query.FieldByName('prdv_especie_veiculo').AsInteger;
      vProdutoVeiculo.PrdvMarcaModelo     :=   Query.FieldByName('prdv_marca_modelo').AsString;
      vProdutoVeiculo.PrdvTipoCombustivel :=   Query.FieldByName('prdv_tipo_combustivel').AsString;
      vProdutoVeiculo.PrdvPotencia        :=   Query.FieldByName('prdv_potencia').AsString;
      vProdutoVeiculo.PrdvCilindradas     :=   Query.FieldByName('prdv_cilindradas').AsString;
      vProdutoVeiculo.PrdvCmt             :=   Query.FieldByName('prdv_cmt').AsCurrency;
      vProdutoVeiculo.PrdvLotacao         :=   Query.FieldByName('prdv_lotacao').AsInteger;
      vProdutoVeiculo.PrdvDistEntreEixos  :=   Query.FieldByName('prdv_dist_entre_eixos').AsString;
    end
    else
      vProdutoVeiculo.PrdvProduto          := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vProdutoVeiculo;
end;

procedure AbrirQueryListaCores(pProduto: Integer);
begin
  DMProduto.fdqryLISTA_PRODUTO_CORES.Close;
  DMProduto.fdqryLISTA_PRODUTO_CORES.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryLISTA_PRODUTO_CORES.ParamByName('prdc_produto').AsInteger := pProduto;
  DMProduto.fdqryLISTA_PRODUTO_CORES.Open();
end;

function VerificarExistenciaCorProduto(pProduto, pCor: Integer; pTransacao: TFDTransaction): Boolean;
var
  Query: TFDQuery;
  vExiste: Boolean;
begin
  vExiste := False;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                     ');
    Query.SQL.Add('    tb_produto_cores.prdc_empresa,                         ');
    Query.SQL.Add('    tb_produto_cores.prdc_produto,                         ');
    Query.SQL.Add('    tb_produto_cores.prdc_prod_cor                         ');
    Query.SQL.Add('from tb_produto_cores                                      ');
    Query.SQL.Add('where                                                      ');
    Query.SQL.Add('   (                                                       ');
    Query.SQL.Add('      (tb_produto_cores.prdc_empresa = :prdc_empresa)      ');
    Query.SQL.Add('   and                                                     ');
    Query.SQL.Add('      (tb_produto_cores.prdc_produto = :prdc_produto)      ');
    Query.SQL.Add('   and                                                     ');
    Query.SQL.Add('      (tb_produto_cores.prdc_prod_cor = :prdc_prod_cor)    ');
    Query.SQL.Add('   )                                                       ');
    Query.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prdc_produto').AsInteger := pProduto;
    Query.ParamByName('prdc_prod_cor').AsInteger := pCor;
    Query.Open;
    if (Query.RecordCount > 0) then
      vExiste := True;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vExiste;
end;

procedure ExcluirCorProduto();
var
  objProdutoMov : TProdutoItem;
begin
  // Alimentar Objeto ProdutoItem para inclusão do registro de Movimentação
  objProdutoMov := TProdutoItem.Create;
  try
    objProdutoMov.PrdmProduto          := DMProduto.fdqryLISTA_PRODUTO_CORESPRDC_PRODUTO.AsInteger;
    objProdutoMov.PrdmTipo             := 'ACE';
    objProdutoMov.PrdmDtMovimento      := getDate;
    objProdutoMov.PrdmQuantidade       := 0;
    objProdutoMov.PrdmHistorico        := 'EXCLUSÃO DA COR DO PRODUTO';
    objProdutoMov.PrdmDtLancamento     := getNow();
    objProdutoMov.PrdmOrigemMovimento  := 'ACERTO';
    objProdutoMov.PrdmOrigemNumero     := DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger;
    objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
    objProdutoMov.PrdmProdCor          := DMProduto.fdqryLISTA_PRODUTO_CORESPRDC_PROD_COR.AsInteger;
    // Incluir Movimentação para o Produto
    UClassProduto.IncluirMovimentacaoProduto(objProdutoMov, DMProduto.fdtrnsProduto);
  finally
    FreeAndNil(objProdutoMov);
  end;
  DMProduto.fdqryLISTA_PRODUTO_MOV.Refresh;
  if (DMProduto.fdqryLISTA_PRODUTO_CORES.Active) then
    DMProduto.fdqryLISTA_PRODUTO_CORES.Delete;
end;

procedure ExcluirCoresProduto(pProduto: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('delete from tb_produto_cores                               ');
    Query.SQL.Add('where                                                      ');
    Query.SQL.Add('   (                                                       ');
    Query.SQL.Add('      (tb_produto_cores.prdc_empresa = :prdc_empresa)      ');
    Query.SQL.Add('   and                                                     ');
    Query.SQL.Add('      (tb_produto_cores.prdc_produto = :prdc_produto)      ');
    Query.SQL.Add('   )                                                       ');
    Query.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prdc_produto').AsInteger := pProduto;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure IncluirCorProduto(pProdutoMov: TProdutoItem; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
   Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('      insert into TB_PRODUTO_CORES (prdc_empresa,        ');
    Query.SQL.Add('                                    prdc_produto,        ');
    Query.SQL.Add('                                    prdc_prod_cor)       ');
    Query.SQL.Add('                            values (:prdc_empresa,       ');
    Query.SQL.Add('                                    :prdc_produto,       ');
    Query.SQL.Add('                                    :prdc_prod_cor)      ');

    Query.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prdc_produto').AsInteger := pProdutoMov.PrdmProduto;
    Query.ParamByName('prdc_prod_cor').AsInteger := pProdutoMov.PrdmProdCor;
    Query.ExecSQL;

  finally
    FreeAndNil(Query);
  end;
end;

procedure IncluirChassi(pProdVeicChassi: TProdutoVeicChassi; pTransacao : TFDTransaction);
var
  Query: TFDQuery;
  vChassiExistente: TProdutoVeicChassi;
begin
  Query := TFDQuery.Create(nil);
  vChassiExistente := UClassProduto.RetornarDadosChassi(pProdVeicChassi.PvchProduto, pProdVeicChassi.PvchChassi);
  try
    // Se chassi já existir não muda sua origem IMPORTANTE QUE NÃO MUDE; Diego
    if (vChassiExistente.PvchProduto > 0) then
    begin
      pProdVeicChassi.PvchOrigem       := vChassiExistente.PvchOrigem;
      pProdVeicChassi.PvchOrigemNumero := vChassiExistente.PvchOrigemNumero;
    end;

    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update or insert into tb_produto_veic_chassi (pvch_empresa,           ');
    Query.SQL.Add('                                    pvch_produto,           ');
    Query.SQL.Add('                                    pvch_chassi,            ');
    Query.SQL.Add('                                    pvch_prod_cor,          ');
    Query.SQL.Add('                                    pvch_condicao_chassi,   ');
    Query.SQL.Add('                                    pvch_cor_montadora,     ');
    Query.SQL.Add('                                    pvch_cor_descricao,     ');
    Query.SQL.Add('                                    pvch_cor_denatran,      ');
    Query.SQL.Add('                                    pvch_tipo_pintura,      ');
    Query.SQL.Add('                                    pvch_ano_fabricacao,    ');
    Query.SQL.Add('                                    pvch_ano_modelo,        ');
    Query.SQL.Add('                                    pvch_serie,             ');
    Query.SQL.Add('                                    pvch_numero_motor,      ');
    Query.SQL.Add('                                    pvch_origem,            ');
    Query.SQL.Add('                                    pvch_origem_numero,     ');
    Query.SQL.Add('                                    pvch_status)            ');
    Query.SQL.Add('                           values (:pvch_empresa,           ');
    Query.SQL.Add('                                   :pvch_produto,           ');
    Query.SQL.Add('                                   :pvch_chassi,            ');
    Query.SQL.Add('                                   :pvch_prod_cor,          ');
    Query.SQL.Add('                                   :pvch_condicao_chassi,   ');
    Query.SQL.Add('                                   :pvch_cor_montadora,     ');
    Query.SQL.Add('                                   :pvch_cor_descricao,     ');
    Query.SQL.Add('                                   :pvch_cor_denatran,      ');
    Query.SQL.Add('                                   :pvch_tipo_pintura,      ');
    Query.SQL.Add('                                   :pvch_ano_fabricacao,    ');
    Query.SQL.Add('                                   :pvch_ano_modelo,        ');
    Query.SQL.Add('                                   :pvch_serie,             ');
    Query.SQL.Add('                                   :pvch_numero_motor,      ');
    Query.SQL.Add('                                   :pvch_origem,            ');
    Query.SQL.Add('                                   :pvch_origem_numero,     ');
    Query.SQL.Add('                                   :pvch_status)            ');
    Query.SQL.Add('                        matching (PVCH_EMPRESA, PVCH_PRODUTO, PVCH_CHASSI)');
    // Prencher Parametros
    Query.ParamByName('pvch_empresa').AsInteger         := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pvch_produto').AsInteger         := pProdVeicChassi.PvchProduto;
    Query.ParamByName('pvch_chassi').AsString           := pProdVeicChassi.PvchChassi;
    Query.ParamByName('pvch_prod_cor').AsInteger        := pProdVeicChassi.PvchProdCor;
    Query.ParamByName('pvch_condicao_chassi').AsString  := pProdVeicChassi.PvchCondicaoChassi;
    Query.ParamByName('pvch_cor_montadora').AsString    := pProdVeicChassi.PvchCorMontadora;
    Query.ParamByName('pvch_cor_descricao').AsString    := pProdVeicChassi.PvchCorDescricao;
    Query.ParamByName('pvch_cor_denatran').AsString     := pProdVeicChassi.PvchCorDenatran;
    Query.ParamByName('pvch_tipo_pintura').AsString     := pProdVeicChassi.PvchTipoPintura;
    Query.ParamByName('pvch_ano_fabricacao').AsInteger  := pProdVeicChassi.PvchAnoFabricacao;
    Query.ParamByName('pvch_ano_modelo').AsInteger      := pProdVeicChassi.PvchAnoModelo;
    Query.ParamByName('pvch_serie').AsString            := pProdVeicChassi.PvchSerie;
    Query.ParamByName('pvch_numero_motor').AsString     := pProdVeicChassi.PvchNumeroMotor;
    Query.ParamByName('pvch_origem').AsString           := pProdVeicChassi.PvchOrigem;
    Query.ParamByName('pvch_origem_numero').AsInteger   := pProdVeicChassi.PvchOrigemNumero;
    Query.ParamByName('pvch_status').AsString           := pProdVeicChassi.PvchStatus;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
    FreeAndNil(vChassiExistente);
  end;
end;

procedure AtualizarChassi(pStatus, pSaida: string; pSaidaNumero: Integer; pProdVeicChassi: TProdutoVeicChassi; pTransacao : TFDTransaction);
// Essa procedure pode atualizar um Chassi ou varios Chassis vinculados a uma SAIDA ex: NOTA EMIT
// pStatus, pSaida e pSaidaNumero são parametros com os dados que serão inseridos nos registros (sessão update)
// pProdVeicChassi é um objeto com os valores que filtraram os registros que serão atualizados  (sessão where)
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_produto_veic_chassi                      ');
    Query.SQL.Add(' set pvch_status = :pvch_status,                    ');
    Query.SQL.Add('     pvch_saida = :pvch_saida_nova,                      ');
    Query.SQL.Add('     pvch_saida_numero = :pvch_saida_numero_novo         ');
    Query.SQL.Add(' where (pvch_empresa = :pvch_empresa)               ');
    if (pProdVeicChassi.PvchProduto > 0) then
      Query.SQL.Add(' and (pvch_produto = :pvch_produto)');
    if (pProdVeicChassi.PvchChassi <> EmptyStr) then
      Query.SQL.Add(' and (pvch_chassi = :pvch_chassi)');
    if (pProdVeicChassi.PvchSaida <> EmptyStr) then
      Query.SQL.Add(' and (pvch_saida = :pvch_saida)');
    if (pProdVeicChassi.PvchSaidaNumero > 0) then
      Query.SQL.Add(' and (pvch_saida_numero = :pvch_saida_numero) ');

    // Prencher Parametros
    Query.ParamByName('pvch_status').AsString := pStatus;

    if (pSaida <> EmptyStr) then
      Query.ParamByName('pvch_saida_nova').AsString := pSaida
    else
      Query.ParamByName('pvch_saida_nova').IsNull;

    if (pSaidaNumero > 0) then
      Query.ParamByName('pvch_saida_numero_novo').AsInteger := pSaidaNumero
    else
      Query.ParamByName('pvch_saida_numero_novo').IsNull;

    // Clausula Where
    Query.ParamByName('pvch_empresa').AsInteger := TGlobal.GetInstance.EmpId;

    if (pProdVeicChassi.PvchProduto > 0) then
      Query.ParamByName('pvch_produto').AsInteger := pProdVeicChassi.PvchProduto;

    if (pProdVeicChassi.PvchChassi <> EmptyStr) then
      Query.ParamByName('pvch_chassi').AsString := pProdVeicChassi.PvchChassi;

    if (pProdVeicChassi.PvchSaida <> EmptyStr) then
      Query.ParamByName('pvch_saida').AsString := pProdVeicChassi.PvchSaida;

    if (pProdVeicChassi.PvchSaidaNumero > 0) then
      Query.ParamByName('pvch_saida_numero').AsInteger := pProdVeicChassi.PvchSaidaNumero;


    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirChassis(pOrigem:string; pOrigemNumero, pProduto: Integer; pTransacao : TFDTransaction);
// Exclui todos Chassis Inclusos por uma ORIGEM ex: Exclui todos registros lançados em uma NOTA RECEBIDA
// ou todos os chassis de um produto
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_produto_veic_chassi                   ');
    Query.SQL.Add(' where (pvch_empresa = :pvch_empresa)                 ');
    Query.SQL.Add('       and (pvch_status = ''D'')               ');
    if (pOrigem <> EmptyStr) then
    begin
      Query.SQL.Add('       and (pvch_origem = :pvch_origem)               ');
      Query.SQL.Add('       and (pvch_origem_numero = :pvch_origem_numero) ');
    end;
    if (pProduto > 0) then
      Query.SQL.Add('       and (pvch_produto = :pvch_produto)             ');

    Query.ParamByName('pvch_empresa').AsInteger         := TGlobal.GetInstance.EmpId;
    if (pOrigem <> EmptyStr) then
    begin
      Query.ParamByName('pvch_origem').AsString           := pOrigem;
      Query.ParamByName('pvch_origem_numero').AsInteger   := pOrigemNumero;
    end;
    if (pProduto > 0) then
      Query.ParamByName('pvch_produto').AsInteger           := pProduto;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryListaChassi(pProduto, pProdutoCor: integer; pStatus: string);
var
  SqlPadrao: String;
begin
  DMProduto.fdqryLISTA_PRODUTO_CHASSI.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMProduto.fdqryLISTA_PRODUTO_CHASSI);
  DMProduto.fdqryLISTA_PRODUTO_CHASSI.SQL.Clear;
  DMProduto.fdqryLISTA_PRODUTO_CHASSI.SQL.Add(SqlPadrao);
  DMProduto.fdqryLISTA_PRODUTO_CHASSI.SQL.Add(' where (tb_produto_veic_chassi.pvch_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  DMProduto.fdqryLISTA_PRODUTO_CHASSI.SQL.Add(' and  (tb_produto_veic_chassi.pvch_produto = ' + IntToStr(pProduto) + ') ');
  if (pProdutoCor > 0) then
  DMProduto.fdqryLISTA_PRODUTO_CHASSI.SQL.Add(' and (tb_produto_veic_chassi.pvch_prod_cor = ' + IntToStr(pProdutoCor) + ')' );
  if (pStatus <> EmptyStr) then
    DMProduto.fdqryLISTA_PRODUTO_CHASSI.SQL.Add(' and (tb_produto_veic_chassi.pvch_status = ' + QuotedStr(pStatus) + ')' );
  DMProduto.fdqryLISTA_PRODUTO_CHASSI.SQL.Add(' order by tb_produto_veic_chassi.pvch_status, tb_produto_veic_chassi.pvch_chassi desc ');
  DMProduto.fdqryLISTA_PRODUTO_CHASSI.Open();
end;

procedure FecharQueryChassi();
begin
  DMProduto.fdqryLISTA_PRODUTO_CHASSI.Close;
  if (DMProduto.fdtrnsProduto.Active) then
    DMProduto.fdtrnsProduto.Commit;

end;

function RetornarDadosChassi(pProdutoId: Integer; pChassi: string): TProdutoVeicChassi;
var
  Query: TFDQuery;
  vProdutoChassi: TProdutoVeicChassi;
begin
  vProdutoChassi := TProdutoVeicChassi.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                        ');
    Query.SQL.Add('    tb_produto_veic_chassi.pvch_produto,                      ');
    Query.SQL.Add('    tb_produto_veic_chassi.pvch_chassi,                       ');
    Query.SQL.Add('    tb_produto_veic_chassi.pvch_prod_cor,                     ');
    Query.SQL.Add('    tb_produto_veic_chassi.pvch_condicao_chassi,              ');
    Query.SQL.Add('    tb_produto_veic_chassi.pvch_cor_montadora,                ');
    Query.SQL.Add('    tb_produto_veic_chassi.pvch_cor_descricao,                ');
    Query.SQL.Add('    tb_produto_veic_chassi.pvch_cor_denatran,                 ');
    Query.SQL.Add('    tb_produto_veic_chassi.pvch_tipo_pintura,                 ');
    Query.SQL.Add('    tb_produto_veic_chassi.pvch_ano_fabricacao,               ');
    Query.SQL.Add('    tb_produto_veic_chassi.pvch_ano_modelo,                   ');
    Query.SQL.Add('    tb_produto_veic_chassi.pvch_serie,                        ');
    Query.SQL.Add('    tb_produto_veic_chassi.pvch_numero_motor,                 ');
    Query.SQL.Add('    tb_produto_veic_chassi.pvch_status,                       ');
    Query.SQL.Add('    tb_produto_veic_chassi.pvch_origem,                       ');
    Query.SQL.Add('    tb_produto_veic_chassi.pvch_origem_numero,                ');
    Query.SQL.Add('    tb_produto_veic_chassi.pvch_saida,                        ');
    Query.SQL.Add('    tb_produto_veic_chassi.pvch_saida_numero                  ');
    Query.SQL.Add('from tb_produto_veic_chassi                                   ');
    Query.SQL.Add('where                                                         ');
    Query.SQL.Add('      (tb_produto_veic_chassi.pvch_empresa = :pvch_empresa)   ');
    Query.SQL.Add('   and                                                        ');
    Query.SQL.Add('      (tb_produto_veic_chassi.pvch_produto = :pvch_produto)   ');
    Query.SQL.Add('   and                                                        ');
    Query.SQL.Add('      (tb_produto_veic_chassi.pvch_chassi = :pvch_chassi)     ');

    Query.ParamByName('pvch_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pvch_produto').AsInteger := pProdutoId;
    Query.ParamByName('pvch_chassi').AsString   := pChassi;

    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vProdutoChassi.PvchProduto         :=   Query.FieldByName('pvch_produto').AsInteger;
      vProdutoChassi.PvchChassi          :=   Query.FieldByName('pvch_chassi').AsString;
      vProdutoChassi.PvchProdCor         :=   Query.FieldByName('pvch_prod_cor').AsInteger;
      vProdutoChassi.PvchCondicaoChassi  :=   Query.FieldByName('pvch_condicao_chassi').AsString;
      vProdutoChassi.PvchCorMontadora    :=   Query.FieldByName('pvch_cor_montadora').AsString;
      vProdutoChassi.PvchCorDescricao    :=   Query.FieldByName('pvch_cor_descricao').AsString;
      vProdutoChassi.PvchCorDenatran     :=   Query.FieldByName('pvch_cor_denatran').AsString;
      vProdutoChassi.PvchTipoPintura     :=   Query.FieldByName('pvch_tipo_pintura').AsString;
      vProdutoChassi.PvchAnoFabricacao   :=   Query.FieldByName('pvch_ano_fabricacao').AsInteger;
      vProdutoChassi.PvchAnoModelo       :=   Query.FieldByName('pvch_ano_modelo').AsInteger;
      vProdutoChassi.PvchSerie           :=   Query.FieldByName('pvch_serie').AsString;
      vProdutoChassi.PvchNumeroMotor     :=   Query.FieldByName('pvch_numero_motor').AsString;
      vProdutoChassi.PvchStatus          :=   Query.FieldByName('pvch_status').AsString;
      vProdutoChassi.PvchOrigem          :=   Query.FieldByName('pvch_origem').AsString;
      vProdutoChassi.PvchOrigemNumero    :=   Query.FieldByName('pvch_origem_numero').AsInteger;
      vProdutoChassi.PvchSaida           :=   Query.FieldByName('pvch_saida').AsString;
      vProdutoChassi.PvchSaidaNumero     :=   Query.FieldByName('pvch_saida_numero').AsInteger;
    end
    else
      vProdutoChassi.PvchProduto          := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vProdutoChassi;
end;

function VeriicarExistenciaChassi(var msg: string; pChassi, pStatus: String): Boolean;
var
  Query: TFDQuery;
  Existe: Boolean;
begin
  Existe := False;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select tb_produto_veic_chassi.pvch_produto                    ');
    Query.SQL.Add('from tb_produto_veic_chassi                                   ');
    Query.SQL.Add('where                                                         ');
    Query.SQL.Add('      (tb_produto_veic_chassi.pvch_empresa = :pvch_empresa)   ');
    Query.SQL.Add('   and                                                        ');
    Query.SQL.Add('      (tb_produto_veic_chassi.pvch_chassi = :pvch_chassi)     ');
    if (pStatus <> EmptyStr) then
      Query.SQL.Add('   and (tb_produto_veic_chassi.pvch_status = :pvch_status)  ');
    Query.ParamByName('pvch_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pvch_chassi').AsString   := pChassi;
    if (pStatus <> EmptyStr) then
      Query.ParamByName('pvch_status').AsString   := pStatus;
    Query.Open;
    Query.FetchAll;
    if (Query.RecordCount > 0) then
    begin
      msg := 'Chassi: '+pChassi+' já existe no Produto de Código: ' + Query.FieldByName('pvch_produto').AsString;
      Existe := True;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := Existe;
end;

procedure AbrirQueryProdChassi(pAbertura: TParametro);
begin
  // Abrir Query Lookup Cor
  UClassProdCor.AbrirQueryPesquisa;

  DMProduto.fdqryTB_PRODUTO_VEIC_CHASSI.Close;
  DMProduto.fdqryTB_PRODUTO_VEIC_CHASSI.ParamByName('pvch_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryTB_PRODUTO_VEIC_CHASSI.ParamByName('pvch_produto').AsInteger := pAbertura.pInteger01;
  DMProduto.fdqryTB_PRODUTO_VEIC_CHASSI.ParamByName('pvch_chassi').AsString := pAbertura.pString01;
  DMProduto.fdqryTB_PRODUTO_VEIC_CHASSI.Open;
end;

procedure IniciarCadastroProdChassi(Acao: String; pAbertura: TParametro);
begin
  DMProduto.fdqryTB_PRODUTO_VEIC_CHASSI.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pString02 := EmptyStr;
    AbrirQueryProdChassi(pAbertura);

    // 2 - Incluir o novo registro
    DMProduto.fdqryTB_PRODUTO_VEIC_CHASSI.Insert;

    // 3 - Buscar o ultimo sequencial
    DMProduto.fdqryTB_PRODUTO_VEIC_CHASSIPVCH_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMProduto.fdqryTB_PRODUTO_VEIC_CHASSIPVCH_PRODUTO.AsInteger := pAbertura.pInteger01;
    DMProduto.fdqryTB_PRODUTO_VEIC_CHASSIPVCH_STATUS.AsString   := 'D';
    DMProduto.fdqryTB_PRODUTO_VEIC_CHASSIPVCH_CONDICAO_CHASSI.AsString   := 'N';
    DMProduto.fdqryTB_PRODUTO_VEIC_CHASSIPVCH_ORIGEM.AsString   := 'MANUAL';
  end;
  if (Acao = 'A') or (Acao = 'B') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryProdChassi(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMProduto.fdqryTB_PRODUTO_VEIC_CHASSI.Edit;

    // Copiar Query para Auditar
    QryChassiAnterior := TFDQuery.Create(nil);
    QryChassiAnterior.Connection := DMBase.fdconBase;
    QryChassiAnterior.Transaction := DMProduto.fdtrnsProduto;
    QryChassiAnterior.Close;
    QryChassiAnterior.SQL.Clear;
    QryChassiAnterior.SQL.Text := DMProduto.fdqryTB_PRODUTO_VEIC_CHASSI.SQL.Text;
    QryChassiAnterior.ParamByName('pvch_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryChassiAnterior.ParamByName('pvch_produto').AsInteger := pAbertura.pInteger01;
    QryChassiAnterior.ParamByName('pvch_chassi').AsString  := pAbertura.pString01;
    QryChassiAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryProdChassi(pAbertura);
  end;
end;

procedure FinalizarCadastroProdChassi(Botao, Acao: string);
var
  objProdutoMov: TProdutoItem;
  vChassi: string;
begin
  vChassi := DMProduto.fdqryTB_PRODUTO_VEIC_CHASSIPVCH_CHASSI.AsString;
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') then
    begin
      if (DMProduto.fdqryTB_PRODUTO_VEIC_CHASSI.State in [dsInsert, dsEdit]) then
        DMProduto.fdqryTB_PRODUTO_VEIC_CHASSI.Post;

      // Se não existir Cor relacionada no Produto Inclui a Cor no Produto
      if not(VerificarExistenciaCorProduto(DMProduto.fdqryTB_PRODUTO_VEIC_CHASSIPVCH_PRODUTO.AsInteger,
                                           DMProduto.fdqryTB_PRODUTO_VEIC_CHASSIPVCH_PROD_COR.AsInteger,
                                           DMProduto.fdtrnsProduto))
      then
      begin
        objProdutoMov := TProdutoItem.Create;
        try
          objProdutoMov.PrdmProduto          := DMProduto.fdqryTB_PRODUTO_VEIC_CHASSIPVCH_PRODUTO.AsInteger;
          objProdutoMov.PrdmProdCor          := DMProduto.fdqryTB_PRODUTO_VEIC_CHASSIPVCH_PROD_COR.AsInteger;
          objProdutoMov.PrdmTipo             := 'ACE';
          objProdutoMov.PrdmDtMovimento      := getDate;
          objProdutoMov.PrdmQuantidade       := 0;
          objProdutoMov.PrdmHistorico        := 'INCLUSAO DA COR DO PRODUTO PELA INCLUSÃO MANUAL DO CHASSI: ' + DMProduto.fdqryTB_PRODUTO_VEIC_CHASSIPVCH_CHASSI.AsString;
          objProdutoMov.PrdmDtLancamento     := getNow();
          objProdutoMov.PrdmOrigemMovimento  := 'MANUAL';
          objProdutoMov.PrdmOrigemNumero     := DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger;
          objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
//          // Incluir Movimentação para o Produto
          UClassProduto.IncluirCorProduto(objProdutoMov, DMProduto.fdtrnsProduto);
        finally
          FreeAndNil(objProdutoMov);
        end;
      end;
      {else
      begin
        NESSE CÓDIGO TODA INCLUSÃO MANUAL DE CHASSI ALTERA A PRIMEIRA MOVIMENTAÇÃO DO PRODUTO DAQUELA COR (ALTERA INVENTARIO)
         Se já existe a Cor no Produto Busca estoque inicial e soma 1 do novo chassi incluso;
        vNovoEstoqueInicial := (UClassProduto.RetornarEstoqueInicial(DMProduto.fdqryTB_PRODUTO_VEIC_CHASSIPVCH_PRODUTO.AsInteger,
                                                                    DMProduto.fdqryTB_PRODUTO_VEIC_CHASSIPVCH_PROD_COR.AsInteger)) + 1;

        UClassProduto.AtualizarEstoqueInicial(DMProduto.fdqryTB_PRODUTO_VEIC_CHASSIPVCH_PRODUTO.AsInteger,
                                              DMProduto.fdqryTB_PRODUTO_VEIC_CHASSIPVCH_PROD_COR.AsInteger,
                                              vNovoEstoqueInicial);
        and;}

      {NESSE BLOCO DE CÓDIGO CARA CHASSI INCLUSO MANUALMENTE INSERE UMA LINHA DE MOVIMENTAÇÃO}
        // Alimentar Objeto ProdutoItem para inclusão do registro de Movimentação

      objProdutoMov := TProdutoItem.Create;
      try
        objProdutoMov.PrdmProduto          := DMProduto.fdqryTB_PRODUTO_VEIC_CHASSIPVCH_PRODUTO.AsInteger;
        objProdutoMov.PrdmOrigemMovimento  := 'MANUAL';
        objProdutoMov.PrdmOrigemNumero     := 0;
        objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
        objProdutoMov.PrdmQuantidade       := 1;
        objProdutoMov.PrdmDtLancamento     := getNow();
        objProdutoMov.PrdmProdCor          := DMProduto.fdqryTB_PRODUTO_VEIC_CHASSIPVCH_PROD_COR.AsInteger;
        objProdutoMov.PrdmDtMovimento      := getDate;
        objProdutoMov.PrdmTipo             := 'ENT';
        objProdutoMov.PrdmHistorico        := 'ENTRADA MANUAL DO CHASSI: ' + DMProduto.fdqryTB_PRODUTO_VEIC_CHASSIPVCH_CHASSI.AsString;;

        // Incluir Movimentação para o Produto
        UClassProduto.IncluirMovimentacaoProdutoNF(objProdutoMov, DMProduto.fdtrnsProduto);
      finally
        FreeAndNil(objProdutoMov);
      end;
    end
    else
    if (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMProduto.fdqryTB_PRODUTO_VEIC_CHASSI.State in [dsInsert, dsEdit]) then
        DMProduto.fdqryTB_PRODUTO_VEIC_CHASSI.Post;
    end
    else
    if (Acao = 'E') then
    begin
      objProdutoMov := TProdutoItem.Create;
      try
        objProdutoMov.PrdmProduto          := DMProduto.fdqryTB_PRODUTO_VEIC_CHASSIPVCH_PRODUTO.AsInteger;
        objProdutoMov.PrdmOrigemMovimento  := 'MANUAL';
        objProdutoMov.PrdmOrigemNumero     := 0;
        objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
        objProdutoMov.PrdmQuantidade       := 1;
        objProdutoMov.PrdmDtLancamento     := getNow();
        objProdutoMov.PrdmProdCor          := DMProduto.fdqryTB_PRODUTO_VEIC_CHASSIPVCH_PROD_COR.AsInteger;
        objProdutoMov.PrdmDtMovimento      := getDate;
        objProdutoMov.PrdmTipo             := 'SAI';
        objProdutoMov.PrdmHistorico        := 'SAIDA REFERENTE A EXCLUSÃO MANUAL DO CHASSI: ' + DMProduto.fdqryTB_PRODUTO_VEIC_CHASSIPVCH_CHASSI.AsString;;

        // Incluir Movimentação para o Produto
        UClassProduto.IncluirMovimentacaoProdutoNF(objProdutoMov, DMProduto.fdtrnsProduto);
      finally
        FreeAndNil(objProdutoMov);
      end;
      // Deletar Chassi Veiculo
      if (DMProduto.fdqryTB_PRODUTO_VEIC_CHASSI.Active) then
        DMProduto.fdqryTB_PRODUTO_VEIC_CHASSI.Delete;
    end
    else
    if (Acao = 'B') then   // Baixar Chassi Manualmente
    begin
      objProdutoMov := TProdutoItem.Create;
      try
        objProdutoMov.PrdmProduto          := DMProduto.fdqryTB_PRODUTO_VEIC_CHASSIPVCH_PRODUTO.AsInteger;
        objProdutoMov.PrdmOrigemMovimento  := 'MANUAL';
        objProdutoMov.PrdmOrigemNumero     := 0;
        objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
        objProdutoMov.PrdmQuantidade       := 1;
        objProdutoMov.PrdmDtLancamento     := getNow();
        objProdutoMov.PrdmProdCor          := DMProduto.fdqryTB_PRODUTO_VEIC_CHASSIPVCH_PROD_COR.AsInteger;
        objProdutoMov.PrdmDtMovimento      := getDate;
        objProdutoMov.PrdmTipo             := 'SAI';
        objProdutoMov.PrdmHistorico        := 'SAIDA REFERENTE A BAIXA MANUAL DO CHASSI: ' + DMProduto.fdqryTB_PRODUTO_VEIC_CHASSIPVCH_CHASSI.AsString;;

        // Incluir Movimentação para o Produto
        UClassProduto.IncluirMovimentacaoProdutoNF(objProdutoMov, DMProduto.fdtrnsProduto);
      finally
        FreeAndNil(objProdutoMov);
      end;
      // Baixar Chassi Veiculo
      DMProduto.fdqryTB_PRODUTO_VEIC_CHASSIPVCH_STATUS.AsString := 'V';
      if (DMProduto.fdqryTB_PRODUTO_VEIC_CHASSI.State in [dsInsert, dsEdit]) then
        DMProduto.fdqryTB_PRODUTO_VEIC_CHASSI.Post;
    end;
    DMProduto.fdqryLISTA_PRODUTO_MOV.Refresh;
    DMProduto.fdqryLISTA_PRODUTO_MOV_NF.Refresh;
    DMProduto.fdqryLISTA_PRODUTO_CORES.Refresh;
     if (Acao <> 'V') then
    begin
      QryChassiNovo := DMProduto.fdqryTB_PRODUTO_VEIC_CHASSI;
      UClassAuditoria.AuditarQuery('TB_PRODUTO', 'PRODUTOS CHASSIS', DMProduto.fdqryTB_PRODUTOPRD_ID.AsString, vChassi, Acao, getNow, QryChassiAnterior, QryChassiNovo, DMProduto.fdtrnsProduto, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMProduto.fdqryTB_PRODUTO_VEIC_CHASSI.State in [dsEdit, dsInsert]) then
      DMProduto.fdqryTB_PRODUTO_VEIC_CHASSI.Cancel;
  end;
  DMProduto.fdqryTB_PRODUTO_VEIC_CHASSI.Close;
  UClassProdCor.FecharQueryPesquisa;
end;

// Unidade Conversão
procedure AbrirQueryListaUnidades(pProduto: integer);
begin
  DMProduto.fdqryLISTA_PRODUTO_UNIDADE.ParamByName('prdu_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryLISTA_PRODUTO_UNIDADE.ParamByName('prdu_produto').AsInteger := pProduto;
  DMProduto.fdqryLISTA_PRODUTO_UNIDADE.Open();
end;

procedure AbrirQueryProdUnidade(pAbertura: TParametro);
begin
  DMProduto.fdqryTB_PRODUTO_UNIDADE.Close;
  DMProduto.fdqryTB_PRODUTO_UNIDADE.ParamByName('prdu_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryTB_PRODUTO_UNIDADE.ParamByName('prdu_produto').AsInteger := pAbertura.pInteger01;
  DMProduto.fdqryTB_PRODUTO_UNIDADE.ParamByName('prdu_sequencia').AsInteger := pAbertura.pInteger02;
  DMProduto.fdqryTB_PRODUTO_UNIDADE.Open();
end;

procedure IniciarCadastroProdUnidade(Acao: String; pAbertura: TParametro);
begin
  DMProduto.fdqryTB_PRODUTO_UNIDADE.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryProdUnidade(pAbertura);

    // 2 - Incluir o novo registro
    DMProduto.fdqryTB_PRODUTO_UNIDADE.Insert;

    // 3 - Buscar o ultimo sequencial
    DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_PRODUTO.AsInteger := pAbertura.pInteger01;
    DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_SEQUENCIA.AsInteger   := UClassProduto.SequencialProdutoUnidade(pAbertura.pInteger01, DMProduto.fdtrnsProduto);
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryProdUnidade(pAbertura);

    if (DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_COD_BARRAS.AsString <> EmptyStr) then
    begin
      DMProduto.fdqryLISTA_CODIGO_BARRAS.Locate('prdc_cod_barras', DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_COD_BARRAS.AsString, []);
      DMProduto.fdqryLISTA_CODIGO_BARRAS.Edit;
      DMProduto.fdqryLISTA_CODIGO_BARRASPRDC_CONVERSAO.AsString := 'N';
      DMProduto.fdqryLISTA_CODIGO_BARRAS.Post;
    end;

    // 2 - Colocar o dataset em modo de edição
    DMProduto.fdqryTB_PRODUTO_UNIDADE.Edit;

    // Copiar Query para Auditar
    QryUnidadeAnterior := TFDQuery.Create(nil);
    QryUnidadeAnterior.Connection := DMBase.fdconBase;
    QryUnidadeAnterior.Transaction := DMProduto.fdtrnsProduto;
    QryUnidadeAnterior.Close;
    QryUnidadeAnterior.SQL.Clear;
    QryUnidadeAnterior.SQL.Text := DMProduto.fdqryTB_PRODUTO_UNIDADE.SQL.Text;
    QryUnidadeAnterior.ParamByName('prdu_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryUnidadeAnterior.ParamByName('prdu_produto').AsInteger := pAbertura.pInteger01;
    QryUnidadeAnterior.ParamByName('prdu_sequencia').AsInteger  := pAbertura.pInteger02;
    QryUnidadeAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryProdUnidade(pAbertura);
  end;
end;

procedure FinalizarCadastroProdUnidade(Botao, Acao: string);
var
  vUnidade: string;
begin
  vUnidade := 'Seq: ' + DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_SEQUENCIA.AsString + ' Unidade: ' + DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_UNIDADE.AsString;
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMProduto.fdqryTB_PRODUTO_UNIDADE.State in [dsInsert, dsEdit]) then
        DMProduto.fdqryTB_PRODUTO_UNIDADE.Post;
      if (DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_COD_BARRAS.AsString <> EmptyStr) then
      begin
        DMProduto.fdqryLISTA_CODIGO_BARRAS.Locate('prdc_cod_barras', DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_COD_BARRAS.AsString, []);
        DMProduto.fdqryLISTA_CODIGO_BARRAS.Edit;
        DMProduto.fdqryLISTA_CODIGO_BARRASPRDC_CONVERSAO.AsString := 'S';
        DMProduto.fdqryLISTA_CODIGO_BARRASPRDC_PRINCIPAL.AsString := 'N';
        DMProduto.fdqryLISTA_CODIGO_BARRAS.Post;
      end;
      // Exportar Empresasm que herdam
      if (Acao = 'I') or (Acao = 'A') then
        UClassProduto.ExportarProdUnidadeEmpresasHeranca();
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      UClassProduto.ExcluirProdUnidadeEmpresaHeranca(DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_PRODUTO.AsInteger, DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_SEQUENCIA.AsInteger);
      // Deletar  Unidade
      if (DMProduto.fdqryTB_PRODUTO_UNIDADE.Active) then
        DMProduto.fdqryTB_PRODUTO_UNIDADE.Delete;
    end;
    DMProduto.fdqryLISTA_PRODUTO_UNIDADE.Refresh;
     if (Acao <> 'V') then
    begin
      QryUnidadeNovo := DMProduto.fdqryTB_PRODUTO_UNIDADE;
      UClassAuditoria.AuditarQuery('TB_PRODUTO', 'PRODUTOS UNIDADE', DMProduto.fdqryTB_PRODUTOPRD_ID.AsString, vUnidade, Acao, getNow, QryUnidadeAnterior, QryUnidadeNovo, DMProduto.fdtrnsProduto, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMProduto.fdqryTB_PRODUTO_UNIDADE.State in [dsEdit, dsInsert]) then
      DMProduto.fdqryTB_PRODUTO_UNIDADE.Cancel;
  end;
  DMProduto.fdqryTB_PRODUTO_UNIDADE.Close;
end;

function SequencialProdutoUnidade(pProduto: integer; pTransacao: TFDTransaction): Integer;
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
    Query.SQL.Add('select coalesce(max(tb_produto_unidade.prdu_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_produto_unidade                                                   ');
    Query.SQL.Add('where                                                                     ');
    Query.SQL.Add('  (tb_produto_unidade.prdu_empresa = :prdu_empresa) and                   ');
    Query.SQL.Add('  (tb_produto_unidade.prdu_produto = :prdu_produto)                       ');
    Query.ParamByName('prdu_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prdu_produto').AsInteger := pProduto;
    Query.Open;
    proximo_id := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

function RetornarQueryPesquisaUnidade(pProduto: Integer): TFDQuery;
begin
  DMProduto.fdqryPESQUISA_UNIDADE.Close;
  DMProduto.fdqryPESQUISA_UNIDADE.ParamByName('prdu_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryPESQUISA_UNIDADE.ParamByName('prdu_produto').AsInteger := pProduto;
  DMProduto.fdqryPESQUISA_PRODUTO.Open();
  Result := DMProduto.fdqryPESQUISA_UNIDADE;
end;

procedure FecharQueryPesquisaUnidade;
begin
  DMProduto.fdqryPESQUISA_UNIDADE.Close;
end;

function VerificarCodBarrasDisponivel(pProduto, pConversao: Integer; pCodBarras: string): Integer;
var
  Query: TFDQuery;
  vSequencia: Integer;
begin
  vSequencia := 0;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                       ');
    Query.SQL.Add('    coalesce(tb_produto_unidade.prdu_sequencia, 0) as sequencia ');
    Query.SQL.Add(' from tb_produto_unidade                                      ');
    Query.SQL.Add(' where                                                        ');
    Query.SQL.Add('       (tb_produto_unidade.prdu_empresa = :prdu_empresa)      ');
    Query.SQL.Add('    and                                                       ');
    Query.SQL.Add('       (tb_produto_unidade.prdu_produto = :prdu_produto)      ');
    Query.SQL.Add('    and                                                       ');
    Query.SQL.Add('       (tb_produto_unidade.prdu_cod_barras = :prdu_cod_barras) ');
    Query.SQL.Add('    and                                                       ');
    Query.SQL.Add('       (tb_produto_unidade.prdu_sequencia <> :prdu_sequencia) ');
    Query.ParamByName('prdu_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prdu_produto').AsInteger := pProduto;
    Query.ParamByName('prdu_sequencia').AsInteger := pConversao;
    Query.ParamByName('prdu_cod_barras').AsString := pCodBarras;
    Query.Open;
    vSequencia := Query.FieldByName('sequencia').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vSequencia;
end;

function RetornarDadosConvUN(pProduto, pSequencia: Integer; pCodBarras: string): TProdutoUnidade;
var
  Query: TFDQuery;
  vProdUN: TProdutoUnidade;
begin
  vProdUN := TProdutoUnidade.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                         ');
    Query.SQL.Add('     tb_produto_unidade.prdu_empresa,                           ');
    Query.SQL.Add('     tb_produto_unidade.prdu_produto,                           ');
    Query.SQL.Add('     tb_produto_unidade.prdu_sequencia,                         ');
    Query.SQL.Add('     tb_produto_unidade.prdu_unidade,                           ');
    Query.SQL.Add('     tb_produto_unidade.prdu_fator_conversao,                   ');
    Query.SQL.Add('     tb_produto_unidade.prdu_quantidade,                        ');
    Query.SQL.Add('     tb_produto_unidade.prdu_preco_venda,                       ');
    Query.SQL.Add('     tb_produto_unidade.prdu_cod_barras                         ');
    Query.SQL.Add(' from tb_produto_unidade                                        ');
    Query.SQL.Add(' where                                                          ');
    Query.SQL.Add('       (tb_produto_unidade.prdu_empresa = :prdu_empresa)        ');
    Query.SQL.Add('   and (tb_produto_unidade.prdu_produto = :prdu_produto)        ');
    if (pSequencia > 0) then
      Query.SQL.Add('   and (tb_produto_unidade.prdu_sequencia = :prdu_sequencia) ');
    if (pCodBarras <> EmptyStr) then
      Query.SQL.Add('   and (tb_produto_unidade.prdu_cod_barras = :prdu_cod_barras) ');

    Query.ParamByName('prdu_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prdu_produto').AsInteger := pProduto;
    if (pSequencia > 0) then
      Query.ParamByName('prdu_sequencia').AsInteger := pSequencia;
    if (pCodBarras <> EmptyStr) then
      Query.ParamByName('prdu_cod_barras').AsString := pCodBarras;
    Query.Open();

    if (Query.RecordCount > 0) then
    begin
      vProdUN.PrduProduto        := Query.FieldByName('prdu_produto').AsInteger;
      vProdUN.PrduSequencia      := Query.FieldByName('prdu_sequencia').AsInteger;
      vProdUN.PrduUnidade        := Query.FieldByName('prdu_unidade').AsString;
      vProdUN.PrduFatorConversao := Query.FieldByName('prdu_fator_conversao').AsString;
      vProdUN.PrduQuantidade     := Query.FieldByName('prdu_quantidade').AsCurrency;
      vProdUN.PrduPrecoVenda     := Query.FieldByName('prdu_preco_venda').AsCurrency;
      vProdUN.PrduCodBarras      := Query.FieldByName('prdu_cod_barras').AsString;
    end
    else
    begin
      vProdUN.PrduProduto := 0;
      vProdUN.PrduCodBarras := EmptyStr;
    end;

    Result := vProdUN;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

// Relatorios
// Relatorio Estoque de Produtos
procedure AbrirQueryRelProdEstoqueValor(pTipoValor, pStatus, pGrupo, pSubGrupo, pMarca, pTipoProd, pTipoEstoque, pExibeEstoque, pNcm, pCst, pTribECF: string; pData: TDate);
begin
  DMProduto.fdqryRel_Prod_Estoque_Valor.Close;
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Clear;
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(' select                                                                                                                                                                ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    tb_produto.prd_status,                                                                                                                                             ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    tb_produto.prd_id,                                                                                                                                                 ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    tb_produto.prd_ncm,                                                                                                                                                ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    case when not (tb_produto.prd_cod_barras is null) then tb_produto.prd_cod_barras                                                                                   ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('         when (tb_produto.prd_cod_barras is null) then tb_produto.prd_id                                                                                               ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('         end as prd_codigo,                                                                                                                                            ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    tb_produto.prd_descricao,                                                                                                                                          ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('             (select first 1                                                                                                                                           ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('                tb_produto_custo.prdc_preco_venda                                                                                                                      ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('              from tb_produto_custo                                                                                                                                    ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('              where                                                                                                                                                    ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('              (                                                                                                                                                        ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('                (tb_produto_custo.prdc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('               and                                                                                                                                                     ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('                (tb_produto_custo.prdc_dt_movimento <= :data)                                                                                                          ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('               and                                                                                                                                                     ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('                (tb_produto_custo.prdc_produto = tb_produto.prd_id)                                                                                                    ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('              )                                                                                                                                                        ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('              order by tb_produto_custo.prdc_dt_movimento desc, tb_produto_custo.prdc_origem_id)                                                                       ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    as prd_valor_venda,                                                                                                                                                ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('             (select first 1                                                                                                                                           ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('                (tb_produto_custo.prdc_preco_custo_novo + tb_produto_custo.prdc_custo_adicional) as prdc_preco_custo                                             ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('              from tb_produto_custo                                                                                                                                    ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('              where                                                                                                                                                    ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('              (                                                                                                                                                        ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('                (tb_produto_custo.prdc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('               and                                                                                                                                                     ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('                (tb_produto_custo.prdc_dt_movimento <= :data)                                                                                                          ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('               and                                                                                                                                                     ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('                (tb_produto_custo.prdc_produto = tb_produto.prd_id)                                                                                                    ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('              )                                                                                                                                                        ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('              order by tb_produto_custo.prdc_dt_movimento desc, tb_produto_custo.prdc_origem_id)                                                                       ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    as prd_valor_custo,                                                                                                                                                ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    case :exibe_estoque when ''L'' then (select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data))             ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('                        when ''D'' then (select coalesce (produto_estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.prd_id, :data))                ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('                        end as estoque_produto,                                                                                                                        ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('   (select coalesce (estoque_reservado, 0) from sp_produto_estoque_reservado (tb_produto.prd_empresa, tb_produto.prd_id, :data)) as estoque_reservado,                 ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('   (tb_produto_tributo.prdt_icms_origem || tb_produto_tributo.prdt_icms_cst) as prdt_icms_cst,                                                                         ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('   (tb_produto_tributo.prdt_icms_origem ||  tb_produto_tributo.prdt_icms_csosn) as prdt_icms_csosn,                                                                    ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('   tb_produto.prd_preco_venda,                                                                                                                                         ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('   tb_produto.prd_preco_custo,                                                                                                                                         ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    case :exibe_estoque when ''L'' then (select coalesce (custo_medio, 0) from sp_produto_custo_medio_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data) )             ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('                        when ''D'' then (select coalesce (custo_medio, 0) from sp_produto_custo_medio (tb_produto.prd_empresa, tb_produto.prd_id, :data) )                ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('                        end as custo_medio                                                                                                                        ');

  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(' from tb_produto                                                                                                                                                       ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto)         ');

  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(' where (tb_produto.prd_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(' and (tb_produto.prd_tipo_produto <> ''S'' )');

  if (pStatus <> EmptyStr) then
  begin
    if (pStatus = 'A') then
      DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(' and (tb_produto.prd_status <> ' + QuotedStr('I') + ')' )
    else
      DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(' and (tb_produto.prd_status = ' + QuotedStr('I') + ')' );
  end;

  if (pGrupo <> EmptyStr) then
    DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(' and (tb_produto.prd_grupo = ' + pGrupo + ')' );

  if (pSubGrupo <> EmptyStr) then
    DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(' and (tb_produto.prd_subgrupo = ' + pSubGrupo + ')' );

  if (pMarca <> EmptyStr) then
    DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(' and (tb_produto.prd_marca = ' + pMarca + ')' );

  if (pTipoProd <> EmptyStr) then
    DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(' and (tb_produto_tributo.prdt_tipo_produto = ' + QuotedStr(pTipoProd) + ')' );

  if (pNcm <> EmptyStr) then
    DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(' and (tb_produto.prd_ncm = ' + QuotedStr(pNcm) + ')' );

  if (pCst <> EmptyStr) then
    DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(' and (tb_produto_tributo.prdt_icms_cst = ' + QuotedStr(pCST) + ')' );

  if (pTribECF <> EmptyStr) then
    DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(' and (tb_produto_tributo.prdt_tributacao_ecf = ' + QuotedStr(pTribECF) + ')' );

  if (pExibeEstoque = 'D') then
  begin
    if (pTipoEstoque = 'P') then
      DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(' and ((select coalesce (produto_estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.prd_id, :data) ) > 0)')
    else
    if (pTipoEstoque = 'Z') then
      DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(' and ((select coalesce (produto_estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.prd_id, :data) ) = 0)')
    else
    if (pTipoEstoque = 'N') then
      DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(' and ((select coalesce (produto_estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.prd_id, :data) ) < 0)');
  end
  else
  if (pExibeEstoque = 'L') then
  begin
    if (pTipoEstoque = 'P') then
      DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(' and ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data) ) > 0)')
    else
    if (pTipoEstoque = 'Z') then
      DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(' and ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data) ) = 0)')
    else
    if (pTipoEstoque = 'N') then
      DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(' and ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data) ) < 0)');
  end;

  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(' order by tb_produto.prd_descricao ');

//  DMProduto.fdqryRel_Prod_Estoque_Valor.ParamByName('tipovalor').AsString := pTipoValor;
  DMProduto.fdqryRel_Prod_Estoque_Valor.ParamByName('exibe_estoque').AsString := pExibeEstoque;
  DMProduto.fdqryRel_Prod_Estoque_Valor.ParamByName('data').AsDate := pData;
  DMProduto.fdqryRel_Prod_Estoque_Valor.Open();
end;

procedure AbrirQueryRelProdEstoqueVeiculo(pTipoValor, pStatus, pGrupo, pProduto, pMarca: string; pData: TDate);
var
  SqlPadrao: String;
begin
  DMProduto.fdqryRel_Prod_Estoque_Valor.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMProduto.fdqryRel_Prod_Estoque_Valor);
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Clear;
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(SqlPadrao);
  DMProduto.fdqryRel_Prod_Estoque_Valor.ParamByName('tipovalor').AsString := pTipoValor;
  DMProduto.fdqryRel_Prod_Estoque_Valor.ParamByName('exibe_estoque').AsString := 'L';
  DMProduto.fdqryRel_Prod_Estoque_Valor.ParamByName('data').AsDate := pData;

  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(' where (tb_produto.prd_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(' and (tb_produto.prd_tipo_produto = ''V''  )');

  if (pStatus <> EmptyStr) then
    DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(' and (tb_produto.prd_status = ' + QuotedStr(pStatus) + ')' );

  if (pGrupo <> EmptyStr) then
    DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(' and (tb_produto.prd_grupo = ' + pGrupo + ')' );

  if (pProduto <> EmptyStr) then
    DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(' and (tb_produto.prd_id = ' + pProduto + ')' );

  if (pMarca <> EmptyStr) then
    DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(' and (tb_produto.prd_marca = ' + pMarca + ')' );

  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(' order by tb_produto.prd_id ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.Open();

end;

procedure AbrirQueryRelProdEstoque(pStatus, pGrupo, pSubGrupo, pMarca, pTipoProd, pEstoque, pTipoEstoque: string; pData: TDate);
var
  SqlPadrao: String;
begin
  DMProduto.fdqryRel_Prod_Estoque.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMProduto.fdqryRel_Prod_Estoque);
  DMProduto.fdqryRel_Prod_Estoque.SQL.Clear;
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add(SqlPadrao);
  DMProduto.fdqryRel_Prod_Estoque.ParamByName('data').AsDate := pData;

  DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' where (tb_produto.prd_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' and (tb_produto.prd_tipo_produto <> ''S'' )');

  if (pStatus <> EmptyStr) then
  begin
    if (pStatus = 'A') then
      DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' and (tb_produto.prd_status <> ' + QuotedStr('I') + ')' )
    else
      DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' and (tb_produto.prd_status = ' + QuotedStr('I') + ')' );
  end;

  if (pGrupo <> EmptyStr) then
    DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' and (tb_produto.prd_grupo = ' + pGrupo + ')' );

  if (pSubGrupo <> EmptyStr) then
    DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' and (tb_produto.prd_subgrupo = ' + pSubGrupo + ')' );

  if (pMarca <> EmptyStr) then
    DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' and (tb_produto.prd_marca = ' + pMarca + ')' );

  if (pTipoProd <> EmptyStr) then
    DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' and (tb_produto.prd_tipo_produto = ' + QuotedStr(pTipoProd) + ')' );

  // Tipo estoque P = POSITIVO, Z = ZERADO, N = NEGATIVO
  // Estoque A - AMBOS, L - LOJA, D - DEPOSITO
  if (pTipoEstoque = 'P') then
  begin
    if (pEstoque = 'A') then
    begin
      DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' and (((select coalesce (produto_estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.prd_id, :data) ) > 0)    ');
      DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' or ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data)) > 0)) ');
    end
    else
    if (pEstoque = 'L') then
      DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' and ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data)) > 0) ')
    else
    if (pEstoque = 'D') then
      DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' and ((select coalesce (produto_estoque, 0) from sp_produto_estoque(tb_produto.prd_empresa, tb_produto.prd_id, :data)) > 0) ');

  end
  else
  if (pTipoEstoque = 'Z') then
  begin
    if (pEstoque = 'A') then
    begin
      DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' and (((select coalesce (produto_estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.prd_id, :data) ) = 0)    ');
      DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' or ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data)) = 0)) ');
    end
    else
    if (pEstoque = 'L') then
      DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' and ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data)) = 0) ')
    else
    if (pEstoque = 'D') then
      DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' and ((select coalesce (produto_estoque, 0) from sp_produto_estoque(tb_produto.prd_empresa, tb_produto.prd_id, :data)) = 0) ');
  end
  else
  if (pTipoEstoque = 'N') then
  begin
    if (pEstoque = 'A') then
    begin
      DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' and (((select coalesce (produto_estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.prd_id, :data) ) < 0)    ');
      DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' or ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data)) < 0)) ');
    end
    else
    if (pEstoque = 'L') then
      DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' and ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data)) < 0) ')
    else
    if (pEstoque = 'D') then
      DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' and ((select coalesce (produto_estoque, 0) from sp_produto_estoque(tb_produto.prd_empresa, tb_produto.prd_id, :data)) < 0) ');

  end;

  DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' order by tb_produto.prd_descricao ');
  //raise Exception.Create(DMProduto.fdqryRel_Prod_Estoque.SQL.Text);
  DMProduto.fdqryRel_Prod_Estoque.Open();
end;

procedure AbrirQueryRelProdCorEstoque(pProduto: Integer; pData: TDate);
begin
  DMProduto.fdqryRel_Prod_Cores_Estoque.Close;
  DMProduto.fdqryRel_Prod_Cores_Estoque.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryRel_Prod_Cores_Estoque.ParamByName('prdc_produto').AsInteger := pProduto;
  DMProduto.fdqryRel_Prod_Cores_Estoque.ParamByName('data').AsDate := pData;
  DMProduto.fdqryRel_Prod_Cores_Estoque.Open;
end;

// Grade
procedure AbrirQueryListaGrade(pProduto: Integer);
begin
  DMProduto.fdqryLISTA_PRODUTO_GRADE.Close;
  DMProduto.fdqryLISTA_PRODUTO_GRADE.ParamByName('prdg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryLISTA_PRODUTO_GRADE.ParamByName('prdg_produto').AsInteger := pProduto;
  DMProduto.fdqryLISTA_PRODUTO_GRADE.Open();
end;

procedure FecharQueryRelProdEstoqueValor;
begin
  DMProduto.fdqryRel_Prod_Estoque_Valor.Close;
  if (DMProduto.fdtrnsProduto.Active) then
    DMProduto.fdtrnsProduto.Commit;
end;

procedure FecharQueryRelProdEstoque;
begin
  DMProduto.fdqryRel_Prod_Estoque.Close;
  if (DMProduto.fdtrnsProduto.Active) then
    DMProduto.fdtrnsProduto.Commit;
end;

procedure FecharQueryRelProdCorEstoque;
begin
   DMProduto.fdqryRel_Prod_Cores_Estoque.Close;
end;

procedure FecharQueryRelProdutoTabelaPreco;
begin
  DMProduto.fdqryRel_Prod_Tabela_Preco.Close;
  if (DMProduto.fdtrnsProduto.Active) then
    DMProduto.fdtrnsProduto.Commit;
end;

procedure AbrirQueryRelProdChassi(pProduto, pCor, pStatus: string);
var
  SqlPadrao: String;
begin
  DMProduto.fdqryRel_Prod_Veic_Chassi.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMProduto.fdqryRel_Prod_Veic_Chassi);
  DMProduto.fdqryRel_Prod_Veic_Chassi.SQL.Clear;
  DMProduto.fdqryRel_Prod_Veic_Chassi.SQL.Add(SqlPadrao);

  DMProduto.fdqryRel_Prod_Veic_Chassi.SQL.Add(' where ((tb_produto_veic_chassi.pvch_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  DMProduto.fdqryRel_Prod_Veic_Chassi.SQL.Add(' and (tb_produto_veic_chassi.pvch_produto = ' + pProduto + ')' );
  DMProduto.fdqryRel_Prod_Veic_Chassi.SQL.Add(' and (tb_produto_veic_chassi.pvch_prod_cor = ' + pCor + ')' );

  if (pStatus <> EmptyStr) then
    DMProduto.fdqryRel_Prod_Veic_Chassi.SQL.Add(' and (tb_produto_veic_chassi.pvch_status = ' + QuotedStr(pStatus) + ')' );

  DMProduto.fdqryRel_Prod_Veic_Chassi.SQL.Add(') order by tb_produto_veic_chassi.pvch_chassi desc ');
  DMProduto.fdqryRel_Prod_Veic_Chassi.Open;
end;

// Relatório Promoção Qtde
procedure AbrirQueryRelPromocaoQtde(pProduto: Integer);
begin
  DMProduto.fdqryRel_Prod_Promocao_Qtde.Close;
  DMProduto.fdqryRel_Prod_Promocao_Qtde.ParamByName('prdm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryRel_Prod_Promocao_Qtde.ParamByName('prdm_produto').AsInteger := pProduto;
  DMProduto.fdqryRel_Prod_Promocao_Qtde.Open();
end;

procedure FecharQueryRelProdChassi;
begin
  DMProduto.fdqryRel_Prod_Veic_Chassi.Close;
end;

procedure AbrirQueryRelProdutoTabelaPreco(pGrupo, pSubGrupo, pMarca, pTipoProd, pQualEstoque, pMinimo, pOrdemRel, pPosicao: string);
var
  SqlPadrao: String;
begin
  DMProduto.fdqryRel_Prod_Tabela_Preco.Close;
  DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Clear;
  DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add(' select                                                                                                                                                           ');
  DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add('    tb_produto.prd_status,                                                                                                                                        ');
  DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add('    tb_produto.prd_id,                                                                                                                                            ');
  DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add('    tb_produto.prd_referencia,                                                                                                                                    ');
  DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add('    case when not (tb_produto.prd_cod_barras is null) then tb_produto.prd_cod_barras                                                                              ');
  DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add('         when (tb_produto.prd_cod_barras is null) then tb_produto.prd_id                                                                                          ');
  DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add('         end prd_codigo,                                                                                                                                          ');
  DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add('    tb_produto.prd_descricao,                                                                                                                                     ');
  DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add('    tb_produto.prd_preco_venda,                                                                                                                                   ');
  DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add('    tb_produto.prd_caixa_master,                                                                                                                                  ');
  DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add('    tb_produto.prd_qtde_caixa,                                                                                                                                    ');
  DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add('    tb_produto.prd_dt_ini_prom,                                                                                                                                   ');
  DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add('    tb_produto.prd_dt_fim_prom,                                                                                                                                   ');
  DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add('    tb_produto.prd_valor_prom,                                                                                                                                    ');
  DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add('    tb_produto.prd_aplica_desconto,                                                                                                                               ');
  DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add('    tb_prod_grupo.pgru_descricao,                                                                                                                                 ');
  DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add('    tb_prod_marca.pmar_descricao,                                                                                                                                 ');
  DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add('    (select coalesce (produto_estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.prd_id, current_date) ) as estoque_produto,                 ');
  DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add('    (select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, current_date) ) as estoque_produto_nf            ');
  DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add('  from tb_produto                                                                                                                                                 ');
  DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add('    left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_grupo.pgru_id)                     ');
  DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add('    left outer join tb_prod_marca on (tb_produto.prd_empresa = tb_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_marca.pmar_id)                     ');
  DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add(' where (tb_produto.prd_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add(' and (tb_produto.prd_status <> ' + QuotedStr('I') + ')' );
  DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add(' and (tb_produto.prd_preco_venda > 0)' );

  DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' and (tb_produto.prd_tipo_produto <> ''S'' )');

  if (pGrupo <> EmptyStr) then
    DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add(' and (tb_produto.prd_grupo = ' + pGrupo + ')' );

  if (pSubGrupo <> EmptyStr) then
    DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add(' and (tb_produto.prd_subgrupo = ' + pSubGrupo + ')' );

  if (pMarca <> EmptyStr) then
    DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add(' and (tb_produto.prd_marca = ' + pMarca + ')' );

  if (pTipoProd <> EmptyStr) then
    DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add(' and (tb_produto.prd_tipo_produto = ' + QuotedStr(pTipoProd) + ')' );

  if (pQualEstoque = 'D') then
  begin
    if (pMinimo = 'S') then
      DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add(' and  ((select coalesce (produto_estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.prd_id, current_date)) >= tb_produto.prd_estoque_minimo) ');

    if (pPosicao = 'P') then
      DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add(' and ((select coalesce (produto_estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.prd_id, current_date)) > 0)')
    else
    if (pPosicao = 'Z') then
      DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add(' and ((select coalesce (produto_estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.prd_id, current_date)) = 0)')
    else
    if (pPosicao = 'N') then
      DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add(' and ((select coalesce (produto_estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.prd_id, current_date)) < 0)');
  end;

  if (pQualEstoque = 'L') then
  begin
    if (pPosicao = 'P') then
      DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add(' and ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, current_date)) > 0)')
    else
    if (pPosicao = 'Z') then
      DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add(' and ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, current_date)) = 0)')
    else
    if (pPosicao = 'N') then
      DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add(' and ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, current_date)) < 0)');
  end;

  if (pOrdemRel = 'A') then
    DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add(' order by tb_produto.prd_descricao ')
  else
    DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add(' order by tb_prod_grupo.pgru_descricao, tb_produto.prd_descricao ');

//  raise Exception.Create(DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Text);

  DMProduto.fdqryRel_Prod_Tabela_Preco.Open();
end;

procedure AbrirQueryProdGrade(pAbertura: TParametro);
begin
  UClassGrade.AbrirQueryLista;

  DMProduto.fdqryTB_PRODUTO_GRADE.Close;
  DMProduto.fdqryTB_PRODUTO_GRADE.ParamByName('prdg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryTB_PRODUTO_GRADE.ParamByName('prdg_produto').AsInteger := pAbertura.pInteger01;
  DMProduto.fdqryTB_PRODUTO_GRADE.ParamByName('prdg_grade').AsInteger   := pAbertura.pInteger02;
  DMProduto.fdqryTB_PRODUTO_GRADE.Open();
end;

procedure IniciarCadastroProdGrade(Acao: String; pAbertura: TParametro);
begin
  DMProduto.fdqryTB_PRODUTO_GRADE.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryProdGrade(pAbertura);

    // 2 - Incluir o novo registro
    DMProduto.fdqryTB_PRODUTO_GRADE.Insert;

    // 3 - Preencher Chaves
    DMProduto.fdqryTB_PRODUTO_GRADEPRDG_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMProduto.fdqryTB_PRODUTO_GRADEPRDG_PRODUTO.AsInteger := pAbertura.pInteger01;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryProdGrade(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMProduto.fdqryTB_PRODUTO_GRADE.Edit;

    // Copiar Query para Auditar
    QryUnidadeAnterior := TFDQuery.Create(nil);
    QryUnidadeAnterior.Connection := DMBase.fdconBase;
    QryUnidadeAnterior.Transaction := DMProduto.fdtrnsProduto;
    QryUnidadeAnterior.Close;
    QryUnidadeAnterior.SQL.Clear;
    QryUnidadeAnterior.SQL.Text := DMProduto.fdqryTB_PRODUTO_GRADE.SQL.Text;
    QryUnidadeAnterior.ParamByName('prdg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryUnidadeAnterior.ParamByName('prdg_produto').AsInteger := pAbertura.pInteger01;
    QryUnidadeAnterior.ParamByName('prdg_grade').AsInteger  := pAbertura.pInteger02;
    QryUnidadeAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryProdGrade(pAbertura);
  end;
end;

procedure FinalizarCadastroProdGrade(Botao, Acao: string);
var
  vUnidade: string;
begin
  vUnidade := 'Grade: ' + DMProduto.fdqryTB_PRODUTO_GRADEPRDG_GRADE.AsString;
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMProduto.fdqryTB_PRODUTO_GRADE.State in [dsInsert, dsEdit]) then
        DMProduto.fdqryTB_PRODUTO_GRADE.Post;
      // Exportar Empresasm que herdam
      if (Acao = 'I') or (Acao = 'A') then
        UClassProduto.ExportarProdGradeEmpresasHeranca();
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      UClassProduto.ExcluirProdGradeEmpresaHeranca(DMProduto.fdqryTB_PRODUTO_GRADEPRDG_PRODUTO.AsInteger, DMProduto.fdqryTB_PRODUTO_GRADEPRDG_GRADE.AsInteger);
      // Deletar Chassi Veiculo
      if (DMProduto.fdqryTB_PRODUTO_GRADE.Active) then
        DMProduto.fdqryTB_PRODUTO_GRADE.Delete;
    end;

    DMProduto.fdqryLISTA_PRODUTO_GRADE.Refresh;

     if (Acao <> 'V') then
    begin
      QryUnidadeNovo := DMProduto.fdqryTB_PRODUTO_GRADE;
      UClassAuditoria.AuditarQuery('TB_PRODUTO', 'PRODUTOS GRADE', DMProduto.fdqryTB_PRODUTOPRD_ID.AsString, vUnidade, Acao, getNow, QryUnidadeAnterior, QryUnidadeNovo, DMProduto.fdtrnsProduto, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMProduto.fdqryTB_PRODUTO_GRADE.State in [dsEdit, dsInsert]) then
      DMProduto.fdqryTB_PRODUTO_GRADE.Cancel;
  end;
  DMProduto.fdqryTB_PRODUTO_GRADE.Close;
  UClassGrade.FecharQueryLista;
end;

function AbrirQueryPesquisaGrade(pProduto: Integer): TFDQuery;
begin
  DMProduto.fdqryPESQUISA_PRODUTO_GRADE.Close;
  DMProduto.fdqryPESQUISA_PRODUTO_GRADE.ParamByName('prdg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryPESQUISA_PRODUTO_GRADE.ParamByName('prdg_produto').AsInteger := pProduto;
  DMProduto.fdqryPESQUISA_PRODUTO_GRADE.Open;
end;

procedure FecharQueryPesquisaGrade;
begin
  DMProduto.fdqryPESQUISA_PRODUTO_GRADE.Close;
end;

function RetornarDadosProdutoGrade(pProdutoId, pGrade: Integer): TProdutoGrade;
var
  Query: TFDQuery;
  vProdutoGrade: TProdutoGrade;
begin
  vProdutoGrade := TProdutoGrade.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                    ');
    Query.SQL.Add('    tb_produto_grade.prdg_produto,                        ');
    Query.SQL.Add('    tb_produto_grade.prdg_grade,                          ');
    Query.SQL.Add('    tb_produto_grade.prdg_referencia,                     ');
    Query.SQL.Add('    tb_grade.gra_descricao                                ');
    Query.SQL.Add('from tb_produto_grade                                     ');
    Query.SQL.Add('   left outer join tb_grade on (tb_produto_grade.prdg_empresa = tb_grade.gra_empresa) and (tb_produto_grade.prdg_grade = tb_grade.gra_id) ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('      (tb_produto_grade.prdg_empresa = :prdg_empresa)     ');
    Query.SQL.Add('   and (tb_produto_grade.prdg_produto = :prdg_produto)    ');
    Query.SQL.Add('   and (tb_produto_grade.prdg_grade = :prdg_grade)    ');

    Query.ParamByName('prdg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prdg_produto').AsInteger := pProdutoId;
    Query.ParamByName('prdg_grade').AsInteger   := pGrade;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vProdutoGrade.PrdgProduto     := Query.FieldByName('prdg_produto').AsInteger;
      vProdutoGrade.PrdgGrade       := Query.FieldByName('prdg_grade').AsInteger;
      vProdutoGrade.PrdgReferencia  := Query.FieldByName('prdg_referencia').AsString;
      vProdutoGrade.PrdgDescGrade   := Query.FieldByName('gra_descricao').AsString;
    end
    else
      vProdutoGrade.PrdgGrade       := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vProdutoGrade;
end;

// Custo de Produtos
procedure IncluirProdutoCusto(pProdutoCusto: TProdutoCusto; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_PRODUTO_CUSTO (PRDC_EMPRESA,              ');
    Query.SQL.Add('                               PRDC_PRODUTO,              ');
    Query.SQL.Add('                               PRDC_SEQUENCIA,            ');
    Query.SQL.Add('                               PRDC_DT_MOVIMENTO,         ');
    Query.SQL.Add('                               PRDC_FORNECEDOR,           ');
    Query.SQL.Add('                               PRDC_PRECO_CUSTO,          ');
    Query.SQL.Add('                               PRDC_PRECO_CUSTO_LIQ,      ');
    Query.SQL.Add('                               PRDC_CUSTO_ADICIONAL,      ');
    Query.SQL.Add('                               PRDC_PRECO_NOTA,           ');
    Query.SQL.Add('                               PRDC_LUCRO,                ');
    Query.SQL.Add('                               PRDC_LUCRO_NOVO,           ');
    Query.SQL.Add('                               PRDC_PRECO_VENDA,          ');
    Query.SQL.Add('                               PRDC_ORIGEM,               ');
    Query.SQL.Add('                               PRDC_ORIGEM_ID,            ');
    Query.SQL.Add('                               PRDC_ORIGEM_ITEM,          ');
    Query.SQL.Add('                               PRDC_ALTERAR_PRECO,        ');
    Query.SQL.Add('                               PRDC_SELECIONADO,          ');
    Query.SQL.Add('                               PRDC_GONDOLA,              ');
    Query.SQL.Add('                               PRDC_PRECO_VENDA_NOVO,     ');
    Query.SQL.Add('                               PRDC_PRECO_CUSTO_NOVO,     ');
    Query.SQL.Add('                               PRDC_PRECO_VENDA_SUG)      ');
    Query.SQL.Add('                      values (:PRDC_EMPRESA,              ');
    Query.SQL.Add('                              :PRDC_PRODUTO,              ');
    Query.SQL.Add('                              :PRDC_SEQUENCIA,            ');
    Query.SQL.Add('                              :PRDC_DT_MOVIMENTO,         ');
    Query.SQL.Add('                              :PRDC_FORNECEDOR,           ');
    Query.SQL.Add('                              :PRDC_PRECO_CUSTO,          ');
    Query.SQL.Add('                              :PRDC_PRECO_CUSTO_LIQ,      ');
    Query.SQL.Add('                              :PRDC_CUSTO_ADICIONAL,      ');
    Query.SQL.Add('                              :PRDC_PRECO_NOTA,           ');
    Query.SQL.Add('                              :PRDC_LUCRO,                ');
    Query.SQL.Add('                              :PRDC_LUCRO_NOVO,           ');
    Query.SQL.Add('                              :PRDC_PRECO_VENDA,          ');
    Query.SQL.Add('                              :PRDC_ORIGEM,               ');
    Query.SQL.Add('                              :PRDC_ORIGEM_ID,            ');
    Query.SQL.Add('                              :PRDC_ORIGEM_ITEM,          ');
    Query.SQL.Add('                              :PRDC_ALTERAR_PRECO,        ');
    Query.SQL.Add('                              :PRDC_SELECIONADO,          ');
    Query.SQL.Add('                              :PRDC_GONDOLA,              ');
    Query.SQL.Add('                              :PRDC_PRECO_VENDA_NOVO,     ');
    Query.SQL.Add('                              :PRDC_PRECO_CUSTO_NOVO,     ');
    Query.SQL.Add('                              :PRDC_PRECO_VENDA_SUG)      ');

    Query.ParamByName('PRDC_EMPRESA').AsInteger           := TGlobal.GetInstance.EmpId;
    Query.ParamByName('PRDC_PRODUTO').AsInteger           := pProdutoCusto.PrdcProduto;
    Query.ParamByName('PRDC_SEQUENCIA').AsInteger         := UClassProduto.SequencialProdutoCusto(pProdutoCusto.PrdcProduto, pTransacao);
    Query.ParamByName('PRDC_DT_MOVIMENTO').AsDate         := pProdutoCusto.PrdcDtMovimento;
    Query.ParamByName('PRDC_FORNECEDOR').AsInteger        := pProdutoCusto.PrdcFornecedor;
    Query.ParamByName('PRDC_PRECO_CUSTO').AsCurrency      := pProdutoCusto.PrdcPrecoCusto;
    Query.ParamByName('PRDC_PRECO_CUSTO_LIQ').AsCurrency  := pProdutoCusto.PrdcPrecoCustoLiq;
    Query.ParamByName('PRDC_CUSTO_ADICIONAL').AsCurrency  := pProdutoCusto.PrdcCustoAdicional;
    Query.ParamByName('PRDC_PRECO_NOTA').AsCurrency       := pProdutoCusto.PrdcPrecoNota;
    Query.ParamByName('PRDC_LUCRO').AsCurrency            := pProdutoCusto.PrdcLucro;
    Query.ParamByName('PRDC_LUCRO_NOVO').AsCurrency       := pProdutoCusto.PrdcLucroNovo;
    Query.ParamByName('PRDC_PRECO_VENDA').AsCurrency      := pProdutoCusto.PrdcPrecoVenda;
    Query.ParamByName('PRDC_ORIGEM').AsString             := pProdutoCusto.PrdcOrigem;
    Query.ParamByName('PRDC_ORIGEM_ID').AsInteger         := pProdutoCusto.PrdcOrigemID;
    Query.ParamByName('PRDC_ORIGEM_ITEM').AsInteger       := pProdutoCusto.PrdcOrigemItem;
    Query.ParamByName('PRDC_ALTERAR_PRECO').AsString      := pProdutoCusto.PrdcAlterarVenda;
    Query.ParamByName('PRDC_SELECIONADO').AsString        := pProdutoCusto.PrdcSelecionado;
    Query.ParamByName('PRDC_GONDOLA').AsString            := pProdutoCusto.PrdcGondola;
    Query.ParamByName('PRDC_PRECO_VENDA_NOVO').AsCurrency := pProdutoCusto.PrdcPrecoVendaNovo;
    Query.ParamByName('PRDC_PRECO_CUSTO_NOVO').AsCurrency := pProdutoCusto.PrdcPrecoCustoNovo;
    Query.ParamByName('PRDC_PRECO_VENDA_SUG').AsCurrency  := pProdutoCusto.PrdcPrecoVendaSug;

    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

function SequencialProdutoCusto(pProduto: integer; pTransacao: TFDTransaction): Integer;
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
    Query.SQL.Add('select coalesce(max(tb_produto_custo.prdc_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_produto_custo                                                   ');
    Query.SQL.Add('where                                                                      ');
    Query.SQL.Add('  (tb_produto_custo.prdc_empresa = :prdc_empresa) and                     ');
    Query.SQL.Add('  (tb_produto_custo.prdc_produto = :prdc_produto)                 ');
    Query.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prdc_produto').AsInteger := pProduto;
    Query.Open;
    proximo_id := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

procedure AtualizarCustoVenda(pProdutoCusto: TProdutoCusto; pTransacao: TFDTransaction);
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

    Query.SQL.Add(' update TB_PRODUTO set                          ');
    Query.SQL.Add('    PRD_PRECO_CUSTO = :PRD_PRECO_CUSTO,         ');
    Query.SQL.Add('    PRD_PRECO_CUSTO_LIQ = :PRD_PRECO_CUSTO_LIQ, ');
    Query.SQL.Add('    PRD_LUCRO = :PRD_LUCRO,                     ');
    Query.SQL.Add('    PRD_PRECO_VENDA = :PRD_PRECO_VENDA          ');
    Query.SQL.Add(' where (PRD_EMPRESA = :PRD_EMPRESA) and         ');
    Query.SQL.Add('      (PRD_ID = :PRD_ID)                        ');

    Query.ParamByName('PRD_EMPRESA').AsInteger          := TGlobal.GetInstance.EmpId;
    Query.ParamByName('PRD_ID').AsInteger               := pProdutoCusto.PrdcProduto;
    Query.ParamByName('PRD_PRECO_CUSTO').AsCurrency     := pProdutoCusto.PrdcPrecoCustoNovo + pProdutoCusto.PrdcCustoAdicional;
    Query.ParamByName('PRD_PRECO_CUSTO_LIQ').AsCurrency := pProdutoCusto.PrdcPrecoCustoLiq;
    Query.ParamByName('PRD_LUCRO').AsCurrency           := pProdutoCusto.PrdcLucroNovo;
    Query.ParamByName('PRD_PRECO_VENDA').AsCurrency     := pProdutoCusto.PrdcPrecoVendaNovo;

    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;

end;

procedure AbrirQueryListaCusto(pProduto: Integer);
begin
  DMProduto.fdqryLISTA_PRODUTO_CUSTO.Close;
  DMProduto.fdqryLISTA_PRODUTO_CUSTO.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryLISTA_PRODUTO_CUSTO.ParamByName('prdc_produto').AsInteger := pProduto;
  DMProduto.fdqryLISTA_PRODUTO_CUSTO.Open;
end;

// Tabela de Serviços
procedure AbrirQueryListaTabelaServ(pProduto: Integer);
begin
  DMProduto.fdqryLISTA_PROD_TABELA_SERV.Close;
  DMProduto.fdqryLISTA_PROD_TABELA_SERV.ParamByName('pts_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryLISTA_PROD_TABELA_SERV.ParamByName('pts_produto').AsInteger := pProduto;
  DMProduto.fdqryLISTA_PROD_TABELA_SERV.Open;
end;

procedure AbrirQueryTabelaServ(pAberturaTabelaServ: TParametro);
begin
  DMProduto.fdqryTB_PROD_TABELA_SERV.Close;
  DMProduto.fdqryTB_PROD_TABELA_SERV.ParamByName('pts_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryTB_PROD_TABELA_SERV.ParamByName('pts_id').AsInteger := pAberturaTabelaServ.pInteger01;
  DMProduto.fdqryTB_PROD_TABELA_SERV.Open;
end;

function SequencialProdTabelaServ(pProduto: integer; pTransacao: TFDTransaction): Integer;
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
    Query.SQL.Add('select coalesce(max(tb_prod_tabela_serv.pts_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_prod_tabela_serv                                                   ');
    Query.SQL.Add('where                                                                     ');
    Query.SQL.Add('  (tb_prod_tabela_serv.pts_empresa = :pts_empresa) and                   ');
    Query.SQL.Add('  (tb_prod_tabela_serv.pts_produto = :pts_produto)                       ');
    Query.ParamByName('pts_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pts_produto').AsInteger := pProduto;
    Query.Open;
    proximo_id := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

procedure IniciarCadastroTabelaServ(Acao: string; pAberturaTabelaServ: TParametro);
begin
    DMProduto.fdqryTB_PROD_TABELA_SERV.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAberturaTabelaServ.pInteger01 := 0;
    AbrirQueryTabelaServ(pAberturaTabelaServ);

    // 2 - Incluir o novo registro
    DMProduto.fdqryTB_PROD_TABELA_SERV.Insert;

    // 3 - Buscar o ultimo sequencial
    DMProduto.fdqryTB_PROD_TABELA_SERVPTS_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMProduto.fdqryTB_PROD_TABELA_SERVPTS_PRODUTO.AsInteger := pAberturaTabelaServ.pInteger02;
    DMProduto.fdqryTB_PROD_TABELA_SERVPTS_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_PROD_TABELA_SERV');
    DMProduto.fdqryTB_PROD_TABELA_SERVPTS_SEQUENCIA.AsInteger := UClassProduto.SequencialProdTabelaServ(pAberturaTabelaServ.pInteger02, DMProduto.fdtrnsProduto);
    DMProduto.fdqryTB_PROD_TABELA_SERVPTS_VALOR.AsCurrency := 0;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryTabelaServ(pAberturaTabelaServ);
    // 2 - Colocar o dataset em modo de edição
    DMProduto.fdqryTB_PROD_TABELA_SERV.Edit;

    // Copiar Query para Auditar
    QryTabelaAnterior := TFDQuery.Create(nil);
    QryTabelaAnterior.Connection := DMBase.fdconBase;
    QryTabelaAnterior.Transaction := DMProduto.fdtrnsProduto;
    QryTabelaAnterior.Close;
    QryTabelaAnterior.SQL.Clear;
    QryTabelaAnterior.SQL.Text := DMProduto.fdqryTB_PROD_TABELA_SERV.SQL.Text;
    QryTabelaAnterior.ParamByName('pts_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryTabelaAnterior.ParamByName('pts_id').AsInteger := pAberturaTabelaServ.pInteger01;
    QryTabelaAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryTabelaServ(pAberturaTabelaServ);
  end;
end;

procedure FinalizarCadastroTabelaServ(Botao, Acao: string);
var
  vComposicao: string;
begin
  vComposicao := 'SEQ: ' + DMProduto.fdqryTB_PROD_TABELA_SERVPTS_SEQUENCIA.AsString + ' TIPO SERVICO: ' + DMProduto.fdqryTB_PROD_TABELA_SERVPTS_TIPO_SERVICO.AsString;
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMProduto.fdqryTB_PROD_TABELA_SERV.State in [dsInsert, dsEdit]) then
        DMProduto.fdqryTB_PROD_TABELA_SERV.Post;
    end
    else
    if (Acao = 'E') then
    begin   // Deletar  Unidade
      if (DMProduto.fdqryTB_PROD_TABELA_SERV.Active) then
        DMProduto.fdqryTB_PROD_TABELA_SERV.Delete;
    end;
     if (Acao <> 'V') then
    begin
      QryComposicaoNovo := DMProduto.fdqryTB_PROD_TABELA_SERV;
      UClassAuditoria.AuditarQuery('TB_PRODUTO', 'PROD TABELA SERVICOS', DMProduto.fdqryTB_PROD_TABELA_SERVPTS_PRODUTO.AsString, vComposicao, Acao, getNow, QryTabelaAnterior, QryTabelaNovo, DMProduto.fdtrnsProduto, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMProduto.fdqryTB_PROD_TABELA_SERV.State in [dsEdit, dsInsert]) then
      DMProduto.fdqryTB_PROD_TABELA_SERV.Cancel;
  end;
  DMProduto.fdqryTB_PROD_TABELA_SERV.Close;
end;

// Complementos
procedure AbrirQueryListaComplemento(pProduto: Integer);
begin
  DMProduto.fdqryLISTA_PROD_COMPlEMENTO.Close;
  DMProduto.fdqryLISTA_PROD_COMPlEMENTO.ParamByName('pco_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryLISTA_PROD_COMPlEMENTO.ParamByName('pco_produto').AsInteger := pProduto;
  DMProduto.fdqryLISTA_PROD_COMPlEMENTO.Open;
end;

procedure FecharQueryListaComplemento;
begin
  DMProduto.fdqryLISTA_PROD_COMPlEMENTO.Close;
end;

procedure AbrirQueryProdComplemento(pAbertura: TParametro);
begin
  DMProduto.fdqryTB_PROD_COMPlEMENTO.Close;
  DMProduto.fdqryTB_PROD_COMPlEMENTO.ParamByName('pco_empresa').AsInteger     := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryTB_PROD_COMPlEMENTO.ParamByName('pco_produto').AsInteger     := pAbertura.pInteger01;
  DMProduto.fdqryTB_PROD_COMPlEMENTO.ParamByName('pco_complemento').AsInteger := pAbertura.pInteger02;
  DMProduto.fdqryTB_PROD_COMPlEMENTO.Open();
end;

procedure IniciarCadastroProdComplemento(Acao: String; pAbertura: TParametro);
begin
   DMProduto.fdqryTB_PROD_COMPlEMENTO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryProdComplemento(pAbertura);

    // 2 - Incluir o novo registro
    DMProduto.fdqryTB_PROD_COMPlEMENTO.Insert;

    // 3 - Preencher Chaves
    DMProduto.fdqryTB_PROD_COMPLEMENTOPCO_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMProduto.fdqryTB_PROD_COMPlEMENTOPCO_PRODUTO.AsInteger := pAbertura.pInteger01;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryProdComplemento(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMProduto.fdqryTB_PROD_COMPLEMENTO.Edit;

    // Copiar Query para Auditar
    QryComposicaoAnterior := TFDQuery.Create(nil);
    QryComposicaoAnterior.Connection := DMBase.fdconBase;
    QryComposicaoAnterior.Transaction := DMProduto.fdtrnsProduto;
    QryComposicaoAnterior.Close;
    QryComposicaoAnterior.SQL.Clear;
    QryComposicaoAnterior.SQL.Text := DMProduto.fdqryTB_PROD_COMPLEMENTO.SQL.Text;
    QryComposicaoAnterior.ParamByName('pco_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryComposicaoAnterior.ParamByName('pco_produto').AsInteger := pAbertura.pInteger01;
    QryComposicaoAnterior.ParamByName('pco_complemento').AsInteger  := pAbertura.pInteger02;
    QryComposicaoAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryProdComplemento(pAbertura);
  end;
end;

procedure FinalizarCadastroProdComplemento(Botao, Acao: string);
var
  vComplemento: string;
begin
  vComplemento := 'Complemento: ' + DMProduto.fdqryTB_PROD_COMPlEMENTOPCO_COMPLEMENTO.AsString;
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMProduto.fdqryTB_PROD_COMPlEMENTO.State in [dsInsert, dsEdit]) then
        DMProduto.fdqryTB_PROD_COMPlEMENTO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Deletar Chassi Veiculo
      if (DMProduto.fdqryTB_PROD_COMPlEMENTO.Active) then
        DMProduto.fdqryTB_PROD_COMPlEMENTO.Delete;
    end;

    DMProduto.fdqryLISTA_PROD_COMPlEMENTO.Refresh;

     if (Acao <> 'V') then
    begin
      QryComplementoNovo := DMProduto.fdqryTB_PROD_COMPlEMENTO;
      UClassAuditoria.AuditarQuery('TB_PRODUTO', 'PRODUTO COMPLEMENTO', DMProduto.fdqryTB_PRODUTOPRD_ID.AsString, vComplemento, Acao, getNow, QryComplementoAnterior, QryUnidadeNovo, DMProduto.fdtrnsProduto, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMProduto.fdqryTB_PROD_COMPlEMENTO.State in [dsEdit, dsInsert]) then
      DMProduto.fdqryTB_PROD_COMPlEMENTO.Cancel;
  end;
  DMProduto.fdqryTB_PROD_COMPlEMENTO.Close;
end;

function VerificarExistenciaTipoServico(pProduto, pTipoServico, pSequencia: integer; pTransacao: TFDTransaction): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(tb_prod_tabela_serv.pts_sequencia, 0) as pts_sequencia  ');
    Query.SQL.Add('from tb_prod_tabela_serv                                                ');
    Query.SQL.Add('where                                                                   ');
    Query.SQL.Add('  (tb_prod_tabela_serv.pts_empresa = :pts_empresa) and                  ');
    Query.SQL.Add('  (tb_prod_tabela_serv.pts_produto = :pts_produto) and                  ');
    Query.SQL.Add('  (tb_prod_tabela_serv.pts_tipo_servico = :pts_tipo_servico) and        ');
    Query.SQL.Add('  (tb_prod_tabela_serv.pts_sequencia <> :pts_sequencia)                  ');
    Query.ParamByName('pts_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pts_produto').AsInteger := pProduto;
    Query.ParamByName('pts_tipo_servico').AsInteger := pTipoServico;
    Query.ParamByName('pts_sequencia').AsInteger := pSequencia;
    Query.Open;
    Result := Query.FieldByName('pts_sequencia').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornaDadosTabelaServico(pProduto, pTipoServico: Integer): TProdTabelaServico;
var
  Query: TFDQuery;
  vProdTabelaServ: TProdTabelaServico;
begin
  vProdTabelaServ := TProdTabelaServico.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                          ');
    Query.SQL.Add('         tb_prod_tabela_serv.pts_empresa,                        ');
    Query.SQL.Add('         tb_prod_tabela_serv.pts_id,                             ');
    Query.SQL.Add('         tb_prod_tabela_serv.pts_produto,                        ');
    Query.SQL.Add('         tb_prod_tabela_serv.pts_sequencia,                      ');
    Query.SQL.Add('         tb_prod_tabela_serv.pts_tipo_servico,                   ');
    Query.SQL.Add('         tb_prod_tabela_serv.pts_valor                           ');
    Query.SQL.Add('     from tb_prod_tabela_serv                                    ');
    Query.SQL.Add(' where                                                           ');
    Query.SQL.Add('       (tb_prod_tabela_serv.pts_empresa = :pts_empresa)          ');
    Query.SQL.Add('   and (tb_prod_tabela_serv.pts_produto = :pts_produto)          ');
    Query.SQL.Add('   and (tb_prod_tabela_serv.pts_tipo_servico = :pts_tipo_servico)');

    Query.ParamByName('pts_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pts_produto').AsInteger := pProduto;
    Query.ParamByName('pts_tipo_servico').AsInteger := pTipoServico;
    Query.Open();

    if (Query.RecordCount > 0) then
    begin
      vProdTabelaServ.PtsId          := Query.FieldByName('pts_id').AsInteger;
      vProdTabelaServ.PtsProduto     := Query.FieldByName('pts_produto').AsInteger;
      vProdTabelaServ.PtsSequencia   := Query.FieldByName('pts_sequencia').AsInteger;
      vProdTabelaServ.PtsTipoServico := Query.FieldByName('pts_tipo_servico').AsInteger;
      vProdTabelaServ.PtsValor       := Query.FieldByName('pts_valor').AsCurrency;
    end
    else
    begin
      vProdTabelaServ.PtsId := 0;
      vProdTabelaServ.PtsProduto := 0;
    end;

    Result := vProdTabelaServ;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

// Composição de produto
procedure AbrirQueryListaComposicao(pProduto: Integer);
begin
  DMProduto.fdqryLISTA_PRODUTO_COMPOSICAO.Close;
  DMProduto.fdqryLISTA_PRODUTO_COMPOSICAO.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryLISTA_PRODUTO_COMPOSICAO.ParamByName('prdc_produto').AsInteger := pProduto;
  DMProduto.fdqryLISTA_PRODUTO_COMPOSICAO.Open;
end;

procedure AbrirQueryComposicao(pAbertura: TParametro);
begin
  DMProduto.fdqryTB_PRODUTO_COMPOSICAO.Close;
  DMProduto.fdqryTB_PRODUTO_COMPOSICAO.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryTB_PRODUTO_COMPOSICAO.ParamByName('prdc_produto').AsInteger := pAbertura.pInteger01;
  DMProduto.fdqryTB_PRODUTO_COMPOSICAO.ParamByName('prdc_materia_prima').AsInteger := pAbertura.pInteger02;
  DMProduto.fdqryTB_PRODUTO_COMPOSICAO.Open;
end;

procedure IniciarCadastroComposicao(Acao: String; pAbertura: TParametro);
begin
  DMProduto.fdqryTB_PRODUTO_COMPOSICAO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryComposicao(pAbertura);

    // 2 - Incluir o novo registro
    DMProduto.fdqryTB_PRODUTO_COMPOSICAO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMProduto.fdqryTB_PRODUTO_COMPOSICAOPRDC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMProduto.fdqryTB_PRODUTO_COMPOSICAOPRDC_PRODUTO.AsInteger := pAbertura.pInteger01;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryComposicao(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMProduto.fdqryTB_PRODUTO_COMPOSICAO.Edit;

    // Copiar Query para Auditar
    QryComposicaoAnterior := TFDQuery.Create(nil);
    QryComposicaoAnterior.Connection := DMBase.fdconBase;
    QryComposicaoAnterior.Transaction := DMProduto.fdtrnsProduto;
    QryComposicaoAnterior.Close;
    QryComposicaoAnterior.SQL.Clear;
    QryComposicaoAnterior.SQL.Text := DMProduto.fdqryTB_PRODUTO_COMPOSICAO.SQL.Text;
    QryComposicaoAnterior.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryComposicaoAnterior.ParamByName('prdc_produto').AsInteger := pAbertura.pInteger01;
    QryComposicaoAnterior.ParamByName('prdc_materia_prima').AsInteger  := pAbertura.pInteger02;
    QryComposicaoAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryComposicao(pAbertura);
  end;
end;

procedure FinalizarCadastroComposicao(Botao, Acao: string);
var
  vComposicao: string;
begin
  vComposicao := 'Materia Prima: ' + DMProduto.fdqryTB_PRODUTO_COMPOSICAOPRDC_MATERIA_PRIMA.AsString;
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMProduto.fdqryTB_PRODUTO_COMPOSICAO.State in [dsInsert, dsEdit]) then
        DMProduto.fdqryTB_PRODUTO_COMPOSICAO.Post;
      // Exportar Empresasm que herdam
//      if (Acao = 'I') or (Acao = 'A') then
//        UClassProduto.ExportarProdUnidadeEmpresasHeranca();
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
//      UClassProduto.ExcluirProdUnidadeEmpresaHeranca(DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_PRODUTO.AsInteger, DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_SEQUENCIA.AsInteger);
      // Deletar  Unidade
      if (DMProduto.fdqryTB_PRODUTO_COMPOSICAO.Active) then
        DMProduto.fdqryTB_PRODUTO_COMPOSICAO.Delete;
    end;
     if (Acao <> 'V') then
    begin
      QryComposicaoNovo := DMProduto.fdqryTB_PRODUTO_COMPOSICAO;
      UClassAuditoria.AuditarQuery('TB_PRODUTO', 'PRODUTOS COMPOSICAO', DMProduto.fdqryTB_PRODUTO_COMPOSICAOPRDC_PRODUTO.AsString, vComposicao, Acao, getNow, QryComposicaoAnterior, QryComposicaoNovo, DMProduto.fdtrnsProduto, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMProduto.fdqryTB_PRODUTO_COMPOSICAO.State in [dsEdit, dsInsert]) then
      DMProduto.fdqryTB_PRODUTO_COMPOSICAO.Cancel;
  end;
  DMProduto.fdqryTB_PRODUTO_COMPOSICAO.Close;
end;

procedure ExportarProdutoEmpresasHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add('   update or insert into TB_PRODUTO (PRD_EMPRESA, PRD_ID, PRD_STATUS, PRD_COD_BARRAS, PRD_DESCRICAO, PRD_GRUPO,             ');
    Query.SQL.Add('                                   PRD_SUBGRUPO, PRD_MARCA, PRD_UN_COMPRA, PRD_PRECO_CUSTO, PRD_UN_VENDA, PRD_LUCRO,         ');
    Query.SQL.Add('                                   PRD_PRECO_VENDA, PRD_FOTO, PRD_NCM, PRD_LIGACAO, PRD_PESO_LIQUIDO, PRD_PESO_BRUTO,        ');
    Query.SQL.Add('                                   PRD_METRAGEM_CUBICA, PRD_CONTROLA_ESTOQUE, PRD_ESTOQUE_MINIMO, PRD_TIPO_PRODUTO, PRD_LOCAL,                    ');
    Query.SQL.Add('                                   PRD_COMISSAO_PERC, PRD_CALCULA_COMISSAO, PRD_EDITADO, PRD_APLICA_DESCONTO,                ');
    Query.SQL.Add('                                   PRD_COD_FILIAL, PRD_COD_BARRAS_CAIXA, PRD_COD_ATACADO, PRD_PRECO_CUSTO_ARMOL,             ');
    Query.SQL.Add('                                   PRD_CAIXA_MASTER, PRD_QTDE_CAIXA, PRD_EXPORTAR, PRD_QTDE_ARMOL, PRD_ESTOQUE_MINIMO_NF,    ');
    Query.SQL.Add('                                   PRD_DT_CADASTRO, PRD_REFERENCIA, PRD_DT_ULTIMO_LANCAMENTO, PRD_OBSERVACAO, PRD_DT_INI_PROM, PRD_DT_FIM_PROM, PRD_VALOR_PROM, PRD_BALANCA_TECLA, PRD_BALANCA_VALIDADE, PRD_BALANCA_TIPO) ');
    Query.SQL.Add('   values (:PRD_EMPRESA, :PRD_ID, :PRD_STATUS, :PRD_COD_BARRAS, :PRD_DESCRICAO, :PRD_GRUPO, :PRD_SUBGRUPO, :PRD_MARCA,       ');
    Query.SQL.Add('           :PRD_UN_COMPRA, :PRD_PRECO_CUSTO, :PRD_UN_VENDA, :PRD_LUCRO, :PRD_PRECO_VENDA, :PRD_FOTO, :PRD_NCM,               ');
    Query.SQL.Add('           :PRD_LIGACAO, :PRD_PESO_LIQUIDO, :PRD_PESO_BRUTO, :PRD_METRAGEM_CUBICA, :PRD_CONTROLA_ESTOQUE, :PRD_ESTOQUE_MINIMO, :PRD_TIPO_PRODUTO,  ');
    Query.SQL.Add('           :PRD_LOCAL, :PRD_COMISSAO_PERC, :PRD_CALCULA_COMISSAO, :PRD_EDITADO, :PRD_APLICA_DESCONTO, :PRD_COD_FILIAL,       ');
    Query.SQL.Add('           :PRD_COD_BARRAS_CAIXA, :PRD_COD_ATACADO, :PRD_PRECO_CUSTO_ARMOL, :PRD_CAIXA_MASTER, :PRD_QTDE_CAIXA,              ');
    Query.SQL.Add('           :PRD_EXPORTAR, :PRD_QTDE_ARMOL, :PRD_ESTOQUE_MINIMO_NF, :PRD_DT_CADASTRO, :PRD_REFERENCIA,                        ');
    Query.SQL.Add('           :PRD_DT_ULTIMO_LANCAMENTO, :PRD_OBSERVACAO, :PRD_DT_INI_PROM, :PRD_DT_FIM_PROM, :PRD_VALOR_PROM, :PRD_BALANCA_TECLA, :PRD_BALANCA_VALIDADE, :PRD_BALANCA_TIPO)                 ');
    Query.SQL.Add('   matching (PRD_EMPRESA, PRD_ID)                                                                                            ');

    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_PRODUTO.AsString = 'S') then
        UClassExportarCadastro.ExportarCadastro(Query, DMProduto.fdqryTB_PRODUTO, 'PRD_EMPRESA', DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
    UClassEmpresa.FecharQueryEmpresaHeranca();
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExportarProdTributosEmpresasHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add('  update or insert into TB_PRODUTO_TRIBUTO (PRDT_EMPRESA, PRDT_PRODUTO, PRDT_TIPO_PRODUTO, PRDT_ICMS_CST, PRDT_ICMS_ALIQ,    ');
    Query.SQL.Add('                                            PRDT_IPI_CST, PRDT_IPI_ALIQ, PRDT_PIS_CST_SAI, PRDT_PIS_NAT,                     ');
    Query.SQL.Add('                                            PRDT_PIS_ALIQ_SAI, PRDT_PIS_CST_ENT, PRDT_PIS_ALIQ_ENT, PRDT_CONFINS_CST_SAI,    ');
    Query.SQL.Add('                                            PRDT_CONFINS_NAT, PRDT_CONFINS_ALIQ_SAI, PRDT_CONFINS_CST_ENT,                   ');
    Query.SQL.Add('                                            PRDT_CONFINS_ALIQ_ENT, PRDT_ICMS_ORIGEM, PRDT_ICMS_CSOSN, PRDT_ICMS_ALIQ_CRED,   ');
    Query.SQL.Add('                                            PRDT_ICMS_MVA, PRDT_TRIBUTACAO_ECF, PRDT_ICMS_MOD_BC, PRDT_ICMS_ST_MOD_BC, PRDT_ICMS_RED_BC, PRDT_ICMS_ST_RED_BC, PRDT_ICMS_ST_ALIQ)');
    Query.SQL.Add('  values (:PRDT_EMPRESA, :PRDT_PRODUTO, :PRDT_TIPO_PRODUTO, :PRDT_ICMS_CST, :PRDT_ICMS_ALIQ, :PRDT_IPI_CST,                  ');
    Query.SQL.Add('          :PRDT_IPI_ALIQ, :PRDT_PIS_CST_SAI, :PRDT_PIS_NAT, :PRDT_PIS_ALIQ_SAI, :PRDT_PIS_CST_ENT, :PRDT_PIS_ALIQ_ENT,       ');
    Query.SQL.Add('          :PRDT_CONFINS_CST_SAI, :PRDT_CONFINS_NAT, :PRDT_CONFINS_ALIQ_SAI, :PRDT_CONFINS_CST_ENT, :PRDT_CONFINS_ALIQ_ENT,   ');
    Query.SQL.Add('          :PRDT_ICMS_ORIGEM, :PRDT_ICMS_CSOSN, :PRDT_ICMS_ALIQ_CRED, :PRDT_ICMS_MVA, :PRDT_TRIBUTACAO_ECF, :PRDT_ICMS_MOD_BC, :PRDT_ICMS_ST_MOD_BC, :PRDT_ICMS_RED_BC, :PRDT_ICMS_ST_RED_BC, :PRDT_ICMS_ST_ALIQ)');
    Query.SQL.Add('  matching (PRDT_EMPRESA, PRDT_PRODUTO)                                                                                      ');



    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_PRODUTO.AsString = 'S') then
        UClassExportarCadastro.ExportarCadastro(Query, DMProduto.fdqryTB_PRODUTO_TRIBUTO, 'PRDT_EMPRESA', DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExportarProdVeiculoEmpresasHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update or insert into TB_PRODUTO_VEIC (PRDV_EMPRESA, PRDV_PRODUTO, PRDV_TIPO_VEICULO, PRDV_ESPECIE_VEICULO,          ');
    Query.SQL.Add('                                        PRDV_MARCA_MODELO, PRDV_TIPO_COMBUSTIVEL, PRDV_POTENCIA, PRDV_CILINDRADAS,    ');
    Query.SQL.Add('                                        PRDV_CMT, PRDV_LOTACAO, PRDV_DIST_ENTRE_EIXOS)                                ');
    Query.SQL.Add(' values (:PRDV_EMPRESA, :PRDV_PRODUTO, :PRDV_TIPO_VEICULO, :PRDV_ESPECIE_VEICULO, :PRDV_MARCA_MODELO,                 ');
    Query.SQL.Add('         :PRDV_TIPO_COMBUSTIVEL, :PRDV_POTENCIA, :PRDV_CILINDRADAS, :PRDV_CMT, :PRDV_LOTACAO, :PRDV_DIST_ENTRE_EIXOS) ');
    Query.SQL.Add(' matching (PRDV_EMPRESA, PRDV_PRODUTO)                                                                                ');


    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_PRODUTO.AsString = 'S') then
        UClassExportarCadastro.ExportarCadastro(Query, DMProduto.fdqryTB_PRODUTO_VEIC, 'PRDV_EMPRESA', DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExportarProdUnidadeEmpresasHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update or insert into TB_PRODUTO_UNIDADE (PRDU_EMPRESA, PRDU_PRODUTO, PRDU_SEQUENCIA, PRDU_UNIDADE,                        ');
    Query.SQL.Add('                                           PRDU_FATOR_CONVERSAO, PRDU_QUANTIDADE, PRDU_PRECO_VENDA)                         ');
    Query.SQL.Add(' values (:PRDU_EMPRESA, :PRDU_PRODUTO, :PRDU_SEQUENCIA, :PRDU_UNIDADE, :PRDU_FATOR_CONVERSAO, :PRDU_QUANTIDADE,             ');
    Query.SQL.Add('         :PRDU_PRECO_VENDA)                                                                                                 ');
    Query.SQL.Add(' matching (PRDU_EMPRESA, PRDU_PRODUTO, PRDU_SEQUENCIA)                                                                      ');

    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_PRODUTO.AsString = 'S') then
        UClassExportarCadastro.ExportarCadastro(Query, DMProduto.fdqryTB_PRODUTO_UNIDADE, 'PRDU_EMPRESA', DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExportarProdGradeEmpresasHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update or insert into TB_PRODUTO_GRADE (PRDG_EMPRESA, PRDG_PRODUTO, PRDG_GRADE, PRDG_REFERENCIA)    ');
    Query.SQL.Add('                                values (:PRDG_EMPRESA, :PRDG_PRODUTO, :PRDG_GRADE, :PRDG_REFERENCIA) ');
    Query.SQL.Add(' matching (PRDG_EMPRESA, PRDG_PRODUTO, PRDG_GRADE)                                                   ');

    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_PRODUTO.AsString = 'S') then
        UClassExportarCadastro.ExportarCadastro(Query, DMProduto.fdqryTB_PRODUTO_GRADE, 'PRDG_EMPRESA', DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExportarCodigoBarrasEmpresasHeranca(pProduto, pSequencia: Integer; pCodBarras, pPrincipal: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update or insert into TB_PROD_CODIGO_BARRAS (PRDC_EMPRESA, PRDC_PRODUTO, PRDC_COD_BARRAS, PRDC_SEQUENCIA, PRDC_PRINCIPAL)      ');
    Query.SQL.Add('                                      values (:PRDC_EMPRESA, :PRDC_PRODUTO, :PRDC_COD_BARRAS, :PRDC_SEQUENCIA, :PRDC_PRINCIPAL) ');
    Query.SQL.Add(' matching (PRDC_EMPRESA, PRDC_PRODUTO, PRDC_COD_BARRAS)                                                                         ');
    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_PRODUTO.AsString = 'S') then
      begin
        Query.ParamByName('PRDC_EMPRESA').AsInteger    := DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger;
        Query.ParamByName('PRDC_PRODUTO').AsInteger    := pProduto;
        Query.ParamByName('PRDC_COD_BARRAS').AsString  := pCodBarras;
        Query.ParamByName('PRDC_SEQUENCIA').AsInteger  := pSequencia;
        Query.ParamByName('PRDC_PRINCIPAL').AsString   := pPrincipal;
        Query.ExecSQL;
      end;
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirProdutoEmpresaHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_PRODUTO         ');
    Query.SQL.Add(' where (PRD_EMPRESA = :empresa) and   ');
    Query.SQL.Add('       (PRD_ID = :codigo)             ');

    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_PRODUTO.AsString = 'S') then
      begin

        UClassExportarCadastro.ExcluirCadastro(Query, DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger, DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
      end;
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
    UClassEmpresa.FecharQueryEmpresaHeranca();
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirProdTributoEmpresaHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_PRODUTO_TRIBUTO         ');
    Query.SQL.Add(' where (PRDT_EMPRESA = :empresa) and   ');
    Query.SQL.Add('       (PRDT_PRODUTO = :codigo)             ');

    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_PRODUTO.AsString = 'S') then
        UClassExportarCadastro.ExcluirCadastro(Query, DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger, DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
    UClassEmpresa.FecharQueryEmpresaHeranca();
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirProdVeiculoEmpresaHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_PRODUTO_VEIC         ');
    Query.SQL.Add(' where (PRDV_EMPRESA = :empresa) and   ');
    Query.SQL.Add('       (PRDV_PRODUTO = :codigo)             ');

    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_PRODUTO.AsString = 'S') then
        UClassExportarCadastro.ExcluirCadastro(Query, DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger, DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
    UClassEmpresa.FecharQueryEmpresaHeranca();
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirProdUnidadeEmpresaHeranca(pProduto, pSequencia: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_PRODUTO_UNIDADE         ');
    Query.SQL.Add(' where (PRDU_EMPRESA = :empresa) and    ');
    Query.SQL.Add('       (PRDU_PRODUTO = :produto) and    ');
    Query.SQL.Add('       (PRDU_SEQUENCIA = :sequencia)    ');

    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_PRODUTO.AsString = 'S') then
      begin
        Query.ParamByName('empresa').AsInteger   :=  DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger;
        Query.ParamByName('produto').AsInteger   :=  pProduto;
        Query.ParamByName('sequencia').AsInteger :=  pSequencia;
        Query.ExecSQL;
      end;
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
    UClassEmpresa.FecharQueryEmpresaHeranca();
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirProdGradeEmpresaHeranca(pProduto, pGrade: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_PRODUTO_GRADE        ');
    Query.SQL.Add(' where (PRDG_EMPRESA = :empresa) and    ');
    Query.SQL.Add('       (PRDG_PRODUTO = :produto) and    ');
    Query.SQL.Add('       (PRDG_GRADE   = :grade)    ');

    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_PRODUTO.AsString = 'S') then
      begin
        Query.ParamByName('empresa').AsInteger   :=  DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger;
        Query.ParamByName('produto').AsInteger   :=  pProduto;
        Query.ParamByName('grade').AsInteger     :=  pGrade;
        Query.ExecSQL;
      end;
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
    UClassEmpresa.FecharQueryEmpresaHeranca();
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirCodigoBarrasEmpresasHeranca(pProduto: Integer; pCodBarras: string = '');
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_PROD_CODIGO_BARRAS      ');
    Query.SQL.Add(' where (PRDC_EMPRESA = :empresa)        ');
    Query.SQL.Add('       and (PRDC_PRODUTO = :produto)    ');
    if (pCodBarras <> '') then
      Query.SQL.Add('       and (PRDC_COD_BARRAS = :codigo)  ');

    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_PRODUTO.AsString = 'S') then
      begin
        Query.ParamByName('empresa').AsInteger := DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger;
        Query.ParamByName('produto').AsInteger := pProduto;
        if (pCodBarras <> '') then
          Query.ParamByName('codigo').AsString   := pCodBarras;
        Query.ExecSQL;
      end;
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
    UClassEmpresa.FecharQueryEmpresaHeranca();
  finally
    FreeAndNil(Query);
  end;
end;

// Procedure que inclui ou atuliza a ligação entre os produtos no sistema
// e os produtos dos emitentes do XML
procedure AtualizarTabelaProdXMLImportado(pCNPJ_Emitente, pProduto_Emitente: String; pProduto: Integer; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update or insert into TB_PROD_XML_IMPORTADO (PXI_EMPRESA,                                 ');
    Query.SQL.Add('                                             PXI_EMITENTE,                                ');
    Query.SQL.Add('                                             PXI_COD_PROD_EMIT,                            ');
    Query.SQL.Add('                                             PXI_PRODUTO)                                 ');
    Query.SQL.Add('                                    values (:PXI_EMPRESA,                                 ');
    Query.SQL.Add('                                            :PXI_EMITENTE,                                ');
    Query.SQL.Add('                                            :PXI_COD_PROD_EMIT,                            ');
    Query.SQL.Add('                                            :PXI_PRODUTO)                                 ');
    Query.SQL.Add('                                   matching (PXI_EMPRESA, PXI_EMITENTE, PXI_COD_PROD_EMIT) ');
    Query.ParamByName('PXI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('PXI_EMITENTE').AsString := pCNPJ_Emitente;
    Query.ParamByName('PXI_COD_PROD_EMIT').AsString := pProduto_Emitente;
    Query.ParamByName('PXI_PRODUTO').AsInteger := pProduto;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarProdutoEquivalente(pEmitente, pCodProdEmitente: String; pTransacao: TFDTransaction): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                              ');
    Query.SQL.Add('    coalesce(tb_prod_xml_importado.pxi_produto, 0) as pxi_produto   ');
    Query.SQL.Add('from tb_prod_xml_importado                                          ');
    Query.SQL.Add('   left outer join tb_produto on (tb_prod_xml_importado.pxi_empresa = tb_produto.prd_empresa) and (tb_prod_xml_importado.pxi_produto = tb_produto.prd_id) ');
    Query.SQL.Add('where                                                               ');
    Query.SQL.Add('      (tb_prod_xml_importado.pxi_empresa = :pxi_empresa)            ');
    Query.SQL.Add('   and                                                              ');
    Query.SQL.Add('      (tb_prod_xml_importado.pxi_emitente = :pxi_emitente)          ');
    Query.SQL.Add('   and                                                              ');
    Query.SQL.Add('      (tb_prod_xml_importado.pxi_cod_prod_emit = :pxi_cod_prod_emit)');
    Query.SQL.Add('   and                                                              ');
    Query.SQL.Add('      (tb_produto.prd_status <> ''I'')                              ');
    Query.ParamByName('pxi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pxi_emitente').AsString := pEmitente;
    Query.ParamByName('pxi_cod_prod_emit').AsString := pCodProdEmitente;
    Query.Open();
    Result := Query.FieldByName('pxi_produto').AsInteger;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarProdutoMesmaDescricao(pEmpresa: Integer; pDescricao: string; pTransacao: TFDTransaction): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                              ');
    Query.SQL.Add('    coalesce(tb_produto.prd_id, 0) as prd_id                        ');
    Query.SQL.Add('from tb_produto                                                     ');
    Query.SQL.Add('where                                                               ');
    Query.SQL.Add('      (tb_produto.prd_empresa = :prd_empresa)                       ');
    Query.SQL.Add('   and                                                              ');
    Query.SQL.Add('      (tb_produto.prd_descricao = :prd_descricao)                   ');
    Query.SQL.Add('   and                                                              ');
    Query.SQL.Add('      (tb_produto.prd_status <> ''I'')                              ');
    Query.ParamByName('prd_empresa').AsInteger := pEmpresa;
    Query.ParamByName('prd_descricao').AsString := pDescricao;
    Query.Open();
    Result := Query.FieldByName('prd_id').AsInteger;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarDadosProdutoFrenteFiscal(pProdutoId: Integer): TProduto;
var
  Query: TFDQuery;
  vProduto: TProduto;
begin
  vProduto := TProduto.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                            ');
    Query.SQL.Add('    tb_produto.prd_empresa,                                       ');
    Query.SQL.Add('    tb_produto.prd_id,                                            ');
    Query.SQL.Add('    (select first 1 tb_prod_codigo_barras.prdc_cod_barras from tb_prod_codigo_barras   ');
    Query.SQL.Add('            where (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)                  ');
    Query.SQL.Add('               and (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)            ');
    Query.SQL.Add('               and (tb_prod_codigo_barras.prdc_principal =  ''S'')) as prd_cod_barras, ');
    Query.SQL.Add('    tb_produto.prd_descricao,                                     ');
    Query.SQL.Add('    tb_produto.prd_un_venda,                                      ');
    Query.SQL.Add('    tb_produto.prd_preco_venda,                                   ');
    Query.SQL.Add('    tb_produto.prd_status,                                        ');
    Query.SQL.Add('    tb_produto.prd_foto,                                          ');
    Query.SQL.Add('    tb_produto.prd_ncm,                                           ');
    Query.SQL.Add('    tb_produto.prd_tipo_produto,                                  ');
    Query.SQL.Add('    tb_produto.prd_dt_ini_prom,                                   ');
    Query.SQL.Add('    tb_produto.prd_dt_fim_prom,                                   ');
    Query.SQL.Add('    tb_produto.prd_valor_prom,                                    ');
    Query.SQL.Add('    tb_produto.prd_aplica_desconto,                               ');
    Query.SQL.Add('    tb_produto.prd_calcula_comissao,                                 ');
    Query.SQL.Add('    coalesce(tb_produto.prd_comissao_perc, 0) as prd_comissao_perc,  ');
    Query.SQL.Add('    tb_produto.prd_controla_estoque,                              ');
    Query.SQL.Add('    (select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, current_date)) as Estoque_produto ');
    Query.SQL.Add('from tb_produto                                                   ');
    Query.SQL.Add('where                                                             ');
    Query.SQL.Add('      (tb_produto.prd_empresa = :prd_empresa)                     ');
    Query.SQL.Add('   and (tb_produto.prd_id = :prd_id) ');
    Query.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prd_id').AsInteger := pProdutoId;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vProduto.PrdID              := Query.FieldByName('prd_id').AsInteger;
      vProduto.PrdDescricao       := Query.FieldByName('prd_descricao').AsString;
      vProduto.PrdUNVenda         := Query.FieldByName('prd_un_venda').AsString;
      vProduto.PrdPrecoVenda      := Query.FieldByName('prd_preco_venda').AsCurrency;
      vProduto.PrdStatus          := Query.FieldByName('prd_status').AsString;
      vProduto.PrdFoto            := Query.FieldByName('prd_foto').AsString;
      vProduto.PrdNCM             := Query.FieldByName('prd_ncm').AsString;
      vProduto.PrdTipoProduto     := Query.FieldByName('prd_tipo_produto').AsString;
      vProduto.PrdDtIniProm       := Query.FieldByName('prd_dt_ini_prom').AsCurrency;
      vProduto.PrdDtFimProm       := Query.FieldByName('prd_dt_fim_prom').AsCurrency;
      vProduto.PrdValorProm       := Query.FieldByName('prd_valor_prom').AsCurrency;
      vProduto.PrdEstoque         := Query.FieldByName('estoque_produto').AsCurrency;
      vProduto.PrdAplicaDesconto     :=   Query.FieldByName('prd_aplica_desconto').AsString;
      vProduto.PrdCalculaComissao    :=   Query.FieldByName('prd_calcula_comissao').AsString;
      vProduto.PrdPercentualComissao :=   Query.FieldByName('prd_comissao_perc').AsCurrency;
      vProduto.PrdControlaEstoque := Query.FieldByName('prd_controla_estoque').AsString;
      vProduto.PrdProdTributo     := UClassProduto.RetornarDadosProdutoTributoFrenteFiscal(Query.FieldByName('prd_id').AsInteger);
    end
    else
      vProduto.PrdID          := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vProduto;
end;

function RetornarValorUnitario(pProduto, pCliente, pTipoServico: Integer; pData: TDate; pQtde: Currency): Currency;
var
  vObjPrecoLicitacao: TProdPrecoLicitacao;
  vObjProdTabelaServico: TProdTabelaServico;
  vValorPromQtde, vValorPromData: Currency;
  vObjProduto: TProduto;
begin
  // 1º - Verifica se cliente possui preço exclusivo para aquele produto / serviço
  // 2° - Verifica se produto possui preço para tipo do serviço informado
  // 3° - Verifica promoção por quantidade
  // 4° - Verifica Promoção por data
  // 5º - Se não encontrar nenhuma das opções acima retorna valor do cadastro.

  // 1º - Verifica se cliente possui preço exclusivo para aquele produto / serviço
  vObjPrecoLicitacao := UClassCliente.RetornarDadosProdPrecoLicitacao(pCliente, pProduto, pTipoServico, pData);
  try
    // Existe preço excluisivo do produto para o cliente
    if (vObjPrecoLicitacao.PrplId > 0) then
    begin
      Result := vObjPrecoLicitacao.PrplPrecoVenda;
      Exit;
    end;
  finally
    FreeAndNil(vObjPrecoLicitacao);
  end;

  if (pTipoServico > 0) then
  begin
    vObjProdTabelaServico := UClassProduto.RetornaDadosTabelaServico(pProduto, pTipoServico);
    try
      // Existe preço excluisivo do produto para o cliente
    if (vObjProdTabelaServico.PtsId > 0) then
    begin
      Result := vObjProdTabelaServico.PtsValor;
      Exit;
    end;
    finally
      FreeAndNil(vObjProdTabelaServico);
    end;
  end;

  // 2° - Verifica promoção por quantidade
  if (pQtde > 0) then
  begin
    vValorPromQtde := UClassProduto.RetornarPromocaoQtde(pProduto, pQtde);
    if (vValorPromQtde > 0) then
    begin
      Result := vValorPromQtde;
      Exit;
    end;
  end;

  vObjProduto := UClassProduto.RetornarDadosProdutoCompraVenda(pProduto);
  try
    // 3° - Verifica Promoção por data
    if (vObjProduto.PrdDtIniProm <= getDate) and (getDate <= vObjProduto.PrdDtFimProm) then
    begin
      Result := vObjProduto.PrdValorProm;
      Exit;
    end;

    // 4º - Se não encontrar nenhuma das opções acima retorna valor do cadastro.
    Result := vObjProduto.PrdPrecoVenda;
  finally
    FreeAndNil(vObjProduto);
  end;
end;

procedure AbrirQueryAlterarVarios(pStatus, pGrupo, pSubGrupo, pMarca, pTipoProd, pNCM :string; pDataUltimoMov: TDate);
var
  vSqlPadrao: string;
begin
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.Close;
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Clear;
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add(' select                                                                                ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto.prd_empresa,                                                           ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto.prd_id,                                                                ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto.prd_status,                                                            ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto.prd_selecionado,                                                       ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     (select first 1 tb_prod_codigo_barras.prdc_cod_barras from tb_prod_codigo_barras  ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('         where (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)                     ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('            and (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)               ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('            and (tb_prod_codigo_barras.prdc_principal =  ''S'')                        ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('      ) as prd_cod_barras,                                                             ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto.prd_descricao,                                                         ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto.prd_grupo,                                                             ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto.prd_subgrupo,                                                          ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto.prd_marca,                                                             ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto.prd_un_compra,                                                         ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto.prd_preco_custo,                                                       ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto.prd_un_venda,                                                          ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto.prd_lucro,                                                             ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto.prd_preco_venda,                                                       ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto.prd_foto,                                                              ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto.prd_ncm,                                                               ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto.prd_ligacao,                                                           ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto.prd_peso_liquido,                                                      ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto.prd_peso_bruto,                                                        ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto.prd_controla_estoque,                                                  ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto.prd_estoque_minimo,                                                    ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto.prd_tipo_produto,                                                      ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_prod_grupo.pgru_descricao,                                                     ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_prod_marca.pmar_descricao,                                                     ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto_tributo.prdt_cest,                                                     ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto_tributo.prdt_icms_cst,                                                 ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto_tributo.prdt_icms_csosn,                                               ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto_tributo.prdt_icms_aliq,                                                ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto_tributo.prdt_grupo_trib,                                               ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto_tributo.prdt_tipo_produto,                                             ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto_tributo.prdt_tributacao_ecf,                                           ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_prod_ligacao.plig_descricao                                                    ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('  from tb_produto                                                                      ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('    left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_prod_grupo.pgru_id) and (tb_produto.prd_empresa = tb_prod_grupo.pgru_empresa) ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('    left outer join tb_prod_marca on (tb_produto.prd_marca = tb_prod_marca.pmar_id) and (tb_produto.prd_empresa = tb_prod_marca.pmar_empresa) ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('    left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto) ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('    left outer join tb_prod_ligacao on (tb_produto.prd_empresa = tb_prod_ligacao.plig_empresa) and (tb_produto.prd_ligacao = tb_prod_ligacao.plig_id) ');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add(' where (tb_produto.prd_empresa = :prd_empresa)                                                                                              ');

  if (pStatus <> EmptyStr) then
    DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add(' and (tb_produto.prd_status = ' + QuotedStr(pStatus) + ')');

  if (pGrupo <> EmptyStr) then
    DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add(' and (tb_produto.prd_grupo = ' + pGrupo + ')' );

  if (pMarca <> EmptyStr) then
    DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add(' and (tb_produto.prd_marca = ' + pMarca + ')' );

  if (pTipoProd <> EmptyStr) then
    DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add(' and (tb_produto.prd_tipo_produto = ' + QuotedStr(pTipoProd) + ')' );

  if (pNCM <> EmptyStr) then
    DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add(' and (tb_produto.prd_ncm = ' + QuotedStr(pNCM) + ')' );

  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add(' order by tb_produto.prd_descricao');
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.Open();
end;

procedure AlterarSelecaoProdutos(pValor: string);
var
  registro: TBookmark;
begin
  if not(DMProduto.fdqryLISTA_PRODUTO_ALTERAR.Active) then
    Exit;
  registro := DMProduto.fdqryLISTA_PRODUTO_ALTERAR.GetBookmark;
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.DisableControls;
  try
    DMProduto.fdqryLISTA_PRODUTO_ALTERAR.First;
    while not(DMProduto.fdqryLISTA_PRODUTO_ALTERAR.Eof) do
    begin
      if (DMProduto.fdqryLISTA_PRODUTO_ALTERARPRD_SELECIONADO.AsString <> pValor) then
      begin
        DMProduto.fdqryLISTA_PRODUTO_ALTERAR.Edit;
        DMProduto.fdqryLISTA_PRODUTO_ALTERARPRD_SELECIONADO.AsString := pValor;
      end;
      DMProduto.fdqryLISTA_PRODUTO_ALTERAR.Next;
    end;
  finally
    if (registro <> nil) and (DMProduto.fdqryLISTA_PRODUTO_ALTERAR.RecordCount > 0) then
    begin
      DMProduto.fdqryLISTA_PRODUTO_ALTERAR.GotoBookmark(registro);
      DMProduto.fdqryLISTA_PRODUTO_ALTERAR.FreeBookmark(registro);
    end;
    DMProduto.fdqryLISTA_PRODUTO_ALTERAR.Refresh;
    DMProduto.fdqryLISTA_PRODUTO_ALTERAR.EnableControls;
  end;
end;

function AlterarProdutosSelecionados(): Integer;
var
  registro: TBookmark;
  vParametro: TParametro;
  vHint: THintWindow;
  vNumeroAlterados: Integer;
  procedure PreencherCamposAlterados();
  begin
    // Status
    if (DMProduto.fdmtbPRODUTO_ALTERARPRD_STATUS.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTOPRD_STATUS.AsString := DMProduto.fdmtbPRODUTO_ALTERARPRD_STATUS.AsString;
    // Grupo
    if (DMProduto.fdmtbPRODUTO_ALTERARPRD_GRUPO.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTOPRD_GRUPO.AsInteger := DMProduto.fdmtbPRODUTO_ALTERARPRD_GRUPO.AsInteger;
    // Sub Grupo
    if (DMProduto.fdmtbPRODUTO_ALTERARPRD_SUB_GRUPO.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTOPRD_SUBGRUPO.AsInteger := DMProduto.fdmtbPRODUTO_ALTERARPRD_SUB_GRUPO.AsInteger;
    // Marca
    if (DMProduto.fdmtbPRODUTO_ALTERARPRD_MARCA.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTOPRD_MARCA.AsInteger := DMProduto.fdmtbPRODUTO_ALTERARPRD_MARCA.AsInteger;
    // NCM
    if (DMProduto.fdmtbPRODUTO_ALTERARPRD_NCM.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTOPRD_NCM.AsString := DMProduto.fdmtbPRODUTO_ALTERARPRD_NCM.AsString;
    // TIPO PRODUTO
    if (DMProduto.fdmtbPRODUTO_ALTERARPRDT_TIPO_PRODUTO.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_TIPO_PRODUTO.AsString := DMProduto.fdmtbPRODUTO_ALTERARPRDT_TIPO_PRODUTO.AsString;
    // GRUPO TRIBUCAO
    if (DMProduto.fdmtbPRODUTO_ALTERARPRDT_GRUPO_TRIB.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_GRUPO_TRIB.AsInteger := DMProduto.fdmtbPRODUTO_ALTERARPRDT_GRUPO_TRIB.AsInteger;
    // ORIGEM
    if (DMProduto.fdmtbPRODUTO_ALTERARPRDT_ICMS_ORIGEM.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ORIGEM.AsString := DMProduto.fdmtbPRODUTO_ALTERARPRDT_ICMS_ORIGEM.AsString;
    // CSOSN
    if (DMProduto.fdmtbPRODUTO_ALTERARPRDT_ICMS_CSOSN.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString := DMProduto.fdmtbPRODUTO_ALTERARPRDT_ICMS_CSOSN.AsString;
    // Aliq Cred.
    if (DMProduto.fdmtbPRODUTO_ALTERARPRDT_ICMS_ALIQ_CRED.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ALIQ_CRED.AsCurrency := DMProduto.fdmtbPRODUTO_ALTERARPRDT_ICMS_ALIQ_CRED.AsCurrency;
    // CST
    if (DMProduto.fdmtbPRODUTO_ALTERARPRDT_ICMS_CST.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsString := DMProduto.fdmtbPRODUTO_ALTERARPRDT_ICMS_CST.AsString;
    // CEST.
    if (DMProduto.fdmtbPRODUTO_ALTERARPRDT_CEST.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST.AsString := DMProduto.fdmtbPRODUTO_ALTERARPRDT_CEST.AsString;
    // CEST NCM
    if (DMProduto.fdmtbPRODUTO_ALTERARPRDT_CEST_NCM.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST_NCM.AsString := DMProduto.fdmtbPRODUTO_ALTERARPRDT_CEST_NCM.AsString;
    // Aliq ICMS
    if (DMProduto.fdmtbPRODUTO_ALTERARPRDT_ICMS_ALIQ.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ALIQ.AsCurrency := DMProduto.fdmtbPRODUTO_ALTERARPRDT_ICMS_ALIQ.AsCurrency;
    // Aliq ICMS Red BC
    if (DMProduto.fdmtbPRODUTO_ALTERARPRDT_ICMS_RED_BC.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_RED_BC.AsCurrency := DMProduto.fdmtbPRODUTO_ALTERARPRDT_ICMS_RED_BC.AsCurrency;
    // Aliq ICMS ST
    if (DMProduto.fdmtbPRODUTO_ALTERARPRDT_ICMS_ST_ALIQ.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ST_ALIQ.AsCurrency := DMProduto.fdmtbPRODUTO_ALTERARPRDT_ICMS_ST_ALIQ.AsCurrency;
    // Aliq ICMS MVA
    if (DMProduto.fdmtbPRODUTO_ALTERARPRDT_ICMS_MVA.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_MVA.AsCurrency := DMProduto.fdmtbPRODUTO_ALTERARPRDT_ICMS_MVA.AsCurrency;
    // Aliq ICMS ST Red BC
    if (DMProduto.fdmtbPRODUTO_ALTERARPRDT_ICMS_ST_RED_BC.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ST_RED_BC.AsCurrency := DMProduto.fdmtbPRODUTO_ALTERARPRDT_ICMS_ST_RED_BC.AsCurrency;
    // Tributação ECF
    if (DMProduto.fdmtbPRODUTO_ALTERARPRDT_TRIBUTACAO_ECF.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_TRIBUTACAO_ECF.AsString := DMProduto.fdmtbPRODUTO_ALTERARPRDT_TRIBUTACAO_ECF.AsString;
    // IPI CST
    if (DMProduto.fdmtbPRODUTO_ALTERARPRDT_IPI_CST.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_CST.AsString := DMProduto.fdmtbPRODUTO_ALTERARPRDT_IPI_CST.AsString;
    // IPI Aliq
    if (DMProduto.fdmtbPRODUTO_ALTERARPRDT_IPI_ALIQ.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_ALIQ.AsCurrency := DMProduto.fdmtbPRODUTO_ALTERARPRDT_IPI_ALIQ.AsCurrency;
    // PIS CST SAIDA
    if (DMProduto.fdmtbPRODUTO_ALTERARPRDT_PIS_CST_SAI.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_CST_SAI.AsString := DMProduto.fdmtbPRODUTO_ALTERARPRDT_PIS_CST_SAI.AsString;
    // PIS ALIQ SAIDA
    if (DMProduto.fdmtbPRODUTO_ALTERARPRDT_PIS_ALIQ_SAI.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_ALIQ_SAI.AsCurrency := DMProduto.fdmtbPRODUTO_ALTERARPRDT_PIS_ALIQ_SAI.AsCurrency;
    // PIS CST ENTRADA
    if (DMProduto.fdmtbPRODUTO_ALTERARPRDT_PIS_CST_ENT.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_CST_ENT.AsString := DMProduto.fdmtbPRODUTO_ALTERARPRDT_PIS_CST_ENT.AsString;
    // PIS ALIQ ENTRADA
    if (DMProduto.fdmtbPRODUTO_ALTERARPRDT_PIS_ALIQ_ENT.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_ALIQ_ENT.AsCurrency := DMProduto.fdmtbPRODUTO_ALTERARPRDT_PIS_ALIQ_ENT.AsCurrency;
    // PIS NAT
    if (DMProduto.fdmtbPRODUTO_ALTERARPRDT_PIS_NAT.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_NAT.AsString := DMProduto.fdmtbPRODUTO_ALTERARPRDT_PIS_NAT.AsString;
    // COFINS CST SAIDA
    if (DMProduto.fdmtbPRODUTO_ALTERARPRDT_CONFINS_CST_SAI.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_CST_SAI.AsString := DMProduto.fdmtbPRODUTO_ALTERARPRDT_CONFINS_CST_SAI.AsString;
    // COFINS ALIQ SAIDA
    if (DMProduto.fdmtbPRODUTO_ALTERARPRDT_CONFINS_ALIQ_SAI.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_ALIQ_SAI.AsCurrency := DMProduto.fdmtbPRODUTO_ALTERARPRDT_CONFINS_ALIQ_SAI.AsCurrency;
    // COFINS CST ENTRADA
    if (DMProduto.fdmtbPRODUTO_ALTERARPRDT_CONFINS_CST_ENT.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_CST_ENT.AsString := DMProduto.fdmtbPRODUTO_ALTERARPRDT_CONFINS_CST_ENT.AsString;
    // COFINS ALIQ ENTRADA
    if (DMProduto.fdmtbPRODUTO_ALTERARPRDT_CONFINS_ALIQ_ENT.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_ALIQ_ENT.AsCurrency := DMProduto.fdmtbPRODUTO_ALTERARPRDT_CONFINS_ALIQ_ENT.AsCurrency;
    // COFINS NAT
    if (DMProduto.fdmtbPRODUTO_ALTERARPRDT_CONFINS_NAT.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_NAT.AsString := DMProduto.fdmtbPRODUTO_ALTERARPRDT_CONFINS_NAT.AsString;

    if (DMProduto.fdmtbPRODUTO_ALTERARPRD_PRECO_VALOR.AsCurrency > 0) then
    begin
      // Aumentar
      if (DMProduto.fdmtbPRODUTO_ALTERARPRD_PRECO_ACAO.AsString = 'A') then
      begin
        DMProduto.fdqryTB_PRODUTOPRD_PRECO_VENDA.AsCurrency := (DMProduto.fdqryTB_PRODUTOPRD_PRECO_VENDA.AsCurrency
                                                              + (DMProduto.fdqryTB_PRODUTOPRD_PRECO_VENDA.AsCurrency
                                                              * DMProduto.fdmtbPRODUTO_ALTERARPRD_PRECO_VALOR.AsCurrency / 100));
      end
      else
      if (DMProduto.fdmtbPRODUTO_ALTERARPRD_PRECO_ACAO.AsString = 'D') then
      begin
        DMProduto.fdqryTB_PRODUTOPRD_PRECO_VENDA.AsCurrency := (DMProduto.fdqryTB_PRODUTOPRD_PRECO_VENDA.AsCurrency
                                                              - (DMProduto.fdqryTB_PRODUTOPRD_PRECO_VENDA.AsCurrency
                                                              * DMProduto.fdmtbPRODUTO_ALTERARPRD_PRECO_VALOR.AsCurrency / 100));
      end;
      UClassProduto.CalcularLucro;
    end;

  end;
begin
  if not(DMProduto.fdqryLISTA_PRODUTO_ALTERAR.Active) then
    Exit;
  registro := DMProduto.fdqryLISTA_PRODUTO_ALTERAR.GetBookmark;
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.DisableControls;
  try
    vNumeroAlterados := 0;
    DMProduto.fdqryLISTA_PRODUTO_ALTERAR.First;
    while not(DMProduto.fdqryLISTA_PRODUTO_ALTERAR.Eof) do
    begin
      if (DMProduto.fdqryLISTA_PRODUTO_ALTERARPRD_SELECIONADO.AsString = 'S') then
      begin
        vHint := TGlobal.GetInstance.MensagemAviso('Alterando Produto: ' + DMProduto.fdqryLISTA_PRODUTO_ALTERARPRD_ID.AsString + ' - ' + DMProduto.fdqryLISTA_PRODUTO_ALTERARPRD_DESCRICAO.AsString, 500);
        try
          vNumeroAlterados := vNumeroAlterados + 1;
          vParametro.pInteger01 := DMProduto.fdqryLISTA_PRODUTO_ALTERARPRD_ID.AsInteger;
          UClassProduto.IniciarCadastro('A', vParametro);
          try
            PreencherCamposAlterados;
            UClassProduto.FinalizarCadastro('CON', 'A');
            UClassProduto.AlteraPrecoLicitacao(DMProduto.fdmtbPRODUTO_ALTERARPRD_PRECO_ACAO.AsString, vParametro.pInteger01, DMProduto.fdmtbPRODUTO_ALTERARPRD_PRECO_VALOR.AsCurrency);
          except
            on E : Exception do
            begin
              UClassProduto.FinalizarCadastro('CAN', 'A');
              raise Exception.Create('Erro ao alterar Produto: ' + DMProduto.fdqryLISTA_PRODUTO_ALTERARPRD_ID.AsString + ' - ' + DMProduto.fdqryLISTA_PRODUTO_ALTERARPRD_DESCRICAO.AsString + sLineBreak + E.Message);
            end;
          end;
        finally
          FreeAndNil(vHint);
        end;
      end;
      DMProduto.fdqryLISTA_PRODUTO_ALTERAR.Next;
    end;
    Result := vNumeroAlterados;
  finally
    if (registro <> nil) and (DMProduto.fdqryLISTA_PRODUTO_ALTERAR.RecordCount > 0) then
    begin
      DMProduto.fdqryLISTA_PRODUTO_ALTERAR.GotoBookmark(registro);
      DMProduto.fdqryLISTA_PRODUTO_ALTERAR.FreeBookmark(registro);
    end;
    DMProduto.fdqryLISTA_PRODUTO_ALTERAR.Refresh;
    DMProduto.fdqryLISTA_PRODUTO_ALTERAR.EnableControls;
  end;
end;

function RetornarCustoMedio(pProduto: Integer; pDate: TDate = 0): Currency;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  if not(pDate > 0) then pDate := getDate;
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                    ');
    Query.SQL.Add('    coalesce((select coalesce (custo_medio, 0) from sp_produto_custo_medio (tb_produto.prd_empresa, tb_produto.prd_id, :data)), 0) as custo_medio ');
    Query.SQL.Add('from tb_produto                                                      ');
    Query.SQL.Add('where                                                                ');
    Query.SQL.Add('      (tb_produto.prd_empresa = :prd_empresa)                        ');
    Query.SQL.Add('   and (tb_produto.prd_id = :prd_id) ');
    Query.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prd_id').AsInteger := pProduto;
    Query.ParamByName('data').AsDate := pDate;
    Query.Open;
    Result := Query.FieldByName('custo_medio').AsCurrency;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;    
end;

procedure AlteraPrecoLicitacao(pTipo: string; pProduto: integer; pValor: Currency);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_prod_preco_licitacao                ');

    if (pTipo = 'A') then
      Query.SQL.Add('     set prpl_preco_venda = prpl_preco_venda + (prpl_preco_venda * (:pValor / 100))  ')
    else
      Query.SQL.Add('     set prpl_preco_venda = prpl_preco_venda - (prpl_preco_venda * (:pValor / 100))  ');

    Query.SQL.Add(' where                                         ');
    Query.SQL.Add('    (                                          ');
    Query.SQL.Add('       (prpl_empresa = :prpl_empresa)          ');
    Query.SQL.Add('     and                                       ');
    Query.SQL.Add('       (prpl_produto = :prpl_produto)          ');
    Query.SQL.Add('    )                                          ');
    Query.ParamByName('prpl_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prpl_produto').AsInteger := pProduto;
    Query.ParamByName('pValor').AsCurrency      := pValor;

    //raise Exception.Create(Query.SQL.Text);

    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarCustoMedioNF(pProduto: Integer; pDate: TDate = 0): Currency;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  if not(pDate > 0) then pDate := getDate;
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                    ');
    Query.SQL.Add('    coalesce((select coalesce (custo_medio, 0) from sp_produto_custo_medio_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data)), 0) as custo_medio ');
    Query.SQL.Add('from tb_produto                                                      ');
    Query.SQL.Add('where                                                                ');
    Query.SQL.Add('      (tb_produto.prd_empresa = :prd_empresa)                        ');
    Query.SQL.Add('   and (tb_produto.prd_id = :prd_id) ');
    Query.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prd_id').AsInteger := pProduto;
    Query.ParamByName('data').AsDate := pDate;
    Query.Open;
    Result := Query.FieldByName('custo_medio').AsCurrency;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure DesmarcarTodos(pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update tb_produto set                                     ');
    Query.SQL.Add('    tb_produto.prd_selecionado = ''N''                    ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('      (tb_produto.prd_empresa = :prd_empresa)             ');
    Query.SQL.Add('   and                                                    ');
    Query.SQL.Add('      (tb_produto.prd_selecionado <> ''N'')                    ');
    Query.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ExecSQL();
  finally
    FreeAndNil(Query);
  end;
end;

// Grade Identificação
procedure AbrirQueryListaGradeIdentificacao(pAbertura: TParametro);
begin
  DMProduto.fdqryLISTA_PROD_QTDE_GRADE.Close;
  DMProduto.fdqryLISTA_PROD_QTDE_GRADE.ParamByName('prdgi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryLISTA_PROD_QTDE_GRADE.ParamByName('prdgi_produto').AsInteger := pAbertura.pInteger01;
  DMProduto.fdqryLISTA_PROD_QTDE_GRADE.ParamByName('prdgi_grade').AsInteger := pAbertura.pInteger02;
  DMProduto.fdqryLISTA_PROD_QTDE_GRADE.Open();
end;

procedure FecharQueryListaGradeIdentificacao();
begin
  DMProduto.fdqryLISTA_PROD_QTDE_GRADE.Close;
end;

procedure AbrirQueryGradeIdentificacao(pAbertura: TParametro);
begin
  DMProduto.fdqryTB_PROD_QTDE_GRADE.Close;
  DMProduto.fdqryTB_PROD_QTDE_GRADE.ParamByName('prdgi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryTB_PROD_QTDE_GRADE.ParamByName('prdgi_produto').AsInteger := pAbertura.pInteger01;
  DMProduto.fdqryTB_PROD_QTDE_GRADE.ParamByName('prdgi_grade').AsInteger := pAbertura.pInteger02;
  DMProduto.fdqryTB_PROD_QTDE_GRADE.ParamByName('prdgi_sequencia').AsInteger := pAbertura.pInteger03;
  DMProduto.fdqryTB_PROD_QTDE_GRADE.Open();
end;

procedure IniciarCadastroGradeIdentificacao(Acao: String; pAbertura: TParametro);
begin
  DMProduto.fdqryTB_PROD_QTDE_GRADE.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryGradeIdentificacao(pAbertura);

    // 2 - Incluir o novo registro
    DMProduto.fdqryTB_PROD_QTDE_GRADE.Insert;

    // 3 - Preencher Chaves
    DMProduto.fdqryTB_PROD_QTDE_GRADEPRDGI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMProduto.fdqryTB_PROD_QTDE_GRADEPRDGI_PRODUTO.AsInteger := pAbertura.pInteger01;
    DMProduto.fdqryTB_PROD_QTDE_GRADEPRDGI_GRADE.AsInteger := pAbertura.pInteger02;
    DMProduto.fdqryTB_PROD_QTDE_GRADEPRDGI_QUANTIDADE.AsFloat := 1;
    DMProduto.fdqryTB_PROD_QTDE_GRADEPRDGI_SEQUENCIA.AsInteger := UClassProduto.SequencialProdutoGradeIdentificacao(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger,
                                                                                                                    DMProduto.fdqryLISTA_PRODUTO_GRADEPRDG_GRADE.AsInteger,
                                                                                                                    DMProduto.fdtrnsProduto);
    // Comitar Produto grade para gravar no banco
    if (DMProduto.fdqryTB_PROD_QTDE_GRADE.State in [dsEdit, dsInsert]) then
      DMProduto.fdqryTB_PROD_QTDE_GRADE.Post;

    if (DMProduto.fdtrnsProduto.Active) then
      DMProduto.fdtrnsProduto.CommitRetaining;
    // Colocar Query em edição
    DMProduto.fdqryTB_PROD_QTDE_GRADE.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryGradeIdentificacao(pAbertura);
  end;
end;

procedure FinalizarCadastroGradeIdentificacao(Botao, Acao: string);
var
  vUnidade: string;
begin
  vUnidade := 'Descrição: ' + DMProduto.fdqryTB_PROD_QTDE_GRADEPRDGI_DESCRICAO.AsString + ' Preço Venda: ' + DMProduto.fdqryTB_PROD_QTDE_GRADEPRDGI_PRECO_VENDA.AsString;
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') then
    begin
      if (DMProduto.fdqryTB_PROD_QTDE_GRADE.State in [dsInsert, dsEdit]) then
        DMProduto.fdqryTB_PROD_QTDE_GRADE.Post;
      // Exportar Empresasm que herdam
    end
    else
    if (Acao = 'E') then
    begin
      if (DMProduto.fdqryTB_PROD_QTDE_GRADE.Active) then
        DMProduto.fdqryTB_PROD_QTDE_GRADE.Delete;
    end;

    if (Acao <> 'V') then
    begin
      QryPromocaoNovo := DMProduto.fdqryTB_PROD_QTDE_GRADE;
      UClassAuditoria.AuditarQuery('TB_PRODUTO', 'PRODUTOS GRADE IDENTIFICAÇÃO', DMProduto.fdqryTB_PRODUTOPRD_ID.AsString, vUnidade, Acao, getNow, QryPromocaoAnt, QryPromocaoNovo, DMProduto.fdtrnsProduto, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMProduto.fdqryTB_PROD_QTDE_GRADE.State in [dsEdit, dsInsert]) then
      DMProduto.fdqryTB_PROD_QTDE_GRADE.Cancel;
  end;
  DMProduto.fdqryTB_PROD_QTDE_GRADE.Close;
end;

function SequencialProdutoGradeIdentificacao(pProduto, pGrade: integer; pTransacao: TFDTransaction): Integer;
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
    Query.SQL.Add('select coalesce(max(tb_produto_grade_identificacao.prdgi_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_produto_grade_identificacao                                                    ');
    Query.SQL.Add('where                                                                      ');
    Query.SQL.Add('  (tb_produto_grade_identificacao.prdgi_empresa = :prdgi_empresa) and                   ');
    Query.SQL.Add('  (tb_produto_grade_identificacao.prdgi_produto = :prdgi_produto) and                   ');
    Query.SQL.Add('  (tb_produto_grade_identificacao.prdgi_grade = :prdgi_grade)                           ');
    Query.ParamByName('prdgi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prdgi_produto').AsInteger := pProduto;
    Query.ParamByName('prdgi_grade').AsInteger := pGrade;
    Query.Open;
    proximo_id := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

procedure IncluirComplementos(pProduto: integer);
var
  Query: TFDQuery;
begin
  DMProduto.fdqryLISTA_PROD_COMPlEMENTO.First;
  while not(DMProduto.fdqryLISTA_PROD_COMPlEMENTO.Eof) do
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMProduto.fdtrnsProduto;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('  update or insert into TB_PROD_COMPLEMENTO (PCO_EMPRESA, PCO_PRODUTO, PCO_COMPLEMENTO) ');
      Query.SQL.Add('  values (:PCO_EMPRESA, :PCO_PRODUTO, :PCO_COMPLEMENTO)                                 ');
      Query.SQL.Add('  matching (PCO_EMPRESA, PCO_PRODUTO, PCO_COMPLEMENTO)                                  ');

      Query.ParamByName('PCO_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('PCO_PRODUTO').AsInteger := pProduto;
      Query.ParamByName('PCO_COMPLEMENTO').AsInteger := DMProduto.fdqryLISTA_PROD_COMPlEMENTOPCO_COMPLEMENTO.AsInteger;
      Query.ExecSQL;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;

    DMProduto.fdqryLISTA_PROD_COMPlEMENTO.next;
  end;
end;

procedure ExportarComplementosProdutosSel();
begin
  if not(DMProduto.fdqryLISTA_PRODUTO_ALTERAR.Active) then
    Exit;
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.DisableControls;
  try
    DMProduto.fdqryLISTA_PRODUTO_ALTERAR.First;
    while not(DMProduto.fdqryLISTA_PRODUTO_ALTERAR.Eof) do
    begin
      if (DMProduto.fdqryLISTA_PRODUTO_ALTERARPRD_SELECIONADO.AsString = 'S') then
      begin
        vHint := TGlobal.GetInstance.MensagemAviso('Incluindo Complementos Produto: ' + DMProduto.fdqryLISTA_PRODUTO_ALTERARPRD_ID.AsString + ' - ' + DMProduto.fdqryLISTA_PRODUTO_ALTERARPRD_DESCRICAO.AsString, 10);
        try
          UClassProduto.IncluirComplementos(DMProduto.fdqryLISTA_PRODUTO_ALTERARPRD_ID.AsInteger);
        finally
          FreeAndNil(vHint);
        end;
      end;
      DMProduto.fdqryLISTA_PRODUTO_ALTERAR.Next;
    end;
  finally
    DMProduto.fdqryLISTA_PRODUTO_ALTERAR.EnableControls;
  end;
end;

function VerificaCodigoCardapio(pCodigo: integer): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                              ');
    Query.SQL.Add('    tb_produto.prd_codigo_cardapio                  ');
    Query.SQL.Add('from tb_produto                                     ');
    Query.SQL.Add('where                                               ');
    Query.SQL.Add('   (tb_produto.prd_empresa = :prd_empresa)          ');
    Query.SQL.Add('   and (tb_produto.prd_codigo_cardapio = :prd_id)   ');
    Query.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prd_id').AsInteger      := pCodigo;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Result := Query.FieldByName('prd_codigo_cardapio').AsInteger;
    end
    else
      Result := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

end.

