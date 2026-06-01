unit UClassProdutoCusto;

interface

Uses FireDAC.Comp.Client, DB, SysUtils, StrUtils,
     UDMBase, UClassGlobal, UDMProduto, UClassProduto,
     UClassProdutoCompPreco, UClassProdutoComposicao;
type
  TProdutoCusto = Class
  Protected

    FPrdcEmpresa: Integer;
    FPrdcProduto: Integer;
    FPrdcSequencia: Integer;
    FPrdcDtMovimento: TDate;
    FPrdcFornecedor: Integer;
    FPrdcPrecoCusto: Currency;
    FPrdcCustoAdicional: Currency;
    FPrdcLucro: Currency;
    FPrdcPrecoVenda: Currency;
    FPrdcOrigem: String;
    FPrdcOrigemId: Integer;
    FPrdcOrigemItem: Integer;
    FPrdcAlterarPreco: String;
    FPrdcPrecoVendaNovo: Currency;
    FPrdcPrecoCustoNovo: Currency;
    FPrdcPrecoVendaSug: Currency;
    FPrdcLucroNovo: Currency;
    FPrdcMarkupNovo: Currency;
    FPrdcMargemNovo: Currency;
    FPrdcPontoEquilibrio: Currency;
    FPrdcPrecoCustoLiq: Currency;
    FPrdcGondola: String;
    FPrdcPrecoCustoCompra: Currency;
    FPrdcUnCompra: String;
    FPrdcCustoUn: Currency;
    FPrdcValorSt: Currency;
    FPrdcBcSt: Currency;
    FPrdcBcFcpSt: Currency;
    FPrdcValorFcpSt: Currency;
    FPrdcBaseCusto: String;
    FPrdcBaseCustoValor: Currency;
    FPrdcTipoDescCusto: String;
    FPrdcDescontoCusto: Currency;
    FPrdcDescCustoValor: Currency;
    FPrdcTipoDespCusto: String;
    FPrdcDespesasCusto: Currency;
    FPrdcDespCustoValor: Currency;
    FPrdcTipoStCusto: String;
    FPrdcIcmsStCusto: Currency;
    FPrdcIcmsStCustoValor: Currency;
    FPrdcTipoIpiCusto: String;
    FPrdcIpiCusto: Currency;
    FPrdcIpiCustoValor: Currency;
    FPrdcTipoFcpCusto: String;
    FPrdcFcpStCusto: Currency;
    FPrdcFcpStCustoValor: Currency;
    FPrdcBasePreco: String;
    FPrdcTipoDescPreco: String;
    FPrdcDescontoPreco: Currency;
    FPrdcDescPrecoValor: Currency;
    FPrdcTipoImpostoPreco: String;
    FPrdcImpostosPreco: Currency;
    FPrdcImpostoPrecoValor: Currency;
    FPrdcTipoDespesasPreco: String;
    FPrdcDespesasPreco: Currency;
    FPrdcDespPrecoValor: Currency;
    FPrdcTipoComissaoVenda: String;
    FPrdcComissaoVenda: Currency;
    FPrdcComissaoVendaValor: Currency;
    FPrdcTipoLucroDesejado: String;
    FPrdcLucroDesejado: Currency;
    FPrdcLucroValor: Currency;
    FPrdcTipoCalculo: String;
    FPrdcTipoImpostoCusto: String;
    FPrdcImpostoCusto: Currency;
    FPrdcImpostoCustoValor: Currency;
    FPrdcTipoIcmsVenda: String;
    FPrdcIcmsVenda: Currency;
    FPrdcIcmsVendaValor: Currency;
    FPrdcCasasDecimais: Integer;
    FPrdcMoeda: Integer;
    FPrdcVariacao: Integer;
    FPrdcIcmsCompra: Currency;
    FPrdcIcmsCompraValor: Currency;
    FPrdcBCIcmsCompraValor: Currency;
    FPrdcPisCompra: Currency;
    FPrdcPisCompraValor: Currency;
    FPrdcTipoPisVenda: String;
    FPrdcPisVenda: Currency;
    FPrdcPisVendaValor: Currency;
    FPrdcCofinsCompra: Currency;
    FPrdcCofinsCompraValor: Currency;
    FPrdcTipoCofinsVenda: String;
    FPrdcCofinsVenda: Currency;
    FPrdcCofinsVendaValor: Currency;
    FPrdcTipoIcmsCompra: String;
    FPrdcTipoBCIcmsCompra: String;
    FPrdcFormulaBCICMS: Integer;
    FPrdcTipoPisCompra: String;
    FPrdcTipoCofinsCompra: String;
    FPrdcPrecoCompra: Currency;
    FPrdcCustoContabil: Currency;
    FPrdcCustoAquisicao: Currency;
    FPrdcTotalImpostos: Currency;
    FPrdcBasePrecoValor: Currency;
    FPrdcUfCompra: String;
    FPrdcEstadoCompra: Integer;
    FPrdcBCIcmsEnt: Currency;
    FPrdcIcmsAliqEnt: Currency;
    FPrdcPisAliqEnt: Currency;
    FPrdcCofinsAliqEnt: Currency;
    FPrdcAlterarVenda: String;
    FPrdcSelecionado: String;

    FPrdcDescricaoCusto1: String;
    FPrdcTipoCusto1: String;
    FPrdcValorCusto1: Extended;
    FPrdcTotalCusto1: Extended;
    FPrdcFormulaCusto1: Integer;

    FPrdcDescricaoCusto2: String;
    FPrdcTipoCusto2: String;
    FPrdcValorCusto2: Extended;
    FPrdcTotalCusto2: Extended;
    FPrdcFormulaCusto2: Integer;

    FPrdcDescricaoCusto3: String;
    FPrdcTipoCusto3: String;
    FPrdcValorCusto3: Extended;
    FPrdcTotalCusto3: Extended;
    FPrdcFormulaCusto3: Integer;

    FPrdcDescricaoVenda1: String;
    FPrdcTipoVenda1: String;
    FPrdcValorVenda1: Extended;
    FPrdcTotalVenda1: Extended;
    FPrdcFormulaVenda1: Integer;

    FPrdcDescricaoVenda2: String;
    FPrdcTipoVenda2: String;
    FPrdcValorVenda2: Extended;
    FPrdcTotalVenda2: Extended;
    FPrdcFormulaVenda2: Integer;

    FPrdcDescricaoVenda3: String;
    FPrdcTipoVenda3: String;
    FPrdcValorVenda3: Extended;
    FPrdcTotalVenda3: Extended;
    FPrdcFormulaVenda3: Integer;


    FPrdcComposicaoPreco: TProdutoComposicaoPreco;
  Published
    destructor Destroy; override;
    property PrdcEmpresa: Integer read FPrdcEmpresa write FPrdcEmpresa;
    property PrdcProduto: Integer read FPrdcProduto write FPrdcProduto;
    property PrdcSequencia: Integer read FPrdcSequencia write FPrdcSequencia;
    property PrdcDtMovimento: TDate read FPrdcDtMovimento write FPrdcDtMovimento;
    property PrdcFornecedor: Integer read FPrdcFornecedor write FPrdcFornecedor;
    property PrdcPrecoCusto: Currency read FPrdcPrecoCusto write FPrdcPrecoCusto;
    property PrdcCustoAdicional: Currency read FPrdcCustoAdicional write FPrdcCustoAdicional;
    property PrdcLucro: Currency read FPrdcLucro write FPrdcLucro;
    property PrdcPrecoVenda: Currency read FPrdcPrecoVenda write FPrdcPrecoVenda;
    property PrdcOrigem: String read FPrdcOrigem write FPrdcOrigem;
    property PrdcOrigemId: Integer read FPrdcOrigemId write FPrdcOrigemId;
    property PrdcOrigemItem: Integer read FPrdcOrigemItem write FPrdcOrigemItem;
    property PrdcAlterarPreco: String read FPrdcAlterarPreco write FPrdcAlterarPreco;
    property PrdcSelecionado: String read FPrdcSelecionado write FPrdcSelecionado;
    property PrdcPrecoVendaNovo: Currency read FPrdcPrecoVendaNovo write FPrdcPrecoVendaNovo;
    property PrdcPrecoCustoNovo: Currency read FPrdcPrecoCustoNovo write FPrdcPrecoCustoNovo;
    property PrdcPrecoVendaSug: Currency read FPrdcPrecoVendaSug write FPrdcPrecoVendaSug;
    property PrdcLucroNovo: Currency read FPrdcLucroNovo write FPrdcLucroNovo;
    property PrdcMarkupNovo: Currency read FPrdcMarkupNovo write FPrdcMarkupNovo;
    property PrdcMargemNovo: Currency read FPrdcMargemNovo write FPrdcMargemNovo;
    property PrdcPontoEquilibrio: Currency read FPrdcPontoEquilibrio write FPrdcPontoEquilibrio;
    property PrdcPrecoCustoLiq: Currency read FPrdcPrecoCustoLiq write FPrdcPrecoCustoLiq;
    property PrdcGondola: String read FPrdcGondola write FPrdcGondola;
    property PrdcPrecoCustoCompra: Currency read FPrdcPrecoCustoCompra write FPrdcPrecoCustoCompra;
    property PrdcUnCompra: String read FPrdcUnCompra write FPrdcUnCompra;
    property PrdcCustoUn: Currency read FPrdcCustoUn write FPrdcCustoUn;
    property PrdcValorSt: Currency read FPrdcValorSt write FPrdcValorSt;
    property PrdcBcSt: Currency read FPrdcBcSt write FPrdcBcSt;
    property PrdcBcFcpSt: Currency read FPrdcBcFcpSt write FPrdcBcFcpSt;
    property PrdcValorFcpSt: Currency read FPrdcValorFcpSt write FPrdcValorFcpSt;
    property PrdcBaseCusto: String read FPrdcBaseCusto write FPrdcBaseCusto;
    property PrdcBaseCustoValor: Currency read FPrdcBaseCustoValor write FPrdcBaseCustoValor;
    property PrdcTipoDescCusto: String read FPrdcTipoDescCusto write FPrdcTipoDescCusto;
    property PrdcDescontoCusto: Currency read FPrdcDescontoCusto write FPrdcDescontoCusto;
    property PrdcDescCustoValor: Currency read FPrdcDescCustoValor write FPrdcDescCustoValor;
    property PrdcTipoDespCusto: String read FPrdcTipoDespCusto write FPrdcTipoDespCusto;
    property PrdcDespesasCusto: Currency read FPrdcDespesasCusto write FPrdcDespesasCusto;
    property PrdcDespCustoValor: Currency read FPrdcDespCustoValor write FPrdcDespCustoValor;
    property PrdcTipoStCusto: String read FPrdcTipoStCusto write FPrdcTipoStCusto;
    property PrdcIcmsStCusto: Currency read FPrdcIcmsStCusto write FPrdcIcmsStCusto;
    property PrdcIcmsStCustoValor: Currency read FPrdcIcmsStCustoValor write FPrdcIcmsStCustoValor;
    property PrdcTipoIpiCusto: String read FPrdcTipoIpiCusto write FPrdcTipoIpiCusto;
    property PrdcIpiCusto: Currency read FPrdcIpiCusto write FPrdcIpiCusto;
    property PrdcIpiCustoValor: Currency read FPrdcIpiCustoValor write FPrdcIpiCustoValor;
    property PrdcTipoFcpCusto: String read FPrdcTipoFcpCusto write FPrdcTipoFcpCusto;
    property PrdcFcpStCusto: Currency read FPrdcFcpStCusto write FPrdcFcpStCusto;
    property PrdcFcpStCustoValor: Currency read FPrdcFcpStCustoValor write FPrdcFcpStCustoValor;
    property PrdcBasePreco: String read FPrdcBasePreco write FPrdcBasePreco;
    property PrdcTipoDescontoPreco: String read FPrdcTipoDescPreco write FPrdcTipoDescPreco;
    property PrdcDescontoPreco: Currency read FPrdcDescontoPreco write FPrdcDescontoPreco;
    property PrdcDescPrecoValor: Currency read FPrdcDescPrecoValor write FPrdcDescPrecoValor;
    property PrdcTipoImpostoPreco: String read FPrdcTipoImpostoPreco write FPrdcTipoImpostoPreco;
    property PrdcImpostosPreco: Currency read FPrdcImpostosPreco write FPrdcImpostosPreco;
    property PrdcImpostoPrecoValor: Currency read FPrdcImpostoPrecoValor write FPrdcImpostoPrecoValor;
    property PrdcTipoDespesasPreco: String read FPrdcTipoDespesasPreco write FPrdcTipoDespesasPreco;
    property PrdcDespesasPreco: Currency read FPrdcDespesasPreco write FPrdcDespesasPreco;
    property PrdcDespPrecoValor: Currency read FPrdcDespPrecoValor write FPrdcDespPrecoValor;
    property PrdcTipoComissaoVenda: String read FPrdcTipoComissaoVenda write FPrdcTipoComissaoVenda;
    property PrdcComissaoVenda: Currency read FPrdcComissaoVenda write FPrdcComissaoVenda;
    property PrdcComissaoVendaValor: Currency read FPrdcComissaoVendaValor write FPrdcComissaoVendaValor;
    property PrdcTipoLucroDesejado: String read FPrdcTipoLucroDesejado write FPrdcTipoLucroDesejado;
    property PrdcLucroDesejado: Currency read FPrdcLucroDesejado write FPrdcLucroDesejado;
    property PrdcLucroValor: Currency read FPrdcLucroValor write FPrdcLucroValor;
    property PrdcTipoCalculo: String read FPrdcTipoCalculo write FPrdcTipoCalculo;
    property PrdcTipoImpostoCusto: String read FPrdcTipoImpostoCusto write FPrdcTipoImpostoCusto;
    property PrdcImpostoCusto: Currency read FPrdcImpostoCusto write FPrdcImpostoCusto;
    property PrdcImpostoCustoValor: Currency read FPrdcImpostoCustoValor write FPrdcImpostoCustoValor;
    property PrdcTipoIcmsVenda: String read FPrdcTipoIcmsVenda write FPrdcTipoIcmsVenda;
    property PrdcIcmsVenda: Currency read FPrdcIcmsVenda write FPrdcIcmsVenda;
    property PrdcIcmsVendaValor: Currency read FPrdcIcmsVendaValor write FPrdcIcmsVendaValor;
    property PrdcCasasDecimais: Integer read FPrdcCasasDecimais write FPrdcCasasDecimais;
    property PrdcMoeda: Integer read FPrdcMoeda write FPrdcMoeda;
    property PrdcVariacao: Integer read FPrdcVariacao write FPrdcVariacao;
    property PrdcIcmsCompra: Currency read FPrdcIcmsCompra write FPrdcIcmsCompra;
    property PrdcIcmsCompraValor: Currency read FPrdcIcmsCompraValor write FPrdcIcmsCompraValor;
    property PrdcBCIcmsCompraValor: Currency read FPrdcBCIcmsCompraValor write FPrdcBCIcmsCompraValor;
    property PrdcPisCompra: Currency read FPrdcPisCompra write FPrdcPisCompra;
    property PrdcPisCompraValor: Currency read FPrdcPisCompraValor write FPrdcPisCompraValor;
    property PrdcTipoPisVenda: String read FPrdcTipoPisVenda write FPrdcTipoPisVenda;
    property PrdcPisVenda: Currency read FPrdcPisVenda write FPrdcPisVenda;
    property PrdcPisVendaValor: Currency read FPrdcPisVendaValor write FPrdcPisVendaValor;
    property PrdcCofinsCompra: Currency read FPrdcCofinsCompra write FPrdcCofinsCompra;
    property PrdcCofinsCompraValor: Currency read FPrdcCofinsCompraValor write FPrdcCofinsCompraValor;
    property PrdcTipoCofinsVenda: String read FPrdcTipoCofinsVenda write FPrdcTipoCofinsVenda;
    property PrdcCofinsVenda: Currency read FPrdcCofinsVenda write FPrdcCofinsVenda;
    property PrdcCofinsVendaValor: Currency read FPrdcCofinsVendaValor write FPrdcCofinsVendaValor;
    property PrdcTipoBCIcmsCompra: String read FPrdcTipoBCIcmsCompra write FPrdcTipoBCIcmsCompra;
    property PrdcFormulaBCICMS: Integer read FPrdcFormulaBCICMS write FPrdcFormulaBCICMS;
    property PrdcTipoIcmsCompra: String read FPrdcTipoIcmsCompra write FPrdcTipoIcmsCompra;
    property PrdcTipoPisCompra: String read FPrdcTipoPisCompra write FPrdcTipoPisCompra;
    property PrdcTipoCofinsCompra: String read FPrdcTipoCofinsCompra write FPrdcTipoCofinsCompra;
    property PrdcPrecoCompra: Currency read FPrdcPrecoCompra write FPrdcPrecoCompra;
    property PrdcCustoContabil: Currency read FPrdcCustoContabil write FPrdcCustoContabil;
    property PrdcCustoAquisicao: Currency read FPrdcCustoAquisicao write FPrdcCustoAquisicao;
    property PrdcTotalImpostos: Currency read FPrdcTotalImpostos write FPrdcTotalImpostos;
    property PrdcBasePrecoValor: Currency read FPrdcBasePrecoValor write FPrdcBasePrecoValor;
    property PrdcUfCompra: String read FPrdcUfCompra write FPrdcUfCompra;
    property PrdcEstadoCompra: Integer read FPrdcEstadoCompra write FPrdcEstadoCompra;
    property PrdcIcmsAliqEnt: Currency read FPrdcIcmsAliqEnt write FPrdcIcmsAliqEnt;
    property PrdcBCIcmsEnt: Currency read FPrdcBCIcmsEnt write FPrdcBCIcmsEnt;
    property PrdcPisAliqEnt: Currency read FPrdcPisAliqEnt write FPrdcPisAliqEnt;
    property PrdcCofinsAliqEnt: Currency read FPrdcCofinsAliqEnt write FPrdcCofinsAliqEnt;
    property PrdcAlterarVenda: String read FPrdcAlterarVenda write FPrdcAlterarVenda;
    property PrdcComposicaoPreco: TProdutoComposicaoPreco read FPrdcComposicaoPreco write FPrdcComposicaoPreco;

    property PrdcDescricaoCusto1: String read FPrdcDescricaoCusto1 write FPrdcDescricaoCusto1;
    property PrdcTipoCusto1: String read FPrdcTipoCusto1 write FPrdcTipoCusto1;
    property PrdcValorCusto1: Extended read FPrdcValorCusto1 write FPrdcValorCusto1;
    property PrdcTotalCusto1: Extended read FPrdcTotalCusto1 write FPrdcTotalCusto1;
    property PrdcFormulaCusto1: Integer read FPrdcFormulaCusto1 write FPrdcFormulaCusto1;

    property PrdcDescricaoCusto2: String read FPrdcDescricaoCusto2 write FPrdcDescricaoCusto2;
    property PrdcTipoCusto2: String read FPrdcTipoCusto2 write FPrdcTipoCusto2;
    property PrdcValorCusto2: Extended read FPrdcValorCusto2 write FPrdcValorCusto2;
    property PrdcTotalCusto2: Extended read FPrdcTotalCusto2 write FPrdcTotalCusto2;
    property PrdcFormulaCusto2: Integer read FPrdcFormulaCusto2 write FPrdcFormulaCusto2;

    property PrdcDescricaoCusto3: String read FPrdcDescricaoCusto3 write FPrdcDescricaoCusto3;
    property PrdcTipoCusto3: String read FPrdcTipoCusto3 write FPrdcTipoCusto3;
    property PrdcValorCusto3: Extended read FPrdcValorCusto3 write FPrdcValorCusto3;
    property PrdcTotalCusto3: Extended read FPrdcTotalCusto3 write FPrdcTotalCusto3;
    property PrdcFormulaCusto3: Integer read FPrdcFormulaCusto3 write FPrdcFormulaCusto3;

    property PrdcDescricaoVenda1: String read FPrdcDescricaoVenda1 write FPrdcDescricaoVenda1;
    property PrdcTipoVenda1: String read FPrdcTipoVenda1 write FPrdcTipoVenda1;
    property PrdcValorVenda1: Extended read FPrdcValorVenda1 write FPrdcValorVenda1;
    property PrdcTotalVenda1: Extended read FPrdcTotalVenda1 write FPrdcTotalVenda1;
    property PrdcFormulaVenda1: Integer read FPrdcFormulaVenda1 write FPrdcFormulaVenda1;

    property PrdcDescricaoVenda2: String read FPrdcDescricaoVenda2 write FPrdcDescricaoVenda2;
    property PrdcTipoVenda2: String read FPrdcTipoVenda2 write FPrdcTipoVenda2;
    property PrdcValorVenda2: Extended read FPrdcValorVenda2 write FPrdcValorVenda2;
    property PrdcTotalVenda2: Extended read FPrdcTotalVenda2 write FPrdcTotalVenda2;
    property PrdcFormulaVenda2: Integer read FPrdcFormulaVenda2 write FPrdcFormulaVenda2;

    property PrdcDescricaoVenda3: String read FPrdcDescricaoVenda3 write FPrdcDescricaoVenda3;
    property PrdcTipoVenda3: String read FPrdcTipoVenda3 write FPrdcTipoVenda3;
    property PrdcValorVenda3: Extended read FPrdcValorVenda3 write FPrdcValorVenda3;
    property PrdcTotalVenda3: Extended read FPrdcTotalVenda3 write FPrdcTotalVenda3;
    property PrdcFormulaVenda3: Integer read FPrdcFormulaVenda3 write FPrdcFormulaVenda3;


    // Custo de Produtos
    class function SequencialProdutoCusto(pProduto: integer; pTransacao: TFDTransaction): integer;
    class procedure AtualizarCustoComposicao(pInsumo: Integer; pTransacao: TFDTransaction);
    class procedure AbrirQueryListaCusto(pProduto: integer);
    class function RetornarUltimoCustoFornecedor(pProduto, pFornecedor: integer; pUn: string; pData: TDate; pTransacao: TFDTransaction): Currency;
