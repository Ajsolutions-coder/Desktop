unit UClassNotaFiscalRecebida;

interface

uses UClassGlobal, UDMNotaFiscalRecebida, UClassProduto, FireDAC.Comp.Client, DB, System.SysUtils,
    UClassCliente, UClassFornecedor, UClassNaturezaOperacao, UClassProdCor, UDMBase, pcnConversao, pcnConversaoNFe,
    FileCtrl, windows, Vcl.Dialogs, Forms, SHDocVw, ACBrUtil, pcteConversaoCTe, Vcl.Controls;

Type
  TNotaFiscalRecebida = Class
  class var
      QryAnterior, QryNovo: TFDQuery;
      QryAnteriorConf, QryNovoConf: TFDQuery;
      vMovimentarEstoque: Boolean;
      vAcaoManutencao, vAcaoConf: string;
      memTable: TFDMemTable;
  Protected
    FAcao               : string;
    FNfEmpresa          : Integer;
    FNfId               : Integer;
    FNfNatOp            : TNaturezaOperacao;
    FNfNaturezaOperacao : Integer;
    FNfModelo           : string;
    FNfStatus           : string;
    FNfMovEstoque       : string;
    FNfMovEstGerencial  : string;
    FNfSerie            : Integer;
    FNfNumero           : Integer;
    FNfDtEmissao        : TDate;
    FNfPessoa           : Integer;
    FNfValorTotal       : Currency;
    FNfEmitirReceber    : String;
    FNfeChaveAcesso     : String;
    FNfTipoData         : string;
    FNFDtInicial        : TDate;
    FNFDtFinal          : TDate;
  Published
    property Acao               : string   read FAcao        write FAcao       ;
    property NfEmpresa          : Integer  read FNfEmpresa       write FNfEmpresa      ;
    property NfId               : Integer  read FNfId            write FNfId           ;
    property NfNatOp            : TNaturezaOperacao  read FNfNatOp            write FNfNatOp           ;
    property NfModelo           : string   read FNfModelo        write FNfModelo       ;
    property NfStatus           : string   read FNfStatus        write FNfStatus       ;
    property NfMovEstoque       : string   read FNfMovEstoque        write FNfMovEstoque       ;
    property NfMovEstGerencial  : string   read FNfMovEstGerencial        write FNfMovEstGerencial       ;
    property NfSerie            : Integer  read FNfSerie         write FNfSerie        ;
    property NfNumero           : Integer  read FNfNumero        write FNfNumero       ;
    property NfPessoa           : Integer  read FNfPessoa        write FNfPessoa       ;
    property NfDtEmissao        : TDate    read FNfDtEmissao     write FNfDtEmissao    ;
    property NfValorTotal       : Currency read FNfValorTotal    write FNfValorTotal   ;
    property NfeChaveAcesso     : String   read FNfeChaveAcesso  write FNfeChaveAcesso ;
    property NfNaturezaOperacao : Integer  read FNfNaturezaOperacao        write FNfNaturezaOperacao       ;
    property NfTipoData           : string   read FNfTipoData        write FNfTipoData       ;
    property NFDtInicial        : TDate    read FNFDtInicial     write FNFDtInicial    ;
    property NFDtFinal          : TDate    read FNFDtFinal       write FNFDtFinal    ;
    property NfEmitirReceber    : string   read FNfEmitirReceber write FNfEmitirReceber;


    class function AbrirManutencaoNotaFiscalRecebida(pAcao: String; pAbertura: TParametro): integer;
  End;

  procedure AbrirQueryLista;
  procedure FecharQueryLista();
  procedure FiltrarQueryNotaFiscal(pStatus, pNumero, pNatOp, pDestinatario, pCliente, pFornecedor, pTipoProd, pChassi :string; pDataInicial, pDataFinal: TDate);
  procedure FinalizarCadastro(Botao, Acao: string; pQtdeComprada: Boolean = False);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure AbrirQueryNFE(pAbertura: TParametro);
  procedure AbrirQueryLookups();
  procedure FecharQueryLookups();
  procedure CalcularValorNotaFiscal(Acao: string);
  function RetornaProximoNumeroNF(pModelo: string; pSerie: Integer): Integer;
  procedure ExcluirNumeroNotaFiscal(pModelo : string; pAmbiente, pSerie : integer);
  procedure AtualizarStatusNotaFiscal(pStatus: String);
  procedure MovimentarEstoque(pAcao : string);
  procedure MoverXMLparaNFeRecebidas(pCaminhoXML: string);
  function VerificarExistenciaNF(var mensagem: string; pNotaFiscal, pFornecedor, pCliente: Integer; pMobelo, pSerie, pNumero: string): Boolean;
  function VerificarExistenciaChaveAcesso(var mensagem: string; pNotaFiscal: Integer; pChaveAcesso: string): Boolean;
  procedure LoadXML(RetWS: String; MyWebBrowser: TWebBrowser);

  // Lançar MovimentoPlano de Contas
  procedure LancarMovimentoPlanoContas();

  // Itens
  procedure AbrirQueryListaItens(pAberturaItem: TParametro);
  procedure AtualizarQueryListaItens(pAberturaItem: TParametro);
  procedure FecharQueryListaItens();
  procedure FinalizarCadastroItem(Botao, Acao: string);
  procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
  procedure AbrirQueryItem(pAbertura: TParametro);
  procedure IncluirNotaFiscalItem();
  function SequencialNotaFiscalItem(pNotaFiscal: Integer): Integer;
  procedure ExcluirNotaFiscalItem(pNotaFiscal: integer);
  procedure CalcularValorNotaFiscalItem(Acao: string);

  // Item - Veiculo
  procedure AbrirQueryItemVeic(pAbertura: TParametro);
  procedure IncluirCadastroItemVeiculo(pAbertura: TParametro);
  function ValidarChassi(var msg: string; pNotaFiscal, pItem:Integer; pChassi: string): Boolean;
  function VerificarChassisDisponiveis(var msg: string; pNotaFiscal: integer): Boolean;
  function VerificarAcertoEstoque(var msg: string; pNotaFiscal: integer): Boolean;

  // Financeiro
  procedure AbrirQueryListaPagamentos(pAberturaItem: TParametro);
  procedure AtualizarQueryListaPagamentos(pAberturaItem: TParametro);
  procedure FecharQueryListaPagamentos();
  procedure ExcluiFinanceiro();

  // Importar XML
  procedure CarregarXML(pCaminhoXML: string );
  procedure CarregarDadosCabecalhoXML(pCaminhoXML: string);
  procedure CarregarDadosEmitenteXML();
  procedure CarregarDadosDestinatarioXML();
  procedure CarregarItensXML();
  procedure CarregarFinanceiro();
  procedure ImportarCabecalhoXML();
  procedure ImportarItensXML(pParametroAbertura: TParametro);
  procedure ImportarDuplicatasXML();
  procedure LimparDadosXML;
  procedure CarregarDadosProduto;
  procedure CarregarDadosProdutoXML;
  procedure ListarXmlsImportacao();
  procedure MoverXmlImportado(pCaminhoArquivo: string);
  function AtualizarCestNCMProduto(): Boolean;

  // Carregar XML CTe
  procedure CarregarDadosCabecalhoXMLCTe(pCaminhoXML: string);
  procedure CarregarDadosEmitenteXMLCTe();
  procedure CarregarDadosTomadorXMLCTe();
  procedure CarregarDadosDestinatarioXMLCTe();
  procedure CarregarDadosRemetenteXMLCTe();
  procedure CarregarDadosRecebedorXMLCTe();
  procedure CarregarDadosExpedidorXMLCTe();
  procedure CarregarItemCTe();

  // Lançar Custo
  procedure AbrirQueryListaCusto(pNotaFiscal: integer);
  procedure FecharQueryListaCusto();
  procedure AbrirQueryCusto(pAbertura: TParametro);
  procedure IncluirCustoProdutos();
  procedure ExcluirCustoProduto(pNotaFiscal: integer);
  procedure IniciarProdutoCusto(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastroCusto(Botao, Acao: string);
  procedure CalcularPrecoVendaProduto();
  procedure CalcularLucroProduto();
  procedure CalcularCustoAdicional(pValor: Currency);
  procedure MarcarDesmarcarCustos(pSelecionar: string);
  procedure MarcarDesmarcarGondola(pSelecionar: string);
  procedure DesmarcarGondola();
  procedure AtualizarCustoProdutos(pMultiplicador: Currency = 0);
  procedure EnviarProdutosGondola(pEnviarQtdeComprada: Boolean = False);
  procedure FiltrarListaXMLs(pValor: string);

  //Pedido compra
  procedure IncluirPedidoCompra(pCodFor: Integer = 0);
  procedure IncluirPedidoCompraItem();
  function VerificaSeExistePedidoCompra(pPedido: integer): Boolean;

  // Configuração
  procedure AbrirQueryConf();
  procedure IniciarCadastroConf();
  procedure FinalizarCadastroConf(Botao: string);

  // Importar Conhecimentos de Transporte
  procedure AbrirQuerySelCTe(pEmpresa, pCarga, pNrCTe: string; pEmissaoInicial, pEmissaoFinal: TDate);
  procedure AlterarSelecaoCTes(pValor: string);
  procedure ImportarCTes();
  procedure ImportarRemetenteCTe();
  procedure ImportarDestinatarioCTe();
  procedure ImportarRecebedorCTe();
  procedure ImportarExpedidorCTe();
  function AtualizarProdutosNCMRecebidos(): Boolean;

  //Movimentar estoque composição
  procedure AbrirQueryListaComposicao(pProduto: Integer);
  procedure MovimentarEstoqueComposicao(pAcao : string; pProduto: Integer);

  //Atualiza dados no produto
  function Atualizar_NCM_CEST_Produto(pNota: integer): Boolean;

  //Prod XML importação
  procedure IniciarCadastroProdutoXMLImportacao(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastroProdutoXMLImportacao(Botao, Acao: string);
  procedure AbrirQueryProdutoXMLImportacao(pAbertura: TParametro);

  procedure CarregarXMLNovo(pCaminhoXML: string; pXML: String = '');

  var
  // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;
    QryItemAnterior, QryItemNovo: TFDQuery;
    QryAnteriorConf, QryNovoConf: TFDQuery;
    vPedidoCompra: Integer;
    vAcaoManutencao, vAcaoConf: string; // Variavel que vai controlar a Ação do formulario de Manutenção
                             // Importante para verificar se Manutenção Abriu como Edição grava Auditoria dos Itens

implementation

uses UClassCFOP, UClassAuditoria, UClassPagamento,
  UClassUnidadeMedida, UClassGondola, UClassMovimentoConta,
  UManNotaFiscalRecebidaImpCTe, UClassConhecimentoTranspPessoa,
  UDMConhecimentoTranspPessoa, UClassCidade, UClassIntermediador, UManNotaFiscalRecebida, UClassRegistroUtilizado, UntPesquisar, UDMNaturezaOperacao;

procedure AbrirQueryLista;
begin
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.Close;
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.ParamByName('nf_dt_emissao').AsDate := getDate;
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.Open();
end;

procedure FecharQueryLista;
begin
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.Close;
  if (DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Active) then
    DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Commit;
end;

procedure FiltrarQueryNotaFiscal(pStatus, pNumero, pNatOp, pDestinatario, pCliente, pFornecedor, pTipoProd, pChassi :string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.Close;
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Clear;
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' select                                                                ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_empresa,                                        ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_id,                                             ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_entrada_saida,                                  ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_modelo,                                         ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_serie,                                          ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_subserie,                                       ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_numero,                                         ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_dt_emissao,                                     ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_dt_lancamento,                                  ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_natureza_operacao,                              ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_pedido_venda,                                   ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_pedido_compra,                                  ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_data_saida,                                     ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_hora_saida,                                     ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_cliente,                                        ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_fornecedor,                                     ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_volume,                                         ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_especie,                                        ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_marca,                                          ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_numeracao,                                      ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_peso_liquido,                                   ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_peso_bruto,                                     ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_transportador,                                  ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_placa,                                          ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_tipo_frete,                                     ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_forma_pagto,                                    ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_dados_adicionais,                               ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_valor_bc_icms_frete,                            ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_valor_icms_frete,                               ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_valor_produtos,                                 ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_valor_bc_icms,                                  ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_valor_icms,                                     ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_valor_bc_st,                                    ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_valor_st,                                       ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_valor_bc_ipi,                                   ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_valor_ipi,                                      ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_valor_despesas,                                 ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_valor_desconto,                                 ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_valor_frete,                                    ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_valor_seguro,                                   ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_valor_total,                                    ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal_nfe.nfe_caminho_pdf,                               ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     coalesce(''CLI: ''||tb_cliente.cli_rsocial_nome, ''FOR: ''||tb_fornecedor.for_rsocial_nome) as nf_destinatario, ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_fornecedor.for_rsocial_nome,                                   ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_cliente.cli_rsocial_nome,                                      ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_nota_fiscal.nf_status,                                         ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_natureza_operacao.nop_descricao_nf,                            ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('     tb_natureza_operacao.nop_cfop,                                    ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('    case when tb_nota_fiscal.nf_finalidade = 1 then ''NORMAL''         ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('         when tb_nota_fiscal.nf_finalidade = 4 then ''DEVOLUCAO''      ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('                                               else ''NORMAL''         ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('    end as nf_finalidade                                               ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' from tb_nota_fiscal                                                   ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('    left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_cliente.cli_id) ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('    left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa = tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = tb_fornecedor.for_id) ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('    left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_empresa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf_natureza_operacao = tb_natureza_operacao.nop_id) ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('    left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empresa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id = tb_nota_fiscal_nfe.nfe_notafiscal) ');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' where (tb_nota_fiscal.nf_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and  (tb_natureza_operacao.nop_emitir_receber = ''R'') ');

  if (pStatus <> EmptyStr) then
    DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_status = ''' + pStatus + ''')' );

  if (pNumero <> EmptyStr) then
    DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_numero = ' + pNumero + ')' );

  if (pNatOp <> EmptyStr) then
    DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_natureza_operacao = ' + pNatOp + ')' );

  if (pDestinatario <> EmptyStr) then
    DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and (tb_natureza_operacao.nop_destinatario_remetente = ''' + pDestinatario + ''')' );

  if (pCliente <> EmptyStr) then
    DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_cliente = ' + pCliente + ')' );

  if (pFornecedor <> EmptyStr) then
    DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_fornecedor = ' + pFornecedor + ')' );

  if (pTipoProd <> EmptyStr) then
  begin
    DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_id in( select  tb_nota_fiscal_item.nfi_nota_fiscal                              ');
    DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('                               from tb_nota_fiscal_item                                                 ');
    DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('                                 left outer join tb_nota_fiscal_item_veic on (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal_item_veic.nfiv_empresa)                                                   ');
    DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('                                 and (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal_item_veic.nfiv_nota_fiscal) and (tb_nota_fiscal_item.nfi_sequencia = tb_nota_fiscal_item_veic.nfiv_sequencia) ');
    DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('                               where  (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa)                      ');
    DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('                                 and (tb_nota_fiscal_item.nfi_tipo_produto = '+QuotedStr(pTipoProd)+')      ');
    if (pChassi <> EmptyStr ) then
      DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add('   and (tb_nota_fiscal_item_veic.nfiv_chassi = '+QuotedStr(pChassi)+')            ');
    DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' ))');
  end;

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' and (tb_nota_fiscal.nf_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );


  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.Add(' order by tb_nota_fiscal.nf_id desc');

  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir todas Querys Lookups Necessárias
  UClassNotaFiscalRecebida.AbrirQueryLookups();
  // Abrir Query Lista Itens
  UClassNotaFiscalRecebida.AbrirQueryListaItens(pAbertura);
//  // Abrir Query Lista Recebimentos
  UClassNotaFiscalRecebida.AbrirQueryListaPagamentos(pAbertura);
  // Abrir Query Lista Custos
  UClassNotaFiscalRecebida.AbrirQueryListaCusto(pAbertura.pInteger01);
//  // Abrir Query NFe
  UClassNotaFiscalRecebida.AbrirQueryNFe(pAbertura);

  //Abrur a Query de Configuração
  UClassNotaFiscalRecebida.AbrirQueryConf;

  // Abrir Query para manutenção da Nota Fiscal
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.Close;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.ParamByName('nf_id').AsInteger := pAbertura.pInteger01;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.Open;

end;

// NFe

procedure AbrirQueryNFE(pAbertura: TParametro);
begin
    // Abrir Query para manutenção da Nota Fiscal
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFE.Close;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFE.ParamByName('nfe_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFE.ParamByName('nfe_nota_fiscal').AsInteger := pAbertura.pInteger01;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFE.Open;
end;

procedure AbrirQueryLookups();
begin
  // Abrir Query para Lookup com Cliente
  UClassCliente.AbrirQueryPesquisa;
  // Abrir Query para Lookup com Fornecedor
  UClassFornecedor.AbrirQueryPesquisa;
  // Abrir Query Unidade Medida
  UClassUnidadeMedida.AbrirQueryPesquisa;
end;

procedure FecharQueryLookups();
begin
  UClassCliente.FecharQueryPesquisa;
  UClassFornecedor.FecharQueryPesquisa;
  UClassUnidadeMedida.FecharQueryPesquisa;
end;

procedure FinalizarCadastro(Botao, Acao: string; pQtdeComprada: Boolean = False);
var
  mensagem: string;
  vNotaID, vNotaNumero: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vNotaID   := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsString;
    vNotaNumero := 'NF: ' + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      // Calcular totais NFe
      UClassNotaFiscalRecebida.CalcularValorNotaFiscal(Acao);

      // Se não estiver lancado  o custo dos produtos então lança
      if not(DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Active) or  not(DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.RecordCount > 0) then
      begin
        UClassNotaFiscalRecebida.IncluirCustoProdutos();
        DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Refresh;
      end;

      // Alterar Preço de Custo e Venda dos produtos
      if (Acao = 'I') and (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_CONFIGNFC_OBRIGAR_CUSTOS.AsString = 'S') then
        UClassNotaFiscalRecebida.AtualizarCustoProdutos();

      // Enviar produtos pra Gôndola
      UClassNotaFiscalRecebida.EnviarProdutosGondola(pQtdeComprada);

      // Desmarcar Gôndola
      UClassNotaFiscalRecebida.DesmarcarGondola();

      // Desmarcar custos
      UClassNotaFiscalRecebida.MarcarDesmarcarCustos('N');

      // Se natureza operação da Nota permitir Baixar Estoque
      // Se os chassis estiverem disponiveis e nenhum produto tiver acerto de estoque com data maior que a emissao da nota
      if (UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopMovimentaEstoque = 'S') then
        UClassNotaFiscalRecebida.MovimentarEstoque(Acao);

      // Se caminho do XML existir Move XML para pasta de Notas Recebidas
      if (Acao = 'I') and (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML.AsString <> EmptyStr) and
         (FileExists(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML.AsString))
      then
        UclassNotaFiscalRecebida.MoverXMLparaNFeRecebidas(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML.AsString);

      // Gravar Nota Fiscal
      if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.Post;

      // Se Chaves Não possuirem valores Preenche-las
      if not (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_EMPRESA.AsInteger > 0) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
      if not (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_NOTAFISCAL.AsInteger > 0) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_NOTAFISCAL.AsInteger := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
      if not (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_USUARIO.AsInteger > 0) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;
      // Gravar NFE
      if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFE.Post;

      // Lançar Mov Plano de contas
      UClassNotaFiscalRecebida.LancarMovimentoPlanoContas();

      // Comitar e fechar Transação
      if (DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Active) then
        DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Commit;
    end
    else
    if ((Acao = 'V') or (Acao = 'NFE')) then
    begin
      // Gravar Nota Fiscal
      if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.Post;

      // Gravar NFE
      if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFE.Post;

       // Comitar e fechar Transação
      if (DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Active) then
        DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Commit;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Financeiro Gerado
      UClassNotaFiscalRecebida.ExcluiFinanceiro();

      // Excluir Movimentação de Estoque feita pela Nota Fiscal
      UClassNotaFiscalRecebida.MovimentarEstoque(Acao);

      UClassNotaFiscalRecebida.ExcluirCustoProduto(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);

      // Excluir Nota Fiscal Itens
      UClassNotaFiscalRecebida.ExcluirNotaFiscalItem(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);

      // Excluir Movimento Plano de Contas
      UClassMovimentoConta.ExcluirMovimentacaoConta('NF.REC', DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger, DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida);

      // Excluir NFE
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFE.Delete;

      // Excluir Nota Fiscal
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if Acao = 'NFE' then Acao := 'A';
      QryNovo := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL;
      UClassAuditoria.AuditarQuery('TB_NOTA_FISCAL', 'NOTA FISCAL RECEBIDA', vNotaID, vNotaNumero, Acao, getNow, QryAnterior, QryNovo, DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida, TGlobal.GetInstance.UsuId);
    end;
    if (DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Active) then
      DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      if (not(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.Active)) then
        Exit;
      // Excluir Bordero Recebimento Itens
      UClassNotaFiscalRecebida.ExcluirNotaFiscalItem(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);

      UClassNotaFiscalRecebida.ExcluirCustoProduto(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
      // Excluir Financeiro que já foram gerados
      UClassNotaFiscalRecebida.ExcluiFinanceiro();
      // Excluir Numero Nota Fiscal

      // Excluir NFE
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFE.Delete;
      // Excluir Nota Fiscal
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.Delete;
      if (DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Active) then
        DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Commit;
    end
    else
    begin
      if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit]) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFE.Cancel;
      if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.State in [dsEdit]) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.Cancel;
      if (DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Active) then
        DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Rollback;
    end;
  end;
  // Fechar Query Lista Itens
  UClassNotaFiscalRecebida.FecharQueryListaItens;
  // Fechar Query Lista Cheques
//  UClassNotaFiscalRecebida.FecharQueryListaCheques;
  // Fechar Query Lista Recebimentos
  UClassNotaFiscalRecebida.FecharQueryListaPagamentos;
  // Fechar Query NFE
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFE.Close;
  // Fechar Query Manutenção Nota Fiscal
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.Close;
  // Fechar Query Lookup
  UClassNotaFiscalRecebida.FecharQueryLookups;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
var
  vNatOper: TNaturezaOperacao;
