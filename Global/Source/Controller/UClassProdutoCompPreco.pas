unit UClassProdutoCompPreco;

interface

Uses UDMBase, UClassGlobal, UDMProduto, SysUtils, FireDAC.Comp.Client, DB, StrUtils, Vcl.Dialogs, Vcl.Controls, Classes, cxGridDBTableView;

type
  TProdutoComposicaoPreco = Class
  Protected
    FPrdpProduto: integer;
    FPrdpEmpresa: integer;
    FPrdpBaseCusto: String;
    FPrdpBaseCustoValor: Extended;
    FPrdpTipoDescCusto: String;
    FPrdpDescontoCusto: Extended;
    FPrdpTipoDespCusto: String;
    FPrdpDespesasCusto: Extended;
    FPrdpTipoStCusto: String;
    FPrdpIcmsSTCusto: Extended;
    FPrdpTipoIPICusto: String;
    FPrdpIpiCusto: Extended;
    FPrdpTipoFCPCusto: String;
    FPrdpFcpSTCusto: Extended;
    FPrdpPrecoCusto: Extended;
    FPrdpBasePreco: String;
    FPrdpDescontoPreco: Extended;
    FPrdpTipoImpostosPreco: String;
    FPrdpImpostosPreco: Extended;
    FPrdpTipoDespesasPreco: String;
    FPrdpDespesasPreco: Extended;
    FPrdpTipoComissaoVenda: String;
    FPrdpComissaoVenda: Extended;
    FPrdpTipoLucroDesejado: String;
    FPrdpLucroDesejado: Extended;
    FPrdpTipoCalculo: String;
    FPrdpTipoImpostoCusto: String;
    FPrdpImpostoCusto: Extended;
    FPrdpTipoICMSVenda: String;
    FPrdpICMSVenda: Extended;
    FPrdpCasasDecimais: integer;
    FPrdpTipoBCICMSCompra: String;
    FPrdpFormulaBCICMS: integer;
    FPrdpTipoICMSCompra: String;
    FPrdpICMSCompra: Extended;
    FPrdpTipoPISCompra: String;
    FPrdpPISCompra: Extended;
    FPrdpTipoPISVenda: String;
    FPrdpPISVenda: Extended;
    FPrdpTipoCOFINSCompra: String;
    FPrdpCOFINSCompra: Extended;
    FPrdpTipoCOFINSVenda: String;
    FPrdpCOFINSVenda: Extended;

    FPrdpBuscarComposicaoPreco: String;

    FPrdpDescricaoCusto1: String;
    FPrdpTipoCusto1: String;
    FPrdpValorCusto1: Extended;
    FPrdpFormulaCusto1: Integer;

    FPrdpDescricaoCusto2: String;
    FPrdpTipoCusto2: String;
    FPrdpValorCusto2: Extended;
    FPrdpFormulaCusto2: Integer;

    FPrdpDescricaoCusto3: String;
    FPrdpTipoCusto3: String;
    FPrdpValorCusto3: Extended;
    FPrdpFormulaCusto3: Integer;

    FPrdpDescricaoVenda1: String;
    FPrdpTipoVenda1: String;
    FPrdpValorVenda1: Extended;
    FPrdpFormulaVenda1: Integer;

    FPrdpDescricaoVenda2: String;
    FPrdpTipoVenda2: String;
    FPrdpValorVenda2: Extended;
    FPrdpFormulaVenda2: Integer;

    FPrdpDescricaoVenda3: String;
    FPrdpTipoVenda3: String;
    FPrdpValorVenda3: Extended;
    FPrdpFormulaVenda3: Integer;


    QryCompPrecoAnterior, QryCompPrecoNovo: TFDQuery;
    vAcaoPreco: String;

  Published
    property PrdpProduto: integer read FPrdpProduto write FPrdpProduto;
    property PrdpEmpresa: integer read FPrdpEmpresa write FPrdpEmpresa;
    property PrdpBaseCusto: String read FPrdpBaseCusto write FPrdpBaseCusto;
    property PrdpBaseCustoValor: Extended read FPrdpBaseCustoValor write FPrdpBaseCustoValor;
    property PrdpTipoDescCusto: String read FPrdpTipoDescCusto write FPrdpTipoDescCusto;
    property PrdpDescontoCusto: Extended read FPrdpDescontoCusto write FPrdpDescontoCusto;
    property PrdpTipoDespCusto: String read FPrdpTipoDespCusto write FPrdpTipoDespCusto;
    property PrdpDespesasCusto: Extended read FPrdpDespesasCusto write FPrdpDespesasCusto;
    property PrdpTipoStCusto: String read FPrdpTipoStCusto write FPrdpTipoStCusto;
    property PrdpIcmsSTCusto: Extended read FPrdpIcmsSTCusto write FPrdpIcmsSTCusto;
    property PrdpTipoIPICusto: String read FPrdpTipoIPICusto write FPrdpTipoIPICusto;
    property PrdpIpiCusto: Extended read FPrdpIpiCusto write FPrdpIpiCusto;
    property PrdpTipoFCPCusto: String read FPrdpTipoFCPCusto write FPrdpTipoFCPCusto;
    property PrdpFcpSTCusto: Extended read FPrdpFcpSTCusto write FPrdpFcpSTCusto;
    property PrdpPrecoCusto: Extended read FPrdpPrecoCusto write FPrdpPrecoCusto;
    property PrdpBasePreco: String read FPrdpBasePreco write FPrdpBasePreco;
    property PrdpDescontoPreco: Extended read FPrdpDescontoPreco write FPrdpDescontoPreco;
    property PrdpTipoImpostosPreco: String read FPrdpTipoImpostosPreco write FPrdpTipoImpostosPreco;
    property PrdpImpostosPreco: Extended read FPrdpImpostosPreco write FPrdpImpostosPreco;
    property PrdpTipoDespesasPreco: String read FPrdpTipoDespesasPreco write FPrdpTipoDespesasPreco;
    property PrdpDespesasPreco: Extended read FPrdpDespesasPreco write FPrdpDespesasPreco;
    property PrdpTipoComissaoVenda: String read FPrdpTipoComissaoVenda write FPrdpTipoComissaoVenda;
    property PrdpComissaoVenda: Extended read FPrdpComissaoVenda write FPrdpComissaoVenda;
    property PrdpTipoLucroDesejado: String read FPrdpTipoLucroDesejado write FPrdpTipoLucroDesejado;
    property PrdpLucroDesejado: Extended read FPrdpLucroDesejado write FPrdpLucroDesejado;
    property PrdpTipoCalculo: String read FPrdpTipoCalculo write FPrdpTipoCalculo;
    property PrdpTipoImpostoCusto: String read FPrdpTipoImpostoCusto write FPrdpTipoImpostoCusto;
    property PrdpImpostoCusto: Extended read FPrdpImpostoCusto write FPrdpImpostoCusto;
    property PrdpTipoICMSVenda: String read FPrdpTipoICMSVenda write FPrdpTipoICMSVenda;
    property PrdpICMSVenda: Extended read FPrdpICMSVenda write FPrdpICMSVenda;
    property PrdpCasasDecimais: integer read FPrdpCasasDecimais write FPrdpCasasDecimais;
    property PrdpTipoICMSCompra: String read FPrdpTipoICMSCompra write FPrdpTipoICMSCompra;
    property PrdpTipoBCICMSCompra: String read FPrdpTipoBCICMSCompra write FPrdpTipoBCICMSCompra;
    property PrdpFormulaBCICMS: Integer read FPrdpFormulaBCICMS write FPrdpFormulaBCICMS;
    property PrdpICMSCompra: Extended read FPrdpICMSCompra write FPrdpICMSCompra;
    property PrdpTipoPISCompra: String read FPrdpTipoPISCompra write FPrdpTipoPISCompra;
    property PrdpPISCompra: Extended read FPrdpPISCompra write FPrdpPISCompra;
    property PrdpTipoPISVenda: String read FPrdpTipoPISVenda write FPrdpTipoPISVenda;
    property PrdpPISVenda: Extended read FPrdpPISVenda write FPrdpPISVenda;
    property PrdpTipoCOFINSCompra: String read FPrdpTipoCOFINSCompra write FPrdpTipoCOFINSCompra;
    property PrdpCOFINSCompra: Extended read FPrdpCOFINSCompra write FPrdpCOFINSCompra;
    property PrdpTipoCOFINSVenda: String read FPrdpTipoCOFINSVenda write FPrdpTipoCOFINSVenda;
    property PrdpCOFINSVenda: Extended read FPrdpCOFINSVenda write FPrdpCOFINSVenda;
    property PrdpBuscarComposicaoPreco: String read FPrdpBuscarComposicaoPreco write FPrdpBuscarComposicaoPreco;

    property PrdpDescricaoCusto1: String read FPrdpDescricaoCusto1 write FPrdpDescricaoCusto1;
    property PrdpTipoCusto1: String read FPrdpTipoCusto1 write FPrdpTipoCusto1;
    property PrdpValorCusto1: Extended read FPrdpValorCusto1 write FPrdpValorCusto1;
    property PrdpFormulaCusto1: Integer read FPrdpFormulaCusto1 write FPrdpFormulaCusto1;

    property PrdpDescricaoCusto2: String read FPrdpDescricaoCusto2 write FPrdpDescricaoCusto2;
    property PrdpTipoCusto2: String read FPrdpTipoCusto2 write FPrdpTipoCusto2;
    property PrdpValorCusto2: Extended read FPrdpValorCusto2 write FPrdpValorCusto2;
    property PrdpFormulaCusto2: Integer read FPrdpFormulaCusto2 write FPrdpFormulaCusto2;

    property PrdpDescricaoCusto3: String read FPrdpDescricaoCusto3 write FPrdpDescricaoCusto3;
    property PrdpTipoCusto3: String read FPrdpTipoCusto3 write FPrdpTipoCusto3;
    property PrdpValorCusto3: Extended read FPrdpValorCusto3 write FPrdpValorCusto3;
    property PrdpFormulaCusto3: Integer read FPrdpFormulaCusto3 write FPrdpFormulaCusto3;

    property PrdpDescricaoVenda1: String read FPrdpDescricaoVenda1 write FPrdpDescricaoVenda1;
    property PrdpTipoVenda1: String read FPrdpTipoVenda1 write FPrdpTipoVenda1;
    property PrdpValorVenda1: Extended read FPrdpValorVenda1 write FPrdpValorVenda1;
    property PrdpFormulaVenda1: Integer read FPrdpFormulaVenda1 write FPrdpFormulaVenda1;

    property PrdpDescricaoVenda2: String read FPrdpDescricaoVenda2 write FPrdpDescricaoVenda2;
    property PrdpTipoVenda2: String read FPrdpTipoVenda2 write FPrdpTipoVenda2;
    property PrdpValorVenda2: Extended read FPrdpValorVenda2 write FPrdpValorVenda2;
    property PrdpFormulaVenda2: Integer read FPrdpFormulaVenda2 write FPrdpFormulaVenda2;

    property PrdpDescricaoVenda3: String read FPrdpDescricaoVenda3 write FPrdpDescricaoVenda3;
    property PrdpTipoVenda3: String read FPrdpTipoVenda3 write FPrdpTipoVenda3;
    property PrdpValorVenda3: Extended read FPrdpValorVenda3 write FPrdpValorVenda3;
    property PrdpFormulaVenda3: Integer read FPrdpFormulaVenda3 write FPrdpFormulaVenda3;


    class procedure AbrirQueryComposicaoPreco(pAbertura: TParametro);
    class function RetornarComposicaoPrecoProduto(pProdutoId, pEmpresa: integer): TProdutoComposicaoPreco;
    class procedure ExcluirProdutoCompPreco(pProduto: integer);
    class function AbrirManutencao(AOwner: TComponent; pAcao: String; pAbertura: TParametro): Integer;

    class procedure AbrirTabelaTemporariaAlterar();
    class function AlterarComposicaoProdutosSelecionados(pRegistros: TCxGridDBTableView): Integer;

    function TrocarEmpresaComposicaoPreco(pAberturaProduto: TParametro): Boolean;
    procedure IniciarCadastro(pAbertura: TParametro);
    procedure FinalizarCadastro(Botao: string);
    procedure PreencherComConfiguracao();

  End;