//    class procedure AbrirTelaCustoProduto(pQueryCusto: TFDQuery);
    class procedure AbrirTelaCustoProduto(pProduto, pEmpresa, pSeq: Integer);
    class procedure ExcluirCustoProduto(pOrigem: string; pidOrigem: integer; pTransacao: TFDTransaction);

    class function RetornarCustoProduto(pEmpresa, pProduto, pSeq: integer; pTransacao: TFDTransaction): TProdutoCusto;

    procedure AbrirQuery(pAbertura: TParametro);
    procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
    procedure FinalizarCadastro(Botao, Acao: string);
    procedure AtualizarCustoVenda(pTransacao: TFDTransaction);
    procedure AtualizarStatus();
    procedure IncluirProdutoCusto(pTransacao: TFDTransaction);
    procedure CarregarComposicaoCusto();
    procedure CarregarPrecosProdutoAtual();
    procedure CalcularCusto(pTransacao: TFDTransaction; pCalcularVenda: Boolean);
    function RetornarValorFormula(pFormula: Integer; pTransacao: TFDTransaction): Currency;
    procedure Copy(Source: TProdutoCusto);

  End;


implementation

{ TProdutoCusto }

uses UDMProdutoComposicaoPreco, UClassProdutoTributacao, UClassFormula,
  UDMProdutoCusto, UClassProdutoPreco, uDMProdutoPreco;

procedure TProdutoCusto.AbrirQuery(pAbertura: TParametro);
begin
  if Assigned(pAbertura.pTransacao) then
  begin
    DMProdutoCusto.fdqryTB_PRODUTO_CUSTO.Transaction := pAbertura.pTransacao;
  end
  else
  begin
    DMProdutoCusto.fdqryTB_PRODUTO_CUSTO.Transaction := DMProduto.fdtrnsProduto;
  end;
  DMProdutoCusto.fdqryTB_PRODUTO_CUSTO.Close;
  DMProdutoCusto.fdqryTB_PRODUTO_CUSTO.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProdutoCusto.fdqryTB_PRODUTO_CUSTO.ParamByName('prdc_produto').AsInteger := pAbertura.pInteger01;
  DMProdutoCusto.fdqryTB_PRODUTO_CUSTO.ParamByName('prdc_sequencia').AsInteger := pAbertura.pInteger02;
  DMProdutoCusto.fdqryTB_PRODUTO_CUSTO.Open;
end;

class procedure TProdutoCusto.AbrirQueryListaCusto(pProduto: integer);
begin
  DMProdutoCusto.fdqryLISTA_PRODUTO_CUSTO.Close;
  DMProdutoCusto.fdqryLISTA_PRODUTO_CUSTO.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProdutoCusto.fdqryLISTA_PRODUTO_CUSTO.ParamByName('prdc_produto').AsInteger := pProduto;
  DMProdutoCusto.fdqryLISTA_PRODUTO_CUSTO.Open;
end;

class procedure TProdutoCusto.AbrirTelaCustoProduto(pProduto, pEmpresa,
  pSeq: Integer);
begin

end;

//class procedure TProdutoCusto.AbrirTelaCustoProduto(pQueryCusto: TFDQuery);
//var
//  vProduto: TProduto;
//begin
//  DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECO.Open;
//  DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECO.EmptyDataSet;
//  DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECO.Insert;
//  with pQueryCusto do
//  begin
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRDP_BASE_CUSTO.AsString           := FieldByName('PRDC_BASE_CUSTO').AsString;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRDP_BASE_CUSTO_VALOR.AsString     := FieldByName('PRDC_BASE_CUSTO_VALOR').AsString;
//
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRDP_TIPO_DESC_CUSTO.AsString      := FieldByName('PRDC_TIPO_DESC_CUSTO').AsString;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRDP_DESCONTO_CUSTO.AsExtended     := FieldByName('PRDC_DESCONTO_CUSTO').AsExtended;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRDP_TIPO_DESP_CUSTO.AsString      := FieldByName('PRDC_TIPO_DESP_CUSTO').AsString;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRDP_DESPESAS_CUSTO.AsExtended     := FieldByName('PRDC_DESPESAS_CUSTO').AsExtended;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRDP_TIPO_ST_CUSTO.AsString        := FieldByName('PRDC_TIPO_ST_CUSTO').AsString;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRDP_ICMS_ST_CUSTO.AsExtended      := FieldByName('PRDC_ICMS_ST_CUSTO').AsExtended;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRDP_TIPO_IPI_CUSTO.AsString       := FieldByName('PRDC_TIPO_IPI_CUSTO').AsString;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRDP_IPI_CUSTO.AsExtended          := FieldByName('PRDC_IPI_CUSTO').AsExtended;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRDP_TIPO_FCP_CUSTO.AsString       := FieldByName('PRDC_TIPO_FCP_CUSTO').AsString;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRDP_FCP_ST_CUSTO.AsExtended       := FieldByName('PRDC_FCP_ST_CUSTO').AsExtended;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRDP_TIPO_ICMS_COMPRA.AsString       := FieldByName('PRDC_TIPO_ICMS_COMPRA').AsString;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRDP_ICMS_COMPRA.AsExtended       := FieldByName('PRDC_ICMS_COMPRA').AsExtended;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRDP_TIPO_PIS_COMPRA.AsString       := FieldByName('PRDC_TIPO_PIS_COMPRA').AsString;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRDP_PIS_COMPRA.AsExtended       := FieldByName('PRDC_PIS_COMPRA').AsExtended;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRDP_TIPO_COFINS_COMPRA.AsString       := FieldByName('PRDC_TIPO_COFINS_COMPRA').AsString;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRDP_COFINS_COMPRA.AsExtended       := FieldByName('PRDC_COFINS_COMPRA').AsExtended;
//
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRDP_BASE_PRECO.AsString           := FieldByName('PRDC_BASE_PRECO').AsString;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRDP_DESCONTO_PRECO.AsExtended     := FieldByName('PRDC_DESCONTO_PRECO').AsExtended;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRDP_IMPOSTOS_PRECO.AsExtended     := FieldByName('PRDC_IMPOSTOS_PRECO').AsExtended;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRDP_DESPESAS_PRECO.AsExtended     := FieldByName('PRDC_DESPESAS_PRECO').AsExtended;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRDP_COMISSAO_VENDA.AsExtended     := FieldByName('PRDC_COMISSAO_VENDA').AsExtended;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRDP_LUCRO_DESEJADO.AsExtended     := FieldByName('PRDC_LUCRO_DESEJADO').AsExtended;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRDP_TIPO_CALCULO.AsString         := FieldByName('PRDC_TIPO_CALCULO').AsString;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRDP_TIPO_IMPOSTO_CUSTO.AsString   := FieldByName('PRDC_TIPO_IMPOSTO_CUSTO').AsString;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRDP_IMPOSTO_CUSTO.AsExtended      := FieldByName('PRDC_IMPOSTO_CUSTO').AsExtended;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRDP_ICMS_VENDA.AsExtended         := FieldByName('PRDC_ICMS_VENDA').AsExtended;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRDP_PIS_VENDA.AsExtended          := FieldByName('PRDC_PIS_VENDA').AsExtended;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRDP_COFINS_VENDA.AsExtended       := FieldByName('PRDC_COFINS_VENDA').AsExtended;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRDP_CASAS_DECIMAIS.AsInteger      := FieldByName('PRDC_CASAS_DECIMAIS').AsInteger;
//
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRDP_PRODUTO.AsInteger             := FieldByName('PRDC_PRODUTO').AsInteger;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRD_PRECO_CUSTO.AsCurrency         := FieldByName('PRDC_PRECO_CUSTO').AsCurrency;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRD_PRECO_VENDA.AsCurrency         := FieldByName('PRDC_PRECO_VENDA').AsCurrency;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRD_UN_VENDA.AsString              := FieldByName('PRDC_UN_COMPRA').AsString;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRD_PRECO_CUSTO_LIQ.AsCurrency     := FieldByName('PRDC_PRECO_CUSTO_LIQ').AsCurrency;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRD_LUCRO.AsCurrency               := FieldByName('PRDC_LUCRO').AsCurrency;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRD_CUSTO_NOVO.AsCurrency          := FieldByName('PRDC_PRECO_CUSTO_NOVO').AsCurrency;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRD_VENDA_NOVO.AsCurrency          := FieldByName('PRDC_PRECO_VENDA_NOVO').AsCurrency;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRD_MARKUP_NOVO.AsCurrency         := FieldByName('PRDC_LUCRO_NOVO').AsCurrency;
//
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOBASE_CUSTO_VALOR.AsCurrency        := FieldByName('PRDC_BASE_CUSTO_VALOR').AsCurrency;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECODESCONTO_CUSTO_VALOR.AsCurrency    := FieldByName('PRDC_DESC_CUSTO_VALOR').AsCurrency;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECODESPESAS_CUSTO_VALOR.AsCurrency    := FieldByName('PRDC_DESP_CUSTO_VALOR').AsCurrency;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOIMPOSTO_CUSTO_VALOR.AsCurrency     := FieldByName('PRDC_IMPOSTO_CUSTO_VALOR').AsCurrency;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOST_CUSTO_VALOR.AsCurrency          := FieldByName('PRDC_ICMS_ST_CUSTO_VALOR').AsCurrency;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOIPI_CUSTO_VALOR.AsCurrency         := FieldByName('PRDC_IPI_CUSTO_VALOR').AsCurrency;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOFCPST_CUSTO_VALOR.AsCurrency       := FieldByName('PRDC_FCP_ST_CUSTO_VALOR').AsCurrency;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOICMS_COMPRA_VALOR.AsCurrency       := FieldByName('PRDC_ICMS_ST_CUSTO_VALOR').AsCurrency;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPIS_COMPRA_VALOR.AsCurrency         := FieldByName('PRDC_PIS_COMPRA_VALOR').AsCurrency;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOCOFINS_COMPRA_VALOR.AsCurrency      := FieldByName('PRDC_COFINS_COMPRA_VALOR').AsCurrency;
//
//
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOBASE_PRECO_VALOR.AsCurrency        := FieldByName('PRDC_BASE_PRECO_VALOR').AsCurrency;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOICMS_VENDA_VALOR.AsCurrency        := FieldByName('PRDC_ICMS_VENDA_VALOR').AsCurrency;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPIS_VENDA_VALOR.AsCurrency         := FieldByName('PRDC_PIS_VENDA_VALOR').AsCurrency;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOCOFINS_VENDA_VALOR.AsCurrency      := FieldByName('PRDC_COFINS_VENDA_VALOR').AsCurrency;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOIMPOSTO_PRECO_VALOR.AsCurrency     := FieldByName('PRDC_IMPOSTO_PRECO_VALOR').AsCurrency;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECODESPESAS_PRECO_VALOR.AsCurrency    := FieldByName('PRDC_DESP_PRECO_VALOR').AsCurrency;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOCOMISSAO_PRECO_VALOR.AsCurrency    := FieldByName('PRDC_COMISSAO_VENDA_VALOR').AsCurrency;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOLUCRO_VALOR.AsCurrency             := FieldByName('PRDC_LUCRO_NOVO').AsCurrency;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRECO_SUGERIDO_VALOR.AsCurrency    := FieldByName('PRDC_PRECO_VENDA_SUG').AsCurrency;
//  end;
//
//  // Dados do produto (outra query)
//  with DMProduto.fdqryTB_PRODUTO do
//  begin
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRD_CODIGO.AsString     := FieldByName('PRD_CODIGO').AsString;
//    DMProdutoComposicaoPreco.fdmtbTB_PRODUTO_COMP_PRECOPRD_DESCRICAO.AsString  := FieldByName('PRD_DESCRICAO').AsString;
//  end;
//end;

class procedure TProdutoCusto.AtualizarCustoComposicao(pInsumo: Integer;
  pTransacao: TFDTransaction);
var
Query, Produto: TFDQuery;
objProduto: TProduto;
begin
  Query   := TFDQuery.Create(nil);
  Produto := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;

    Produto.Connection := DMBase.fdconBase;
    Produto.Transaction := pTransacao;

    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select distinct prdc_produto from tb_produto_composicao  ');
    Query.SQL.Add(' where                                       ');
    Query.SQL.Add('     prdc_materia_prima = :prdc_materia_prima');
    Query.ParamByName('prdc_materia_prima').AsInteger := pInsumo;
    Query.open;

    if Query.RecordCount = 0 then
      Exit;

    Query.first;
    while not Query.eof do
    begin
      try
        objProduto := UClassProduto.RetornarDadosProduto(Query.FieldByName('prdc_produto').AsInteger);
        Produto.Close;
        Produto.SQL.Clear;
        Produto.SQL.Add(' update TB_PRODUTO set                          ');
        Produto.SQL.Add('    PRD_LUCRO = :PRD_LUCRO,                     ');
        Produto.SQL.Add('    PRD_PRECO_CUSTO  = :PRD_PRECO_CUSTO         ');
        Produto.SQL.Add(' where        ');
        Produto.SQL.Add('      (PRD_ID = :PRD_ID)                        ');
        Produto.ParamByName('PRD_ID').AsInteger := Query.FieldByName('prdc_produto').AsInteger;
        Produto.ParamByName('PRD_PRECO_CUSTO').AsCurrency := TProdutoComposicao.RetornarValorComposicao(Query.FieldByName('prdc_produto').AsInteger,
        pTransacao);
        Produto.ParamByName('PRD_LUCRO').AsCurrency := TProdutoPreco.CalcularLucro(ObjProduto.PRDMOEDA, Produto.ParamByName('PRD_PRECO_CUSTO').AsCurrency, objProduto.PrdPrecoVenda);
        Produto.ExecSQL;

        Query.next;
      finally
        FreeAndNil(objProduto);
      end;
    end;
  finally
    FreeAndNil(Query);
    FreeAndNil(Produto);
  end;
end;