begin
  DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.StartTransaction;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.Close;
  vAcaoManutencao := Acao;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    UClassNotaFiscalRecebida.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.Insert;

    // 3 - Buscar o ultimo sequencial
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_NOTA_FISCAL');
    pAbertura.pInteger01 := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger ;

    // 4 - Preecher os campos chave
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_STATUS.AsString := 'D';
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DT_LANCAMENTO.AsDateTime := getNow;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime := getDate;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VOLUME.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_PESO_LIQUIDO.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_PESO_BRUTO.AsFloat := 0;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_BC_ICMS_FRETE.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_ICMS_FRETE.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_PRODUTOS.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_BC_ICMS.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_ICMS.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_BC_ST.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_ST.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_BC_IPI.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_IPI.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_DESPESAS.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_DESCONTO.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_FRETE.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_SEGURO.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_USUARIO.AsFloat := TGlobal.GetInstance.UsuId;
    // Preencher Financeiro
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBER_AVISTA.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBER_APRAZO.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_DINHEIRO.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_CARTAO.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_CHEQUE.AsFloat := 0;

    // Se tiver passado o xml como parametro grava o xml
    if (pAbertura.pXML <> EmptyStr) then
    begin
      vNatOper := UClassNaturezaOperacao.RetornarNatOpPadrao('R');
      try
        if not(vNatOper.NopId > 0) then
        begin
          UClassNaturezaOperacao.RetornarQueryPesquisa('R');

          FrmPesquisar := TFrmPesquisar.Create(nil, DMNaturezaOperacao.fdqryPESQUISA_NAT_OP, 600, 400);

          try
            FrmPesquisar.Caption := 'Pesquisa Natureza Operação';
            if (FrmPesquisar.ShowModal = mrOk) then
              DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger := DMNaturezaOperacao.fdqryPESQUISA_NAT_OPNOP_ID.AsInteger;

          finally
            FreeAndNil(FrmPesquisar);
            UClassNaturezaOperacao.FecharQueryPesquisa;
          end;
        end
        else
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger := vNatOper.NopId;
      finally
        FreeAndNil(vNatOper);
      end;
    end
    else
    begin
      vNatOper := UClassNaturezaOperacao.RetornarNatOpPadrao('R');
      try
        if (vNatOper.NopId > 0) then
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger := vNatOper.NopId;
      finally
        FreeAndNil(vNatOper);
      end;
    end;

    // 5 - Aplicar um commit não cíclico
    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.Post;

    if (DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Active) then
      DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.Edit;

    // Query NFE
    // 1 - Query NFE Abre junto com Query da Nota Fiscal

    // 2 - Incluir o novo registro
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFE.Insert;

    // 3 - Buscar o ultimo sequencial
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_NOTAFISCAL.AsInteger := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;

    // Se tiver passado o xml como parametro grava o xml
    if (pAbertura.pXML <> EmptyStr) then
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString := pAbertura.pXML;

    // 5 - Aplicar um commit não cíclico
    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFE.Post;

    if (DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Active) then
      DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.CommitRetaining;

     // Abrir Query Lista Itens
    UClassNotaFiscalRecebida.AbrirQueryListaItens(pAbertura);
    // Abrir Query Lista Recebimentos
    UClassNotaFiscalRecebida.AbrirQueryListaPagamentos(pAbertura);
    // Abrir Query Lista Custos
    UClassNotaFiscalRecebida.AbrirQueryListaCusto(pAbertura.pInteger01);

    // 6 - Colocar o Query NFE em modo de edição
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFE.Edit;
  end;
  if (Acao = 'A') or (Acao = 'NFE')then
  begin
    // 1 - Abrir o dataset
    UClassNotaFiscalRecebida.AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.Edit;
    // 3 - Colocar o Query NFE em modo de edição
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFE.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.SQL.Text;
    QryAnterior.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('nf_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassNotaFiscalRecebida.AbrirQuery(pAbertura);
  end;
end;

procedure CalcularValorNotaFiscal(Acao: string);
begin
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    // Calcular Valor nOTA fISCAL
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.OnCalcFields(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL);
    // ICMS
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_BC_ICMS.AsCurrency := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALFC_BC_ICMS.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_ICMS.AsCurrency := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALFC_VALOR_ICMS.AsCurrency;

    // FCP
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_FCP_ICMS.AsCurrency   := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ICMS.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_FCP_ST.AsCurrency     := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_FCP_ST_RET.AsCurrency := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALFC_VALOR_FCP_ST_RET.AsCurrency;

    // ST
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_BC_ST.AsCurrency := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALFC_BC_ST.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_ST.AsCurrency := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALFC_VALOR_ST.AsCurrency;
    // IPI
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_BC_IPI.AsCurrency := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALFC_TOTAL_PRODUTOS.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_IPI.AsFloat := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALFC_VALOR_IPI.AsCurrency;
    // Total
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_PRODUTOS.AsCurrency := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALFC_TOTAL_PRODUTOS.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_DESPESAS.AsCurrency := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALFC_TOTAL_ACREC.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_FRETE.AsCurrency    := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALFC_VALOR_FRETE.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_SEGURO.AsCurrency   := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALFC_VALOR_SEGURO.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_DESCONTO.AsCurrency := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALFC_TOTAL_DESC.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency    := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALFC_TOTAL_NOTA.AsCurrency;

     // Calcular Valor Financeiro Nota Fiscal
    //DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBER.AsFloat := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALFC_TOTAL_RECEBER.AsFloat;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_CHEQUE.AsCurrency := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALFC_VALOR_RECEBIDO_CHEQUE.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBIDO.AsCurrency  := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALFC_VALOR_TOTAL_RECEBIDO.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_RECEBER_APRAZO.AsCurrency  := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALFC_VALOR_RECEBER_APRAZO.AsCurrency;

    // Custo Total
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_TOTAL_CUSTO.AsCurrency := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency +
                                                                         DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CUSTO_ADICIONAL.AsCurrency;
  end;
end;

function RetornaProximoNumeroNF(pModelo: string; pSerie: Integer): Integer;
var
  Query: TFDQuery;
  vProximoNumero: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_nota_fiscal_numero.nfn_numero), 0) + 1 numero ');
    Query.SQL.Add('from tb_nota_fiscal_numero                                           ');
    Query.SQL.Add('where                                                                ');
    Query.SQL.Add('  (tb_nota_fiscal_numero.nfn_empresa = :nfn_empresa)                 ');
    Query.SQL.Add('  and (tb_nota_fiscal_numero.nfn_modelo = :nfn_modelo)               ');
    Query.SQL.Add('  and (tb_nota_fiscal_numero.nfn_serie = :nfn_serie)                 ');
    Query.SQL.Add('  and (tb_nota_fiscal_numero.nfn_ambiente = :nfn_ambiente)           ');
    Query.ParamByName('nfn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfn_modelo').AsString := pModelo;
    Query.ParamByName('nfn_serie').AsInteger := pSerie;
    Query.ParamByName('nfn_ambiente').AsInteger := 2;   // Ambiente de Transmissão informado na Configuração da Empresa
    Query.Open;                                         // 1 - PRODUÇÃO  2 - HOMOLOGAÇÃO
    vProximoNumero := Query.FieldByName('numero').AsInteger;
    Query.Close;

   // Atualizar TB_NOTA_FISCAL_NUMERO
   Query.SQL.Clear;
   Query.SQL.Add(' insert into tb_nota_fiscal_numero (nfn_empresa,         ');
   Query.SQL.Add('                                    nfn_nota_fiscal,     ');
   Query.SQL.Add('                                    nfn_modelo,          ');
   Query.SQL.Add('                                    nfn_serie,           ');
   Query.SQL.Add('                                    nfn_numero,          ');
   Query.SQL.Add('                                    nfn_ambiente)        ');
   Query.SQL.Add('                            values (:nfn_empresa,        ');
   Query.SQL.Add('                                    :nfn_nota_fiscal,    ');
   Query.SQL.Add('                                    :nfn_modelo,         ');
   Query.SQL.Add('                                    :nfn_serie,          ');
   Query.SQL.Add('                                    :nfn_numero,         ');
   Query.SQL.Add('                                    :nfn_ambiente)       ');
   Query.ParamByName('nfn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
   Query.ParamByName('nfn_nota_fiscal').AsInteger := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
   Query.ParamByName('nfn_modelo').AsString := pModelo;
   Query.ParamByName('nfn_serie').AsInteger := pSerie;
   Query.ParamByName('nfn_numero').AsInteger := vProximoNumero;
   Query.ParamByName('nfn_ambiente').AsInteger := 2;
   Query.ExecSQL;
   if (DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Active) then
     DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
  Result := vProximoNumero;
end;

procedure ExcluirNumeroNotaFiscal(pModelo : string; pAmbiente, pSerie : integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_nota_fiscal_numero               ');
    Query.SQL.Add(' where (nfn_empresa = :nfn_empresa) and          ');
    Query.SQL.Add('       (nfn_nota_fiscal = :nfn_nota_fiscal) and  ');
    Query.SQL.Add('       (nfn_modelo = :nfn_modelo) and            ');
    Query.SQL.Add('       (nfn_serie = :nfn_serie) and              ');
    Query.SQL.Add('       (nfn_numero = :nfn_numero) and            ');
    Query.SQL.Add('       (nfn_ambiente = :nfn_ambiente)            ');
    Query.ParamByName('nfn_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfn_nota_fiscal').AsInteger := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    Query.ParamByName('nfn_modelo').AsString := pModelo;
    Query.ParamByName('nfn_serie').AsInteger := pSerie;
    Query.ParamByName('nfn_numero').AsInteger := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger;
    Query.ParamByName('nfn_ambiente').AsInteger := pAmbiente;
    Query.ExecSQL;
    if (DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Active) then
     DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarStatusNotaFiscal(pStatus: String);
begin
  if not(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.Edit;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_STATUS.AsString := pStatus;
end;

procedure MovimentarEstoque(pAcao : string);
var
  objProdutoMov: TProdutoItem;
  objProdutoChassi: TProdutoVeicChassi;
  pAberturaVeiculo: TParametro;
begin
  // Se acao for INCLUIR ou ALTERAR ou EXCLUIR exclui toda movimentação existente para essa Nota Fiscal
  // Exclui todos os Chassis Lançados nessa Nota Recebida
  if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'E') then
  begin
    UClassProduto.ExcluirMovimentacaoEstoqueNF('NOTA',
                                               DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                               0,
                                               DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida);
  end;

  if (pAcao <> 'E') then
  begin
    // Percorre Itens para lançar movimentação
    DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.DisableControls;
    try
      DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.First;
      while not(DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.Eof) do
      begin
        // Alimentar Objeto ProdutoItem para inclusão do registro de Movimentação
        objProdutoMov := TProdutoItem.Create;
        try
          if (DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat > 0) then
          begin
            objProdutoMov.PrdmProduto          := DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger;
            objProdutoMov.PrdmOrigemMovimento  := 'NOTA';
            objProdutoMov.PrdmOrigemNumero     := DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_NOTA_FISCAL.AsInteger;
            objProdutoMov.PrdmOrigemItem       := DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger;
            objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
            objProdutoMov.PrdmQuantidade       := DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat;
            objProdutoMov.PrdmCustoUN          := TGlobal.GetInstance.Arredondar(DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsFloat / DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat, 4);
            objProdutoMov.PrdmCusto            := TGlobal.GetInstance.Arredondar(DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsFloat, 2);
            objProdutoMov.PrdmDtLancamento     := getNow();

            objProdutoMov.PrdmDtMovimento      := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime;
            objProdutoMov.PrdmTipo             := 'ENT';
            objProdutoMov.PrdmHistorico        := 'ENTRADA REFERENTE A NOTA FISCAL RECEBIDA: '+ DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString
                                                  + ' SERIE: ' + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_SERIE.AsString;
            // Incluir Movimentação para o Produto
            UClassProduto.IncluirMovimentacaoProdutoNF(objProdutoMov, DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida);

            UClassNotaFiscalRecebida.MovimentarEstoqueComposicao(pAcao,
                                                                 DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger);

            // Se atualiza grupo repasse, Valor ST maior que zero e for ultima movimentação Atualiza informações de ICMS Retido
            if (objProdutoMov.PrdmSTValor > 0) and
               (UClassProduto.VerificarUltimaMovEstoque('NOTA', DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger,
                                                                DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_NOTA_FISCAL.AsInteger,
                                                                DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida))
            then
              UClassProduto.AtualizarGrupoRepasse(objProdutoMov, DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida);
          end;
        finally
          FreeAndNil(objProdutoMov);
        end;

        DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.Next;
        if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEIC.Active) then
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEIC.Close;
      end;
    finally
      DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.EnableControls;
    end;
  end;
end;

procedure MoverXMLparaNFeRecebidas(pCaminhoXML: string);
begin
  if not(DirectoryExists(TGlobal.GetInstance.EmpnGeralArquivosResposta+'\NFe Recebidas')) then
    CreateDir(TGlobal.GetInstance.EmpnGeralArquivosResposta+'\NFe Recebidas');
  MoveFile(PChar(pCaminhoXML),PChar(TGlobal.GetInstance.EmpnGeralArquivosResposta+'\NFe Recebidas\' + ExtractFileName(pCaminhoXML)));

  if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFE.State in [dsInsert, dsEdit]) then
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML.AsString := TGlobal.GetInstance.EmpnGeralArquivosResposta+'\NFe Recebidas\' + ExtractFileName(pCaminhoXML);
end;

function VerificarExistenciaNF(var mensagem: string; pNotaFiscal, pFornecedor, pCliente: Integer; pMobelo, pSerie, pNumero: string): Boolean;
// Verifica se a NF que está sendo lançada já existe no sistema.
var
  Query: TFDQuery;
begin
  Result := False;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                ');
    Query.SQL.Add('    tb_nota_fiscal.nf_id,                             ');
    Query.SQL.Add('    tb_nota_fiscal.nf_dt_lancamento                   ');
    Query.SQL.Add('from tb_nota_fiscal                                   ');
    Query.SQL.Add('where                                                 ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_empresa = :nf_empresa)       ');
    Query.SQL.Add('    and (tb_nota_fiscal.nf_id <> :nf_id)       ');

    if (pFornecedor > 0) then
      Query.SQL.Add('    and  (tb_nota_fiscal.nf_fornecedor = :nf_fornecedor) ')
    else
    if (pCliente > 0) then
      Query.SQL.Add('    and  (tb_nota_fiscal.nf_cliente = :nf_cliente)       ');
    Query.SQL.Add('    and  (tb_nota_fiscal.nf_modelo = :nf_modelo)         ');
    Query.SQL.Add('    and  (tb_nota_fiscal.nf_serie = :nf_serie)           ');
    Query.SQL.Add('    and  (tb_nota_fiscal.nf_numero = nf_numero)          ');

    Query.ParamByName('nf_empresa').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nf_id').AsInteger                := pNotaFiscal;
    if (pFornecedor > 0) then
      Query.ParamByName('nf_fornecedor').AsInteger := pFornecedor
    else
    if (pFornecedor > 0) then
      Query.ParamByName('nf_cliente').AsInteger    := pCliente;
    Query.ParamByName('nf_modelo').AsString      := pMobelo;
    Query.ParamByName('nf_serie').AsString       := pSerie;
    Query.ParamByName('nf_numero').AsString      := pNumero;
    Query.Open;
    Query.FetchAll;
    if (Query.RecordCount > 0) then
    begin
      mensagem := 'Nota Fiscal : ' + pNumero + ' lançado em: ' + Query.FieldByName('nf_dt_lancamento').AsString + ' com Código: ' + Query.FieldByName('nf_id').AsString ;
      Result := True;
      exit;
    end;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
  Result := False;
end;

function VerificarExistenciaChaveAcesso(var mensagem: string; pNotaFiscal: Integer; pChaveAcesso: string): Boolean;
// Verifica se a Chave de acesso informada já existe no sistema.
var
  Query: TFDQuery;
begin
  Result := False;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                ');
    Query.SQL.Add('    tb_nota_fiscal.nf_id,                             ');
    Query.SQL.Add('    tb_nota_fiscal.nf_dt_lancamento                   ');
    Query.SQL.Add('from tb_nota_fiscal                                   ');
    Query.SQL.Add('   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empresa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id = tb_nota_fiscal_nfe.nfe_notafiscal) ');
    Query.SQL.Add('where                                                  ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_empresa = :nf_empresa)        ');
    Query.SQL.Add('   and                                                 ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_id <> :nf_id)               ');
    Query.SQL.Add('   and                                                 ');
    Query.SQL.Add('      (tb_nota_fiscal_nfe.nfe_chave_acesso = :nfe_chave_acesso)  ');
    Query.ParamByName('nf_empresa').AsInteger           := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nf_id').AsInteger                := pNotaFiscal;
    Query.ParamByName('nfe_chave_acesso').AsString      := pChaveAcesso;
    Query.Open;
    Query.FetchAll;
    if (Query.RecordCount > 0) then
    begin
      mensagem := 'Nota Fiscal com chave de Acesso : ' + pChaveAcesso + ' lançado em: ' + Query.FieldByName('nf_dt_lancamento').AsString + ' com Código: ' + Query.FieldByName('nf_id').AsString ;
      Result := True;
      UClassNotaFiscalRecebida.MoverXmlImportado(DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_CAMINHO_XML.AsString);
      exit;
    end;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
  Result := False;
end;

procedure LoadXML(RetWS: String; MyWebBrowser: TWebBrowser);
begin
  ACBrUtil.WriteToTXT( PathWithDelim(ExtractFileDir(application.ExeName))+'temp.xml',
                        ACBrUtil.ConverteXMLtoUTF8( RetWS ), False, False);
  MyWebBrowser.Navigate(PathWithDelim(ExtractFileDir(application.ExeName))+'temp.xml');
end;

// Lançar MovimentoPlano de Contas
procedure LancarMovimentoPlanoContas();
var
  ObjMovConta: TMovimentoConta;
begin
  if not(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_DEBITO.AsInteger > 0)
    or not(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_CREDITO.AsInteger > 0) then
    Exit;

  ObjMovConta := TMovimentoConta.Create;
  try
    // Alimentar Objeto para passar por parametro
    ObjMovConta.MovContaDebito   := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_DEBITO.AsInteger;
    ObjMovConta.MovContaCredito  := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_CREDITO.AsInteger;
    ObjMovConta.MovStatus        := 'P';
    ObjMovConta.MovDtEmissao     := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime;
    ObjMovConta.MovDtCompensado  := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime;
    ObjMovConta.MovDtAgendado    := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime;
    ObjMovConta.MovDtLancamento  := getNow;
    ObjMovConta.MovValor         := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency;
    ObjMovConta.MovCompensado    := 'S';
    ObjMovConta.MovUsuario       := TGlobal.GetInstance.UsuId;
    ObjMovConta.MovHistorico     := 'MOVIMENTO REF NF.REC: ' + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsString + ' NR: ' + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString;
    ObjMovConta.MovObservacao    := EmptyStr;
    ObjMovConta.MovOrigem        := 'NF.REC';
    ObjMovConta.MovIdOrigem      := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;

    // Lançar movimentação conta bancária
    ObjMovConta.MovId := UClassMovimentoConta.RetornarIdMovimentoConta('NF.REC', DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger, DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida);

    if (ObjMovConta.MovId > 0) then
      UClassMovimentoConta.AtualizarMovimentacaoConta(ObjMovConta, DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida)
    else
      UClassMovimentoConta.IncluirMovimentacaoConta(ObjMovConta, DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida);

  finally
    FreeAndnil(ObjMovConta);
  end;
end;

// Nota Fiscal Itens
procedure AbrirQueryListaItens(pAberturaItem: TParametro);
begin
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.Close;
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.ParamByName('nfi_nota_fiscal').AsInteger := pAberturaItem.pInteger01;
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.Open();
end;

// Nota Fiscal Itens
procedure AtualizarQueryListaItens(pAberturaItem: TParametro);
begin
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.DisableControls;
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.ParamByName('nfi_nota_fiscal').AsInteger := pAberturaItem.pInteger01;
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh();
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.EnableControls;
end;

procedure FecharQueryListaItens();
begin
   DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.Close;
  if (DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Active) then
    DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.CommitRetaining;
end;

procedure FinalizarCadastroItem(Botao, Acao: string);
var
  mensagem: string;
  vNotaID, vNotaItem: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vNotaID   := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsString;
    vNotaItem := 'Item: ' + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsString + ' - ' + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'V') or (Acao = 'A') then
    begin
      UClassNotaFiscalRecebida.CalcularValorNotaFiscalItem(Acao);

      // Gravar Nota Item
      if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM.State in [dsEdit, dsInsert]) then
       DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM.Post;

     // Gravar Nota Item  Veiculo
      if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEIC.State in [dsEdit, dsInsert]) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEIC.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Exclui Nota Item  Veiculo
      if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEIC.Active) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEIC.Delete;
      // Excluir Nota Fiscal
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM.Delete;
    end;
    // Auditar se Estiver Alterando OS e Ação do Item for diferente de Visualizar
    if (vAcaoManutencao = 'A') and (Acao <> 'V') then
    begin
      QryItemNovo := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM;
      UClassAuditoria.AuditarQuery('TB_NOTA_FISCAL', 'NOTA FISCAL RECEBIDA ITEM', vNotaID, vNotaItem, Acao, getNow, QryItemAnterior, QryItemNovo, DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida, TGlobal.GetInstance.UsuId);
    end;
    if (DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Active) then
      DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.CommitRetaining;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM.State in [dsEdit, dsInsert]) then
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM.Cancel;
    // Cancelar alteração ou inclusão na query de Veiculos
    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEIC.State in [dsEdit, dsInsert]) then
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEIC.Cancel;
    if (DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Active) then
      DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Rollback;
  end;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM.Close;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEIC.Close;
  UClassProdCor.FecharQueryPesquisa;
end;

procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
begin
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    UClassNotaFiscalRecebida.AbrirQueryItem(pAbertura);

    // 2 - Incluir o novo registro
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM.Insert;

    // 3 - Buscar o ultimo sequencial
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_NOTA_FISCAL.AsInteger := pAbertura.pInteger01;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger := UClassNotaFiscalRecebida.SequencialNotaFiscalItem(pAbertura.pInteger01);

    // 4 - Preecher os campos chave
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString := pAbertura.pString01;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsInteger := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_FRETE.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_RED_BC.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_ALIQ.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_BC.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_ALIQ.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_VALOR.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_BC.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_VALOR.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsFloat := 0;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_IMPOSTOS.AsFloat := 0;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    UClassNotaFiscalRecebida.AbrirQueryItem(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM.Edit;

    // Copiar Query para Auditar
    QryItemAnterior := TFDQuery.Create(nil);
    QryItemAnterior.Connection := DMBase.fdconBase;
    QryItemAnterior.Transaction := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;
    QryItemAnterior.Close;
    QryItemAnterior.SQL.Clear;
    QryItemAnterior.SQL.Text := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM.SQL.Text;
    QryItemAnterior.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryItemAnterior.ParamByName('nfi_nota_fiscal').AsInteger := pAbertura.pInteger01;
    QryItemAnterior.ParamByName('nfi_sequencia').AsInteger := pAbertura.pInteger02;
    QryItemAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    UClassNotaFiscalRecebida.AbrirQueryItem(pAbertura);
  end;
end;

procedure AbrirQueryItem(pAbertura: TParametro);
begin
  // Abrir Query para manutenção do Item Nf
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM.Close;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM.ParamByName('nfi_nota_fiscal').AsInteger := pAbertura.pInteger01;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM.ParamByName('nfi_sequencia').AsInteger := pAbertura.pInteger02;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM.Open;

  // Se Tipo do produto for Igual a VEICULO abrir a Query de Veiculos
  if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString = 'V') then
    UClassNotaFiscalRecebida.AbrirQueryItemVeic(pAbertura);

end;

procedure IncluirNotaFiscalItem();
var
  Query: TFDQuery;