implementation

  { TProdutoComposicaoPreco }

uses UClassProduto, UClassProdutoCusto, UClassAuditoria,
  UDMProdutoComposicaoPreco, UClassProdutoTributacao, UClassProdutoConf,
  UDMProdutoConf, UntPesquisar, UManProdutoComposicaoPreco, USplash,
  ULoadingNFe;

class function TProdutoComposicaoPreco.AbrirManutencao(AOwner: TComponent;
  pAcao: String; pAbertura: TParametro): Integer;
begin
  try
    FrmManProdutoComposicaoPreco := TFrmManProdutoComposicaoPreco.Create(AOwner, pAcao, pAbertura);
    if (FrmManProdutoComposicaoPreco.ShowModal = mrOk) then
      result := FrmManProdutoComposicaoPreco.ParametroAbertura.pInteger01
    else
      result := 0;
  finally
    FreeAndNil(FrmManProdutoComposicaoPreco);
  end;
end;

class procedure TProdutoComposicaoPreco.AbrirQueryComposicaoPreco(
  pAbertura: TParametro);
begin
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECO.Close;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECO.ParamByName('prdp_produto').AsInteger := pAbertura.pInteger01;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECO.ParamByName('prdp_empresa').AsInteger := pAbertura.pInteger02;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECO.Open;
end;