procedure TProdutoCusto.AtualizarCustoVenda(pTransacao: TFDTransaction);
var
  Query: TFDQuery;
  proximo_id: integer;
  vProdutoUnidade: TProdutoUnidade;
  vProduto: TProduto;
begin
  // Verificar se UN ? principal ou de conversão
  vProdutoUnidade := UClassProduto.RetornarDadosProdutoUnidade(PrdcProduto, PrdcUNCompra);

  vProduto := uClassProduto.RetornarDadosProduto(PrdcProduto);

  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    if (PrdcVariacao > 0) then
    begin
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' update TB_PRODUTO_VARIACAO                  ');
      Query.SQL.Add(' set                                         ');
      Query.SQL.Add('     PRV_PRECO = :PRV_PRECO                  ');
      Query.SQL.Add(' where                                       ');
      Query.SQL.Add('       (PRV_ID = :PRV_ID)              ');

      Query.ParamByName('PRV_ID').AsInteger := PrdcVariacao;
      Query.ParamByName('PRV_PRECO').AsCurrency := TGlobal.GetInstance.Arredondar(PrdcPrecoVendaNovo, 2);
      Query.ExecSQL;
    end;

    if (vProdutoUnidade.PrduSequencia > 0) then
    begin
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' update TB_PRODUTO_UNIDADE                   ');
      Query.SQL.Add(' set                                         ');
      Query.SQL.Add('     PRDU_PRECO_COMPRA = :PRDU_PRECO_COMPRA, ');
      Query.SQL.Add('     PRDU_PRECO_CUSTO = :PRDU_PRECO_CUSTO,   ');
      Query.SQL.Add('     PRDU_LUCRO = :PRDU_LUCRO                ');
      Query.SQL.Add(' where                                       ');
      Query.SQL.Add('       (PRDU_PRODUTO = :PRDU_PRODUTO) and    ');
      Query.SQL.Add('       (PRDU_SEQUENCIA = :PRDU_SEQUENCIA)    ');

      Query.ParamByName('PRDU_PRODUTO').AsInteger := vProdutoUnidade.PrduProduto;
      Query.ParamByName('PRDU_SEQUENCIA').AsInteger := vProdutoUnidade.PrduSequencia;
      Query.ParamByName('PRDU_PRECO_COMPRA').AsCurrency := PrdcPrecoCustoCompra;
      Query.ParamByName('PRDU_PRECO_CUSTO').AsCurrency := PrdcCustoUN;
      Query.ParamByName('PRDU_LUCRO').AsCurrency := TGlobal.GetInstance.Arredondar(TProdutoPreco.CalcularLucro(PrdcMoeda,
                                                                                                               PrdcCustoUN,
                                                                                                               vProdutoUnidade.PrduPrecoVenda), 2);
      Query.ExecSQL;
    end;

//    if not(DMProdutoConf.fdqryTB_PRODUTO_CONF.active) then
//        TProdutoConf.AbrirQuery;


      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('     update or insert into TB_PRODUTO_PRECO (PRDP_PRODUTO,                 ');
      Query.SQL.Add('                                             PRDP_EMPRESA,                 ');
      Query.SQL.Add('                                             PRDP_CUSTO_AQUISICAO,         ');
      Query.SQL.Add('                                             PRDP_CUSTO_CONTABIL,          ');
      Query.SQL.Add('                                             PRDP_CUSTO_TOTAL,             ');
      Query.SQL.Add('                                             PRDP_MARKUP,                  ');

      if (PrdcAlterarVenda = 'S') or (PrdcAlterarVenda = 'G') then
        Query.SQL.Add('                                           PRDP_PRECO_VENDA,             ');

//      if (vProduto.PrdPrecoMinimoPerc > 0) then
//      begin
//        Query.SQL.Add('                                           PRDP_PRECO_MINIMO,            ');
//        Query.SQL.Add('                                           PRDP_PRECO_MINIMO_PERC,       ');
//      end;

      Query.SQL.Add('                                             PRDP_PRECO_COMPRA)            ');
      Query.SQL.Add('     values (:PRDP_PRODUTO,                                                ');
      Query.SQL.Add('             :PRDP_EMPRESA,                                                ');
      Query.SQL.Add('             :PRDP_CUSTO_AQUISICAO,                                        ');
      Query.SQL.Add('             :PRDP_CUSTO_CONTABIL,                                         ');
      Query.SQL.Add('             :PRDP_CUSTO_TOTAL,                                            ');
      Query.SQL.Add('             :PRDP_MARKUP,                                                 ');

      if (PrdcAlterarVenda = 'S') or (PrdcAlterarVenda = 'G') then
        Query.SQL.Add('             :PRDP_PRECO_VENDA,                                          ');

//      if (vProduto.PrdPrecoMinimoPerc > 0) then
//      begin
//        Query.SQL.Add('             :PRDP_PRECO_MINIMO,                                         ');
//        Query.SQL.Add('             :PRDP_PRECO_MINIMO_PERC,                                      ');
//      end;

      Query.SQL.Add('             :PRDP_PRECO_COMPRA)                                           ');
      Query.SQL.Add('     matching (PRDP_PRODUTO, PRDP_EMPRESA)                                 ');

      Query.ParamByName('PRDP_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('PRDP_PRODUTO').AsInteger := PrdcProduto;
      Query.ParamByName('PRDP_CUSTO_TOTAL').AsCurrency := PrdcPrecoCustoNovo;
      Query.ParamByName('PRDP_CUSTO_AQUISICAO').AsCurrency := PrdcCustoAquisicao;
      Query.ParamByName('PRDP_CUSTO_CONTABIL').AsCurrency := PrdcCustoContabil;
      Query.ParamByName('PRDP_PRECO_COMPRA').AsCurrency := PrdcPrecoCompra;
      if (PrdcAlterarVenda = 'S') or (PrdcAlterarVenda = 'G') then
        Query.ParamByName('PRDP_PRECO_VENDA').AsCurrency := PrdcPrecoVendaNovo;
      Query.ParamByName('PRDP_MARKUP').AsCurrency := PrdcLucroNovo;

//      if (vProduto.PrdPrecoMinimoPerc > 0) then
//      begin
//        Query.ParamByName('PRDP_PRECO_MINIMO').AsCurrency := PrdcPrecoVendaNovo * vProduto.PrdPrecoMinimoPerc / 100;
//        Query.ParamByName('PRDP_PRECO_MINIMO_PERC').AsCurrency := vProduto.PrdPrecoMinimoPerc;
//      end;

      Query.ExecSQL;

      // atualizar a ultima alteracao do produto lucas 26/12/25
      //tava atualizando de todos produtos (burrice) nao filtrava o produto
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' update TB_PRODUTO set                            ');
      Query.SQL.Add('    PRD_DT_ULTIMO_LANCAMENTO  = :PRD_DT_ULTIMO_LANCAMENTO, ');
      Query.SQL.Add('    PRD_ULTIMA_ALTERACAO  = :PRD_ULTIMA_ALTERACAO ');
      Query.SQL.Add('    where PRD_ID  = :PRD_ID ');
      Query.ParamByName('PRD_ULTIMA_ALTERACAO').asDateTime := Now;
      Query.ParamByName('PRD_DT_ULTIMO_LANCAMENTO').asDateTime := PrdcDtMovimento;
      Query.ParamByName('PRD_ID').AsInteger := PrdcProduto;
      Query.ExecSQL;



  finally
    FreeAndNil(Query);
    FreeAndNil(vProdutoUnidade);
    FreeAndNil(vProduto);
  end;
end;

procedure TProdutoCusto.AtualizarStatus;
begin
  // Valores novos
  if (PrdcPrecoVendaNovo = PrdcPrecoVenda) then
  begin
    PrdcAlterarVenda := 'N';
  end
  else
  if (PrdcPrecoVendaNovo = PrdcPrecoVendaSug) then
    PrdcAlterarVenda := 'G'
  else
    PrdcAlterarVenda := 'S';
end;

procedure TProdutoCusto.CalcularCusto(pTransacao: TFDTransaction; pCalcularVenda: Boolean);
var
  vPorcentagem, vBaseComDesconto, vBaseTemp: Currency;
  vProdutoTributo: TProdutoTributo;
  vProduto: TProduto;
  vBaseCalculoEntrada, vBaseCalculoSaida: Currency;

  vProdutoCustoPontoEQuilibrio: TProdutoCusto;