begin
//  // Incluir Recebimento no Borderô
//  Query := TFDQuery.Create(nil);
//  try
//    Query.Connection := DmBase.fdconBase;
//    Query.Transaction := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;
//
//    DMNotaFiscalRecebida.fdqrySEL_RECEBIMENTOS.First;
//    while (not(DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Eof)) do
//    begin
//      if (Trim(DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_SELECIONADO.AsString) = 'S') then
//      begin
//        Query.Close;
//        Query.SQL.Clear;
//        Query.SQL.Add('insert into tb_bordero_recebimento_item (bri_empresa, bri_bordero_recebimento, bri_sequencial, bri_recebimento, ');
//        Query.SQL.Add('                                         bri_valor_aberto, bri_valor_recebido)                                  ');
//        Query.SQL.Add('values (:bri_empresa, :bri_bordero_recebimento, :bri_sequencial, :bri_recebimento, :bri_valor_aberto,           ');
//        Query.SQL.Add('        :bri_valor_recebido)                                                                                    ');
//        Query.ParamByName('bri_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//        Query.ParamByName('bri_bordero_recebimento').AsInteger := DMBorderoRecebimento.fdqryTB_BORDERO_RECNF_ID.AsInteger;
//        Query.ParamByName('bri_sequencial').AsInteger := SequencialBorderoRecebimentoItem(DMBorderoRecebimento.fdqryTB_BORDERO_RECNF_ID.AsInteger);
//        Query.ParamByName('bri_recebimento').AsInteger := DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_ID.AsInteger;
//        Query.ParamByName('bri_valor_aberto').AsFloat := DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSVALOR_ABERTO.AsFloat;
//        Query.ParamByName('bri_valor_recebido').AsFloat := 0;
//        Query.ExecSQL;
//        if (DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Active) then
//          DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.CommitRetaining;
//      end;
//      DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Next
//    end;
//    Query.Close;
//  finally
//    FreeAndNil(Query);
//  end;
end;

function SequencialNotaFiscalItem(pNotaFiscal: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_nota_fiscal_item.nfi_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_nota_fiscal_item                                                   ');
    Query.SQL.Add('where                                                                              ');
    Query.SQL.Add('  (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa) and                     ');
    Query.SQL.Add('  (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal) ');
    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfi_nota_fiscal').AsInteger := pNotaFiscal;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure ExcluirNotaFiscalItem(pNotaFiscal: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;

    // Exclui todos os Veiculos
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_nota_fiscal_item_veic       ');
    Query.SQL.Add(' where (nfiv_empresa = :nfiv_empresa) and     ');
    Query.SQL.Add('      (nfiv_nota_fiscal = :nfiv_nota_fiscal)  ');
    Query.ParamByName('nfiv_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfiv_nota_fiscal').AsInteger := pNotaFiscal;
    Query.ExecSQL;
    if (DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Active) then
      DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.CommitRetaining;

    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_nota_fiscal_item            ');
    Query.SQL.Add(' where (nfi_empresa = :nfi_empresa) and     ');
    Query.SQL.Add('      (nfi_nota_fiscal = :nfi_nota_fiscal)  ');
    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfi_nota_fiscal').AsInteger := pNotaFiscal;
    Query.ExecSQL;
    if (DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Active) then
      DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.CommitRetaining;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CalcularValorNotaFiscalItem(Acao: string);
begin
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    // Calcular Valor Produtos ou SubTotal (Qtde * Unitário)
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency :=TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat
                                                                              * DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat), 2);

    // CALCULO DE IMPOSTO DA NOTA RECEBIDA ^COMENTADOS PARA SEREM INFORMADOS COMO VIERAM NA NOTA DO FORNECEDOR
//     Calcular IPI  (SubTotal * AliquotaIPI / 100)
//    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsCurrency := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency
//                                                                         * (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_ALIQ.AsCurrency / 100));

    // Calcular ICMS ((SubTotal + Outras Despezas) * (Aliquota ICMS / 100))

//    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsFloat := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency
//                                                                       + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsCurrency
//                                                                       + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO.AsCurrency
//                                                                       + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_FRETE.AsCurrency);
//
//    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsCurrency
//                                                                         * (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsCurrency / 100)),2);

//     Calcular ST ((SubTotal * Aliquota ICMS ST / 100) - Valor ICMS

//    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsFloat := ((DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsFloat
//                                                                               * (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ.AsFloat / 100))
//                                                                               - DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsFloat);

    // Soma dos Impostos do Item (ICMS + ST + IPI)
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_IMPOSTOS.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsCurrency
                                                                                                                + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsCurrency), 2);

    // Total Item (SubItem + IPI + ST - Desconto + Outras Despezas)
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency
                                                                                                             + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsCurrency
                                                                                                             + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsCurrency
                                                                                                             + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR.AsCurrency
                                                                                                             - DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsCurrency
                                                                                                             + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsCurrency
                                                                                                             + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_FRETE.AsCurrency
                                                                                                             + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO.AsCurrency), 2);
    // Calcular Qtde que irá movimentar o estoque
    // Se fator de conversão for Multiplicar
    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO.AsString = 'M') then
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat
                                                                                  * DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO.AsFloat)
    else // Se for Dividir
    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO.AsString = 'D') then
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat
                                                                                  / DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO.AsFloat)
    else
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat);

     // Garantir quantidade a baixar no estoque
    if not (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat > 0) then
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat);
  end;
end;

// Item - Veiculo