class procedure TProdutoComposicaoPreco.AbrirTabelaTemporariaAlterar;
begin
  // se configuração não estiver aberta
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERAR.Close;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERAR.Open;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERAR.Edit;

  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_BASE_CUSTO.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_BASE_CUSTO.AsString;

  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_DESC_CUSTO.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_DESC_CUSTO.AsString;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_DESCONTO_CUSTO.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_DESCONTO_CUSTO.AsCurrency;

  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_DESP_CUSTO.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_DESP_CUSTO.AsString;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_DESPESAS_CUSTO.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_DESPESAS_CUSTO.AsCurrency;

  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_IMPOSTO_CUSTO.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_IMPOSTO_CUSTO.AsString;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_IMPOSTO_CUSTO.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_IMPOSTO_CUSTO.AsCurrency;

  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_ST_CUSTO.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_ST_CUSTO.AsString;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_ICMS_ST_CUSTO.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_ICMS_ST_CUSTO.AsCurrency;

  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_IPI_CUSTO.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_IPI_CUSTO.AsString;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_IPI_CUSTO.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_IPI_CUSTO.AsCurrency;

  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_FCP_CUSTO.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_FCP_CUSTO.AsString;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_FCP_ST_CUSTO.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_FCP_ST_CUSTO.AsCurrency;

  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_BCICMS_COMPRA.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_BCICMS_COMPRA.AsString;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_FORMULA_BCICMS.AsInteger := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_FORMULA_BCICMS.AsInteger;

  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_ICMS_COMPRA.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_ICMS_COMPRA.AsString;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_ICMS_COMPRA.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_ICMS_COMPRA.AsCurrency;

  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_PIS_COMPRA.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_PIS_COMPRA.AsString;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_PIS_COMPRA.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_PIS_COMPRA.AsCurrency;

  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_COFINS_COMPRA.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_COFINS_COMPRA.AsString;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_COFINS_COMPRA.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_COFINS_COMPRA.AsCurrency;

  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_CUSTO_1.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_CUSTO_1.AsString;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_CUSTO_2.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_CUSTO_2.AsString;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_CUSTO_3.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_CUSTO_3.AsString;

  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_DESCRICAO_CUSTO_1.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_DESCRICAO_CUSTO_1.AsString;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_DESCRICAO_CUSTO_2.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_DESCRICAO_CUSTO_2.AsString;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_DESCRICAO_CUSTO_3.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_DESCRICAO_CUSTO_3.AsString;

  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_VALOR_CUSTO_1.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_VALOR_CUSTO_1.AsCurrency;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_VALOR_CUSTO_2.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_VALOR_CUSTO_2.AsCurrency;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_VALOR_CUSTO_3.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_VALOR_CUSTO_3.AsCurrency;

  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_FORMULA_CUSTO_1.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_FORMULA_CUSTO_1.AsCurrency;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_FORMULA_CUSTO_2.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_FORMULA_CUSTO_2.AsCurrency;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_FORMULA_CUSTO_3.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_FORMULA_CUSTO_3.AsCurrency;


  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_CALCULO.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_CALCULO.AsString;

  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_BASE_PRECO.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_BASE_PRECO.AsString;

  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_ICMS_VENDA.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_ICMS_VENDA.AsString;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_ICMS_VENDA.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_ICMS_VENDA.AsCurrency;

  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_PIS_VENDA.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_PIS_VENDA.AsString;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_PIS_VENDA.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_PIS_VENDA.AsCurrency;

  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_COFINS_VENDA.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_COFINS_VENDA.AsString;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_COFINS_VENDA.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_COFINS_VENDA.AsCurrency;

//  DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_DESCONTO_VENDA.AsString := 'C';
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_DESCONTO_PRECO.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_DESCONTO_PRECO.AsCurrency;

  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_IMPOSTOS_PRECO.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_IMPOSTOS_PRECO.AsString;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_IMPOSTOS_PRECO.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_IMPOSTOS_PRECO.AsCurrency;

  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_DESPESAS_PRECO.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_DESPESAS_PRECO.AsString;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_DESPESAS_PRECO.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_DESPESAS_PRECO.AsCurrency;

  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_COMISSAO_VENDA.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_COMISSAO_VENDA.AsString;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_COMISSAO_VENDA.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_COMISSAO_VENDA.AsCurrency;

  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_LUCRO_DESEJADO.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_LUCRO_DESEJADO.AsString;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_LUCRO_DESEJADO.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_LUCRO_DESEJADO.AsCurrency;

  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_VENDA_1.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_VENDA_1.AsString;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_VENDA_2.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_VENDA_2.AsString;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_VENDA_3.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_VENDA_3.AsString;

  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_DESCRICAO_VENDA_1.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_DESCRICAO_VENDA_1.AsString;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_DESCRICAO_VENDA_2.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_DESCRICAO_VENDA_2.AsString;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_DESCRICAO_VENDA_3.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_DESCRICAO_VENDA_3.AsString;

  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_VALOR_VENDA_1.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_VALOR_VENDA_1.AsCurrency;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_VALOR_VENDA_2.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_VALOR_VENDA_2.AsCurrency;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_VALOR_VENDA_3.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_VALOR_VENDA_3.AsCurrency;

  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_FORMULA_VENDA_1.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_FORMULA_VENDA_1.AsCurrency;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_FORMULA_VENDA_2.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_FORMULA_VENDA_2.AsCurrency;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_FORMULA_VENDA_3.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_FORMULA_VENDA_3.AsCurrency;


  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_CASAS_DECIMAIS.AsInteger := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_CASAS_DECIMAIS.AsInteger;

end;

class function TProdutoComposicaoPreco.AlterarComposicaoProdutosSelecionados(
  pRegistros: TCxGridDBTableView): Integer;