begin

  try
    vProduto :=  uClassProduto.RetornarDadosProduto(PrdcProduto);
    //PrdcCasasDecimais := vProduto.PrdCasasDecimaisPreco;

    if (PrdcCasasDecimais = 0) then
      PrdcCasasDecimais := 2;

  finally
    FreeAndNil(vProduto);
  end;

  //vProdutoTributo := TProdutoTributacao.RetornarDadosProdutoTributo(PrdcProduto);
  vProdutoTributo := UClassProdutoTributacao.RetornarDadosProdutoTributo(PrdcProduto);
  try
    PrdcDescCustoValor := 0;
    if (PrdcTipoDescCusto = 'P') and (PrdcDescontoCusto > 0) then
      PrdcDescCustoValor :=
        TGlobal.GetInstance.Arredondar((PrdcBaseCustoValor * PrdcDescontoCusto / 100),
        PrdcCasasDecimais)
    else
      PrdcDescCustoValor := PrdcDescontoCusto;

    vBaseComDesconto := PrdcBaseCustoValor - PrdcDescCustoValor;

    PrdcDespCustoValor := 0;
    if (PrdcTipoDespCusto = 'P') and (PrdcDespesasCusto > 0) then
      PrdcDespCustoValor :=
        TGlobal.GetInstance.Arredondar((vBaseComDesconto * PrdcDespesasCusto / 100), PrdcCasasDecimais)
    else
      PrdcDespCustoValor := PrdcDespesasCusto;

    PrdcImpostoCustoValor := 0;
    if (PrdcTipoImpostoCusto = 'P') and (PrdcImpostoCusto > 0) then
      PrdcImpostoCustoValor :=
        TGlobal.GetInstance.Arredondar((vBaseComDesconto * PrdcImpostoCusto / 100), PrdcCasasDecimais)
    else
      PrdcImpostoCustoValor := PrdcImpostoCusto;

    PrdcIcmsSTCustoValor := 0;
    if (PrdcTipoStCusto = 'P') and (PrdcIcmsSTCusto > 0) then
      PrdcIcmsSTCustoValor := TGlobal.GetInstance.Arredondar((vBaseComDesconto * PrdcIcmsSTCusto / 100),
                                                                             PrdcCasasDecimais)
    else
      PrdcIcmsSTCustoValor := PrdcIcmsSTCusto;

    PrdcFcpSTCustoValor := 0;
    if (PrdcTipoFCPCusto = 'P') and (PrdcFcpSTCusto > 0) then
      PrdcFcpSTCustoValor := TGlobal.GetInstance.Arredondar((vBaseComDesconto * PrdcFcpSTCusto / 100),
                                                                           PrdcCasasDecimais)
    else
      PrdcFcpSTCustoValor := PrdcFcpSTCusto;

    PrdcIpiCustoValor := 0;
    if (PrdcTipoIPICusto = 'P') and (PrdcIpiCusto > 0) then
      PrdcIpiCustoValor := TGlobal.GetInstance.Arredondar((vBaseComDesconto * PrdcIpiCusto / 100),
                                                                         PrdcCasasDecimais)
    else
    if (PrdcTipoIPICusto = 'V') then
      PrdcIpiCustoValor := PrdcIpiCusto;


    // ICMS BC------------------------------------------------------------------------
    if (PrdcTipoBCICMSCompra = 'E') then
    begin
      PrdcBCICMSCompraValor := PrdcBCICMSEnt;
    end
    else
    if (PrdcTipoBCICMSCompra = 'F') and (PrdcFormulaBCICMS > 0) then
    begin
      Self.IncluirProdutoCusto(pTransacao);
      PrdcBCICMSCompraValor := Self.RetornarValorFormula(PrdcFormulaBCICMS, pTransacao);
    end
    else
      PrdcBCICMSCompraValor := vBaseComDesconto + PrdcDespCustoValor;


    // ICMS ------------------------------------------------------------------------
    if (PrdcTipoICMSCompra = 'C') then
    begin
      PrdcICMSCompra := vProdutoTributo.PrdtIcmsAliq;
    end
    else if (PrdcTipoICMSCompra = 'E') then
    begin
      PrdcICMSCompra := PrdcICMSAliqEnt;
    end;

    PrdcICMSCompraValor := 0;
    if (MatchStr(PrdcTipoICMSCompra, ['P', 'C', 'E'])) and (PrdcICMSCompra > 0) then
      PrdcICMSCompraValor := TGlobal.GetInstance.Arredondar((PrdcBCICMSCompraValor * PrdcICMSCompra / 100),
        PrdcCasasDecimais)
    else
    if (PrdcTipoICMSCompra = 'V') then
      PrdcICMSCompraValor := PrdcICMSCompra;
    // ------------------------------------------------------------------------

    vBaseCalculoEntrada := vBaseComDesconto;

    // se exclui ICMS da bc pis cofins
    if (TGlobal.GetInstance.PcExcluirICMSBC = 'S') then
      vBaseCalculoEntrada := vBaseCalculoEntrada - PrdcICMSCompraValor;

    // se exclui ICMS ST da bc pis cofins
    if (TGlobal.GetInstance.PcExcluirICMSStBC = 'S') then
      vBaseCalculoEntrada := vBaseCalculoEntrada - PrdcIcmsSTCustoValor;

    // se exclui IPI da bc pis cofins
    if (TGlobal.GetInstance.PcExcluirIPIBC = 'S') then
      vBaseCalculoEntrada := vBaseCalculoEntrada - PrdcIpiCustoValor;

    // se Soma IPI da bc pis cofins
    if (TGlobal.GetInstance.PcSomarIPIBCPis = 'S') then
      vBaseCalculoEntrada := vBaseCalculoEntrada + PrdcIpiCustoValor;

    // se Soma ST da bc pis cofins
    if (TGlobal.GetInstance.PcSomarSTBCPis = 'S') then
      vBaseCalculoEntrada := vBaseCalculoEntrada + PrdcIcmsSTCustoValor;

    // PIS ------------------------------------------------------------------------
    if (PrdcTipoPISCompra = 'C') then
    begin
      PrdcPISCompra := vProdutoTributo.PrdtPisAliqEnt;
    end
    else if (PrdcTipoPISCompra = 'E') then
    begin
      PrdcPISCompra := PrdcPISAliqEnt;
    end;

    PrdcPISCompraValor := 0;
    if (MatchStr(PrdcTipoPISCompra, ['P', 'C', 'E'])) and (PrdcPISCompra > 0) then
      PrdcPISCompraValor := TGlobal.GetInstance.Arredondar((vBaseCalculoEntrada * PrdcPISCompra / 100),
                                                                          PrdcCasasDecimais)
    else
    if (PrdcTipoPISCompra = 'V') then
      PrdcPISCompraValor := PrdcPISCompra;
    // ------------------------------------------------------------------------

    // COFINS ------------------------------------------------------------------------
    if (PrdcTipoCOFINSCompra = 'C') then
    begin
      PrdcCOFINSCompra := vProdutoTributo.PrdtConfinsAliqEnt;
    end
    else if (PrdcTipoCOFINSCompra = 'E') then
    begin
      PrdcCOFINSCompra := PrdcCOFINSAliqEnt;
    end;
    PrdcCOFINSCompraValor := 0;
    if (MatchStr(PrdcTipoCOFINSCompra, ['P', 'C', 'E'])) and (PrdcCOFINSCompra > 0) then
      PrdcCOFINSCompraValor := TGlobal.GetInstance.Arredondar((vBaseCalculoEntrada * PrdcCOFINSCompra / 100),
                                                                             PrdcCasasDecimais)
    else
    if (PrdcTipoCOFINSCompra = 'V') then
      PrdcCOFINSCompraValor := PrdcCOFINSCompra;
    // ------------------------------------------------------------------------

    // Campo Extra 1
    PrdcTotalCusto1 := 0;
    if (Trim(PrdcDescricaoCusto1) <> EmptyStr) then
    begin
      if (PrdcTipoCusto1 = 'P') then
      begin
        PrdcTotalCusto1 := TGlobal.GetInstance.Arredondar((vBaseComDesconto * PrdcValorCusto1 / 100),
                                                                               PrdcCasasDecimais);
      end
      else
      if (PrdcTipoCusto1 = 'V') then
      begin
        PrdcTotalCusto1 := PrdcValorCusto1;
      end
      else
      if (PrdcTipoCusto1 = 'F') and (PrdcFormulaCusto1 > 0) then
      begin
        Self.IncluirProdutoCusto(pTransacao);
        PrdcTotalCusto1 := Self.RetornarValorFormula(PrdcFormulaCusto1, pTransacao);
      end;
    end;

    // Campo Extra 2
    PrdcTotalCusto2 := 0;
    if (Trim(PrdcDescricaoCusto2) <> EmptyStr) then
    begin
      if (PrdcTipoCusto2 = 'P') then
      begin
        PrdcTotalCusto2 := TGlobal.GetInstance.Arredondar((vBaseComDesconto * PrdcValorCusto2 / 100),
                                                                               PrdcCasasDecimais);
      end
      else
      if (PrdcTipoCusto2 = 'V') then
      begin
        PrdcTotalCusto2 := PrdcValorCusto2;
      end
      else
      if (PrdcTipoCusto2 = 'F') and (PrdcFormulaCusto2 > 0) then
      begin
        Self.IncluirProdutoCusto(pTransacao);
        PrdcTotalCusto2 := Self.RetornarValorFormula(PrdcFormulaCusto2, pTransacao);
      end;
    end;

    // Campo Extra 3
    PrdcTotalCusto3 := 0;
    if (Trim(PrdcDescricaoCusto3) <> EmptyStr) then
    begin
      if (PrdcTipoCusto3 = 'P') then
      begin
        PrdcTotalCusto3 := TGlobal.GetInstance.Arredondar((vBaseComDesconto * PrdcValorCusto3 / 100),
                                                                               PrdcCasasDecimais);
      end
      else
      if (PrdcTipoCusto3 = 'V') then
      begin
        PrdcTotalCusto3 := PrdcValorCusto3;
      end
      else
      if (PrdcTipoCusto3 = 'F')  and (PrdcFormulaCusto3 > 0) then
      begin
        Self.IncluirProdutoCusto(pTransacao);
        PrdcTotalCusto3 := Self.RetornarValorFormula(PrdcFormulaCusto3, pTransacao);
      end;
    end;

    PrdcCustoAquisicao := TGlobal.GetInstance.Arredondar((PrdcBaseCustoValor
                                                                           + PrdcCustoAdicional
                                                                           + PrdcDespCustoValor
                                                                           + PrdcIcmsSTCustoValor
                                                                           + PrdcImpostoCustoValor
                                                                           + PrdcIpiCustoValor
                                                                           + PrdcFcpSTCustoValor
                                                                           - PrdcDescCustoValor
                                                                           - PrdcICMSCompraValor
                                                                           - PrdcPISCompraValor
                                                                           - PrdcCOFINSCompraValor
                                                                           + PrdcTotalCusto1
                                                                           + PrdcTotalCusto2
                                                                           + PrdcTotalCusto3),
                                                                           PrdcCasasDecimais);


    if (PrdcBasePreco = 'F') then
    begin
      PrdcBasePrecoValor :=  UClassProduto.RetornarCustoMedionf(PrdcProduto);
    end
    else
    if (PrdcBasePreco = 'M') then
    begin
      PrdcBasePrecoValor :=  UClassProduto.RetornarCustoMedio(PrdcProduto);
    end
    else
      PrdcBasePrecoValor :=  PrdcCustoAquisicao;


    // ICMS ------------------------------------------------------------------------
    PrdcICMSVendaValor := 0;
    if (PrdcTipoICMSVenda = 'C') then
    begin
      PrdcICMSVenda := vProdutoTributo.PrdtIcmsAliq;
    end
    else
    if (PrdcTipoICMSVenda = 'V') then
      PrdcICMSVendaValor := PrdcICMSVenda;
    // ------------------------------------------------------------------------
    // PIS ------------------------------------------------------------------------
    PrdcPISVendaValor := 0;
    if (PrdcTipoPISVenda = 'C') then
    begin
      PrdcPISVenda := vProdutoTributo.PrdtPisAliqEnt;
    end
    else
    if (PrdcTipoPISVenda = 'V') then
      PrdcPISVendaValor := PrdcPISVenda;

    // COFINS ------------------------------------------------------------------------
    PrdcCOFINSVendaValor := 0;
    if (PrdcTipoCOFINSVenda = 'C') then
    begin
      PrdcCOFINSVenda := vProdutoTributo.PrdtConfinsAliqEnt;
    end
    else
    if (PrdcTipoCOFINSVenda = 'V') then
      PrdcCOFINSVendaValor := PrdcCOFINSVenda;
    // ------------------------------------------------------------------------

    // Despesas
    PrdcDespPrecoValor := 0;
    if (PrdcTipoDespesasPreco = 'V') then
      PrdcDespPrecoValor := PrdcDespesasPreco;


    // Impostos
    PrdcImpostoPrecoValor := 0;
    if (PrdcTipoImpostoPreco = 'V') then
      PrdcImpostoPrecoValor := PrdcImpostosPreco;

    // Comissão
    PrdcComissaoVendaValor := 0;
    if (PrdcTipoComissaoVenda = 'V') then
      PrdcComissaoVendaValor := PrdcComissaoVenda;

    // Lucro
    PrdcLucroValor := 0;
    if (PrdcTipoLucroDesejado = 'V') then
      PrdcLucroValor := PrdcLucroDesejado;

        // Campo Extra 1
    PrdcTotalVenda1 := 0;
    if (Trim(PrdcDescricaoVenda1) <> EmptyStr) then
    begin
      if (PrdcTipoVenda1 = 'P') then
      begin
        PrdcTotalVenda1 := TGlobal.GetInstance.Arredondar((PrdcPrecoVendaNovo * PrdcValorVenda1 / 100),
                                                                               PrdcCasasDecimais);
      end
      else
      if (PrdcTipoVenda1 = 'V') then
      begin
        PrdcTotalVenda1 := PrdcValorVenda1;
      end
      else
      if (PrdcTipoVenda1 = 'F')  and (PrdcFormulaVenda1 > 0) then
      begin
        Self.IncluirProdutoCusto(pTransacao);
        PrdcTotalVenda1 := Self.RetornarValorFormula(PrdcFormulaVenda1, pTransacao);
      end;
    end;

    // Campo Extra 2
    PrdcTotalVenda2 := 0;
    if (Trim(PrdcDescricaoVenda2) <> EmptyStr) then
    begin
      if (PrdcTipoVenda2 = 'P') then
      begin
        PrdcTotalVenda2 := TGlobal.GetInstance.Arredondar((PrdcPrecoVendaNovo * PrdcValorVenda2 / 100),
                                                                               PrdcCasasDecimais);
      end
      else
      if (PrdcTipoVenda2 = 'V') then
      begin
        PrdcTotalVenda2 := PrdcValorVenda2;
      end
      else
      if (PrdcTipoVenda2 = 'F') and (PrdcFormulaVenda2 > 0) then
      begin
        Self.IncluirProdutoCusto(pTransacao);
        PrdcTotalVenda2 := Self.RetornarValorFormula(PrdcFormulaVenda2, pTransacao);
      end;
    end;

    // Campo Extra 3
    PrdcTotalVenda3 := 0;
    if (Trim(PrdcDescricaoVenda3) <> EmptyStr) then
    begin
      if (PrdcTipoVenda3 = 'P') then
      begin
        PrdcTotalVenda3 := TGlobal.GetInstance.Arredondar((PrdcPrecoVendaNovo * PrdcValorVenda3 / 100),
                                                                               PrdcCasasDecimais);
      end
      else
      if (PrdcTipoVenda3 = 'V') then
      begin
        PrdcTotalVenda3 := PrdcValorVenda3;
      end
      else
      if (PrdcTipoVenda3 = 'F') and (PrdcFormulaVenda3 > 0) then
      begin
        Self.IncluirProdutoCusto(pTransacao);
        PrdcTotalVenda3 := Self.RetornarValorFormula(PrdcFormulaVenda3, pTransacao);
      end;
    end;


    if (PrdcTipoCalculo = 'C') then
    begin
      vBaseTemp := PrdcBasePrecoValor +
                   iif(PrdcTipoIcmsVenda = 'V', PrdcICMSVendaValor, 0) +
                   iif(PrdcTipoPISVenda = 'V', PrdcPISVendaValor, 0) +
                   iif(PrdcTipoCOFINSVenda = 'V', PrdcCOFINSVendaValor, 0) +
                   iif(PrdcTipoDespesasPreco = 'V', PrdcDespPrecoValor, 0) +
                   iif(PrdcTipoImpostoPreco = 'V', PrdcImpostoPrecoValor, 0) +
                   iif(PrdcTipoComissaoVenda = 'V', PrdcComissaoVendaValor, 0) +
                   iif(PrdcTipoLucroDesejado = 'V', PrdcLucroValor, 0) +
                   iif(PrdcTipoVenda1 <> 'P', PrdcTotalVenda1, 0) +
                   iif(PrdcTipoVenda2 <> 'P', PrdcTotalVenda2, 0) +
                   iif(PrdcTipoVenda3 <> 'P', PrdcTotalVenda3, 0);


      vPorcentagem := 100 - (
                            iif(PrdcTipoIcmsVenda <> 'V', PrdcICMSVenda, 0) +
                            iif(PrdcTipoPISVenda <> 'V', PrdcPISVenda, 0) +
                            iif(PrdcTipoCOFINSVenda <> 'V', PrdcCOFINSVenda, 0) +
                            iif(PrdcTipoDespesasPreco <> 'V', PrdcDespesasPreco, 0) +
                            iif(PrdcTipoImpostoPreco <> 'V', PrdcImpostosPreco, 0) +
                            iif(PrdcTipoComissaoVenda <> 'V', PrdcComissaoVenda, 0) +
                            iif(PrdcTipoLucroDesejado <> 'V', PrdcLucroDesejado, 0) +
                            iif(PrdcTipoVenda1 = 'P', PrdcValorVenda1, 0) +
                            iif(PrdcTipoVenda2 = 'P', PrdcValorVenda2, 0) +
                            iif(PrdcTipoVenda3 = 'P', PrdcValorVenda3, 0)
                            );
      if not(vPorcentagem > 0) then
        raise Exception.Create('A soma das porcentagens de composição do preço de venda devem ser menor que 100%');
      PrdcPrecoVendaSug := TGlobal.GetInstance.Arredondar((vBaseTemp / (vPorcentagem / 100)),
        PrdcCasasDecimais);
    end
    else
    begin
        PrdcPrecoVendaSug :=
                  TGlobal.GetInstance.Arredondar(TProdutoPreco.CalcularPrecoVenda(PrdcBasePrecoValor,
                                                                                  PrdcLucro),
                                                                                  PrdcCasasDecimais);
    end;

    if (pCalcularVenda) then
    begin
      if (PrdcTipoCalculo = 'C') then
      begin
        if (PrdcAlterarVenda = 'S') then
          PrdcPrecoVendaNovo := TGlobal.GetInstance.Arredondar(PrdcPrecoVendaSug, PrdcCasasDecimais);
      end
      else
      begin
        if (PrdcLucroNovo > 0) then
          PrdcPrecoVendaNovo := TGlobal.GetInstance.Arredondar(TProdutoPreco.CalcularPrecoVenda(PrdcBasePrecoValor,
                                                                                  PrdcLucroNovo),
                                                                                  PrdcCasasDecimais);
      end;
    end;
    if (PrdcPrecoVendaNovo = 0) then
    begin
      PrdcPrecoVendaNovo := PrdcPrecoVenda;
    end;

    // ICMS ------------------------------------------------------------------------
    if (MatchStr(PrdcTipoICMSVenda, ['P', 'C'])) and (PrdcICMSVenda > 0) then
      PrdcICMSVendaValor := TGlobal.GetInstance.Arredondar((PrdcPrecoVendaNovo * PrdcICMSVenda / 100), PrdcCasasDecimais);

    vBaseCalculoSaida := PrdcPrecoVendaNovo;
    // se exclui ICMS da bc pis cofins
    if (TGlobal.GetInstance.PcExcluirICMSBC = 'S') then
      vBaseCalculoSaida := vBaseCalculoSaida - PrdcICMSVendaValor;

    // PIS ------------------------------------------------------------------------
    if (MatchStr(PrdcTipoPISVenda, ['P', 'C'])) and (PrdcPISVenda > 0) then
      PrdcPISVendaValor := TGlobal.GetInstance.Arredondar((vBaseCalculoSaida * PrdcPISVenda / 100),
                                                                          PrdcCasasDecimais);
    // COFINS ------------------------------------------------------------------------
    if (MatchStr(PrdcTipoCOFINSVenda, ['P', 'C'])) and (PrdcCOFINSVenda > 0) then
      PrdcCOFINSVendaValor := TGlobal.GetInstance.Arredondar((vBaseCalculoSaida * PrdcCOFINSVenda / 100),
                                                                             PrdcCasasDecimais);
    // Despesas
    if (PrdcTipoDespesasPreco = 'P') and (PrdcDespesasPreco > 0) then
      PrdcDespPrecoValor := TGlobal.GetInstance.Arredondar((PrdcPrecoVendaNovo * PrdcDespesasPreco / 100),
                                                                         PrdcCasasDecimais);

    // Impostos
    if (PrdcTipoImpostoPreco = 'P') and (PrdcImpostosPreco > 0) then
      PrdcImpostoPrecoValor := TGlobal.GetInstance.Arredondar((PrdcPrecoVendaNovo * PrdcImpostosPreco / 100),
                                                                         PrdcCasasDecimais);

    // Comissão
    if (PrdcTipoComissaoVenda = 'P') and (PrdcComissaoVenda > 0) then
      PrdcComissaoVendaValor := TGlobal.GetInstance.Arredondar((PrdcPrecoVendaNovo * PrdcComissaoVenda / 100),
                                                                         PrdcCasasDecimais);
    // Lucro
    if (PrdcTipoLucroDesejado = 'P') and (PrdcLucroDesejado > 0) then
      PrdcLucroValor := TGlobal.GetInstance.Arredondar((PrdcPrecoVendaNovo * PrdcLucroDesejado / 100),
                                                                         PrdcCasasDecimais);
    // Campo Extra 1
    if (Trim(PrdcDescricaoVenda1) <> EmptyStr) then
    begin
      if (PrdcTipoVenda1 = 'P') then
      begin
        PrdcTotalVenda1 := TGlobal.GetInstance.Arredondar((PrdcPrecoVendaNovo * PrdcValorVenda1 / 100),
                                                                               PrdcCasasDecimais);
      end
    end;

    // Campo Extra 2
    if (Trim(PrdcDescricaoVenda2) <> EmptyStr) then
    begin
      if (PrdcTipoVenda2 = 'P') then
      begin
        PrdcTotalVenda2 := TGlobal.GetInstance.Arredondar((PrdcPrecoVendaNovo * PrdcValorVenda2 / 100),
                                                                               PrdcCasasDecimais);
      end
    end;

    // Campo Extra 3
    if (Trim(PrdcDescricaoVenda3) <> EmptyStr) then
    begin
      if (PrdcTipoVenda3 = 'P') then
      begin
        PrdcTotalVenda3 := TGlobal.GetInstance.Arredondar((PrdcPrecoVendaNovo * PrdcValorVenda3 / 100),
                                                                               PrdcCasasDecimais);
      end
    end;


    PrdcTotalImpostos := TGlobal.GetInstance.Arredondar((PrdcIcmsVendaValor
                                                                               - PrdcICMSCompraValor
                                                                               + PrdcPisVendaValor
                                                                               - PrdcPISCompraValor
                                                                               + PrdcCofinsVendaValor
                                                                               - PrdcCOFINSCompraValor
                                                                               + PrdcIcmsSTCustoValor
                                                                               + PrdcImpostoCustoValor
                                                                               + PrdcImpostoPrecoValor
                                                                               + PrdcIpiCustoValor
                                                                               + PrdcFcpSTCustoValor
                                                                               - PrdcDescCustoValor),
                                                                           PrdcCasasDecimais);

    PrdcPrecoCustoNovo := TGlobal.GetInstance.Arredondar(PrdcCustoAquisicao +
                                                                               (PrdcIcmsVendaValor
                                                                               + PrdcPisVendaValor
                                                                               + PrdcCofinsVendaValor
                                                                               + PrdcImpostoPrecoValor
                                                                               + PrdcComissaoVendaValor
                                                                               + PrdcDespPrecoValor
                                                                               + PrdcTotalVenda1
                                                                               + PrdcTotalVenda2
                                                                               + PrdcTotalVenda3),
                                                                           PrdcCasasDecimais);

//    PrdcCustoUN := PrdcPrecoCustoNovo; // Custo da unidade medida da compra

    PrdcCustoContabil := TGlobal.GetInstance.Arredondar((PrdcCustoAquisicao
                                                                            - PrdcCustoAdicional),
                                                                           PrdcCasasDecimais);



    PrdcLucroNovo := UClassProduto.ArredondarPreco(TGlobal.GetInstance.Arredondar(TProdutoPreco.CalcularLucro(PrdcMoeda, PrdcPrecoCustoNovo, PrdcPrecoVendaNovo), 2));

    if (PrdcPrecoCustoNovo > 0) then
    begin
      PrdcMargemNovo := TGlobal.GetInstance.Arredondar((((PrdcPrecoVendaNovo - PrdcPrecoCustoNovo) / PrdcPrecoVendaNovo) * 100), 2);
      PrdcMarkupNovo := TGlobal.GetInstance.Arredondar(((PrdcPrecoVendaNovo - PrdcPrecoCustoNovo) * 100 / PrdcPrecoCustoNovo), 2);
    end
    else
    begin
      PrdcMargemNovo := 0;
      PrdcMarkupNovo := 0;
    end;

    // Preço a ser vendido para lucro zero

//
//
//    PrdcPontoEquilibrio := TGlobal.GetInstance.Arredondar(PrdcBasePrecoValor / (vPorcentagem + PrdcLucroDesejado) / 100, 2);


  finally
    FreeAndNil(vProdutoTributo);
  end;
end;

procedure TProdutoCusto.CarregarComposicaoCusto;
begin
  PrdcBaseCusto := PrdcComposicaoPreco.PrdpBaseCusto;
  PrdcTipoDescCusto := PrdcComposicaoPreco.PrdpTipoDescCusto;
  PrdcDescontoCusto := PrdcComposicaoPreco.PrdpDescontoCusto;
  PrdcTipoDespCusto := PrdcComposicaoPreco.PrdpTipoDespCusto;
  PrdcDespesasCusto := PrdcComposicaoPreco.PrdpDespesasCusto;
  PrdcTipoStCusto := PrdcComposicaoPreco.PrdpTipoStCusto;
  PrdcIcmsStCusto := PrdcComposicaoPreco.PrdpIcmsStCusto;
  PrdcTipoIpiCusto := PrdcComposicaoPreco.PrdpTipoIpiCusto;
  PrdcIpiCusto := PrdcComposicaoPreco.PrdpIpiCusto;
  PrdcTipoFcpCusto := PrdcComposicaoPreco.PrdpTipoFcpCusto;
  PrdcFcpStCusto := PrdcComposicaoPreco.PrdpFcpStCusto;
  PrdcBasePreco := PrdcComposicaoPreco.PrdpBasePreco;