procedure AbrirQueryItemVeic(pAbertura: TParametro);
begin
  // Abrir Query Lookup Cor Produto
  UClassProdCor.AbrirQueryPesquisa;
  // Abrir Query para manutenção do Item Veiculo
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEIC.Close;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEIC.ParamByName('nfiv_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEIC.ParamByName('nfiv_nota_fiscal').AsInteger := pAbertura.pInteger01;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEIC.ParamByName('nfiv_sequencia').AsInteger := pAbertura.pInteger02;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEIC.Open;
end;

procedure IncluirCadastroItemVeiculo(pAbertura: TParametro);
begin
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEIC.Close;

  // 1 - Abrir o dataset
  AbrirQueryItemVeic(pAbertura);

  // 2 - Incluir o novo registro
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEIC.Insert;

  // 3 - Buscar o ultimo sequencial
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_NOTA_FISCAL.AsInteger := pAbertura.pInteger01;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_SEQUENCIA.AsInteger := pAbertura.pInteger02;

  // 4 - Preecher os campos chave
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_TIPO_OPERACAO.AsString := '0';
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_CONDICAO_VEICULO.AsString := '1';
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_CONDICAO_CHASSI.AsString := 'N';
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_PESO_LIQUIDO.AsFloat := 0;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_PESO_BRUTO.AsFloat := 0;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_CMT.AsInteger := 0;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_POTENCIA.AsInteger := 0;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_CILINDRADAS.AsInteger := 0;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_LOTACAO.AsInteger := 0;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_DIST_ENTRE_EIXOS.AsInteger := 0;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_RESTRICAO.AsInteger := 0;

end;

function ValidarChassi(var msg: string; pNotaFiscal, pItem:Integer; pChassi: string): Boolean;
var
  Query: TFDQuery;
begin
  Result := False;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select tb_nota_fiscal_item_veic.nfiv_sequencia                    ');
    Query.SQL.Add('from tb_nota_fiscal_item_veic                                     ');
    Query.SQL.Add('where                                                             ');
    Query.SQL.Add('  (tb_nota_fiscal_item_veic.nfiv_empresa = :nfiv_empresa)         ');
    Query.SQL.Add('  and (tb_nota_fiscal_item_veic.nfiv_nota_fiscal = :nfiv_nota_fiscal) ');
    Query.SQL.Add('  and (tb_nota_fiscal_item_veic.nfiv_sequencia <> :nfiv_sequencia) ');
    Query.SQL.Add('  and (tb_nota_fiscal_item_veic.nfiv_chassi = :nfiv_chassi) ');
    Query.ParamByName('nfiv_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfiv_nota_fiscal').AsInteger := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_NOTA_FISCAL.AsInteger;
    Query.ParamByName('nfiv_sequencia').AsInteger := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_SEQUENCIA.AsInteger;
    Query.ParamByName('nfiv_chassi').AsString := pChassi;
    Query.Open;
    Query.FetchAll;
    if (Query.RecordCount > 0) then
    begin
      msg := 'CHASSI já informado nessa Nota Fiscal no Item de SEQUÊNCIA: ' + Query.FieldByName('nfiv_sequencia').AsString;
      Result := False;
      exit;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := True;
end;

function VerificarChassisDisponiveis(var msg: string; pNotaFiscal: integer): Boolean;
// Função que verifica se a Nota Recebida deu entrada em algum chasssi que já foi vendido
// Função importante para testar se durante edição da Nota Fiscal pode incluir ou excluir itens
var
  Query: TFDQuery;
begin
  Result := False;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select tb_nota_fiscal_item.nfi_sequencia, ');
    Query.SQL.Add(' tb_produto_veic_chassi.pvch_chassi    ');
    Query.SQL.Add(' from tb_nota_fiscal_item              ');
    Query.SQL.Add('   left outer join tb_nota_fiscal_item_veic on (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal_item_veic.nfiv_empresa)                                                       ');
    Query.SQL.Add('   and (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal_item_veic.nfiv_nota_fiscal) and (tb_nota_fiscal_item.nfi_sequencia = tb_nota_fiscal_item_veic.nfiv_sequencia) ');
    Query.SQL.Add('   left outer join tb_produto_veic_chassi on (tb_nota_fiscal_item_veic.nfiv_empresa = tb_produto_veic_chassi.pvch_empresa) and (tb_nota_fiscal_item_veic.nfiv_chassi = tb_produto_veic_chassi.pvch_chassi) ');
    Query.SQL.Add(' where                                                            ');
    Query.SQL.Add('      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)            ');
    Query.SQL.Add('   and                                                            ');
    Query.SQL.Add('      (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)    ');
    Query.SQL.Add('   and                                                            ');
    Query.SQL.Add('      (tb_produto_veic_chassi.pvch_status = ''V'')         ');
    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfi_nota_fiscal').AsInteger := pNotaFiscal;
    Query.Open;
    Query.FetchAll;
    if (Query.RecordCount > 0) then
    begin
      msg := 'CHASSI : ' + Query.FieldByName('pvch_chassi').AsString + ' lançado na SEQ.: ' + Query.FieldByName('nfi_sequencia').AsString + ' já foi vendido.' + sLineBreak +
             'Nota Fiscal não poderá movimentar estoque. Tem certeza que deseja alterar Nota Fiscal Recebida?' ;
      Result := False;
      exit;
    end;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
  Result := True;
end;

function VerificarAcertoEstoque(var msg: string; pNotaFiscal: integer): Boolean;
// Função que verifica se a Nota Recebida Tem algum produto que teve acerto de estoque com data maior que a data de emissão da nota
// Função importante para testar se durante edição da Nota Fiscal pode incluir alterar qtde ou excluir itens
var
  Query: TFDQuery;
begin
  Result := True;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                               ');
    Query.SQL.Add('     tb_nota_fiscal_item.nfi_produto,                                                 ');
    Query.SQL.Add('     tb_nota_fiscal_item.nfi_descricao,                                               ');
    Query.SQL.Add('     tb_nota_fiscal.nf_dt_emissao                                                     ');
    Query.SQL.Add(' from tb_nota_fiscal_item                                                             ');
    Query.SQL.Add('    left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id) ');
    Query.SQL.Add(' where                                                                                                                      ');
    Query.SQL.Add('    (                                                                                                                       ');
    Query.SQL.Add('       (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)                                                                     ');
    Query.SQL.Add('    and                                                                                                                     ');
    Query.SQL.Add('       (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)                                                             ');
    Query.SQL.Add('    and                                                                                                                     ');
    Query.SQL.Add('       (tb_nota_fiscal_item.nfi_produto in (select first 1                                                                  ');
    Query.SQL.Add('                                                 tb_produto_movimento_nf.pmnf_produto                                          ');
    Query.SQL.Add('                                             from tb_produto_movimento_nf                                                      ');
    Query.SQL.Add('                                             where                                                                          ');
    Query.SQL.Add('                                                   (tb_produto_movimento_nf.pmnf_empresa = :nfi_empresa)                       ');
    Query.SQL.Add('                                                and                                                                         ');
    Query.SQL.Add('                                                   (tb_produto_movimento_nf.pmnf_produto = tb_nota_fiscal_item.nfi_produto)    ');
    Query.SQL.Add('                                                and                                                                         ');
    Query.SQL.Add('                                                   (tb_produto_movimento_nf.pmnf_tipo = ''ACE'')                               ');
    Query.SQL.Add('                                                and                                                                         ');
    Query.SQL.Add('                                                   (tb_produto_movimento_nf.pmnf_dt_movimento >= tb_nota_fiscal.nf_dt_emissao)  ');
    Query.SQL.Add('                                                  order by tb_produto_movimento_nf.pmnf_sequencia desc                         ');
    Query.SQL.Add('                                            )                                                                               ');
    Query.SQL.Add('        )                                                                                                                   ');
    Query.SQL.Add('    )                                                                                                                       ');
    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfi_nota_fiscal').AsInteger := pNotaFiscal;
    Query.Open;
    msg := 'Nota Fiscal Recebida não pode movimentar estoque. ' + sLineBreak + 'Os produtos abaixo possuem Acerto de estoque com data superior a Data de Emissão da Nota Fiscal:';
    while not(Query.Eof) do
    begin
      msg := msg + sLineBreak + Query.FieldByName('nfi_produto').AsString + ' - ' + Query.FieldByName('nfi_descricao').AsString;
      Result := False;
      Query.Next;
    end;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

// Financeiro

// Pagamentos
procedure AbrirQueryListaPagamentos(pAberturaItem: TParametro);
begin
  DMNotaFiscalRecebida.fdqryLISTA_PAGAMENTO.Close;
  DMNotaFiscalRecebida.fdqryLISTA_PAGAMENTO.ParamByName('pag_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalRecebida.fdqryLISTA_PAGAMENTO.ParamByName('nota_fiscal').AsInteger := pAberturaItem.pInteger01;
  DMNotaFiscalRecebida.fdqryLISTA_PAGAMENTO.Open();
end;

procedure AtualizarQueryListaPagamentos(pAberturaItem: TParametro);
begin
  DMNotaFiscalRecebida.fdqryLISTA_PAGAMENTO.ParamByName('pag_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalRecebida.fdqryLISTA_PAGAMENTO.ParamByName('nota_fiscal').AsInteger := pAberturaItem.pInteger01;
  DMNotaFiscalRecebida.fdqryLISTA_PAGAMENTO.Refresh();
end;

procedure FecharQueryListaPagamentos();
begin
   DMNotaFiscalRecebida.fdqryLISTA_PAGAMENTO.Close;
end;

procedure ExcluiFinanceiro();
var
  registro: TBookmark;
begin
  // Excluir Recebimentos
  try
    if (DMNotaFiscalRecebida.fdqryLISTA_PAGAMENTO.RecordCount > 0) then
      UClassPagamento.ExcluirPagamentosGerados('NF.REC',
                                                   DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                                   DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida);

  except
    on E: Exception do
    begin
      DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.RollbackRetaining;
      raise Exception.Create('Erro ao Excluir Financeiro: ' + E.Message);
    end;
  end;
end;

// Importar XML
procedure CarregarXML(pCaminhoXML: string );
var
  vMensagemErro: String;
begin
  vMensagemErro := EmptyStr;
  // Limpar Dados dos Memory Table e do componente AcbrNFe
  UClassNotaFiscalRecebida.LimparDadosXML;

  // Carregar Arquivo
  DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.LoadFromFile(pCaminhoXML);
  // Se For nota Fiscal
  if (DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Count > 0) then
  begin
    // Carregar Dados Nota Fiscal
    UClassNotaFiscalRecebida.CarregarDadosCabecalhoXML(pCaminhoXML);
    // Carregar Dados Emitente
    UClassNotaFiscalRecebida.CarregarDadosEmitenteXML;
    // Carregar Dados Destinatário
    UClassNotaFiscalRecebida.CarregarDadosDestinatarioXML;
    // Carregar Itens
    UClassNotaFiscalRecebida.CarregarItensXML;
    // Carregar Dados Financeiro
    UClassNotaFiscalRecebida.CarregarFinanceiro;
  end
  else // Se Não for verifica se é CTe
  begin
    DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.LoadFromFile(pCaminhoXML);
    if (DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Count > 0) then
    begin
      // Carregar Dados Nota Fiscal
      UClassNotaFiscalRecebida.CarregarDadosCabecalhoXMLCTe(pCaminhoXML);
      // Carregar Dados Emitente
      UClassNotaFiscalRecebida.CarregarDadosEmitenteXMLCTe;
      // Carregar Dados Tomador
      UClassNotaFiscalRecebida.CarregarDadosTomadorXMLCTe();
      // Carregar Dados Destinatário
      UClassNotaFiscalRecebida.CarregarDadosDestinatarioXMLCTe;
      // Carregar Dados Remetente
      UClassNotaFiscalRecebida.CarregarDadosRemetenteXMLCTe;
      // Carregar Dados Recebedor
      UClassNotaFiscalRecebida.CarregarDadosRecebedorXMLCTe;
      // Carregar Dados Expedidor
      UClassNotaFiscalRecebida.CarregarDadosExpedidorXMLCTe;

      // Carregar Itens
      UClassNotaFiscalRecebida.CarregarItemCTE;
    end
    else
      raise Exception.Create('XML não pertence a uma NF-e ou um CT-e válido - VERIFIQUE');
  end;
end;

procedure CarregarDadosCabecalhoXML(pCaminhoXML: string);
begin
  DMNotaFiscalRecebida.fdmtbXML_CABECALHO.Insert;
  with (DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Items[0].NFe) do
  begin
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_NAT_OP.AsString  := Ide.natOp;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_MODELO.AsInteger := Ide.modelo;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_SERIE.AsInteger := Ide.serie;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_NUMERO.AsInteger := Ide.nNF;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_DT_SAIDA.AsDateTime := Ide.dEmi;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_HR_SAIDA.AsDateTime := Ide.hSaiEnt;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_CHAVE_ACESSO.AsString := procNFe.chNFe;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_CAMINHO_XML.AsString := pCaminhoXML;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_XML.AsString := DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Items[0].XML;

    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_TIPO_FRETE.AsString        := modFreteToStr(Transp.modFrete);
   // if (Transp.Vol.Items[0].pesoL > 0) then DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_PESO_LIQ.AsCurrency        := Transp.Vol.Items[0].pesoL;
   // if (Transp.Vol.Items[0].pesoB > 0) then DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_PESO_BRUTO.AsCurrency      := Transp.Vol.Items[0].pesoB;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_DESCONTO.AsCurrency        := Total.ICMSTot.vDesc;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_OUTRAS_DESPEZAS.AsCurrency := Total.ICMSTot.vOutro;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_PRODUTOS.AsCurrency  := Total.ICMSTot.vProd;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_TOTAL.AsCurrency     := Total.ICMSTot.vNF;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_SEGURO.AsCurrency    := Total.ICMSTot.vSeg;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_FRETE.AsCurrency     := Total.ICMSTot.vFrete;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_BC_ICMS.AsCurrency   := Total.ICMSTot.vBC;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_ICMS.AsCurrency      := Total.ICMSTot.vICMS;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_BC_ICMS_ST.AsCurrency := Total.ICMSTot.vBCST;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_ICMS_ST.AsCurrency   := Total.ICMSTot.vST;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_IPI.AsCurrency       := Total.ICMSTot.vIPI;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_DADOS_ADIC.AsString        := InfAdic.infCpl;

    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_INTERMEDIADOR.AsInteger    := UClassIntermediador.RetornarCodigoIntermediador(infIntermed.CNPJ,
                                                                                                                             infIntermed.idCadIntTran);
  end;
  DMNotaFiscalRecebida.fdmtbXML_CABECALHO.Post;
end;

procedure CarregarDadosEmitenteXML();
  function BuscarFornecedor(
    pCNPJCPF: string): integer;
  var
    Query: TFDQuery;
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' select coalesce (tb_fornecedor.for_id, 0) as for_id  ');
      Query.SQL.Add('from tb_fornecedor                                    ');
      Query.SQL.Add('where                                                 ');
      Query.SQL.Add('      (tb_fornecedor.for_empresa = :for_empresa)      ');
      Query.SQL.Add('   and                                                ');
      Query.SQL.Add('      (tb_fornecedor.for_cnpj_cpf = :for_cnpj_cpf)    ');
      Query.ParamByName('for_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('for_cnpj_cpf').AsString   := pCNPJCPF;
      Query.Open;
      Query.FetchAll;
      if (Query.RecordCount > 0) then
        Result := Query.FieldByName('for_id').AsInteger
      else
        Result := 0;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
  end;
  function BuscarCliente(
    pCNPJCPF: string): integer;
  var
    Query: TFDQuery;
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' select coalesce (tb_cliente.cli_id, 0) as cli_id  ');
      Query.SQL.Add('from tb_cliente                                  ');
      Query.SQL.Add('where                                                 ');
      Query.SQL.Add('      (tb_cliente.cli_empresa = :cli_empresa)      ');
      Query.SQL.Add('   and                                                ');
      Query.SQL.Add('      (tb_cliente.cli_cnpj_cpf = :cli_cnpj_cpf)    ');
      Query.ParamByName('cli_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('cli_cnpj_cpf').AsString   := pCNPJCPF;
      Query.Open;
      Query.FetchAll;
      if (Query.RecordCount > 0) then
        Result := Query.FieldByName('cli_id').AsInteger
      else
        Result := 0;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
  end;
begin
  DMNotaFiscalRecebida.fdmtbXML_EMITENTE.Insert;
  with (DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Items[0].NFe.Emit) do
  begin
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CNPJ_CPF.AsString := CNPJCPF;
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_NOME.AsString     := xNome;
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_IE.AsString       := IE;
    // ENDEREÇO
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_ENDERECO.AsString := EnderEmit.xLgr;
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_NUMERO.AsString   := Copy(EnderEmit.nro, 01, 10);
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_COMPL.AsString    := Copy(EnderEmit.xCpl, 01, 20);
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_BAIRRO.AsString   := Copy(EnderEmit.xBairro, 01, 50);
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CIDADE.AsString   := EnderEmit.xMun;
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_UF.AsString       := EnderEmit.UF;
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CEP.AsString      := IntToStr(EnderEmit.CEP);
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_COD_MUNICIPIO.AsInteger   := EnderEmit.cMun;
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_TELEFONE.AsString := EnderEmit.fone;
  end;
  // Verificar se Destinatário/Remetente na Natureza de Operação da Nota que está sendo incluída é Cliente ou Fornecedor
  // Buscar Cliente no BD pelo CNPJ ou CPF do Emitente da NFe
  if (UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopDestinatarioRemetente = 'C') then
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CLIENTE.AsInteger := BuscarCliente(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CNPJ_CPF.AsString)
  else      // Buscar Fornecedor no BD pelo CNPJ ou CPF do Emitente da NFe
  if (UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopDestinatarioRemetente = 'F') then
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger := BuscarFornecedor(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CNPJ_CPF.AsString);

  DMNotaFiscalRecebida.fdmtbXML_EMITENTE.Post;
end;

procedure CarregarDadosDestinatarioXML();
begin
  DMNotaFiscalRecebida.fdmtbXML_DESTINATARIO.Insert;
  with (DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Items[0].NFe.Dest) do
  begin
    DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CNPJ_CPF.AsString := CNPJCPF;
    DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_NOME.AsString     := xNome;
    DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_IE.AsString       := IE;
    // ENDEREÇO
    DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_ENDERECO.AsString := EnderDest.xLgr;
    DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_NUMERO.AsString   := Copy(EnderDest.nro, 01, 10);
    DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_COMPL.AsString    := Copy(EnderDest.xCpl, 01, 20);
    DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_BAIRRO.AsString   := Copy(EnderDest.xBairro, 01, 50);
    DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CIDADE.AsString   := EnderDest.xMun;
    DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_UF.AsString       := EnderDest.UF;
    DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CEP.AsString      := IntToStr(EnderDest.CEP);
    DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_COD_MUNICIPIO.AsString   := IntToStr(EnderDest.cMun);
    DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_TELEFONE.AsString := EnderDest.fone;
  end;
  DMNotaFiscalRecebida.fdmtbXML_DESTINATARIO.Post;
end;

procedure CarregarItensXML();
var
  i: Integer;
  vProdutoId: Integer;
  Ok: Boolean;
begin
  for i := 0 to DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Items[0].NFe.Det.Count - 1 do
  begin
    DMNotaFiscalRecebida.fdmtbXML_ITENS.Insert;
    with DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Items[0].NFe.Det[i] do
    begin
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_SEQ.AsInteger             := Prod.nItem;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_PROD.AsString         := Prod.cProd;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_DESCRICAO.AsString        := Prod.xProd;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString       := Prod.cEAN;
      // Verificar se unidade de medida existe no sistema
      if (UClassUnidadeMedida.RetornarDadosUnidadeMedida(UpperCase(Prod.uCom)).UnSigla <> EmptyStr) then
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.AsString               := UpperCase(Prod.uCom)
      else
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.AsString               := EmptyStr;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE.AsCurrency           := Prod.qCom;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_UNITARIO.AsFloat    := Prod.vUnCom ;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_TOTAL.AsCurrency    := Prod.vProd;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_DESC.AsCurrency     := Prod.vDesc;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_ACRES.AsCurrency    := Prod.vOutro;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_FRETE.AsCurrency    := Prod.vFrete;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_SEGURO.AsCurrency   := Prod.vSeg;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_NCM.AsString              := Prod.NCM;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CEST.AsString             := Prod.CEST;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PINTAR_NCM.AsString       := 'N';
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PINTAR_CEST.AsString      := 'N';
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CFOP_NF.AsString          := Prod.CFOP;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CFOP.AsString             := UClassCFOP.RetornarEntradaCFOP('00', Prod.CFOP);
      // Tributação
      with (Imposto) do
      begin
        // ICMS
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ORIGEM.AsString    := OrigToStr(ICMS.orig);
        // se Emitente for Simples Nacional
        //if (DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Items[0].NFe.Emit.CRT = StrToCRT(ok, IntToStr(TGlobal.GetInstance.EmpCrt))) then
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CSOSN.AsString     := CSOSNIcmsToStr(ICMS.CSOSN);
        //else // se Emitente for Normal
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CST.AsString       := CSTICMSToStr(ICMS.CST);
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_BC.AsCurrency      := ICMS.vBC;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_VALOR.AsCurrency   := ICMS.vICMS;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ALIQ.AsCurrency    := ICMS.pICMS;
        // Credito ICMS
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CRED_ALIQ.AsCurrency   := ICMS.pCredSN;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CRED_ALIQ.AsCurrency   := ICMS.vCredICMSSN;
        // ICMS ST
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_BC.AsCurrency      := ICMS.vBCST;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_VALOR.AsCurrency   := ICMS.vICMSST;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_ALIQ.AsCurrency    := ICMS.pICMSST;
        // FCP
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ICMS_BC.AsCurrency      := ICMS.vBCFCP;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ICMS_ALIQ.AsCurrency    := ICMS.pFCP;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ICMS_VALOR.AsCurrency   := ICMS.vFCP;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_BC.AsCurrency        := ICMS.vBCFCPST;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_ALIQ.AsCurrency      := ICMS.pFCPST;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_VALOR.AsCurrency     := ICMS.vFCPST;
        // ST Retido - Grupo Repasse
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_RET_BC.AsCurrency     := ICMS.vBCSTRet;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_RET_VALOR.AsCurrency  := ICMS.vICMSSTRet;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_SUBSTITUTO.AsCurrency    := ICMS.vICMSSubstituto;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_RET_BC.AsCurrency       := ICMS.vBCFCPSTRet;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_RET_ALIQ.AsCurrency     := ICMS.pFCPSTRet;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_RET_VALOR.AsCurrency    := ICMS.vFCPSTRet;
        // IPI
        // Transformar CST IPI de Sáida em Entrada
        if IPI.CST in [ipi49, ipi99]  then
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_CST.AsString       := '49'
        else
        if IPI.CST in [ipi50, ipi01, ipi02, ipi03, ipi04, ipi05, ipi51, ipi52, ipi53, ipi54, ipi55]  then
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_CST.AsString       := '0' + Copy(CSTIPIToStr(IPI.CST), 2, 1);

        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_VALOR.AsCurrency   := IPI.vIPI;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_ALIQ.AsCurrency    := IPI.pIPI;
        // PIS
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_CST.AsString       := CSTPISToStr(PIS.CST);
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_BC.AsCurrency      := PIS.vBC;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_VALOR.AsCurrency   := PIS.vPIS;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_ALIQ.AsCurrency    := PIS.pPIS;
        // COFINS
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_CST.AsString       := CSTCOFINSToStr(COFINS.CST);
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_BC.AsCurrency      := COFINS.vBC;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_VALOR.AsCurrency   := COFINS.vCOFINS;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_ALIQ.AsCurrency    := COFINS.pCOFINS;
      end;

      // Veiculo - Se chassi for diferente de vazio
      with (Prod.veicProd) do
      begin
        if (chassi <> EmptyStr) then
        begin
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString       := 'V';
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_CHASSI.AsString        := chassi;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_SERIE.AsString         := nSerie;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_TIPO_OPERACAO.AsString := tpOPToStr(tpOP);
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_COND_CHASSI.AsString   := TGlobal.GetInstance.iif(VIN <> EmptyStr, VIN, 'N');
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_COR_MONTADORA.AsString := cCor;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_COR_DESCRICAO.AsString := xCor;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_POTENCIA.AsString      := pot;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_CILINDRADA.AsString    := Cilin;
          // verificar se Peso Liquido é um currency
          if (pesoL <> EmptyStr) and (UpperCase(pesoL) <> 'NAN') then
            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_PESO_LIQ.AsCurrency      := StrToCurrDef(pesoL,0);
          // verificar se Peso Bruto é um currency
          if (pesoB <> EmptyStr) and (UpperCase(pesoB) <> 'NAN') then
            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_PESO_BRUTO.AsCurrency    := StrToCurrDef(pesoB,0);
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_TIPO_COMB.AsString     := tpComb;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_NUMERO_MOTOR.AsString  := nMotor;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_CMT.AsCurrency           := StrToCurrDef(CMT, 0);
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_DIST_ENTRE_EIXOS.AsString  := dist;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_ANO_MOD.AsInteger      := anoMod;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_ANO_FAB.AsInteger      := anoFab;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_TIPO_PINTURA.AsInteger  := StrToIntDef(tpPint,0);
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_TIPO_VEIC.AsInteger    := tpVeic;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_ESPECIE.AsInteger      := espVeic;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_CONDICAO.AsString      := condVeicToStr(condVeic);
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_MARCA_MODELO.AsString  := cMod;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_COR_DENATRAN.AsString  := Copy(cCorDENATRAN, 01, 02);
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_LOTACAO.AsInteger      := lota;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_RESTRICAO.AsInteger    := tpRest;
        end;
      end;
      vProdutoId := UClassProduto.RetornarProdutoEquivalente(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CNPJ_CPF.AsString,
                                                             DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_PROD.AsString,
                                                             DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida);
      // Buscar por codigo barras
      if not(vProdutoId > 0) and (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString <> EmptyStr)
         and (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString <> 'SEM GTIN')
      then
      begin
        vProdutoId := UClassProduto.RetonarProdutoCodBarras(Trim(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString)).PrdcProduto;
      end;
      if not(vProdutoId > 0) then
      begin
        vProdutoId := UClassProduto.RetornarProdutoMesmaDescricao(TGlobal.GetInstance.GetInstance.EmpId,
                                                                  Trim(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_DESCRICAO.AsString),
                                                                  DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida);
      end;
      if (vProdutoId > 0) then
      begin
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger := vProdutoId;
        UClassNotaFiscalRecebida.CarregarDadosProdutoXML;
      end;
      DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;
    end;
  end;
end;


procedure CarregarFinanceiro();

var

  i: Integer;
begin
  for i := 0 to DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Items[0].NFe.Cobr.Dup.Count - 1 do
  begin
    DMNotaFiscalRecebida.fdmtbXML_DUPLICATAS.Insert;
    with DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Items[0].NFe.Cobr.Dup[i] do
    begin
      DMNotaFiscalRecebida.fdmtbXML_DUPLICATASXML_DUP.AsString := Copy((DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_NUMERO.AsString + '-' + FormatCurr('0', StrToInt(nDup))), 01, 20);
      DMNotaFiscalRecebida.fdmtbXML_DUPLICATASXML_VENCIMENTO.AsDateTime := dVenc;
      DMNotaFiscalRecebida.fdmtbXML_DUPLICATASXML_VALOR.AsCurrency := vDup;
      DMNotaFiscalRecebida.fdmtbXML_DUPLICATAS.Post;
    end;
  end;

end;


procedure ImportarCabecalhoXML();
var
  objFornecedor: TFornecedor;
  vObjNatOp: TNaturezaOperacao;
  vNatOper: Integer;
begin

  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_MODELO.AsInteger           := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_MODELO.AsInteger;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger            := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_SERIE.AsInteger;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger           := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_NUMERO.AsInteger;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DATA_SAIDA.AsDateTime      := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_DT_SAIDA.AsDateTime;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_HORA_SAIDA.AsDateTime      := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_HR_SAIDA.AsDateTime;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_CHAVE_ACESSO.AsString;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML.AsString  := TGlobal.GetInstance.EmpnCaminhoXMLRecebido +
                                                                           '\' + TGlobal.GetInstance.EmpFantasia +
                                                                           '\Importados\' +
                                                                           ExtractFileName(DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_CAMINHO_XML.AsString);
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString          := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_XML.AsString;

  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_TIPO_FRETE.AsInteger       := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_TIPO_FRETE.AsInteger;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_SEGURO.AsCurrency    := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_SEGURO.AsCurrency;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_FRETE.AsCurrency     := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_FRETE.AsCurrency;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DADOS_ADICIONAIS.AsString  := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_DADOS_ADIC.AsString;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NFE_REFERENCIADA.AsString  := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_CHAVE_REF.AsString;

  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_INTERMEDIADOR.AsInteger    := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_INTERMEDIADOR.AsInteger;

  vNatOper := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger;

  if not(vNatOper > 0) then
  begin
    vNatOper := DMNotaFiscalRecebida.fdmtbNF_CAMPOS_PADRAONF_NAT_OP.AsInteger;

    vObjNatOp := UClassNaturezaOperacao.RetornarDadosNatOp(vNatOper);
    try
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger := vObjNatOp.NopId;
    finally
      FreeAndNil(vObjNatOp);
    end;
  end;

  if (UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopDestinatarioRemetente = 'C') then
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CLIENTE.AsInteger
  else
  if (UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopDestinatarioRemetente = 'F') then
  begin
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger;
    objFornecedor := UClassFornecedor.RetornarDadosFornecedor(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger);
    try

      if (objFornecedor.ForPlanoContas > 0) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_CREDITO.AsInteger := objFornecedor.ForPlanoContas;
    finally
      FreeAndNil(objFornecedor);
    end;
  end;
end;


procedure ImportarItensXML(pParametroAbertura: TParametro);

var

  vObjProduto: TProduto;

  vObjCodBarras: TProdutoCodBarras;

  vAberturaProduto: TParametro;

begin

  // Abrir Query Itens

  if not(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM.Active) then

      UClassNotaFiscalRecebida.AbrirQueryItem(pParametroAbertura);

  // limpar Query Itens

  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM.EmptyDataSet;

  DMNotaFiscalRecebida.fdmtbXML_ITENS.First;

  while not(DMNotaFiscalRecebida.fdmtbXML_ITENS.Eof) do

  begin

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM.Insert;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_EMPRESA.AsInteger          := TGlobal.getInstance.EmpId;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_NOTA_FISCAL.AsInteger      := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger        := UClassNotaFiscalRecebida.SequencialNotaFiscalItem(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger          := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_DESCRICAO.AsString         := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_DESCRICAO.AsString;

    vObjProduto := UClassProduto.RetornarDadosProduto(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger);

    try

      if (vObjProduto.PrdCaixaMaster > 1) then
      begin
        if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_CONFIGNFC_CONVERSAO_UNIDADE.AsString = 'V') then
        begin
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.Value  := TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_UNITARIO.AsFloat / vObjProduto.PrdCaixaMaster), 10);
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat         := (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE.AsFloat * vObjProduto.PrdCaixaMaster);
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat       := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat);
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString           := vObjProduto.PrdUNVenda;
        end
        else
        begin
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat         := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE.AsFloat;
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO.AsString   := 'M';
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO.AsCurrency  := vObjProduto.PrdCaixaMaster;
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat * DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO.AsFloat);
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.Value  := TGlobal.GetInstance.Arredondar(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_UNITARIO.AsFloat, 10);
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString           := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.AsString;
        end;
      end
      else
      begin
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat         := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE.AsFloat;
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat       := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE.AsFloat;
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.Value       := TGlobal.GetInstance.Arredondar(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_UNITARIO.AsFloat, 10);
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString           := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.AsString;
      end;

      // PIS
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_CST.AsString := vObjProduto.PrdProdTributo.PrdtPisCstEnt;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_ALIQ.AsCurrency := vObjProduto.PrdProdTributo.PrdtPisAliqEnt;
      // CONFINS
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_CST.AsString := vObjProduto.PrdProdTributo.PrdtConfinsCstEnt;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ.AsCurrency := vObjProduto.PrdProdTributo.PrdtConfinsAliqEnt;
    finally
      FreeAndNil(vObjProduto);
    end;


    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsCurrency  := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_DESC.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsCurrency  := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_ACRES.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_FRETE.AsCurrency     := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_FRETE.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO.AsCurrency    := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_SEGURO.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString              := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CFOP.AsString;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString               := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_NCM.AsString;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CEST.AsString              := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CEST.AsString;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar((TGlobal.GetInstance.Arredondar(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_UNITARIO.AsFloat, 10) * DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE.AsCurrency), 2);
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString      := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ORIGEM.AsString       := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ORIGEM.AsString;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString          := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CST.AsString;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString        := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CSOSN.AsString;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC.AsCurrency         := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_BC.AsCurrency;

    if (Copy(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString, 02, 03) = '20') or (Copy(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString, 02, 03) = '70')  then
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_RED_BC.AsCurrency   := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency - DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_BC.AsCurrency;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR.AsCurrency      := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_VALOR.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsCurrency       := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ALIQ.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC.AsCurrency      := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_BC.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsCurrency   := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_VALOR.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ.AsCurrency    := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_ALIQ.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_ALIQ.AsCurrency  := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CRED_ALIQ.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_VALOR.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CRED_VALOR.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString         := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_CST.AsString;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsCurrency       := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_VALOR.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_ALIQ.AsCurrency        := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_ALIQ.AsCurrency;

    // FCP
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_BC.AsCurrency      := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ICMS_BC.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_ALIQ.AsCurrency    := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ICMS_ALIQ.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_VALOR.AsCurrency   := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ICMS_VALOR.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_BC.AsCurrency        := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_BC.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ.AsCurrency      := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_ALIQ.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR.AsCurrency     := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_VALOR.AsCurrency;

    // ICMMS Retido - Grupo Repasse ---------------------------------------------------------------------------------------------------------------------------------------------

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_SUBSTITUO.AsCurrency      := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_SUBSTITUTO.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC_RET.AsCurrency      := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_RET_BC.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR_RET.AsCurrency   := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_RET_VALOR.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_BC.AsCurrency       := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_RET_BC.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_ALIQ.AsCurrency     := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_RET_ALIQ.AsCurrency;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR.AsCurrency    := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_RET_VALOR.AsCurrency;


    // Total do ITEM = Total Item xml - Desc Item XML + Out Despezas Item XML + Valor ICMS ST item XML
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsCurrency     := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency
                                                                                    - DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_DESC.AsCurrency
                                                                                    + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_ACRES.AsCurrency
                                                                                    + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_FRETE.AsCurrency
                                                                                    + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_SEGURO.AsCurrency
                                                                                    + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_VALOR.AsCurrency
                                                                                    + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_VALOR.AsCurrency
                                                                                    + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_VALOR.AsCurrency);


    // Calcular PIS ((SubTotal + Outras Despezas) * (Aliquota PIS / 100))
    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_ALIQ.AsCurrency = 0) then
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_BC.AsCurrency := 0
    else
    begin
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_BC.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency
                                                                                                         - DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsCurrency
                                                                                                         + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsCurrency
                                                                                                         + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO.AsCurrency
                                                                                                         + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_FRETE.AsCurrency), 2);
    end;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_BC.AsCurrency
                                                                                                         * (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_ALIQ.AsCurrency / 100)), 2);

    // Calcular COFINS ((SubTotal + Outras Despezas) * (Aliquota COFINS / 100))
    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ.AsCurrency = 0) then
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_BC.AsCurrency := 0
    else
    begin
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_BC.AsCurrency :=  TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency
                                                                                                         - DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsCurrency
                                                                                                         + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsCurrency
                                                                                                         + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO.AsCurrency
                                                                                                         + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_FRETE.AsCurrency), 2);
    end;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_BC.AsCurrency
                                                                                                               * (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ.AsCurrency / 100)), 2);


    if not(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency > 0) and
          (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '57')
    then
    begin
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString     := '102';
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString       := '40';
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString        := '03';
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString            := '00000000';
    end;

    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM.Post;

    // Se tipo Produto for igual a VEICULO incluir Dados Veiculo
    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString = 'V') then
    begin
      if not (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEIC.Active) then
        UClassNotaFiscalRecebida.AbrirQueryItemVeic(pParametroAbertura);
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEIC.Insert;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_EMPRESA.AsInteger         := TGlobal.GetInstance.EmpId;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_NOTA_FISCAL.AsInteger     := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_SEQUENCIA.AsInteger       := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_TIPO_OPERACAO.AsString    := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_TIPO_OPERACAO.AsString;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_CHASSI.AsString           := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_CHASSI.AsString;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_CONDICAO_CHASSI.AsString  := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_COND_CHASSI.AsString;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_COR_MONTADORA.AsString    := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_COR_MONTADORA.AsString;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_COR_DESCRICAO.AsString    := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_COR_DESCRICAO.AsString;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_SERIE.AsString            := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_SERIE.AsString;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_TIPO_COMBUSTIVEL.AsString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_TIPO_COMB.AsString;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_NUMERO_MOTOR.AsString     := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_NUMERO_MOTOR.AsString;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_TIPO_PINTURA.AsString     := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_TIPO_PINTURA.AsString;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_CONDICAO_VEICULO.AsString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_CONDICAO.AsString;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_MARCA_MODELO.AsString     := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_MARCA_MODELO.AsString;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_COR_DENATRAN.AsString     := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_COR_DENATRAN.AsString;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_PROD_COR.AsInteger        := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_COR.AsInteger;

      if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_POTENCIA.AsString <> EmptyStr) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_POTENCIA.AsString         := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_POTENCIA.AsString;

      if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_CILINDRADA.AsString <> EmptyStr) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_CILINDRADAS.AsString      := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_CILINDRADA.AsString;

      if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_DIST_ENTRE_EIXOS.AsString <> EmptyStr) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_DIST_ENTRE_EIXOS.AsString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_DIST_ENTRE_EIXOS.AsString;

      if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_CMT.AsString <> EmptyStr) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_CMT.AsCurrency            := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_CMT.AsCurrency;

      if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_ANO_MOD.AsString <> EmptyStr) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_ANO_MODELO.AsInteger      := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_ANO_MOD.AsInteger;

      if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_ANO_FAB.AsString <> EmptyStr) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_ANO_FABRICACAO.AsInteger  := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_ANO_FAB.AsInteger;

      if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_PESO_LIQ.AsString <> EmptyStr) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_PESO_LIQUIDO.AsCurrency   := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_PESO_LIQ.AsCurrency;

      if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_PESO_BRUTO.AsString <> EmptyStr) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_PESO_BRUTO.AsCurrency     := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_PESO_BRUTO.AsCurrency;

      if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_LOTACAO.AsString <> EmptyStr) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_LOTACAO.AsInteger         := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_LOTACAO.AsInteger;

      if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_RESTRICAO.AsString <> EmptyStr) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_RESTRICAO.AsInteger       := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_RESTRICAO.AsInteger;

      if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_TIPO_VEIC.AsString <> EmptyStr) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_TIPO_VEICULO.AsInteger    := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_TIPO_VEIC.AsInteger;

      if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_ESPECIE.AsString <> EmptyStr) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_ESPECIE_VEICULO.AsInteger := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_ESPECIE.AsInteger;

      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEIC.Post;
    end;

    // Atualizar Tabela que Liga os Produtos dos Clientes/Fornecedores com os Produtos do sistema
    UClassProduto.AtualizarTabelaProdXMLImportado(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CNPJ_CPF.AsString,
                                                  DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_PROD.AsString,
                                                  DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger,
                                                  DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida);

    // Atualizar dados do produto (Codigo de barras se não existir)
    if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString <> 'SEM GTIN') then
    begin
      vObjCodBarras := UClassProduto.RetonarProdutoCodBarras(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString);
      try
        if not(vObjCodBarras.PrdcProduto > 0) and (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString <> EmptyStr) then
        begin
          vAberturaProduto.pTransacao := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;
          vAberturaProduto.pInteger01 := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger;
          UClassProduto.IniciarCadastro('A', vAberturaProduto);
          try
            UClassProduto.IncluirCodigoBarras(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString);
          finally
            UClassProduto.FinalizarCadastro('CON', 'A');
          end;

          if (DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Active) then
            DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Commit;

        end;
      finally
        FreeAndNil(vObjCodBarras);
      end;
    end;
    DMNotaFiscalRecebida.fdmtbXML_ITENS.Next;
  end;

end;


procedure ImportarDuplicatasXML();

var

  objPagamento: TPagamento;

