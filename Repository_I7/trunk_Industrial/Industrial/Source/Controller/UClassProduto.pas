unit UClassProduto;

interface

uses UClassGlobal, UDMProduto, DB, FireDAC.Comp.Client, UDMBase, System.SysUtils,
  UClassProdGrupo, UClassProdMarca, UClassProdSubGrupo,
  UClassProdLigacao, UClassProdCor, Controls, DateUtils, UDMGrade, Vcl.Forms;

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
    FPrdtIpiEnq          : string;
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
    FPrdtCalculaFCI      : string;
    FPrdtDollarNet      : string;
    FPrdtCodigoFCI       : string;
    FPrdtConteudoImportacao : Currency;
    FPrdtFCPAliq         : Currency;
    FPrdtFCPSTAliq       : Currency;

    FPrdtICMSValorRet    : Currency;
    FPrdtSTBCRet         : Currency;
    FPrdtSTValorRet      : Currency;
    FPrdtFCPSTBCRet      : Currency;
    FPrdtFCPSTValorRet   : Currency;
    FPrdtFCPSTAliqRet    : Currency;

    FPrdtCodBenef        : string;
    FPrdtMotDeson        : integer;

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
    property PrdtIpiEnq          : string   read FPrdtIpiEnq                  write FPrdtIpiEnq;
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

    property PrdtCodigoFCI          : string   read FPrdtCodigoFCI            write FPrdtCodigoFCI;
    property PrdtCalculaFCI         : string   read FPrdtCalculaFCI           write FPrdtCalculaFCI;
    property PrdtDollarNet          : string   read FPrdtDollarNet            write FPrdtDollarNet;
    property PrdtConteudoImportacao : Currency read FPrdtConteudoImportacao   write FPrdtConteudoImportacao;
    property PrdtFCPAliq            : Currency read FPrdtFCPAliq              write FPrdtFCPAliq;
    property PrdtFCPSTAliq          : Currency read FPrdtFCPSTAliq            write FPrdtFCPSTAliq;

    property PrdtICMSValorRet    : Currency read FPrdtICMSValorRet       write FPrdtICMSValorRet   ;
    property PrdtSTBCRet         : Currency read FPrdtSTBCRet            write FPrdtSTBCRet        ;
    property PrdtSTValorRet      : Currency read FPrdtSTValorRet         write FPrdtSTValorRet     ;
    property PrdtFCPSTBCRet      : Currency read FPrdtFCPSTBCRet         write FPrdtFCPSTBCRet     ;
    property PrdtFCPSTValorRet   : Currency read FPrdtFCPSTValorRet      write FPrdtFCPSTValorRet  ;
    property PrdtFCPSTAliqRet    : Currency read FPrdtFCPSTAliqRet       write FPrdtFCPSTAliqRet   ;

    property PrdtCodBenef        : string   read FPrdtCodBenef                write FPrdtCodBenef;
    property PrdtMotDeson        : integer  read FPrdtMotDeson                write FPrdtMotDeson;
  End;

  TProdutoGrade = Class
  Protected
    FPrdgProduto         : integer;
    FPrdgGrade           : integer;
    FPrdgReferencia      : string;
    FPrdgDescGrade       : string;
    FPrdgPrecoVenda      : Currency;
  Published
    property PrdgProduto        : integer  read FPrdgProduto     write FPrdgProduto;
    property PrdgGrade          : integer  read FPrdgGrade       write FPrdgGrade;
    property PrdgReferencia     : string   read FPrdgReferencia  write FPrdgReferencia;
    property PrdgDescGrade      : string   read FPrdgDescGrade   write FPrdgDescGrade;
    property PrdgPrecoVenda     : currency   read FPrdgPrecoVenda   write FPrdgPrecoVenda;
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
    FPrdFatorVolume : string;
    FPrdVolume      : Integer;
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
    FPrdPlanoContas : Integer;
    FPrdUtilizarGrade: string;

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
    property PrdFatorVolume : string read FPrdFatorVolume  write FPrdFatorVolume;
    property PrdVolume      : Integer read FPrdVolume  write FPrdVolume;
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
    property PrdUtilizarGrade     : string read FPrdUtilizarGrade  write FPrdUtilizarGrade ;
    // Campos para auxiliar na Venda do produto
    property PrdFatorConv     : string read FPrdFatorConv  write FPrdFatorConv ;
    property PrdQtdeConversao : Currency read FPrdQtdeConversao  write FPrdQtdeConversao ;
    property PrdQtdeEstoque   : Currency read FPrdQtdeEstoque  write FPrdQtdeEstoque ;
    property PrdPlanoContas   : Integer read FPrdPlanoContas  write FPrdPlanoContas ;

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
    FPrdmFornecedor        : Integer;
    FPrdmLote              : String;
    FPrdmSTBC              : Currency;
    FPrdmSTValor           : Currency;
    FPrdmICMSValor         : Currency;
    FPrdmFCPSTBC           : Currency;
    FPrdmFCPSTValor        : Currency;
    FPrdmFCPSTAliq         : Currency;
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
    property PrdmFornecedor      :   Integer   read FPrdmFornecedor       write FPrdmFornecedor       ;
    property PrdmLote            :   String    read FPrdmLote             write FPrdmLote             ;
    property PrdmOrigemNumero    :   Integer   read FPrdmOrigemNumero     write FPrdmOrigemNumero     ;
    property PrdmOrigemItem      :   Integer   read FPrdmOrigemItem       write FPrdmOrigemItem       ;
    property PrdmOrigemMovimento :   string    read FPrdmOrigemMovimento  write FPrdmOrigemMovimento  ;
    property PrdmDtLancamento    :   TDateTime read FPrdmDtLancamento     write FPrdmDtLancamento     ;
    property PrdmUsuario         :   Integer   read FPrdmUsuario          write FPrdmUsuario          ;
    property PrdmProdCor         :   Integer   read FPrdmProdCor          write FPrdmProdCor          ;
    property PrdmProdGrade       :   Integer   read FPrdmProdGrade        write FPrdmProdGrade        ;
    property PrdmHistorico       :   string    read FPrdmHistorico        write FPrdmHistorico        ;
    property PrdmSTBC            :   Currency  read FPrdmSTBC             write FPrdmSTBC             ;
    property PrdmSTValor         :   Currency  read FPrdmSTValor          write FPrdmSTValor          ;
    property PrdmICMSValor       :   Currency  read FPrdmICMSValor        write FPrdmICMSValor        ;
    property PrdmFCPSTBC         :   Currency  read FPrdmFCPSTBC          write FPrdmFCPSTBC          ;
    property PrdmFCPSTValor      :   Currency  read FPrdmFCPSTValor       write FPrdmFCPSTValor       ;
    property PrdmFCPSTAliq       :   Currency  read FPrdmFCPSTAliq        write FPrdmFCPSTAliq        ;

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
    FPrdcCustoPrateleira   : Currency;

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
    property PrdcGondola           : string     read   FPrdcGondola         write  FPrdcGondola         ;
    property PrdcPrecoVendaNovo    : Currency   read   FPrdcPrecoVendaNovo  write  FPrdcPrecoVendaNovo  ;
    property PrdcPrecoCustoNovo    : Currency   read   FPrdcPrecoCustoNovo  write  FPrdcPrecoCustoNovo  ;
    property PrdcPrecoVendaSug     : Currency   read   FPrdcPrecoVendaSug   write  FPrdcPrecoVendaSug   ;
    property PrdcLucroNovo         : Currency   read   FPrdcLucroNovo       write  FPrdcLucroNovo       ;
    property PrdcCustoPrateleira   : Currency   read   FPrdcCustoPrateleira write  FPrdcCustoPrateleira ;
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

  TEnvasamento = Class
  Protected
    FEnvSequencia               : integer;
    FEnvProduto                 : integer;
    FEnvEvasamentoDescricao     : string;
    FEnvProdutoEnvasamento      : integer;
    FEnvUnidade                 : string;
    FEnvTipoProduto             : string;
    FEnvQuantidade              : Currency;
    FEnvDataInicio              : TDateTime;
  Published
    property EnvSequencia            : integer    read FEnvSequencia           write FEnvSequencia;
    property EnvProduto              : integer    read FEnvProduto             write FEnvProduto;
    property EnvEvasamentoDescricao  : string     read FEnvEvasamentoDescricao write FEnvEvasamentoDescricao;
    property EnvProdutoEnvasamento   : integer    read FEnvProdutoEnvasamento  write FEnvProdutoEnvasamento;
    property EnvUnidade              : string     read FEnvUnidade             write FEnvUnidade;
    property EnvTipoProduto          : string     read FEnvTipoProduto         write FEnvTipoProduto;
    property EnvQuantidade           : currency   read FEnvQuantidade          write FEnvQuantidade;
    property EnvDataInicio           : TDateTime  read FEnvDataInicio          write FEnvDataInicio;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure AbrirQueryLookup();
  procedure FecharQueryLookup();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte, pInativos: Boolean);
  procedure FiltrarQueryProduto(pCodigo, pStatus, pGrupo, pSubGrupo, pMarca, pTipoProd, pChassi :string; pInativos: Boolean);
  procedure FiltrarQueryPesquisaProduto(pValor: string; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro; pIdProduto: Integer = 0);
  procedure AbrirQuery(pAbertura: TParametro);

  function RetornaQueryPesquisaEnvasamento : TFDQuery;
  procedure FiltrarQueryPesquisaEnvasamento(pProduto : Integer);

  procedure FecharQuery();
  function RetornarQueryPesquisa(pNormal, pVeiculo, pServico: boolean): TFDQuery;
  function RetornarQueryPesquisaEstoque(pEstoque:string): TFDQuery;
  procedure FecharQueryPesquisa();
  procedure CalcularPrecoVenda();
  procedure CalcularLucro();
  procedure AtualizarStatusProduto(pAcao: string);
  // enviar gondola
  procedure EnviarProdutoGondola(pProduto: Integer);
  procedure AtualizarEstoqueProdutos();

  //envasamento
  function RetornarDadosEnvasamento(pProdutoEnvasamento: Integer): TEnvasamento;
  function SequencialEnvasamento(pProduto: Integer): Integer;

  //  function RetornarDadosProduto(pProdutoId: Integer; pCodBarras: string): TProduto;
  function RetornarPromocaoQtde(pProdutoId: Integer; pQtde: Currency): Currency;
  function RetornarDadosProduto(pProdutoId: Integer): TProduto;
  function RetornarDadosProdutoFrenteFiscal(pProdutoId: Integer): TProduto;
  function RetornarDadosProdutoUnidade(pProdutoId: Integer; pUN: string): TProdutoUnidade;
  function RetonarProdutoCodBarras(pCodBarras: string): TProdutoCodBarras;
  function RetonarProdutoCodBalanca(pCodBalanca: string): Integer;
  function RetornarDadosProdutoCompraVenda(pProdutoId: Integer): TProduto;
  function RetornarEstoqueProduto(pProdutoId: Integer; pTransacao: TFDTransaction = nil; pGrade: integer = 0): Currency;
  function RetornarEstoqueLote(pProdutoId, pFornecedor: Integer; pLote: String; pTransacao: TFDTransaction = nil): Currency;
  function RetornarEstoqueProdutoNF(pProdutoId: Integer; pData: TDate = 0; pTransacao: TFDTransaction = nil): Currency;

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
  function BuscarDadosRepasseICMS(pProduto: Integer; pTransacao: TFDTransaction): TProdutoItem;
  function RetornarDadosProdutoTributo(pProdutoId: Integer): TProdutoTributo;
  function RetornarDadosProdutoTributoFrenteFiscal(pProdutoId: Integer): TProdutoTributo;
  procedure AtualizarFCI(pProduto, pFCI: integer; pCodigoFCI: String; pCI: Currency; pTransacao: TFDTransaction);
  procedure AtualizarGrupoRepasse(pProdutoMov: TProdutoItem; pTransacao: TFDTransaction);
  procedure AtualizarGrupoRepasseICMSProdutos();

  // Produto Ntricional
  procedure AbrirQueryNutricional(pAbertura: TParametro);
  procedure IncluirProdutoNutricional(pAbertura: TParametro);

  // Produto Movimentaçoes Nota Fiscal
  procedure AbrirQueryMovNF(pProduto: Integer; pDtinicial, pDtFinal: TDate);
  procedure FecharQueryMovimentacaoNF();
  procedure RecalcularEstoqueNF(pProduto: integer; pTransacao: TFDTransaction);
  procedure AtualizarEstoqueProdutoNF(pTipoMov: string; pProduto: integer; pQuantidade: currency; pTransacao: TFDTransaction);
  procedure IncluirMovimentacaoProdutoNF(pProdutoMov: TProdutoItem; pTransacao: TFDTransaction);
  function SequencialProdutoMovNF(pProduto: integer; pTransacao: TFDTransaction): Integer;
  procedure ExcluirProdutoMovNF(pProduto: integer);
  procedure ExcluirMovimentacaoEstoqueNF(pOrigem: string; pNumeroOrigem, pItemOrigem: integer; pTransacao: TFDTransaction);

  // Produto Movimentaçoes
  function VerificarUltimaMovEstoque(pOrigem: String; pProduto, pIDOrigem: Integer; pTransacao: TFDTransaction): Boolean;
  procedure AbrirQueryMov(pProduto: Integer; pDtinicial, pDtFinal: TDate);
  procedure FecharQueryMovimentacao();
  procedure AbrirQueryEstoqueLote(pProduto: Integer);
  procedure FecharQueryEstoqueLote();
  procedure RecalcularEstoqueProduto(pProduto: integer; pTransacao: TFDTransaction);
  procedure AtualizarEstoqueProduto(pTipoMov: string; pProduto: integer; pQuantidade: currency; pTransacao: TFDTransaction);
  procedure IncluirMovimentacaoProduto(pProdutoMov: TProdutoItem; pTransacao: TFDTransaction);
  function SequencialProdutoMov(pProduto: integer; pTransacao: TFDTransaction): Integer;
  procedure ExcluirProdutoMov(pProduto: integer);
  procedure ExcluirMovimentacaoEstoque(pOrigem: string; pNumeroOrigem, pItemOrigem: integer; pTransacao: TFDTransaction);
  function RetornarEstoqueInicial(pProduto, pProdutoCor: Integer): Currency;
  procedure AtualizarEstoqueInicial(pProduto, pCor: Integer; pNovoEstoque: Currency);

  // Grade
  procedure AbrirQueryListaGrade(pProduto: Integer);
  procedure AbrirQueryProdGrade(pAbertura: TParametro);
  procedure IniciarCadastroProdGrade(Acao: String; pAbertura: TParametro);
  procedure FinalizarCadastroProdGrade(Botao, Acao: string);
  function AbrirQueryPesquisaGrade(pProduto: Integer): TFDQuery;
  procedure FecharQueryPesquisaGrade;
  function RetornarDadosProdutoGrade(pProdutoId, pGrade: Integer): TProdutoGrade;
  procedure IncluirGradeProduto(pProduto, pGrade: Integer; pValor: Currency);
  procedure IncluirGradesListaProdutos();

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
  procedure AbrirQueryRelProdEstoqueValor(pTipoValor, pStatus, pGrupo, pSubGrupo, pMarca, pTipoProd, pTipoEstoque, pExibeEstoque, pNcm, pCst, pTribECF, pOrdem: string; pData: TDate);
  procedure AbrirQueryRelProdEstoqueVeiculo(pTipoValor, pStatus, pGrupo, pProduto, pMarca: string; pData: TDate);
  procedure AbrirQueryRelProdEstoque(pStatus, pGrupo, pSubGrupo, pMarca, pTipoProd, pEstoque, pTipoEstoque, pOrdem: string; pData: TDate);
  procedure AbrirQueryRelProdCorEstoque(pProduto: Integer; pData: TDate);
  procedure FecharQueryRelProdEstoqueValor;
  procedure FecharQueryRelProdEstoque;
  procedure FecharQueryRelProdCorEstoque;
  procedure AbrirQueryRelProdChassi(pProduto, pCor, pStatus: string);
  procedure FecharQueryRelProdChassi;
  procedure AbrirQueryRelProdutoTabelaPreco(pStatus, pGrupo, pSubGrupo, pMarca, pTipoProd, pQualEstoque, pMinimo, pOrdemRel, pPosicao: string);
  procedure AbrirQueryRelPromocaoQtde(pProduto: Integer);
  procedure AbrirQueryRelProdConversao(pProduto: Integer);
  procedure FecharQueryRelProdutoTabelaPreco;

  // Custo de Produtos
  procedure IncluirProdutoCusto(pProdutoCusto: TProdutoCusto; pTransacao: TFDTransaction);
  procedure ExcluirProdutoCusto(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction);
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

  // Composição de produto
  procedure AbrirQueryListaComposicao(pProduto: Integer);
  procedure AbrirQueryComposicao(pAbertura: TParametro);
  procedure IniciarCadastroComposicao(Acao: String; pAbertura: TParametro);
  procedure FinalizarCadastroComposicao(Botao, Acao: string);
  procedure FiltrarQueryRelProdComposicao(pStatus, pGrupo, pSubGrupo, pProduto: string);

  // Envasamento de produto
  procedure AbrirQueryListaEnvasamento(pProduto: Integer);
  procedure AbrirQueryEnvasamento(pAbertura: TParametro);
  procedure IniciarCadastroEnvasamento(Acao: String; pAbertura: TParametro);
  procedure FinalizarCadastroEnvasamento(Botao, Acao: string);

  // Procedure que inclui ou atuliza a ligação entre os produtos no sistema
  // e os produtos dos emitentes do XML  (ESTOU USANDO TAMBEM PARA LIGAR PRODUTOS EMITIDOS POR EMPRESAS DIFERENTES DESSE SISTEMA)
  procedure AtualizarTabelaProdXMLImportado(pCNPJ_Emitente, pProduto_Emitente: String; pProduto: Integer; pTransacao: TFDTransaction);
  function RetornarProdutoEquivalente(pEmitente, pCodProdEmitente: String; pTransacao: TFDTransaction): Integer;
  function RetornarProdutoCTE(pRemetente: string; pTransacao: TFDTransaction): Integer;
  function RetornarProdutoMesmaDescricao(pEmpresa: Integer; pDescricao: string; pTransacao: TFDTransaction): Integer;

  function RetornarValorUnitario(pProduto, pCliente, pTipoServico: Integer; pData: TDate; pQtde: Currency): Currency;

  // Alterar Varios
  procedure AbrirQueryAlterarVarios(pStatus, pGrupo, pMarca, pTipoProd, pNCM :string);
  procedure AlterarSelecaoProdutos(pValor: string);
  function AlterarProdutosSelecionados(): Integer;

  function RetornarCustoMedio(pProduto: Integer; pDate: TDate = 0): Currency;
  function RetornarCustoMedioNF(pProduto: Integer; pDate: TDate = 0): Currency;

  function DuplicarProduto(pIdProduto: Integer): integer;

  // PRODUTO COMPOSIÇÃO
  procedure AbrirProdComp(pProduto: Integer);
  procedure ImprimirComposicao(pProduto: string);

  function RetornarCustoDia(pProduto: Integer): Currency;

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
    QryEnvasamentoAnterior, QryEnvasamentoNovo: TFDQuery;
    QryPromocaoAnt, QryPromocaoNovo: TFDQuery;
    QryNutricionalAnt, QryNutricionalNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassUnidadeMedida, UClassGrade,
  UClassEmpresa, UDMEmpresa, UClassCliente, UClassGondola;