var
  vParametroCompPreco: TParametro;
  vRetorno, I, vIdProduto: Integer;
  procedure AlterarCompProduto(pProduto: Integer);
  var
    vController : TProdutoComposicaoPreco;
    vParametroPreco: Tparametro;
    vCampo: TField;
    J: Integer;
  begin
    vController := TProdutoComposicaoPreco.Create;
    try
      while (DMProduto.fdtrnsProduto.Active) do
        DMProduto.fdtrnsProduto.Commit;

      DMProduto.fdtrnsProduto.StartTransaction;
      try
        vParametroPreco.pInteger01 := pProduto;
        vParametroPreco.pInteger02 := TGlobal.getInstance.EmpID;
        vController.IniciarCadastro(vParametroPreco);
        for J := 0 to DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERAR.Fields.Count - 1 do
        begin
          vCampo := DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECO.FindField(DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERAR.Fields[J].FieldName);
          if (vCampo <> nil) then
          begin
            if (vCampo.FieldName = 'PRDP_EMPRESA') then
            begin
              vCampo.value := TGlobal.GetInstance.EmpId;
            end
            else
            if (vCampo.FieldName = 'PRDP_PRODUTO') then
            begin
              vCampo.value := pProduto;
            end
            else
              vCampo.value := DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERAR.Fields[J].Value;
          end;
        end;
        vController.FinalizarCadastro('CON');
        if (DMProduto.fdtrnsProduto.Active) then
          DMProduto.fdtrnsProduto.Commit;
      except
        on ex: Exception do
        begin
          vController.FinalizarCadastro('CAN');
          if (DMProduto.fdtrnsProduto.Active) then
            DMProduto.fdtrnsProduto.Rollback;
          raise Exception.Create('Erro no Produto: ' + IntToStr(pProduto) + sLineBreak + 'Erro: ' + ex.Message);
        end;
      end;
    finally
      FreeAndNil(vController);
    end;
  end;
begin
  InitParametro(vParametroCompPreco);
  vParametroCompPreco.pInteger02 := TGlobal.getInstance.EmpID;
  vParametroCompPreco.pString01 := IntToStr(pRegistros.Controller.SelectedRecordCount) + ' PRODUTOS SELECIONADOS';

  // Abrir tabela temporaria
  TProdutoConf.AbrirQueryCompPrecoConf(vParametroCompPreco.pInteger02);
  TProdutoComposicaoPreco.AbrirTabelaTemporariaAlterar();
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_EMPRESA.AsInteger := TGlobal.getInstance.EmpID;
  DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERARPRDP_BUSCAR_COMPOSICAO_PRECO.AsString := 'P';
  try
    vRetorno := TProdutoComposicaoPreco.AbrirManutencao(nil, 'A', vParametroCompPreco);
    if (vRetorno > 0) then
    begin
      if (MessageDlg('Tem certeza que deseja alterar Composição de Preço dos produtos selecionadosó', mtConfirmation, mbYesNo, 0) <> mrYes) then
        Exit;

      try
        ConstruiSplash('Alterando Composição Preço', 'V', True);
        FrmSplash.pbProgresso.Position := 1;
        FrmSplash.pbProgresso.Properties.Min := 1;
        FrmSplash.pbProgresso.Properties.Max := pRegistros.Controller.SelectedRecordCount;

        for I := 0 to pRegistros.Controller.SelectedRecordCount - 1 do
        begin
          vRetorno := I + 1;
          FrmSplash.pbProgresso.Position := I + 1;
          FrmSplash.pbProgresso.Refresh;

          vIdProduto := Integer(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex,
            pRegistros.GetColumnByFieldName('PRD_ID').Index]);

          AlterarCompProduto(vIdProduto);


        end;
        Result := vRetorno;
      finally
        DestruirSplash();
      end;
    end;

    Result := vRetorno;
  finally
    DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERAR.EmptyDataSet;
    DMProdutoComposicaoPreco.fdmtbPROD_COMP_PRECO_ALTERAR.Close;
    TProdutoConf.FecharQueryCompPrecoConf();
  end;
end;