begin

  DMNotaFiscalRecebida.fdmtbXML_DUPLICATAS.First;

  while not(DMNotaFiscalRecebida.fdmtbXML_DUPLICATAS.Eof) do

  begin

    objPagamento := TPagamento.Create;

      try
        objPagamento.PagTipo         := 'DP';
        objPagamento.PagStatus       := 'AB';
        objPagamento.PagFornecedor   := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger;
        objPagamento.PagDtEmissao    := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime;
        objPagamento.PagDtVencimento := DMNotaFiscalRecebida.fdmtbXML_DUPLICATASXML_VENCIMENTO.AsDateTime;
        objPagamento.PagDtLancamento := getNow();
        objPagamento.PagDocumento    := DMNotaFiscalRecebida.fdmtbXML_DUPLICATASXML_DUP.AsString;
        objPagamento.PagParcela      := DMNotaFiscalRecebida.fdmtbXML_DUPLICATAS.RecNo;
        objPagamento.PagNrParcela    := DMNotaFiscalRecebida.fdmtbXML_DUPLICATAS.RecordCount;
        objPagamento.PagValor        := DMNotaFiscalRecebida.fdmtbXML_DUPLICATASXML_VALOR.AsCurrency;
        objPagamento.PagAberto       := 'S';
        objPagamento.PagSistema      := 'S';
        objPagamento.PagUsuario      := TGlobal.GetInstance.UsuId;
        objPagamento.PagOrigem       := 'NF.REC';
        objPagamento.PagIdOrigem     := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
        objPagamento.PagObservacao   := 'INCLUSÃO DO PAGAMENTO PELA IMP. DO XML NOTA FISCAL NÙMERO:' + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString;

        if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_DEBITO.AsInteger > 0) then
        begin
          objPagamento.PagContaDebito := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_DEBITO.AsInteger;
          objPagamento.PagPlanoContas := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_DEBITO.AsInteger;
        end;
        if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_CREDITO.AsInteger > 0) then
        begin
          objPagamento.PagContaDebito := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CONTA_CREDITO.AsInteger;
        end
        else
        if (TGlobal.GetInstance.EmpcPagPlanoContas > 0) then
          objPagamento.PagPlanoContas := TGlobal.GetInstance.EmpcPagPlanoContas;

        UClassPagamento.IncluirPagamento(objPagamento, DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida);

      finally
        FreeAndNil(objPagamento);
      end;
    DMNotaFiscalRecebida.fdmtbXML_DUPLICATAS.Next;

  end;

end;

procedure LimparDadosXML;
begin

  // Limpar Notas Fiscais
  DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Clear;
  // Limpar CTes
  DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Clear;
  // Limpar Cabeçalho
  DMNotaFiscalRecebida.fdmtbXML_CABECALHO.Open;
  DMNotaFiscalRecebida.fdmtbXML_CABECALHO.EmptyDataSet;
  // Limpar Emitente
  DMNotaFiscalRecebida.fdmtbXML_EMITENTE.Open;
  DMNotaFiscalRecebida.fdmtbXML_EMITENTE.EmptyDataSet;
  // Limpar Destnatário
  DMNotaFiscalRecebida.fdmtbXML_DESTINATARIO.Open;
  DMNotaFiscalRecebida.fdmtbXML_DESTINATARIO.EmptyDataSet;
  // Limpar Destnatário
  DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIO.Open;
  DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIO.EmptyDataSet;
  // Limpar Recebedor
  DMNotaFiscalRecebida.fdmtbCTE_RECEBEDOR.Open;
  DMNotaFiscalRecebida.fdmtbCTE_RECEBEDOR.EmptyDataSet;
  // Limpar Expedidor
  DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOR.Open;
  DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOR.EmptyDataSet;
  // Limpar Remetente
  DMNotaFiscalRecebida.fdmtbCTE_REMETENTE.Open;
  DMNotaFiscalRecebida.fdmtbCTE_REMETENTE.EmptyDataSet;
  // Limpar Itens
  DMNotaFiscalRecebida.fdmtbXML_ITENS.Open;
  DMNotaFiscalRecebida.fdmtbXML_ITENS.EmptyDataSet;
  // Limpar Itens
  DMNotaFiscalRecebida.fdmtbXML_DUPLICATAS.Open;
  DMNotaFiscalRecebida.fdmtbXML_DUPLICATAS.EmptyDataSet;
end;


procedure CarregarDadosProduto();

var

  vProduto: TProduto;
begin
  DMNotaFiscalRecebida.fdmtbXML_ITENS.Edit;
  DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_DESCRICAO.Clear;
  if not(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger > 0) then
    Exit;
  vProduto := UClassProduto.RetornarDadosProduto(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger);
  try
    if (vProduto.PrdID = 0) then
    begin
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.Clear;
      raise Exception.Create('Produto informado não cadastrado');
    end;
    if (vProduto.PrdStatus = 'I') then
    begin
      raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
    end;
    if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger > 0) then
    begin
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_DESCRICAO.AsString := vProduto.PrdDescricao;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_BARRAS.AsString := vProduto.PrdCodBarras;

      if (DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_MODELO.AsString <> '57') then
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CFOP.AsString := UClassCFOP.RetornarEntradaCFOP(vProduto.PrdProdTributo.PrdtTipoProduto,
                                                                                                DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CFOP_NF.AsString);

      if ((TGlobal.GetInstance.EmpCrt = 1) or (TGlobal.GetInstance.EmpCrt = 4)) then
      begin
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CSOSN.AsString := vProduto.PrdProdTributo.PrdtIcmsCsosn;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CST.Clear;
      end
      else
      begin
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CST.AsString := vProduto.PrdProdTributo.PrdtIcmsCst;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CSOSN.Clear;
      end;
    end;
  finally
    FreeAndNil(vProduto);
  end;

end;


procedure CarregarDadosProdutoXML();

var

  vProduto: TProduto;
begin
  DMNotaFiscalRecebida.fdmtbXML_ITENS.Edit;
  DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_DESCRICAO.Clear;
  if not(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger > 0) then
    Exit;
  vProduto := UClassProduto.RetornarDadosProduto(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger);
  try
    if (vProduto.PrdID = 0) then
    begin
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.Clear;
      MessageDlg('Produto informado não cadastrado', mtWarning, [mbOK], 0);
    end;
    if (vProduto.PrdStatus = 'I') then
    begin
      MessageDlg('O Produto ' + sLineBreak +
                 IntToStr(vProduto.PrdID) + ' - ' + vProduto.PrdDescricao + sLineBreak +
                 ' está INATIVO no cadastro.', mtWarning, [mbOK], 0);
       DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.Clear;
    end;
    if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger > 0) then
    begin
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_DESCRICAO.AsString := vProduto.PrdDescricao;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_BARRAS.AsString := vProduto.PrdCodBarras;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TRIB_TIPO_PROD.AsString := vProduto.PrdProdTributo.PrdtTipoProduto;

      if (DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_MODELO.AsString <> '57') then
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CFOP.AsString := UClassCFOP.RetornarEntradaCFOP(vProduto.PrdProdTributo.PrdtTipoProduto,
                                                                                                DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CFOP_NF.AsString);

      if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_NCM.AsString <> vProduto.PrdNCM) then
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PINTAR_NCM.AsString := 'S';

      if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CEST.AsString <> vProduto.PrdProdTributo.PrdtCest) then
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PINTAR_CEST.AsString := 'S';

    end;
  finally
    FreeAndNil(vProduto);
  end;

end;


procedure ListarXmlsImportacao();

var
  SR: TSearchRec;
  I: integer;
  vCaminho: string;