procedure AbrirQueryLista;
begin
//  DMProduto.fdqryLISTA_PRODUTO.Close;
//  DMProduto.fdqryLISTA_PRODUTO.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//  DMProduto.fdqryLISTA_PRODUTO.Open();

  UClassProduto.FiltrarQueryProduto(EmptyStr, EmptyStr, EmptyStr, EmptyStr, EmptyStr, EmptyStr, EmptyStr, False);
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

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte, pInativos: Boolean);
var
  SqlPadrao: String;
begin
  DMProduto.fdqryLISTA_PRODUTO.Close;
  DMProduto.fdqryLISTA_PRODUTO.SQL.Clear;
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add(' select                                                                                ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_empresa,                                                           ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_id,                                                                ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_referencia,                                                                ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_status,                                                            ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_selecionado,                                                       ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_utilizar_grade,                                                    ');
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
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_custo_prateleira,                                                  ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_custo_reposicao,                                                   ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_un_venda,                                                          ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_lucro,                                                             ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_preco_venda,                                                       ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_foto,                                                              ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_ncm,                                                               ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_ligacao,                                                           ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_volume,                                                            ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_fator_volume,                                                      ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_peso_liquido,                                                      ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_peso_bruto,                                                        ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_metragem_cubica,                                                   ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_controla_estoque,                                                  ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_estoque,                                                           ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_estoque_nf,                                                        ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_estoque_minimo,                                                    ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_tipo_produto,                                                      ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_balanca_tecla,                                                     ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_balanca_tipo,                                                      ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_balanca_codigo,                                                    ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_prod_grupo.pgru_descricao,                                                     ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_prod_marca.pmar_descricao,                                                     ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_cest,                                                     ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_icms_origem,                                              ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_icms_cst,                                                 ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_icms_csosn,                                               ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_icms_aliq,                                                ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_grupo_trib,                                               ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_tipo_produto,                                             ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_prod_ligacao.plig_descricao,                                                   ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_unidade_medida.un_descricao,                                                   ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_pis_nat,                                                  ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_confins_nat,                                                  ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_pis_cst_sai,                                               ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_pis_aliq_sai,                                              ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_pis_cst_ent,                                               ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_pis_aliq_ent,                                              ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_confins_cst_sai,                                           ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_confins_aliq_sai,                                          ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_confins_cst_ent,                                           ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_confins_aliq_ent,                                           ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_fcp_st_aliq,                                               ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_fcp_aliq,                                                  ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_fcp_st_bc_ret,                                             ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_fcp_st_valor_ret,                                           ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_st_bc_ret,                                                  ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_st_valor_ret,                                               ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_icms_valor_ret,                                             ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_fcp_st_aliq_ret                                             ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('  from tb_produto                                                                      ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_prod_grupo.pgru_id) and (tb_produto.prd_empresa = tb_prod_grupo.pgru_empresa) ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    left outer join tb_prod_marca on (tb_produto.prd_marca = tb_prod_marca.pmar_id) and (tb_produto.prd_empresa = tb_prod_marca.pmar_empresa) ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto) ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    left outer join tb_prod_ligacao on (tb_produto.prd_empresa = tb_prod_ligacao.plig_empresa) and (tb_produto.prd_ligacao = tb_prod_ligacao.plig_id) ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    left outer join tb_unidade_medida on (tb_produto.prd_un_venda = tb_unidade_medida.un_sigla)                                             ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add(' where (tb_produto.prd_empresa = :prd_empresa)                                                                                              ');
  if not(pInativos) then
    DMProduto.fdqryLISTA_PRODUTO.SQL.Add(' and (tb_produto.prd_status <> ''I'') ');

  if (TGlobal.GetInstance.UsuProdAcabado = 'N') then
    DMProduto.fdqryLISTA_PRODUTO.SQL.Add(' and (tb_produto.prd_tipo_produto <> ''P'' )' );

  if (TGlobal.GetInstance.UsuMatPrima = 'N') then
    DMProduto.fdqryLISTA_PRODUTO.SQL.Add(' and (tb_produto.prd_tipo_produto <> ''M'' )' );

  if (TGlobal.GetInstance.UsuEmbalagem = 'N') then
    DMProduto.fdqryLISTA_PRODUTO.SQL.Add(' and (tb_produto.prd_tipo_produto <> ''E'' )' );

  if (TGlobal.GetInstance.UsuUsoConsumo = 'N') then
    DMProduto.fdqryLISTA_PRODUTO.SQL.Add(' and (tb_produto.prd_tipo_produto <> ''U'' )' );

  if (TGlobal.GetInstance.UsuBalanco = 'N') then
    DMProduto.fdqryLISTA_PRODUTO.SQL.Add(' and (tb_produto.prd_tipo_produto <> ''B'' )' );

  if (TGlobal.GetInstance.UsuServico = 'N') then
    DMProduto.fdqryLISTA_PRODUTO.SQL.Add(' and (tb_produto.prd_tipo_produto <> ''S'' )' );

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

procedure FiltrarQueryProduto(pCodigo, pStatus, pGrupo, pSubGrupo, pMarca, pTipoProd, pChassi :string; pInativos: Boolean);
var
  SqlPadrao: String;
begin
  DMProduto.fdqryLISTA_PRODUTO.Close;
  DMProduto.fdqryLISTA_PRODUTO.SQL.Clear;
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add(' select                                                                               ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_empresa,                                                           ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_referencia,                                                       ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_id,                                                                ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_status,                                                            ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_selecionado,                                                       ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_balanca_tecla,                                                     ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_balanca_tipo,                                                      ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_utilizar_grade,                                                       ');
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
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_custo_prateleira,                                                  ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_custo_reposicao,                                                   ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_un_venda,                                                          ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_lucro,                                                             ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_preco_venda,                                                       ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_foto,                                                              ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_ncm,                                                               ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_ligacao,                                                           ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_volume,                                                            ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_fator_volume,                                                      ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_peso_liquido,                                                      ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_peso_bruto,                                                        ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_metragem_cubica,                                                   ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_controla_estoque,                                                  ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_estoque,                                                           ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_estoque_nf,                                                        ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_estoque_minimo,                                                    ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto.prd_tipo_produto,                                                      ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_prod_grupo.pgru_descricao,                                                     ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_prod_marca.pmar_descricao,                                                     ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_cest,                                                     ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_icms_origem,                                              ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_icms_cst,                                                 ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_icms_csosn,                                               ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_icms_aliq,                                                ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_grupo_trib,                                               ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_tipo_produto,                                              ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_prod_ligacao.plig_descricao,                                                    ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_unidade_medida.un_descricao,                                                   ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_pis_nat,                                                  ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_confins_nat,                                              ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_pis_cst_sai,                                               ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_pis_aliq_sai,                                              ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_pis_cst_ent,                                               ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_pis_aliq_ent,                                              ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_confins_cst_sai,                                           ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_confins_aliq_sai,                                          ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_confins_cst_ent,                                           ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('     tb_produto_tributo.prdt_confins_aliq_ent,                                          ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_fcp_st_aliq,                                               ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_fcp_aliq,                                                  ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_fcp_st_bc_ret,                                             ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_fcp_st_valor_ret,                                           ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_st_bc_ret,                                                  ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_st_valor_ret,                                               ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_icms_valor_ret,                                             ');
  DMProduto.fdqryLISTA_PRODUTO.SQL.Add('    tb_produto_tributo.prdt_fcp_st_aliq_ret                                             ');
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

  if not(pInativos) then
    DMProduto.fdqryLISTA_PRODUTO.SQL.Add(' and (tb_produto.prd_status <> ''I'') ');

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

  if (TGlobal.GetInstance.UsuProdAcabado = 'N') then
    DMProduto.fdqryLISTA_PRODUTO.SQL.Add(' and (tb_produto.prd_tipo_produto <> ''P'' )' );

  if (TGlobal.GetInstance.UsuMatPrima = 'N') then
    DMProduto.fdqryLISTA_PRODUTO.SQL.Add(' and (tb_produto.prd_tipo_produto <> ''M'' )' );

  if (TGlobal.GetInstance.UsuEmbalagem = 'N') then
    DMProduto.fdqryLISTA_PRODUTO.SQL.Add(' and (tb_produto.prd_tipo_produto <> ''E'' )' );

  if (TGlobal.GetInstance.UsuUsoConsumo = 'N') then
    DMProduto.fdqryLISTA_PRODUTO.SQL.Add(' and (tb_produto.prd_tipo_produto <> ''U'' )' );

  if (TGlobal.GetInstance.UsuBalanco = 'N') then
    DMProduto.fdqryLISTA_PRODUTO.SQL.Add(' and (tb_produto.prd_tipo_produto <> ''B'' )' );

  if (TGlobal.GetInstance.UsuServico = 'N') then
    DMProduto.fdqryLISTA_PRODUTO.SQL.Add(' and (tb_produto.prd_tipo_produto <> ''S'' )' );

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
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('     tb_produto.prd_referencia,                                                                                                                                          ');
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
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('     tb_produto.prd_lucro,                                                                                                                                       ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('     tb_produto.prd_estoque,                                                                                                                                     ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('     tb_produto.prd_estoque_nf,                                                                                                                                  ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('     tb_produto.prd_estoque_minimo,                                                                                                                              ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('         tb_prod_grupo.pgru_descricao,                                                                                                                           ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('         tb_prod_marca.pmar_descricao                                                                                                                            ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add(' from tb_produto                                                                                                                                                 ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('   left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_prod_grupo.pgru_id) and (tb_produto.prd_empresa = tb_prod_grupo.pgru_empresa)                     ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('   left outer join tb_prod_marca on (tb_produto.prd_marca = tb_prod_marca.pmar_id) and (tb_produto.prd_empresa = tb_prod_marca.pmar_empresa)                     ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add(' where                                                                                                                                                           ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('   (tb_produto.prd_empresa = :prd_empresa)                                                                                                                       ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('  and                                                                                                                                                            ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('   (tb_produto.prd_status <> ''I'')                                                                                                                              ');

  if (TGlobal.GetInstance.UsuSimularTablet = 'S') then
  begin
    DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add(' and (tb_produto.prd_tipo_produto = ''P'' )' );
  end
  else
  begin
    if (TGlobal.GetInstance.UsuProdAcabado = 'N') then
      DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add(' and (tb_produto.prd_tipo_produto <> ''P'' )' );

    if (TGlobal.GetInstance.UsuMatPrima = 'N') then
      DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add(' and (tb_produto.prd_tipo_produto <> ''M'' )' );

    if (TGlobal.GetInstance.UsuEmbalagem = 'N') then
      DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add(' and (tb_produto.prd_tipo_produto <> ''E'' )' );

    if (TGlobal.GetInstance.UsuUsoConsumo = 'N') then
      DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add(' and (tb_produto.prd_tipo_produto <> ''U'' )' );

    if (TGlobal.GetInstance.UsuBalanco = 'N') then
      DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add(' and (tb_produto.prd_tipo_produto <> ''B'' )' );

    if (TGlobal.GetInstance.UsuServico = 'N') then
      DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add(' and (tb_produto.prd_tipo_produto <> ''S'' )' );
  end;

  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('  and ((tb_produto.prd_descricao like ' + QuotedStr('%' + pValor + '%') + ')                                                                                     ');

  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('  or (tb_produto.prd_id like ' + QuotedStr('%' + pValor + '%') + ')                                                                                              ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('  or (tb_produto.prd_referencia like ' + QuotedStr('%' + pValor + '%') + ')                                                                                      ');

  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add(' or ((select first 1 tb_prod_codigo_barras.prdc_cod_barras                                                                                                      ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('      from tb_prod_codigo_barras                                                                                                                                ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('      where                                                                                                                                                     ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('     (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)                                                                                                       ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('      and                                                                                                                                                       ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('     (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)                                                                                                  ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('      and                                                                                                                                                       ');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add('     (tb_prod_codigo_barras.prdc_principal =  ''S'')) like ' + QuotedStr('%' + pValor + '%') + '))                                                              ');


  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.SQL.Add(' order by tb_produto.prd_descricao');
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.Open();

end;

function RetornaQueryPesquisaEnvasamento : TFDQuery;
begin
  //DMProduto.fdqryPESQUISA_ENVASAMENTO.Close;

  Result := DMProduto.fdqryPESQUISA_ENVASAMENTO;
end;

procedure FiltrarQueryPesquisaEnvasamento(pProduto : Integer);
begin
  DMProduto.fdqryPESQUISA_ENVASAMENTO.Close;
  DMProduto.fdqryPESQUISA_ENVASAMENTO.ParamByName('prde_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryPESQUISA_ENVASAMENTO.ParamByName('prde_produto').AsInteger := pProduto;
  DMProduto.fdqryPESQUISA_ENVASAMENTO.Open;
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
  // UclassProduto.AbrirQueryMovNF(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);

  // Se Tipo do produto for Igual a BALANÇA abrir a Query de Informacoes Nutricionais
  if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'B') then
  begin
    UClassProduto.AbrirQueryNutricional(pAbertura);
  end
end;

procedure FecharQuery();
begin
  DMProduto.fdqryTB_PRODUTO.Close;
  DMProduto.fdqryLISTA_CODIGO_BARRAS.Close;
  DMProduto.fdqryTB_PRODUTO_NUTRICIONAL.Close;
  DMProduto.fdqryTB_PRODUTO_TRIBUTO.Close;
  DMProduto.fdqryLISTA_PRODUTO_UNIDADE.Close;
  DMProduto.fdqryLISTA_PRODUTO_CUSTO.Close;
  DMProduto.fdqryLISTA_PRODUTO_COMPOSICAO.Close;
  DMProduto.fdqryLISTA_PRODUTO_PROMOCAO.Close;
  DMProduto.fdqryLISTA_PROD_TABELA_SERV.Close;
  DMProduto.fdqryLISTA_ESTOQUE_LOTE.Close;
  // Fechar Query Movimentação Produto
  UClassProduto.FecharQueryMovimentacao;
  UClassProduto.FecharQueryMovimentacaoNF;
  // fechar querys Lookups
  UClassProduto.FecharQueryLookup;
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
        DMProduto.fdqryTB_PRODUTOPRD_ESTOQUE.AsCurrency := UClassProduto.RetornarEstoqueProduto(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
        DMProduto.fdqryTB_PRODUTOPRD_ESTOQUE_NF.AsCurrency := UClassProduto.RetornarEstoqueProdutoNF(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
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

      if (Acao = 'I') or (Acao = 'A') then
      begin
        vIdProduto := TGlobal.GetInstance.UltimoSequencial('TB_PRODUTO');
        if (DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger > vIdProduto) then
        begin
          TGlobal.GetInstance.AtualizarSequencia('TB_PRODUTO', DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger, False);
        end;
      end;
    end
    else
    if (Acao = 'E') then
    begin

      // Excluir Movimentações Produto
      UClassProduto.ExcluirProdutoMov(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
      UClassProduto.ExcluirProdutoMovNF(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);

      UClassProduto.ExcluirCodigoBarrasProduto(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);

      // Deletar Nutricional
      if (DMProduto.fdqryTB_PRODUTO_NUTRICIONAL.Active) then
        DMProduto.fdqryTB_PRODUTO_NUTRICIONAL.Delete;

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

        if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'B') then
        begin
          QryVeiculoNovo := DMProduto.fdqryTB_PRODUTO_NUTRICIONAL;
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
      UClassProduto.ExcluirCodigoBarrasProduto(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);

      // Deletar Nutricional
      if (DMProduto.fdqryTB_PRODUTO_NUTRICIONAL.Active) then
        DMProduto.fdqryTB_PRODUTO_NUTRICIONAL.Delete;
      // Excluir Movimentações Produto
      UClassProduto.ExcluirProdutoMov(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
      UClassProduto.ExcluirProdutoMovNF(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
      // Deletar Tributos
      DMProduto.fdqryTB_PRODUTO_TRIBUTO.Delete;
      DMProduto.fdqryTB_PRODUTO.Delete;

      UClassProduto.FecharQuery();
      if (DMProduto.fdtrnsProduto.Active) then
        DMProduto.fdtrnsProduto.Commit;

      TGlobal.GetInstance.DeletarID('TB_PRODUTO', vIdProduto)
    end
    else
    begin
      // Cancelar Nutricional
      if (DMProduto.fdqryTB_PRODUTO_NUTRICIONAL.State in [dsEdit, dsInsert]) then
        DMProduto.fdqryTB_PRODUTO_NUTRICIONAL.Cancel;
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

      UClassProduto.FecharQuery();
      if (DMProduto.fdtrnsProduto.Active) then
        DMProduto.fdtrnsProduto.Rollback;
    end;
  end;
  UClassProduto.FecharQuery();
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro; pIdProduto: Integer = 0);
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
//    if (TGlobal.GetInstance.EmpcInformarCodProduto = 'S') then
//      DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger :=  pAbertura.pInteger01
//    else
//      DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_PRODUTO');

    if (pIdProduto > 0) then
    begin
      DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger := pIdProduto;
    end
    else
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
    DMProduto.fdqryTB_PRODUTOPRD_FATOR_VOLUME.AsString     := 'D';
    DMProduto.fdqryTB_PRODUTOPRD_VOLUME.AsInteger          := 1;

    // Descrição
    if (pAbertura.pString01 <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTOPRD_DESCRICAO.AsString := pAbertura.pString01;
    // NCM
    if (pAbertura.pString02 <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTOPRD_NCM.AsString := pAbertura.pString02;
    // UN Medida
    if (pAbertura.pString03 <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTOPRD_UN_COMPRA.AsString := pAbertura.pString03;

    // Comitar Produto para gravar no banco (pode ser chave estrangeira para cores, veiculo entre outras tabelas)
    if (DMProduto.fdqryTB_PRODUTO.State in [dsEdit, dsInsert]) then
      DMProduto.fdqryTB_PRODUTO.Post;

    // Código barras
    if (pAbertura.pString04 <> EmptyStr) then
      UClassProduto.IncluirCodigoBarras(pAbertura.pString04);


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
    UclassProduto.AbrirQueryMov(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger, StartOfTheMonth(getDate), EndOfTheMonth(getDate));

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
    end;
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

procedure AtualizarEstoqueProdutos();
var
  vRegistro: TBookmark;
  vHint: THintWindow;
begin
  vHint := Tglobal.GetInstance.MensagemAviso('Atualizando estoque dos produtos.', 0);
  vRegistro := DMProduto.fdqryLISTA_PRODUTO.GetBookmark;
  DMProduto.fdqryLISTA_PRODUTO.DisableControls;
  try
    DMProduto.fdqryLISTA_PRODUTO.First;
    while not(DMProduto.fdqryLISTA_PRODUTO.Eof) do
    begin
      DMProduto.fdqryLISTA_PRODUTO.Edit;
      DMProduto.fdqryLISTA_PRODUTOPRD_ESTOQUE.AsCurrency := UClassProduto.RetornarEstoqueProduto(DMProduto.fdqryLISTA_PRODUTOPRD_ID.AsInteger);
      DMProduto.fdqryLISTA_PRODUTOPRD_ESTOQUE_NF.AsCurrency := UClassProduto.RetornarEstoqueProdutoNF(DMProduto.fdqryLISTA_PRODUTOPRD_ID.AsInteger);
      DMProduto.fdqryLISTA_PRODUTO.Post;
      DMProduto.fdqryLISTA_PRODUTO.Next;
    end;
  finally
    FreeAndNil(vHint);
    if (vRegistro <> nil) and (DMProduto.fdqryLISTA_PRODUTO.RecordCount > 0) then
    begin
      DMProduto.fdqryLISTA_PRODUTO.GotoBookmark(vRegistro);
      DMProduto.fdqryLISTA_PRODUTO.FreeBookmark(vRegistro);
    end;
    DMProduto.fdqryLISTA_PRODUTO.EnableControls;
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
    Query.SQL.Add('    tb_produto.prd_utilizar_grade,                                ');
    Query.SQL.Add('    tb_produto.prd_ncm,                                           ');
    Query.SQL.Add('    tb_produto.prd_peso_liquido,                                  ');
    Query.SQL.Add('    tb_produto.prd_peso_bruto,                                    ');
    Query.SQL.Add('    tb_produto.prd_metragem_cubica,                               ');
    Query.SQL.Add('    tb_produto.prd_fator_volume,                                  ');
    Query.SQL.Add('    tb_produto.prd_volume,                                        ');
    Query.SQL.Add('    tb_produto.prd_tipo_produto,                                  ');
    Query.SQL.Add('    tb_produto.prd_dt_ini_prom,                                   ');
    Query.SQL.Add('    tb_produto.prd_dt_fim_prom,                                   ');
    Query.SQL.Add('    tb_produto.prd_valor_prom,                                    ');
    Query.SQL.Add('    tb_produto.prd_calcula_comissao,                              ');
    Query.SQL.Add('    tb_produto.prd_plano_contas,                                  ');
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
      vProduto.PrdUtilizarGrade      :=   Query.FieldByName('prd_utilizar_grade').AsString;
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
      vProduto.PrdFatorVolume        :=   Query.FieldByName('prd_fator_volume').AsString;
      vProduto.PrdVolume             :=   Query.FieldByName('prd_volume').AsInteger;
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
      vProduto.PrdPlanoContas        :=   Query.FieldByName('prd_plano_contas').AsInteger;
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

function RetornarDadosEnvasamento(pProdutoEnvasamento: Integer): TEnvasamento;
var
  Query: TFDQuery;
  vEnvasamento: TEnvasamento;
begin
  vEnvasamento := TEnvasamento.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                                                                                                                            ');
    Query.SQL.Add('    tb_produto.prd_descricao,                                                                                                                                                      ');
    Query.SQL.Add('    tb_produto.prd_un_venda                                                                                                                                                       ');
    Query.SQL.Add('from tb_produto_envasamento                                                                                                                                                       ');
    Query.SQL.Add('   left outer join tb_produto on (tb_produto_envasamento.prde_empresa = tb_produto.prd_empresa) and (tb_produto_envasamento.prde_produto_envasamento = tb_produto.prd_id)         ');
    Query.SQL.Add('where                                                                                                                                                                             ');
    Query.SQL.Add('   (                                                                                                                                                                              ');
    Query.SQL.Add('      (tb_produto_envasamento.prde_empresa = :prde_empresa)                                                                                                                       ');
    Query.SQL.Add('   and                                                                                                                                                                            ');
    Query.SQL.Add('      (tb_produto_envasamento.prde_produto_envasamento = :prde_produto_envasamento)                                                                                               ');
    Query.SQL.Add('   )                                                                                                                                                                              ');
    Query.ParamByName('prde_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prde_produto_envasamento').AsInteger := pProdutoEnvasamento;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vEnvasamento.FEnvEvasamentoDescricao :=  Query.FieldByName('prd_descricao').AsString;
      vEnvasamento.FEnvUnidade             :=  Query.FieldByName('prd_un_venda').AsString;
    end
    else
      vEnvasamento.FEnvProdutoEnvasamento := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vEnvasamento;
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

function RetornarEstoqueProduto(pProdutoId: Integer; pTransacao: TFDTransaction; pGrade: Integer): Currency;
var
  Query: TFDQuery;
  vEstoque: Currency;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    if (pTransacao <> nil) then
      Query.Transaction := pTransacao
    else
      Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                    ');
    if not(pGrade > 0) then
      Query.SQL.Add(' (select coalesce (produto_estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.prd_id, current_date, 0)) as estoque_produto ')
    else
    begin
      Query.SQL.Add(' (select coalesce (produto_estoque, 0) from sp_produto_grade_estoque (tb_produto.prd_empresa, tb_produto.prd_id, :pGrade, current_date)) as estoque_produto ');
      Query.ParamByName('pGrade').AsInteger := pGrade;
    end;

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

function RetornarEstoqueLote(pProdutoId, pFornecedor: Integer; pLote: String; pTransacao: TFDTransaction = nil): Currency;
var
  Query: TFDQuery;
  vEstoque: Currency;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    if (pTransacao <> nil) then
      Query.Transaction := pTransacao
    else
      Query.Transaction := DMBase.fdtrnsBase;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                                                                                                                                                                                   ');
    Query.SQL.Add('  (select coalesce(produto_estoque, 0) from sp_estoque_lote(tb_produto_movimento.prdm_empresa, tb_produto_movimento.prdm_produto, tb_produto_movimento.prdm_lote, tb_produto_movimento.prdm_fornecedor, current_date)) as estoque_produto ');
    Query.SQL.Add('  from tb_produto_movimento                                                                                                                                                                                                               ');
    Query.SQL.Add('  where                                                                                                                                                                                                                                   ');
    Query.SQL.Add('     (                                                                                                                                                                                                                                    ');
    Query.SQL.Add('        (tb_produto_movimento.prdm_empresa =  :prdm_empresa)                                                                                                                                                                              ');
    Query.SQL.Add('     and                                                                                                                                                                                                                                  ');
    Query.SQL.Add('        (tb_produto_movimento.prdm_produto =  :prdm_produto)                                                                                                                                                                              ');
    Query.SQL.Add('     and                                                                                                                                                                                                                                  ');
    Query.SQL.Add('        (tb_produto_movimento.prdm_fornecedor = :prdm_fornecedor)                                                                                                                                                                         ');
    Query.SQL.Add('     and                                                                                                                                                                                                                                  ');
    Query.SQL.Add('        (tb_produto_movimento.prdm_lote = :prdm_lote)                                                                                                                                                                                     ');
    Query.SQL.Add('     )                                                                                                                                                                                                                                    ');

    Query.ParamByName('prdm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prdm_produto').AsInteger := pProdutoId;
    Query.ParamByName('prdm_fornecedor').AsInteger := pFornecedor;
    Query.ParamByName('prdm_lote').AsString := plote;

    Query.Open;
    vEstoque := Query.FieldByName('estoque_produto').AsCurrency;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vEstoque;
end;

function RetornarEstoqueProdutoNF(pProdutoId: Integer; pData: TDate = 0; pTransacao: TFDTransaction = nil): Currency;
var
  Query: TFDQuery;
  vEstoque: Currency;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    if (pTransacao <> nil) then
      Query.Transaction := pTransacao
    else
      Query.Transaction := DMBase.fdtrnsBase;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                    ');
    if not(pData > 0) then
      Query.SQL.Add(' (select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, current_date) ) as estoque_produto ')
    else
      Query.SQL.Add(' (select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data) ) as estoque_produto ');

    Query.SQL.Add('from tb_produto                                           ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('      (tb_produto.prd_empresa = :prd_empresa)             ');
    Query.SQL.Add('   and (tb_produto.prd_id = :prd_id) ');
    Query.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prd_id').AsInteger := pProdutoId;
    if (pData > 0) then
      Query.ParamByName('data').AsDate := pData;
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

function BuscarDadosRepasseICMS(pProduto: Integer; pTransacao: TFDTransaction): TProdutoItem;
var
  vProdutoMov: TProdutoItem;
  Query: TFDQuery;
begin
  vProdutoMov := TProdutoItem.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add('  select first 1                                                               ');
    Query.SQL.Add('      coalesce(tb_nota_fiscal_item.nfi_icms_st_valor, 0) as nfi_icms_st_valor, ');
    Query.SQL.Add('      coalesce(tb_nota_fiscal_item.nfi_icms_st_bc, 0) as nfi_icms_st_bc,       ');
    Query.SQL.Add('      coalesce(tb_nota_fiscal_item.nfi_icms_valor, 0) as nfi_icms_valor,       ');
    Query.SQL.Add('      coalesce(tb_nota_fiscal_item.nfi_fcp_st_aliq, 0) as nfi_fcp_st_aliq,     ');
    Query.SQL.Add('      coalesce(tb_nota_fiscal_item.nfi_fcp_st_valor, 0) as nfi_fcp_st_valor,   ');
    Query.SQL.Add('      coalesce(tb_nota_fiscal_item.nfi_fcp_st_bc, 0) as nfi_fcp_st_bc,         ');
    Query.SQL.Add('      coalesce(tb_nota_fiscal_item.nfi_qtde_estoque, 1) as nfi_qtde_estoque,   ');
    Query.SQL.Add('      tb_nota_fiscal.nf_dt_emissao,                               ');
    Query.SQL.Add('      tb_nota_fiscal.nf_id,                                       ');
    Query.SQL.Add('      tb_nota_fiscal_item.nfi_sequencia                           ');
    Query.SQL.Add('  from tb_nota_fiscal_item                                        ');
    Query.SQL.Add('     left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id) ');
    Query.SQL.Add('     left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_empresa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf_natureza_operacao = tb_natureza_operacao.nop_id) ');
    Query.SQL.Add('  where                                                                                                                                                               ');
    Query.SQL.Add('     (                                                                                                                                                                ');
    Query.SQL.Add('        (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)                                                                                                              ');
    Query.SQL.Add('     and                                                                                                                                                              ');
    Query.SQL.Add('        (tb_nota_fiscal_item.nfi_produto = :nfi_produto)                                                                                                              ');
    Query.SQL.Add('     and                                                                                                                                                              ');
    Query.SQL.Add('        (tb_nota_fiscal_item.nfi_icms_st_valor > 0)                                                                                                                   ');
    Query.SQL.Add('     and                                                                                                                                                              ');
    Query.SQL.Add('        (tb_natureza_operacao.nop_emitir_receber = ''R'')                                                                                                             ');
    Query.SQL.Add('     )                                                                                                                                                                ');
    Query.SQL.Add('  order by tb_nota_fiscal.nf_dt_emissao desc, tb_nota_fiscal.nf_id desc, tb_nota_fiscal_item.nfi_sequencia desc                                                       ');


    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfi_produto').AsInteger := pProduto;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vProdutoMov.PrdmSTBC       := TGlobal.GetInstance.Arredondar((Query.FieldByName('nfi_icms_st_bc').AsCurrency / Query.FieldByName('nfi_qtde_estoque').AsCurrency), 2);
      vProdutoMov.PrdmSTValor    := TGlobal.GetInstance.Arredondar((Query.FieldByName('nfi_icms_st_valor').AsCurrency / Query.FieldByName('nfi_qtde_estoque').AsCurrency), 2);
      vProdutoMov.PrdmICMSValor  := TGlobal.GetInstance.Arredondar((Query.FieldByName('nfi_icms_valor').AsCurrency / Query.FieldByName('nfi_qtde_estoque').AsCurrency), 2);
      vProdutoMov.PrdmFCPSTBC    := TGlobal.GetInstance.Arredondar((Query.FieldByName('nfi_fcp_st_bc').AsCurrency / Query.FieldByName('nfi_qtde_estoque').AsCurrency), 2);
      vProdutoMov.PrdmFCPSTAliq  := TGlobal.GetInstance.Arredondar((Query.FieldByName('nfi_fcp_st_aliq').AsCurrency / Query.FieldByName('nfi_qtde_estoque').AsCurrency), 2);
      vProdutoMov.PrdmFCPSTValor := TGlobal.GetInstance.Arredondar((Query.FieldByName('nfi_fcp_st_valor').AsCurrency / Query.FieldByName('nfi_qtde_estoque').AsCurrency), 2);
      vProdutoMov.PrdmProduto    := pProduto;
    end
    else
      vProdutoMov.PrdmProduto       := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vProdutoMov;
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
    Query.SQL.Add('    tb_produto_tributo.prdt_ipi_enq,                     ');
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
    Query.SQL.Add('    tb_produto_tributo.prdt_cest,                        ');
    Query.SQL.Add('    coalesce(tb_produto_tributo.prdt_dollar_net, ''N'') as prdt_dollar_net, ');
    Query.SQL.Add('    tb_produto_tributo.prdt_calcula_fci,                 ');
    Query.SQL.Add('    tb_produto_tributo.prdt_codigo_fci,                  ');
    Query.SQL.Add('    tb_produto_tributo.prdt_conteudo_importacao,         ');
    Query.SQL.Add('    tb_produto_tributo.prdt_fcp_aliq,                    ');
    Query.SQL.Add('    tb_produto_tributo.prdt_fcp_st_aliq,                 ');
    Query.SQL.Add('    tb_produto_tributo.prdt_fcp_st_aliq_ret,             ');
    Query.SQL.Add('    tb_produto_tributo.prdt_icms_valor_ret,              ');
    Query.SQL.Add('    tb_produto_tributo.prdt_st_valor_ret,                ');
    Query.SQL.Add('    tb_produto_tributo.prdt_st_bc_ret,                   ');
    Query.SQL.Add('    tb_produto_tributo.prdt_fcp_st_valor_ret,            ');
    Query.SQL.Add('    tb_produto_tributo.prdt_fcp_st_bc_ret,               ');
    Query.SQL.Add('    coalesce(tb_produto_tributo.prdt_mot_deson, 0) as prdt_mot_deson, ');
    Query.SQL.Add('    tb_produto_tributo.prdt_cod_benef                   ');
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
      vProdutoTributo.PrdtIpiEnq           :=   Query.FieldByName('prdt_ipi_enq').AsString;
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
        vProdutoTributo.PrdtTributacaoECF    :=   Query.FieldByName('prdt_tributacao_ecf').AsString;

      vProdutoTributo.PrdtGrupoTrib          :=   Query.FieldByName('prdt_grupo_trib').AsInteger;
      vProdutoTributo.PrdtCest               :=   Query.FieldByName('prdt_cest').AsString;
      vProdutoTributo.PrdtCalculaFCI         :=   Query.FieldByName('prdt_calcula_fci').AsString;
      vProdutoTributo.PrdtDollarNet          :=   Query.FieldByName('prdt_dollar_net').AsString;
      vProdutoTributo.PrdtCodigoFCI          :=   Query.FieldByName('prdt_codigo_fci').AsString;
      vProdutoTributo.PrdtConteudoImportacao :=   Query.FieldByName('prdt_conteudo_importacao').AsCurrency;
      vProdutoTributo.PrdtFCPAliq            :=   Query.FieldByName('prdt_fcp_aliq').AsCurrency;
      vProdutoTributo.PrdtFCPSTAliq          :=   Query.FieldByName('prdt_fcp_st_aliq').AsCurrency;

      vProdutoTributo.PrdtFCPSTBCRet      :=   Query.FieldByName('prdt_fcp_st_bc_ret').AsCurrency;
      vProdutoTributo.PrdtFCPSTValorRet   :=   Query.FieldByName('prdt_fcp_st_valor_ret').AsCurrency;
      vProdutoTributo.PrdtFCPSTAliqRet    :=   Query.FieldByName('prdt_fcp_st_aliq_ret').AsCurrency;
      vProdutoTributo.PrdtICMSValorRet    :=   Query.FieldByName('prdt_icms_valor_ret').AsCurrency;
      vProdutoTributo.PrdtSTBCRet         :=   Query.FieldByName('prdt_st_bc_ret').AsCurrency;
      vProdutoTributo.PrdtSTValorRet      :=   Query.FieldByName('prdt_st_valor_ret').AsCurrency;
      vProdutoTributo.PrdtMotDeson         :=   Query.FieldByName('prdt_mot_deson').AsInteger;
      vProdutoTributo.PrdtCodBenef         :=   Query.FieldByName('prdt_cod_benef').AsString;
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

procedure AtualizarFCI(pProduto, pFCI: integer; pCodigoFCI: String; pCI: Currency; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
  vProdutoTributo: TProdutoTributo;
begin
  vProdutoTributo := TProdutoTributo.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_PRODUTO_TRIBUTO                                 ');
    Query.SQL.Add(' set PRDT_CODIGO_FCI = :PRDT_CODIGO_FCI,                   ');
    Query.SQL.Add('     PRDT_CONTEUDO_IMPORTACAO = :PRDT_CONTEUDO_IMPORTACAO, ');
    Query.SQL.Add('     PRDT_ULTIMO_FCI = :PRDT_ULTIMO_FCI,                   ');
    Query.SQL.Add('     PRDT_DT_FCI = :PRDT_DT_FCI,                           ');
    Query.SQL.Add('     PRDT_ICMS_ORIGEM = :PRDT_ICMS_ORIGEM                  ');
    Query.SQL.Add(' where (PRDT_EMPRESA = :PRDT_EMPRESA) and                  ');
    Query.SQL.Add('       (PRDT_PRODUTO = :PRDT_PRODUTO)                      ');

    Query.ParamByName('PRDT_CODIGO_FCI').AsString := pCodigoFCI;
    Query.ParamByName('PRDT_CONTEUDO_IMPORTACAO').AsCurrency := pCI;
    Query.ParamByName('PRDT_ULTIMO_FCI').AsInteger := pFCI;
    Query.ParamByName('PRDT_DT_FCI').AsDateTime := getNow;

    if (pCI <= 40) then
      Query.ParamByName('PRDT_ICMS_ORIGEM').AsInteger := 5
    else
    if (pCI > 40) and (pCI < 70) then
      Query.ParamByName('PRDT_ICMS_ORIGEM').AsInteger := 3
    else
    if (pCI > 70) then
      Query.ParamByName('PRDT_ICMS_ORIGEM').AsInteger := 8;

    Query.ParamByName('PRDT_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('PRDT_PRODUTO').AsInteger := pProduto;

    Query.ExecSQL;

  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarGrupoRepasse(pProdutoMov: TProdutoItem; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
  vProdutoTributo: TProdutoTributo;
begin
  vProdutoTributo := TProdutoTributo.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_produto_tributo set                                             ');
    Query.SQL.Add('        tb_produto_tributo.prdt_icms_valor_ret   = :prdt_icms_valor_ret,   ');
    Query.SQL.Add('        tb_produto_tributo.prdt_st_bc_ret        = :prdt_st_bc_ret,        ');
    Query.SQL.Add('        tb_produto_tributo.prdt_st_valor_ret     = :prdt_st_valor_ret,     ');
    Query.SQL.Add('        tb_produto_tributo.prdt_fcp_st_bc_ret    = :prdt_fcp_st_bc_ret,    ');
    Query.SQL.Add('        tb_produto_tributo.prdt_fcp_st_valor_ret = :prdt_fcp_st_valor_ret, ');
    Query.SQL.Add('        tb_produto_tributo.prdt_fcp_st_aliq_ret  = :prdt_fcp_st_aliq_ret   ');
    Query.SQL.Add(' where                                                                     ');
    Query.SQL.Add('   (tb_produto_tributo.prdt_empresa = :prdt_empresa)                       ');
    Query.SQL.Add('   and                                                                     ');
    Query.SQL.Add('   (tb_produto_tributo.prdt_produto = :prdt_produto)                       ');

    Query.ParamByName('prdt_empresa').AsInteger           := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prdt_produto').AsInteger           := pProdutoMov.PrdmProduto;
    Query.ParamByName('prdt_icms_valor_ret').AsCurrency   := pProdutoMov.PrdmICMSValor;
    Query.ParamByName('prdt_st_bc_ret').AsCurrency        := pProdutoMov.PrdmSTBC;
    Query.ParamByName('prdt_st_valor_ret').AsCurrency     := pProdutoMov.PrdmSTValor;
    Query.ParamByName('prdt_fcp_st_bc_ret').AsCurrency    := pProdutoMov.PrdmFCPSTBC;
    Query.ParamByName('prdt_fcp_st_valor_ret').AsCurrency := pProdutoMov.PrdmFCPSTValor;
    Query.ParamByName('prdt_fcp_st_aliq_ret').AsCurrency  := pProdutoMov.PrdmFCPSTAliq;
    Query.ExecSQL;

  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarGrupoRepasseICMSProdutos();
var
  vProdutoMov: TProdutoItem;
  registro: Integer;
  vFiltro: String;
begin
  vFiltro := DMProduto.fdqryLISTA_PRODUTO.Filter;
  registro :=  DMProduto.fdqryLISTA_PRODUTOPRD_ID.AsInteger;
  DMProduto.fdqryLISTA_PRODUTO.DisableControls;
  try
    DMProduto.fdqryLISTA_PRODUTO.First;
    while not(DMProduto.fdqryLISTA_PRODUTO.Eof) do
    begin
      vProdutoMov := UClassProduto.BuscarDadosRepasseICMS(DMProduto.fdqryLISTA_PRODUTOPRD_ID.AsInteger, DMProduto.fdtrnsProduto);
      if (vProdutoMov.PrdmProduto > 0) then
        UClassProduto.AtualizarGrupoRepasse(vProdutoMov, DMProduto.fdtrnsProduto);
      DMProduto.fdqryLISTA_PRODUTO.Next;
    end;
  finally
    DMProduto.fdqryLISTA_PRODUTO.Refresh;
    DMProduto.fdqryLISTA_PRODUTO.Locate('prd_id', registro);
    DMProduto.fdqryLISTA_PRODUTO.EnableControls;
  end;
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
procedure AbrirQueryMovNF(pProduto: Integer; pDtinicial, pDtFinal: TDate);
begin
  DMProduto.fdqryLISTA_PRODUTO_MOV_NF.Close;
  DMProduto.fdqryLISTA_PRODUTO_MOV_NF.ParamByName('pmnf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryLISTA_PRODUTO_MOV_NF.ParamByName('pmnf_produto').AsInteger := pProduto;
  DMProduto.fdqryLISTA_PRODUTO_MOV_NF.ParamByName('dt_inicial').AsDate := pDtinicial;
  DMProduto.fdqryLISTA_PRODUTO_MOV_NF.ParamByName('dt_final').AsDate   := pDtFinal;
  DMProduto.fdqryLISTA_PRODUTO_MOV_NF.Open();
end;

procedure FecharQueryMovimentacaoNF();
begin
  DMProduto.fdqryLISTA_PRODUTO_MOV_NF.Close;
end;

procedure RecalcularEstoqueNF(pProduto: integer; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    try
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('update tb_produto set ');
      Query.SQL.Add('  tb_produto.prd_estoque_nf =  :quantidade ');
      Query.SQL.Add('where                                                              ');
      Query.SQL.Add('  (tb_produto.prd_empresa = :prd_empresa) and                     ');
      Query.SQL.Add('  (tb_produto.prd_id = :prd_id)                                    ');
      Query.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('prd_id').AsInteger := pProduto;
      Query.ParamByName('quantidade').AsCurrency := UClassProduto.RetornarEstoqueProdutoNF(pProduto, 0, pTransacao);
      Query.ExecSQL;
      if (DMBase.fdtrnsBase.Active) then
        DMBase.fdtrnsBase.Commit;
    except
      on E : Exception do
      begin
        if (DMBase.fdtrnsBase.Active) then
          DMBase.fdtrnsBase.Rollback;
        raise Exception.Create(E.Message);
      end;
    end;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

procedure AtualizarEstoqueProdutoNF(pTipoMov: string; pProduto: integer; pQuantidade: currency; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
  proximo_id: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    try
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('update tb_produto set ');
      if (pTipoMov = 'ENT') then
        Query.SQL.Add('  tb_produto.prd_estoque_nf =  (tb_produto.prd_estoque_nf + :quantidade) ')
      else
      if (pTipoMov = 'SAI') then
        Query.SQL.Add('  tb_produto.prd_estoque_nf =  (tb_produto.prd_estoque_nf - :quantidade) ')
      else
        Query.SQL.Add('  tb_produto.prd_estoque_nf =  :quantidade ');
      Query.SQL.Add('where                                                              ');
      Query.SQL.Add('  (tb_produto.prd_empresa = :prd_empresa) and                      ');
      Query.SQL.Add('  (tb_produto.prd_id = :prd_id)                                    ');
      Query.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('prd_id').AsInteger := pProduto;
      Query.ParamByName('quantidade').AsCurrency := pQuantidade;
      Query.ExecSQL;
      if (DMBase.fdtrnsBase.Active) then
        DMBase.fdtrnsBase.Commit;
    except
      on E : Exception do
      begin
        if (DMBase.fdtrnsBase.Active) then
          DMBase.fdtrnsBase.Rollback;
        raise Exception.Create(E.Message);
      end;
    end;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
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
    Query.SQL.Add('                                       PMNF_ST_BC,           ');
    Query.SQL.Add('                                       PMNF_ST_VALOR,        ');
    Query.SQL.Add('                                       PMNF_ICMS_VALOR,      ');
    Query.SQL.Add('                                       PMNF_FCP_ST_BC,       ');
    Query.SQL.Add('                                       PMNF_FCP_ST_VALOR,    ');
    Query.SQL.Add('                                       PMNF_FCP_ST_ALIQ,     ');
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
    Query.SQL.Add('                                    :PMNF_ST_BC,           ');
    Query.SQL.Add('                                    :PMNF_ST_VALOR,        ');
    Query.SQL.Add('                                    :PMNF_ICMS_VALOR,      ');
    Query.SQL.Add('                                    :PMNF_FCP_ST_BC,       ');
    Query.SQL.Add('                                    :PMNF_FCP_ST_VALOR,    ');
    Query.SQL.Add('                                    :PMNF_FCP_ST_ALIQ,     ');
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

    Query.ParamByName('PMNF_ST_BC').AsFloat               := pProdutoMov.PrdmSTBC;
    Query.ParamByName('PMNF_ST_VALOR').AsFloat            := pProdutoMov.PrdmSTValor;
    Query.ParamByName('PMNF_ICMS_VALOR').AsFloat          := pProdutoMov.PrdmICMSValor;
    Query.ParamByName('PMNF_FCP_ST_BC').AsFloat           := pProdutoMov.PrdmFCPSTBC;
    Query.ParamByName('PMNF_FCP_ST_VALOR').AsFloat        := pProdutoMov.PrdmFCPSTValor;
    Query.ParamByName('PMNF_FCP_ST_ALIQ').AsFloat         := pProdutoMov.PrdmFCPSTAliq;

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

    if ((pProdutoMov.PrdmTipo = 'SAI') or (pProdutoMov.PrdmTipo = 'ENT')) then
      UClassProduto.AtualizarEstoqueProdutoNF(pProdutoMov.PrdmTipo, pProdutoMov.PrdmProduto ,pProdutoMov.PrdmQuantidade, pTransacao)
    else
      UClassProduto.RecalcularEstoqueNF(pProdutoMov.PrdmProduto, pTransacao);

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
  QueryEstoque: TFDQuery;
begin
  QueryEstoque := TFDQuery.Create(nil);
  try
    QueryEstoque.Connection := DMBase.fdconBase;
    QueryEstoque.Transaction := pTransacao;
    // Alimenta query com produtos que precisarão atualizar o estoque
    QueryEstoque.Close;
    QueryEstoque.SQL.Clear;
    QueryEstoque.SQL.Add(' select                                                    ');
    QueryEstoque.SQL.Add('     tb_produto_movimento_nf.pmnf_produto                     ');
    QueryEstoque.SQL.Add(' from tb_produto_movimento_nf                                 ');
    QueryEstoque.SQL.Add(' where (pmnf_empresa = :pmnf_empresa) and                   ');
    QueryEstoque.SQL.Add('       (pmnf_origem_movimento = :pmnf_origem_movimento) and ');
    QueryEstoque.SQL.Add('       (pmnf_origem_numero = :pmnf_origem_numero)           ');

    QueryEstoque.ParamByName('pmnf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QueryEstoque.ParamByName('pmnf_origem_movimento').AsString := pOrigem;
    QueryEstoque.ParamByName('pmnf_origem_numero').AsInteger := pNumeroOrigem;
    QueryEstoque.open;

    // Excluir Movimentações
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

    // Atualizar o estoque
    QueryEstoque.First;
    while not(QueryEstoque.Eof) do
    begin
      UClassProduto.RecalcularEstoqueNF(QueryEstoque.FieldByName('pmnf_produto').AsInteger, pTransacao);
      QueryEstoque.Next;
    end;
    if (pTransacao.Active) then
      pTransacao.CommitRetaining;
    QueryEstoque.Close;
  finally
    FreeAndNil(QueryEstoque);
  end;
end;

// Movimentação Produto
function VerificarUltimaMovEstoque(pOrigem: String; pProduto, pIDOrigem: Integer; pTransacao: TFDTransaction): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    // Alimenta query com produtos que precisarão atualizar o estoque
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('   select  first 1                                               ');
    Query.SQL.Add('       tb_produto_movimento_nf.pmnf_origem_numero,               ');
    Query.SQL.Add('       tb_produto_movimento_nf.pmnf_origem_movimento             ');
    Query.SQL.Add('   from tb_produto_movimento_nf                                  ');
    Query.SQL.Add('   where                                                         ');
    Query.SQL.Add('         (tb_produto_movimento_nf.pmnf_empresa = :pmnf_empresa)  ');
    Query.SQL.Add('      and                                                        ');
    Query.SQL.Add('         (tb_produto_movimento_nf.pmnf_produto = :pmnf_produto)  ');
    Query.SQL.Add('   order by tb_produto_movimento_nf.pmnf_dt_movimento desc, tb_produto_movimento_nf.pmnf_sequencia desc ');
    Query.ParamByName('pmnf_empresa').AsInteger         := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pmnf_produto').AsInteger         := pProduto;
    Query.Open;
    Result := ((pOrigem = Query.FieldByName('pmnf_origem_movimento').AsString) and (pIDOrigem = Query.FieldByName('pmnf_origem_numero').AsInteger));
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryMov(pProduto: Integer; pDtinicial, pDtFinal: TDate);
begin
  DMProduto.fdqryLISTA_PRODUTO_MOV.Close;
  DMProduto.fdqryLISTA_PRODUTO_MOV.ParamByName('prdm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryLISTA_PRODUTO_MOV.ParamByName('prdm_produto').AsInteger := pProduto;
  DMProduto.fdqryLISTA_PRODUTO_MOV.ParamByName('dt_inicial').AsDate := pDtinicial;
  DMProduto.fdqryLISTA_PRODUTO_MOV.ParamByName('dt_final').AsDate   := pDtFinal;
  DMProduto.fdqryLISTA_PRODUTO_MOV.Open();
end;
procedure FecharQueryMovimentacao();
begin
  DMProduto.fdqryLISTA_PRODUTO_MOV.Close;
end;

procedure AbrirQueryEstoqueLote(pProduto: Integer);
begin
  DMProduto.fdqryLISTA_ESTOQUE_LOTE.Close;
  DMProduto.fdqryLISTA_ESTOQUE_LOTE.ParamByName('prdm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryLISTA_ESTOQUE_LOTE.ParamByName('prdm_produto').AsInteger := pProduto;
  DMProduto.fdqryLISTA_ESTOQUE_LOTE.Open();
end;

procedure FecharQueryEstoqueLote();
begin
  DMProduto.fdqryLISTA_ESTOQUE_LOTE.Close;
end;

procedure RecalcularEstoqueProduto(pProduto: integer; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    try
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('update tb_produto set ');
      Query.SQL.Add('  tb_produto.prd_estoque =  :quantidade ');
      Query.SQL.Add('where                                                              ');
      Query.SQL.Add('  (tb_produto.prd_empresa = :prd_empresa) and                     ');
      Query.SQL.Add('  (tb_produto.prd_id = :prd_id)                                    ');
      Query.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('prd_id').AsInteger := pProduto;
      Query.ParamByName('quantidade').AsCurrency := UClassProduto.RetornarEstoqueProduto(pProduto, pTransacao);
      Query.ExecSQL;
      if (DMBase.fdtrnsBase.Active) then
        DMBase.fdtrnsBase.Commit;
    except
      on E : Exception do
      begin
        if (DMBase.fdtrnsBase.Active) then
          DMBase.fdtrnsBase.Rollback;
        raise Exception.Create(E.Message);
      end;
    end;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

procedure AtualizarEstoqueProduto(pTipoMov: string; pProduto: integer; pQuantidade: currency; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    try
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('update tb_produto set ');
      if (pTipoMov = 'ENT') then
        Query.SQL.Add('  tb_produto.prd_estoque =  (tb_produto.prd_estoque + :quantidade) ')
      else
      if (pTipoMov = 'SAI') then
        Query.SQL.Add('  tb_produto.prd_estoque =  (tb_produto.prd_estoque - :quantidade) ')
      else
        Query.SQL.Add('  tb_produto.prd_estoque =  :quantidade ');
      Query.SQL.Add('where                                                              ');
      Query.SQL.Add('  (tb_produto.prd_empresa = :prd_empresa) and                     ');
      Query.SQL.Add('  (tb_produto.prd_id = :prd_id)                                    ');
      Query.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('prd_id').AsInteger := pProduto;
      Query.ParamByName('quantidade').AsCurrency := pQuantidade;
      Query.ExecSQL;
      if (DMBase.fdtrnsBase.Active) then
        DMBase.fdtrnsBase.Commit;
    except
      on E : Exception do
      begin
        if (DMBase.fdtrnsBase.Active) then
          DMBase.fdtrnsBase.Rollback;
        raise Exception.Create(E.Message);
      end;
    end;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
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
    Query.SQL.Add('                                 PRDM_FORNECEDOR,            ');
    Query.SQL.Add('                                 PRDM_LOTE,                  ');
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
    Query.SQL.Add('                                    :PRDM_FORNECEDOR,        ');
    Query.SQL.Add('                                    :PRDM_LOTE,              ');
    Query.SQL.Add('                                    :PRDM_ORIGEM_NUMERO,     ');
    Query.SQL.Add('                                    :PRDM_ORIGEM_ITEM,       ');
    Query.SQL.Add('                                    :PRDM_ORIGEM_MOVIMENTO,  ');
    Query.SQL.Add('                                    :PRDM_DT_LANCAMENTO,     ');
    Query.SQL.Add('                                    :PRDM_USUARIO,           ');
    Query.SQL.Add('                                    :PRDM_PROD_COR,          ');
    Query.SQL.Add('                                    :PRDM_GRADE,             ');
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
      pProdutoMov.PrdmCustoUN                             := UClassProduto.RetornarCustoMedio(pProdutoMov.PrdmProduto, pProdutoMov.PrdmDtMovimento);
      pProdutoMov.PrdmCusto                               := (pProdutoMov.PrdmQuantidade * pProdutoMov.PrdmCustoUN);
    end;

    Query.ParamByName('PRDM_CUSTO_UN').AsFloat            := pProdutoMov.PrdmCustoUN;
    Query.ParamByName('PRDM_CUSTO').AsFloat               := pProdutoMov.PrdmCusto;

    Query.ParamByName('PRDM_FORNECEDOR').AsInteger        := pProdutoMov.PrdmFornecedor;
    Query.ParamByName('PRDM_LOTE').AsString               := pProdutoMov.PrdmLote;

    Query.ParamByName('PRDM_ORIGEM_NUMERO').AsInteger     := pProdutoMov.PrdmOrigemNumero;

    if (pProdutoMov.PrdmOrigemItem > 0) then
      Query.ParamByName('PRDM_ORIGEM_ITEM').AsInteger     := pProdutoMov.PrdmOrigemItem
    else
      Query.ParamByName('PRDM_ORIGEM_ITEM').IsNull;

    Query.ParamByName('PRDM_ORIGEM_MOVIMENTO').AsString   := pProdutoMov.PrdmOrigemMovimento;
    Query.ParamByName('PRDM_DT_LANCAMENTO').AsDateTime    := pProdutoMov.PrdmDtLancamento;
    Query.ParamByName('PRDM_USUARIO').AsInteger           := pProdutoMov.PrdmUsuario;

    if (pProdutoMov.PrdmProdCor > 0) then
      Query.ParamByName('PRDM_PROD_COR').AsInteger        := pProdutoMov.PrdmProdCor
    else
      Query.ParamByName('PRDM_PROD_COR').Clear;

    if (pProdutoMov.PrdmProdGrade > 0) then
      Query.ParamByName('PRDM_GRADE').AsInteger           := pProdutoMov.PrdmProdGrade
    else
      Query.ParamByName('PRDM_GRADE').Clear;

    Query.ParamByName('PRDM_HISTORICO').AsString          := pProdutoMov.PrdmHistorico;
    Query.ExecSQL;
    Query.Close;

    if ((pProdutoMov.PrdmTipo = 'SAI') or (pProdutoMov.PrdmTipo = 'ENT')) then
      UClassProduto.AtualizarEstoqueProduto(pProdutoMov.PrdmTipo, pProdutoMov.PrdmProduto ,pProdutoMov.PrdmQuantidade, pTransacao)
    else
      UClassProduto.RecalcularEstoqueProduto(pProdutoMov.PrdmProduto, pTransacao);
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
  QueryEstoque: TFDQuery;
begin
  QueryEstoque := TFDQuery.Create(nil);
  try
    QueryEstoque.Connection := DMBase.fdconBase;
    QueryEstoque.Transaction := pTransacao;
    // Alimenta query com produtos que precisarão atualizar o estoque
    QueryEstoque.Close;
    QueryEstoque.SQL.Clear;
    QueryEstoque.SQL.Add(' select                                                    ');
    QueryEstoque.SQL.Add('     tb_produto_movimento.prdm_produto                     ');
    QueryEstoque.SQL.Add(' from tb_produto_movimento                                 ');
    QueryEstoque.SQL.Add(' where (prdm_empresa = :prdm_empresa) and                   ');
    QueryEstoque.SQL.Add('       (prdm_origem_movimento = :prdm_origem_movimento) and ');
    QueryEstoque.SQL.Add('       (prdm_origem_numero = :prdm_origem_numero)           ');

    if (pItemOrigem > 0) then
      QueryEstoque.SQL.Add('      and (prdm_origem_item = :prdm_origem_item)           ');

    QueryEstoque.ParamByName('prdm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QueryEstoque.ParamByName('prdm_origem_movimento').AsString := pOrigem;
    QueryEstoque.ParamByName('prdm_origem_numero').AsInteger := pNumeroOrigem;

    if (pItemOrigem > 0) then
      QueryEstoque.ParamByName('prdm_origem_item').AsInteger := pItemOrigem;

    QueryEstoque.open;

    // Excluir Movimentações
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
      if (pTransacao.Active) then
        pTransacao.CommitRetaining;
    finally
      FreeAndNil(Query);
    end;

    // Atualizar o estoque
    QueryEstoque.First;
    while not(QueryEstoque.Eof) do
    begin
      UClassProduto.RecalcularEstoqueProduto(QueryEstoque.FieldByName('prdm_produto').AsInteger, pTransacao);
      QueryEstoque.Next;
    end;
    if (pTransacao.Active) then
      pTransacao.CommitRetaining;
    QueryEstoque.Close;
  finally
    FreeAndNil(QueryEstoque);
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
    end
    else
    if (Acao = 'E') then
    begin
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
procedure AbrirQueryRelProdEstoqueValor(pTipoValor, pStatus, pGrupo, pSubGrupo, pMarca, pTipoProd, pTipoEstoque, pExibeEstoque, pNcm, pCst, pTribECF, pOrdem: string; pData: TDate);
begin
  DMProduto.fdqryRel_Prod_Estoque_Valor.Close;
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Clear;
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(' select                                                                                                                                                                ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    tb_produto.prd_status,                                                                                                                                             ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    tb_produto.prd_id,                                                                                                                                                 ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    tb_produto.prd_ncm,                                                                                                                                                ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    case when not (tb_produto.prd_cod_barras is null) then tb_produto.prd_cod_barras                                                                                   ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('         when (tb_produto.prd_cod_barras is null) then tb_produto.prd_id                                                                                               ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    end as prd_codigo,                                                                                                                                                 ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    tb_produto.prd_descricao,                                                                                                                                          ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('             (select first 1                                                                                                                                           ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('                tb_produto_custo.prdc_preco_venda                                                                                                                      ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('              from tb_produto_custo                                                                                                                                    ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('              where                                                                                                                                                    ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('              (                                                                                                                                                        ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('                (tb_produto_custo.prdc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                                                                          ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('               and                                                                                                                                                     ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('                (tb_produto_custo.prdc_dt_movimento <= :data)                                                                                                          ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('               and                                                                                                                                                     ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('                (tb_produto_custo.prdc_produto = tb_produto.prd_id)                                                                                                    ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('              )                                                                                                                                                        ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('              order by tb_produto_custo.prdc_dt_movimento desc, tb_produto_custo.prdc_origem_id)                                                                       ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    as prd_valor_venda,                                                                                                                                                ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('             (select first 1                                                                                                                                           ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('                (tb_produto_custo.prdc_preco_custo_novo + tb_produto_custo.prdc_custo_adicional) as prdc_preco_custo                                                   ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('              from tb_produto_custo                                                                                                                                    ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('              where                                                                                                                                                    ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('              (                                                                                                                                                        ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('                (tb_produto_custo.prdc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )                                                                         ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('               and                                                                                                                                                     ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('                (tb_produto_custo.prdc_dt_movimento <= :data)                                                                                                          ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('               and                                                                                                                                                     ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('                (tb_produto_custo.prdc_produto = tb_produto.prd_id)                                                                                                    ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('              )                                                                                                                                                        ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('              order by tb_produto_custo.prdc_dt_movimento desc, tb_produto_custo.prdc_origem_id)                                                                       ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    as prd_valor_custo,                                                                                                                                                ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    case :exibe_estoque when ''L'' then (select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data))           ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('                        when ''D'' then (select coalesce (produto_estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.prd_id, :data))              ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    end as estoque_produto,                                                                                                                                            ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    (select coalesce (estoque_reservado, 0) from sp_produto_estoque_reservado (tb_produto.prd_empresa, tb_produto.prd_id, :data)) as estoque_reservado,                ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    (tb_produto_tributo.prdt_icms_origem || tb_produto_tributo.prdt_icms_cst) as prdt_icms_cst,                                                                        ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    (tb_produto_tributo.prdt_icms_origem ||  tb_produto_tributo.prdt_icms_csosn) as prdt_icms_csosn,                                                                   ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    tb_produto.prd_preco_venda,                                                                                                                                        ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    coalesce((select coalesce (custo_produto, 0) from sp_produto_custo_inventario (tb_produto.prd_empresa, tb_produto.prd_id, :data, ''C'')), 0) as prd_preco_custo_sp,   ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    tb_produto.prd_custo_reposicao,                                                                                                                                    ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    tb_produto.prd_preco_custo,                                                                                                                                        ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    tb_produto.prd_custo_prateleira,                                                                                                                                   ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    coalesce((select coalesce (custo_produto, 0) from sp_produto_custo_inventario (tb_produto.prd_empresa, tb_produto.prd_id, :data, ''P'')), 0) as prd_custo_prateleira_sp, ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    case :exibe_estoque when ''L'' then (select coalesce (custo_medio, 0) from sp_produto_custo_medio_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data) )          ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('                        when ''D'' then (select coalesce (custo_medio, 0) from sp_produto_custo_medio (tb_produto.prd_empresa, tb_produto.prd_id, :data) )             ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    end as custo_medio,                                                                                                                                                ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    coalesce(tb_produto.prd_grupo, 0) as prd_grupo,                                                                                                                    ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    tb_prod_grupo.pgru_descricao,                                                                                                                                      ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    coalesce(tb_produto.prd_subgrupo, 0) as prd_subgrupo,                                                                                                              ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    tb_prod_sub_grupo.psgr_descricao                                                                                                                                   ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(' from tb_produto                                                                                                                                                       ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto)         ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_prod_grupo.pgru_id)                                                                                    ');
  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add('    left outer join tb_prod_sub_grupo on (tb_produto.prd_subgrupo = tb_prod_sub_grupo.psgr_id)                                                                         ');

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
    DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(pGrupo);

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

  if (pOrdem = 'A') then
    DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(' order by tb_prod_grupo.pgru_descricao, tb_prod_sub_grupo.psgr_descricao, tb_produto.prd_descricao ')
  else
    DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.Add(' order by tb_prod_grupo.pgru_descricao, tb_prod_sub_grupo.psgr_descricao, tb_produto.prd_id ');

//  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlestoquevalor.txt');

//  DMProduto.fdqryRel_Prod_Estoque_Valor.ParamByName('tipovalor').AsString := pTipoValor;
  DMProduto.fdqryRel_Prod_Estoque_Valor.ParamByName('exibe_estoque').AsString := pExibeEstoque;
  DMProduto.fdqryRel_Prod_Estoque_Valor.ParamByName('data').AsDate := pData;

//  DMProduto.fdqryRel_Prod_Estoque_Valor.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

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

procedure AbrirQueryRelProdEstoque(pStatus, pGrupo, pSubGrupo, pMarca, pTipoProd, pEstoque, pTipoEstoque, pOrdem: string; pData: TDate);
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
    DMProduto.fdqryRel_Prod_Estoque.SQL.Add(pGrupo);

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

  if (pOrdem = 'A') then
    DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' order by tb_prod_grupo.pgru_descricao, tb_prod_sub_grupo.psgr_descricao, tb_produto.prd_descricao ')
  else
    DMProduto.fdqryRel_Prod_Estoque.SQL.Add(' order by tb_prod_grupo.pgru_descricao, tb_prod_sub_grupo.psgr_descricao, tb_produto.prd_id ');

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

procedure AbrirQueryRelProdConversao(pProduto: Integer);
begin
  DMProduto.fdqryRel_Prod_Conversao.Close;
  DMProduto.fdqryRel_Prod_Conversao.ParamByName('prdu_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryRel_Prod_Conversao.ParamByName('prdu_produto').AsInteger := pProduto;
  DMProduto.fdqryRel_Prod_Conversao.Open();
end;

procedure FecharQueryRelProdChassi;
begin
  DMProduto.fdqryRel_Prod_Veic_Chassi.Close;
end;

procedure AbrirQueryRelProdutoTabelaPreco(pStatus, pGrupo, pSubGrupo, pMarca, pTipoProd, pQualEstoque, pMinimo, pOrdemRel, pPosicao: string);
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

  if (pStatus <> EmptyStr) then
  begin
    if pStatus <> 'I' then
      DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add(' and (tb_produto.prd_status <> ' + QuotedStr('I') + ')' )
    else
      DMProduto.fdqryRel_Prod_Tabela_Preco.SQL.Add(' and (tb_produto.prd_status = ' + QuotedStr('I') + ')' );
  end;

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
    end
    else
    if (Acao = 'E') then
    begin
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
    Query.SQL.Add('    tb_produto_grade.prdg_preco_venda,                    ');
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
      vProdutoGrade.PrdgPrecoVenda  := Query.FieldByName('prdg_preco_venda').AsCurrency;
    end
    else
      vProdutoGrade.PrdgGrade       := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vProdutoGrade;
end;

procedure IncluirGradeProduto(pProduto, pGrade: Integer; pValor: Currency);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_PRODUTO_GRADE (PRDG_EMPRESA,     ');
    Query.SQL.Add('                               PRDG_PRODUTO,     ');
    Query.SQL.Add('                               PRDG_PRECO_VENDA, ');
    Query.SQL.Add('                               PRDG_GRADE,       ');
    Query.SQL.Add('                               PRDG_REFERENCIA)  ');
    Query.SQL.Add('                      values (:PRDG_EMPRESA,     ');
    Query.SQL.Add('                              :PRDG_PRODUTO,     ');
    Query.SQL.Add('                              :PRDG_PRECO_VENDA, ');
    Query.SQL.Add('                              :PRDG_GRADE,       ');
    Query.SQL.Add('                              :PRDG_REFERENCIA)  ');


    Query.ParamByName('PRDG_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('PRDG_PRODUTO').AsInteger := pProduto;
    Query.ParamByName('PRDG_GRADE').AsInteger   := pGrade;
    Query.ParamByName('PRDG_PRECO_VENDA').AsCurrency := pValor;
    Query.ParamByName('PRDG_REFERENCIA').Clear;

    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure IncluirGradesListaProdutos();
var
  vRegistro: TBookmark;
  vHint: THintWindow;
  AberturaProduto: TParametro;
  vProdGrade: TProdutoGrade;
begin
  vHint := Tglobal.GetInstance.MensagemAviso('Incluindo grades dos produtos.', 0);
  vRegistro := DMProduto.fdqryLISTA_PRODUTO.GetBookmark;
  DMProduto.fdqryLISTA_PRODUTO.DisableControls;
  try
    DMProduto.fdqryLISTA_PRODUTO.First;
    while not(DMProduto.fdqryLISTA_PRODUTO.Eof) do
    begin
      UClassGrade.AbrirQueryLista;
      try
        DMGrade.fdqryLISTA_GRADE.First;
        while not(DMGrade.fdqryLISTA_GRADE.Eof) do
        begin
          vProdGrade := UClassProduto.RetornarDadosProdutoGrade(DMProduto.fdqryLISTA_PRODUTOPRD_ID.AsInteger,
                                                                DMGrade.fdqryLISTA_GRADEGRA_ID.AsInteger);
          try
            if not(vProdGrade.PrdgGrade > 0) then
            begin
              UClassProduto.IncluirGradeProduto(DMProduto.fdqryLISTA_PRODUTOPRD_ID.AsInteger,
                                                DMGrade.fdqryLISTA_GRADEGRA_ID.AsInteger,
                                                DMProduto.fdqryLISTA_PRODUTOPRD_PRECO_VENDA.AsCurrency);
            end;
          finally
            FreeAndNil(vProdGrade);
          end;
          DMGrade.fdqryLISTA_GRADE.Next;
        end;
      finally
        UClassGrade.FecharQueryLista;
      end;
      DMProduto.fdqryLISTA_PRODUTO.Edit;
      DMProduto.fdqryLISTA_PRODUTOPRD_UTILIZAR_GRADE.AsString := 'S';
      DMProduto.fdqryLISTA_PRODUTO.Post;

      DMProduto.fdqryLISTA_PRODUTO.Next;
    end;
  finally
    FreeAndNil(vHint);
    if (vRegistro <> nil) and (DMProduto.fdqryLISTA_PRODUTO.RecordCount > 0) then
    begin
      DMProduto.fdqryLISTA_PRODUTO.GotoBookmark(vRegistro);
      DMProduto.fdqryLISTA_PRODUTO.FreeBookmark(vRegistro);
    end;
    DMProduto.fdqryLISTA_PRODUTO.Refresh;
    DMProduto.fdqryLISTA_PRODUTO.EnableControls;
  end;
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
    Query.SQL.Add('                               PRDC_CUSTO_PRATELEIRA,     ');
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
    Query.SQL.Add('                              :PRDC_CUSTO_PRATELEIRA,     ');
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
    Query.ParamByName('PRDC_CUSTO_PRATELEIRA').AsCurrency := pProdutoCusto.PrdcCustoPrateleira;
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

procedure ExcluirProdutoCusto(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_PRODUTO_CUSTO                 ');
    Query.SQL.Add(' where (PRDC_EMPRESA = :PRDC_EMPRESA) and     ');
    Query.SQL.Add('       (PRDC_ORIGEM = :PRDC_ORIGEM) and       ');
    Query.SQL.Add('       (PRDC_ORIGEM_ID = :PRDC_ORIGEM_ID)     ');

    Query.ParamByName('PRDC_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('PRDC_ORIGEM').AsString     := pOrigem;
    Query.ParamByName('PRDC_ORIGEM_ID').AsInteger := pIdOrigem;
    Query.ExecSQL;

    if (pTransacao.Active) then
      pTransacao.CommitRetaining;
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
    Query.SQL.Add('    PRD_CUSTO_REPOSICAO = :PRD_CUSTO_REPOSICAO,     ');
    Query.SQL.Add('    PRD_CUSTO_PRATELEIRA = :PRD_CUSTO_PRATELEIRA,    ');
    Query.SQL.Add('    PRD_PRECO_VENDA = :PRD_PRECO_VENDA          ');
    Query.SQL.Add(' where (PRD_EMPRESA = :PRD_EMPRESA) and         ');
    Query.SQL.Add('      (PRD_ID = :PRD_ID)                        ');

    Query.ParamByName('PRD_EMPRESA').AsInteger           := TGlobal.GetInstance.EmpId;
    Query.ParamByName('PRD_ID').AsInteger                := pProdutoCusto.PrdcProduto;
    Query.ParamByName('PRD_PRECO_CUSTO').AsCurrency      := pProdutoCusto.PrdcPrecoCustoNovo + pProdutoCusto.PrdcCustoAdicional;
    Query.ParamByName('PRD_PRECO_CUSTO_LIQ').AsCurrency  := pProdutoCusto.PrdcPrecoCustoLiq;
    Query.ParamByName('PRD_LUCRO').AsCurrency            := pProdutoCusto.PrdcLucroNovo;
    Query.ParamByName('PRD_PRECO_VENDA').AsCurrency      := pProdutoCusto.PrdcPrecoVendaNovo;
    Query.ParamByName('PRD_CUSTO_REPOSICAO').AsCurrency  := pProdutoCusto.PrdcPrecoNota;
    Query.ParamByName('PRD_CUSTO_PRATELEIRA').AsCurrency := pProdutoCusto.PrdcCustoPrateleira;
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

// Envasamento do produto
procedure AbrirQueryListaEnvasamento(pProduto: Integer);
begin
  DMProduto.fdqryLISTA_PRODUTO_ENVASAMENTO.Close;
  DMProduto.fdqryLISTA_PRODUTO_ENVASAMENTO.ParamByName('prde_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryLISTA_PRODUTO_ENVASAMENTO.ParamByName('prde_produto').AsInteger := pProduto;
  DMProduto.fdqryLISTA_PRODUTO_ENVASAMENTO.Open;
end;

procedure AbrirQueryComposicao(pAbertura: TParametro);
begin
  DMProduto.fdqryTB_PRODUTO_COMPOSICAO.Close;
  DMProduto.fdqryTB_PRODUTO_COMPOSICAO.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryTB_PRODUTO_COMPOSICAO.ParamByName('prdc_produto').AsInteger := pAbertura.pInteger01;
  DMProduto.fdqryTB_PRODUTO_COMPOSICAO.ParamByName('prdc_materia_prima').AsInteger := pAbertura.pInteger02;
  DMProduto.fdqryTB_PRODUTO_COMPOSICAO.Open;
end;

procedure AbrirQueryEnvasamento(pAbertura: TParametro);
begin
  DMProduto.fdqryTB_PRODUTO_ENVASAMENTO.Close;
  DMProduto.fdqryTB_PRODUTO_ENVASAMENTO.ParamByName('prde_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryTB_PRODUTO_ENVASAMENTO.ParamByName('prde_produto').AsInteger := pAbertura.pInteger01;
  DMProduto.fdqryTB_PRODUTO_ENVASAMENTO.ParamByName('prde_produto_envasamento').AsInteger := pAbertura.pInteger02;
  DMProduto.fdqryTB_PRODUTO_ENVASAMENTO.Open;
end;

procedure IniciarCadastroEnvasamento(Acao: String; pAbertura: TParametro);
begin
  DMProduto.fdqryTB_PRODUTO_ENVASAMENTO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    //pAbertura.pInteger02 := 0;
    AbrirQueryEnvasamento(pAbertura);

    // 2 - Incluir o novo registro
    DMProduto.fdqryTB_PRODUTO_ENVASAMENTO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMProduto.fdqryTB_PRODUTO_ENVASAMENTOPRDE_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMProduto.fdqryTB_PRODUTO_ENVASAMENTOPRDE_PRODUTO.AsInteger := pAbertura.pInteger01;
    //DMProduto.fdqryTB_PRODUTO_ENVASAMENTOPRDE_PRODUTO_ENVASAMENTO.AsInteger := pAbertura.pInteger02;
    DMProduto.fdqryTB_PRODUTO_ENVASAMENTOPRDE_SEQUENCIA.AsInteger := UClassProduto.SequencialEnvasamento(DMProduto.fdqryTB_PRODUTO_ENVASAMENTOPRDE_PRODUTO.AsInteger);
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryEnvasamento(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMProduto.fdqryTB_PRODUTO_ENVASAMENTO.Edit;

    // Copiar Query para Auditar
    QryEnvasamentoAnterior := TFDQuery.Create(nil);
    QryEnvasamentoAnterior.Connection := DMBase.fdconBase;
    QryEnvasamentoAnterior.Transaction := DMProduto.fdtrnsProduto;
    QryEnvasamentoAnterior.Close;
    QryEnvasamentoAnterior.SQL.Clear;
    QryEnvasamentoAnterior.SQL.Text                                          := DMProduto.fdqryTB_PRODUTO_ENVASAMENTO.SQL.Text;
    QryEnvasamentoAnterior.ParamByName('prde_empresa').AsInteger             := TGlobal.GetInstance.EmpId;
    QryEnvasamentoAnterior.ParamByName('prde_produto').AsInteger             := pAbertura.pInteger01;
    QryEnvasamentoAnterior.ParamByName('prde_produto_envasamento').AsInteger := pAbertura.pInteger02;
    QryEnvasamentoAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryEnvasamento(pAbertura);
  end;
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

procedure FinalizarCadastroEnvasamento(Botao, Acao: string);
var
  vComposicao: string;
  begin
  vComposicao := 'Envasamento: ' + DMProduto.fdqryTB_PRODUTO_ENVASAMENTOPRDE_PRODUTO_ENVASAMENTO.AsString;
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMProduto.fdqryTB_PRODUTO_ENVASAMENTO.State in [dsInsert, dsEdit]) then
        DMProduto.fdqryTB_PRODUTO_ENVASAMENTO.Post;

        //DMProduto.fdtrnsProduto.CommitRetaining;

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
      if (DMProduto.fdqryTB_PRODUTO_ENVASAMENTO.Active) then
        DMProduto.fdqryTB_PRODUTO_ENVASAMENTO.Delete;
    end;
     if (Acao <> 'V') then
    begin
      QryComposicaoNovo := DMProduto.fdqryTB_PRODUTO_ENVASAMENTO;
      UClassAuditoria.AuditarQuery('TB_PRODUTO', 'PRODUTOS ENVASAMENTO', DMProduto.fdqryTB_PRODUTO_ENVASAMENTOPRDE_PRODUTO.AsString, vComposicao, Acao, getNow, QryEnvasamentoAnterior, QryEnvasamentoNovo, DMProduto.fdtrnsProduto, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMProduto.fdqryTB_PRODUTO_ENVASAMENTO.State in [dsEdit, dsInsert]) then
      DMProduto.fdqryTB_PRODUTO_ENVASAMENTO.Cancel;
  end;
  DMProduto.fdqryTB_PRODUTO_ENVASAMENTO.Close;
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

function RetornarProdutoCTE(pRemetente: string; pTransacao: TFDTransaction): Integer;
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
    Query.ParamByName('pxi_emitente').AsString := pRemetente;
    Query.ParamByName('pxi_cod_prod_emit').AsString := 'CTE';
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

function SequencialEnvasamento(pProduto: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_produto_envasamento.prde_sequencia), 0) + 1 sequencial  ');
    Query.SQL.Add('from tb_produto_envasamento                                                    ');
    Query.SQL.Add('where                                                                          ');
    Query.SQL.Add('  (tb_produto_envasamento.prde_empresa = :prde_empresa) and                    ');
    Query.SQL.Add('  (tb_produto_envasamento.prde_produto = :prde_produto)                        ');
    Query.ParamByName('prde_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prde_produto').AsInteger := pProduto;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure AbrirQueryAlterarVarios(pStatus, pGrupo, pMarca, pTipoProd, pNCM :string);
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
     // FCP ICMS
    if (DMProduto.fdmtbPRODUTO_ALTERARPRDT_FCP_ALIQ.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_FCP_ALIQ.AsCurrency := DMProduto.fdmtbPRODUTO_ALTERARPRDT_FCP_ALIQ.AsCurrency;
    // FCP ICMS ST
    if (DMProduto.fdmtbPRODUTO_ALTERARPRDT_FCP_ST_ALIQ.AsString <> EmptyStr) then
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_FCP_ST_ALIQ.AsCurrency := DMProduto.fdmtbPRODUTO_ALTERARPRDT_FCP_ST_ALIQ.AsCurrency;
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

function DuplicarProduto(pIdProduto: Integer): integer;
var
  vParametro: TParametro;
  vIDProduto: Integer;
  objProdutoMov: TProdutoItem;
begin
  DMProduto.fdtrnsProduto.StartTransaction;
  try
    vParametro.pInteger01 := pIdProduto;
    UClassProduto.AbrirQuery(vParametro);
    vIDProduto := Tglobal.GetInstance.proximoID('TB_PRODUTO');
    try
      // Duplicar Produto
      TGlobal.GetInstance.DuplicarQuery(DMProduto.fdqryTB_PRODUTO, 'PRD_ID', vIDProduto, dmproduto.fdtrnsProduto);
      // Duplicar Tributação
      TGlobal.GetInstance.DuplicarQuery(DMProduto.fdqryTB_PRODUTO_TRIBUTO, 'PRDT_PRODUTO', vIDProduto, dmproduto.fdtrnsProduto);
      // Incluir Movimentação
      objProdutoMov := TProdutoItem.Create;
      try
        objProdutoMov.PrdmProduto          := vIDProduto;
        objProdutoMov.PrdmTipo             := 'IN';
        objProdutoMov.PrdmDtMovimento      := getDate;
        objProdutoMov.PrdmQuantidade       := 0;
        objProdutoMov.PrdmHistorico        := 'INCLUSAO POR DUPLICACAO DO PRODUTO : ' + IntToStr(pIdProduto);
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

      // Duplicar Composições Composicao
      UClassproduto.AbrirQueryListaComposicao(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
      try
        DMProduto.fdqryLISTA_PRODUTO_COMPOSICAO.First;
        while not(DMProduto.fdqryLISTA_PRODUTO_COMPOSICAO.Eof) do
        begin
          vParametro.pInteger01 := DMProduto.fdqryLISTA_PRODUTO_COMPOSICAOPRDC_PRODUTO.AsInteger;
          vParametro.pInteger02 := DMProduto.fdqryLISTA_PRODUTO_COMPOSICAOPRDC_MATERIA_PRIMA.AsInteger;
          UClassProduto.AbrirQueryComposicao(vParametro);
          try
            TGlobal.GetInstance.DuplicarQuery(DMProduto.fdqryTB_PRODUTO_COMPOSICAO, 'PRDC_PRODUTO', vIDProduto, dmproduto.fdtrnsProduto);
          finally
            DMProduto.fdqryTB_PRODUTO_COMPOSICAO.Close;
          end;
          DMProduto.fdqryLISTA_PRODUTO_COMPOSICAO.Next;
        end;
      finally
        DMProduto.fdqryLISTA_PRODUTO_COMPOSICAO.Close;
      end;
    finally
      UClassProduto.FecharQuery;
    end;
    UClassAuditoria.AuditarQuery('TB_PRODUTO', 'PRODUTOS', IntToStr(vIDProduto), 'INCLUSAO POR DUPLICACAO DO PRODUTO : ' + IntToStr(pIdProduto), 'I', getNow, QryAnterior, QryNovo, DMProduto.fdtrnsProduto, TGlobal.GetInstance.UsuId);
    DMProduto.fdtrnsProduto.Commit;
    Result := vIDProduto;
  except
    on E : Exception do
    begin
      DMProduto.fdtrnsProduto.Rollback;
      raise Exception.Create(e.Message);
    end;
  end;
end;

procedure FiltrarQueryRelProdComposicao(pStatus, pGrupo, pSubGrupo, pProduto: string);
var
  SqlPadrao: String;
begin
  DMProduto.fdqryREL_PROD_COMPOSICAO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMProduto.fdqryREL_PROD_COMPOSICAO);
  DMProduto.fdqryREL_PROD_COMPOSICAO.SQL.Clear;
  DMProduto.fdqryREL_PROD_COMPOSICAO.SQL.Add(SqlPadrao);
  DMProduto.fdqryREL_PROD_COMPOSICAO.SQL.Add(' where (tb_produto.prd_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pStatus <> EmptyStr) then
  begin
    if (pStatus = 'A') then
      DMProduto.fdqryREL_PROD_COMPOSICAO.SQL.Add(' and (tb_produto.prd_status <> ' + QuotedStr('I') + ')' )
    else
      DMProduto.fdqryREL_PROD_COMPOSICAO.SQL.Add(' and (tb_produto.prd_status = ' + QuotedStr('I') + ')' );
  end;

  if (pProduto <> EmptyStr) then
    DMProduto.fdqryREL_PROD_COMPOSICAO.SQL.Add(' and (tb_produto.prd_id = ' + pProduto + ')' );

  if (pGrupo <> EmptyStr) then
    DMProduto.fdqryREL_PROD_COMPOSICAO.SQL.Add(pGrupo);

  if (pSubGrupo <> EmptyStr) then
    DMProduto.fdqryREL_PROD_COMPOSICAO.SQL.Add(pSubGrupo);

  DMProduto.fdqryREL_PROD_COMPOSICAO.SQL.Add(' order by tb_produto.prd_descricao ');
  DMProduto.fdqryREL_PROD_COMPOSICAO.Open();
end;

// PRODUTO COMPOSIÇÃO
procedure AbrirProdComp(pProduto: Integer);
begin
  DMProduto.fdqryLISTA_PROD_COMP.Close;
  DMProduto.fdqryLISTA_PROD_COMP.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProduto.fdqryLISTA_PROD_COMP.ParamByName('prdc_produto').AsInteger := pProduto;
  DMProduto.fdqryLISTA_PROD_COMP.Open;
end;

procedure ImprimirComposicao(pProduto: string);
begin
  DMProduto.frxIMP_PROD_COMP.variables['vDescFiltros'] := QuotedStr(pProduto);
  DMProduto.frxIMP_PROD_COMP.variables['vTituloRelatorio'] := QuotedStr('Composição de Produtos Acabados');

  DMProduto.frxIMP_PROD_COMP.variables['vNomeEmpresa'] := TGlobal.GetInstance.EmpFantasia   + sLineBreak +
                                                                TGlobal.GetInstance.EmpEndereco + ', ' +
                                                                TGlobal.GetInstance.EmpNumero   + sLineBreak +
                                                                TGlobal.GetInstance.CidNome     + ' - ' +
                                                                TGlobal.GetInstance.EstSigla    + ' - ' +
                                                                TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) + sLineBreak +
                                                                TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone);
  DMProduto.frxIMP_PROD_COMP.ShowReport();
end;

function RetornarCustoDia(pProduto: Integer): Currency;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                           ');
    Query.SQL.Add('     tb_produto.prd_preco_custo                   ');
    Query.SQL.Add(' from tb_produto                                  ');
    Query.SQL.Add(' where                                            ');
    Query.SQL.Add('    (                                             ');
    Query.SQL.Add('       (tb_produto.prd_empresa = :prd_empresa)    ');
    Query.SQL.Add('    and                                           ');
    Query.SQL.Add('       (tb_produto.prd_id = :prd_produto)         ');
    Query.SQL.Add('    )                                             ');
    Query.ParamByName('prd_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prd_produto').AsInteger := pProduto;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('prd_preco_custo').AsCurrency
    else
      Result := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;


end.