class procedure TProdutoComposicaoPreco.ExcluirProdutoCompPreco(
  pProduto: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_PRODUTO_COMP_PRECO          ');
    Query.SQL.Add(' where                                         ');
    Query.SQL.Add('      (PRDP_PRODUTO = :PRDP_PRODUTO)  ');

    Query.ParamByName('PRDP_PRODUTO').AsInteger := pProduto;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure TProdutoComposicaoPreco.FinalizarCadastro(Botao: String);
var
  vProdutoID: String;
  vProdutoDescricao: String;
  vProdutoFechado: Boolean;
begin
  if (Botao = 'CON') then
  begin
    vProdutoFechado := not(DMProduto.fdqryTB_PRODUTO.Active);
    try
      if (vProdutoFechado) then
      begin
        DMProduto.fdqryTB_PRODUTO.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
        DMProduto.fdqryTB_PRODUTO.ParamByName('prd_id').AsInteger := DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_PRODUTO.AsInteger;
        DMProduto.fdqryTB_PRODUTO.Open;
      end;


      vProdutoID := DMProduto.fdqryTB_PRODUTOPRD_ID.AsString;
      vProdutoDescricao := 'Emp: ' + DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_EMPRESA.AsString +
                           ' Produto: ' + DMProduto.fdqryTB_PRODUTOPRD_CODIGO.AsString + ' - ' +DMProduto.fdqryTB_PRODUTOPRD_DESCRICAO.AsString;
      // Gravar Auditoria
      QryCompPrecoNovo := DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECO;

      UClassAuditoria.AuditarQuery('TB_PRODUTO', 'PRODUTOS PRODUTO COMP PRECO', vProdutoID, vProdutoDescricao, vAcaoPreco, getNow, QryCompPrecoAnterior,
            QryCompPrecoNovo, DMProduto.fdtrnsProduto, TGlobal.GetInstance.UsuId, 0,
            DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_EMPRESA.AsInteger);

      if (DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECO.State in [dsEdit, dsInsert]) then
        DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECO.Post;

    finally
      if (vProdutoFechado) then
      begin
        DMProduto.fdqryTB_PRODUTO.Close;
      end;
    end;
  end
  else if (Botao = 'CAN') then
  begin
    if (DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECO.State in [dsEdit]) then
      DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECO.Cancel;
  end;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECO.Close;
  TProdutoConf.FecharQueryCompPrecoConf;
end;

procedure TProdutoComposicaoPreco.IniciarCadastro(pAbertura: TParametro);
begin
  // se configuração não estiver aberta
  TProdutoConf.AbrirQueryCompPrecoConf(pAbertura.pInteger02);
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECO.Close;

  AbrirQueryComposicaoPreco(pAbertura);

  if (DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECO.RecordCount = 0) then
  begin
    vAcaoPreco := 'I';
    // Incluir registro Produto Tributos
    DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECO.Insert;
    DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_PRODUTO.AsInteger := pAbertura.pInteger01;
    DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_EMPRESA.AsInteger := pAbertura.pInteger02;

    // Alimentar com configuração
    PreencherComConfiguracao();

    // Comitar Produto Tributo para gravar no banco
    if (DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECO.State in [dsEdit, dsInsert]) then
      DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECO.Post;

  end
  else
  begin
    vAcaoPreco := 'A';
    // Copiar Query Tributos para Auditar
    QryCompPrecoAnterior := TFDQuery.Create(nil);
    QryCompPrecoAnterior.Connection := DMBase.fdconBase;
    QryCompPrecoAnterior.Transaction := DMProduto.fdtrnsProduto;
    QryCompPrecoAnterior.Close;
    QryCompPrecoAnterior.SQL.Clear;
    QryCompPrecoAnterior.SQL.Text := DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECO.SQL.Text;
    QryCompPrecoAnterior.ParamByName('prdp_produto').AsInteger := pAbertura.pInteger01;
    QryCompPrecoAnterior.ParamByName('prdp_empresa').AsInteger := pAbertura.pInteger02;
    QryCompPrecoAnterior.Open;
  end;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECO.Edit;
end;

procedure TProdutoComposicaoPreco.PreencherComConfiguracao;
begin
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_BASE_CUSTO.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_BASE_CUSTO.AsString;

  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_DESC_CUSTO.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_DESC_CUSTO.AsString;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_DESCONTO_CUSTO.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_DESCONTO_CUSTO.AsCurrency;

  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_DESP_CUSTO.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_DESP_CUSTO.AsString;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_DESPESAS_CUSTO.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_DESPESAS_CUSTO.AsCurrency;

  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_IMPOSTO_CUSTO.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_IMPOSTO_CUSTO.AsString;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_IMPOSTO_CUSTO.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_IMPOSTO_CUSTO.AsCurrency;

  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_ST_CUSTO.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_ST_CUSTO.AsString;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_ICMS_ST_CUSTO.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_ICMS_ST_CUSTO.AsCurrency;

  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_IPI_CUSTO.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_IPI_CUSTO.AsString;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_IPI_CUSTO.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_IPI_CUSTO.AsCurrency;

  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_FCP_CUSTO.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_FCP_CUSTO.AsString;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_FCP_ST_CUSTO.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_FCP_ST_CUSTO.AsCurrency;

  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_BCICMS_COMPRA.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_BCICMS_COMPRA.AsString;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_FORMULA_BCICMS.AsInteger := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_FORMULA_BCICMS.AsInteger;

  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_ICMS_COMPRA.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_ICMS_COMPRA.AsString;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_ICMS_COMPRA.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_ICMS_COMPRA.AsCurrency;

  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_PIS_COMPRA.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_PIS_COMPRA.AsString;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_PIS_COMPRA.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_PIS_COMPRA.AsCurrency;

  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_COFINS_COMPRA.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_COFINS_COMPRA.AsString;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_COFINS_COMPRA.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_COFINS_COMPRA.AsCurrency;

  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_CUSTO_1.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_CUSTO_1.AsString;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_CUSTO_2.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_CUSTO_2.AsString;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_CUSTO_3.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_CUSTO_3.AsString;

  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_DESCRICAO_CUSTO_1.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_DESCRICAO_CUSTO_1.AsString;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_DESCRICAO_CUSTO_2.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_DESCRICAO_CUSTO_2.AsString;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_DESCRICAO_CUSTO_3.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_DESCRICAO_CUSTO_3.AsString;

  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_VALOR_CUSTO_1.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_VALOR_CUSTO_1.AsCurrency;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_VALOR_CUSTO_2.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_VALOR_CUSTO_2.AsCurrency;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_VALOR_CUSTO_3.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_VALOR_CUSTO_3.AsCurrency;

  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_FORMULA_CUSTO_1.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_FORMULA_CUSTO_1.AsCurrency;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_FORMULA_CUSTO_2.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_FORMULA_CUSTO_2.AsCurrency;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_FORMULA_CUSTO_3.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_FORMULA_CUSTO_3.AsCurrency;


  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_CALCULO.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_CALCULO.AsString;

  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_BASE_PRECO.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_BASE_PRECO.AsString;

  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_ICMS_VENDA.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_ICMS_VENDA.AsString;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_ICMS_VENDA.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_ICMS_VENDA.AsCurrency;

  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_PIS_VENDA.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_PIS_VENDA.AsString;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_PIS_VENDA.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_PIS_VENDA.AsCurrency;

  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_COFINS_VENDA.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_COFINS_VENDA.AsString;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_COFINS_VENDA.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_COFINS_VENDA.AsCurrency;

//  DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_DESCONTO_VENDA.AsString := 'C';
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_DESCONTO_PRECO.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_DESCONTO_PRECO.AsCurrency;

  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_IMPOSTOS_PRECO.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_IMPOSTOS_PRECO.AsString;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_IMPOSTOS_PRECO.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_IMPOSTOS_PRECO.AsCurrency;

  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_DESPESAS_PRECO.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_DESPESAS_PRECO.AsString;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_DESPESAS_PRECO.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_DESPESAS_PRECO.AsCurrency;

  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_COMISSAO_VENDA.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_COMISSAO_VENDA.AsString;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_COMISSAO_VENDA.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_COMISSAO_VENDA.AsCurrency;

  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_LUCRO_DESEJADO.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_LUCRO_DESEJADO.AsString;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_LUCRO_DESEJADO.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_LUCRO_DESEJADO.AsCurrency;

  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_VENDA_1.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_VENDA_1.AsString;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_VENDA_2.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_VENDA_2.AsString;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_VENDA_3.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_VENDA_3.AsString;

  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_DESCRICAO_VENDA_1.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_DESCRICAO_VENDA_1.AsString;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_DESCRICAO_VENDA_2.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_DESCRICAO_VENDA_2.AsString;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_DESCRICAO_VENDA_3.AsString := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_DESCRICAO_VENDA_3.AsString;

  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_VALOR_VENDA_1.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_VALOR_VENDA_1.AsCurrency;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_VALOR_VENDA_2.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_VALOR_VENDA_2.AsCurrency;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_VALOR_VENDA_3.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_VALOR_VENDA_3.AsCurrency;

  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_FORMULA_VENDA_1.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_FORMULA_VENDA_1.AsCurrency;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_FORMULA_VENDA_2.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_FORMULA_VENDA_2.AsCurrency;
  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_FORMULA_VENDA_3.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_FORMULA_VENDA_3.AsCurrency;


  DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_CASAS_DECIMAIS.AsInteger := DMProdutoConf.fdqryTB_PRODUTO_PRECO_CONFPPC_CASAS_DECIMAIS.AsInteger;
end;

class function TProdutoComposicaoPreco.RetornarComposicaoPrecoProduto(
  pProdutoId, pEmpresa: integer): TProdutoComposicaoPreco;
var
  Query: TFDQuery;
  vProdutoComposicaoPreco: TProdutoComposicaoPreco;
  vOndeBuscar: string;
begin
  vProdutoComposicaoPreco := TProdutoComposicaoPreco.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                           ');
    Query.SQL.Add('       tb_produto_comp_preco.*    ');
    Query.SQL.Add('   from tb_produto_comp_preco     ');
    Query.SQL.Add('   where                          ');
    Query.SQL.Add('       (tb_produto_comp_preco.prdp_produto = :prdp_produto) ');
    Query.SQL.Add('    and  (tb_produto_comp_preco.prdp_empresa = :prdp_empresa) ');
    Query.ParamByName('prdp_produto').AsInteger := pProdutoId;
    Query.ParamByName('prdp_empresa').AsInteger := pEmpresa;
    Query.Open;

    vOndeBuscar := Query.FieldByName('prdp_buscar_composicao_preco').AsString;
    if (vOndeBuscar = 'P') then
    begin
      vProdutoComposicaoPreco.PrdpBuscarComposicaoPreco := vOndeBuscar;

      vProdutoComposicaoPreco.PrdpProduto := Query.FieldByName('prdp_produto').AsInteger;
      vProdutoComposicaoPreco.PrdpEmpresa := Query.FieldByName('prdp_empresa').AsInteger;
      vProdutoComposicaoPreco.PrdpBaseCusto := Query.FieldByName('prdp_base_custo').AsString;
      vProdutoComposicaoPreco.PrdpTipoDescCusto := Query.FieldByName('prdp_tipo_desc_custo').AsString;
      vProdutoComposicaoPreco.PrdpDescontoCusto := Query.FieldByName('prdp_desconto_custo').AsExtended;
      vProdutoComposicaoPreco.PrdpTipoDespCusto := Query.FieldByName('prdp_tipo_desp_custo').AsString;
      vProdutoComposicaoPreco.PrdpDespesasCusto := Query.FieldByName('prdp_despesas_custo').AsExtended;
      vProdutoComposicaoPreco.PrdpTipoStCusto := Query.FieldByName('prdp_tipo_st_custo').AsString;
      vProdutoComposicaoPreco.PrdpIcmsSTCusto := Query.FieldByName('prdp_icms_st_custo').AsExtended;
      vProdutoComposicaoPreco.PrdpTipoIPICusto := Query.FieldByName('prdp_tipo_ipi_custo').AsString;
      vProdutoComposicaoPreco.PrdpIpiCusto := Query.FieldByName('prdp_ipi_custo').AsExtended;
      vProdutoComposicaoPreco.PrdpTipoFCPCusto := Query.FieldByName('prdp_tipo_fcp_custo').AsString;
      vProdutoComposicaoPreco.PrdpFcpSTCusto := Query.FieldByName('prdp_fcp_st_custo').AsExtended;
      vProdutoComposicaoPreco.PrdpBasePreco := Query.FieldByName('prdp_base_preco').AsString;
      vProdutoComposicaoPreco.PrdpDescontoPreco := Query.FieldByName('prdp_desconto_preco').AsExtended;
      vProdutoComposicaoPreco.PrdpTipoImpostosPreco := Query.FieldByName('prdp_tipo_impostos_preco').AsString;
      vProdutoComposicaoPreco.PrdpImpostosPreco := Query.FieldByName('prdp_impostos_preco').AsExtended;
      vProdutoComposicaoPreco.PrdpDespesasPreco := Query.FieldByName('prdp_despesas_preco').AsExtended;
      vProdutoComposicaoPreco.PrdpComissaoVenda := Query.FieldByName('prdp_comissao_venda').AsExtended;
      vProdutoComposicaoPreco.PrdpLucroDesejado := Query.FieldByName('prdp_lucro_desejado').AsExtended;
      vProdutoComposicaoPreco.PrdpTipoCalculo := Query.FieldByName('prdp_tipo_calculo').AsString;
      vProdutoComposicaoPreco.PrdpTipoImpostoCusto := Query.FieldByName('prdp_tipo_imposto_custo').AsString;
      vProdutoComposicaoPreco.PrdpImpostoCusto := Query.FieldByName('prdp_imposto_custo').AsExtended;
      vProdutoComposicaoPreco.PrdpICMSVenda := Query.FieldByName('prdp_icms_venda').AsExtended;
      vProdutoComposicaoPreco.PrdpCasasDecimais := Query.FieldByName('prdp_casas_decimais').AsInteger;
      vProdutoComposicaoPreco.PrdpICMSCompra := Query.FieldByName('PRDP_ICMS_COMPRA').AsExtended;
      vProdutoComposicaoPreco.PrdpPISVenda := Query.FieldByName('PRDP_PIS_VENDA').AsExtended;
      vProdutoComposicaoPreco.PrdpCOFINSVenda := Query.FieldByName('PRDP_COFINS_VENDA').AsExtended;
      vProdutoComposicaoPreco.PrdpPISCompra := Query.FieldByName('PRDP_PIS_COMPRA').AsExtended;
      vProdutoComposicaoPreco.PrdpCOFINSCompra := Query.FieldByName('PRDP_COFINS_COMPRA').AsExtended;
      vProdutoComposicaoPreco.PrdpTipoICMSCompra := Query.FieldByName('PRDP_TIPO_ICMS_COMPRA').AsString;
      vProdutoComposicaoPreco.PrdpTipoPISCompra := Query.FieldByName('PRDP_TIPO_PIS_COMPRA').AsString;
      vProdutoComposicaoPreco.PrdpTipoCOFINSCompra := Query.FieldByName('PRDP_TIPO_COFINS_COMPRA').AsString;
      vProdutoComposicaoPreco.PrdpTipoBCICMSCompra := Query.FieldByName('PRDP_TIPO_BCICMS_COMPRA').AsString;
      vProdutoComposicaoPreco.PrdpFormulaBCICMS := Query.FieldByName('PRDP_FORMULA_BCICMS').AsInteger;

      vProdutoComposicaoPreco.PrdpTipoICMSVenda := Query.FieldByName('prdp_tipo_icms_venda').AsString;
      vProdutoComposicaoPreco.PrdpTipoPISVenda := Query.FieldByName('prdp_tipo_pis_venda').AsString;
      vProdutoComposicaoPreco.PrdpTipoCOFINSVenda := Query.FieldByName('prdp_tipo_cofins_venda').AsString;
      vProdutoComposicaoPreco.PrdpTipoDespesasPreco := Query.FieldByName('prdp_tipo_despesas_preco').AsString;
      vProdutoComposicaoPreco.PrdpTipoComissaoVenda := Query.FieldByName('prdp_tipo_comissao_venda').AsString;
      vProdutoComposicaoPreco.PrdpTipoLucroDesejado := Query.FieldByName('prdp_tipo_lucro_desejado').AsString;
      vProdutoComposicaoPreco.PrdpDescricaoCusto1 := Query.FieldByName('prdp_descricao_custo_1').AsString;
      vProdutoComposicaoPreco.PrdpTipoCusto1 := Query.FieldByName('prdp_tipo_custo_1').AsString;
      vProdutoComposicaoPreco.PrdpValorCusto1 := Query.FieldByName('prdp_valor_custo_1').AsExtended;
      vProdutoComposicaoPreco.PrdpFormulaCusto1 := Query.FieldByName('prdp_formula_custo_1').AsInteger;
      vProdutoComposicaoPreco.PrdpDescricaoCusto2 := Query.FieldByName('prdp_descricao_custo_2').AsString;
      vProdutoComposicaoPreco.PrdpTipoCusto2 := Query.FieldByName('prdp_tipo_custo_2').AsString;
      vProdutoComposicaoPreco.PrdpValorCusto2 := Query.FieldByName('prdp_valor_custo_2').AsExtended;
      vProdutoComposicaoPreco.PrdpFormulaCusto2 := Query.FieldByName('prdp_formula_custo_2').AsInteger;
      vProdutoComposicaoPreco.PrdpDescricaoCusto3 := Query.FieldByName('prdp_descricao_custo_3').AsString;
      vProdutoComposicaoPreco.PrdpTipoCusto3 := Query.FieldByName('prdp_tipo_custo_3').AsString;
      vProdutoComposicaoPreco.PrdpValorCusto3 := Query.FieldByName('prdp_valor_custo_3').AsExtended;
      vProdutoComposicaoPreco.PrdpFormulaCusto3 := Query.FieldByName('prdp_formula_custo_3').AsInteger;
      vProdutoComposicaoPreco.PrdpDescricaoVenda1 := Query.FieldByName('prdp_descricao_venda_1').AsString;
      vProdutoComposicaoPreco.PrdpTipoVenda1 := Query.FieldByName('prdp_tipo_venda_1').AsString;
      vProdutoComposicaoPreco.PrdpValorVenda1 := Query.FieldByName('prdp_valor_venda_1').AsExtended;
      vProdutoComposicaoPreco.PrdpFormulaVenda1 := Query.FieldByName('prdp_formula_venda_1').AsInteger;
      vProdutoComposicaoPreco.PrdpDescricaoVenda2 := Query.FieldByName('prdp_descricao_venda_2').AsString;
      vProdutoComposicaoPreco.PrdpTipoVenda2 := Query.FieldByName('prdp_tipo_venda_2').AsString;
      vProdutoComposicaoPreco.PrdpValorVenda2 := Query.FieldByName('prdp_valor_venda_2').AsExtended;
      vProdutoComposicaoPreco.PrdpFormulaVenda2 := Query.FieldByName('prdp_formula_venda_2').AsInteger;
      vProdutoComposicaoPreco.PrdpDescricaoVenda3 := Query.FieldByName('prdp_descricao_venda_3').AsString;
      vProdutoComposicaoPreco.PrdpTipoVenda3 := Query.FieldByName('prdp_tipo_venda_3').AsString;
      vProdutoComposicaoPreco.PrdpValorVenda3 := Query.FieldByName('prdp_valor_venda_3').AsExtended;
      vProdutoComposicaoPreco.PrdpFormulaVenda3 := Query.FieldByName('prdp_formula_venda_3').AsInteger;


    end
    else
    begin
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' select                           ');
      Query.SQL.Add('       tb_produto_preco_conf.*    ');
      Query.SQL.Add('   from tb_produto_preco_conf     ');
      Query.SQL.Add('   where                          ');
      Query.SQL.Add('       (tb_produto_preco_conf.ppc_empresa = :ppc_empresa) ');
      Query.ParamByName('ppc_empresa').AsInteger := pEmpresa;
      Query.Open;

      if (Query.RecordCount = 0) then
      begin
        vProdutoComposicaoPreco.PrdpTipoCalculo := '';
      end
      else
      begin
        vProdutoComposicaoPreco.PrdpProduto := pProdutoId;
        vProdutoComposicaoPreco.PrdpEmpresa := Query.FieldByName('ppc_empresa').AsInteger;
        vProdutoComposicaoPreco.PrdpBaseCusto := Query.FieldByName('ppc_base_custo').AsString;
        vProdutoComposicaoPreco.PrdpTipoDescCusto := Query.FieldByName('ppc_tipo_desc_custo').AsString;
        vProdutoComposicaoPreco.PrdpDescontoCusto := Query.FieldByName('ppc_desconto_custo').AsExtended;
        vProdutoComposicaoPreco.PrdpTipoDespCusto := Query.FieldByName('ppc_tipo_desp_custo').AsString;
        vProdutoComposicaoPreco.PrdpDespesasCusto := Query.FieldByName('ppc_despesas_custo').AsExtended;
        vProdutoComposicaoPreco.PrdpTipoStCusto := Query.FieldByName('ppc_tipo_st_custo').AsString;
        vProdutoComposicaoPreco.PrdpIcmsSTCusto := Query.FieldByName('ppc_icms_st_custo').AsExtended;
        vProdutoComposicaoPreco.PrdpTipoIPICusto := Query.FieldByName('ppc_tipo_ipi_custo').AsString;
        vProdutoComposicaoPreco.PrdpIpiCusto := Query.FieldByName('ppc_ipi_custo').AsExtended;
        vProdutoComposicaoPreco.PrdpTipoFCPCusto := Query.FieldByName('ppc_tipo_fcp_custo').AsString;
        vProdutoComposicaoPreco.PrdpFcpSTCusto := Query.FieldByName('ppc_fcp_st_custo').AsExtended;
        vProdutoComposicaoPreco.PrdpBasePreco := Query.FieldByName('ppc_base_preco').AsString;
        vProdutoComposicaoPreco.PrdpDescontoPreco := Query.FieldByName('ppc_desconto_preco').AsExtended;
        vProdutoComposicaoPreco.PrdpImpostosPreco := Query.FieldByName('ppc_impostos_preco').AsExtended;
        vProdutoComposicaoPreco.PrdpDespesasPreco := Query.FieldByName('ppc_despesas_preco').AsExtended;
        vProdutoComposicaoPreco.PrdpComissaoVenda := Query.FieldByName('ppc_comissao_venda').AsExtended;
        vProdutoComposicaoPreco.PrdpLucroDesejado := Query.FieldByName('ppc_lucro_desejado').AsExtended;
        vProdutoComposicaoPreco.PrdpTipoCalculo := Query.FieldByName('ppc_tipo_calculo').AsString;
        vProdutoComposicaoPreco.PrdpTipoImpostoCusto := Query.FieldByName('ppc_tipo_imposto_custo').AsString;
        vProdutoComposicaoPreco.PrdpImpostoCusto := Query.FieldByName('ppc_imposto_custo').AsExtended;
        vProdutoComposicaoPreco.PrdpICMSVenda := Query.FieldByName('ppc_icms_venda').AsExtended;
        vProdutoComposicaoPreco.PrdpCasasDecimais := Query.FieldByName('ppc_casas_decimais').AsInteger;
        vProdutoComposicaoPreco.PrdpICMSCompra := Query.FieldByName('ppc_ICMS_COMPRA').AsExtended;
        vProdutoComposicaoPreco.PrdpPISVenda := Query.FieldByName('ppc_PIS_VENDA').AsExtended;
        vProdutoComposicaoPreco.PrdpCOFINSVenda := Query.FieldByName('ppc_COFINS_VENDA').AsExtended;
        vProdutoComposicaoPreco.PrdpPISCompra := Query.FieldByName('ppc_PIS_COMPRA').AsExtended;
        vProdutoComposicaoPreco.PrdpCOFINSCompra := Query.FieldByName('ppc_COFINS_COMPRA').AsExtended;
        vProdutoComposicaoPreco.PrdpTipoICMSCompra := Query.FieldByName('ppc_TIPO_ICMS_COMPRA').AsString;
        vProdutoComposicaoPreco.PrdpTipoPISCompra := Query.FieldByName('ppc_TIPO_PIS_COMPRA').AsString;
        vProdutoComposicaoPreco.PrdpTipoCOFINSCompra := Query.FieldByName('ppc_TIPO_COFINS_COMPRA').AsString;

        vProdutoComposicaoPreco.PrdpTipoICMSVenda := Query.FieldByName('ppc_tipo_icms_venda').AsString;
        vProdutoComposicaoPreco.PrdpTipoPISVenda := Query.FieldByName('ppc_tipo_pis_venda').AsString;
        vProdutoComposicaoPreco.PrdpTipoCOFINSVenda := Query.FieldByName('ppc_tipo_cofins_venda').AsString;
        vProdutoComposicaoPreco.PrdpTipoDespesasPreco := Query.FieldByName('ppc_tipo_despesas_preco').AsString;
        vProdutoComposicaoPreco.PrdpTipoComissaoVenda := Query.FieldByName('ppc_tipo_comissao_venda').AsString;
        vProdutoComposicaoPreco.PrdpTipoLucroDesejado := Query.FieldByName('ppc_tipo_lucro_desejado').AsString;
        vProdutoComposicaoPreco.PrdpDescricaoCusto1 := Query.FieldByName('ppc_descricao_custo_1').AsString;
        vProdutoComposicaoPreco.PrdpTipoCusto1 := Query.FieldByName('ppc_tipo_custo_1').AsString;
        vProdutoComposicaoPreco.PrdpValorCusto1 := Query.FieldByName('ppc_valor_custo_1').AsExtended;
        vProdutoComposicaoPreco.PrdpFormulaCusto1 := Query.FieldByName('ppc_formula_custo_1').AsInteger;
        vProdutoComposicaoPreco.PrdpDescricaoCusto2 := Query.FieldByName('ppc_descricao_custo_2').AsString;
        vProdutoComposicaoPreco.PrdpTipoCusto2 := Query.FieldByName('ppc_tipo_custo_2').AsString;
        vProdutoComposicaoPreco.PrdpValorCusto2 := Query.FieldByName('ppc_valor_custo_2').AsExtended;
        vProdutoComposicaoPreco.PrdpFormulaCusto2 := Query.FieldByName('ppc_formula_custo_2').AsInteger;
        vProdutoComposicaoPreco.PrdpDescricaoCusto3 := Query.FieldByName('ppc_descricao_custo_3').AsString;
        vProdutoComposicaoPreco.PrdpTipoCusto3 := Query.FieldByName('ppc_tipo_custo_3').AsString;
        vProdutoComposicaoPreco.PrdpValorCusto3 := Query.FieldByName('ppc_valor_custo_3').AsExtended;
        vProdutoComposicaoPreco.PrdpFormulaCusto3 := Query.FieldByName('ppc_formula_custo_3').AsInteger;
        vProdutoComposicaoPreco.PrdpDescricaoVenda1 := Query.FieldByName('ppc_descricao_venda_1').AsString;
        vProdutoComposicaoPreco.PrdpTipoVenda1 := Query.FieldByName('ppc_tipo_venda_1').AsString;
        vProdutoComposicaoPreco.PrdpValorVenda1 := Query.FieldByName('ppc_valor_venda_1').AsExtended;
        vProdutoComposicaoPreco.PrdpFormulaVenda1 := Query.FieldByName('ppc_formula_venda_1').AsInteger;
        vProdutoComposicaoPreco.PrdpDescricaoVenda2 := Query.FieldByName('ppc_descricao_venda_2').AsString;
        vProdutoComposicaoPreco.PrdpTipoVenda2 := Query.FieldByName('ppc_tipo_venda_2').AsString;
        vProdutoComposicaoPreco.PrdpValorVenda2 := Query.FieldByName('ppc_valor_venda_2').AsExtended;
        vProdutoComposicaoPreco.PrdpFormulaVenda2 := Query.FieldByName('ppc_formula_venda_2').AsInteger;
        vProdutoComposicaoPreco.PrdpDescricaoVenda3 := Query.FieldByName('ppc_descricao_venda_3').AsString;
        vProdutoComposicaoPreco.PrdpTipoVenda3 := Query.FieldByName('ppc_tipo_venda_3').AsString;
        vProdutoComposicaoPreco.PrdpValorVenda3 := Query.FieldByName('ppc_valor_venda_3').AsExtended;
        vProdutoComposicaoPreco.PrdpFormulaVenda3 := Query.FieldByName('ppc_formula_venda_3').AsInteger;

      end;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vProdutoComposicaoPreco;
end;

function TProdutoComposicaoPreco.TrocarEmpresaComposicaoPreco(
  pAberturaProduto: TParametro): Boolean;
var
  vEmpresa: Integer;
begin
  Result := False;
  try
    vEmpresa := DMProdutoComposicaoPreco.fdqryTB_PRODUTO_COMP_PRECOPRDP_EMPRESA.Asinteger;
    FrmPesquisar := TFrmPesquisar.Create(nil, DMProduto.fdqryPESQUISA_EMPRESA, 600, 500);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Empresa';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        if (vEmpresa = DMProduto.fdqryPESQUISA_EMPRESAEMP_ID.Asinteger) then
          exit;

        pAberturaProduto.pInteger01 := DMProduto.fdqryTB_PRODUTOPRD_ID.Asinteger;
        pAberturaProduto.pInteger02 := DMProduto.fdqryPESQUISA_EMPRESAEMP_ID.Asinteger;
        Self.FinalizarCadastro('CON');
        Self.IniciarCadastro(pAberturaProduto);
        Result := True;
      end;
    finally
      FreeAndNil(FrmPesquisar);
      DMProduto.fdqryPESQUISA_EMPRESA.Close;
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

end.