begin
  vCaminho := TGlobal.GetInstance.EmpnCaminhoXMLRecebido + '\' + TGlobal.GetInstance.EmpFantasia;
  DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Clear;
  DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Clear;
  I := FindFirst(vCaminho + '\*.XML', faAnyFile, SR);
  while I = 0 do
  begin
    if (DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.LoadFromFile(vCaminho + '\' + sr.Name)) then
    begin
      if (DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Count > 0) then
      begin

        DMNotaFiscalRecebida.fdmtbLISTAR_XMLS.Insert;
        with (DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Items[0].NFe) do
        begin
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSXML_CAMINHO_XML.AsString   := vCaminho + '\' +sr.Name;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSXML_MODELO.AsInteger       := Ide.modelo;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSXML_SERIE.AsInteger        := Ide.serie;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSXML_NUMERO.AsInteger       := Ide.nNF;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSXML_CHAVE_ACESSO.AsString  := procNFe.chNFe;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSXML_DT_SAIDA.AsDateTime    := Ide.dSaiEnt;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSXML_DT_EMISSAO.AsDateTime  := Ide.dEmi;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSEMI_NOME.AsString          := Emit.xNome;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSEMI_CIDADE.AsString        := Emit.EnderEmit.xMun;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSEMI_UF.AsString            := Emit.EnderEmit.UF;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSEMI_CNPJ_CPF.Asstring      := Emit.CNPJCPF;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSXML_VALOR_TOTAL.AsCurrency := Total.ICMSTot.vNF;
        end;
        DMNotaFiscalRecebida.fdmtbLISTAR_XMLS.Post;
      end;

    end
    else
    begin
      DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.LoadFromFile(vCaminho + '\' + sr.Name);
      if (DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Count > 0) then
      begin
        DMNotaFiscalRecebida.fdmtbLISTAR_XMLS.Insert;
        with (DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Items[0].CTe) do
        begin
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSXML_CAMINHO_XML.AsString   := vCaminho + '\' +sr.Name;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSXML_MODELO.AsInteger       := Ide.modelo;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSXML_SERIE.AsInteger        := Ide.serie;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSXML_NUMERO.AsInteger       := Ide.nCT;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSXML_CHAVE_ACESSO.AsString  := procCTe.chCTe;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSXML_DT_SAIDA.AsDateTime    := Ide.dhCont;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSXML_DT_EMISSAO.AsDateTime  := Ide.dhEmi;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSEMI_NOME.AsString          := Emit.xNome;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSEMI_CIDADE.AsString        := Emit.EnderEmit.xMun;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSEMI_UF.AsString            := Emit.EnderEmit.UF;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSEMI_CNPJ_CPF.Asstring      := Emit.CNPJ;
          DMNotaFiscalRecebida.fdmtbLISTAR_XMLSXML_VALOR_TOTAL.AsCurrency := vPrest.vTPrest;
        end;
        DMNotaFiscalRecebida.fdmtbLISTAR_XMLS.Post;
      end
    end;
    DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Clear;
    DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Clear;
    I := FindNext(SR);
  end;
end;


procedure MoverXmlImportado(pCaminhoArquivo: string);

var

  vCaminhoImportados: string;

begin
  vCaminhoImportados := ExtractFileDir(pCaminhoArquivo);
  //se o diretório não existe crio
  if not(DirectoryExists(vCaminhoImportados + '\Importados')) then
    CreateDir(vCaminhoImportados+ '\Importados');
  //movo o arquivo original para a pasta de retorno lidos
  MoveFile(PChar(pCaminhoArquivo),PChar(vCaminhoImportados + '\Importados\' + ExtractFileName(pCaminhoArquivo)));
  //se depois de mover o arquivo ainda continuar na pasta de origem e o mesmo existir na pasta de retorno lidos deleto da pasta de origem
  if (FileExists(PChar(pCaminhoArquivo)) And FileExists(PChar(vCaminhoImportados + '\Importados\' + ExtractFileName(pCaminhoArquivo)))) then
    deletefile(PChar(pCaminhoArquivo));
end;


procedure AbrirQueryListaCusto(pNotaFiscal: integer);

begin

  DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Close;
  DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.ParamByName('prdc_origem').AsString := 'NOTA';
  DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.ParamByName('prdc_origem_id').AsInteger := pNotaFiscal;
  DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Open();
end;


procedure FecharQueryListaCusto();
begin
  DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Close;
end;


procedure AbrirQueryCusto(pAbertura: TParametro);
begin
  DMNotaFiscalRecebida.fdqryTB_PRODUTO_CUSTO.Close;
  DMNotaFiscalRecebida.fdqryTB_PRODUTO_CUSTO.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalRecebida.fdqryTB_PRODUTO_CUSTO.ParamByName('prdc_produto').AsInteger := pAbertura.pInteger01;
  DMNotaFiscalRecebida.fdqryTB_PRODUTO_CUSTO.ParamByName('prdc_sequencia').AsInteger := pAbertura.pInteger02;
  DMNotaFiscalRecebida.fdqryTB_PRODUTO_CUSTO.Open();
end;


// Lançar Custo

procedure IncluirCustoProdutos();
var
  objProdutCusto: TProdutoCusto;
begin

  UClassNotaFiscalRecebida.ExcluirCustoProduto(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);

  // Percorre Itens para lançar movimentação
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh;
  DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.DisableControls;
  try
    DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.First;
    while not(DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.Eof) do
    begin
      // Incluir Produto Custo
      objProdutCusto := TProdutoCusto.Create;
      try
        if (DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsCurrency > 0) then
        begin
          objProdutCusto.PrdcProduto          := DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger;
          objProdutCusto.PrdcDtMovimento      := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime;
          objProdutCusto.PrdcFornecedor       := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger;
          objProdutCusto.PrdcPrecoCusto       := DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMPRD_PRECO_CUSTO.AsCurrency;
          objProdutCusto.PrdcCustoAdicional   := 0;
          objProdutCusto.PrdcPrecoNota        := TGlobal.GetInstance.Arredondar(DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsCurrency / DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsCurrency, 4);
          objProdutCusto.PrdcLucro            := DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMPRD_LUCRO.AsCurrency;
          objProdutCusto.PrdcLucroNovo        := DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMPRD_LUCRO.AsCurrency;
          objProdutCusto.PrdcPrecoVenda       := DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMPRD_PRECO_VENDA.AsCurrency;
          objProdutCusto.PrdcOrigem           := 'NOTA';
          objProdutCusto.PrdcOrigemID         := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
          objProdutCusto.PrdcOrigemItem       := DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger;
          // Valores novos
          objProdutCusto.PrdcAlterarVenda     := 'N';
          objProdutCusto.PrdcSelecionado      := 'N';
          objProdutCusto.PrdcGondola          := 'N';
          objProdutCusto.PrdcPrecoVendaNovo   := DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMPRD_PRECO_VENDA.AsCurrency;
          objProdutCusto.PrdcPrecoCustoNovo   := TGlobal.GetInstance.Arredondar(DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsCurrency /
                                                                                DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsCurrency, 4);;

          objProdutCusto.PrdcPrecoCustoLiq    := DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsCurrency;
          objProdutCusto.PrdcPrecoVendaSug    := objProdutCusto.PrdcPrecoCustoNovo + (objProdutCusto.PrdcPrecoCustoNovo * objProdutCusto.PrdcLucroNovo /100);

          // Incluir Movimentação para o Recebimento
          UClassProduto.IncluirProdutoCusto(objProdutCusto, DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida);
        end;
      finally
        FreeAndNil(objProdutCusto);
      end;

      DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.Next;
    end;
  finally
    DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.EnableControls;
  end;
end;

procedure ExcluirCustoProduto(pNotaFiscal: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_PRODUTO_CUSTO                              ');

    Query.SQL.Add(' where (PRDC_EMPRESA = :PRDC_EMPRESA) and                  ');
    Query.SQL.Add('       (PRDC_ORIGEM = :PRDC_ORIGEM) and                    ');
    Query.SQL.Add('       (PRDC_ORIGEM_ID = :PRDC_ORIGEM_ID)                  ');

    Query.ParamByName('PRDC_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('PRDC_ORIGEM').AsString     := 'NOTA';
    Query.ParamByName('PRDC_ORIGEM_ID').AsInteger := pNotaFiscal;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;


procedure IniciarProdutoCusto(Acao: string; pAbertura: TParametro);

begin

  vAcaoManutencao := Acao;
  // 1 - Abrir o dataset
  UClassNotaFiscalRecebida.AbrirQueryCusto(pAbertura);
  if (Acao = 'A') then
    DMNotaFiscalRecebida.fdqryTB_PRODUTO_CUSTO.Edit;
end;


procedure FinalizarCadastroCusto(Botao, Acao: string);
var
  mensagem: string;
  vNotaID, vNotaItem: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'V') or (Acao = 'A') then
    begin
      // Gravar Nota Item
      if (DMNotaFiscalRecebida.fdqryTB_PRODUTO_CUSTO.State in [dsEdit, dsInsert]) then
       DMNotaFiscalRecebida.fdqryTB_PRODUTO_CUSTO.Post;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMNotaFiscalRecebida.fdqryTB_PRODUTO_CUSTO.State in [dsEdit, dsInsert]) then
      DMNotaFiscalRecebida.fdqryTB_PRODUTO_CUSTO.Cancel;
  end;
  DMNotaFiscalRecebida.fdqryTB_PRODUTO_CUSTO.Close;
end;


procedure CalcularPrecoVendaProduto();

var

  vCustoTotal: Currency;

begin

  // Custo total = Custo  Custo Adicional

  vCustoTotal := DMNotaFiscalRecebida.fdqryTB_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO.AsCurrency + DMNotaFiscalRecebida.fdqryTB_PRODUTO_CUSTOPRDC_CUSTO_ADICIONAL.AsCurrency;

  // Preço de venda = Custo total + Lucro(%)
  DMNotaFiscalRecebida.fdqryTB_PRODUTO_CUSTOPRDC_PRECO_VENDA_SUG.AsCurrency := vCustoTotal + (vCustoTotal * DMNotaFiscalRecebida.fdqryTB_PRODUTO_CUSTOPRDC_LUCRO_NOVO.AsCurrency / 100);
end;


procedure CalcularLucroProduto();

var

  vCustoTotal: Currency;

begin

  // Custo total = Custo  Custo Adicional

  vCustoTotal := DMNotaFiscalRecebida.fdqryTB_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO.AsCurrency + DMNotaFiscalRecebida.fdqryTB_PRODUTO_CUSTOPRDC_CUSTO_ADICIONAL.AsCurrency;

  // Preço de venda = Custo total + Lucro(%)
  DMNotaFiscalRecebida.fdqryTB_PRODUTO_CUSTOPRDC_LUCRO_NOVO.AsCurrency := ((DMNotaFiscalRecebida.fdqryTB_PRODUTO_CUSTOPRDC_PRECO_VENDA_SUG.AsCurrency
                                                                     - vCustoTotal) / vCustoTotal * 100);
end;


procedure CalcularCustoAdicional(pValor: Currency);

var
  vPorcentagem: Currency; // guarda desconto em porcentagem para aplicar nos itens
  vValorDiferencaCusto: Currency; //Vai receber a diferença entre o desconto solicitado e o que o sistema calculou
  QueryCalcular: TFDQuery;
begin
  // Encontrar porcentagem equivalente ao valor de desconto informado
  // pValor       esta para  PorcentagemDescnonto  assim como
  // TotalPedido  esta para  100%
  vPorcentagem := ((pValor * 100) / (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency));

  // Calcular Itens
  QueryCalcular := TFDQuery.Create(nil);
  try
    QueryCalcular.Connection := DMBase.fdconBase;
    QueryCalcular.Transaction := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;
    // Exclui todos os itens
    QueryCalcular.Close;
    QueryCalcular.SQL.Clear;

    QueryCalcular.SQL.Add(' update tb_produto_custo set                                                                                                                                                                                   ');
    QueryCalcular.SQL.Add('   tb_produto_custo.prdc_preco_custo_novo = (tb_produto_custo.prdc_preco_nota + (tb_produto_custo.prdc_preco_nota * :Perc)),                                                                                   ');
    QueryCalcular.SQL.Add('   tb_produto_custo.prdc_preco_venda_sug = ((tb_produto_custo.prdc_preco_nota + (tb_produto_custo.prdc_preco_nota * :Perc) + tb_produto_custo.prdc_custo_adicional) +                                          ');
    QueryCalcular.SQL.Add('                                           ((tb_produto_custo.prdc_preco_nota + (tb_produto_custo.prdc_preco_nota * :Perc) + tb_produto_custo.prdc_custo_adicional) * tb_produto_custo.prdc_lucro_novo / 100)) ');
    QueryCalcular.SQL.Add(' where (PRDC_EMPRESA = :PRDC_EMPRESA) and                                                                                                                                                                      ');
    QueryCalcular.SQL.Add('       (PRDC_ORIGEM = :PRDC_ORIGEM) and                                                                                                                                                                        ');
    QueryCalcular.SQL.Add('       (PRDC_ORIGEM_ID = :PRDC_ORIGEM_ID)                                                                                                                                                                      ');


    QueryCalcular.ParamByName('Perc').AsCurrency           := (vPorcentagem / 100);
    QueryCalcular.ParamByName('PRDC_EMPRESA').AsInteger      := TGlobal.GetInstance.EmpId;
    QueryCalcular.ParamByName('PRDC_ORIGEM').AsString := 'NOTA';
    QueryCalcular.ParamByName('PRDC_ORIGEM_ID').AsInteger := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    QueryCalcular.ExecSQL;
    QueryCalcular.Close;
  finally
    FreeAndNil(QueryCalcular);
  end;

  // Calcular Total Pedido
  DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Refresh;
  UClassNotaFiscalRecebida.CalcularValorNotaFiscal('A');

  vValorDiferencaCusto := 0;
  // Diferenca é Desconto Desejável do Desconto total que foi calculado pelo sistema
  vValorDiferencaCusto := (pValor - DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALFC_CUSTO_ADICIONAL.AsCurrency);

  // Se a diferença for maior que zero soma no desconto do maior item
  if (vValorDiferencaCusto <> 0) then
  begin
    DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Refresh;
    // Custo
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_CUSTO_ADICIONAL.AsCurrency := pValor;
    UClassNotaFiscalRecebida.CalcularValorNotaFiscal('A');

  end;
end;


procedure MarcarDesmarcarCustos(pSelecionar: string);

var

  vRegistro: TBookmark;
begin
  DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.DisableControls;
  vRegistro := DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Bookmark;
  try
    DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.First;
    while not(DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Eof) do
    begin
      DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Edit;
      if not(DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRD_LIGACAO.AsInteger > 0)then
        DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRDC_SELECIONADO.AsString := pSelecionar;
      DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Post;
      DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Next;
    end;
  finally
    if (vRegistro <> nil) and (DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.RecordCount > 0) then
    begin
      DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.GotoBookmark(vRegistro);
      DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.FreeBookmark(vRegistro);
    end;
    DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.EnableControls;
  end;

end;


procedure MarcarDesmarcarGondola(pSelecionar: string);

var

  vRegistro: TBookmark;
begin
  DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.DisableControls;
  vRegistro := DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Bookmark;
  try
    DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.First;
    while not(DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Eof) do
    begin
      DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Edit;
      if not(DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRD_LIGACAO.AsInteger > 0)then
        DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRDC_GONDOLA.AsString := pSelecionar;
      DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Post;
      DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Next;
    end;
  finally
    if (vRegistro <> nil) and (DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.RecordCount > 0) then
    begin
      DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.GotoBookmark(vRegistro);
      DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.FreeBookmark(vRegistro);
    end;
    DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.EnableControls;
  end;

end;


procedure DesmarcarGondola();

var

  Query: TFDQuery;

begin

  Query := TFDQuery.Create(nil);

  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;
  try
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_PRODUTO_CUSTO set                  ');
    Query.SQL.Add('     PRDC_GONDOLA = ''N''                    ');
    Query.SQL.Add(' where (PRDC_EMPRESA = :PRDC_EMPRESA) and  ');
    Query.SQL.Add('       (PRDC_ORIGEM = ''NOTA'') and          ');
    Query.SQL.Add('       (PRDC_ORIGEM_ID = :PRDC_ORIGEM_ID)  ');

    Query.ParamByName('PRDC_EMPRESA').AsInteger          := TGlobal.GetInstance.EmpId;
    Query.ParamByName('PRDC_ORIGEM_ID').AsInteger        := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;


procedure AtualizarCustoProdutos(pMultiplicador: Currency = 0);

var

  objProdutCusto: TProdutoCusto;

begin

  // Percorre Itens para lançar movimentação
  DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.RecordCount;

  DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.FetchAll;
  DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.First;
  DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.DisableControls;
  try
    while not(DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Eof) do
    begin
      // Incluir Produto Custo
      objProdutCusto := TProdutoCusto.Create;
      try
        objProdutCusto.PrdcProduto          := DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRDC_PRODUTO.AsInteger;
        objProdutCusto.PrdcCustoAdicional   := DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_ADICIONAL.AsCurrency;

        if (pMultiplicador > 0) then
        begin
          objProdutCusto.PrdcPrecoCustoNovo   := (DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO.AsCurrency * pMultiplicador);
          objProdutCusto.PrdcPrecoCustoLiq    := (DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_LIQ.AsCurrency * pMultiplicador);
        end
        else
        begin
          objProdutCusto.PrdcPrecoCustoNovo   := DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO.AsCurrency;
          objProdutCusto.PrdcPrecoCustoLiq    := DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_LIQ.AsCurrency;
        end;

        DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Edit;
        DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO.AsCurrency := DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRD_PRECO_VENDA.AsCurrency;
        DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Post;

        // Se Produto Custo permite alterar PRECO DE VENDA NOVO = PRECO DE VENDA SUGERIDO
        if (DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRDC_SELECIONADO.AsString = 'S') then
        begin
          DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Edit;
          DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRDC_ALTERAR_PRECO.AsString := 'S';
          DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO.AsCurrency := DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_SUG.AsCurrency;
          DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Post;

          objProdutCusto.PrdcPrecoVendaNovo   := DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO.AsCurrency;
          objProdutCusto.PrdcLucroNovo        := DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRDC_LUCRO_NOVO.AsCurrency;
        end
        else
        begin
          objProdutCusto.PrdcPrecoVendaNovo   := DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRD_PRECO_VENDA.AsCurrency;
          objProdutCusto.PrdcLucroNovo        := ((objProdutCusto.PrdcPrecoVendaNovo
                                                   - (objProdutCusto.PrdcPrecoCustoNovo + objProdutCusto.PrdcCustoAdicional))
                                                   / (objProdutCusto.PrdcPrecoCustoNovo + objProdutCusto.PrdcCustoAdicional) * 100);
          if (objProdutCusto.PrdcLucroNovo < 0) then
            objProdutCusto.PrdcLucroNovo := 0;
        end;

        UClassProduto.AtualizarCustoVenda(objProdutCusto,
                                          DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida,
                                          DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRD_LIGACAO.AsInteger,
                                          DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRDC_SELECIONADO.AsString);

      finally
        FreeAndNil(objProdutCusto);
      end;
      DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Next;
    end;
  finally
    DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.EnableControls;
    if (DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Active) then
      DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.CommitRetaining;
  end;

end;


procedure EnviarProdutosGondola(pEnviarQtdeComprada: Boolean = False);

var

  objProdutCusto: TProdutoCusto;

begin

  // Percorre Itens para lançar movimentação
  DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.RecordCount;

  DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.FetchAll;
  DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.First;
  DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.DisableControls;
  try
    while not(DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Eof) do
    begin
      // Mandar Produto para a gondola
      if (DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRDC_GONDOLA.AsString = 'S') then
      begin
        if (pEnviarQtdeComprada = True) then
        begin
          UClassProduto.EnviarProdutoGondola(DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRDC_PRODUTO.AsInteger,
                                             DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTONFI_QTDE_ESTOQUE.AsInteger);
        end
        else
          UClassProduto.EnviarProdutoGondola(DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTOPRDC_PRODUTO.AsInteger, 1);
      end;
      DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.Next;
    end;
  finally
    DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.EnableControls;
    if (DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Active) then
      DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.CommitRetaining;
  end;

end;


procedure FiltrarListaXMLs(pValor: string);

begin

  DMNotaFiscalRecebida.fdmtbLISTAR_XMLS.Filtered := False;
  if pValor <> EmptyStr then
  begin
    DMNotaFiscalRecebida.fdmtbLISTAR_XMLS.Filter :=  ' EMI_NOME like ' + QuotedStr(Trim('%'+ pValor + '%')) +
                                                     ' or XML_CHAVE_ACESSO like ' + QuotedStr(Trim('%'+ pValor + '%')) +
                                                     ' or EMI_CIDADE like ' + QuotedStr(Trim('%'+ pValor + '%')) +
                                                     ' or XML_NUMERO = ' + QuotedStr(Trim(pValor)) +
                                                     ' or EMI_CNPJ_CPF like ' + QuotedStr(Trim('%'+ pValor + '%'));
    if ((TGlobal.GetInstance.IsNumerico(pValor)) and (Length(pValor) < 15)) then
      DMNotaFiscalRecebida.fdmtbLISTAR_XMLS.Filter := DMNotaFiscalRecebida.fdmtbLISTAR_XMLS.Filter +
                                                     ' or XML_VALOR_TOTAL = ' + QuotedStr(Trim(pValor));
    DMNotaFiscalRecebida.fdmtbLISTAR_XMLS.Filtered := True;
  end;
end;


procedure IncluirPedidoCompra(pCodFor: Integer = 0);

var

  Query: TFDQuery;

begin

  Query := TFDQuery.Create(nil);

  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;
  try
    Query.SQL.Clear;
    Query.SQL.Add(' update or insert into tb_pedido_compra (pdc_empresa, pdc_id, pdc_dt_emissao, pdc_dt_lancamento,     ');
    Query.SQL.Add('                                         pdc_status, pdc_fornecedor, pdc_usuario, pdc_numero_nota,   ');
    Query.SQL.Add('                                         pdc_valor_total, pdc_dt_recebimento, pdc_valor_desconto,    ');
    Query.SQL.Add('                                         pdc_valor_frete, pdc_valor_despesas, pdc_valor_ipi)         ');
    Query.SQL.Add(' values (:pdc_empresa, :pdc_id, :pdc_dt_emissao, :pdc_dt_lancamento,                                 ');
    Query.SQL.Add('         :pdc_status, :pdc_fornecedor, :pdc_usuario, :pdc_numero_nota,                               ');
    Query.SQL.Add('         :pdc_valor_total, :pdc_dt_recebimento, :pdc_valor_desconto,                                 ');
    Query.SQL.Add('         :pdc_valor_frete, :pdc_valor_despesas, :pdc_valor_ipi)                                      ');
    Query.SQL.Add(' matching (pdc_empresa, pdc_id)                                                                      ');

    Query.ParamByName('pdc_empresa').AsInteger          := TGlobal.GetInstance.EmpId;
    vPedidoCompra                                       := TGlobal.GetInstance.proximoID('TB_PEDIDO_COMPRA');
    Query.ParamByName('pdc_id').AsInteger               := vPedidoCompra;
    Query.ParamByName('pdc_dt_emissao').AsDate          := getNow;
    Query.ParamByName('pdc_dt_lancamento').AsDate       := getNow;
    Query.ParamByName('pdc_dt_recebimento').AsDate      := getNow;
    Query.ParamByName('pdc_status').AsString            := 'A';

    if (pCodFor = 0) then
      Query.ParamByName('pdc_fornecedor').AsInteger := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger
    else
      Query.ParamByName('pdc_fornecedor').AsInteger := pCodFor;

    Query.ParamByName('pdc_usuario').AsInteger          := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_USUARIO.AsInteger;
    Query.ParamByName('pdc_valor_total').AsCurrency     := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency;
    Query.ParamByName('pdc_valor_desconto').AsCurrency  := 0; //DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_DESCONTO.AsCurrency;
    Query.ParamByName('pdc_valor_frete').AsCurrency     := 0; //DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_FRETE.AsCurrency;
    Query.ParamByName('pdc_valor_despesas').AsCurrency  := 0; //DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_DESPESAS.AsCurrency;
    Query.ParamByName('pdc_valor_ipi').AsCurrency       := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_IPI.AsCurrency;
    Query.ParamByName('pdc_numero_nota').AsInteger      := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger;
    Query.ExecSQL;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_PEDIDO_COMPRA.AsInteger := vPedidoCompra;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.Post;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.Edit;

    if (DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Active) then
      DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.CommitRetaining;
    //Incluindo os itens
    UClassNotaFiscalRecebida.IncluirPedidoCompraItem;
  finally
    FreeAndNil(Query);
  end;
end;


procedure IncluirPedidoCompraItem();

var

  Query: TFDQuery;

  vObjProduto: TProduto;

begin

  if (DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.RecordCount > 0) then

  begin

    DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.First;

    while not (DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.Eof) do
    begin
      Query := TFDQuery.Create(nil);

      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;
      try
        Query.SQL.Clear;
        Query.SQL.Add(' update or insert into TB_PEDIDO_COMPRA_ITEM (PDCI_EMPRESA,                         ');
        Query.SQL.Add('                                              PDCI_PEDIDO_COMPRA,                   ');
        Query.SQL.Add('                                              PDCI_SEQUENCIA,                       ');
        Query.SQL.Add('                                              PDCI_PRODUTO,                         ');
        Query.SQL.Add('                                              PDCI_DESCRICAO,                       ');
        Query.SQL.Add('                                              PDCI_QUANTIDADE,                      ');
        Query.SQL.Add('                                              PDCI_VALOR_UNITARIO,                  ');
        Query.SQL.Add('                                              PDCI_VALOR_TOTAL,                     ');
        Query.SQL.Add('                                              PDCI_VALOR_UNIT_RECEBIDO,             ');
        Query.SQL.Add('                                              PDCI_VALOR_TOTAL_RECEBIDO,            ');
        Query.SQL.Add('                                              PDCI_UNIDADE,                         ');
        Query.SQL.Add('                                              PDCI_CATALOGO,                        ');
        Query.SQL.Add('                                              PDCI_QTDE_RECEBIDA,                   ');
        Query.SQL.Add('                                              PDCI_STATUS,                          ');
        Query.SQL.Add('                                              PDCI_GRADE,                           ');
        Query.SQL.Add('                                              PDCI_REFERENCIA,                      ');
        Query.SQL.Add('                                              PDCI_FATOR_CONVERSAO,                 ');
        Query.SQL.Add('                                              PDCI_QTDE_CONVERSAO,                  ');
        Query.SQL.Add('                                              PDCI_QTDE_ESTOQUE,                    ');
        Query.SQL.Add('                                              PDCI_TIPO_PRODUTO,                    ');
        Query.SQL.Add('                                              PDCI_CAIXA_MASTER,                    ');
        Query.SQL.Add('                                              PDCI_VALOR_IPI)                       ');
        Query.SQL.Add('                                     values (:PDCI_EMPRESA,                         ');
        Query.SQL.Add('                                             :PDCI_PEDIDO_COMPRA,                   ');
        Query.SQL.Add('                                             :PDCI_SEQUENCIA,                       ');
        Query.SQL.Add('                                             :PDCI_PRODUTO,                         ');
        Query.SQL.Add('                                             :PDCI_DESCRICAO,                       ');
        Query.SQL.Add('                                             :PDCI_QUANTIDADE,                      ');
        Query.SQL.Add('                                             :PDCI_VALOR_UNITARIO,                  ');
        Query.SQL.Add('                                             :PDCI_VALOR_TOTAL,                     ');
        Query.SQL.Add('                                             :PDCI_VALOR_UNIT_RECEBIDO,             ');
        Query.SQL.Add('                                             :PDCI_VALOR_TOTAL_RECEBIDO,            ');
        Query.SQL.Add('                                             :PDCI_UNIDADE,                         ');
        Query.SQL.Add('                                             :PDCI_CATALOGO,                        ');
        Query.SQL.Add('                                             :PDCI_QTDE_RECEBIDA,                   ');
        Query.SQL.Add('                                             :PDCI_STATUS,                          ');
        Query.SQL.Add('                                             :PDCI_GRADE,                           ');
        Query.SQL.Add('                                             :PDCI_REFERENCIA,                      ');
        Query.SQL.Add('                                             :PDCI_FATOR_CONVERSAO,                 ');
        Query.SQL.Add('                                             :PDCI_QTDE_CONVERSAO,                  ');
        Query.SQL.Add('                                             :PDCI_QTDE_ESTOQUE,                    ');
        Query.SQL.Add('                                             :PDCI_TIPO_PRODUTO,                    ');
        Query.SQL.Add('                                             :PDCI_CAIXA_MASTER,                    ');
        Query.SQL.Add('                                             :PDCI_VALOR_IPI)                       ');
        Query.SQL.Add('                       matching (PDCI_EMPRESA, PDCI_PEDIDO_COMPRA, PDCI_SEQUENCIA)  ');

        vObjProduto := UClassProduto.RetornarDadosProduto(DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger);
        Query.ParamByName('pdci_empresa').AsInteger               := TGlobal.GetInstance.EmpId;
        Query.ParamByName('pdci_pedido_compra').AsInteger         := vPedidoCompra;
        Query.ParamByName('pdci_sequencia').AsInteger             := DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger;
        Query.ParamByName('pdci_produto').AsInteger               := DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger;
        Query.ParamByName('pdci_descricao').AsString              := DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_DESCRICAO.AsString;
        Query.ParamByName('pdci_quantidade').AsCurrency           := DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsCurrency;
        Query.ParamByName('pdci_valor_unitario').AsCurrency       := ((DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsCurrency - DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsCurrency) / DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsCurrency);
        Query.ParamByName('pdci_valor_total').AsCurrency          := DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsCurrency;
        Query.ParamByName('pdci_valor_unit_recebido').AsCurrency  := ((DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsCurrency - DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsCurrency) / DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsCurrency);
        Query.ParamByName('pdci_valor_total_recebido').AsCurrency := DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsCurrency;
        Query.ParamByName('pdci_unidade').AsString                := DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString;
        Query.ParamByName('pdci_qtde_recebida').AsCurrency        := DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsCurrency;
        Query.ParamByName('pdci_status').AsString                 := 'R';
        Query.ParamByName('pdci_qtde_estoque').AsCurrency         := DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsCurrency;
        Query.ParamByName('pdci_tipo_produto').AsString           := DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString;
        Query.ParamByName('pdci_caixa_master').AsCurrency         := TGlobal.GetInstance.Arredondar(DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsCurrency / DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsCurrency, 4);
        Query.ParamByName('pdci_valor_ipi').AsCurrency            := DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_VALOR.AsCurrency;
        Query.ParamByName('pdci_fator_conversao').AsString        := DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO.AsString;
        Query.ParamByName('pdci_qtde_conversao').AsCurrency       := DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO.AsCurrency;
        Query.ExecSQL;

        if (DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Active) then
          DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.CommitRetaining;

      finally
        FreeAndNil(Query);
        FreeAndNil(vObjProduto);
      end;
      DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.Next;
    end;
  end;
end;


function VerificaSeExistePedidoCompra(pPedido: integer): Boolean;

var

  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                 ');
    Query.SQL.Add('     tb_pedido_compra.pdc_id                            ');
    Query.SQL.Add(' from tb_pedido_compra                                  ');
    Query.SQL.Add(' where                                                  ');
    Query.SQL.Add('       (tb_pedido_compra.pdc_empresa = :pdc_empresa)    ');
    Query.SQL.Add('    and                                                 ');
    Query.SQL.Add('       (tb_pedido_compra.pdc_id = :pdc_pedido_compra)   ');
    Query.SQL.Add('    and                                                 ');
    Query.SQL.Add('       (tb_pedido_compra.pdc_status <> ''C'')           ');
    Query.ParamByName('pdc_empresa').AsInteger       := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pdc_pedido_compra').AsInteger := pPedido;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := True
    else
      Result := False;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;


  // Configuração
procedure AbrirQueryConf();
begin
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_CONFIG.Close;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_CONFIG.ParamByName('NFC_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_CONFIG.Open;
end;

procedure IniciarCadastroConf();
begin
  // Abrir Query Configuração
  UClassNotaFiscalRecebida.AbrirQueryConf;
  // Se não encontrar registro inclui um registro de configuração
  if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_CONFIG.RecordCount = 0) then
  begin
    vAcaoConf := 'I';
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_CONFIG.Insert;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_CONFIGNFC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_CONFIGNFC_OBRIGAR_CUSTOS.AsString := 'S';
  end
  else // Se encontrar coloca em edição
  begin
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_CONFIG.Edit;
    vAcaoConf := 'A';
    // Copiar Query para Auditar
    QryAnteriorConf := TFDQuery.Create(nil);
    QryAnteriorConf.Connection := DMBase.fdconBase;
    QryAnteriorConf.Transaction := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;
    QryAnteriorConf.Close;
    QryAnteriorConf.SQL.Clear;
    QryAnteriorConf.SQL.Text := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_CONFIG.SQL.Text;
    QryAnteriorConf.ParamByName('nfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnteriorConf.Open;
  end;
end;

procedure FinalizarCadastroConf(Botao: string);
begin
  if (Botao = 'CON') then
  begin
    // Gravar Auditoria
    QryNovoConf := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_CONFIG;
    UClassAuditoria.AuditarQuery('TB_NOTA_FISCAL_CONFIG', 'NOTA FISCAL CONFIG', DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_EMPRESA.AsString, 'CONFIGURACAO NOTA FISCAL RECEBIDA', vAcaoConf, getNow, QryAnteriorConf, QryNovoConf, DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida, TGlobal.GetInstance.UsuId);
    // Gravar configuração
    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_CONFIG.State in [dsEdit, dsInsert]) then
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_CONFIG.Post;
    // Comitar e fechar Transação
    if (DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Active) then
      DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Commit;
  end
  else
  if (Botao = 'CAN') then
  begin
    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_CONFIG.State in [dsEdit]) then
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_CONFIG.Cancel;
    if (DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Active) then
      DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Rollback;
  end;
  DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_CONFIG.Close;
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;


// Importar Conhecimentos de Transporte

procedure AbrirQuerySelCTe(pEmpresa, pCarga, pNrCTe: string; pEmissaoInicial, pEmissaoFinal: TDate);

var
  SqlPadrao: String;
begin
  DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP);
  DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Clear;
  DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add(SqlPadrao);
  DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add(' where (tb_conhecimento_transp.cte_empresa = ' + pEmpresa + ' )');
  DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add(' and                                                            ');
  DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('       (tb_conhecimento_transp.cte_status in (''T'', ''E''))    ');
  DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('    and not exists (                                            ');
  DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('                        select                                  ');
  DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('                         tb_nota_fiscal_nfe.nfe_chave_acesso    ');
  DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('                     from tb_nota_fiscal_nfe                    ');
  DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('                     where                                      ');
  DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('                        (                                       ');
  DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('                           (tb_nota_fiscal_nfe.nfe_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') ');
  DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('                           and                                                       ');
  DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('                           (tb_nota_fiscal_nfe.nfe_chave_acesso = cte_chave_acesso)  ');
  DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('                        )                                                            ');
  DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add('                    )                                                                ');
  if (pCarga <> EmptyStr) then
    DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add(' and (tb_conhecimento_transp.cte_carga = ' + pCarga + '  )');
  if (pNrCTe <> EmptyStr) then
    DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add(' and (tb_conhecimento_transp.cte_numero = ' + QuotedStr(pNrCTe) + '  )');

  DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add(' and (tb_conhecimento_transp.cte_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pEmissaoInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pEmissaoFinal) + '   )');
  DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.SQL.Add(' order by cte_id');
  DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.Open();
end;


procedure AlterarSelecaoCTes(pValor: string);

var
  registro: TBookmark;
  ParametroAbertura: TParametro;
begin
  if not(DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.Active) then
    Exit;
  registro := DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.GetBookmark;
  DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.DisableControls;
  try
    DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.First;
    while not(DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.Eof) do
    begin
      if (DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSPCTE_SELECIONADO.AsString <> pValor) then
      begin
        DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.Edit;
        DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSPCTE_SELECIONADO.AsString := pValor;
      end;
      DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.Next;
    end;
  finally
    if (registro <> nil) and (DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.RecordCount > 0) then
    begin
      DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.GotoBookmark(registro);
      DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.FreeBookmark(registro);
    end;
    DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.EnableControls;
  end;

end;


procedure ImportarCTes();

var

  vRegistro: TBookMark;

  vAbertura, vAberturaItem: TParametro;

  vObjNatOp: TNaturezaOperacao;

  vObjFornecedor: TFornecedor;

  vObjProduto: TProduto;

begin

    if not(DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.Active) then
    Exit;
  vRegistro := DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.GetBookmark;
  DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.DisableControls;
  DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.Filtered := False;
  DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.Filter := 'cte_selecionado = ''S''';
  DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.Filtered := True;
  try
    FrmManNotaFiscalRecebidaImpCTe.pbProgresso.Position := 1;
    FrmManNotaFiscalRecebidaImpCTe.pbProgresso.Properties.Min := 1;
    FrmManNotaFiscalRecebidaImpCTe.pbProgresso.Properties.Max := DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.RecordCount;
    DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.First;
    while not(DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.Eof) do
    begin
      UClassNotaFiscalRecebida.IniciarCadastro('I', vAbertura);
      try
        vObjNatOp := UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalRecebida.fdmtbNF_CAMPOS_PADRAONF_NAT_OP.AsInteger);
        try
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger := vObjNatOp.NopId;
        finally
          FreeAndNil(vObjNatOp);
        end;
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_MODELO.AsInteger := DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSPCTE_MODELO.AsInteger;
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger  := DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSPCTE_SERIE.AsInteger;
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger := DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSPCTE_NUMERO.AsInteger;
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DATA_SAIDA.AsDateTime := DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSPCTE_DT_EMISSAO.AsDateTime;
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime := DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSPCTE_DT_EMISSAO.AsDateTime;
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString := DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSPCTE_CHAVE_ACESSO.AsString;
        vObjFornecedor := UClassFornecedor.RetornarDadosFornecedor(0, DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSPEMP_CNPJ.AsString);
        try
          if (vObjFornecedor.ForId > 0) then
            DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger := vObjFornecedor.ForId;
        finally
          FreeAndNil(vObjFornecedor);
        end;
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DADOS_ADICIONAIS.AsString := DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSPCTE_OBSERVACAO.AsString;
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_PRODUTOS.AsCurrency := DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSPCTE_VALOR_TOTAL.AsCurrency;
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency    := DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSPCTE_VALOR_TOTAL.AsCurrency;

        // Incluir Item Nota Fiscal com o Serviço indicado
        vAberturaItem.pInteger01 := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
        UClassNotaFiscalRecebida.IniciarCadastroItem('I', vAberturaItem);
        try
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger := DMNotaFiscalRecebida.fdmtbNF_CAMPOS_PADRAONF_PRODUTO.AsInteger;
          DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString     := DMNotaFiscalRecebida.fdmtbNF_CAMPOS_PADRAONF_CFOP.AsString;
          vObjProduto := UClassProduto.RetornarDadosProduto(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger);
          try
            DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_DESCRICAO.AsString     := vObjProduto.PrdDescricao;
            DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString       := vObjProduto.PrdUNCompra;
            DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString  := vObjProduto.PrdTipoProduto;
            DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString           := vObjProduto.PrdNCM;
            DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString          := DMNotaFiscalRecebida.fdmtbNF_CAMPOS_PADRAONF_CFOP.AsString;
            DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsCurrency  := 1;
            DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsCurrency := DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSPCTE_VALOR_TOTAL.AsCurrency;

            DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ORIGEM.AsString   := vObjProduto.PrdProdTributo.PrdtIcmsOrigem;
            // Se CRT 1 - SIMPLES NACIONAL
            if ((TGlobal.GetInstance.EmpCrt = 1) or (TGlobal.GetInstance.EmpCrt = 4)) then
            begin
              DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString := vObjProduto.PrdProdTributo.PrdtIcmsCsosn;
              DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_ALIQ.AsCurrency := vObjProduto.PrdProdTributo.PrdtIcmsAliqCred;
            end // Se CRT  2 - SIMPLES NACIONAL EXCESSO DO SUBLIMITE DA RECEITA BRUTA  ou 3 - TRIBUTAÇÃO NORMAL
            else
            begin
              DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString := vObjProduto.PrdProdTributo.PrdtIcmsCst;
              DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsCurrency := vObjProduto.PrdProdTributo.PrdtIcmsAliq;
            end;
             // Transformar CST IPI de Sáida em Entrada
            if (vObjProduto.PrdProdTributo.PrdtIpiCst = '99') then
              DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString       := '49'
            else
              DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString       := '0' + Copy(vObjProduto.PrdProdTributo.PrdtIpiCst, 2, 1);

            DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_ALIQ.AsCurrency     := vObjProduto.PrdProdTributo.PrdtIpiAliq;
            // PIS
            DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_CST.AsString        := vObjProduto.PrdProdTributo.PrdtPisCstEnt;
            DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_ALIQ.AsCurrency     := vObjProduto.PrdProdTributo.PrdtPisAliqEnt;
            // CONFINS
            DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_CST.AsString    := vObjProduto.PrdProdTributo.PrdtConfinsCstEnt;
            DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ.AsCurrency := vObjProduto.PrdProdTributo.PrdtConfinsAliqEnt;
          finally
            FreeAndNil(vObjProduto);
          end;
          UClassNotaFiscalRecebida.FinalizarCadastroItem('CON', 'I');
        except
          on E : Exception do
          begin
            UClassNotaFiscalRecebida.FinalizarCadastroItem('CAN', 'I');
            raise Exception.Create(E.Message);
          end;
        end;
        // Att Lista de Intens
        DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.Refresh;
        // Gravar Capa Nota Fiscal
        UClassNotaFiscalRecebida.FinalizarCadastro('CON', 'I');
      except
        on E : Exception do
        begin
          UClassNotaFiscalRecebida.FinalizarCadastro('CAN', 'I');
          raise Exception.Create(E.Message);
        end;
      end;
      FrmManNotaFiscalRecebidaImpCTe.pbProgresso.Position := DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.RecNo;
      FrmManNotaFiscalRecebidaImpCTe.pbProgresso.Refresh;
      Application.ProcessMessages;
      DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.Next;
    end;

  finally
    DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.filtered := False;
    if (vRegistro <> nil) and (DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.RecordCount > 0) then
    begin
      DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.GotoBookmark(vRegistro);
      DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.FreeBookmark(vRegistro);
    end;
    DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.EnableControls;
  end;
end;


function AtualizarCestNCMProduto(): Boolean;

var

  Query: TFDQuery;

begin

  Result := False;

  Query := TFDQuery.Create(nil);

  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;

  try
    DMNotaFiscalRecebida.fdmtbXML_ITENS.First;

    while not(DMNotaFiscalRecebida.fdmtbXML_ITENS.Eof) do

    begin

      if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger > 0) then

      begin

        if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PINTAR_NCM.AsString = 'S') then
        begin
          Query.SQL.Clear;
          Query.SQL.Add(' update TB_PRODUTO set                   ');
          Query.SQL.Add('     PRD_NCM = :PRD_NCM                  ');
          Query.SQL.Add(' where (PRD_EMPRESA = :PRD_EMPRESA) and  ');
          Query.SQL.Add('       (PRD_ID = :PRD_ID)                ');
          Query.ParamByName('PRD_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
          Query.ParamByName('PRD_ID').AsInteger      := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger;
          Query.ParamByName('PRD_NCM').AsString      := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_NCM.AsString;
          Query.ExecSQL;
        end;

        if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PINTAR_CEST.AsString = 'S') then
        begin
          Query.SQL.Clear;
          Query.SQL.Add(' update TB_PRODUTO_TRIBUTO set             ');
          Query.SQL.Add('     PRDT_CEST = :PRDT_CEST                ');
          Query.SQL.Add(' where (PRDT_EMPRESA = :PRDT_EMPRESA) and  ');
          Query.SQL.Add('       (PRDT_PRODUTO = :PRDT_PRODUTO)                ');
          Query.ParamByName('PRDT_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
          Query.ParamByName('PRDT_PRODUTO').AsInteger := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger;
          Query.ParamByName('PRDT_CEST').AsString     := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CEST.AsString;
          Query.ExecSQL;
        end;
      end;


      DMNotaFiscalRecebida.fdmtbXML_ITENS.Edit;

        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PINTAR_NCM.AsString := 'N';

        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PINTAR_CEST.AsString := 'N';

      DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;


      Result := True;


      DMNotaFiscalRecebida.fdmtbXML_ITENS.Next;

    end;

  finally
    FreeAndNil(Query);
  end;

end;


// Carregar XML CTe

procedure CarregarDadosCabecalhoXMLCTe(pCaminhoXML: string);
begin
  DMNotaFiscalRecebida.fdmtbXML_CABECALHO.Insert;
  with (DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Items[0].CTe) do
  begin
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_NAT_OP.AsString  := Ide.natOp;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_MODELO.AsInteger := Ide.modelo;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_SERIE.AsInteger := Ide.serie;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_NUMERO.AsInteger := Ide.nCT;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_DT_SAIDA.AsDateTime := Ide.dhEmi;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_HR_SAIDA.AsDateTime := Ide.dhEmi;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_CHAVE_ACESSO.AsString := procCTe.chCTe;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_CAMINHO_XML.AsString := pCaminhoXML;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_XML.AsString := DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Items[0].XML;

    try
      DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_CHAVE_REF.AsString := infCTeNorm.infDoc.infNFe.Items[0].chave;
    except
      //
    end;

    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_DESCONTO.AsCurrency        := 0; //Total.ICMSTot.vDesc;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_OUTRAS_DESPEZAS.AsCurrency := 0; //Total.ICMSTot.vOutro;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_PRODUTOS.AsCurrency  := vPrest.vTPrest;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_TOTAL.AsCurrency     := vPrest.vTPrest;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_SEGURO.AsCurrency    := 0; //Total.ICMSTot.vSeg;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_FRETE.AsCurrency     := 0; //Total.ICMSTot.vFrete;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_BC_ICMS.AsCurrency  := imp.ICMS.ICMS90.vBC;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_ICMS.AsCurrency     := imp.ICMS.ICMS90.vICMS;

    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_BC_ICMS_ST.AsCurrency := 0;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_ICMS_ST.AsCurrency   := 0;
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_IPI.AsCurrency       := 0;
//    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_DADOS_ADIC.AsString        := ide.infCpl;

    case imp.ICMS.SituTrib of
      cst00: begin
           DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_BC_ICMS.AsCurrency  := imp.ICMS.ICMS00.vBC;
           DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_ICMS.AsCurrency     := imp.ICMS.ICMS00.vICMS;
         end;
      cst20: begin
           DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_BC_ICMS.AsCurrency  := imp.ICMS.ICMS20.vBC;
           DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_ICMS.AsCurrency     := imp.ICMS.ICMS20.vICMS;
         end;
      cst90: begin
           DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_BC_ICMS.AsCurrency  := imp.ICMS.ICMS90.vBC;
           DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_VALOR_ICMS.AsCurrency     := imp.ICMS.ICMS90.vICMS;
         end;
    end;
  end;
  DMNotaFiscalRecebida.fdmtbXML_CABECALHO.Post;
end;

procedure CarregarDadosEmitenteXMLCTe();
  function BuscarFornecedor(

    pCNPJCPF: string): integer;
  var
    Query: TFDQuery;
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' select coalesce (tb_fornecedor.for_id, 0) as for_id  ');
      Query.SQL.Add('from tb_fornecedor                                    ');
      Query.SQL.Add('where                                                 ');
      Query.SQL.Add('      (tb_fornecedor.for_empresa = :for_empresa)  and  ');
      Query.SQL.Add('      (tb_fornecedor.for_cnpj_cpf = :for_cnpj_cpf)    ');
      Query.ParamByName('for_empresa').AsInteger   := TGlobal.GetInstance.EmpId;
      Query.ParamByName('for_cnpj_cpf').AsString   := pCNPJCPF;
      Query.Open;
      Query.FetchAll;

      if (Query.RecordCount > 0) then
        Result := Query.FieldByName('for_id').AsInteger
      else
        Result := 0;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
  end;
  function BuscarCliente(
    pCNPJCPF: string): integer;
  var
    Query: TFDQuery;
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' select coalesce (tb_cliente.cli_id, 0) as cli_id  ');
      Query.SQL.Add('from tb_cliente                                  ');
      Query.SQL.Add('where                                                 ');
      Query.SQL.Add('      (tb_cliente.cli_cnpj_cpf = :cli_cnpj_cpf)    ');
      Query.ParamByName('cli_cnpj_cpf').AsString   := pCNPJCPF;
      Query.Open;
      Query.FetchAll;
      if (Query.RecordCount > 0) then
        Result := Query.FieldByName('cli_id').AsInteger
      else
        Result := 0;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
  end;
begin
  DMNotaFiscalRecebida.fdmtbXML_EMITENTE.Insert;
  with (DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Items[0].CTe.emit) do
  begin
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CNPJ_CPF.AsString := CNPJ;
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_NOME.AsString     := xNome;
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_IE.AsString       := IE;
    // ENDEREÇO
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_ENDERECO.AsString := enderEmit.xLgr;
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_NUMERO.AsString   := Copy(enderEmit.nro, 01, 10);
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_COMPL.AsString    := Copy(enderEmit.xCpl, 01, 20);
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_BAIRRO.AsString   := Copy(enderEmit.xBairro, 01, 50);
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CIDADE.AsString   := enderEmit.xMun;
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_UF.AsString       := enderEmit.UF;
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CEP.AsString      := IntToStr(enderEmit.CEP);
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_COD_MUNICIPIO.AsInteger   := enderEmit.cMun;
//    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_TELEFONE.AsString := enderReme.tfone;
  end;
  // Verificar se Destinatário/Remetente na Natureza de Operação da Nota que está sendo incluída é Cliente ou Fornecedor
  // Buscar Cliente no BD pelo CNPJ ou CPF do Emitente da NFe
  if (UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopDestinatarioRemetente = 'C') then
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CLIENTE.AsInteger := BuscarCliente(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CNPJ_CPF.AsString)
  else      // Buscar Fornecedor no BD pelo CNPJ ou CPF do Emitente da NFe
  if (UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopDestinatarioRemetente = 'F') then
    DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger := BuscarFornecedor(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CNPJ_CPF.AsString);

  DMNotaFiscalRecebida.fdmtbXML_EMITENTE.Post;
end;


procedure CarregarDadosTomadorXMLCTe();

begin

  DMNotaFiscalRecebida.fdmtbXML_DESTINATARIO.Insert;
  if DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Items[0].CTe.ide.toma03.Toma = tmDestinatario then
  begin
    with (DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Items[0].CTe.dest) do
    begin
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CNPJ_CPF.AsString := CNPJCPF;
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_NOME.AsString     := xNome;
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_IE.AsString       := IE;
      // ENDEREÇO
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_ENDERECO.AsString := enderDest.xLgr;
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_NUMERO.AsString   := Copy(enderDest.nro, 01, 10);
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_COMPL.AsString    := Copy(enderDest.xCpl, 01, 20);
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_BAIRRO.AsString   := Copy(enderDest.xBairro, 01, 50);
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CIDADE.AsString   := enderDest.xMun;
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_UF.AsString       := enderDest.UF;
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CEP.AsString      := IntToStr(enderDest.CEP);
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_COD_MUNICIPIO.AsString   := IntToStr(enderDest.cMun);
    end;
    DMNotaFiscalRecebida.fdmtbXML_DESTINATARIO.Post;
  end
  else
  if DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Items[0].CTe.ide.toma03.Toma = tmExpedidor then
  begin
    with (DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Items[0].CTe.exped) do
    begin
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CNPJ_CPF.AsString := CNPJCPF;
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_NOME.AsString     := xNome;
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_IE.AsString       := IE;
      // ENDEREÇO
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_ENDERECO.AsString := enderExped.xLgr;
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_NUMERO.AsString   := Copy(enderExped.nro, 01, 10);
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_COMPL.AsString    := Copy(enderExped.xCpl, 01, 20);
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_BAIRRO.AsString   := Copy(enderExped.xBairro, 01, 50);
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CIDADE.AsString   := enderExped.xMun;
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_UF.AsString       := enderExped.UF;
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CEP.AsString      := IntToStr(enderExped.CEP);
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_COD_MUNICIPIO.AsString   := IntToStr(enderExped.cMun);
    end;
    DMNotaFiscalRecebida.fdmtbXML_DESTINATARIO.Post;
  end
  else
  if DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Items[0].CTe.ide.toma03.Toma = tmRecebedor then
  begin
    with (DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Items[0].CTe.receb) do
    begin
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CNPJ_CPF.AsString := CNPJCPF;
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_NOME.AsString     := xNome;
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_IE.AsString       := IE;
      // ENDEREÇO
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_ENDERECO.AsString := enderReceb.xLgr;
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_NUMERO.AsString   := Copy(enderReceb.nro, 01, 10);
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_COMPL.AsString    := Copy(enderReceb.xCpl, 01, 20);
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_BAIRRO.AsString   := Copy(enderReceb.xBairro, 01, 50);
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CIDADE.AsString   := enderReceb.xMun;
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_UF.AsString       := enderReceb.UF;
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CEP.AsString      := IntToStr(enderReceb.CEP);
      DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_COD_MUNICIPIO.AsString   := IntToStr(enderReceb.cMun);
    end;
    DMNotaFiscalRecebida.fdmtbXML_DESTINATARIO.Post;
  end;
end;


procedure CarregarDadosDestinatarioXMLCTe();

begin

  DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIO.Insert;

  with (DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Items[0].CTe.dest) do
  begin
    DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_CNPJ_CPF.AsString := CNPJCPF;
    DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_NOME.AsString     := xNome;
    DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_IE.AsString       := IE;
    // ENDEREÇO
    DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_ENDERECO.AsString := enderDest.xLgr;
    DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_NUMERO.AsString   := Copy(enderDest.nro, 01, 10);
    DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_COMPL.AsString    := Copy(enderDest.xCpl, 01, 20);
    DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_BAIRRO.AsString   := Copy(enderDest.xBairro, 01, 50);
    DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_CIDADE.AsString   := enderDest.xMun;
    DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_UF.AsString       := enderDest.UF;
    DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_CEP.AsString      := IntToStr(enderDest.CEP);
    DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_COD_MUNICIPIO.AsString   := IntToStr(enderDest.cMun);
  end;
  DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIO.Post;
end;


procedure CarregarDadosRemetenteXMLCTe();

begin

  DMNotaFiscalRecebida.fdmtbCTE_REMETENTE.Insert;

  with (DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Items[0].CTe.rem) do
  begin
    DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_CNPJ_CPF.AsString := CNPJCPF;
    DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_NOME.AsString     := xNome;
    DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_IE.AsString       := IE;
    // ENDEREÇO
    DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_ENDERECO.AsString := enderReme.xLgr;
    DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_NUMERO.AsString   := Copy(enderReme.nro, 01, 10);
    DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_COMPL.AsString    := Copy(enderReme.xCpl, 01, 20);
    DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_BAIRRO.AsString   := Copy(enderReme.xBairro, 01, 50);
    DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_CIDADE.AsString   := enderReme.xMun;
    DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_UF.AsString       := enderReme.UF;
    DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_CEP.AsString      := IntToStr(enderReme.CEP);
    DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_COD_MUNICIPIO.AsString   := IntToStr(enderReme.cMun);
  end;
  DMNotaFiscalRecebida.fdmtbCTE_REMETENTE.Post;


end;


procedure CarregarDadosRecebedorXMLCTe();
begin
  DMNotaFiscalRecebida.fdmtbCTE_RECEBEDOR.Insert;
  with (DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Items[0].CTe.receb) do
  begin
    DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_CNPJ_CPF.AsString := CNPJCPF;
    DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_NOME.AsString     := xNome;
    DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_IE.AsString       := IE;
    // ENDEREÇO
    DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_ENDERECO.AsString := enderReceb.xLgr;
    DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_NUMERO.AsString   := Copy(enderReceb.nro, 01, 10);
    DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_COMPL.AsString    := Copy(enderReceb.xCpl, 01, 20);
    DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_BAIRRO.AsString   := Copy(enderReceb.xBairro, 01, 50);
    DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_CIDADE.AsString   := enderReceb.xMun;
    DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_UF.AsString       := enderReceb.UF;
    DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_CEP.AsString      := IntToStr(enderReceb.CEP);
    DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_COD_MUNICIPIO.AsString   := IntToStr(enderReceb.cMun);
  end;
  DMNotaFiscalRecebida.fdmtbCTE_RECEBEDOR.Post;
end;

procedure CarregarDadosExpedidorXMLCTe();

begin

  DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOR.Insert;

  with (DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Items[0].CTe.exped) do

  begin
    DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_CNPJ_CPF.AsString := CNPJCPF;
    DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_NOME.AsString     := xNome;
    DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_IE.AsString       := IE;
    // ENDEREÇO
    DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_ENDERECO.AsString := enderExped.xLgr;
    DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_NUMERO.AsString   := Copy(enderExped.nro, 01, 10);
    DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_COMPL.AsString    := Copy(enderExped.xCpl, 01, 20);
    DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_BAIRRO.AsString   := Copy(enderExped.xBairro, 01, 50);
    DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_CIDADE.AsString   := enderExped.xMun;
    DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_UF.AsString       := enderExped.UF;
    DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_CEP.AsString      := IntToStr(enderExped.CEP);
    DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_COD_MUNICIPIO.AsString   := IntToStr(enderExped.cMun);
  end;
  DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOR.Post;

end;


procedure CarregarItemCTe();

var

  vProdutoId: Integer;

begin

  with (DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Items[0].CTe) do

  begin

    DMNotaFiscalRecebida.fdmtbXML_ITENS.Insert;

    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_SEQ.AsInteger             := 1;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_PROD.AsString         := 'CTE';
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_DESCRICAO.AsString        := 'CTE';
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.AsString               := 'UN';
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE.AsCurrency           := 1;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_UNITARIO.AsCurrency := vPrest.vTPrest;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_TOTAL.AsCurrency    := vPrest.vTPrest;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_DESC.AsCurrency     := 0;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_ACRES.AsCurrency    := 0;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_FRETE.AsCurrency    := 0;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_SEGURO.AsCurrency   := 0;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_NCM.AsString              := '0000000';
    if (copy(IntToStr(ide.CFOP), 1, 1) = '5') then
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CFOP.AsString := '1' + (copy(IntToStr(ide.CFOP), 2, Length(IntToStr(ide.CFOP))))
    else
    if (copy(IntToStr(ide.CFOP), 1, 1) = '6') then
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CFOP.AsString := '2' + (copy(IntToStr(ide.CFOP), 2, Length(IntToStr(ide.CFOP))))
    else
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CFOP.AsString := IntToStr(ide.CFOP);
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ORIGEM.AsString := '0';
    if ((TGlobal.GetInstance.EmpCrt = 1) or (TGlobal.GetInstance.EmpCrt = 4)) then
    begin
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CSOSN.AsString   := '900';
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_BC.AsCurrency    := 0;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_VALOR.AsCurrency := 0;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ALIQ.AsCurrency  := 0;
    end
    else
    begin
      case imp.ICMS.SituTrib of
        cst00:
        begin
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CST.AsString  := '00';
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_BC.AsCurrency  := imp.ICMS.ICMS00.vBC;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_VALOR.AsCurrency := imp.ICMS.ICMS00.vICMS;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ALIQ.AsCurrency := imp.ICMS.ICMS00.pICMS;
        end;
        cst20:
        begin
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CST.AsString  := '00';
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_BC.AsCurrency  := imp.ICMS.ICMS20.vBC;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_VALOR.AsCurrency := imp.ICMS.ICMS20.vICMS;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ALIQ.AsCurrency := imp.ICMS.ICMS20.pICMS;
        end;
        cst90:
        begin
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CST.AsString  := '00';
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_BC.AsCurrency  := imp.ICMS.ICMS90.vBC;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_VALOR.AsCurrency := imp.ICMS.ICMS90.vICMS;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ALIQ.AsCurrency := imp.ICMS.ICMS90.pICMS;
        end;
        else
        begin
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_CST.AsString  := '90';
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_BC.AsCurrency    := 0;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_VALOR.AsCurrency := 0;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ALIQ.AsCurrency  := 0;
        end;
      end;
    end;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_CST.AsString       := '99';
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_VALOR.AsCurrency   := 0;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_ALIQ.AsCurrency    := 0;
    // PIS
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_CST.AsString       := '99';
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_BC.AsCurrency      := 0;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_VALOR.AsCurrency   := 0;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PIS_ALIQ.AsCurrency    := 0;
    // COFINS
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_CST.AsString       := '99';
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_BC.AsCurrency      := 0;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_VALOR.AsCurrency   := 0;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COFINS_ALIQ.AsCurrency    := 0;
    vProdutoId := UClassProduto.RetornarProdutoCTe(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CNPJ_CPF.AsString,
                                                   DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida);
    if (vProdutoId > 0) then
    begin
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger := vProdutoId;
      UClassNotaFiscalRecebida.CarregarDadosProdutoXML;
    end;
    DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;
  end;
end;


// Remetente

procedure ImportarRemetenteCTe();

var

  vObjPessoa: TConhecimentoTranspPessoa;

  vAbertura: TParametro;

  vCidade: TCidade;

begin

  if (DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_CNPJ_CPF.AsString = EmptyStr) then

    exit;


  vObjPessoa := UClassConhecimentoTranspPessoa.RetornarDadosTranspPessoa(0, DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_CNPJ_CPF.AsString);
  try
    if (vObjPessoa.CtpId > 0) then
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_REMETENTE.AsInteger := vObjPessoa.CtpId
    else
    begin
      UClassConhecimentoTranspPessoa.IniciarCadastro('I', vAbertura);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CNPJ_CPF.AsString      := DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_CNPJ_CPF.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_NOME.AsString          := UpperCase(DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_NOME.AsString);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_FANTASIA.AsString      := UpperCase(DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_NOME.AsString);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_IE.AsString            := DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_IE.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_ENDERECO.AsString      := UpperCase(DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_ENDERECO.AsString);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_NUMERO.AsString        := UpperCase(DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_NUMERO.AsString);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_COMPLEMENTO.AsString   := UpperCase(DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_COMPL.AsString);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_BAIRRO.AsString        := UpperCase(DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_BAIRRO.AsString);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_COD_MUNICIPIO.AsString := DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_COD_MUNICIPIO.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CEP.AsString           := DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_CEP.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_UF.AsString            := UpperCase(DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_UF.AsString);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_TELEFONE.AsString      := DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_TELEFONE.AsString;
      vCidade := UClassCidade.RetornarDadosCidade(0, DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_COD_MUNICIPIO.AsString);
      try
        DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CIDADE.AsInteger       :=  vCidade.CidId;
      finally
        FreeAndNil(vCidade);
      end;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CIDADE_NOME.AsString   := UpperCase(DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_CIDADE.AsString);
      UClassConhecimentoTranspPessoa.FinalizarCadastro('CON', 'I');
      vObjPessoa := UClassConhecimentoTranspPessoa.RetornarDadosTranspPessoa(0, DMNotaFiscalRecebida.fdmtbCTE_REMETENTEREM_CNPJ_CPF.AsString);
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_REMETENTE.AsInteger := vObjPessoa.CtpId
    end;
  finally
    FreeAndNil(vObjPessoa);
  end;

end;


// Destinatario

procedure ImportarDestinatarioCTe();

var

  vObjPessoa: TConhecimentoTranspPessoa;

  vAbertura: TParametro;

  vCidade: TCidade;

begin

  if (DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_CNPJ_CPF.AsString = EmptyStr) then

    exit;

  vObjPessoa := UClassConhecimentoTranspPessoa.RetornarDadosTranspPessoa(0, DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_CNPJ_CPF.AsString);
  try
    if (vObjPessoa.CtpId > 0) then
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DESTINATARIO.AsInteger := vObjPessoa.CtpId
    else
    begin
      UClassConhecimentoTranspPessoa.IniciarCadastro('I', vAbertura);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CNPJ_CPF.AsString      := DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_CNPJ_CPF.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_NOME.AsString          := UpperCase(DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_NOME.AsString);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_FANTASIA.AsString      := UpperCase(DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_NOME.AsString);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_IE.AsString            := DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_IE.AsString;
      // DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_ISUF.AsString          := '';
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_ENDERECO.AsString      := UpperCase(DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_ENDERECO.AsString);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_NUMERO.AsString        := UpperCase(DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_NUMERO.AsString);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_COMPLEMENTO.AsString   := UpperCase(DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_COMPL.AsString);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_BAIRRO.AsString        := UpperCase(DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_BAIRRO.AsString);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_COD_MUNICIPIO.AsString := DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_COD_MUNICIPIO.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CEP.AsString           := DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_CEP.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_UF.AsString            := UpperCase(DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_UF.AsString);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_TELEFONE.AsString      := DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_TELEFONE.AsString;
      vCidade := UClassCidade.RetornarDadosCidade(0,
                                                  DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_COD_MUNICIPIO.AsString);
      try
        DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CIDADE.AsInteger       :=  vCidade.CidId;
      finally
        FreeAndNil(vCidade);
      end;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CIDADE_NOME.AsString   := UpperCase(DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_CIDADE.AsString);
      UClassConhecimentoTranspPessoa.FinalizarCadastro('CON', 'I');
      vObjPessoa := UClassConhecimentoTranspPessoa.RetornarDadosTranspPessoa(0, DMNotaFiscalRecebida.fdmtbCTE_DESTINATARIODEST_CNPJ_CPF.AsString);
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DESTINATARIO.AsInteger := vObjPessoa.CtpId
    end;
  finally
    FreeAndNil(vObjPessoa);
  end;

end;


// Recebedor

procedure ImportarRecebedorCTe();

var

  vObjPessoa: TConhecimentoTranspPessoa;

  vAbertura: TParametro;

  vCidade: TCidade;

begin

  if (DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_CNPJ_CPF.AsString = EmptyStr) then

    exit;

  vObjPessoa := UClassConhecimentoTranspPessoa.RetornarDadosTranspPessoa(0, DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_CNPJ_CPF.AsString);
  try
    if (vObjPessoa.CtpId > 0) then
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_RECEBEDOR.AsInteger := vObjPessoa.CtpId
    else
    begin
      UClassConhecimentoTranspPessoa.IniciarCadastro('I', vAbertura);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CNPJ_CPF.AsString      := DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_CNPJ_CPF.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_NOME.AsString          := UpperCase(DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_NOME.AsString);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_FANTASIA.AsString      := UpperCase(DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_NOME.AsString);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_IE.AsString            := DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_IE.AsString;
      // DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_ISUF.AsString          := '';
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_ENDERECO.AsString      := UpperCase(DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_ENDERECO.AsString);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_NUMERO.AsString        := UpperCase(DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_NUMERO.AsString);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_COMPLEMENTO.AsString   := UpperCase(DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_COMPL.AsString);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_BAIRRO.AsString        := UpperCase(DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_BAIRRO.AsString);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_COD_MUNICIPIO.AsString := DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_COD_MUNICIPIO.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CEP.AsString           := DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_CEP.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_UF.AsString            := UpperCase(DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_UF.AsString);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_TELEFONE.AsString      := DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_TELEFONE.AsString;
      vCidade := UClassCidade.RetornarDadosCidade(0, DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_COD_MUNICIPIO.AsString);
      try
        DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CIDADE.AsInteger       :=  vCidade.CidId;
      finally
        FreeAndNil(vCidade);
      end;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CIDADE_NOME.AsString   := UpperCase(DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_CIDADE.AsString);
      UClassConhecimentoTranspPessoa.FinalizarCadastro('CON', 'I');
      vObjPessoa := UClassConhecimentoTranspPessoa.RetornarDadosTranspPessoa(0, DMNotaFiscalRecebida.fdmtbCTE_RECEBEDORREC_CNPJ_CPF.AsString);
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_RECEBEDOR.AsInteger := vObjPessoa.CtpId
    end;
  finally
    FreeAndNil(vObjPessoa);
  end;

end;


// Expedidor

procedure ImportarExpedidorCTe();

var

  vObjPessoa: TConhecimentoTranspPessoa;

  vAbertura: TParametro;

  vCidade: TCidade;

begin

  if (DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_CNPJ_CPF.AsString = EmptyStr) then

    exit;

  vObjPessoa := UClassConhecimentoTranspPessoa.RetornarDadosTranspPessoa(0, DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_CNPJ_CPF.AsString);
  try
    if (vObjPessoa.CtpId > 0) then
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_EXPEDIDOR.AsInteger := vObjPessoa.CtpId
    else
    begin
      UClassConhecimentoTranspPessoa.IniciarCadastro('I', vAbertura);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CNPJ_CPF.AsString      := DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_CNPJ_CPF.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_NOME.AsString          := UpperCase(DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_NOME.AsString);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_FANTASIA.AsString      := UpperCase(DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_NOME.AsString);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_IE.AsString            := DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_IE.AsString;
      // DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_ISUF.AsString          := '';
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_ENDERECO.AsString      := UpperCase(DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_ENDERECO.AsString);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_NUMERO.AsString        := UpperCase(DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_NUMERO.AsString);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_COMPLEMENTO.AsString   := UpperCase(DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_COMPL.AsString);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_BAIRRO.AsString        := UpperCase(DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_BAIRRO.AsString);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_COD_MUNICIPIO.AsString := DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_COD_MUNICIPIO.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CEP.AsString           := DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_CEP.AsString;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_UF.AsString            := UpperCase(DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_UF.AsString);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_TELEFONE.AsString      := DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_TELEFONE.AsString;
      vCidade := UClassCidade.RetornarDadosCidade(0, DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_COD_MUNICIPIO.AsString);
      try
        DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CIDADE.AsInteger       :=  vCidade.CidId;
      finally
        FreeAndNil(vCidade);
      end;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CIDADE_NOME.AsString   := UpperCase(DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_CIDADE.AsString);
      UClassConhecimentoTranspPessoa.FinalizarCadastro('CON', 'I');
      vObjPessoa := UClassConhecimentoTranspPessoa.RetornarDadosTranspPessoa(0, DMNotaFiscalRecebida.fdmtbCTE_EXPEDIDOREXP_CNPJ_CPF.AsString);
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_EXPEDIDOR.AsInteger := vObjPessoa.CtpId
    end;
  finally
    FreeAndNil(vObjPessoa);
  end;

end;


function AtualizarProdutosNCMRecebidos(): Boolean;

var

  vProduto: TProduto;

begin

  Result := False;

  try
    DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.First;

    while not(DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.Eof) do

    begin

      if ((DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNCM_STATUS.AsString = 'I') or

          (DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_NCM.AsString <> DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMPRD_NCM.AsString) or
          (DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CEST.AsString <> DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMPRDT_CEST.AsString))
      then
      begin

        vProduto := UClassProduto.RetornarDadosProduto(DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger);


        if (vProduto.PrdNCMStatus = 'A') then

        begin

          DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.Edit;

            DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_NCM.AsString := vProduto.PrdNCM;
            DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_CEST.AsString := vProduto.PrdProdTributo.PrdtCest;
          DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.Post;

          Result := True;

        end;

      end;

      DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEM.Next;

    end;

  finally
    FreeAndNil(vProduto);
  end;

end;


// Composição de produto

procedure AbrirQueryListaComposicao(pProduto: Integer);
begin
  DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_COMPOSICAO.Close;
  DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_COMPOSICAO.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_COMPOSICAO.ParamByName('prdc_produto').AsInteger := pProduto;
  DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_COMPOSICAO.Open;
end;


procedure MovimentarEstoqueComposicao(pAcao : string; pProduto: Integer);

var
  objProdutoMov: TProdutoItem;
  vStatus, vSaida: string;
  vSaidaNumero: Integer;
begin
  UClassNotaFiscalRecebida.AbrirQueryListaComposicao(pProduto);

  if (DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_COMPOSICAO.RecordCount > 0) then
  begin
    while not(DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_COMPOSICAO.Eof) do
    begin

      // Alimentar Objeto ProdutoItem para inclusão do registro de Movimentação
      objProdutoMov := TProdutoItem.Create;
      try
        objProdutoMov.PrdmProduto          := DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_COMPOSICAOPRDC_MATERIA_PRIMA.AsInteger;
        objProdutoMov.PrdmOrigemMovimento  := 'NOTA';
        objProdutoMov.PrdmOrigemNumero     := DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_NOTA_FISCAL.AsInteger;
        objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
        objProdutoMov.PrdmQuantidade       := (DMNotaFiscalRecebida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE.AsFloat *
                                              DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_COMPOSICAOPRDC_QUANTIDADE.AsFloat);
        objProdutoMov.PrdmDtLancamento     := getNow();

        if (pAcao = 'I') or (pAcao = 'A') then
        begin
          objProdutoMov.PrdmDtMovimento      := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime;
          objProdutoMov.PrdmTipo             := 'ENT';
          objProdutoMov.PrdmHistorico        := 'ENTRADA REFERENTE A NOTA FISCAL RECEBIDA: '+ DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString +
                                                ' SERIE: ' + DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_SERIE.AsString;
        end;

        // Incluir Movimentação para o Produto (ESTOQUE FISCAL)
        UClassProduto.IncluirMovimentacaoProdutoNF(objProdutoMov, DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida);
      finally
        FreeAndNil(objProdutoMov);
      end;

      DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_COMPOSICAO.Next;
    end;
  end;
end;


function Atualizar_NCM_CEST_Produto(pNota: integer): Boolean;

var

  Query, QueryEdit: TFDQuery;

  vProduto: TProduto;

  vHintNFe: THintWindow;
  vCsosn, vCfop: string;
begin

  //Busco o código do produto

  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                       ');
    Query.SQL.Add('    tb_nota_fiscal_item.nfi_produto,                          ');
    Query.SQL.Add('    tb_nota_fiscal_item.nfi_nota_fiscal,                      ');
    Query.SQL.Add('    tb_nota_fiscal_item.nfi_sequencia,                        ');
    Query.SQL.Add('    tb_nota_fiscal_item.nfi_ncm,                              ');
    Query.SQL.Add('    tb_nota_fiscal_item.nfi_icms_csosn,                       ');
    Query.SQL.Add('    tb_nota_fiscal_item.nfi_cfop,                             ');
    Query.SQL.Add('    tb_ncm.ncm_status                                         ');
    Query.SQL.Add(' from tb_nota_fiscal_item                                     ');
    Query.SQL.Add('    left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id) ');
    Query.SQL.Add('    left outer join tb_produto on (tb_nota_fiscal_item.nfi_empresa = tb_produto.prd_empresa) and (tb_nota_fiscal_item.nfi_produto = tb_produto.prd_id) ');
    Query.SQL.Add('    left outer join tb_ncm on (tb_nota_fiscal_item.nfi_ncm = tb_ncm.ncm_codigo) ');
    Query.SQL.Add(' where                                                        ');
    Query.SQL.Add('   (                                                          ');
    Query.SQL.Add('      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)        ');
    Query.SQL.Add('   and                                                        ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_id = :nfi_nota_fiscal)               ');
    Query.SQL.Add('   and                                                        ');
    Query.SQL.Add('      (tb_nota_fiscal.nf_entrada_saida = ''E'')               ');
    Query.SQL.Add('   )                                                          ');
    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfi_nota_fiscal').AsInteger := pNota;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Query.First;
      while not(Query.Eof) do

      begin

        try


          vHintNFe := TGlobal.GetInstance.MensagemAviso('ATUALIZANDO NFC-E: ' + Query.FieldByName('nfi_nota_fiscal').AsString +

                                                        Space(5) +

                                                        'PRODUTO: ' + Query.FieldByName('nfi_produto').AsString, 10);



          try

            QueryEdit := TFDQuery.Create(nil);

            QueryEdit.Connection := DMBase.fdconBase;

            QueryEdit.Transaction := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;
            QueryEdit.Close;
            QueryEdit.SQL.Clear;
            QueryEdit.SQL.Add(' update TB_NOTA_FISCAL_ITEM               ');

            QueryEdit.SQL.Add(' set NFI_NCM = :NFI_NCM,                  ');
            QueryEdit.SQL.Add('     NFI_CEST = :NFI_CEST                 ');

            if ((TGlobal.GetInstance.EmpCrt = 1) or (TGlobal.GetInstance.EmpCrt = 4)) then
            begin
              QueryEdit.SQL.Add('    ,NFI_ICMS_CSOSN = :NFI_ICMS_CSOSN,    ');
              QueryEdit.SQL.Add('     NFI_ICMS_BC = 0,                     ');
              QueryEdit.SQL.Add('     NFI_ICMS_VALOR = 0,                  ');
              QueryEdit.SQL.Add('     NFI_ICMS_ALIQ = 0,                   ');
              QueryEdit.SQL.Add('     NFI_CFOP = :NFI_CFOP                 ');
              QueryEdit.ParamByName('NFI_ICMS_CSOSN').AsString  := vCsosn;
              QueryEdit.ParamByName('NFI_CFOP').AsString  := vCfop;
            end;

            QueryEdit.SQL.Add(' where (NFI_EMPRESA = :NFI_EMPRESA) and   ');
            QueryEdit.SQL.Add('       (NFI_NOTA_FISCAL  = :NFI_NOTA) and ');
            QueryEdit.SQL.Add('       (NFI_SEQUENCIA = :NFI_SEQUENCIA)   ');
            QueryEdit.ParamByName('NFI_EMPRESA').AsInteger  := TGlobal.GetInstance.EmpId;
            QueryEdit.ParamByName('NFI_NOTA').AsInteger  := Query.FieldByName('nfi_nota_fiscal').AsInteger;
            QueryEdit.ParamByName('NFI_SEQUENCIA').AsInteger  := Query.FieldByName('nfi_sequencia').AsInteger;
            QueryEdit.ParamByName('NFI_NCM').AsString  := vProduto.PrdNCM;
            QueryEdit.ParamByName('NFI_CEST').AsString  := vProduto.PrdProdTributo.PrdtCest;
            QueryEdit.ExecSQL;
          finally
            FreeAndNil(QueryEdit);
          end;


          Result := True;


        finally

          FreeAndNil(vHintNFe);
        end;


        Query.Next;

      end;

    end;
    Query.Close;

  finally
    FreeAndNil(Query);
  end;
end;


//Prod XML importação

procedure IniciarCadastroProdutoXMLImportacao(Acao: string; pAbertura: TParametro);
begin
  DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.StartTransaction;
  DMNotaFiscalRecebida.fdqryTB_PROD_XML_IMP.Close;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryProdutoXMLImportacao(pAbertura);

//    // Copiar Query para Auditar
//    QryAnterior := TFDQuery.Create(nil);
//    QryAnterior.Connection := DMBase.fdconBase;
//    QryAnterior.Transaction := DMNotaFiscalRecebida.fdtrnsProdMarca;
//    QryAnterior.Close;
//    QryAnterior.SQL.Clear;
//    QryAnterior.SQL.Text := DMNotaFiscalRecebida.fdqryTB_MARCA.SQL.Text;
//    QryAnterior.ParamByName('pmar_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//    QryAnterior.ParamByName('pmar_id').AsInteger := pAbertura.pInteger01;
//    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMNotaFiscalRecebida.fdqryTB_PROD_XML_IMP.Edit;
  end;
end;

procedure FinalizarCadastroProdutoXMLImportacao(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin

    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMNotaFiscalRecebida.fdqryTB_PROD_XML_IMP.State in [dsEdit, dsInsert]) then
        DMNotaFiscalRecebida.fdqryTB_PROD_XML_IMP.Post;
    end;

    if (DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Active) then
      DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Commit;
  end;

  if (Botao = 'CAN') then
  begin
    if (DMNotaFiscalRecebida.fdqryTB_PROD_XML_IMP.State in [dsEdit]) then
      DMNotaFiscalRecebida.fdqryTB_PROD_XML_IMP.Cancel;

    if (DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Active) then
      DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Rollback;
  end;

  DMNotaFiscalRecebida.fdqryTB_PROD_XML_IMP.Close;
end;

procedure AbrirQueryProdutoXMLImportacao(pAbertura: TParametro);
begin
  // Abrir Query para manutenção da Nota Fiscal
  DMNotaFiscalRecebida.fdqryTB_PROD_XML_IMP.Close;
  DMNotaFiscalRecebida.fdqryTB_PROD_XML_IMP.ParamByName('pxi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalRecebida.fdqryTB_PROD_XML_IMP.ParamByName('pxi_emitente').AsString := pAbertura.pString01;
  DMNotaFiscalRecebida.fdqryTB_PROD_XML_IMP.ParamByName('pxi_cod_prod_emit').AsString := pAbertura.pString02;
  DMNotaFiscalRecebida.fdqryTB_PROD_XML_IMP.Open;
end;


{ TNotaFiscalRecebida }

class function TNotaFiscalRecebida.AbrirManutencaoNotaFiscalRecebida(
  pAcao: String; pAbertura: TParametro): integer;
var
  Permissao: TPermissao;
begin
  Result := 0;
  if (pAcao <> 'I') and not(pAbertura.pInteger01 >= 1) then
    exit;
  Permissao := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Nota_Fiscal_Recebida');
  if (pAcao = 'I') and not(Permissao.pIncluir = 'S') then
    raise Exception.Create('Usuário não tem permissão para incluir Nota Fiscal.');
  if (pAcao = 'A') and not(Permissao.pAlterar = 'S') then
    raise Exception.Create('Usuário não tem permissão para alterar Nota Fiscal.');
  if (pAcao = 'E') and not(Permissao.pExcluir = 'S') then
    raise Exception.Create('Usuário não tem permissão para excluir Nota Fiscal.');

  if not(UClassRegistroUtilizado.VerificarRegistro('NOTA FISCAL', IntToStr(pAbertura.pInteger01), pAcao)) then
    exit;

  if not(Assigned(FrmManNotaFiscalRecebida)) then
    begin
       FrmManNotaFiscalRecebida := TFrmManNotaFiscalRecebida.Create(nil, pAcao, pAbertura);
    end
    else
    begin
      try
        FrmManNotaFiscalRecebida.ParametroAbertura := pAbertura;
        FrmManNotaFiscalRecebida.Acao := pAcao;
      except
        FrmManNotaFiscalRecebida := TFrmManNotaFiscalRecebida.Create(nil, pAcao, pAbertura);
      end;
    end;

  if (FrmManNotaFiscalRecebida.ShowModal = mrOk) then
      Result := FrmManNotaFiscalRecebida.ParametroAbertura.pInteger01
  else
      Result := 0;
end;

procedure CarregarXMLNovo(pCaminhoXML: string; pXML: String = '');
var
CNPJ_DEST: String;
begin
  // Limpar Dados dos Memory Table e do componente AcbrNFe
  UClassNotaFiscalRecebida.LimparDadosXML;
  // Carregar Arquivo
  if pCaminhoXML <> EmptyStr then
    DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.LoadFromFile(pCaminhoXML)
  else
    DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.LoadFromString(pXML);
  // Se For nota Fiscal
  if (DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Count > 0) then
  begin
    // Carregar Dados Nota Fiscal
    UClassNotaFiscalRecebida.CarregarDadosCabecalhoXML(pCaminhoXML);
    // Carregar Dados Emitente
    UClassNotaFiscalRecebida.CarregarDadosEmitenteXML;
    // Carregar Dados Destinatário
    UClassNotaFiscalRecebida.CarregarDadosDestinatarioXML;

    // bloquear dar entrada em nota com cnpj diferente da empresa logada
    // fechar a tela caso a importação for de CNPJ diferente
    CNPJ_DEST := DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CNPJ_CPF.AsString;
    if (TGlobal.GetInstance.EmpCnpj <> DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CNPJ_CPF.AsString) then
     begin
       UClassNotaFiscalRecebida.LimparDadosXML;
       raise Exception.Create('CNPJ do Destinatário (' + CNPJ_DEST + ') não é igual o da empresa logada! (' + TGlobal.GetInstance.EmpCnpj + ') ' + sLineBreak + 'Não é possivel importar XML - VERIFIQUE');
     end;
    // Carregar Itens
    UClassNotaFiscalRecebida.CarregarItensXML;
    // Carregar Dados Financeiro
    UClassNotaFiscalRecebida.CarregarFinanceiro;
  end
  else // Se Não for verifica se é CTe
  begin
    if pCaminhoXML <> EmptyStr then
      DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.LoadFromFile(pCaminhoXML)
    else
      DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.LoadFromString(pXML);
    if (DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Count > 0) then
    begin
      // Carregar Dados Nota Fiscal
      UClassNotaFiscalRecebida.CarregarDadosCabecalhoXMLCTe(pCaminhoXML);
      // Carregar Dados Emitente
      UClassNotaFiscalRecebida.CarregarDadosEmitenteXMLCTe;
      // Carregar Dados Tomador
      UClassNotaFiscalRecebida.CarregarDadosTomadorXMLCTe();
      // Carregar Dados Destinatário
      UClassNotaFiscalRecebida.CarregarDadosDestinatarioXMLCTe;
      // Carregar Dados Remetente
      UClassNotaFiscalRecebida.CarregarDadosRemetenteXMLCTe;
      // Carregar Dados Recebedor
      UClassNotaFiscalRecebida.CarregarDadosRecebedorXMLCTe;
      // Carregar Dados Expedidor
      UClassNotaFiscalRecebida.CarregarDadosExpedidorXMLCTe;
      // Carregar Itens
      UClassNotaFiscalRecebida.CarregarItemCTe;
    end
    else
      raise Exception.Create('XML não pertence a uma NF-e ou um CT-e válido - VERIFIQUE');
  end;
end;

end.