//    pProdutoCusto.PrdcTipoDescontoPreco := PrdcComposicaoPreco.PrdpTipoDescPreco;
  PrdcDescontoPreco := PrdcComposicaoPreco.PrdpDescontoPreco;
  PrdcTipoImpostoPreco := PrdcComposicaoPreco.PrdpTipoImpostosPreco;
  PrdcImpostosPreco := PrdcComposicaoPreco.PrdpImpostosPreco;
  PrdcTipoDespesasPreco := PrdcComposicaoPreco.PrdpTipoDespesasPreco;
  PrdcDespesasPreco := PrdcComposicaoPreco.PrdpDespesasPreco;
  PrdcTipoComissaoVenda := PrdcComposicaoPreco.PrdpTipoComissaoVenda;
  PrdcComissaoVenda := PrdcComposicaoPreco.PrdpComissaoVenda;
  PrdcTipoLucroDesejado := PrdcComposicaoPreco.PrdpTipoLucroDesejado;
  PrdcLucroDesejado := PrdcComposicaoPreco.PrdpLucroDesejado;
  PrdcTipoCalculo := PrdcComposicaoPreco.PrdpTipoCalculo;
  PrdcTipoImpostoCusto := PrdcComposicaoPreco.PrdpTipoImpostoCusto;
  PrdcImpostoCusto := PrdcComposicaoPreco.PrdpImpostoCusto;
  PrdcTipoIcmsVenda := PrdcComposicaoPreco.PrdpTipoIcmsVenda;
  PrdcIcmsVenda := PrdcComposicaoPreco.PrdpIcmsVenda;
  PrdcCasasDecimais := PrdcComposicaoPreco.PrdpCasasDecimais;
  PrdcIcmsCompra := PrdcComposicaoPreco.PrdpIcmsCompra;
  PrdcPisCompra := PrdcComposicaoPreco.PrdpPisCompra;
  PrdcTipoPisVenda := PrdcComposicaoPreco.PrdpTipoPisVenda;
  PrdcPisVenda := PrdcComposicaoPreco.PrdpPisVenda;
  PrdcCofinsCompra := PrdcComposicaoPreco.PrdpCofinsCompra;
  PrdcTipoCofinsVenda := PrdcComposicaoPreco.PrdpTipoCofinsVenda;
  PrdcCofinsVenda := PrdcComposicaoPreco.PrdpCofinsVenda;
  PrdcTipoIcmsCompra := PrdcComposicaoPreco.PrdpTipoIcmsCompra;
  PrdcTipoPisCompra := PrdcComposicaoPreco.PrdpTipoPisCompra;
  PrdcTipoCofinsCompra := PrdcComposicaoPreco.PrdpTipoCofinsCompra;
  PrdcTipoBcIcmsCompra := PrdcComposicaoPreco.PrdpTipoBCIcmsCompra;
  PrdcFormulaBcIcms := PrdcComposicaoPreco.PrdpFormulaBCIcms;

  PrdcDescricaoCusto1 := PrdcComposicaoPreco.PrdpDescricaoCusto1;
  PrdcTipoCusto1 := PrdcComposicaoPreco.PrdpTipoCusto1;
  PrdcValorCusto1 := PrdcComposicaoPreco.PrdpValorCusto1;
  PrdcFormulaCusto1 := PrdcComposicaoPreco.PrdpFormulaCusto1;
  PrdcDescricaoCusto2 :=  PrdcComposicaoPreco.PrdpDescricaoCusto2;
  PrdcTipoCusto2 := PrdcComposicaoPreco.PrdpTipoCusto2;
  PrdcValorCusto2 := PrdcComposicaoPreco.PrdpValorCusto2;
  PrdcFormulaCusto2 := PrdcComposicaoPreco.PrdpFormulaCusto2;
  PrdcDescricaoCusto3 :=  PrdcComposicaoPreco.PrdpDescricaoCusto3;
  PrdcTipoCusto3 := PrdcComposicaoPreco.PrdpTipoCusto3;
  PrdcValorCusto3 := PrdcComposicaoPreco.PrdpValorCusto3;
  PrdcFormulaCusto3 := PrdcComposicaoPreco.PrdpFormulaCusto3;
  PrdcDescricaoVenda1 :=  PrdcComposicaoPreco.PrdpDescricaoVenda1;
  PrdcTipoVenda1 := PrdcComposicaoPreco.PrdpTipoVenda1;
  PrdcValorVenda1 := PrdcComposicaoPreco.PrdpValorVenda1;
  PrdcFormulaVenda1 := PrdcComposicaoPreco.PrdpFormulaVenda1;
  PrdcDescricaoVenda2 := PrdcComposicaoPreco.PrdpDescricaoVenda2;
  PrdcTipoVenda2 := PrdcComposicaoPreco.PrdpTipoVenda2;
  PrdcValorVenda2 := PrdcComposicaoPreco.PrdpValorVenda2;
  PrdcFormulaVenda2 := PrdcComposicaoPreco.PrdpFormulaVenda2;
  PrdcDescricaoVenda3 := PrdcComposicaoPreco.PrdpDescricaoVenda3;
  PrdcTipoVenda3 := PrdcComposicaoPreco.PrdpTipoVenda3;
  PrdcValorVenda3 := PrdcComposicaoPreco.PrdpValorVenda3;
  PrdcFormulaVenda3 := PrdcComposicaoPreco.PrdpFormulaVenda3;
end;

procedure TProdutoCusto.CarregarPrecosProdutoAtual;
var
  vProduto: TProduto;
begin
  vProduto := UClassProduto.RetornarDadosProduto(PrdcProduto);
  try
    PrdcPrecoCompra   := vProduto.PrdPrecoCompra;
    PrdcLucro         := vProduto.PrdLucro;
    PrdcLucroNovo     := vProduto.PrdLucro;
    PrdcEmpresa       := TGlobal.getInstance.EmpId;
    PrdcDtMovimento   := getDate;
    PrdcPrecoCusto    := vProduto.PrdPrecoCusto;
    PrdcOrigem        := 'MANUAL';
    PrdcPrecoVenda    := vProduto.PrdPrecoVenda;
    PrdcPrecoVendaSug := vProduto.PrdPrecoVenda;
    PrdcMoeda         := vProduto.PrdMoeda;
    PrdcUNCompra      := vProduto.PrdUNVenda;
    PrdcAlterarVenda  := iif(vProduto.PrdUsarLigacao = 'S', 'L', 'S');

    if (PrdcBaseCusto = 'T') then
        PrdcBaseCustoValor := vProduto.PrdPrecoCusto
    else
    if (PrdcBaseCusto = 'V') then
      PrdcBaseCustoValor := vProduto.PrdPrecoCompra;

    if PrdcBaseCustoValor = 0 then
    PrdcBaseCustoValor := PrdcPrecoCustoNovo;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TProdutoCusto.Copy(Source: TProdutoCusto);
begin
  if not Assigned(Source) then
    Exit;

  FPrdcEmpresa := Source.FPrdcEmpresa;
  FPrdcProduto := Source.FPrdcProduto;
  FPrdcSequencia := Source.FPrdcSequencia;
  FPrdcDtMovimento := Source.FPrdcDtMovimento;
  FPrdcFornecedor := Source.FPrdcFornecedor;
  FPrdcPrecoCusto := Source.FPrdcPrecoCusto;
  FPrdcCustoAdicional := Source.FPrdcCustoAdicional;
  FPrdcLucro := Source.FPrdcLucro;
  FPrdcPrecoVenda := Source.FPrdcPrecoVenda;
  FPrdcOrigem := Source.FPrdcOrigem;
  FPrdcOrigemId := Source.FPrdcOrigemId;
  FPrdcOrigemItem := Source.FPrdcOrigemItem;
  FPrdcAlterarPreco := Source.FPrdcAlterarPreco;
  FPrdcPrecoVendaNovo := Source.FPrdcPrecoVendaNovo;
  FPrdcPrecoCustoNovo := Source.FPrdcPrecoCustoNovo;
  FPrdcPrecoVendaSug := Source.FPrdcPrecoVendaSug;
  FPrdcLucroNovo := Source.FPrdcLucroNovo;
  FPrdcMarkupNovo := Source.FPrdcMarkupNovo;
  FPrdcMargemNovo := Source.FPrdcMargemNovo;
  FPrdcPontoEquilibrio := Source.FPrdcPontoEquilibrio;
  FPrdcPrecoCustoLiq := Source.FPrdcPrecoCustoLiq;
  FPrdcGondola := Source.FPrdcGondola;
  FPrdcPrecoCustoCompra := Source.FPrdcPrecoCustoCompra;
  FPrdcUnCompra := Source.FPrdcUnCompra;
  FPrdcCustoUn := Source.FPrdcCustoUn;
  FPrdcValorSt := Source.FPrdcValorSt;
  FPrdcBcSt := Source.FPrdcBcSt;
  FPrdcBcFcpSt := Source.FPrdcBcFcpSt;
  FPrdcValorFcpSt := Source.FPrdcValorFcpSt;
  FPrdcBaseCusto := Source.FPrdcBaseCusto;
  FPrdcBaseCustoValor := Source.FPrdcBaseCustoValor;
  FPrdcTipoDescCusto := Source.FPrdcTipoDescCusto;
  FPrdcDescontoCusto := Source.FPrdcDescontoCusto;
  FPrdcDescCustoValor := Source.FPrdcDescCustoValor;
  FPrdcTipoDespCusto := Source.FPrdcTipoDespCusto;
  FPrdcDespesasCusto := Source.FPrdcDespesasCusto;
  FPrdcDespCustoValor := Source.FPrdcDespCustoValor;
  FPrdcTipoStCusto := Source.FPrdcTipoStCusto;
  FPrdcIcmsStCusto := Source.FPrdcIcmsStCusto;
  FPrdcIcmsStCustoValor := Source.FPrdcIcmsStCustoValor;
  FPrdcTipoIpiCusto := Source.FPrdcTipoIpiCusto;
  FPrdcIpiCusto := Source.FPrdcIpiCusto;
  FPrdcIpiCustoValor := Source.FPrdcIpiCustoValor;
  FPrdcTipoFcpCusto := Source.FPrdcTipoFcpCusto;
  FPrdcFcpStCusto := Source.FPrdcFcpStCusto;
  FPrdcFcpStCustoValor := Source.FPrdcFcpStCustoValor;
  FPrdcBasePreco := Source.FPrdcBasePreco;
  FPrdcTipoDescPreco := Source.FPrdcTipoDescPreco;
  FPrdcDescontoPreco := Source.FPrdcDescontoPreco;
  FPrdcDescPrecoValor := Source.FPrdcDescPrecoValor;
  FPrdcTipoImpostoPreco := Source.FPrdcTipoImpostoPreco;
  FPrdcImpostosPreco := Source.FPrdcImpostosPreco;
  FPrdcImpostoPrecoValor := Source.FPrdcImpostoPrecoValor;
  FPrdcTipoDespesasPreco := Source.FPrdcTipoDespesasPreco;
  FPrdcDespesasPreco := Source.FPrdcDespesasPreco;
  FPrdcDespPrecoValor := Source.FPrdcDespPrecoValor;
  FPrdcTipoComissaoVenda := Source.FPrdcTipoComissaoVenda;
  FPrdcComissaoVenda := Source.FPrdcComissaoVenda;
  FPrdcComissaoVendaValor := Source.FPrdcComissaoVendaValor;
  FPrdcTipoLucroDesejado := Source.FPrdcTipoLucroDesejado;
  FPrdcLucroDesejado := Source.FPrdcLucroDesejado;
  FPrdcLucroValor := Source.FPrdcLucroValor;
  FPrdcTipoCalculo := Source.FPrdcTipoCalculo;
  FPrdcTipoImpostoCusto := Source.FPrdcTipoImpostoCusto;
  FPrdcImpostoCusto := Source.FPrdcImpostoCusto;
  FPrdcImpostoCustoValor := Source.FPrdcImpostoCustoValor;
  FPrdcTipoIcmsVenda := Source.FPrdcTipoIcmsVenda;
  FPrdcIcmsVenda := Source.FPrdcIcmsVenda;
  FPrdcIcmsVendaValor := Source.FPrdcIcmsVendaValor;
  FPrdcCasasDecimais := Source.FPrdcCasasDecimais;
  FPrdcMoeda := Source.FPrdcMoeda;
  FPrdcVariacao := Source.FPrdcVariacao;
  FPrdcIcmsCompra := Source.FPrdcIcmsCompra;
  FPrdcIcmsCompraValor := Source.FPrdcIcmsCompraValor;
  FPrdcBCIcmsCompraValor := Source.FPrdcBCIcmsCompraValor;
  FPrdcPisCompra := Source.FPrdcPisCompra;
  FPrdcPisCompraValor := Source.FPrdcPisCompraValor;
  FPrdcTipoPisVenda := Source.FPrdcTipoPisVenda;
  FPrdcPisVenda := Source.FPrdcPisVenda;
  FPrdcPisVendaValor := Source.FPrdcPisVendaValor;
  FPrdcCofinsCompra := Source.FPrdcCofinsCompra;
  FPrdcCofinsCompraValor := Source.FPrdcCofinsCompraValor;
  FPrdcTipoCofinsVenda := Source.FPrdcTipoCofinsVenda;
  FPrdcCofinsVenda := Source.FPrdcCofinsVenda;
  FPrdcCofinsVendaValor := Source.FPrdcCofinsVendaValor;
  FPrdcTipoIcmsCompra := Source.FPrdcTipoIcmsCompra;
  FPrdcTipoBCIcmsCompra := Source.FPrdcTipoBCIcmsCompra;
  FPrdcFormulaBCICMS := Source.FPrdcFormulaBCICMS;
  FPrdcTipoPisCompra := Source.FPrdcTipoPisCompra;
  FPrdcTipoCofinsCompra := Source.FPrdcTipoCofinsCompra;
  FPrdcPrecoCompra := Source.FPrdcPrecoCompra;
  FPrdcCustoContabil := Source.FPrdcCustoContabil;
  FPrdcCustoAquisicao := Source.FPrdcCustoAquisicao;
  FPrdcTotalImpostos := Source.FPrdcTotalImpostos;
  FPrdcBasePrecoValor := Source.FPrdcBasePrecoValor;
  FPrdcUfCompra := Source.FPrdcUfCompra;
  FPrdcEstadoCompra := Source.FPrdcEstadoCompra;
  FPrdcBCIcmsEnt := Source.FPrdcBCIcmsEnt;
  FPrdcIcmsAliqEnt := Source.FPrdcIcmsAliqEnt;
  FPrdcPisAliqEnt := Source.FPrdcPisAliqEnt;
  FPrdcCofinsAliqEnt := Source.FPrdcCofinsAliqEnt;
  FPrdcAlterarVenda := Source.FPrdcAlterarVenda;
  FPrdcSelecionado := Source.FPrdcSelecionado;

  FPrdcDescricaoCusto1 := Source.FPrdcDescricaoCusto1;
  FPrdcTipoCusto1 := Source.FPrdcTipoCusto1;
  FPrdcValorCusto1 := Source.FPrdcValorCusto1;
  FPrdcTotalCusto1 := Source.FPrdcTotalCusto1;
  FPrdcFormulaCusto1 := Source.FPrdcFormulaCusto1;

  FPrdcDescricaoCusto2 := Source.FPrdcDescricaoCusto2;
  FPrdcTipoCusto2 := Source.FPrdcTipoCusto2;
  FPrdcValorCusto2 := Source.FPrdcValorCusto2;
  FPrdcTotalCusto2 := Source.FPrdcTotalCusto2;
  FPrdcFormulaCusto2 := Source.FPrdcFormulaCusto2;

  FPrdcDescricaoCusto3 := Source.FPrdcDescricaoCusto3;
  FPrdcTipoCusto3 := Source.FPrdcTipoCusto3;
  FPrdcValorCusto3 := Source.FPrdcValorCusto3;
  FPrdcTotalCusto3 := Source.FPrdcTotalCusto3;
  FPrdcFormulaCusto3 := Source.FPrdcFormulaCusto3;

  FPrdcDescricaoVenda1 := Source.FPrdcDescricaoVenda1;
  FPrdcTipoVenda1 := Source.FPrdcTipoVenda1;
  FPrdcValorVenda1 := Source.FPrdcValorVenda1;
  FPrdcTotalVenda1 := Source.FPrdcTotalVenda1;
  FPrdcFormulaVenda1 := Source.FPrdcFormulaVenda1;

  FPrdcDescricaoVenda2 := Source.FPrdcDescricaoVenda2;
  FPrdcTipoVenda2 := Source.FPrdcTipoVenda2;
  FPrdcValorVenda2 := Source.FPrdcValorVenda2;
  FPrdcTotalVenda2 := Source.FPrdcTotalVenda2;
  FPrdcFormulaVenda2 := Source.FPrdcFormulaVenda2;

  FPrdcDescricaoVenda3 := Source.FPrdcDescricaoVenda3;
  FPrdcTipoVenda3 := Source.FPrdcTipoVenda3;
  FPrdcValorVenda3 := Source.FPrdcValorVenda3;
  FPrdcTotalVenda3 := Source.FPrdcTotalVenda3;
  FPrdcFormulaVenda3 := Source.FPrdcFormulaVenda3;

end;

destructor TProdutoCusto.Destroy;
begin
  if Assigned(FPrdcComposicaoPreco) then
    FreeAndNil(FPrdcComposicaoPreco);
  inherited;
end;

class procedure TProdutoCusto.ExcluirCustoProduto(pOrigem: string;
  pidOrigem: integer; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_PRODUTO_CUSTO                              ');
    Query.SQL.Add(' where (PRDC_EMPRESA = :PRDC_EMPRESA) and                  ');
    Query.SQL.Add('       (PRDC_ORIGEM = :PRDC_ORIGEM) and                    ');
    Query.SQL.Add('       (PRDC_ORIGEM_ID = :PRDC_ORIGEM_ID)                  ');
    Query.ParamByName('PRDC_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('PRDC_ORIGEM').AsString := pOrigem;
    Query.ParamByName('PRDC_ORIGEM_ID').AsInteger := pidOrigem;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure TProdutoCusto.FinalizarCadastro(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (Acao = 'I') then
      begin
        AtualizarStatus();
        IncluirProdutoCusto(TFDTransaction(DMProdutoCusto.fdqryTB_PRODUTO_CUSTO.Transaction));
        AtualizarCustoVenda(TFDTransaction(DMProdutoCusto.fdqryTB_PRODUTO_CUSTO.Transaction));
      end
      else
      if (Acao = 'A')  then
      begin
        AtualizarStatus();
        DMProdutoCusto.fdqryTB_PRODUTO_CUSTOPRDC_ALTERAR_PRECO.AsString := PrdcAlterarVenda;
        AtualizarCustoVenda(TFDTransaction(DMProdutoCusto.fdqryTB_PRODUTO_CUSTO.Transaction));
      end;

      if (DMProdutoCusto.fdqryTB_PRODUTO_CUSTO.State in [dsEdit, dsInsert]) then
        DMProdutoCusto.fdqryTB_PRODUTO_CUSTO.Post;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      DMProdutoCusto.fdqryTB_PRODUTO_CUSTO.Delete;
    end
    else
    begin
      if (DMProdutoCusto.fdqryTB_PRODUTO_CUSTO.State in [dsEdit, dsInsert]) then
        DMProdutoCusto.fdqryTB_PRODUTO_CUSTO.Cancel;
    end;
  end;
end;

procedure TProdutoCusto.IncluirProdutoCusto(pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update or insert into TB_PRODUTO_CUSTO (PRDC_EMPRESA, PRDC_PRODUTO, PRDC_SEQUENCIA, PRDC_DT_MOVIMENTO, PRDC_FORNECEDOR,     ');
    Query.SQL.Add('                               PRDC_PRECO_CUSTO, PRDC_CUSTO_ADICIONAL, PRDC_LUCRO, PRDC_PRECO_VENDA, PRDC_ORIGEM,            ');
    Query.SQL.Add('                               PRDC_ORIGEM_ID, PRDC_ORIGEM_ITEM, PRDC_ALTERAR_PRECO, PRDC_SELECIONADO,                       ');
    Query.SQL.Add('                               PRDC_PRECO_VENDA_NOVO, PRDC_PRECO_CUSTO_NOVO, PRDC_PRECO_VENDA_SUG, PRDC_LUCRO_NOVO,          ');
    Query.SQL.Add('                               PRDC_PRECO_CUSTO_LIQ, PRDC_GONDOLA, PRDC_PRECO_CUSTO_COMPRA, PRDC_UN_COMPRA,                  ');
    Query.SQL.Add('                               PRDC_CUSTO_UN, PRDC_VALOR_ST, PRDC_BC_ST, PRDC_BC_FCP_ST, PRDC_VALOR_FCP_ST,                  ');
    Query.SQL.Add('                               PRDC_BASE_CUSTO, PRDC_BASE_CUSTO_VALOR, PRDC_TIPO_DESC_CUSTO, PRDC_DESCONTO_CUSTO,            ');
    Query.SQL.Add('                               PRDC_DESC_CUSTO_VALOR, PRDC_TIPO_DESP_CUSTO, PRDC_DESPESAS_CUSTO, PRDC_DESP_CUSTO_VALOR,      ');
    Query.SQL.Add('                               PRDC_TIPO_ST_CUSTO, PRDC_ICMS_ST_CUSTO, PRDC_ICMS_ST_CUSTO_VALOR, PRDC_TIPO_IPI_CUSTO,        ');
    Query.SQL.Add('                               PRDC_IPI_CUSTO, PRDC_IPI_CUSTO_VALOR, PRDC_TIPO_FCP_CUSTO, PRDC_FCP_ST_CUSTO,                 ');
    Query.SQL.Add('                               PRDC_FCP_ST_CUSTO_VALOR, PRDC_BASE_PRECO, PRDC_DESCONTO_PRECO, PRDC_DESC_PRECO_VALOR,         ');
    Query.SQL.Add('                               PRDC_IMPOSTOS_PRECO, PRDC_IMPOSTO_PRECO_VALOR, PRDC_DESPESAS_PRECO, PRDC_DESP_PRECO_VALOR,    ');
    Query.SQL.Add('                               PRDC_COMISSAO_VENDA, PRDC_COMISSAO_VENDA_VALOR, PRDC_LUCRO_DESEJADO, PRDC_LUCRO_VALOR,        ');
    Query.SQL.Add('                               PRDC_TIPO_CALCULO, PRDC_TIPO_IMPOSTO_CUSTO, PRDC_IMPOSTO_CUSTO, PRDC_IMPOSTO_CUSTO_VALOR,     ');
    Query.SQL.Add('                               PRDC_ICMS_VENDA, PRDC_ICMS_VENDA_VALOR, PRDC_CASAS_DECIMAIS, PRDC_MOEDA, PRDC_VARIACAO,       ');
    Query.SQL.Add('                               PRDC_ICMS_COMPRA, PRDC_ICMS_COMPRA_VALOR, PRDC_PIS_COMPRA, PRDC_PIS_COMPRA_VALOR,             ');
    Query.SQL.Add('                               PRDC_PIS_VENDA, PRDC_PIS_VENDA_VALOR, PRDC_COFINS_COMPRA, PRDC_COFINS_COMPRA_VALOR,           ');
    Query.SQL.Add('                               PRDC_COFINS_VENDA, PRDC_COFINS_VENDA_VALOR, PRDC_TIPO_ICMS_COMPRA, PRDC_TIPO_BCICMS_COMPRA,   ');
    Query.SQL.Add('                               PRDC_BCICMS_COMPRA_VALOR, PRDC_FORMULA_BCICMS, PRDC_BCICMS_ENT, PRDC_TIPO_PIS_COMPRA,         ');
    Query.SQL.Add('                               PRDC_TIPO_COFINS_COMPRA, PRDC_PRECO_COMPRA, PRDC_CUSTO_CONTABIL, PRDC_CUSTO_AQUISICAO,        ');
    Query.SQL.Add('                               PRDC_TOTAL_IMPOSTOS, PRDC_BASE_PRECO_VALOR, PRDC_UF_COMPRA, PRDC_ESTADO_COMPRA,               ');
    Query.SQL.Add('                               PRDC_ICMS_ALIQ_ENT, PRDC_PIS_ALIQ_ENT, PRDC_COFINS_ALIQ_ENT, PRDC_TIPO_ICMS_VENDA,            ');
    Query.SQL.Add('                               PRDC_TIPO_PIS_VENDA, PRDC_TIPO_COFINS_VENDA, PRDC_TIPO_IMPOSTOS_PRECO,                        ');
    Query.SQL.Add('                               PRDC_TIPO_DESPESAS_PRECO, PRDC_TIPO_COMISSAO_VENDA, PRDC_TIPO_LUCRO_DESEJADO,                 ');
    Query.SQL.Add('                               PRDC_DESCRICAO_CUSTO_1, PRDC_TIPO_CUSTO_1, PRDC_VALOR_CUSTO_1, PRDC_TOTAL_CUSTO_1,            ');
    Query.SQL.Add('                               PRDC_DESCRICAO_CUSTO_2, PRDC_TIPO_CUSTO_2, PRDC_VALOR_CUSTO_2, PRDC_TOTAL_CUSTO_2,            ');
    Query.SQL.Add('                               PRDC_DESCRICAO_CUSTO_3, PRDC_TIPO_CUSTO_3, PRDC_VALOR_CUSTO_3, PRDC_TOTAL_CUSTO_3,            ');
    Query.SQL.Add('                               PRDC_DESCRICAO_VENDA_1, PRDC_TIPO_VENDA_1, PRDC_VALOR_VENDA_1, PRDC_TOTAL_VENDA_1,            ');
    Query.SQL.Add('                               PRDC_DESCRICAO_VENDA_2, PRDC_TIPO_VENDA_2, PRDC_VALOR_VENDA_2, PRDC_TOTAL_VENDA_2,            ');
    Query.SQL.Add('                               PRDC_DESCRICAO_VENDA_3, PRDC_TIPO_VENDA_3, PRDC_VALOR_VENDA_3, PRDC_TOTAL_VENDA_3,            ');
    Query.SQL.Add('                               PRDC_FORMULA_CUSTO_1, PRDC_FORMULA_CUSTO_2, PRDC_FORMULA_CUSTO_3, PRDC_FORMULA_VENDA_1,       ');
    Query.SQL.Add('                               PRDC_FORMULA_VENDA_2, PRDC_FORMULA_VENDA_3)                                                   ');
    Query.SQL.Add(' values (:PRDC_EMPRESA, :PRDC_PRODUTO, :PRDC_SEQUENCIA, :PRDC_DT_MOVIMENTO, :PRDC_FORNECEDOR, :PRDC_PRECO_CUSTO,             ');
    Query.SQL.Add('         :PRDC_CUSTO_ADICIONAL, :PRDC_LUCRO, :PRDC_PRECO_VENDA, :PRDC_ORIGEM, :PRDC_ORIGEM_ID, :PRDC_ORIGEM_ITEM,            ');
    Query.SQL.Add('         :PRDC_ALTERAR_PRECO, :PRDC_SELECIONADO, :PRDC_PRECO_VENDA_NOVO, :PRDC_PRECO_CUSTO_NOVO, :PRDC_PRECO_VENDA_SUG,      ');
    Query.SQL.Add('         :PRDC_LUCRO_NOVO, :PRDC_PRECO_CUSTO_LIQ, :PRDC_GONDOLA, :PRDC_PRECO_CUSTO_COMPRA, :PRDC_UN_COMPRA,                  ');
    Query.SQL.Add('         :PRDC_CUSTO_UN, :PRDC_VALOR_ST, :PRDC_BC_ST, :PRDC_BC_FCP_ST, :PRDC_VALOR_FCP_ST, :PRDC_BASE_CUSTO,                 ');
    Query.SQL.Add('         :PRDC_BASE_CUSTO_VALOR, :PRDC_TIPO_DESC_CUSTO, :PRDC_DESCONTO_CUSTO, :PRDC_DESC_CUSTO_VALOR,                        ');
    Query.SQL.Add('         :PRDC_TIPO_DESP_CUSTO, :PRDC_DESPESAS_CUSTO, :PRDC_DESP_CUSTO_VALOR, :PRDC_TIPO_ST_CUSTO, :PRDC_ICMS_ST_CUSTO,      ');
    Query.SQL.Add('         :PRDC_ICMS_ST_CUSTO_VALOR, :PRDC_TIPO_IPI_CUSTO, :PRDC_IPI_CUSTO, :PRDC_IPI_CUSTO_VALOR, :PRDC_TIPO_FCP_CUSTO,      ');
    Query.SQL.Add('         :PRDC_FCP_ST_CUSTO, :PRDC_FCP_ST_CUSTO_VALOR, :PRDC_BASE_PRECO, :PRDC_DESCONTO_PRECO, :PRDC_DESC_PRECO_VALOR,       ');
    Query.SQL.Add('         :PRDC_IMPOSTOS_PRECO, :PRDC_IMPOSTO_PRECO_VALOR, :PRDC_DESPESAS_PRECO, :PRDC_DESP_PRECO_VALOR,                      ');
    Query.SQL.Add('         :PRDC_COMISSAO_VENDA, :PRDC_COMISSAO_VENDA_VALOR, :PRDC_LUCRO_DESEJADO, :PRDC_LUCRO_VALOR, :PRDC_TIPO_CALCULO,      ');
    Query.SQL.Add('         :PRDC_TIPO_IMPOSTO_CUSTO, :PRDC_IMPOSTO_CUSTO, :PRDC_IMPOSTO_CUSTO_VALOR, :PRDC_ICMS_VENDA,                         ');
    Query.SQL.Add('         :PRDC_ICMS_VENDA_VALOR, :PRDC_CASAS_DECIMAIS, :PRDC_MOEDA, :PRDC_VARIACAO, :PRDC_ICMS_COMPRA,                       ');
    Query.SQL.Add('         :PRDC_ICMS_COMPRA_VALOR, :PRDC_PIS_COMPRA, :PRDC_PIS_COMPRA_VALOR, :PRDC_PIS_VENDA, :PRDC_PIS_VENDA_VALOR,          ');
    Query.SQL.Add('         :PRDC_COFINS_COMPRA, :PRDC_COFINS_COMPRA_VALOR, :PRDC_COFINS_VENDA, :PRDC_COFINS_VENDA_VALOR,                       ');
    Query.SQL.Add('         :PRDC_TIPO_ICMS_COMPRA, :PRDC_TIPO_BCICMS_COMPRA, :PRDC_BCICMS_COMPRA_VALOR, :PRDC_FORMULA_BCICMS, :PRDC_BCICMS_ENT,');
    Query.SQL.Add('         :PRDC_TIPO_PIS_COMPRA, :PRDC_TIPO_COFINS_COMPRA, :PRDC_PRECO_COMPRA,                                                ');
    Query.SQL.Add('         :PRDC_CUSTO_CONTABIL, :PRDC_CUSTO_AQUISICAO, :PRDC_TOTAL_IMPOSTOS, :PRDC_BASE_PRECO_VALOR, :PRDC_UF_COMPRA,         ');
    Query.SQL.Add('         :PRDC_ESTADO_COMPRA, :PRDC_ICMS_ALIQ_ENT, :PRDC_PIS_ALIQ_ENT, :PRDC_COFINS_ALIQ_ENT, :PRDC_TIPO_ICMS_VENDA,         ');
    Query.SQL.Add('         :PRDC_TIPO_PIS_VENDA, :PRDC_TIPO_COFINS_VENDA, :PRDC_TIPO_IMPOSTOS_PRECO, :PRDC_TIPO_DESPESAS_PRECO,                ');
    Query.SQL.Add('         :PRDC_TIPO_COMISSAO_VENDA, :PRDC_TIPO_LUCRO_DESEJADO, :PRDC_DESCRICAO_CUSTO_1, :PRDC_TIPO_CUSTO_1,                  ');
    Query.SQL.Add('         :PRDC_VALOR_CUSTO_1, :PRDC_TOTAL_CUSTO_1, :PRDC_DESCRICAO_CUSTO_2, :PRDC_TIPO_CUSTO_2, :PRDC_VALOR_CUSTO_2,         ');
    Query.SQL.Add('         :PRDC_TOTAL_CUSTO_2, :PRDC_DESCRICAO_CUSTO_3, :PRDC_TIPO_CUSTO_3, :PRDC_VALOR_CUSTO_3, :PRDC_TOTAL_CUSTO_3,         ');
    Query.SQL.Add('         :PRDC_DESCRICAO_VENDA_1, :PRDC_TIPO_VENDA_1, :PRDC_VALOR_VENDA_1, :PRDC_TOTAL_VENDA_1, :PRDC_DESCRICAO_VENDA_2,     ');
    Query.SQL.Add('         :PRDC_TIPO_VENDA_2, :PRDC_VALOR_VENDA_2, :PRDC_TOTAL_VENDA_2, :PRDC_DESCRICAO_VENDA_3, :PRDC_TIPO_VENDA_3,          ');
    Query.SQL.Add('         :PRDC_VALOR_VENDA_3, :PRDC_TOTAL_VENDA_3, :PRDC_FORMULA_CUSTO_1, :PRDC_FORMULA_CUSTO_2, :PRDC_FORMULA_CUSTO_3,      ');
    Query.SQL.Add('         :PRDC_FORMULA_VENDA_1, :PRDC_FORMULA_VENDA_2, :PRDC_FORMULA_VENDA_3)                                                ');
    Query.SQL.Add('  matching (PRDC_EMPRESA, PRDC_PRODUTO, PRDC_SEQUENCIA)                                                                      ');

    if not(PrdcSequencia > 0) then
      PrdcSequencia := TProdutoCusto.SequencialProdutoCusto(PrdcProduto, pTransacao);

    Query.ParamByName('PRDC_EMPRESA').AsInteger := iif(PrdcEmpresa > 0, PrdcEmpresa, TGlobal.GetInstance.EmpId);
    Query.ParamByName('PRDC_PRODUTO').AsInteger := PrdcProduto;
    Query.ParamByName('PRDC_SEQUENCIA').AsInteger := PrdcSequencia;;
    Query.ParamByName('PRDC_DT_MOVIMENTO').AsDate := PrdcDtMovimento;
    Query.ParamByName('PRDC_FORNECEDOR').AsInteger := PrdcFornecedor;
    Query.ParamByName('PRDC_PRECO_CUSTO').AsCurrency := PrdcPrecoCusto;
    Query.ParamByName('PRDC_PRECO_CUSTO_LIQ').AsCurrency := PrdcPrecoCustoLiq;         // Custo da unidade medida principal = Total do item / qtde estoque
    Query.ParamByName('PRDC_CUSTO_ADICIONAL').AsCurrency := PrdcCustoAdicional;
    Query.ParamByName('PRDC_CUSTO_UN').AsCurrency := PrdcCustoUN;                      // custo total da compra da unidade medida comprada
    Query.ParamByName('PRDC_PRECO_CUSTO_COMPRA').AsCurrency := PrdcPrecoCustoCompra;  // Valor unitario da compra da unidade medida comprada
    Query.ParamByName('PRDC_LUCRO').AsCurrency := PrdcLucro;
    Query.ParamByName('PRDC_LUCRO_NOVO').AsCurrency := PrdcLucroNovo;
    Query.ParamByName('PRDC_PRECO_VENDA').AsCurrency := PrdcPrecoVenda;
    Query.ParamByName('PRDC_UN_COMPRA').AsString := PrdcUNCompra;
    Query.ParamByName('PRDC_ORIGEM').AsString := PrdcOrigem;
    Query.ParamByName('PRDC_ORIGEM_ID').AsInteger := PrdcOrigemID;
    Query.ParamByName('PRDC_ORIGEM_ITEM').AsInteger := PrdcOrigemItem;
    Query.ParamByName('PRDC_ALTERAR_PRECO').AsString := PrdcAlterarVenda;
    Query.ParamByName('PRDC_SELECIONADO').AsString := PrdcSelecionado;
    Query.ParamByName('PRDC_GONDOLA').AsString := PrdcGondola;
    Query.ParamByName('PRDC_MOEDA').AsInteger := PrdcMoeda;
    Query.ParamByName('PRDC_PRECO_VENDA_NOVO').AsCurrency := PrdcPrecoVendaNovo;
    Query.ParamByName('PRDC_PRECO_CUSTO_NOVO').AsCurrency := PrdcPrecoCustoNovo;
    Query.ParamByName('PRDC_PRECO_VENDA_SUG').AsCurrency := PrdcPrecoVendaSug;
    Query.ParamByName('PRDC_PRECO_COMPRA').AsCurrency := PrdcPrecoCompra;
    Query.ParamByName('PRDC_VARIACAO').AsInteger := PrdcVariacao;
    Query.ParamByName('PRDC_BASE_CUSTO').AsString := PrdcBaseCusto;
    Query.ParamByName('PRDC_BASE_CUSTO_VALOR').AsExtended := PrdcBaseCustoValor;
    Query.ParamByName('PRDC_TIPO_DESC_CUSTO').AsString := PrdcTipoDescCusto;
    Query.ParamByName('PRDC_DESCONTO_CUSTO').AsExtended := PrdcDescontoCusto;
    Query.ParamByName('PRDC_DESC_CUSTO_VALOR').AsExtended := PrdcDescCustoValor;
    Query.ParamByName('PRDC_TIPO_DESP_CUSTO').AsString := PrdcTipoDespCusto;
    Query.ParamByName('PRDC_DESPESAS_CUSTO').AsExtended := PrdcDespesasCusto;
    Query.ParamByName('PRDC_DESP_CUSTO_VALOR').AsExtended := PrdcDespCustoValor;
    Query.ParamByName('PRDC_TIPO_ST_CUSTO').AsString := PrdcTipoStCusto;
    Query.ParamByName('PRDC_ICMS_ST_CUSTO').AsExtended := PrdcIcmsSTCusto;
    Query.ParamByName('PRDC_ICMS_ST_CUSTO_VALOR').AsExtended := PrdcIcmsSTCustoValor;
    Query.ParamByName('PRDC_TIPO_IPI_CUSTO').AsString := PrdcTipoIPICusto;
    Query.ParamByName('PRDC_IPI_CUSTO').AsExtended := PrdcIpiCusto;
    Query.ParamByName('PRDC_IPI_CUSTO_VALOR').AsExtended := PrdcIpiCustoValor;
    Query.ParamByName('PRDC_TIPO_ICMS_COMPRA').AsString := PrdcTipoIcmsCompra;
    Query.ParamByName('PRDC_TIPO_BCICMS_COMPRA').AsString := PrdcTipoBCIcmsCompra;
    Query.ParamByName('PRDC_BCICMS_COMPRA_VALOR').AsExtended := PrdcBCICMSCompraValor;
    Query.ParamByName('PRDC_BCICMS_ENT').AsExtended := PrdcBCICMSEnt;
    Query.ParamByName('PRDC_FORMULA_BCICMS').AsInteger := PrdcFormulaBCICMS;
    Query.ParamByName('PRDC_ICMS_COMPRA').AsExtended := PrdcIcmsCompra;
    Query.ParamByName('PRDC_ICMS_COMPRA_VALOR').AsExtended := PrdcIcmsCompraValor;
    Query.ParamByName('PRDC_TIPO_PIS_COMPRA').AsString := PrdcTipoPisCompra;
    Query.ParamByName('PRDC_PIS_COMPRA').AsExtended := PrdcPisCompra;
    Query.ParamByName('PRDC_PIS_COMPRA_VALOR').AsExtended := PrdcPisCompraValor;
    Query.ParamByName('PRDC_TIPO_COFINS_COMPRA').AsString := PrdcTipoCofinsCompra;
    Query.ParamByName('PRDC_COFINS_COMPRA').AsExtended := PrdcCofinsCompra;
    Query.ParamByName('PRDC_COFINS_COMPRA_VALOR').AsExtended := PrdcCofinsCompraValor;
    Query.ParamByName('PRDC_TIPO_FCP_CUSTO').AsString := PrdcTipoFCPCusto;
    Query.ParamByName('PRDC_FCP_ST_CUSTO').AsExtended := PrdcFcpSTCusto;
    Query.ParamByName('PRDC_FCP_ST_CUSTO_VALOR').AsExtended := PrdcFcpSTCustoValor;
    Query.ParamByName('PRDC_BASE_PRECO').AsString := PrdcBasePreco;
    Query.ParamByName('PRDC_BASE_PRECO_VALOR').AsExtended := PrdcBasePrecoValor;
    Query.ParamByName('PRDC_DESCONTO_PRECO').AsExtended := PrdcDescontoPreco;
    Query.ParamByName('PRDC_DESC_PRECO_VALOR').AsExtended := PrdcDescPrecoValor;
    Query.ParamByName('PRDC_IMPOSTOS_PRECO').AsExtended := PrdcImpostosPreco;
    Query.ParamByName('PRDC_IMPOSTO_PRECO_VALOR').AsExtended := PrdcImpostoPrecoValor;
    Query.ParamByName('PRDC_DESPESAS_PRECO').AsExtended := PrdcDespesasPreco;
    Query.ParamByName('PRDC_DESP_PRECO_VALOR').AsExtended := PrdcDespPrecoValor;
    Query.ParamByName('PRDC_COMISSAO_VENDA').AsExtended := PrdcComissaoVenda;
    Query.ParamByName('PRDC_COMISSAO_VENDA_VALOR').AsExtended := PrdcComissaoVendaValor;
    Query.ParamByName('PRDC_LUCRO_DESEJADO').AsExtended := PrdcLucroDesejado;
    Query.ParamByName('PRDC_LUCRO_VALOR').AsExtended := PrdcLucroValor;
    Query.ParamByName('PRDC_TIPO_CALCULO').AsString := PrdcTipoCalculo;
    Query.ParamByName('PRDC_TIPO_IMPOSTO_CUSTO').AsString := PrdcTipoImpostoCusto;
    Query.ParamByName('PRDC_IMPOSTO_CUSTO').AsExtended := PrdcImpostoCusto;
    Query.ParamByName('PRDC_IMPOSTO_CUSTO_VALOR').AsExtended := PrdcImpostoCustoValor;
    Query.ParamByName('PRDC_ICMS_VENDA').AsExtended := PrdcICMSVenda;
    Query.ParamByName('PRDC_ICMS_VENDA_VALOR').AsExtended := PrdcICMSVendaValor;
    Query.ParamByName('PRDC_PIS_VENDA').AsExtended := PrdcPisVenda;
    Query.ParamByName('PRDC_PIS_VENDA_VALOR').AsExtended := PrdcPisVendaValor;
    Query.ParamByName('PRDC_COFINS_VENDA').AsExtended := PrdcCofinsVenda;
    Query.ParamByName('PRDC_COFINS_VENDA_VALOR').AsExtended := PrdcCofinsVendaValor;
    Query.ParamByName('PRDC_CUSTO_CONTABIL').AsExtended := PrdcCustoContabil;
    Query.ParamByName('PRDC_CUSTO_AQUISICAO').AsExtended := PrdcCustoAquisicao;
    Query.ParamByName('PRDC_TOTAL_IMPOSTOS').AsExtended := PrdcTotalImpostos;
    Query.ParamByName('PRDC_UF_COMPRA').AsString := PrdcUfCompra;
    Query.ParamByName('PRDC_ESTADO_COMPRA').AsInteger := PrdcEstadoCompra;
    Query.ParamByName('PRDC_ICMS_ALIQ_ENT').AsExtended := PrdcIcmsAliqEnt;
    Query.ParamByName('PRDC_PIS_ALIQ_ENT').AsExtended := PrdcPisAliqEnt;
    Query.ParamByName('PRDC_COFINS_ALIQ_ENT').AsExtended := PrdcCofinsAliqEnt;

    Query.ParamByName('PRDC_TIPO_ICMS_VENDA').AsString := PrdcTipoIcmsVenda;
    Query.ParamByName('PRDC_TIPO_PIS_VENDA').AsString := PrdcTipoPisVenda;
    Query.ParamByName('PRDC_TIPO_COFINS_VENDA').AsString := PrdcTipoCofinsVenda;
    Query.ParamByName('PRDC_TIPO_IMPOSTOS_PRECO').AsString := PrdcTipoImpostoPreco;
    Query.ParamByName('PRDC_TIPO_DESPESAS_PRECO').AsString := PrdcTipoDespesasPreco;
    Query.ParamByName('PRDC_TIPO_COMISSAO_VENDA').AsString := PrdcTipoComissaoVenda;
    Query.ParamByName('PRDC_TIPO_LUCRO_DESEJADO').AsString := PrdcTipoLucroDesejado;
    Query.ParamByName('PRDC_DESCRICAO_CUSTO_1').AsString := PrdcDescricaoCusto1;
    Query.ParamByName('PRDC_TIPO_CUSTO_1').AsString := PrdcTipoCusto1;
    Query.ParamByName('PRDC_VALOR_CUSTO_1').AsExtended := PrdcValorCusto1;
    Query.ParamByName('PRDC_TOTAL_CUSTO_1').AsExtended := PrdcTotalCusto1;
    Query.ParamByName('PRDC_DESCRICAO_CUSTO_2').AsString := PrdcDescricaoCusto2;
    Query.ParamByName('PRDC_TIPO_CUSTO_2').AsString := PrdcTipoCusto2;
    Query.ParamByName('PRDC_VALOR_CUSTO_2').AsExtended := PrdcValorCusto2;
    Query.ParamByName('PRDC_TOTAL_CUSTO_2').AsExtended := PrdcTotalCusto2;
    Query.ParamByName('PRDC_DESCRICAO_CUSTO_3').AsString := PrdcDescricaoCusto3;
    Query.ParamByName('PRDC_TIPO_CUSTO_3').AsString := PrdcTipoCusto3;
    Query.ParamByName('PRDC_VALOR_CUSTO_3').AsExtended := PrdcValorCusto3;
    Query.ParamByName('PRDC_TOTAL_CUSTO_3').AsExtended := PrdcTotalCusto3;
    Query.ParamByName('PRDC_DESCRICAO_VENDA_1').AsString := PrdcDescricaoVenda1;
    Query.ParamByName('PRDC_TIPO_VENDA_1').AsString := PrdcTipoVenda1;
    Query.ParamByName('PRDC_VALOR_VENDA_1').AsExtended := PrdcValorVenda1;
    Query.ParamByName('PRDC_TOTAL_VENDA_1').AsExtended := PrdcTotalVenda1;
    Query.ParamByName('PRDC_DESCRICAO_VENDA_2').AsString := PrdcDescricaoVenda2;
    Query.ParamByName('PRDC_TIPO_VENDA_2').AsString := PrdcTipoVenda2;
    Query.ParamByName('PRDC_VALOR_VENDA_2').AsExtended := PrdcValorVenda2;
    Query.ParamByName('PRDC_TOTAL_VENDA_2').AsExtended := PrdcTotalVenda2;
    Query.ParamByName('PRDC_DESCRICAO_VENDA_3').AsString := PrdcDescricaoVenda3;
    Query.ParamByName('PRDC_TIPO_VENDA_3').AsString := PrdcTipoVenda3;
    Query.ParamByName('PRDC_VALOR_VENDA_3').AsExtended := PrdcValorVenda3;
    Query.ParamByName('PRDC_TOTAL_VENDA_3').AsExtended := PrdcTotalVenda3;
    Query.ParamByName('PRDC_FORMULA_CUSTO_1').AsInteger := PrdcFormulaCusto1;
    Query.ParamByName('PRDC_FORMULA_CUSTO_2').AsInteger := PrdcFormulaCusto2;
    Query.ParamByName('PRDC_FORMULA_CUSTO_3').AsInteger := PrdcFormulaCusto3;
    Query.ParamByName('PRDC_FORMULA_VENDA_1').AsInteger := PrdcFormulaVenda1;
    Query.ParamByName('PRDC_FORMULA_VENDA_2').AsInteger := PrdcFormulaVenda2;
    Query.ParamByName('PRDC_FORMULA_VENDA_3').AsInteger := PrdcFormulaVenda3;
    Query.ParamByName('PRDC_CASAS_DECIMAIS').AsInteger := PrdcCasasDecimais;

    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure TProdutoCusto.IniciarCadastro(Acao: string;
  pAbertura: TParametro);
var
  vMoeda: integer;
begin
  DMProdutoCusto.fdqryTB_PRODUTO_CUSTO.Close;

  if (Acao = 'I') then
  begin
    PrdcProduto := pAbertura.pInteger01;
    PrdcEmpresa       := TGlobal.getInstance.EmpId;
    PrdcComposicaoPreco := TProdutoComposicaoPreco.RetornarComposicaoPrecoProduto(PrdcProduto, PrdcEmpresa);
    CarregarComposicaoCusto();
    CarregarPrecosProdutoAtual();
    CalcularCusto(pAbertura.pTransacao, (PrdcAlterarVenda = 'S'));
    IncluirProdutoCusto(pAbertura.pTransacao);
    pAbertura.pInteger02 := PrdcSequencia;
  end;

  AbrirQuery(pAbertura);
  if (Acao = 'I') or (Acao = 'A') then
  begin
    DMProdutoCusto.fdqryTB_PRODUTO_CUSTO.Edit;
  end
  else
  if (Acao = 'E') or (Acao = 'V') then
  begin
  end;
end;

class function TProdutoCusto.RetornarCustoProduto(pEmpresa, pProduto, pSeq: integer; pTransacao: TFDTransaction): TProdutoCusto;
var
  Query: TFDQuery;
  vProdutoCusto: TProdutoCusto;
begin
  vProdutoCusto := TProdutoCusto.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                                          ');
    Query.SQL.Add('       tb_produto_custo.* ' );
    Query.SQL.Add('   from tb_produto_custo ');
    Query.SQL.Add('   where  (                                                                                       ');
    Query.SQL.Add('       (tb_produto_custo.prdc_empresa = :prdc_empresa)  ');
    Query.SQL.Add('       and (tb_produto_custo.prdc_produto = :prdc_produto)  ');
    Query.SQL.Add('       and (tb_produto_custo.prdc_sequencia = :prdc_sequencia)  ');
    Query.SQL.Add('          )                                                                                       ');
    Query.ParamByName('prdc_empresa').AsInteger := pEmpresa;
    Query.ParamByName('prdc_produto').AsInteger := pProduto;
    Query.ParamByName('prdc_sequencia').AsInteger := pSeq;
    Query.Open;

    if (Query.RecordCount > 0) then
    begin
      vProdutoCusto.PrdcEmpresa := Query.FieldByName('PRDC_EMPRESA').AsInteger;
      vProdutoCusto.PrdcProduto := Query.FieldByName('PRDC_PRODUTO').AsInteger;
      vProdutoCusto.PrdcSequencia := Query.FieldByName('PRDC_SEQUENCIA').AsInteger;
      vProdutoCusto.PrdcDtMovimento := Query.FieldByName('PRDC_DT_MOVIMENTO').AsDateTime;
      vProdutoCusto.PrdcFornecedor := Query.FieldByName('PRDC_FORNECEDOR').AsInteger;
      vProdutoCusto.PrdcPrecoCusto := Query.FieldByName('PRDC_PRECO_CUSTO').AsCurrency;
      vProdutoCusto.PrdcPrecoCustoLiq := Query.FieldByName('PRDC_PRECO_CUSTO_LIQ').AsCurrency;
      vProdutoCusto.PrdcCustoAdicional := Query.FieldByName('PRDC_CUSTO_ADICIONAL').AsCurrency;
      vProdutoCusto.PrdcCustoUN := Query.FieldByName('PRDC_CUSTO_UN').AsCurrency;
      vProdutoCusto.PrdcPrecoCustoCompra := Query.FieldByName('PRDC_PRECO_CUSTO_COMPRA').AsCurrency;
      vProdutoCusto.PrdcLucro := Query.FieldByName('PRDC_LUCRO').AsCurrency;
      vProdutoCusto.PrdcLucroNovo := Query.FieldByName('PRDC_LUCRO_NOVO').AsCurrency;
      vProdutoCusto.PrdcPrecoVenda := Query.FieldByName('PRDC_PRECO_VENDA').AsCurrency;
      vProdutoCusto.PrdcUNCompra := Query.FieldByName('PRDC_UN_COMPRA').AsString;
      vProdutoCusto.PrdcOrigem := Query.FieldByName('PRDC_ORIGEM').AsString;
      vProdutoCusto.PrdcOrigemID := Query.FieldByName('PRDC_ORIGEM_ID').AsInteger;
      vProdutoCusto.PrdcOrigemItem := Query.FieldByName('PRDC_ORIGEM_ITEM').AsInteger;
      vProdutoCusto.PrdcAlterarVenda := Query.FieldByName('PRDC_ALTERAR_PRECO').AsString;
      vProdutoCusto.PrdcSelecionado := Query.FieldByName('PRDC_SELECIONADO').AsString;
      vProdutoCusto.PrdcGondola := Query.FieldByName('PRDC_GONDOLA').AsString;
      vProdutoCusto.PrdcMoeda := Query.FieldByName('PRDC_MOEDA').AsInteger;
      vProdutoCusto.PrdcPrecoVendaNovo := Query.FieldByName('PRDC_PRECO_VENDA_NOVO').AsCurrency;
      vProdutoCusto.PrdcPrecoCustoNovo := Query.FieldByName('PRDC_PRECO_CUSTO_NOVO').AsCurrency;
      vProdutoCusto.PrdcPrecoVendaSug := Query.FieldByName('PRDC_PRECO_VENDA_SUG').AsCurrency;
      vProdutoCusto.PrdcPrecoCompra := Query.FieldByName('PRDC_PRECO_COMPRA').AsCurrency;
      vProdutoCusto.PrdcVariacao := Query.FieldByName('PRDC_VARIACAO').AsInteger;
      vProdutoCusto.PrdcBaseCusto := Query.FieldByName('PRDC_BASE_CUSTO').AsString;
      vProdutoCusto.PrdcBaseCustoValor := Query.FieldByName('PRDC_BASE_CUSTO_VALOR').AsExtended;
      vProdutoCusto.PrdcTipoDescCusto := Query.FieldByName('PRDC_TIPO_DESC_CUSTO').AsString;
      vProdutoCusto.PrdcDescontoCusto := Query.FieldByName('PRDC_DESCONTO_CUSTO').AsExtended;
      vProdutoCusto.PrdcDescCustoValor := Query.FieldByName('PRDC_DESC_CUSTO_VALOR').AsExtended;
      vProdutoCusto.PrdcTipoDespCusto := Query.FieldByName('PRDC_TIPO_DESP_CUSTO').AsString;
      vProdutoCusto.PrdcDespesasCusto := Query.FieldByName('PRDC_DESPESAS_CUSTO').AsExtended;
      vProdutoCusto.PrdcDespCustoValor := Query.FieldByName('PRDC_DESP_CUSTO_VALOR').AsExtended;
      vProdutoCusto.PrdcTipoStCusto := Query.FieldByName('PRDC_TIPO_ST_CUSTO').AsString;
      vProdutoCusto.PrdcIcmsSTCusto := Query.FieldByName('PRDC_ICMS_ST_CUSTO').AsExtended;
      vProdutoCusto.PrdcIcmsSTCustoValor := Query.FieldByName('PRDC_ICMS_ST_CUSTO_VALOR').AsExtended;
      vProdutoCusto.PrdcTipoIPICusto := Query.FieldByName('PRDC_TIPO_IPI_CUSTO').AsString;
      vProdutoCusto.PrdcIpiCusto := Query.FieldByName('PRDC_IPI_CUSTO').AsExtended;
      vProdutoCusto.PrdcIpiCustoValor := Query.FieldByName('PRDC_IPI_CUSTO_VALOR').AsExtended;
      vProdutoCusto.PrdcTipoIcmsCompra := Query.FieldByName('PRDC_TIPO_ICMS_COMPRA').AsString;

      vProdutoCusto.PrdcTipoBCIcmsCompra := Query.FieldByName('PRDC_TIPO_ICMS_COMPRA').AsString;
      vProdutoCusto.PrdcBCICMSCompraValor := Query.FieldByName('PRDC_BCICMS_COMPRA_VALOR').AsExtended;
      vProdutoCusto.PrdcBCICMSEnt := Query.FieldByName('PRDC_BCICMS_ENT').AsExtended;
      vProdutoCusto.PrdcFormulaBCICMS := Query.FieldByName('PRDC_FORMULA_BCICMS').AsInteger;

      vProdutoCusto.PrdcIcmsCompra := Query.FieldByName('PRDC_ICMS_COMPRA').AsExtended;
      vProdutoCusto.PrdcIcmsCompraValor := Query.FieldByName('PRDC_ICMS_COMPRA_VALOR').AsExtended;
      vProdutoCusto.PrdcTipoPisCompra := Query.FieldByName('PRDC_TIPO_PIS_COMPRA').AsString;
      vProdutoCusto.PrdcPisCompra := Query.FieldByName('PRDC_PIS_COMPRA').AsExtended;
      vProdutoCusto.PrdcPisCompraValor := Query.FieldByName('PRDC_PIS_COMPRA_VALOR').AsExtended;
      vProdutoCusto.PrdcTipoCofinsCompra := Query.FieldByName('PRDC_TIPO_COFINS_COMPRA').AsString;
      vProdutoCusto.PrdcCofinsCompra := Query.FieldByName('PRDC_COFINS_COMPRA').AsExtended;
      vProdutoCusto.PrdcCofinsCompraValor := Query.FieldByName('PRDC_COFINS_COMPRA_VALOR').AsExtended;
      vProdutoCusto.PrdcTipoFCPCusto := Query.FieldByName('PRDC_TIPO_FCP_CUSTO').AsString;
      vProdutoCusto.PrdcFcpSTCusto := Query.FieldByName('PRDC_FCP_ST_CUSTO').AsExtended;
      vProdutoCusto.PrdcFcpSTCustoValor := Query.FieldByName('PRDC_FCP_ST_CUSTO_VALOR').AsExtended;
      vProdutoCusto.PrdcBasePreco := Query.FieldByName('PRDC_BASE_PRECO').AsString;
      vProdutoCusto.PrdcBasePrecoValor := Query.FieldByName('PRDC_BASE_PRECO_VALOR').AsExtended;
      vProdutoCusto.PrdcDescontoPreco := Query.FieldByName('PRDC_DESCONTO_PRECO').AsExtended;
      vProdutoCusto.PrdcDescPrecoValor := Query.FieldByName('PRDC_DESC_PRECO_VALOR').AsExtended;
      vProdutoCusto.PrdcImpostosPreco := Query.FieldByName('PRDC_IMPOSTOS_PRECO').AsExtended;
      vProdutoCusto.PrdcImpostoPrecoValor := Query.FieldByName('PRDC_IMPOSTO_PRECO_VALOR').AsExtended;
      vProdutoCusto.PrdcDespesasPreco := Query.FieldByName('PRDC_DESPESAS_PRECO').AsExtended;
      vProdutoCusto.PrdcDespPrecoValor := Query.FieldByName('PRDC_DESP_PRECO_VALOR').AsExtended;
      vProdutoCusto.PrdcComissaoVenda := Query.FieldByName('PRDC_COMISSAO_VENDA').AsExtended;
      vProdutoCusto.PrdcComissaoVendaValor := Query.FieldByName('PRDC_COMISSAO_VENDA_VALOR').AsExtended;
      vProdutoCusto.PrdcLucroDesejado := Query.FieldByName('PRDC_LUCRO_DESEJADO').AsExtended;
      vProdutoCusto.PrdcLucroValor := Query.FieldByName('PRDC_LUCRO_VALOR').AsExtended;
      vProdutoCusto.PrdcTipoCalculo := Query.FieldByName('PRDC_TIPO_CALCULO').AsString;
      vProdutoCusto.PrdcTipoImpostoCusto := Query.FieldByName('PRDC_TIPO_IMPOSTO_CUSTO').AsString;
      vProdutoCusto.PrdcImpostoCusto := Query.FieldByName('PRDC_IMPOSTO_CUSTO').AsExtended;
      vProdutoCusto.PrdcImpostoCustoValor := Query.FieldByName('PRDC_IMPOSTO_CUSTO_VALOR').AsExtended;
      vProdutoCusto.PrdcICMSVenda := Query.FieldByName('PRDC_ICMS_VENDA').AsExtended;
      vProdutoCusto.PrdcICMSVendaValor := Query.FieldByName('PRDC_ICMS_VENDA_VALOR').AsExtended;
      vProdutoCusto.PrdcPisVenda := Query.FieldByName('PRDC_PIS_VENDA').AsExtended;
      vProdutoCusto.PrdcPisVendaValor := Query.FieldByName('PRDC_PIS_VENDA_VALOR').AsExtended;
      vProdutoCusto.PrdcCofinsVenda := Query.FieldByName('PRDC_COFINS_VENDA').AsExtended;
      vProdutoCusto.PrdcCofinsVendaValor := Query.FieldByName('PRDC_COFINS_VENDA_VALOR').AsExtended;
      vProdutoCusto.PrdcCustoContabil := Query.FieldByName('PRDC_CUSTO_CONTABIL').AsExtended;
      vProdutoCusto.PrdcCustoAquisicao := Query.FieldByName('PRDC_CUSTO_AQUISICAO').AsExtended;
      vProdutoCusto.PrdcTotalImpostos := Query.FieldByName('PRDC_TOTAL_IMPOSTOS').AsExtended;
      vProdutoCusto.PrdcUfCompra := Query.FieldByName('PRDC_UF_COMPRA').AsString;
      vProdutoCusto.PrdcEstadoCompra := Query.FieldByName('PRDC_ESTADO_COMPRA').AsInteger;
      vProdutoCusto.PrdcIcmsAliqEnt := Query.FieldByName('PRDC_ICMS_ALIQ_ENT').AsExtended;
      vProdutoCusto.PrdcPisAliqEnt := Query.FieldByName('PRDC_PIS_ALIQ_ENT').AsExtended;
      vProdutoCusto.PrdcCofinsAliqEnt := Query.FieldByName('PRDC_COFINS_ALIQ_ENT').AsExtended;
      vProdutoCusto.PrdcTipoIcmsVenda := Query.FieldByName('PRDC_TIPO_ICMS_VENDA').AsString;
      vProdutoCusto.PrdcTipoPisVenda := Query.FieldByName('PRDC_TIPO_PIS_VENDA').AsString;
      vProdutoCusto.PrdcTipoCofinsVenda := Query.FieldByName('PRDC_TIPO_COFINS_VENDA').AsString;
      vProdutoCusto.PrdcTipoImpostoPreco := Query.FieldByName('PRDC_TIPO_IMPOSTOS_PRECO').AsString;
      vProdutoCusto.PrdcTipoDespesasPreco := Query.FieldByName('PRDC_TIPO_DESPESAS_PRECO').AsString;
      vProdutoCusto.PrdcTipoComissaoVenda := Query.FieldByName('PRDC_TIPO_COMISSAO_VENDA').AsString;
      vProdutoCusto.PrdcTipoLucroDesejado := Query.FieldByName('PRDC_TIPO_LUCRO_DESEJADO').AsString;
      vProdutoCusto.PrdcDescricaoCusto1 := Query.FieldByName('PRDC_DESCRICAO_CUSTO_1').AsString;
      vProdutoCusto.PrdcTipoCusto1 := Query.FieldByName('PRDC_TIPO_CUSTO_1').AsString;
      vProdutoCusto.PrdcValorCusto1 := Query.FieldByName('PRDC_VALOR_CUSTO_1').AsExtended;
      vProdutoCusto.PrdcTotalCusto1 := Query.FieldByName('PRDC_TOTAL_CUSTO_1').AsExtended;
      vProdutoCusto.PrdcDescricaoCusto2 := Query.FieldByName('PRDC_DESCRICAO_CUSTO_2').AsString;
      vProdutoCusto.PrdcTipoCusto2 := Query.FieldByName('PRDC_TIPO_CUSTO_2').AsString;
      vProdutoCusto.PrdcValorCusto2 := Query.FieldByName('PRDC_VALOR_CUSTO_2').AsExtended;
      vProdutoCusto.PrdcTotalCusto2 := Query.FieldByName('PRDC_TOTAL_CUSTO_2').AsExtended;
      vProdutoCusto.PrdcDescricaoCusto3 := Query.FieldByName('PRDC_DESCRICAO_CUSTO_3').AsString;
      vProdutoCusto.PrdcTipoCusto3 := Query.FieldByName('PRDC_TIPO_CUSTO_3').AsString;
      vProdutoCusto.PrdcValorCusto3 := Query.FieldByName('PRDC_VALOR_CUSTO_3').AsExtended;
      vProdutoCusto.PrdcTotalCusto3 := Query.FieldByName('PRDC_TOTAL_CUSTO_3').AsExtended;
      vProdutoCusto.PrdcDescricaoVenda1 := Query.FieldByName('PRDC_DESCRICAO_VENDA_1').AsString;
      vProdutoCusto.PrdcTipoVenda1 := Query.FieldByName('PRDC_TIPO_VENDA_1').AsString;
      vProdutoCusto.PrdcValorVenda1 := Query.FieldByName('PRDC_VALOR_VENDA_1').AsExtended;
      vProdutoCusto.PrdcTotalVenda1 := Query.FieldByName('PRDC_TOTAL_VENDA_1').AsExtended;
      vProdutoCusto.PrdcDescricaoVenda2 := Query.FieldByName('PRDC_DESCRICAO_VENDA_2').AsString;
      vProdutoCusto.PrdcTipoVenda2 := Query.FieldByName('PRDC_TIPO_VENDA_2').AsString;
      vProdutoCusto.PrdcValorVenda2 := Query.FieldByName('PRDC_VALOR_VENDA_2').AsExtended;
      vProdutoCusto.PrdcTotalVenda2 := Query.FieldByName('PRDC_TOTAL_VENDA_2').AsExtended;
      vProdutoCusto.PrdcDescricaoVenda3 := Query.FieldByName('PRDC_DESCRICAO_VENDA_3').AsString;
      vProdutoCusto.PrdcTipoVenda3 := Query.FieldByName('PRDC_TIPO_VENDA_3').AsString;
      vProdutoCusto.PrdcValorVenda3 := Query.FieldByName('PRDC_VALOR_VENDA_3').AsExtended;
      vProdutoCusto.PrdcTotalVenda3 := Query.FieldByName('PRDC_TOTAL_VENDA_3').AsExtended;
      vProdutoCusto.PrdcFormulaCusto1 := Query.FieldByName('PRDC_FORMULA_CUSTO_1').AsInteger;
      vProdutoCusto.PrdcFormulaCusto2 := Query.FieldByName('PRDC_FORMULA_CUSTO_2').AsInteger;
      vProdutoCusto.PrdcFormulaCusto3 := Query.FieldByName('PRDC_FORMULA_CUSTO_3').AsInteger;
      vProdutoCusto.PrdcFormulaVenda1 := Query.FieldByName('PRDC_FORMULA_VENDA_1').AsInteger;
      vProdutoCusto.PrdcFormulaVenda2 := Query.FieldByName('PRDC_FORMULA_VENDA_2').AsInteger;
      vProdutoCusto.PrdcFormulaVenda3 := Query.FieldByName('PRDC_FORMULA_VENDA_3').AsInteger;
    end
    else
      vProdutoCusto.PrdcProduto := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vProdutoCusto;
end;

class function TProdutoCusto.RetornarUltimoCustoFornecedor(pProduto,
  pFornecedor: integer; pUn: string; pData: TDate;
  pTransacao: TFDTransaction): Currency;
var
  Query: TFDQuery;
  proximo_id: integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select first 1                                                        ');
    Query.SQL.Add('   coalesce(tb_produto_custo.prdc_preco_custo_liq, 0) as preco_custo   ');
    Query.SQL.Add(' from tb_produto_custo                                                 ');
    Query.SQL.Add(' where                                                                 ');
    Query.SQL.Add('    (                                                                  ');
    Query.SQL.Add('       (tb_produto_custo.prdc_empresa = :prdc_empresa)                 ');
    Query.SQL.Add('    and                                                                ');
    Query.SQL.Add('       (tb_produto_custo.prdc_produto = :prdc_produto)                 ');
    Query.SQL.Add('    and                                                                ');
    Query.SQL.Add('       (tb_produto_custo.prdc_fornecedor = :prdc_fornecedor)           ');
    Query.SQL.Add('    and                                                                ');
    Query.SQL.Add('       (tb_produto_custo.prdc_un_compra = :prdc_un_compra)             ');
    Query.SQL.Add('    and                                                                ');
    Query.SQL.Add('       (tb_produto_custo.prdc_dt_movimento <= :data)                   ');
    Query.SQL.Add('    )                                                                  ');
    Query.SQL.Add(' order by tb_produto_custo.prdc_dt_movimento desc, tb_produto_custo.prdc_sequencia desc ');
    Query.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prdc_produto').AsInteger := pProduto;
    Query.ParamByName('prdc_fornecedor').AsInteger := pFornecedor;
    Query.ParamByName('prdc_un_compra').AsString := pUn;
    Query.ParamByName('data').AsDate := pData;
    Query.Open();
    Result := Query.FieldByName('preco_custo').AsCurrency;
  finally
    FreeAndNil(Query);
  end;
end;


Function TProdutoCusto.RetornarValorFormula(pFormula: Integer;
  pTransacao: TFDTransaction): Currency;
var
  Query, QueryForm: TFDQuery;
  proximo_id: integer;
  vFormula: TFormula;
  I: Integer;
  Field: TField;
begin
  vFormula := TFormula.RetornarDadosFormula(pFormula);

  if (vFormula.FrmFormula <> EmptyStr) then
  begin
    // abre query correspondente ao custo para alimentar possiveis parametros
    QueryForm := TFDQuery.Create(nil);
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := pTransacao;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('select * ');
      Query.SQL.Add('from tb_produto_custo                                      ');
      Query.SQL.Add('where                                                      ');
      Query.SQL.Add('  (tb_produto_custo.prdc_empresa = :prdc_empresa)          ');
      Query.SQL.Add('  and (tb_produto_custo.prdc_produto = :prdc_produto)      ');
      Query.SQL.Add('  and (tb_produto_custo.prdc_sequencia = :prdc_sequencia)  ');
      Query.ParamByName('prdc_empresa').AsInteger := PrdcEmpresa;
      Query.ParamByName('prdc_produto').AsInteger := PrdcProduto;
      Query.ParamByName('prdc_sequencia').AsInteger := PrdcSequencia;
      Query.Open;


      QueryForm.Connection := DMBase.fdconBase;
      QueryForm.Transaction := pTransacao;
      QueryForm.Close;
      QueryForm.SQL.Clear;
      QueryForm.SQL.Text := vFormula.FrmFormula;

      for I := 0 to QueryForm.Params.Count - 1 do
      begin
        // Procura por um campo na QueryOrigem com o mesmo nome do parâmetro
        Field := Query.FindField(QueryForm.Params[I].Name);
        if Assigned(Field) then
        begin
          QueryForm.Params[I].Value := Field.Value;
        end;
      end;


      QueryForm.Open;

      Field := QueryForm.FindField('valor');
      if Assigned(Field) then
      begin
        Result := Field.AsCurrency;
      end
      else
        Result := 0;


    finally
      QueryForm.Close;
      Query.Close;
      FreeAndNil(Query);
      FreeAndNil(QueryForm);
    end;
  end;
end;

class function TProdutoCusto.SequencialProdutoCusto(pProduto: integer;
  pTransacao: TFDTransaction): integer;
var
  Query: TFDQuery;
  proximo_id: integer;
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

end.

