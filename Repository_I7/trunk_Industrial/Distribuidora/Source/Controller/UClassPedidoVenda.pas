unit UClassPedidoVenda;

interface

uses UClassGlobal, UDMPedidoVenda, System.SysUtils, FireDAC.Comp.Client, UDMBase, DB, UClassAuditoria, Vcl.Controls, RDPrint, UClassProduto,
     UClassCliente, UClassRecebimento, UClassNaturezaOperacao, UDMNotaFiscalEmitida, UClassNotaFiscalEmitida, UClassBoleto, UDMConferePedidoTablet,
     Vcl.Dialogs, UClassGrade, UDMProduto, System.Math, System.IniFiles, Vcl.Forms, ACBrDFeUtil, frxClass;

type
    TProdutoPedidoVenda = Class
  Protected
    FPpvEmpresa          : Integer;
    FPpvIdPedido         : Integer;
    FPpvSequencia        : Integer;
    FPpvProduto          : Integer;
    FPpvUNVenda          : string;
    FPpvValorUnitario    : Currency;
    FPpvValorDesconto    : Currency;
    FPpvValorTotal       : Currency;
    FPpvValorAcrescimo   : currency;
    FPpvValorFrete       : Currency;
    FPpvQtdFrete         : Currency;
    FPpvGrade            : Integer;
    FPpvSubTotal         : Currency;
    FPpvValorComissao    : Currency;
    FPpvDescricao        : String;
    FPpvDesconto         : Currency;
    FPpvAcrescimo        : Currency;
    FPpvComissao         : Currency;
    FPpvFrete            : Currency;
    FPpvFatorConversao   : String;
    FPpvQtdConversao     : Currency;
    FPpvTipoProduto      : String;
    FPpvValorUnitarioNF  : Currency;
    FPpvValorTotalNF     : Currency;
    FPpvSelecionado      : string;
    FPpvDescontoRateado  : Currency;
    FPpvAcrescimoRateado : Currency;
    FPpvTipoDesconto     : string;
    FPpvTipoAcrescimo    : string;
    FPpvMetragem         : Currency;
    FPpvPesoBruto        : Currency;
    FPpvPesoLiquido      : Currency;
    FPpvTabelaPreco      : Integer;
    FPpvTipoTabelaPreco  : string;
    FPpvTabPrecoDescAcre : Currency;

  Published
    property PpvEmpresa          : Integer   read FPpvEmpresa            write FPpvEmpresa             ;
    property PpvIdPedido         : Integer   read FPpvIdPedido           write FPpvIdPedido            ;
    property PpvSequencia        : Integer   read FPpvSequencia          write FPpvSequencia           ;
    property PpvProduto          : Integer   read FPpvProduto            write FPpvProduto             ;
    property PpvUNVenda          : string    read FPpvUNVenda            write FPpvUNVenda             ;
    property PpvValorUnitario    : Currency  read FPpvValorUnitario      write FPpvValorUnitario       ;
    property PpvValorDesconto    : Currency  read FPpvValorDesconto      write FPpvValorDesconto       ;
    property PpvValorTotal       : Currency  read FPpvValorTotal         write FPpvValorTotal          ;
    property PpvValorAcrescimo   : currency  read FPpvValorAcrescimo     write FPpvValorAcrescimo      ;
    property PpvValorFrete       : Currency  read FPpvValorFrete         write FPpvValorFrete          ;
    property PpvQtdFrete         : Currency  read FPpvQtdFrete           write FPpvQtdFrete            ;
    property PpvGrade            : Integer   read FPpvGrade              write FPpvGrade               ;
    property PpvSubTotal         : Currency  read FPpvSubTotal           write FPpvSubTotal            ;
    property PpvValorComissao    : Currency  read FPpvValorComissao      write FPpvValorComissao       ;
    property PpvDescricao        : String    read FPpvDescricao          write FPpvDescricao           ;
    property PpvDesconto         : Currency  read FPpvDesconto           write FPpvDesconto            ;
    property PpvAcrescimo        : Currency  read FPpvAcrescimo          write FPpvAcrescimo           ;
    property PpvComissao         : Currency  read FPpvComissao           write FPpvComissao            ;
    property PpvFrete            : Currency  read FPpvFrete              write FPpvFrete               ;
    property PpvFatorConversao   : string    read FPpvFatorConversao     write FPpvFatorConversao      ;
    property PpvQtdConversao     : currency  read FPpvQtdConversao       write FPpvQtdConversao        ;
    property PpvTipoProduto      : string    read FPpvTipoProduto        write FPpvTipoProduto         ;
    property PpvValorUnitarioNF  : Currency  read FPpvValorUnitarioNF    write FPpvValorUnitarioNF     ;
    property PpvValorTotalNF     : Currency  read FPpvValorTotalNF       write FPpvValorTotalNF        ;
    property PpvSelecionado      : String    read FPpvSelecionado        write FPpvSelecionado         ;
    property PpvDescontoRateado  : Currency  read FPpvDescontoRateado    write FPpvDescontoRateado     ;
    property PpvAcrescimoRateado : Currency  read FPpvAcrescimoRateado   write FPpvAcrescimoRateado    ;
    property PpvTipoDesconto     : string    read FPpvTipoDesconto       write FPpvTipoDesconto        ;
    property PpvTipoAcrescimo    : string    read FPpvTipoAcrescimo      write FPpvTipoAcrescimo       ;
    property PpvMetragem         : Currency  read FPpvMetragem           write FPpvMetragem            ;
    property PpvPesoBruto        : currency  read FPpvPesoBruto          write FPpvPesoBruto           ;
    property PpvPesoLiquido      : Currency  read FPpvPesoLiquido        write FPpvPesoLiquido         ;
    property PpvTabelaPreco      : Integer   read FPpvTabelaPreco        write FPpvTabelaPreco         ;
    property PpvTipoTabelaPreco  : string    read FPpvTipoTabelaPreco    write FPpvTipoTabelaPreco     ;
    property PpvTabPrecoDescAcre : Currency  read FPpvTabPrecoDescAcre   write FPpvTabPrecoDescAcre    ;
  End;

type
    TPedidoVendaConfigLocal = Class
  Protected
    FConfTodosPedidos : string;
    FConfFiltrarUsuario: string;
    FConfVendedor: Integer;

    property ConfTodosPedidos   : string read FConfTodosPedidos   write FConfTodosPedidos;
    property ConfFiltrarUsuario : string read FConfFiltrarUsuario   write FConfFiltrarUsuario;
    property ConfVendedor       : integer read FConfVendedor   write FConfVendedor;
  End;

  procedure AbrirQueryLista(pConsignado : string = 'N');
  procedure FecharQueryLista();
  procedure AbrirQuery(pAbertura: TParametro);
  procedure FiltrarQueryPedidoVenda(pStatus, pTipoData, pPedidoCliente, pPedidoVendedor, pCodigoPedido, pCliente, pVendedor, pNatOp, pFormaPagto, pTipoFrete, pTransportador, pProduto: string; pDataInicial, pDataFinal: TDate; pConsignado: string = 'N');
  procedure FiltrarQueryNFCe(pStatus, pCodigoPedido, pNFCe, pCliente, pVendedor, pProduto: string; pDataInicial, pDataFinal: TDate);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure CalcularValorPedidoVenda(Acao: string);
  procedure CalcularValorRecebido();
  procedure AtualizaStatusRecepcaoPedido(pIdRecepcao, pIdVendedor : integer; pStatus: string; pTransacao : TFDTransaction);
  function ExisteMovimentacaoRecebimentoCriado(var msg: string): Boolean;
  function DuplicarPedidoVenda(pIdPedido: Integer): Integer;
  procedure LimparDadosLiberacao(pPedido: integer);

  // Movimentação de Caixa
  procedure LancarMovimentacaoCaixa();
  procedure AbrirQueryImpressao(pCarga, pCodInicio, pCodFim: integer; pAjuste: currency = -1);
  procedure FecharQueryImpressao;
  procedure AbrirQueryImpressaoItens(pPedido: integer);
  procedure AbrirQueryImpressaoItensGrade(pPedido, pProduto: integer);
  procedure FecharQueryImpressaoItens;
  procedure ImprimirPedido(pCarga, pCodInicio, pCodFim: integer; pAjuste: Currency = -1);
  procedure ImprimirOrdemProducao(pPedido: integer);
  procedure CalcularDescontoPedido(pTipo: string; pValor: Currency);
  procedure CalcularAcrescimoPedido(pTipo: string; pValor: Currency);
  procedure CalcularFretePedido(pValor: Currency);
  procedure RatearDescontoPedidoItem(pPedido: Integer; pValor: Currency);
  procedure RatearAcrescimoPedidoItem(pPedido: Integer; pValor: Currency);
  procedure RatearFretePedidoItem(pPedido: Integer; pValor: Currency);
  procedure RetornarDadosPesquisaPedidoVenda(pPedido: integer);
  procedure AtualizarCargaPedido(pPedido, pTransportador, pTipoFrete, pCarga, pOrdem: Integer; pStatus, pPlaca, pPlacaUF, pRNTRC: string; pDtSaida: TDate; pTransacao: TFDTransaction);

  // Itens
  procedure AbrirQueryItem(pAbertura: TParametro);
  procedure AbrirQueryItemEntrega(pAbertura: TParametro);
  procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
  procedure IniciarCadastroItemEntrega(Acao: string; pAbertura: TParametro);
  function VerificaExistenciaProduto(pPedido, pProduto: integer; pUN: String): Boolean;
  procedure AbrirQueryListaItens(pAberturaItem : TParametro);
  procedure AtualizarQueryListaItens(pAberturaItem : TParametro);
  function VerificarItemEstoqueZerado(pPDV: integer): Boolean;
  procedure ExcluirPedidoVendaItem(pPedido: integer);
  procedure RacalcularItensPedido(pDescAcres: Boolean);

  procedure FiltrarQueryItem(pCodBarras: String; NrVenda : Integer);
  procedure LimparFiltroItem(sqlPadrao : string);
  function CancelaItem : Boolean;
  procedure GuardaSQLPadrao;
  //Método para inclusão do item no pedido pela CONFERÊNCIA.
  procedure IncluirItem(Qtd_Digitada : Currency; pObjProduto: TProdutoPedidoVenda);
  procedure RatearOutrasDespesasAcessorias();  //Rateia o valor de outras despesas da capa para os itens sem somar no total do item.
  procedure CalculaDespesaAcessoria();

  //procedure AtualizarQueryListaItens(pAberturaItem: TParametro);
  procedure FecharQueryListaItens();
  procedure FinalizarCadastroItem(Botao, Acao, Origem: string);
  procedure FinalizarCadastroItemEntrega(Botao, Acao: string);
  function SequencialPedidoItens(pPedido: Integer): Integer;
  function SequencialPedidoItensEntrega(pPedido, pSeqProduto: Integer): Integer;
  procedure CalcularValorPedidoItem(Acao, Origem: string; pRecalculando: string = 'N');
  procedure CalcularValorPedidoItemExportacaoRecepcao(Acao: string);
  procedure CalcularSaldoFlexItem(Acao: string);
  procedure CalcularSaldoFlexItemNovo(Acao: string);
  function RetornarQueryPesquisaPedidoVenda(): TFDQuery;
  procedure FecharQueryPesquisaPedidoVenda();
  procedure CarregarDadosFormaPagtoItem();

  // Grade
  procedure AbrirQueryListaGradesItem(pAberturaItem : TParametro);
  procedure FecharQueryListaGradesItem();
  procedure AbrirQueryListaGrades(pAbertura: TParametro);
  procedure FecharQueryListaGrades();
  procedure AbrirPesquisaGrades();
  procedure FecharPesquisaGrades();
  function SequencialPedidoItensGrade(pPedido, pItem: Integer): Integer;
  function RetornaQtdeGrade(pPedido, pItem, pGrade: Integer): Currency;
  procedure CalcularQtdeItem();
  procedure ExcluirGradesPedido(pPedido: Integer; pItem: Integer = 0);
  procedure IncluirGradesItemPedido();

  // Faturamento
  procedure AlterarSelecaoItens(pPDV: Integer; pSelecionar: string);
  procedure CalcularValorNotaFiscal(pPedido: Integer; pAjuste: Currency; pDestacaDescAcresc: string);
  procedure MovimentarEstoque(pAcao : string);

  // Lançar Movimentação Plano de Contas
  procedure LancarMovimentacaoPlanoContas();

  // Gerar Nota Fiscal
  procedure GerarNotaFiscal();
  procedure ExcluirNotaFiscal(pNotaFiscal: Integer);
  procedure GerarItensNotaFiscal();

  // Financeiro
  procedure AbrirQueryListaRecebimentos(pPDV: integer);
  procedure AtualizarQueryListaRecebimentos(pPDV: integer);
  procedure FecharQueryListaRecebimentos();
  procedure GerarFinanceiro();
  procedure ExcluiFinanceiro(pCancelarExcluir: String);
  procedure GerarBoletos(pBoletoConf: integer; pImprimirBoleto: Boolean = True);

  // Abrir Query Mov. Contas
  procedure AbrirQueryMovPlanoContas();
  procedure FecharQueryMovPlanoContas();

  //Relatórios
  procedure AbrirQueryRelatorioPedido(pTipoData,
                                      pStatus,
                                      pQuebra: String;
                                      pDataInicial,
                                      pDataFinal : TDate;
                                      pFormaPgto,
                                      pVendedor,
                                      pCliente,
                                      pNatOperacao,
                                      pGrupoCliente: integer);

  procedure AbrirQueryRelVendasProdutos(pSistema, pStatus, pFiltro, pGrupo, pSubGrupo, pMarca, pProduto,
                                        pCliente, pVendedor, pCidade, pEstado, pNatOp, pOrdem, pGrupoCliente, pRedeCliente,
                                        pBairroCliente, pPisCofins, pQualCusto, pRegiao, pFilPed, pFilPre, pFilECF, pFilNFc: string;
                                        pDataInicial, pDataFinal: TDate);

  procedure AbrirQueryRelatorioVendaGrupoCliente(pCliente, pGrupoCliente: string; pDataInicial, pDataFinal : TDate);
  procedure AbrirQueryEtqPedido(pPedido: integer);

  procedure AbrirQueryRelProdutosVendidos(pSistema, pStatus, pFiltro, pGrupo, pSubGrupo, pMarca, pProduto,
                                          pCliente, pVendedor, pCidade, pEstado, pNatOp, pOrdem, pGrupoCliente, pRedeCliente,
                                          pBairroCliente, pPisCofins, pQualCusto, pRegiao, pFilPed, pFilPre, pFilECF, pFilNFc: string;
                                          pDataInicial, pDataFinal: TDate);

  procedure FecharQueryRelatorioPedido;
  procedure FecharQueryRelVendasProdutos;
  procedure FecharQueryRelVendasProdutositens;
  procedure FecharQueryRelatorioVendaGrupoCliente;
  procedure FecharQueryEtqPedido();
  procedure FecharQueryRelProdutosVendidos;

  // Importação do Pedido de Compra de outra empresa
  procedure AbrirQueryImportarCompra(pEmpresa, pCompra: Integer);
  procedure AbrirQueryImportarCompraItem(pEmpresa, pCompra: Integer);
  procedure FecharQueryImportarCompra();
  procedure CarregarItensPedido();
  procedure ImportarItensCompra(pParametroAbertura: TParametro);
  procedure CarregarDadosProduto();

  // Relatorio Separação de Pedidos
  procedure AlterarSelecaoPedidosRelSeparacao(pValor: string);
  procedure AbrirQueryRelSeparacaoPedidosSel(pRegiao, pVendedor, pCidade: Integer; pDataInicial, pDataFinal: TDate);
  procedure FecharQueryRelSeparacaoPedidoSel();
  procedure AbrirQueryRelSeparacaoPedidoImprimir();
  procedure FecharQueryRelSeparacaoPedidoImprimir();

  //Configuraçãoes padrão do pedido de venda
  procedure AbrirQueryConf();
  procedure FecharQueryConf();
  procedure IniciarCadastroConf();
  procedure FinalizarCadastroConf(Botao: string);
  procedure CarregarConfiguracaoIni();

  procedure AbrirQueryPermissaoUsuario();
  procedure FecharQueryPermissaoUsuario();

  //Desconto
  function RetornarValorAplicarDesc(pPedido: Integer): Currency;

  // Ordens de Produção
  procedure AbrirQueryOP(pPedidoVenda: Integer);
  procedure FecharQueryOP();
  procedure GerarOrdensProducao();
  procedure IncluirOrdemProducao();

  //procedure ImprimePedidoFast(pPedido_Inicial, pPedido_Final: integer; pCarga: integer; pAjuste: Currency = -1; pModelo: string = '');
  procedure ImprimePedidoFast(pPedido_Inicial, pPedido_Final: integer; pCarga: integer; pAjuste: Currency = -1; pModelo: string = ''; pReduzido: string = 'N');

  procedure AbrirQueryImpressaoPedidoMestreFast(pPedido_Inicial, pPedido_Final: Integer; pCarga: Integer; pAjuste: Currency = -1);
  procedure AbrirQueryImpressaoPedidoDetalheFast(pPedido: Integer);
  procedure AbrirQueryImpressaoPedidoFinanceiroFast(pPedido: Integer);
  procedure FecharQueryImpressaoPedidoMestreFast;
  procedure FecharQueryImpressaoPedidoDetalheFast;
  procedure FecharQueryImpressaoPedidoFinanceiroFast;

  //Localização Geográfica
  procedure AbrirQueryLocalizacaoGeografica(pIdPedidoVenda, pIdVendedor : integer);
  procedure FecharQueryLocalizacaoGeografica;

  //Etiquetas
  procedure AbrirQueryListaItensEtiquetas(pPedido: integer);
  procedure AbrirQueryPedidoVendaEtiquetas(pPedido: Integer);
  procedure AtualizarQuantidadeItemEtiqueta(pPedido: integer);
  procedure AtualizarQuantidadeItemEtiquetaCX(pPedido: integer);
  procedure FecharQueryListaItensEtiquetas();
  procedure FecharQueryPedidoVendaEtiquetas();

  //Selecionar Pedidos
  procedure AbrirQuerySelecionarPedidos(pDataInicial, pDataFinal: TDate);
  procedure AbrirQuerySelecionarItensPedidos(pDataInicial, pDataFinal: TDate);
  procedure FecharQuerySelecionarPedidos();
  procedure FecharQuerySelecionarItensPedidos();
  procedure AlterarSelecaoPedidos(pValor: string);
  procedure AbrirQueryPedidosSelecionados(pOrdem: integer);
  procedure DesmarcarTodasImpressoes(pTransacao: TFDTransaction; pEmpresa: integer = 0);
  procedure DesmarcarTodosPedidosSelecionados(pTransacao: TFDTransaction; pEmpresa: integer = 0);

  procedure RecalcularComissao(pComissao: Currency);

  procedure AbrirQueryListaNFCe();
  procedure FecharQueryListaNFCe();
  procedure AbrirQueryConfNFCe(pAbertura: TParametro);
  procedure GerandoNFCe();
  function RetornarNumeroNotaFiscal(pPedido: integer): Integer;
  function VerificaSeExisteNotaFiscal(pNF: integer): Integer;

  // Configuração NFCe
  procedure CarregarConfigNFCe();

  function RetornarValorDesconto(pPedido: integer; pTipo: string): Currency;

  //Intermediador
  procedure AbrirQueryListaIntermediador;

  //FormaPgto Liberada
  procedure AbrirQueryListaFormaPgtoLiberada();
  function VerificaSeExisteFormaPgtoLiberada(pCodigo: Integer): Boolean;
  procedure InserirTabelaFormaPgtoLiberada(pCodigo: integer);
  procedure ArredondarValorNotaFiscal(pValorDif: Currency = 0);

  function RetornarStatusPedido(pPedido: integer): string;
  procedure RecalcularFreteNFe(pNota: integer);

  //Separador
  procedure AbrirQueryListaSeparador();

  function VerificaPedidoFatCarga(pCodigo: Integer): Boolean;

  procedure RetornarProdutosConsignado(pVendedor, pNatureza: Integer; pDataInicial, pDataFinal: TDate);

  var
  // Querys para Lançar a Auditoria
    vValorAplicavel: Currency;
    sqlPadraoLista, vSqlPadraoPesquisaProduto: string;
    QryAnterior, QryNovo: TFDQuery;
    vHint: THintWindow;
    vNotaFiscal: Integer;
    QryItemAnterior, QryItemNovo: TFDQuery;
    vAcaoManutencao: string; // Variavel que vai controlar a Ação do formulario de Manutenção
                             // Importante para verificar se Manutenção Abriu como Edição grava Auditoria dos Itens
    vPedidoConf: TPedidoVendaConfigLocal; //Configuração do Ini, pois, aqui é individual
    vRecalculando: string; //Saber se esta recalculando o pedido de venda
    QryAnteriorConf, QryNovoConf: TFDQuery;
implementation

uses UDMBoleto, UClassNCM, UClassCFOP, UDMEmpresa, UManNotaFiscalEmitida,
  UClassNCMGrupo, UClassCaixa, UClassMovimentoCaixa, UClassOrdemProducao,
  UDMOrdemProducao, UClassMovimentoConta, UClassFormaPagto, UClassVendedor, UClassTabelaPreco, UClassRegistroUtilizado;


procedure AbrirQueryConf();
begin
  DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG.Close;
  DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG.ParamByName('pvc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG.Open;
end;

procedure FecharQueryConf();
begin
  DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG.Close;
end;

procedure AbrirQueryPermissaoUsuario();
begin
  DMPedidoVenda.fdqryLISTA_PERMISSAO_USU.Close;
  DMPedidoVenda.fdqryLISTA_PERMISSAO_USU.ParamByName('usu_id').AsInteger := TGlobal.GetInstance.UsuId;
  DMPedidoVenda.fdqryLISTA_PERMISSAO_USU.Open;
end;

procedure FecharQueryPermissaoUsuario();
begin
  DMPedidoVenda.fdqryLISTA_PERMISSAO_USU.Close;
end;

procedure IniciarCadastroConf();
begin
  // Abrir Query Configuração
  UClassPedidoVenda.AbrirQueryConf;
  // Se não encontrar registro inclui um registro de configuração
  if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG.RecordCount = 0) then
  begin
    vAcaoConf := 'I';
    DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG.Insert;
    DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_PEDIDO_VENDA_CONFIG');
  end
  else // Se encontrar coloca em edição
  begin
    DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG.Edit;
    vAcaoConf := 'A';
    // Copiar Query para Auditar
    QryAnteriorConf := TFDQuery.Create(nil);
    QryAnteriorConf.Connection := DMBase.fdconBase;
    QryAnteriorConf.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    QryAnteriorConf.Close;
    QryAnteriorConf.SQL.Clear;
    QryAnteriorConf.SQL.Text := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG.SQL.Text;
    QryAnteriorConf.ParamByName('pvc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnteriorConf.Open;
  end;
end;

procedure FinalizarCadastroConf(Botao: string);
begin
  if (Botao = 'CON') then
  begin
    // Gravar Auditoria
    QryNovoConf := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG;
    UClassAuditoria.AuditarQuery('TB_PEDIDO_VENDA_CONFIG',
                                 'PEDIDO VENDA CONFIG',
                                 DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_EMPRESA.AsString,
                                 'CONFIGURACAO PEDIDO COMPRA',
                                 vAcaoConf,
                                 getNow,
                                 QryAnteriorConf,
                                 QryNovoConf,
                                 DMPedidoVenda.fdtrnsPedidoVenda,
                                 TGlobal.GetInstance.UsuId);
    // Gravar configuração
    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG.State in [dsEdit, dsInsert]) then
    DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG.Post;
    // Comitar e fechar Transação
    if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
      DMPedidoVenda.fdtrnsPedidoVenda.Commit;
  end
  else
  if (Botao = 'CAN') then
  begin
    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG.State in [dsEdit]) then
      DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG.Cancel;
    if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
      DMPedidoVenda.fdtrnsPedidoVenda.Rollback;
  end;
  DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIG.Close;
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure AbrirQueryLista(pConsignado : string = 'N');
var
  SqlPadrao: String;
  vVendedor: TVendedor;
begin
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Close;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Clear;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' select                                                                                 ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_empresa,                                                        ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_id,                                                             ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_dt_emissao,                                                     ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_cliente,                                                        ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_vendedor,                                                       ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_dt_lancamento,                                                  ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_observacao,                                                     ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_usuario,                                                        ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_sub_total,                                                      ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_valor_total,                                                    ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_valor_desconto,                                                 ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_valor_acrescimo,                                                ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_status,                                                         ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_forma_pagamento,                                                ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_valor_comissao,                                                 ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_valor_comissao_supervisor,                                      ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_cod_ped_cliente,                                                ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_cod_ped_vendedor,                                               ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_dt_faturamento,                                                 ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_dt_entrega,                                                     ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_ajuste,                                                         ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_comissao,                                                       ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_tipo_frete,                                                     ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_transportador,                                                  ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_destacar_transp,                                                ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_limite_credito,                                                 ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_limite_disponivel,                                              ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_limite_utilizado,                                               ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_dt_saida,                                                       ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_peso_liquido,                                                   ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_peso_bruto,                                                     ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_metragem_cubica,                                                ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_volume,                                                         ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_total_nota,                                                     ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_nota_fiscal,                                                    ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_recepcao_pedido,                                                ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_valor_receber_avista,                                           ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_valor_receber_aprazo,                                           ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_valor_recebido_dinheiro,                                        ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_valor_recebido_cartao,                                          ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_valor_recebido_cheque,                                          ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_valor_recebido_credito,                                         ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_valor_total_recebido,                                           ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_natureza_operacao,                                              ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_valor_imposto,                                                  ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_tabela_preco,                                                   ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_acresc_desc_nf,                                                 ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_tipo_desconto,                                                  ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_desconto,                                                       ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_valor_desc_rat,                                                 ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_conferente,                                                     ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_embalador,                                                      ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_pedido_tablet,                                                  ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_carga,                                                          ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_placa,                                                          ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_placa_uf,                                                       ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_rntrc,                                                          ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_carga_ordem,                                                    ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_caixa,                                                          ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_ordem_servico,                                                  ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_usuario_liberacao,                                              ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_dt_liberacao,                                                   ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_senha_liberacao,                                                ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_dt_cancelamento,                                                ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_desp_acessoria,                                                 ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_tipo_acrescimo,                                                 ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_acrescimo,                                                      ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_valor_custo_medio,                                              ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_saldo_flex,                                                     ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_preco_venda_custo,                                              ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_calculo_dollar_net,                                             ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_supervisor,                                                     ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_relato_cliente,                                                 ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_relato_tecnico,                                                 ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_rsocial_nome,                                                   ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_fantasia_apelido,                                               ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_endereco,                                                       ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_numero,                                                         ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_bairro,                                                         ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_cidade,                                                         ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_cnpj_cpf,                                                       ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_ie_rg,                                                          ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_telefone,                                                       ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_uf,                                                             ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_cep,                                                            ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_dt_embalagem,                                                   ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_forma_pagto.fpg_descricao,                                                       ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_vendedor.vdr_rsocial_nome,                                                       ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    supervisor.vdr_fantasia_apelido as sup_rsocial_nome,                                ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_cliente.cli_rsocial_nome,                                                        ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_natureza_operacao.nop_descricao,                                                 ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_nota_fiscal.nf_numero,                                                           ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_regiao.reg_id,                                                                   ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_cidade.cid_nome,                                                                 ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_regiao.reg_descricao,                                                            ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_cliente_rede.clir_descricao,                                                     ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_colaborador.col_apelido,                                                         ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_colaborador2.col_apelido as col_apelido2,                                        ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    (select sum(tb_pedido_venda_item.pevi_quantidade)                                   ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('     from tb_pedido_venda_item                                                          ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('     where                                                                              ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('         (tb_pedido_venda_item.pevi_empresa = tb_pedido_venda.pev_empresa)              ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('       and                                                                              ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('         (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda.pev_id)              ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    ) as pev_qtde_itens,                                                                ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    (select count(*)                                                                    ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('     from tb_recebimento                                                                ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('     where                                                                              ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('         (tb_recebimento.rec_empresa = tb_pedido_venda.pev_empresa)                     ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('       and                                                                              ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('         (tb_recebimento.rec_origem = ''VENDA'')                                        ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('       and                                                                              ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('         (tb_recebimento.rec_cliente = tb_pedido_venda.pev_cliente)                     ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('       and                                                                              ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('         (tb_recebimento.rec_id_origem = tb_pedido_venda.pev_id)                        ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    ) as pev_recebimento,                                                               ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_cod_tecnico,                                                    ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_tecnico.tec_apelido,                                                             ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_transportador.transp_rsocial_nome                                                ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' from tb_pedido_venda                                                                   ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('   left outer join tb_cliente on (tb_pedido_venda.pev_empresa = tb_cliente.cli_empresa) and (tb_pedido_venda.pev_cliente = tb_cliente.cli_id)       ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id)                                                                          ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regiao.reg_id)                                                                          ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('   left outer join tb_vendedor on (tb_pedido_venda.pev_empresa = tb_vendedor.vdr_empresa) and (tb_pedido_venda.pev_vendedor = tb_vendedor.vdr_id)   ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('   left outer join tb_cliente_rede on (tb_cliente.cli_empresa = tb_cliente_rede.clir_empresa) and (tb_cliente.cli_rede = tb_cliente_rede.clir_id)   ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('   left outer join tb_vendedor supervisor on (tb_pedido_venda.pev_empresa = supervisor.vdr_empresa) and (tb_pedido_venda.pev_supervisor = supervisor.vdr_id)        ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('   left outer join tb_forma_pagto on (tb_pedido_venda.pev_empresa = tb_forma_pagto.fpg_empresa) and (tb_pedido_venda.pev_forma_pagamento = tb_forma_pagto.fpg_id)   ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('   left outer join tb_natureza_operacao on (tb_pedido_venda.pev_empresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_venda.pev_natureza_operacao = tb_natureza_operacao.nop_id) ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('   left outer join tb_nota_fiscal on (tb_pedido_venda.pev_empresa = tb_nota_fiscal.nf_empresa) and (tb_pedido_venda.pev_nota_fiscal = tb_nota_fiscal.nf_id)         ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('   left outer join tb_colaborador on (tb_pedido_venda.pev_empresa = tb_colaborador.col_empresa) and (tb_pedido_venda.pev_separador = tb_colaborador.col_id)         ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('   left outer join tb_colaborador tb_colaborador2 on (tb_pedido_venda.pev_empresa = tb_colaborador2.col_empresa) and (tb_pedido_venda.pev_separador_deposito = tb_colaborador2.col_id)         ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('   left outer join tb_tecnico on (tb_pedido_venda.pev_empresa = tb_tecnico.tec_empresa) and (tb_pedido_venda.pev_cod_tecnico = tb_tecnico.tec_id)                   ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('   left outer join tb_transportador on (tb_pedido_venda.pev_empresa = tb_transportador.transp_empresa) and (tb_pedido_venda.pev_transportador = tb_transportador.transp_id) ');

  if (vPedidoConf.ConfTodosPedidos = 'N') then
  begin
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('where                                                                ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('   (                                                                 ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('      (tb_pedido_venda.pev_empresa = :pev_empresa)                   ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('   and                                                               ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('      (tb_pedido_venda.pev_status in (''A'', ''O'', ''B''))          ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('   and                                                               ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('      (coalesce(tb_pedido_venda.pev_origem, ''NFE'') <> ''NFCE'')    ');

    if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (coalesce(tb_pedido_venda.pev_consignado, ''N'') = ' + QuotedStr(pConsignado) + ') ');

    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('   )                                                                 ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('order by tb_pedido_venda.pev_id desc                                 ');
  end
  else
  begin
    if not(TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
      vVendedor := UClassVendedor.RetornarDadosVendedor(0, TGlobal.GetInstance.UsuNome);

    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' where (tb_pedido_venda.pev_empresa = :pev_empresa )                                    ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (coalesce(tb_pedido_venda.pev_origem, ''NFE'') <> ''NFCE'')                        ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_dt_emissao = current_date)                                    ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_status <> ''C'')                                              ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_status <> ''C'')                                              ');

    if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (coalesce(tb_pedido_venda.pev_consignado, ''N'') = ' + QuotedStr(pConsignado) + ') ');

    if not(TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_vendedor = ' + QuotedStr(IntToStr(vVendedor.VdrId)) + ') ');

    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' order by tb_pedido_venda.pev_id desc');
  end;

  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlmovpedido.txt');

  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.ParamByName('pev_empresa').AsInteger := TGlobal.FInstance.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Open();
end;

procedure FecharQueryLista();
begin
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Close;
  if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
    DMPedidoVenda.fdtrnsPedidoVenda.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir Query Lista Itens
  UClassPedidoVenda.AbrirQueryListaItens(pAbertura);

  UClassPedidoVenda.AbrirQueryListaGrades(pAbertura);

  // Abrir Query Recebimentos
  UClassPedidoVenda.AbrirQueryListaRecebimentos(pAbertura.pInteger01);

  //Abrur a Query de Configuração
  UclassPedidoVenda.AbrirQueryConf;

  //Abrir Pemissão de Usuário
  UclassPedidoVenda.AbrirQueryPermissaoUsuario();

  // Abrir todas Querys Lookups Necessárias
  UclassPedidoVenda.AbrirQueryListaIntermediador();

  // Abrir todas Querys Lookups Necessárias
  UclassPedidoVenda.AbrirQueryListaSeparador;

  // Abrir Query para manutenção da Pedido
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Close;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA.ParamByName('pev_id').AsInteger := pAbertura.pInteger01;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Open;

  // Abrir Query Lista OPs
  UClassPedidoVenda.AbrirQueryOP(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);

  //Abrir Query Localização Geográfica.
  UclassPedidoVenda.ABrirQueryLocalizacaoGeografica(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_RECEPCAO_PEDIDO.AsInteger, DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsInteger);
end;

procedure AbrirQueryListaItens(pAberturaItem : TParametro);
begin
  // Abrir Query Pedido Itens
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Close;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.ParamByName('pevi_pedido_venda').AsInteger := pAberturaItem.pInteger01;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Open();

  // Abrir Query Pedido Itens Entregues
  DMPedidoVenda.fdqryLISTA_PED_VENDA_ITEM_ENTREGUE.Close;
  DMPedidoVenda.fdqryLISTA_PED_VENDA_ITEM_ENTREGUE.ParamByName('peve_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_PED_VENDA_ITEM_ENTREGUE.ParamByName('peve_pedido_venda').AsInteger := pAberturaItem.pInteger01;
  DMPedidoVenda.fdqryLISTA_PED_VENDA_ITEM_ENTREGUE.Open();
end;

procedure AtualizarQueryListaItens(pAberturaItem : TParametro);
begin
  // Abrir Query Pedido Itens
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.ParamByName('pevi_pedido_venda').AsInteger := pAberturaItem.pInteger01;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh();
  // Abrir Query Pedido Itens Entregues
  DMPedidoVenda.fdqryLISTA_PED_VENDA_ITEM_ENTREGUE.ParamByName('peve_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_PED_VENDA_ITEM_ENTREGUE.ParamByName('peve_pedido_venda').AsInteger := pAberturaItem.pInteger01;
  DMPedidoVenda.fdqryLISTA_PED_VENDA_ITEM_ENTREGUE.Refresh();
end;

procedure FecharQueryListaItens();
begin
  // Fechar Query Pedido Itens
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Close;
  // Fechar Query Pedido Itens Entregue
  DMPedidoVenda.fdqryLISTA_PED_VENDA_ITEM_ENTREGUE.Close;
end;

procedure FiltrarQueryPedidoVenda(pStatus, pTipoData, pPedidoCliente, pPedidoVendedor, pCodigoPedido, pCliente, pVendedor, pNatOp, pFormaPagto, pTipoFrete, pTransportador, pProduto: string; pDataInicial, pDataFinal: TDate; pConsignado: string = 'N');
var
  SqlPadrao: String;
begin
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Close;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Clear;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' select                                                                                 ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_empresa,                                                        ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_id,                                                             ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_dt_emissao,                                                     ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_cliente,                                                        ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_vendedor,                                                       ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_dt_lancamento,                                                  ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_observacao,                                                     ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_usuario,                                                        ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_sub_total,                                                      ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_valor_total,                                                    ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_valor_desconto,                                                 ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_valor_acrescimo,                                                ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_status,                                                         ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_forma_pagamento,                                                ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_valor_comissao,                                                 ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_valor_comissao_supervisor,                                      ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_cod_ped_cliente,                                                ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_cod_ped_vendedor,                                               ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_dt_faturamento,                                                 ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_dt_entrega,                                                     ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_ajuste,                                                         ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_comissao,                                                       ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_tipo_frete,                                                     ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_transportador,                                                  ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_destacar_transp,                                                ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_limite_credito,                                                 ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_limite_disponivel,                                              ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_limite_utilizado,                                               ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_dt_saida,                                                       ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_peso_liquido,                                                   ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_peso_bruto,                                                     ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_metragem_cubica,                                                ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_volume,                                                         ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_total_nota,                                                     ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_nota_fiscal,                                                    ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_recepcao_pedido,                                                ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_valor_receber_avista,                                           ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_valor_receber_aprazo,                                           ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_valor_recebido_dinheiro,                                        ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_valor_recebido_cartao,                                          ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_valor_recebido_cheque,                                          ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_valor_recebido_credito,                                         ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_valor_total_recebido,                                           ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_natureza_operacao,                                              ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_valor_imposto,                                                  ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_tabela_preco,                                                   ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_acresc_desc_nf,                                                 ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_tipo_desconto,                                                  ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_desconto,                                                       ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_valor_desc_rat,                                                 ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_conferente,                                                     ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_embalador,                                                      ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_pedido_tablet,                                                  ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_carga,                                                          ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_placa,                                                          ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_placa_uf,                                                       ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_rntrc,                                                          ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_carga_ordem,                                                    ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_caixa,                                                          ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_ordem_servico,                                                  ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_usuario_liberacao,                                              ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_dt_liberacao,                                                   ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_senha_liberacao,                                                ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_dt_cancelamento,                                                ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_desp_acessoria,                                                 ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_tipo_acrescimo,                                                 ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_acrescimo,                                                      ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_valor_custo_medio,                                              ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_saldo_flex,                                                     ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_preco_venda_custo,                                              ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_calculo_dollar_net,                                             ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_supervisor,                                                     ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_relato_cliente,                                                 ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_relato_tecnico,                                                 ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_rsocial_nome,                                                   ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_fantasia_apelido,                                               ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_endereco,                                                       ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_numero,                                                         ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_bairro,                                                         ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_cidade,                                                         ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_cnpj_cpf,                                                       ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_ie_rg,                                                          ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_telefone,                                                       ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_uf,                                                             ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_cep,                                                            ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_dt_embalagem,                                                   ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_forma_pagto.fpg_descricao,                                                       ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_vendedor.vdr_rsocial_nome,                                                       ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    supervisor.vdr_fantasia_apelido as sup_rsocial_nome,                                ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_cliente.cli_rsocial_nome,                                                        ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_natureza_operacao.nop_descricao,                                                 ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_nota_fiscal.nf_numero,                                                           ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_regiao.reg_id,                                                                   ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_cidade.cid_nome,                                                                 ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_regiao.reg_descricao,                                                            ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_cliente_rede.clir_descricao,                                                     ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_colaborador.col_apelido,                                                         ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_colaborador2.col_apelido as col_apelido2,                                        ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    (select sum(tb_pedido_venda_item.pevi_quantidade)                                   ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('     from tb_pedido_venda_item                                                          ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('     where                                                                              ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('         (tb_pedido_venda_item.pevi_empresa = tb_pedido_venda.pev_empresa)              ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('       and                                                                              ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('         (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda.pev_id)              ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    ) as pev_qtde_itens,                                                                ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    (select count(*)                                                                    ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('     from tb_recebimento                                                                ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('     where                                                                              ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('         (tb_recebimento.rec_empresa = tb_pedido_venda.pev_empresa)                     ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('       and                                                                              ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('         (tb_recebimento.rec_origem = ''VENDA'')                                        ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('       and                                                                              ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('         (tb_recebimento.rec_cliente = tb_pedido_venda.pev_cliente)                     ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('       and                                                                              ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('         (tb_recebimento.rec_id_origem = tb_pedido_venda.pev_id)                        ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    ) as pev_recebimento,                                                               ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_pedido_venda.pev_cod_tecnico,                                                    ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_tecnico.tec_apelido,                                                             ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('    tb_transportador.transp_rsocial_nome                                                ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' from tb_pedido_venda                                                                   ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('   left outer join tb_cliente on (tb_pedido_venda.pev_empresa = tb_cliente.cli_empresa) and (tb_pedido_venda.pev_cliente = tb_cliente.cli_id)       ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id)                                                                          ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regiao.reg_id)                                                                          ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('   left outer join tb_vendedor on (tb_pedido_venda.pev_empresa = tb_vendedor.vdr_empresa) and (tb_pedido_venda.pev_vendedor = tb_vendedor.vdr_id)   ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('   left outer join tb_cliente_rede on (tb_cliente.cli_empresa = tb_cliente_rede.clir_empresa) and (tb_cliente.cli_rede = tb_cliente_rede.clir_id)   ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('   left outer join tb_vendedor supervisor on (tb_pedido_venda.pev_empresa = supervisor.vdr_empresa) and (tb_pedido_venda.pev_supervisor = supervisor.vdr_id)        ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('   left outer join tb_forma_pagto on (tb_pedido_venda.pev_empresa = tb_forma_pagto.fpg_empresa) and (tb_pedido_venda.pev_forma_pagamento = tb_forma_pagto.fpg_id)   ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('   left outer join tb_natureza_operacao on (tb_pedido_venda.pev_empresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_venda.pev_natureza_operacao = tb_natureza_operacao.nop_id) ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('   left outer join tb_nota_fiscal on (tb_pedido_venda.pev_empresa = tb_nota_fiscal.nf_empresa) and (tb_pedido_venda.pev_nota_fiscal = tb_nota_fiscal.nf_id)         ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('   left outer join tb_colaborador on (tb_pedido_venda.pev_empresa = tb_colaborador.col_empresa) and (tb_pedido_venda.pev_separador = tb_colaborador.col_id)         ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('   left outer join tb_colaborador tb_colaborador2 on (tb_pedido_venda.pev_empresa = tb_colaborador2.col_empresa) and (tb_pedido_venda.pev_separador_deposito = tb_colaborador2.col_id)         ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('   left outer join tb_tecnico on (tb_pedido_venda.pev_empresa = tb_tecnico.tec_empresa) and (tb_pedido_venda.pev_cod_tecnico = tb_tecnico.tec_id)                   ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('   left outer join tb_transportador on (tb_pedido_venda.pev_empresa = tb_transportador.transp_empresa) and (tb_pedido_venda.pev_transportador = tb_transportador.transp_id) ');

  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' where (tb_pedido_venda.pev_empresa = :pev_empresa )');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (coalesce(tb_pedido_venda.pev_origem, ''NFE'') <> ''NFCE'') ');

  if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (coalesce(tb_pedido_venda.pev_consignado, ''N'') = ' + QuotedStr(pConsignado) + ')' );

  //Status venda
  if (pStatus <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_status = ' + QuotedStr(pStatus) + ')' )
  else
  if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
  begin
    if not(pStatus <> EmptyStr) then
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_status <> ''C'')' );
  end;

  //Código pedido do cliente
  if (pPedidoCliente <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_cod_ped_cliente = ' + QuotedStr(pPedidoCliente) + ')' );

  //Código pedido do vendedor
  if (pPedidoVendedor <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_cod_ped_vendedor = ' + QuotedStr(pPedidoVendedor) + ')' );

  //Código pedido de venda
  if (pCodigoPedido <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_id = ' + QuotedStr(pCodigoPedido) + ')' );

  //Data Emissao
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) and (pTipoData = 'EMISSAO') then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  //Data Faturamento
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) and (pTipoData = 'FATURAMENTO') then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_dt_faturamento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  //Data Entrega
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) and (pTipoData = 'ENTREGA') then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_dt_entrega between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  //Cliente
  if (pCliente <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_cliente = ' + QuotedStr(pCliente) + ')' );

  //Vendedor
  if (pVendedor <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_vendedor = ' + QuotedStr(pVendedor) + ')' );

  //Natureza de operação
  if (pNatOp <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_natureza_operacao = ' + QuotedStr(pNatOp) + ')' );

  //Forma de pagamento
  if (pFormaPagto <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_forma_pagamento = ' + QuotedStr(pFormaPagto) + ')' );

  //Tipo de frete
  if (pTipoFrete <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_tipo_frete = ' + QuotedStr(pTipoFrete) + ')' );

  //Transportador
  if (pTransportador <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_transportador = ' + QuotedStr(pTransportador) + ')' );

  //Produto
  if (pProduto <> EmptyStr) then
  begin
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_id in (select tb_pedido_venda_item.pevi_pedido_venda                                               ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('                                   from tb_pedido_venda_item                                                                 ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('                                   where                                                                                     ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('                                     (tb_pedido_venda_item.pevi_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')       ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('                                     and                                                                                     ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('                                     (tb_pedido_venda_item.pevi_produto = ' + pProduto + ')                                  ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('                                )                                                                                            ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('     )                                                                                                                       ');
  end;

  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' order by tb_pedido_venda.pev_id desc');

  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.ParamByName('pev_empresa').AsInteger := TGlobal.FInstance.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Open();
end;

procedure FiltrarQueryNFCe(pStatus, pCodigoPedido, pNFCe, pCliente, pVendedor, pProduto: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMPedidoVenda.fdqryLISTA_NFCE.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoVenda.fdqryLISTA_NFCE);
  DMPedidoVenda.fdqryLISTA_NFCE.SQL.Clear;
  DMPedidoVenda.fdqryLISTA_NFCE.SQL.Add(SqlPadrao);
  DMPedidoVenda.fdqryLISTA_NFCE.SQL.Add(' where (tb_pedido_venda.pev_empresa = :pev_empresa )');
  DMPedidoVenda.fdqryLISTA_NFCE.SQL.Add(' and (tb_nota_fiscal.nf_modelo = ''65'') ');

  //Status venda
  if (pStatus <> EmptyStr) then
  begin
    if pStatus = 'A' then
    begin
      DMPedidoVenda.fdqryLISTA_NFCE.SQL.Add(' and ((tb_nota_fiscal.nf_status <> ''T'') and ' +
                                            '       (tb_nota_fiscal.nf_status <> ''E'') and ' +
                                            '       (tb_nota_fiscal.nf_status <> ''C'')) ' );
    end
    else
    if pStatus = 'F' then
    begin
      DMPedidoVenda.fdqryLISTA_NFCE.SQL.Add(' and ((tb_nota_fiscal.nf_status = ''T'') or (tb_nota_fiscal.nf_status = ''E'')) ' );
    end
    else
      DMPedidoVenda.fdqryLISTA_NFCE.SQL.Add(' and (tb_nota_fiscal.nf_status = ''' + pStatus + ''')' );
  end;

  //Código pedido de venda
  if (pCodigoPedido <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_NFCE.SQL.Add(' and (tb_pedido_venda.pev_id = ' + QuotedStr(pCodigoPedido) + ')' );

  //NFCe
  if (pNFCe <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_NFCE.SQL.Add(' and (tb_nota_fiscal.nf_numero = ' + QuotedStr(pNFCe) + ')' );

  //Data Emissao
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMPedidoVenda.fdqryLISTA_NFCE.SQL.Add(' and (tb_pedido_venda.pev_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  //Cliente
  if (pCliente <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_NFCE.SQL.Add(' and (tb_pedido_venda.pev_cliente = ' + QuotedStr(pCliente) + ')' );

  //Vendedor
  if (pVendedor <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_NFCE.SQL.Add(' and (tb_pedido_venda.pev_vendedor = ' + QuotedStr(pVendedor) + ')' );

  //Produto
  if (pProduto <> EmptyStr) then
  begin
    DMPedidoVenda.fdqryLISTA_NFCE.SQL.Add(' and (tb_pedido_venda.pev_id in (select tb_pedido_venda_item.pevi_pedido_venda                                               ');
    DMPedidoVenda.fdqryLISTA_NFCE.SQL.Add('                                   from tb_pedido_venda_item                                                                 ');
    DMPedidoVenda.fdqryLISTA_NFCE.SQL.Add('                                   where                                                                                     ');
    DMPedidoVenda.fdqryLISTA_NFCE.SQL.Add('                                     (tb_pedido_venda_item.pevi_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')       ');
    DMPedidoVenda.fdqryLISTA_NFCE.SQL.Add('                                     and                                                                                     ');
    DMPedidoVenda.fdqryLISTA_NFCE.SQL.Add('                                     (tb_pedido_venda_item.pevi_produto = ' + pProduto + ')                                  ');
    DMPedidoVenda.fdqryLISTA_NFCE.SQL.Add('                                )                                                                                            ');
    DMPedidoVenda.fdqryLISTA_NFCE.SQL.Add('     )                                                                                                                       ');
  end;


  DMPedidoVenda.fdqryLISTA_NFCE.SQL.Add(' order by tb_pedido_venda.pev_id desc');

  DMPedidoVenda.fdqryLISTA_NFCE.ParamByName('pev_empresa').AsInteger := TGlobal.FInstance.GetInstance.EmpId;

  DMPedidoVenda.fdqryLISTA_NFCE.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlftrnfce.txt');

  DMPedidoVenda.fdqryLISTA_NFCE.Open();
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
var
  vobjCaixa: TCaixa;
begin
  DMPedidoVenda.fdtrnsPedidoVenda.StartTransaction;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Close;
  vAcaoManutencao := Acao;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    pAbertura.pInteger02 := 0;
    UClassPedidoVenda.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Insert;

    // 3 - Buscar o ultimo sequencial
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_PEDIDO_VENDA');
    pAbertura.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;

    // 4 - Preecher os campos chave
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_USUARIO.asinteger := TGlobal.GetInstance.UsuId;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'A';
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ACRESC_DESC_NF.AsString := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ENVIA_DESCONTO_NOTA.AsString;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_DESCONTO.AsString := 'R';
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_EMISSAO.AsDateTime := getDate;

    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_FRETE.AsString := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_FRETE.AsString;

    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESTACAR_TRANSP.AsString := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_DESTACA_TRANSPORTADOR_NF.AsString;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SUB_TOTAL.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_ACRESCIMO.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SALDO_FLEX.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESCONTO.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_DESCONTO.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsFloat := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_AJUSTE.AsFloat := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_PERCENTUAL_AJUSTE.AsFloat;

    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ESPECIE.AsString := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ESPECIE.AsString;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_MARCA.AsString := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_MARCA.AsString;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NUMERACAO.AsString := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_NUMERACAO.AsString;

    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_GERADO_NF.AsString := 'N';
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CONSIGNADO.AsString := pAbertura.pString01;

    if (pAbertura.pString01 = 'S') then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'O';

    // 5 - Aplicar um commit não cíclico
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA.State in [dsEdit, dsInsert]) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Post;

    if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
      DMPedidoVenda.fdtrnsPedidoVenda.CommitRetaining;

    //Tive que apelar por causa da gramdecor 17/06/2024
    UClassRegistroUtilizado.IncluirRegistroUtilizado('PEDIDO VENDA',
                                                     DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString,
                                                     vAcaoManutencao);

    UClassPedidoVenda.AbrirQuery(pAbertura);

    // 6 - Colocar o dataset em modo de edição
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Edit;

    // Abrir Novamente as Querys
  end;

  if (Acao = 'A') or (Acao = 'F') or (Acao = 'FC') or (Acao = 'N') then  // FC = FATURAR CARGA //N - GEROU NF-e DEPOIS
  begin
    // 1 - Abrir o dataset
    UClassPedidoVenda.AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Edit;

    if (Acao = 'F') or (Acao = 'FC') then
    begin
      // Buscar Caxa Padrão
      if (TGlobal.GetInstance.EmpcCaixaPadrao > 0) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CAIXA.AsInteger := TGlobal.GetInstance.EmpcCaixaPadrao;
      // Buscar Caixa vinculado a Usuario
      vobjCaixa := UClassCaixa.RetornaDadosCaixa(0, DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_USUARIO.AsInteger);
      try
        if (vobjCaixa.PCaxId > 0) then
          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CAIXA.AsInteger := vobjCaixa.PCaxId;
      finally
        FreeAndNil(vobjCaixa);
      end;

      UClassPedidoVenda.AlterarSelecaoItens(pAbertura.pInteger01, 'S');
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
    end;

    // se estou gerando a nota depois de faturar
    if (Acao = 'N') then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_GERADO_NF.AsString := 'D';

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMPedidoVenda.fdqryTB_PEDIDO_VENDA.SQL.Text;
    QryAnterior.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('pev_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    UClassPedidoVenda.AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vStatusNF, vAcaoAud: string;
  ParametroAberturaNFe: TParametro;
  vAudID, vAudDescricao: string; // Variavel para armazenar ID e Nome para Auditoria
  vValorPrazo: Currency;
  vId: Integer;
begin
  vId := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
  vAudID   := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString;
  if (Botao = 'CON') then
  begin
    vAudDescricao := 'PEDIDO : ' +
                     DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString +
                     ' - ' +
                     UClassCliente.RetornarDadosCliente(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger,
                                                        '',
                                                        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ORIGEM.AsString).CliRSocialNome;

    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      //Rateando outras despesas acessórias para os itens do pedido.
      if (Acao = 'I') or (Acao = 'A') then
        RatearOutrasDespesasAcessorias;

      // Calcular totais
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
      UClassPedidoVenda.CalcularValorPedidoVenda(Acao);

      if (DMPedidoVenda.fdqryLISTA_RECEBIMENTO.State in [dsEdit, dsInsert]) then
        DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Post;

      if (DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.State in [dsEdit, dsInsert]) then
        DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Post;

      // Gravar Pedido de Venda
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA.State in [dsEdit, dsInsert]) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Post;
    end
    else
    if (Acao = 'F') or (Acao = 'FC') or (Acao = 'N')  then    // FC = FATURAR CARGA
    begin
      // Calcular totais
      UClassPedidoVenda.CalcularValorPedidoVenda(Acao);

      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ORIGEM.AsString <> 'NFCE') then
        UClassPedidoVenda.MovimentarEstoque('F');

      vHint := TGlobal.GetInstance.MensagemAviso('FINALIZANDO FATURAMENTO...', 0);
      try
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO.AsCurrency > 0) then
          UClassRecebimento.BaixarCreditosCliente(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger,
                                                  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger,
                                                  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO.AsCurrency,
                                                  'VENDA',
                                                  DMPedidoVenda.fdtrnsPedidoVenda);
      finally
        FreeAndNil(vHint);
      end;

      // Lançar Movimentação do Caixa
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CAIXA.AsInteger > 0) then
      begin
        UClassPedidoVenda.LancarMovimentacaoCaixa;
      end;

      // Lançar Movimento Plano de Contas
      UClassPedidoVenda.LancarMovimentacaoPlanoContas;

      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'F';
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_FATURAMENTO.AsDateTime :=  Date;

      // Verificar se tem pedido da Recepção de Pedidos e Mudar Status
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsInteger > 0) then
        UClassPedidoVenda.AtualizaStatusRecepcaoPedido(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsInteger,
                                                       DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsInteger,
                                                       'F', DMPedidoVenda.fdtrnsPedidoVenda);

        if (DMPedidoVenda.fdqryLISTA_RECEBIMENTO.State in [dsEdit, dsInsert]) then
        DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Post;
      if (DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.State in [dsEdit, dsInsert]) then
        DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Post;
      // Gravar Nota Fiscal
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA.State in [dsEdit, dsInsert]) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Post;
    end
    else
    if (Acao = 'C') then
    begin
      // Se estiver Cancelando Pedido
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'A') then
      begin
        // Verificar se tem pedido da Recepção de Pedidos e Mudar Status
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsInteger > 0) then
          UClassPedidoVenda.AtualizaStatusRecepcaoPedido(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsInteger,
                                                         DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsInteger,
                                                         'C', DMPedidoVenda.fdtrnsPedidoVenda);
        // Cancelando o pedido
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Edit;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'C';
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_CANCELAMENTO.AsDateTime := getDate;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Post;
      end
      else // Se estiver cancelando Faturamento
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'F') then
      begin
        // Verificar se recebimentos criados tem movimentações
        if (ExisteMovimentacaoRecebimentoCriado(mensagem)) then
          raise Exception.Create(mensagem);

        vHint := TGlobal.GetInstance.MensagemAviso('EXCLUÍNDO FINANCEIRO...', 0);
        try
          // Limpar Financeiro
          UClassPedidoVenda.ExcluiFinanceiro('C');
        finally
          FreeAndNil(vHint);
        end;

        // Excluir Nota Fiscal Só se ainda não foi transmitida
        vStatusNF := UClassNotaFiscalEmitida.RetornarStatuNotaFiscal(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger, DMPedidoVenda.fdtrnsPedidoVenda);
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger > 0) and (vStatusNF = 'D') or (vStatusNF = 'G') then
        begin
          vHint := TGlobal.GetInstance.MensagemAviso('EXCLUÍNDO NOTA FISCAL...', 0);
          try
            UClassPedidoVenda.ExcluirNotaFiscal(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger);
          finally
            FreeAndNil(vHint);
          end;
        end;

        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ORIGEM.AsString <> 'NFCE') then
        begin
          vHint := TGlobal.GetInstance.MensagemAviso('EXCLUÍNDO ESTOQUE...', 0);
          try
            // ENTRADA REFERENTE CANCELAMENTO
            if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ORIGEM.AsString <> 'NFCE') then
              UClassPedidoVenda.MovimentarEstoque(Acao);
          finally
            FreeAndNil(vHint);
          end;
        end;

        vHint := TGlobal.GetInstance.MensagemAviso('CANCELANDO FATURAMENTO...', 0);
        try
          if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Active) then
            UClassPedidoVenda.CalcularValorNotaFiscal(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, 0, DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ACRESC_DESC_NF.AsString);

          if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Active) then
            UClassPedidoVenda.AlterarSelecaoItens(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, 'N');

          // Voltar Status para 'A'
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Edit;

          if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CARGA.AsInteger > 0) then
            DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'G'
          else
            DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'A';

          if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ORIGEM.AsString = 'NFCE') then
            DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'C';

          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.Clear;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_IMPOSTO.AsCurrency := 0;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_NOTA.AsCurrency := 0;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_FATURAMENTO.Clear;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_GERADO_NF.AsString := 'N';

          // Verificar se tem pedido da Recepção de Pedidos e Mudar Status
          if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsInteger > 0) then
            UClassPedidoVenda.AtualizaStatusRecepcaoPedido(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsInteger,
                                                           DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsInteger,
                                                           'T', DMPedidoVenda.fdtrnsPedidoVenda);

          DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Post;
        finally
          FreeAndNil(vHint);
        end;
      end;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Pedido de venda
      UClassPedidoVenda.ExcluirGradesPedido(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);
      UClassPedidoVenda.ExcluirPedidoVendaItem(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if (Acao = 'F') or (Acao = 'FC')  then vAcaoAud := 'A' else vAcaoAud := Acao;
      QryNovo := DMPedidoVenda.fdqryTB_PEDIDO_VENDA;
      UClassAuditoria.AuditarQuery('TB_PEDIDO_VENDA', 'PEDIDO DE VENDA', vAudID, vAudDescricao, vAcaoAud, getNow, QryAnterior, QryNovo, DMPedidoVenda.fdtrnsPedidoVenda, TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
      DMPedidoVenda.fdtrnsPedidoVenda.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      if (not(DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Active)) then
        Exit;
      // Excluir Pedido de venda
      UClassPedidoVenda.ExcluirGradesPedido(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);
      UClassPedidoVenda.ExcluirPedidoVendaItem(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Delete;
      if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
        DMPedidoVenda.fdtrnsPedidoVenda.Commit;

      TGlobal.GetInstance.DeletarID('TB_PEDIDO_VENDA', vId);
    end
    else
    if (Acao = 'F') or (Acao = 'FC') then         // VERIFICAR: Diego
    begin
      // Limpar Financeiro
      UClassPedidoVenda.ExcluiFinanceiro('E');
      UClassPedidoVenda.ExcluirNotaFiscal(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger);
      // Excluir Nota Fiscal
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Active) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.Clear;
        UClassPedidoVenda.CalcularValorNotaFiscal(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, 0, DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ACRESC_DESC_NF.AsString);
        UClassPedidoVenda.AlterarSelecaoItens(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, 'N');
      end;
      // Comitar
      if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
        DMPedidoVenda.fdtrnsPedidoVenda.Commit;
    end
    else
    begin
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA.State in [dsEdit]) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Cancel;
      if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
        DMPedidoVenda.fdtrnsPedidoVenda.Rollback;
    end;
  end;
  // Chamar tela de transmissão de nota fiscal
  if (Botao = 'CON') and (Acao = 'F') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger > 0) then
  begin
    if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_GERADO_NF.AsString = 'D') then
    begin
      try
        ParametroAberturaNFe.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger;
        FrmManNotaFiscalEmitida := TFrmManNotaFiscalEmitida.Create(nil, 'NFE', ParametroAberturaNFe);

        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ORIGEM.AsString <> 'NFCE') then
          FrmManNotaFiscalEmitida.ShowModal
        else
        begin
          UClassNotaFiscalEmitida.IniciarCadastro('NFE', ParametroAberturaNFe);
          FrmManNotaFiscalEmitida.btnGerarClick(nil);
        end;

      finally
        FrmManNotaFiscalEmitida.Release;
      end;
    end;
  end;
  //Se estiver fazendo fora depois de faturar o pedido
  // Chamar tela de transmissão de nota fiscal
  if (Botao = 'CON') and (Acao = 'N') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger > 0) then
  begin
    try
      ParametroAberturaNFe.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger;
      FrmManNotaFiscalEmitida := TFrmManNotaFiscalEmitida.Create(nil, 'NFE', ParametroAberturaNFe);

      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ORIGEM.AsString <> 'NFCE') then
        FrmManNotaFiscalEmitida.ShowModal
      else
      begin
        UClassNotaFiscalEmitida.IniciarCadastro('NFE', ParametroAberturaNFe);
        FrmManNotaFiscalEmitida.btnGerarClick(nil);
      end;

    finally
      FrmManNotaFiscalEmitida.Release;
    end;
  end;

  // Fechar Query Manutenção Nota Fiscal
  if (Acao <> 'A') then
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Close;

  // Fechar Query Lista Recebimentos
  UClassPedidoVenda.FecharQueryListaRecebimentos();
  // Fechar Query Lista Recebimentos
  UClassPedidoVenda.FecharQueryListaRecebimentos();
  // Fechar Query Lista Itens
  UClassPedidoVenda.FecharQueryListaItens;
  // Fechar Query Lista Grade
  UClassPedidoVenda.FecharQueryListaGradesItem;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
  // Fechar Movimento Plano Contas
  UClassPedidoVenda.FecharQueryMovPlanoContas;
  // Fechar Localização Geográfica do Pedido
  UClassPedidoVenda.FecharQueryLocalizacaoGeografica;

  //Tive que apelar por causa da GramDecor 17/06/2024
  if (Acao = 'I') then
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('PEDIDO VENDA', vAudID);

  // Comitar e fechar Transação
  if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
    DMPedidoVenda.fdtrnsPedidoVenda.Commit;
end;

procedure RatearOutrasDespesasAcessorias(); //Rateia o valor de outras despesas da capa para os itens sem somar no total do item.
var
  Query: TFDQuery;
  vValorDespAcessoria, vValorDiferencaDespesa, vValorDiferencaAplicar : Currency;
begin
  vValorDespAcessoria := 0;
  vValorDiferencaDespesa := 0;
  vValorDiferencaAplicar := 0;

  if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.RecordCount > 0) then
  begin
    vValorDespAcessoria := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESP_ACESSORIA.AsCurrency / DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.RecordCount), 2);
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('  update TB_PEDIDO_VENDA_ITEM set                                               ');
      Query.SQL.Add('    TB_PEDIDO_VENDA_ITEM.pevi_desp_acessoria = cast(:Valor as numeric(15, 4))   ');
      Query.SQL.Add('  where                                                                         ');
      Query.SQL.Add('       (TB_PEDIDO_VENDA_ITEM.PEVI_EMPRESA = :PEVI_EMPRESA) and                  ');
      Query.SQL.Add('       (TB_PEDIDO_VENDA_ITEM.PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA)            ');
      Query.ParamByName('Valor').AsCurrency            := vValorDespAcessoria;
      Query.ParamByName('PEVI_EMPRESA').AsInteger      := TGlobal.GetInstance.EmpId;
      Query.ParamByName('PEVI_PEDIDO_VENDA').AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
      Query.ExecSQL;
      Query.Close;

      vValorDiferencaDespesa := (vValorDespAcessoria * DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.RecordCount) - DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESP_ACESSORIA.AsCurrency;

      if (vValorDiferencaDespesa <> 0) then   //Se houver diferença retiro num dos itens.
      begin
//          if (vValorDiferencaDespesa > 0) then
//            vValorDiferencaAplicar := vValorDespAcessoria - vValorDiferencaDespesa
//          else
          vValorDiferencaAplicar := vValorDespAcessoria - vValorDiferencaDespesa;

        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add('update TB_PEDIDO_VENDA_ITEM                           ');
        Query.SQL.Add('set PEVI_DESP_ACESSORIA = :PEVI_DESP_ACESSORIA        ');
        Query.SQL.Add('where (PEVI_EMPRESA = :PEVI_EMPRESA) and              ');
        Query.SQL.Add('      (PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA) and    ');
        Query.SQL.Add('      (PEVI_SEQUENCIA = :PEVI_SEQUENCIA)              ');
        Query.ParamByName('PEVI_DESP_ACESSORIA').AsCurrency := vValorDiferencaAplicar;
        Query.ParamByName('PEVI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
        Query.ParamByName('PEVI_PEDIDO_VENDA').AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
        Query.ParamByName('PEVI_SEQUENCIA').AsInteger := 1;
        Query.ExecSQL;
      end;
    finally
      FreeAndNil(Query);
    end;
  end;
end;

procedure CalcularValorPedidoVenda(Acao: string);
begin
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    // Calcular Valor total do pedido.
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA.OnCalcFields(DMPedidoVenda.fdqryTB_PEDIDO_VENDA);
    // Total
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SUB_TOTAL.AsCurrency       := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_SUBTOTAL.AsCurrency, 2);

    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_ACRESCIMO.AsCurrency := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_ACRESCIMO.AsCurrency + DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_ACRES_RAT.AsCurrency, 2);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_DESCONTO.AsCurrency  := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_DESCONTO.AsCurrency + DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_DESC_RAT.AsCurrency, 2);

    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency     := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_TOTAL.AsCurrency, 2);

    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_COMISSAO.AsCurrency  := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_COMISSAO.AsCurrency, 2);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_COMISSAO_SUPERVISOR.AsCurrency  := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_COMISSAO_SUPERVISOR.AsCurrency, 2);

    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_NOTA.AsCurrency      := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_TOTAL_NOTA.AsCurrency, 2) +
                                                                        TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_IMPOSTO.AsCurrency, 2);

    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SALDO_FLEX.AsCurrency      := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_SALDO_FLEX.AsCurrency, 2);

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ALTERAR_VOLUME.AsString <> 'S') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PESO_BRUTO.AsCurrency     := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PESO_BRUTO.AsCurrency, 2);
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PESO_LIQUIDO.AsCurrency    := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PESO_LIQUIDO.AsCurrency, 2);
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_METRAGEM_CUBICA.AsCurrency := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_METRAGEM_CUBICA.AsCurrency, 2);
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VOLUME.AsCurrency          := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VOLUME.AsCurrency, 2);
    end;
  end;
end;

procedure CalcularValorRecebido();
begin
  // Calcular Valor Financeiro
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBIDO.AsCurrency := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO.AsCurrency, 2)
                                                              + TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CARTAO.AsCurrency, 2)
                                                              + TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CHEQUE.AsCurrency, 2)
                                                              + TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO.AsCurrency, 2);

  DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_RECEBER_RESTANTE.AsCurrency := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency, 2)
                                                                           + TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_IMPOSTO.AsCurrency, 2)
                                                                           - TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBIDO.AsCurrency, 2);

  if (TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBER_AVISTA.AsCurrency, 2) < 0) then
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBER_AVISTA.AsCurrency := 0;

end;

procedure AtualizaStatusRecepcaoPedido(pIdRecepcao, pIdVendedor : integer; pStatus: string; pTransacao : TFDTransaction);
var
   Query : TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := pTransacao;
  try
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update TB_RECEPCAO_PEDIDO set RECP_STATUS = :RECP_STATUS where (RECP_EMPRESA = :RECP_EMPRESA) and (RECP_ID = :RECP_ID)');
    Query.SQL.Add('       and (RECP_VENDEDOR = :RECP_VENDEDOR)');
    Query.ParamByName('RECP_EMPRESA').AsInteger := tglobal.GetInstance.EmpId;
    Query.ParamByName('RECP_ID').AsInteger  := pIdRecepcao;
    Query.ParamByName('RECP_VENDEDOR').AsInteger  := pIdVendedor;
    Query.ParamByName('RECP_STATUS').AsString := pStatus;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

function ExisteMovimentacaoRecebimentoCriado(var msg: string): Boolean;
var
  ExisteMovimentacao: Boolean;
  Registros: Integer;
  Query: TFDQuery;
begin
  // OBS: Borderô de Recebimento somente pode criar documentos de CR -> Crédito ou JR -> Juros
  ExisteMovimentacao := False;
  Registros := 1;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select count(*) as registros from tb_recebimento_item ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  (tb_recebimento_item.rit_empresa = :empresa) and ');
    Query.SQL.Add('  ((tb_recebimento_item.rit_origem_movimento <> ''VENDA'') and ');
    Query.SQL.Add('  (tb_recebimento_item.rit_origem_numero <> :pedido)) and ');
    Query.SQL.Add('  (tb_recebimento_item.rit_recebimento in  (select tb_recebimento.rec_id from tb_recebimento ');
    Query.SQL.Add('                                            where ');
    Query.SQL.Add('                                              (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) and ');
    Query.SQL.Add('                                              (tb_recebimento.rec_tipo = ''DP'') and ');
    Query.SQL.Add('                                              (tb_recebimento.rec_status <> ''CN'') and ');
    Query.SQL.Add('                                              (tb_recebimento.rec_origem = ''VENDA'') and ');
    Query.SQL.Add('                                              (tb_recebimento.rec_id_origem = :pedido) )) ');
    Query.SQL.Add('  and (tb_recebimento_item.rit_acao <> ''IN'')  ');
    Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pedido').AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
    Query.Open;
    Query.FetchAll;
    if (Query.RecordCount > 0) then
      Registros := Query.FieldByName('registros').AsInteger;
    if (Registros > 0) then
    begin
      msg := 'Não podemos cancelar o Faturamento, existe movimentação para Recebimento gerado ';
      ExisteMovimentacao := True;
    end;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := ExisteMovimentacao;
end;

function DuplicarPedidoVenda(pIdPedido: Integer): Integer;
  var
  vParametro: TParametro;
  vIDPedidoVenda: Integer;
  objProdutoMov: TProdutoItem;
begin
  DMPedidoVenda.fdtrnsPedidoVenda.StartTransaction;
  try
    vParametro.pInteger01 := pIdPedido;
    UClassPedidoVenda.AbrirQuery(vParametro);
    vIDPedidoVenda := Tglobal.GetInstance.proximoID('TB_PEDIDO_VENDA');
    try
      // Duplicar Pedido
      TGlobal.GetInstance.DuplicarQuery(DMPedidoVenda.fdqryTB_PEDIDO_VENDA,
                                        'PEV_ID',
                                        vIDPedidoVenda,
                                        DMPedidoVenda.fdtrnsPedidoVenda);
      // Limpar dados liberação
      UClassPedidoVenda.LimparDadosLiberacao(vIDPedidoVenda);

      // Duplicar Itens Pedido
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.First;
      while not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Eof) do
      begin
        vParametro.pInteger01 := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA.AsInteger;
        vParametro.pInteger02 := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger;
        UClassPedidoVenda.AbrirQueryItem(vParametro);
        try
          TGlobal.GetInstance.DuplicarQuery(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM,
                                            'PEVI_PEDIDO_VENDA',
                                            vIDPedidoVenda,
                                            DMPedidoVenda.fdtrnsPedidoVenda);
        finally
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Close;;
        end;
        DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Next;
      end;
    finally
      UClassProduto.FecharQuery;
    end;
    UClassAuditoria.AuditarQuery('TB_PEDIDO VENDA', 'PEDIDO VENDA', IntToStr(vIDPedidoVenda), 'INCLUSAO POR DUPLICACAO DO PEDIDO : ' + IntToStr(pIdPedido), 'I', getNow, QryAnterior, QryNovo, DMPedidoVenda.fdtrnsPedidoVenda, TGlobal.GetInstance.UsuId);
    DMPedidoVenda.fdtrnsPedidoVenda.Commit;
    Result := vIDPedidoVenda;
  except
    on E : Exception do
    begin
      DMPedidoVenda.fdtrnsPedidoVenda.Rollback;
      raise Exception.Create(e.Message);
    end;
  end;
end;

procedure LimparDadosLiberacao(pPedido: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_PEDIDO_VENDA                              ');
    Query.SQL.Add(' set PEV_USUARIO_LIBERACAO = NULL,                   ');
    Query.SQL.Add('     PEV_DT_LIBERACAO = NULL,                        ');
    Query.SQL.Add('     PEV_SENHA_LIBERACAO = NULL                      ');
    Query.SQL.Add(' where (PEV_EMPRESA = :PEV_EMPRESA) and              ');
    Query.SQL.Add('       (PEV_ID = :PEV_ID)                            ');
    Query.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pev_id').AsInteger := pPedido;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CalcularAcrescimoPedido(pTipo: string; pValor: Currency); //NÃO CALCULO ACRÉSCIMO PARA TIPO TOTAL.
var
  vPorcentagem, vValorAcrescimo, vValorDiferencaAcrescimo: Currency;

  procedure AplicarDiferencaAcrescimo(pValorAcresc: Currency);
  var
    Query: TFDQuery;
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('  update TB_PEDIDO_VENDA_ITEM set                                                                                                         ');
      Query.SQL.Add('    TB_PEDIDO_VENDA_ITEM.pevi_acresc_rateado = (coalesce(TB_PEDIDO_VENDA_ITEM.pevi_acresc_rateado, 0) + cast(:Valor as numeric(15, 4))),  ');
      Query.SQL.Add('    TB_PEDIDO_VENDA_ITEM.pevi_valor_total = (TB_PEDIDO_VENDA_ITEM.pevi_valor_total + cast(:Valor as numeric(15, 4)))                      ');
      Query.SQL.Add('  where                                                                                                                                   ');
      Query.SQL.Add('       (TB_PEDIDO_VENDA_ITEM.PEVI_EMPRESA = :PEVI_EMPRESA) and                                                                            ');
      Query.SQL.Add('       (TB_PEDIDO_VENDA_ITEM.PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA) and                                                                  ');
      Query.SQL.Add('       (TB_PEDIDO_VENDA_ITEM.pevi_sequencia in (select first 1 MAIOR_ITEM.pevi_sequencia FROM tb_pedido_venda_item MAIOR_ITEM             ');
      Query.SQL.Add('                                                where                                                                                     ');
      Query.SQL.Add('                                                  (MAIOR_ITEM.PEVI_EMPRESA = :PEVI_EMPRESA) and                                           ');
      Query.SQL.Add('                                                  (MAIOR_ITEM.PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA)                                     ');
      Query.SQL.Add('                                                   order by MAIOR_ITEM.pevi_sub_total desc ))                                             ');
      Query.ParamByName('Valor').AsCurrency            := pValorAcresc;
      Query.ParamByName('PEVI_EMPRESA').AsInteger      := TGlobal.GetInstance.EmpId;
      Query.ParamByName('PEVI_PEDIDO_VENDA').AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
      Query.ExecSQL;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
  end;
begin
  // Toda vez antes de Calcular Acrescimo deve calcular primeiro com ZERO para zerar os descontos
  UClassPedidoVenda.RatearAcrescimoPedidoItem(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, 0);
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
  UClassPedidoVenda.CalcularValorPedidoVenda('A');

  if (pTipo = 'V') then
  begin
     vValorAcrescimo := pValor;
     // Encontrar porcentagem equivalente ao valor de acrescimo informado
     // pValor       esta para  Porcentagem Acrescimo assim como
     // TotalPedido  esta para  100%
     vPorcentagem := ((pValor * 100) / (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SUB_TOTAL.AsCurrency));
  end
  else
  if (pTipo = 'P') then
  begin
    if (pValor > 100) then
      raise Exception.Create('Valor do ACRÉSCIMO inválido - Acréscimo não pode ser maior que 100%.');
    // Variavel que armazena porcentagem recebe valor que veio por parametro
    //vValorAcrescimo := ((pValor * 100) / (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency));
    vPorcentagem := pValor;
  end;

  // Calcular Total Pedido
  UClassPedidoVenda.RatearAcrescimoPedidoItem(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, vPorcentagem);

  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
  UClassPedidoVenda.CalcularValorPedidoVenda('A');

  vValorDiferencaAcrescimo := 0;

  // Se acrescimo em valor e não deu o valor esperado calcula a diferença e coloca no item de maior valor
  if (pTipo = 'T') or (pTipo = 'V') then
  begin
    // Diferenca é a diferença do Acréscimo Desejável do Acréscimo total que foi calculado pelo sistema
    vValorDiferencaAcrescimo := (vValorAcrescimo - DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_ACRES_RAT.AsCurrency);
  end;

  // Se a diferença for maior que zero soma no desconto do maior item
  if (vValorDiferencaAcrescimo <> 0) then
  begin
    AplicarDiferencaAcrescimo(vValorDiferencaAcrescimo);
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
    UClassPedidoVenda.CalcularValorPedidoVenda('A');
  end;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_ACRESCIMO.AsString := pTipo;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ACRESCIMO.AsCurrency := pValor;
end;

procedure RatearAcrescimoPedidoItem(pPedido: Integer; pValor: Currency);
var
  Qry: TFDQuery;
begin
  Qry := TFDQuery.Create(nil);
  try
    Qry.Connection := DMBase.fdconBase;
    Qry.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Qry.Close;
    Qry.SQL.Clear;
    Qry.SQL.Add('update TB_PEDIDO_VENDA_ITEM set                                                                                                                                                         ');
    Qry.SQL.Add('pevi_acresc_rateado = ((pevi_sub_total - coalesce(pevi_valor_desconto, 0) - coalesce(pevi_desc_rateado, 0) + coalesce(pevi_valor_acrescimo, 0)) *  cast(:Acresc as numeric(15, 4))),    ');
    Qry.SQL.Add('pevi_valor_total =    (pevi_sub_total - coalesce(pevi_valor_desconto, 0) - coalesce(pevi_desc_rateado, 0) + coalesce(pevi_valor_acrescimo, 0)) +                                        ');
    Qry.SQL.Add('                         ((pevi_sub_total - coalesce(pevi_valor_desconto, 0) - coalesce(pevi_desc_rateado, 0) + coalesce(pevi_valor_acrescimo, 0)) *  cast(:Acresc as numeric(15, 4)))  ');
    Qry.SQL.Add('where (PEVI_EMPRESA = :PEVI_EMPRESA) and                                                                                                                                                ');
    Qry.SQL.Add('      (PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA)                                                                                                                                          ');
    Qry.ParamByName('Acresc').AsCurrency           := (pValor / 100);
    Qry.ParamByName('PEVI_EMPRESA').AsInteger      := TGlobal.GetInstance.EmpId;
    Qry.ParamByName('PEVI_PEDIDO_VENDA').AsInteger := pPedido;
    Qry.ExecSQL;
    Qry.Close;
  finally
    FreeAndNil(Qry);
  end;
end;

procedure CalcularFretePedido(pValor: Currency); //NÃO CALCULO ACRÉSCIMO PARA TIPO TOTAL.
var
  vPorcentagem, vValorFrete, vValorDiferencaFrete: Currency;

  procedure AplicarDiferencaFrete(pValorFrete: Currency);
  var
    Query: TFDQuery;
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('  update TB_PEDIDO_VENDA_ITEM set                                                                                                          ');
      Query.SQL.Add('    TB_PEDIDO_VENDA_ITEM.pevi_valor_frete_rat = (coalesce(TB_PEDIDO_VENDA_ITEM.pevi_valor_frete_rat, 0) + cast(:Valor as numeric(15, 2))), ');
      Query.SQL.Add('    TB_PEDIDO_VENDA_ITEM.pevi_valor_total = (TB_PEDIDO_VENDA_ITEM.pevi_valor_total + cast(:Valor as numeric(15, 2)))                       ');
      Query.SQL.Add('  where                                                                                                                                    ');
      Query.SQL.Add('       (TB_PEDIDO_VENDA_ITEM.PEVI_EMPRESA = :PEVI_EMPRESA) and                                                                             ');
      Query.SQL.Add('       (TB_PEDIDO_VENDA_ITEM.PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA) and                                                                   ');
      Query.SQL.Add('       (TB_PEDIDO_VENDA_ITEM.pevi_sequencia in (select first 1 MAIOR_ITEM.pevi_sequencia FROM tb_pedido_venda_item MAIOR_ITEM              ');
      Query.SQL.Add('                                                where                                                                                      ');
      Query.SQL.Add('                                                  (MAIOR_ITEM.PEVI_EMPRESA = :PEVI_EMPRESA) and                                            ');
      Query.SQL.Add('                                                  (MAIOR_ITEM.PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA)                                      ');
      Query.SQL.Add('                                                   order by MAIOR_ITEM.pevi_sub_total desc ))                                              ');
      Query.ParamByName('Valor').AsCurrency            := pValorFrete;
      Query.ParamByName('PEVI_EMPRESA').AsInteger      := TGlobal.GetInstance.EmpId;
      Query.ParamByName('PEVI_PEDIDO_VENDA').AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
      Query.ExecSQL;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
  end;
begin
  // Toda vez antes de Calcular Acrescimo deve calcular primeiro com ZERO para zerar os descontos
  UClassPedidoVenda.RatearFretePedidoItem(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, 0);
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
  UClassPedidoVenda.CalcularValorPedidoVenda('A');
  vValorFrete := pValor;
  // Encontrar porcentagem equivalente ao valor de acrescimo informado
  // pValor       esta para  Porcentagem Acrescimo assim como
  // TotalPedido  esta para  100%
  vPorcentagem := ((pValor * 100) / DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SUB_TOTAL.AsCurrency);

  // Calcular Total Pedido
  UClassPedidoVenda.RatearFretePedidoItem(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, vPorcentagem);

  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
  UClassPedidoVenda.CalcularValorPedidoVenda('A');

  vValorDiferencaFrete := 0;

  // Diferenca é a diferença do Acréscimo Desejável do Acréscimo total que foi calculado pelo sistema
  vValorDiferencaFrete := (vValorFrete - DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_FRETE.AsCurrency);

  // Se a diferença for maior que zero soma no desconto do maior item
  if (vValorDiferencaFrete <> 0) then
  begin
    AplicarDiferencaFrete(vValorDiferencaFrete);
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
    UClassPedidoVenda.CalcularValorPedidoVenda('A');
  end;
end;

procedure RatearFretePedidoItem(pPedido: Integer; pValor: Currency);
var
  Qry: TFDQuery;
begin
  Qry := TFDQuery.Create(nil);
  try
    Qry.Connection := DMBase.fdconBase;
    Qry.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Qry.Close;
    Qry.SQL.Clear;
    Qry.SQL.Add('update TB_PEDIDO_VENDA_ITEM set                                                                              ');
    Qry.SQL.Add('       pevi_valor_frete_rat = cast((pevi_sub_total *  cast(:vFrete as numeric(15, 4))) as numeric(15,2)),    ');
    Qry.SQL.Add('       pevi_valor_total = (pevi_sub_total - (coalesce(pevi_valor_desconto, 0) +                              ');
    Qry.SQL.Add('                                             coalesce(pevi_desc_rateado, 0)) +                               ');
    Qry.SQL.Add('                                            (coalesce(pevi_valor_acrescimo, 0) +                             ');
    Qry.SQL.Add('                                             coalesce(pevi_valor_frete_rat, 0))) +                           ');
    Qry.SQL.Add('                          (pevi_sub_total - (coalesce(pevi_valor_desconto, 0) +                              ');
    Qry.SQL.Add('                                             coalesce(pevi_desc_rateado, 0)) +                               ');
    Qry.SQL.Add('                                            (coalesce(pevi_valor_acrescimo, 0) +                             ');
    Qry.SQL.Add('                                             cast((pevi_sub_total * cast(:vFrete as numeric(15, 4))) as numeric(15,2)))                              ');
    Qry.SQL.Add('                          * cast(:vFrete as numeric(15, 2)))                                                 ');
    Qry.SQL.Add(' where (PEVI_EMPRESA = :PEVI_EMPRESA) and                                                                    ');
    Qry.SQL.Add('       (PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA)                                                              ');
    Qry.ParamByName('vFrete').AsCurrency           := (pValor / 100);
    Qry.ParamByName('PEVI_EMPRESA').AsInteger      := TGlobal.GetInstance.EmpId;
    Qry.ParamByName('PEVI_PEDIDO_VENDA').AsInteger := pPedido;
    Qry.ExecSQL;
    Qry.Close;
  finally
    FreeAndNil(Qry);
  end;
end;

// movimentação de Caixa
procedure LancarMovimentacaoCaixa();
  procedure MovimentarCaixa(pMoeda: string; pValor: Currency);
  var
    ObjMovCaixa : TMovimentoCaixa;
    vDescMoeda: string;
  begin
    if (pMoeda = 'DN') then
      vDescMoeda := 'DINHEIRO'
    else
    if (pMoeda = 'CC') then
      vDescMoeda := 'CARTAO';

    ObjMovCaixa := TMovimentoCaixa.Create;
    try
      // Alimentar Objeto para passar por parametro
      ObjMovCaixa.MovCaixa         := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CAIXA.AsInteger;
      ObjMovCaixa.MovDebitoCredito := 'C';
      ObjMovCaixa.MovDtEmissao     := getDate;
      ObjMovCaixa.MovValor         := pValor;
      ObjMovCaixa.MovCompensado    := 'S';
      ObjMovCaixa.MovStatus        := 'P';
      ObjMovCaixa.MovDtCompensado  := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_EMISSAO.AsDateTime;
      ObjMovCaixa.MovDtAgendado    := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_EMISSAO.AsDateTime;
      ObjMovCaixa.MovUsuario       := TGlobal.GetInstance.UsuId;
      ObjMovCaixa.MovDtLancamento  := getNow;
      ObjMovCaixa.MovHistorico     := 'CREDITO REF ' + vDescMoeda + ' VENDA: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString;
      ObjMovCaixa.MovObservacao    := EmptyStr;
      ObjMovCaixa.MovOrigem        := 'VENDA';
      ObjMovCaixa.MovEspecieMoeda  := pMoeda;
      ObjMovCaixa.MovIdOrigem      := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
      ObjMovCaixa.MovCliente       := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger;

      // Lançar movimentação conta bancária
      UClassMovimentoCaixa.IncluirMovimentacaoCaixa(ObjMovCaixa, DMPedidoVenda.fdtrnsPedidoVenda);
    finally
      FreeAndnil(ObjMovCaixa);
    end;
  end;
begin
  // Dinheiro
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO.AsCurrency > 0) then
    MovimentarCaixa('DN', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO.AsCurrency);
   // Cartao
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CARTAO.AsCurrency > 0) then
    MovimentarCaixa('CC', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CARTAO.AsCurrency);
end;

procedure AbrirQueryImpressao(pCarga, pCodInicio, pCodFim: integer; pAjuste: currency = -1);
var
  SqlPadrao: String;
begin
  DMPedidoVenda.fdqryIMPRIME_PEDIDO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoVenda.fdqryIMPRIME_PEDIDO);
  DMPedidoVenda.fdqryIMPRIME_PEDIDO.SQL.Clear;
  DMPedidoVenda.fdqryIMPRIME_PEDIDO.SQL.Add(SqlPadrao);
  DMPedidoVenda.fdqryIMPRIME_PEDIDO.SQL.Add(' where (tb_pedido_venda.pev_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO.SQL.Add(' and (coalesce(tb_pedido_venda.pev_origem, ''NFE'') <> ''NFCE'') ');

  if (pCodInicio > 0) then
    DMPedidoVenda.fdqryIMPRIME_PEDIDO.SQL.Add('    and (tb_pedido_venda.pev_id between ' + IntToStr(pCodInicio) + ' and ' + IntToStr(pCodFim) + ') ');

  if (pCarga > 0) then
    DMPedidoVenda.fdqryIMPRIME_PEDIDO.SQL.Add('    and (tb_pedido_venda.pev_carga = ' + IntToStr(pCarga) + ') ');

  if (pAjuste > -1) then
    DMPedidoVenda.fdqryIMPRIME_PEDIDO.SQL.Add('    and (tb_pedido_venda.pev_ajuste = ' + CurrToStr(pAjuste) + ') ');

  DMPedidoVenda.fdqryIMPRIME_PEDIDO.SQL.Add(' order by tb_pedido_venda.pev_carga_ordem, tb_pedido_venda.pev_id  ');

  DMPedidoVenda.fdqryIMPRIME_PEDIDO.Open;
end;

procedure FecharQueryImpressao;
begin
  DMPedidoVenda.fdqryIMPRIME_PEDIDO.Close;
  if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
    DMPedidoVenda.fdtrnsPedidoVenda.Commit;
end;

procedure AbrirQueryImpressaoItens(pPedido: integer);
begin
  // Abrir Query para manutenção da Pedido
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.Close;
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.ParamByName('pevi_pedido_venda').AsInteger := pPedido;
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.Open;
end;

procedure AbrirQueryImpressaoItensGrade(pPedido, pProduto: integer);
var
  SqlPadrao: String;
begin
  // Abrir Query para manutenção da Pedido
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_GRADE.Close;
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_GRADE.ParamByName('pevg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_GRADE.ParamByName('pevg_pedido').AsInteger := pPedido;
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_GRADE.ParamByName('pevg_seq').AsInteger := pProduto;
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_GRADE.Open;
end;

procedure FecharQueryImpressaoItens;
begin
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.Close;
end;

procedure ImprimirPedido(pCarga, pCodInicio, pCodFim: integer; pAjuste: Currency = -1);
  procedure IncrementaLinha();
  begin
    if (DMPedidoVenda.Linha = 31) then
    begin
        DMPedidoVenda.rdprntPedido.Novapagina;
    end
    else
      DMPedidoVenda.Linha := DMPedidoVenda.Linha + 1;
  end;
begin
  vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE... GERANDO IMPRESSÃO...', 0);
  try
    AbrirQueryImpressao(pCarga, pCodInicio, pCodFim, pAjuste);

    if not(DMPedidoVenda.fdqryIMPRIME_PEDIDO.RecordCount > 0) then
      raise Exception.Create('Não existe pedido a ser impresso no intervalo informado');

    DMPedidoVenda.rdprntPedido.Abrir;

    DMPedidoVenda.fdqryIMPRIME_PEDIDO.First;
    while not (DMPedidoVenda.fdqryIMPRIME_PEDIDO.Eof) do
    begin
      DMPedidoVenda.Linha := 2;
      if not(DMPedidoVenda.fdqryIMPRIME_PEDIDO.Bof) then
        DMPedidoVenda.rdprntPedido.Novapagina;

      if DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OCULTAR_EMPRESA.AsString <> 'S' then
      begin
        DMPedidoVenda.rdprntPedido.Impf(DMPedidoVenda.Linha, Round(48 - (Length(TGlobal.GetInstance.EmpFantasia)/2)), TGlobal.GetInstance.EmpFantasia, [comp12, negrito]);
        IncrementaLinha();
        DMPedidoVenda.rdprntPedido.Impf(DMPedidoVenda.Linha, Round(48 - (Length('FONE: ' + UClassGlobal.TGlobal.GetInstance.EmpTelefone)/2)), 'FONE: ' + UClassGlobal.TGlobal.GetInstance.EmpTelefone, []);
        DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 78, FormatDateTime('DD/MM/YYYY HH:MM', getNow));
        IncrementaLinha();
        DMPedidoVenda.rdprntPedido.LinhaH(DMPedidoVenda.Linha, 01, 96, 0, false);
        IncrementaLinha();
      end;

      if (DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_STATUS.AsString = 'O') then
        DMPedidoVenda.rdprntPedido.Impf(DMPedidoVenda.Linha, 01, ' ORCAMENTO: ' + FormatFloat('000000', DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_ID.AsInteger), [negrito])
      else
      begin
        DMPedidoVenda.rdprntPedido.Impf(DMPedidoVenda.Linha, 01, ' PEDIDO: ' + FormatFloat('000000', DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_ID.AsInteger), [negrito]);
        DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 17, 'OP: ' + Copy(DMPedidoVenda.fdqryIMPRIME_PEDIDONOP_DESCRICAO.AsString, 01, 16) );
      end;
      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 38, 'VENDEDOR: ' + Copy(DMPedidoVenda.fdqryIMPRIME_PEDIDOVDR_RSOCIAL_NOME.AsString, 01, 16) );
      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 65, 'EMISSAO: ' + FormatDateTime('DD/MM/YY', DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_DT_EMISSAO.AsDateTime));
      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 83, 'HORA: ' + FormatDateTime('HH:MM', DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_DT_LANCAMENTO.AsDateTime));
      IncrementaLinha();
      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 01, copy(' CLIENTE: ' + FormatFloat('00000', DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_CLIENTE.AsInteger) + ' - ' + DMPedidoVenda.fdqryIMPRIME_PEDIDOCLI_RSOCIAL_NOME.AsString, 1, 58));
      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 65, Copy('FORMA PAGTO: ' + DMPedidoVenda.fdqryIMPRIME_PEDIDOFPG_DESCRICAO.AsString, 01, 32));
      IncrementaLinha();
      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 01, copy(' FANTASIA: ' + DMPedidoVenda.fdqryIMPRIME_PEDIDOCLI_FANTASIA_APELIDO.AsString, 01, 69) );
      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 65, 'CNPJ: ' + TGlobal.GetInstance.FormatarCampo('CNPJ', DMPedidoVenda.fdqryIMPRIME_PEDIDOCLI_CNPJ_CPF.AsString));
      IncrementaLinha();
      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 01, ' ENDERECO: ' + copy(DMPedidoVenda.fdqryIMPRIME_PEDIDOCLI_ENDERECO.AsString, 1 ,69) + ', ' + copy(DMPedidoVenda.fdqryIMPRIME_PEDIDOCLI_NUMERO.AsString, 1, 8));
      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 79, ' CEP: ' +copy(TGlobal.GetInstance.FormatarCampo('CEP', DMPedidoVenda.fdqryIMPRIME_PEDIDOCLI_CEP.AsString),1 ,9));
      IncrementaLinha();
      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 01, ' BAIRRO: ' + copy(DMPedidoVenda.fdqryIMPRIME_PEDIDOCLI_BAIRRO.AsString,1 ,28));
      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 39, 'CIDADE: ' + copy(DMPedidoVenda.fdqryIMPRIME_PEDIDOCID_NOME.AsString, 1, 24) + ' - ' + copy(DMPedidoVenda.fdqryIMPRIME_PEDIDOEST_SIGLA.AsString, 1, 2));
      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 76, 'TEL: ' + copy(DMPedidoVenda.fdqryIMPRIME_PEDIDOCLI_TELEFONE.AsString, 1, 13));
      IncrementaLinha();

      if (DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_ENDERECO_ENTREGA.AsInteger > 0) then
      begin
        DMPedidoVenda.rdprntPedido.LinhaH(DMPedidoVenda.Linha, 01, 96, 0, false);
        IncrementaLinha();
        DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 01, ' END. ENTREGA: ' + copy(DMPedidoVenda.fdqryIMPRIME_PEDIDOEND_ENDERECO.AsString, 1 ,69) + ', ' + copy(DMPedidoVenda.fdqryIMPRIME_PEDIDOEND_NUMERO.AsString, 1, 8));
        DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 79, ' CEP: ' + copy(TGlobal.GetInstance.FormatarCampo('CEP', DMPedidoVenda.fdqryIMPRIME_PEDIDOEND_CEP.AsString),1 ,9));
        IncrementaLinha();
        DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 01, ' BAIRRO: ' + copy(DMPedidoVenda.fdqryIMPRIME_PEDIDOEND_BAIRRO.AsString,1 ,28));
        DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 39, 'CIDADE: ' + copy(DMPedidoVenda.fdqryIMPRIME_PEDIDOEND_CID_NOME.AsString, 1, 24) + ' - ' + copy(DMPedidoVenda.fdqryIMPRIME_PEDIDOEND_EST_SIGLA.AsString, 1, 2));
        IncrementaLinha();
        DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 01, ' CNPJ: ' + TGlobal.GetInstance.FormatarCampo('CNPJ', DMPedidoVenda.fdqryIMPRIME_PEDIDOEND_CNPJ.AsString));
        IncrementaLinha();
      end;

      DMPedidoVenda.rdprntPedido.LinhaH(DMPedidoVenda.Linha, 01, 96, 0, false);
      IncrementaLinha();
      DMPedidoVenda.rdprntPedido.ImpF(DMPedidoVenda.Linha, 1, ' QUANTIDADE DESCRICAO MERCADORIA                        CODIGO   MARCA        UNIT      TOTAL  ', [negrito]);
      IncrementaLinha();
      DMPedidoVenda.rdprntPedido.LinhaH(DMPedidoVenda.Linha, 01, 96, 0, false);
      IncrementaLinha();

      UClassPedidoVenda.AbrirQueryImpressaoItens(DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_ID.AsInteger);

      if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ORDEM_ITENS_IMP.AsString = 'GRUPO') then
        DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.IndexFieldNames := 'PGRU_DESCRICAO; PEVI_DESCRICAO'
      else
      if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ORDEM_ITENS_IMP.AsString = 'CODIGO') then
        DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.IndexFieldNames := 'PEVI_PRODUTO'
      else
      if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ORDEM_ITENS_IMP.AsString = 'SEQUENCIA') then
        DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.IndexFieldNames := 'PEVI_SEQUENCIA'
      else
        DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.IndexFieldNames := 'PRD_DESCRICAO';

      DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.First;

      while not (DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.Eof) do
      begin
        with DMPedidoVenda.rdprntPedido do
        begin
          ImpVal(DMPedidoVenda.Linha, 02, '##,###.###', DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_QUANTIDADE.AsCurrency, []);
          Impf(DMPedidoVenda.Linha, 13, copy(DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_DESCRICAO.AsString, 1, 70), [comp20], 0);
          ImpVal(DMPedidoVenda.Linha, 57, '######0',DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_PRODUTO.AsInteger, []);
          Imp(DMPedidoVenda.Linha, 66, copy(DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPMAR_DESCRICAO.AsString, 1, 11));
          ImpVal(DMPedidoVenda.Linha, 76, '#,##0.00', DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_VALOR_UNITARIO.AsCurrency
                                                      - (DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_VALOR_DESCONTO.AsCurrency / DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_QUANTIDADE.AsCurrency)
                                                      + (DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency / DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_QUANTIDADE.AsCurrency) , []);
          ImpVal(DMPedidoVenda.Linha, 86, '##,##0.00', DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_VALOR_TOTAL.AsCurrency, []);

          IncrementaLinha();

          UClassPedidoVenda.AbrirQueryImpressaoItensGrade(DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_ID.AsInteger,
                                                          DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_SEQUENCIA.AsInteger);

          //Impressão da Grade
          if (DMPedidoVenda.fdqryIMPRIME_PEDIDO_GRADE.RecordCount > 0) then
          begin
            while not (DMPedidoVenda.fdqryIMPRIME_PEDIDO_GRADE.Eof) do
            begin
              ImpVal(DMPedidoVenda.Linha, 08, '##,###.###', DMPedidoVenda.fdqryIMPRIME_PEDIDO_GRADEPEVG_QUANTIDADE.AsCurrency, []);
              Impf(DMPedidoVenda.Linha, 19, Copy(DMPedidoVenda.fdqryIMPRIME_PEDIDO_GRADEGRA_DESCRICAO.AsString, 1, 70), [comp20], 0);
              IncrementaLinha();

              DMPedidoVenda.fdqryIMPRIME_PEDIDO_GRADE.Next;
            end;

//            DMPedidoVenda.rdprntPedido.LinhaH(DMPedidoVenda.Linha, 01, 96, 0, false);
//            IncrementaLinha();
          end;
        end;

        if (DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_OBSERVACAO.AsString <> EmptyStr) then
        begin
          DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 1, 'OBS: ');
          DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 6, Copy(DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_OBSERVACAO.AsString, 01, 85));
          IncrementaLinha();
          DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 6, Copy(DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_OBSERVACAO.AsString, 86, 85));
          IncrementaLinha();
          DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 6, Copy(DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEMPEVI_OBSERVACAO.AsString, 171, 85));
          IncrementaLinha();
        end;

        DMPedidoVenda.fdqryIMPRIME_PEDIDO_ITEM.Next;
      end;
      FecharQueryImpressaoItens;

      DMPedidoVenda.rdprntPedido.LinhaH(DMPedidoVenda.Linha, 01, 96, 0, false);
      IncrementaLinha();
      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 3, '  SUB TOTAL: ');
      DMPedidoVenda.rdprntPedido.ImpVal(DMPedidoVenda.Linha, 14, '###,##0.00', (DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_SUB_TOTAL.AsCurrency + DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_VALOR_ACRESCIMO.AsCurrency), []);
      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 40, '  DESCONTO: ');
      DMPedidoVenda.rdprntPedido.ImpVal(DMPedidoVenda.Linha, 50, '###,##0.00', DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_VALOR_DESCONTO.AsCurrency, []);
      DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 75, '  VALOR: ');
      DMPedidoVenda.rdprntPedido.ImpVal(DMPedidoVenda.Linha, 84, '###,##0.00', DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_VALOR_TOTAL.AsCurrency, []);
      IncrementaLinha();
      DMPedidoVenda.rdprntPedido.LinhaH(DMPedidoVenda.Linha, 01, 96, 0, false);
      if (DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_OBSERVACAO.AsString <> EmptyStr) then
      begin
        IncrementaLinha();
        DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 1, '  OBSERVACAO: ');
        IncrementaLinha();
        DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 1, '  ' + Copy(DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_OBSERVACAO.AsString, 01, 90));
        IncrementaLinha();
        DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 1, '  ' + Copy(DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_OBSERVACAO.AsString, 91, 90));
        IncrementaLinha();
        DMPedidoVenda.rdprntPedido.Imp(DMPedidoVenda.Linha, 1, '  ' + Copy(DMPedidoVenda.fdqryIMPRIME_PEDIDOPEV_OBSERVACAO.AsString, 181, 90));
        IncrementaLinha();
        DMPedidoVenda.rdprntPedido.LinhaH(DMPedidoVenda.Linha, 01, 96, 0, false);
        IncrementaLinha();
      end;
      DMPedidoVenda.fdqryIMPRIME_PEDIDO.Next;
    end;
  finally
    FreeAndNil(vHint);
    DMPedidoVenda.rdprntPedido.Fechar;
    FecharQueryImpressao;
  end;
end;

procedure ImprimirOrdemProducao(pPedido: integer);
var
  vRegistroOP: TBookmark;
  vRegistroOPItem: TBookmark;
  procedure IncrementaLinha();
  begin
    if (DMPedidoVenda.Linha = 65) then
      DMPedidoVenda.rdprtOrdemProducao.Novapagina
    else
      DMPedidoVenda.Linha := DMPedidoVenda.Linha + 1;
  end;
begin
  vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE... GERANDO IMPRESSÃO...', 0);
  AbrirQueryImpressao(0, pPedido, pPedido);
  UClassOrdemProducao.AbrirQueryImpressao('PED.VENDA', pPedido);
  try
    if not(DMPedidoVenda.fdqryLISTA_ORDEM_PRODUCAO.RecordCount > 0) then
      raise Exception.Create('Não existe Ordem de Produção a ser impressa no Pedido');
    DMPedidoVenda.rdprtOrdemProducao.Abrir;
    DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO.First;
    while not(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO.Eof) do
    begin
      DMPedidoVenda.rdprtOrdemProducao.ImpVal(DMPedidoVenda.Linha, 02, '00000000', DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOOP_ID.AsInteger, []);
      DMPedidoVenda.rdprtOrdemProducao.ImpVal(DMPedidoVenda.Linha, 14, '######0', DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOOP_PRODUTO.AsInteger, []);
      DMPedidoVenda.rdprtOrdemProducao.ImpF(DMPedidoVenda.Linha, 23, Copy(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOPRD_DESCRICAO.AsString, 01, 30), []);
      DMPedidoVenda.rdprtOrdemProducao.ImpF(DMPedidoVenda.Linha, 54, DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOOP_UNIDADE.AsString, []);
      DMPedidoVenda.rdprtOrdemProducao.ImpF(DMPedidoVenda.Linha, 57, DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOTIPO_PRODUTO.AsString, []);
      DMPedidoVenda.rdprtOrdemProducao.ImpVal(DMPedidoVenda.Linha, 71, ',0.###', DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOOP_QUANTIDADE.AsCurrency, []);
      DMPedidoVenda.rdprtOrdemProducao.ImpF(DMPedidoVenda.Linha, 80, Copy(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOCOL_NOME.AsString, 01, 15), []);
      IncrementaLinha();
      UClassOrdemProducao.AbrirQueryImpressaoItens(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOOP_ID.AsInteger);
      if (DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEM.RecordCount > 0) then
      begin
        try
          DMPedidoVenda.rdprtOrdemProducao.LinhaH(DMPedidoVenda.Linha, 01, 96, 0, false);
          IncrementaLinha();
          DMPedidoVenda.rdprtOrdemProducao.ImpF(DMPedidoVenda.Linha, 09, 'PROD/SERV  DESCRICAO                                          UN  QUANTIDADE ' , [negrito]);
          IncrementaLinha;
          DMPedidoVenda.rdprtOrdemProducao.LinhaH(DMPedidoVenda.Linha, 09, 84, 0, false);
          IncrementaLinha;
          DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEM.First;
          while not(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEM.Eof) do
          begin
            DMPedidoVenda.rdprtOrdemProducao.ImpVal(DMPedidoVenda.Linha, 11, '0000000', DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_PRODUTO.AsInteger, []);
            DMPedidoVenda.rdprtOrdemProducao.ImpF(DMPedidoVenda.Linha, 20, Copy(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMPRD_DESCRICAO.AsString, 01, 45), []);
            DMPedidoVenda.rdprtOrdemProducao.ImpF(DMPedidoVenda.Linha, 71, DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_UNIDADE.AsString, []);
            DMPedidoVenda.rdprtOrdemProducao.ImpVal(DMPedidoVenda.Linha, 75, '##,##0.000', DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_QUANTIDADE.AsCurrency, []);
            IncrementaLinha();
            DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEM.Next;
          end;
        finally
          UClassOrdemProducao.FecharQueryImpressaoItens;
        end;
      end;
      if (DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOOP_OBSERVACAO.AsString <> EmptyStr) then
      begin
        DMPedidoVenda.rdprtOrdemProducao.Impf(DMPedidoVenda.Linha, 1, '  OBSERVACAO: ', [negrito]);
        IncrementaLinha();
        DMPedidoVenda.rdprtOrdemProducao.Imp(DMPedidoVenda.Linha, 1, '  ' + Copy(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOOP_OBSERVACAO.AsString, 01, 90));
        IncrementaLinha();
        DMPedidoVenda.rdprtOrdemProducao.Imp(DMPedidoVenda.Linha, 1, '  ' + Copy(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOOP_OBSERVACAO.AsString, 91, 180));
        IncrementaLinha();
        DMPedidoVenda.rdprtOrdemProducao.Imp(DMPedidoVenda.Linha, 1, '  ' + Copy(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOOP_OBSERVACAO.AsString, 181, 271));
        IncrementaLinha();
      end;
      DMPedidoVenda.rdprtOrdemProducao.LinhaH(DMPedidoVenda.Linha, 01, 96, 0, false);
      IncrementaLinha();
      DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO.Next;
    end;
    IncrementaLinha();
    IncrementaLinha();
    DMPedidoVenda.rdprtOrdemProducao.Impf(DMPedidoVenda.Linha, 30, '_________________________________________ ', []);
    IncrementaLinha();
    DMPedidoVenda.rdprtOrdemProducao.Impf(DMPedidoVenda.Linha, 40, 'ASSINATURA RESPONSAVEL ', [negrito]);
  finally
    DMPedidoVenda.fdqryLISTA_ORDEM_PRODUCAO.EnableControls;
    FreeAndNil(vHint);
    DMPedidoVenda.rdprtOrdemProducao.Fechar;
    FecharQueryImpressao;
  end;
end;

procedure CalcularDescontoPedido(pTipo: string; pValor: Currency);
var
  vPorcentagem: Currency; // guarda desconto em porcentagem para aplicar nos itens
  vValorDesconto: Currency; // Armazenar Valor total de desconto que deve ser aplicado;
  vValorDiferencaDesconto, vPercDesconto: Currency; //Vai receber a diferença entre o desconto solicitado e o que o sistema calculou
  vTabelaPreco : TTabelaPreco;

  procedure AplicarDiferencaDesconto(pValorDesc: Currency);
  var
    Query: TFDQuery;
  begin
    // Calcular Itens
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
      // Exclui todos os itens
      Query.Close;
      Query.SQL.Clear;

      Query.SQL.Add('  update TB_PEDIDO_VENDA_ITEM set                                                                                                     ');
      Query.SQL.Add('    TB_PEDIDO_VENDA_ITEM.pevi_desc_rateado = (coalesce(TB_PEDIDO_VENDA_ITEM.pevi_desc_rateado,0) + cast(:Valor as numeric(15, 2))),   ');
      Query.SQL.Add('    TB_PEDIDO_VENDA_ITEM.pevi_valor_total = (TB_PEDIDO_VENDA_ITEM.pevi_valor_total - cast(:Valor as numeric(15, 2)))                  ');
      Query.SQL.Add('  where                                                                                                                               ');
      Query.SQL.Add('       (TB_PEDIDO_VENDA_ITEM.PEVI_EMPRESA = :PEVI_EMPRESA) and                                                                        ');
      Query.SQL.Add('       (TB_PEDIDO_VENDA_ITEM.PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA) and                                                              ');
      Query.SQL.Add('       (TB_PEDIDO_VENDA_ITEM.PEVI_APLICA_DESCONTO <> ''N'') and                                                                       ');
      Query.SQL.Add('       (TB_PEDIDO_VENDA_ITEM.pevi_sequencia in (select first 1 MAIOR_ITEM.pevi_sequencia FROM tb_pedido_venda_item MAIOR_ITEM         ');
      Query.SQL.Add('                                                where                                                                                 ');
      Query.SQL.Add('                                                  (MAIOR_ITEM.PEVI_EMPRESA = :PEVI_EMPRESA) and                                       ');
      Query.SQL.Add('                                                  (MAIOR_ITEM.PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA) and                             ');
      Query.SQL.Add('                                                  (MAIOR_ITEM.PEVI_APLICA_DESCONTO <> ''N'')                                          ');
      Query.SQL.Add('                                                   order by MAIOR_ITEM.pevi_sub_total desc ))                                         ');

      Query.ParamByName('Valor').AsCurrency            := pValorDesc;
      Query.ParamByName('PEVI_EMPRESA').AsInteger      := TGlobal.GetInstance.EmpId;
      Query.ParamByName('PEVI_PEDIDO_VENDA').AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
      Query.ExecSQL;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
  end;
begin
  // Toda vez antes de Calcular Desconto deve calcular primeiro com ZERO para zerar os descontos
  UClassPedidoVenda.RatearDescontoPedidoItem(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, 0);
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
  UClassPedidoVenda.CalcularValorPedidoVenda('A');
  vValorAplicavel := 0;
  vValorAplicavel := UClassPedidoVenda.RetornarValorAplicarDesc(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);
  vTabelaPreco := UClassTabelaPreco.RetornaDadosTabelaPreco(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO.AsInteger);

  if (pTipo = 'V') then
  begin
     vValorDesconto := pValor;
     if (vValorAplicavel < vValorDesconto) then
       raise Exception.Create('Valor do DESCONTO inválido.');

     // Encontrar porcentagem equivalente ao valor de desconto informado
     // pValor       esta para  PorcentagemDescnonto  assim como
     // TotalPedido  esta para  100%
     vPorcentagem := ((pValor * 100) / (vValorAplicavel));

     if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO.AsInteger > 0) then
     begin
       if (vPorcentagem > vTabelaPreco.TbpExcedente) then
         raise Exception.Create('Valor de desconto extrapola % máxima da Tabela de Preço. Verifique!');
     end;
  end
  else
  if (pTipo = 'P') then
  begin
    if (pValor > 100) then
      raise Exception.Create('Valor do DESCONTO inválido.');
    // Variavel que armazena porcentagem recebe valor que veio por parametro
    //    vValorDesconto := ((pValor * 100) / (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency));
    vPorcentagem := pValor;

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO.AsInteger > 0) then
    begin
      if (vPorcentagem > vTabelaPreco.TbpExcedente) then
        raise Exception.Create('Valor de desconto extrapola % máxima da Tabela de Preço. Verifique!');
    end;
  end
  else
  if (pTipo = 'T') then
  begin
    // Calcular Valor de desconto = Valor Total do pedido - Desconto dos itens - Valor que pedido deve apresentar
    vValorDesconto := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency - pValor);
    if (vValorDesconto > vValorAplicavel) then
      raise Exception.Create('Valor do DESCONTO inválido.');
    // Encontrar porcentagem equivalente ao valor de desconto informado
    // pValor       esta para  PorcentagemDescnonto  assim como
    // TotalPedido  esta para  100%
    vPorcentagem := ((vValorDesconto * 100) / vValorAplicavel);

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO.AsInteger > 0) then
    begin
      if (vPorcentagem > vTabelaPreco.TbpExcedente) then
        raise Exception.Create('Valor de desconto extrapola % máxima da Tabela de Preço. Verifique!');
    end;
  end;

  // Calcular Total Pedido
  UClassPedidoVenda.RatearDescontoPedidoItem(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, vPorcentagem);

  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
  UClassPedidoVenda.CalcularValorPedidoVenda('A');

  vValorDiferencaDesconto := 0;

  // Se desconto em valor e não deu o valor esperado calcula a diferença e coloca no item de maior valor
  if (pTipo = 'T') or (pTipo = 'V') then
  begin
    // Diferenca é Desconto Desejável do Desconto total que foi calculado pelo sistema
    vValorDiferencaDesconto := (vValorDesconto - DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_DESC_RAT.AsCurrency);
  end;

  // Se a diferença for maior que zero soma no desconto do maior item
  if (vValorDiferencaDesconto <> 0) then
  begin
    AplicarDiferencaDesconto(vValorDiferencaDesconto);
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
    UClassPedidoVenda.CalcularValorPedidoVenda('A');
  end;

  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_DESCONTO.AsString := pTipo;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESCONTO.AsCurrency    := pValor;

end;

procedure RatearDescontoPedidoItem(pPedido: Integer; pValor: Currency);
var
  QueryCalcular: TFDQuery;
begin
  // Calcular Itens
  QueryCalcular := TFDQuery.Create(nil);
  try
    QueryCalcular.Connection := DMBase.fdconBase;
    QueryCalcular.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    // Exclui todos os itens
    QueryCalcular.Close;
    QueryCalcular.SQL.Clear;

    QueryCalcular.SQL.Add('  update TB_PEDIDO_VENDA_ITEM set                                                                                                                                     ');
    QueryCalcular.SQL.Add('  pevi_desc_rateado = round(((pevi_sub_total - coalesce(pevi_valor_desconto, 0) + coalesce(pevi_valor_acrescimo, 0)) *  cast(:Desc as numeric(15, 4))), 2) ,          ');
    QueryCalcular.SQL.Add('  pevi_valor_total = ((pevi_sub_total - coalesce(pevi_valor_desconto, 0) + coalesce(pevi_acresc_rateado, 0) + coalesce(pevi_valor_acrescimo, 0)) -                    ');
    QueryCalcular.SQL.Add('                       round(((pevi_sub_total - coalesce(pevi_valor_desconto, 0) + coalesce(pevi_valor_acrescimo, 0)) *  cast(:Desc as numeric(15, 4))), 2))          ');
    QueryCalcular.SQL.Add('  where (PEVI_EMPRESA = :PEVI_EMPRESA) and                                                                                                                            ');
    QueryCalcular.SQL.Add('        (PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA) and                                                                                                                  ');
    QueryCalcular.SQL.Add('        ((PEVI_APLICA_DESCONTO <> ''N'') or (PEVI_APLICA_DESCONTO is null))                                                                                           ');

    QueryCalcular.ParamByName('Desc').AsCurrency             := (pValor / 100);
    QueryCalcular.ParamByName('PEVI_EMPRESA').AsInteger      := TGlobal.GetInstance.EmpId;
    QueryCalcular.ParamByName('PEVI_PEDIDO_VENDA').AsInteger := pPedido;

    QueryCalcular.ExecSQL;
    QueryCalcular.Close;
  finally
    FreeAndNil(QueryCalcular);
  end;
end;

//Itens do pedido
procedure AbrirQueryItem(pAbertura: TParametro);
begin
  // Abrir Query para manutenção do Item do Pedido
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Close;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.ParamByName('pevi_pedido_venda').AsInteger := pAbertura.pInteger01;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.ParamByName('pevi_sequencia').AsInteger := pAbertura.pInteger02;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Open;

  UClassPedidoVenda.AbrirQueryListaGradesItem(pAbertura);
end;

procedure AbrirQueryItemEntrega(pAbertura: TParametro);
begin
  // Abrir Query para manutenção do Item do Pedido
  DMPedidoVenda.fdqryTB_PED_VENDA_ITEM_ENTREGUE.Close;
  DMPedidoVenda.fdqryTB_PED_VENDA_ITEM_ENTREGUE.ParamByName('peve_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryTB_PED_VENDA_ITEM_ENTREGUE.ParamByName('peve_pedido_venda').AsInteger := pAbertura.pInteger01;
  DMPedidoVenda.fdqryTB_PED_VENDA_ITEM_ENTREGUE.ParamByName('peve_sequencia').AsInteger := pAbertura.pInteger03;
  DMPedidoVenda.fdqryTB_PED_VENDA_ITEM_ENTREGUE.Open;
end;

procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
begin
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryItem(pAbertura);

    // 2 - Incluir o novo registro
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Insert;

    // 3 - Buscar o ultimo sequencial
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA.AsInteger := pAbertura.pInteger01;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger := SequencialPedidoItens(pAbertura.pInteger01);
    pAbertura.pInteger02 := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_APLICA_DESCONTO.AsString := 'S';
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsCurrency      := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsCurrency     := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESC_RATEADO.AsCurrency := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESC_RATEADO.AsCurrency := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsCurrency     := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString   := 'V';
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO.AsString  := 'V';
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_RECALCULAR_DESC.AsString := 'S';

    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency  := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency  := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_FRETE.AsCurrency     := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_COMISSAO.AsCurrency  := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency     := 0;

    // 4 - Preecher os campos chave
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_COMISSAO.AsFloat := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_COMISSAO.AsFloat;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_COMISSAO_SUPERVISOR.AsFloat := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_COMISSAO_SUPERVISOR.AsFloat;

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO.AsInteger > 0) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO.AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO.AsInteger;

    if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SETOR_MOV.AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SETOR_MOV.AsInteger;

    UClassPedidoVenda.AbrirQueryListaGradesItem(pAbertura);
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Edit;

    // Copiar Query para Auditar
    QryItemAnterior := TFDQuery.Create(nil);
    QryItemAnterior.Connection := DMBase.fdconBase;
    QryItemAnterior.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    QryItemAnterior.Close;
    QryItemAnterior.SQL.Clear;
    QryItemAnterior.SQL.Text := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.SQL.Text;
    QryItemAnterior.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryItemAnterior.ParamByName('pevi_pedido_venda').AsInteger := pAbertura.pInteger01;
    QryItemAnterior.ParamByName('pevi_sequencia').AsInteger := pAbertura.pInteger02;
    QryItemAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
  end;
end;

procedure IniciarCadastroItemEntrega(Acao: string; pAbertura: TParametro);
begin
  DMPedidoVenda.fdqryTB_PED_VENDA_ITEM_ENTREGUE.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger03 := 0;
    AbrirQueryItemEntrega(pAbertura);

    // 2 - Incluir o novo registro
    DMPedidoVenda.fdqryTB_PED_VENDA_ITEM_ENTREGUE.Insert;

    // 3 - Buscar o ultimo sequencial
    DMPedidoVenda.fdqryTB_PED_VENDA_ITEM_ENTREGUEPEVE_EMPRESA.AsInteger            := TGlobal.GetInstance.EmpId;
    DMPedidoVenda.fdqryTB_PED_VENDA_ITEM_ENTREGUEPEVE_PEDIDO_VENDA.AsInteger       := pAbertura.pInteger01;
    DMPedidoVenda.fdqryTB_PED_VENDA_ITEM_ENTREGUEPEVE_SEQUENCIA_PRODUTO.AsInteger  := pAbertura.pInteger02;
    DMPedidoVenda.fdqryTB_PED_VENDA_ITEM_ENTREGUEPEVE_SEQUENCIA.AsInteger          := SequencialPedidoItensEntrega(pAbertura.pInteger01, DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger);

    // 4 - Preecher os campos chave
    DMPedidoVenda.fdqryTB_PED_VENDA_ITEM_ENTREGUEPEVE_PRODUTO.AsInteger       := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger;
    DMPedidoVenda.fdqryTB_PED_VENDA_ITEM_ENTREGUEPEVE_DATA_ENTREGA.AsDateTime := getDate;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItemEntrega(pAbertura);
  end;
end;

procedure FinalizarCadastroItem(Botao, Acao, Origem: string);  //Origem indica se vem do mobile (M) ou de pedido digitado(P); Leo
var
  mensagem: string;
  vPedidoID, vDescPedido: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vPedidoID   := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString;
    vDescPedido := Copy('Item: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsString + ' - ' + UClassProduto.RetornarDadosProduto(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger).PrdDescricao,01,100);
    if (Acao = 'I') or (Acao = 'V') or (Acao = 'A')then
    begin
      if (Acao <> 'V') then
        CalcularValorPedidoItem(Acao, Origem, vRecalculando);

      // Gravar Pedido
      if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.State in [dsEdit, dsInsert]) then
        DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Post;

      // Gravar Pedido
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.State in [dsEdit, dsInsert]) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir item pedido
      UClassPedidoVenda.ExcluirGradesPedido(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA.AsInteger, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger);
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Delete;

    end;
    // Auditar se Estiver Alterando Pedido e Ação do Item for diferente de Visualizar
    if (vAcaoManutencao = 'A') and (Acao <> 'V') then
    begin
      QryItemNovo := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM;
      UClassAuditoria.AuditarQuery('TB_PEDIDO_VENDA', 'PEDIDO VENDA ITEM', vPedidoID, vDescPedido, Acao, getNow, QryItemAnterior, QryItemNovo, DMPedidoVenda.fdtrnsPedidoVenda, TGlobal.GetInstance.UsuId);
    end;
    if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
      DMPedidoVenda.fdtrnsPedidoVenda.CommitRetaining;
  end;
  if (Botao = 'CAN') then
  begin
    // Excluir item pedido
    if (Acao = 'I') then
      UClassPedidoVenda.ExcluirGradesPedido(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA.AsInteger,
                                            DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger);
    if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.State in [dsEdit, dsInsert]) then
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Cancel;
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.State in [dsEdit, dsInsert]) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Cancel;
  end;
  UClassPedidoVenda.FecharQueryListaGradesItem();
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Close;
end;

procedure FinalizarCadastroItemEntrega(Botao, Acao: string);
var
  mensagem: string;
  vPedidoID, vDescPedido: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vPedidoID   := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString;
    vDescPedido := Copy('Item Entregue: ' + DMPedidoVenda.fdqryTB_PED_VENDA_ITEM_ENTREGUEPEVE_PRODUTO.AsString + ' - ' + UClassProduto.RetornarDadosProduto(DMPedidoVenda.fdqryTB_PED_VENDA_ITEM_ENTREGUEPEVE_PRODUTO.AsInteger).PrdDescricao, 1, 80) + ' Quantidade: ' + DMPedidoVenda.fdqryTB_PED_VENDA_ITEM_ENTREGUEPEVE_QUANTIDADE.AsString;
    if (Acao = 'I') or (Acao = 'V') or (Acao = 'A')then
    begin
      // Gravar Pedido
      if (DMPedidoVenda.fdqryTB_PED_VENDA_ITEM_ENTREGUE.State in [dsEdit, dsInsert]) then
        DMPedidoVenda.fdqryTB_PED_VENDA_ITEM_ENTREGUE.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir item pedido
      DMPedidoVenda.fdqryTB_PED_VENDA_ITEM_ENTREGUE.Delete;
    end;
    // Auditar se Estiver Alterando Pedido e Ação do Item for diferente de Visualizar
    if (vAcaoManutencao = 'A') and (Acao <> 'V') then
    begin
      QryItemNovo := DMPedidoVenda.fdqryTB_PED_VENDA_ITEM_ENTREGUE;
      UClassAuditoria.AuditarQuery('TB_PEDIDO_VENDA', 'PEDIDO VENDA ITEM ENTREGUE', vPedidoID, vDescPedido, Acao, getNow, QryItemAnterior, QryItemNovo, DMPedidoVenda.fdtrnsPedidoVenda, TGlobal.GetInstance.UsuId);
    end;
    if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
      DMPedidoVenda.fdtrnsPedidoVenda.CommitRetaining;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMPedidoVenda.fdqryTB_PED_VENDA_ITEM_ENTREGUE.State in [dsEdit, dsInsert]) then
      DMPedidoVenda.fdqryTB_PED_VENDA_ITEM_ENTREGUE.Cancel;
  end;
  DMPedidoVenda.fdqryTB_PED_VENDA_ITEM_ENTREGUE.Close;
end;

function SequencialPedidoItens(pPedido: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_pedido_venda_item.pevi_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_pedido_venda_item                                                   ');
    Query.SQL.Add('where                                                                       ');
    Query.SQL.Add('  (tb_pedido_venda_item.pevi_empresa = :pevi_empresa) and                   ');
    Query.SQL.Add('  (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_venda)             ');
    Query.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevi_pedido_venda').AsInteger := pPedido;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

function SequencialPedidoItensEntrega(pPedido, pSeqProduto: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_pedido_venda_item_entregue.peve_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_pedido_venda_item_entregue                                                   ');
    Query.SQL.Add('where                                                                                ');
    Query.SQL.Add('  (tb_pedido_venda_item_entregue.peve_empresa = :peve_empresa) and                   ');
    Query.SQL.Add('  (tb_pedido_venda_item_entregue.peve_pedido_venda = :peve_pedido_venda) and         ');
    Query.SQL.Add('  (tb_pedido_venda_item_entregue.peve_sequencia_produto = :peve_sequencia_produto)   ');
    Query.ParamByName('peve_empresa').AsInteger           := TGlobal.GetInstance.EmpId;
    Query.ParamByName('peve_pedido_venda').AsInteger      := pPedido;
    Query.ParamByName('peve_sequencia_produto').AsInteger := pSeqProduto;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

function VerificaExistenciaProduto(pPedido, pProduto: integer; pUN: String): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add('select first 1 tb_pedido_venda_item.pevi_produto                              ');
    Query.SQL.Add('from tb_pedido_venda_item                                                     ');
    Query.SQL.Add('where                                                                         ');
    Query.SQL.Add('       (tb_pedido_venda_item.pevi_empresa =         :pevi_empresa)            ');
    Query.SQL.Add('   and (tb_pedido_venda_item.pevi_pedido_venda =    :pevi_pedido_venda)       ');
    Query.SQL.Add('   and (tb_pedido_venda_item.pevi_produto =         :pevi_produto)            ');
    Query.SQL.Add('   and (tb_pedido_venda_item.pevi_un_venda =         :pevi_un_venda)            ');

    Query.ParamByName('pevi_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevi_pedido_venda').AsInteger := pPedido;
    Query.ParamByName('pevi_produto').AsInteger  := pProduto;
    Query.ParamByName('pevi_un_venda').AsString  := pUN;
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

function VerificarItemEstoqueZerado(pPDV: integer): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('  select first 1 tb_pedido_venda_item.pevi_sequencia                    ');
    Query.SQL.Add('  from tb_pedido_venda_item                                             ');
    Query.SQL.Add('  where                                                                 ');
    Query.SQL.Add('       (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)              ');
    Query.SQL.Add('     and                                                                ');
    Query.SQL.Add('       (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_venda)    ');
    Query.SQL.Add('     and                                                                ');
    Query.SQL.Add('       ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_pedido_venda_item.pevi_empresa, tb_pedido_venda_item.pevi_produto, current_date)) <= 0) ');

    Query.ParamByName('pevi_empresa').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevi_pedido_venda').AsInteger   := pPDV;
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

procedure ExcluirPedidoVendaItem(pPedido: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_pedido_venda_item               ');
    Query.SQL.Add(' where (pevi_empresa = :pevi_empresa) and       ');
    Query.SQL.Add('      (pevi_pedido_venda = :pevi_pedido_venda)  ');
    Query.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevi_pedido_venda').AsInteger := pPedido;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure RacalcularItensPedido(pDescAcres: Boolean);
var
  vAberturaItem: TParametro;
begin
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.DisableControls;
  try
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.First;
    while not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Eof) do
    begin
      vAberturaItem.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
      vAberturaItem.pInteger02 := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger;
      UClassPedidoVenda.IniciarCadastroItem('A', vAberturaItem);
      try
        if (pDescAcres) then
          UClassPedidoVenda.CarregarDadosFormaPagtoItem();
      finally
        vRecalculando := 'S';
        UClassPedidoVenda.FinalizarCadastroItem('CON',
                                                'A',
                                                DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString);
        vRecalculando := 'N';
      end;
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Next;
    end;
  finally
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.EnableControls;
  end;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
  UClassPedidoVenda.CalcularValorPedidoVenda('A');
end;

procedure CalcularValorPedidoItem(Acao, Origem: string; pRecalculando: string = 'N');
begin
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    //Aqui faço os calculos da tabela de preço
    // CALCULAR UNITÁRIO PELO CALCULO DOLLAR NET
    // Valor Unitári em reais
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DOLLAR_UN.AsCurrency > 0) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency := (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DOLLAR_UN.AsCurrency /
                                                                               DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TX_IMP.AsCurrency *
                                                                               DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DOLLAR_ATUAL.AsCurrency);

      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DOLLAR.AsCurrency := (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DOLLAR_UN.AsCurrency * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency);
    end;

    // Calcular Valor Produtos ou SubTotal (Qtde * Unitário)
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat
                                                                                                      * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat), 4);
    // Calcular desconto do item
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat > 0) Then
    begin

      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString = 'V') then
      begin
        if(Origem = 'M')then
        begin
          if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_VERSAO_TABLET.AsString = 'N') then
            DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat), 4)
          else
            DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat *
                                                                                                                    (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency -
                                                                                                                     DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat)), 4);
        end
        else
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat *
                                                                                                                   DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat), 2);
      end
      else
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString = 'P') then
      begin
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_RECALCULAR_DESC.AsString = 'S') then
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency := TGlobal.GetInstance.Arredondar(((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat
                                                                                                                  * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat) * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat) / 100, 2)
        else
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO_FORMA_PAG.AsCurrency := TGlobal.GetInstance.Arredondar(((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat
                                                                                                                      * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat) * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat) / 100, 2);
      end
      else
      begin
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString = 'T') then
        begin
          if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_RECALCULAR_DESC.AsString = 'S') then
            DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL.AsCurrency -
                                                                                                                   DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat), 2);
        end;
      end;
    end
    else
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency :=  0;

    // Calcular desconto da forma de pagamento
    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_VERSAO_TABLET.AsString = 'N') then
    begin
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO_FORMA_PAG.AsFloat > 0) Then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO_FORMA.AsCurrency :=  TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat *
                                                                                                                        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO_FORMA_PAG.AsFloat), 2);
    end;

    // Calcular Acrescimo do item
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsFloat > 0) Then
    begin
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO.AsString = 'V') then
      begin
        if(Origem = 'M')then
        begin
          if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_VERSAO_TABLET.AsString = 'N') then
            DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsFloat * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat), 4)
          else
            DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat *
                                                                                                                     (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsFloat -
                                                                                                                      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency)), 4)
        end
        else
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat *
                                                                                    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsFloat), 2)
      end
      else
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO.AsString = 'P') then
      begin
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_RECALCULAR_ACRE.AsString = 'S') then
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency := TGlobal.GetInstance.Arredondar(((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat
                                                                                                                   * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat) * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsFloat) / 100, 2)
        else
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO_FORMA_PAG.AsCurrency := TGlobal.GetInstance.Arredondar(((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat
                                                                                                                   * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat) * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsFloat) / 100, 2);
      end
      else
      begin
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO.AsString = 'T') then
        begin
          if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_RECALCULAR_ACRE.AsString = 'S') then
            DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsFloat -
                                                                                                                   DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL.AsCurrency), 2);
        end;
      end;
    end
    else
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency := 0;
    // Total Item (SubItem - Desconto + Acrescimo)

    // Calcular desconto da forma de pagamento
    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_VERSAO_TABLET.AsString = 'N') then
    begin
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO_FORMA_PAG.AsFloat > 0) Then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO_FORMA.AsCurrency :=  TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat *
                                                                                                                        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO_FORMA_PAG.AsFloat), 2);
    end;

    if(Origem = 'M')then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL.AsCurrency
                                                                                                           - (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency
                                                                                                           + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO_FORMA.AsCurrency)
                                                                                                           - DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESC_RATEADO.AsCurrency
                                                                                                           + (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency
                                                                                                           + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO_FORMA.AsCurrency)
                                                                                                           + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESC_RATEADO.AsCurrency, 4);

    end
    else
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL.AsCurrency
                                                                                                           - DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency
                                                                                                           - DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO_FORMA.AsCurrency
                                                                                                           - DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESC_RATEADO.AsCurrency
                                                                                                           + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency
                                                                                                           + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO_FORMA.AsCurrency
                                                                                                           + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESC_RATEADO.AsCurrency, 2);
    end;

    // Calcular Comissão do item
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_COMISSAO.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency
                                                                                                             * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_COMISSAO.AsFloat) / 100, 4);

    // Calcular Comissão Supervisor do item
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_COMISSAO_SUPERVISOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency
                                                                                                             * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_COMISSAO_SUPERVISOR.AsFloat) / 100, 4);

    // Calcular Qtde que irá movimentar o estoque
    // Se fator de conversão for Multiplicar
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO.AsString = 'M') then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE.AsFloat := (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat
                                                                                  * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO.AsFloat)
    else // Se for Dividir
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO.AsString = 'D') then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE.AsFloat := (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat
                                                                                  / DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO.AsFloat)
    else
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE.AsFloat := (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat);

    // Garantir quantidade a baixar no estoque
    if not (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE.AsFloat > 0) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE.AsFloat := (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat);

    try
      SetRoundMode(rmUp);
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_VOLUME.AsString = 'D') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VOLUME.AsInteger > 0) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VOLUME_ITEM.AsInteger := Round(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE.AsFloat / DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VOLUME.AsInteger)
      else
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_VOLUME.AsString = 'M') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VOLUME.AsInteger > 0) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VOLUME_ITEM.AsInteger := Round(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE.AsFloat * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VOLUME.AsInteger)
      else
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VOLUME_ITEM.AsInteger := Round(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE.AsFloat);
    finally
      SetRoundMode(rmNearest);
    end;

    //CalcularSaldoFlexItem(Acao);
    //CalcularSaldoFlexItemNovo(Acao);
  end;
end;

procedure CalcularValorPedidoItemExportacaoRecepcao(Acao: string);
begin
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    // Calcular Valor Produtos ou SubTotal (Qtde * Unitário)
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat
                                                                                                      * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat), 2);
    // Calcular desconto do item
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat > 0) Then
    begin
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString = 'V') then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat *
                                                                                                                 DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat), 2)

      else
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString = 'P') then
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency := TGlobal.GetInstance.Arredondar(((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat
                                                                                                                  * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat) * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat) / 100, 2)
      else
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString = 'T') then
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL.AsCurrency -
                                                                                                                   DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat), 2);
    end
    else
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency :=  0;


    // Calcular Acrescimo do item
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsFloat > 0) Then
    begin
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO.AsString = 'V') then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat *
                                                                                  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsFloat), 2)

      else
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO.AsString = 'P') then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency := TGlobal.GetInstance.Arredondar(((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat
                                                                                                                 * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat) * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsFloat) / 100, 2)
      else
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO.AsString = 'T') then
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsFloat -
                                                                                                                   DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL.AsCurrency), 2);
    end
    else
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency := 0;


    // Total Item (SubItem - Desconto + Acrescimo)
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL.AsCurrency
                                                                                                         - DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency
                                                                                                         - DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESC_RATEADO.AsCurrency
                                                                                                         + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency
                                                                                                         + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESC_RATEADO.AsCurrency
                                                                                                         + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_FRETE.AsCurrency, 2);
    // Calcular Comissão do item
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_COMISSAO.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency
                                                                                                             * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_COMISSAO.AsFloat) / 100, 4);

    // Calcular Comissão Supervisor do item
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_COMISSAO_SUPERVISOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency
                                                                                                             * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_COMISSAO_SUPERVISOR.AsFloat) / 100, 4);



    // Calcular Qtde que irá movimentar o estoque
    // Se fator de conversão for Multiplicar
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO.AsString = 'M') then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE.AsFloat := (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat
                                                                                  * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO.AsFloat)
    else // Se for Dividir
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO.AsString = 'D') then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE.AsFloat := (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat
                                                                                  / DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO.AsFloat)
    else
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE.AsFloat := (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat);

    // Garantir quantidade a baixar no estoque
    if not (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE.AsFloat > 0) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE.AsFloat := (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat);

    try
      SetRoundMode(rmUp);
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_VOLUME.AsString = 'D') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VOLUME.AsInteger > 0) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VOLUME_ITEM.AsInteger := Round(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE.AsFloat / DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VOLUME.AsInteger)
      else
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_VOLUME.AsString = 'M') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VOLUME.AsInteger > 0) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VOLUME_ITEM.AsInteger := Round(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE.AsFloat * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VOLUME.AsInteger)
      else
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VOLUME_ITEM.AsInteger := Round(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE.AsFloat);
    finally
      SetRoundMode(rmNearest);
    end;

    //CalcularSaldoFlexItem(Acao);
    //CalcularSaldoFlexItemNovo(Acao);
  end;
end;


procedure CalcularSaldoFlexItem(Acao: string);
var
  objFormaPagto: TFormaPagto;
  vValorDesconto: Currency;
begin
  if ((Acao <> 'I') or (Acao <> 'A')) and not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger > 0) then
    Exit;

  objFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger);
  try
    if (objFormaPagto.FpgAcrecDesc = 'A') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_UNITARIO_FLEX.AsFloat := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat +
                                                                            (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat * objFormaPagto.FpgValorAcresDesc / 100), 4);
    end;

    if (objFormaPagto.FpgAcrecDesc = 'D') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_UNITARIO_FLEX.AsFloat := (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat -
                                                                            (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat * objFormaPagto.FpgValorAcresDesc / 100));
    end;
    vValorDesconto := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency *
                                   (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat * objFormaPagto.FpgValorAcresDesc / 100), 2);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TOTAL_FLEX.AsFloat := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency), 2) - vValorDesconto;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SALDO_FLEX.AsFloat := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency - DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TOTAL_FLEX.AsFloat), 2);
  finally
    FreeAndNil(objFormaPagto);
  end;
end;

procedure CalcularSaldoFlexItemNovo(Acao: string);
var
  //objFormaPagto: TFormaPagto;
  vValorDesconto: Currency;
begin
  try
    //unitario
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TOTAL_FLEX.AsFloat := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency), 2) - vValorDesconto;
    //total
   DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SALDO_FLEX.AsFloat := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency - DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TOTAL_FLEX.AsFloat), 2);
  finally
    //FreeAndNil(objFormaPagto);
  end;
end;

procedure AlterarSelecaoItens(pPDV: Integer; pSelecionar: string);
var
  QueryAlterarItens: TFDQuery;
begin
  QueryAlterarItens := TFDQuery.Create(nil);
  try
    QueryAlterarItens.Connection := DMBase.fdconBase;
    QueryAlterarItens.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    // Exclui todos os itens
    QueryAlterarItens.Close;
    QueryAlterarItens.SQL.Clear;
    QueryAlterarItens.SQL.Add('  update TB_PEDIDO_VENDA_ITEM                     ');
    QueryAlterarItens.SQL.Add('        set PEVI_SELECIONADO = :PEVI_SELECIONADO  ');
    QueryAlterarItens.SQL.Add('  where (PEVI_EMPRESA = :PEVI_EMPRESA) and        ');
    QueryAlterarItens.SQL.Add('        (PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA)  ');
    QueryAlterarItens.ParamByName('PEVI_SELECIONADO').AsString := pSelecionar;
    QueryAlterarItens.ParamByName('PEVI_EMPRESA').AsInteger    := TGlobal.GetInstance.EmpId;
    QueryAlterarItens.ParamByName('PEVI_PEDIDO_VENDA').AsInteger   := pPDV;
    QueryAlterarItens.ExecSQL;
    QueryAlterarItens.Close;
  finally
    FreeAndNil(QueryAlterarItens);
  end;
end;

procedure CalcularValorNotaFiscal(pPedido: Integer; pAjuste: Currency; pDestacaDescAcresc: string);
var
  QueryCalcular: TFDQuery;
begin
  // Calcular Itens
  QueryCalcular := TFDQuery.Create(nil);
  try
    QueryCalcular.Connection := DMBase.fdconBase;
    QueryCalcular.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    // Exclui todos os itens
    QueryCalcular.Close;
    QueryCalcular.SQL.Clear;

    if (pDestacaDescAcresc = 'R') then   {Após ratear o valor da despesa da capa do pedido para os itens, pegar o campo do item do pedido que contém o valor da despesa e fazer somar com o total da nota.}
    begin
      QueryCalcular.SQL.Add('  update TB_PEDIDO_VENDA_ITEM set                                                                                                                                                                            ');
      QueryCalcular.SQL.Add('  PEVI_VALOR_UNITARIO_NF = cast(:ajuste as numeric(15,2)) * (case tb_pedido_venda_item.pevi_selecionado                                                                                                      ');
      QueryCalcular.SQL.Add('                                                               when ''S'' then (tb_pedido_venda_item.pevi_valor_unitario -(coalesce(tb_pedido_venda_item.pevi_valor_desconto, 0) / tb_pedido_venda_item.pevi_quantidade)  ');
      QueryCalcular.SQL.Add('                                                                                                                         +((coalesce(tb_pedido_venda_item.pevi_valor_acrescimo, 0) + coalesce(tb_pedido_venda_item.pevi_valor_frete_rat, 0)) ');
      QueryCalcular.SQL.Add('                                                                                                                         / tb_pedido_venda_item.pevi_quantidade)) ');
      QueryCalcular.SQL.Add('                                                               when ''N'' then 0                                                                                                                             ');
      QueryCalcular.SQL.Add('                                                              end),                                                                                                                                          ');
      QueryCalcular.SQL.Add('  PEVI_VALOR_TOTAL_NF = cast(cast(:ajuste as numeric(15,2)) * ((case tb_pedido_venda_item.pevi_selecionado                      ');
      QueryCalcular.SQL.Add('                                                                    when ''S'' then tb_pedido_venda_item.pevi_valor_total       ');
      QueryCalcular.SQL.Add('                                                                    when ''N'' then 0                                           ');
      QueryCalcular.SQL.Add('                                                              end) + coalesce(tb_pedido_venda_item.pevi_desp_acessoria,0)) as numeric(15,2))             ');
      QueryCalcular.SQL.Add('  where (PEVI_EMPRESA = :PEVI_EMPRESA) and                                                                                                                                                                   ');
      QueryCalcular.SQL.Add('        (PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA)                                                                                                                                                             ');

      QueryCalcular.ParamByName('ajuste').AsCurrency           := (pAjuste / 100);
      QueryCalcular.ParamByName('PEVI_EMPRESA').AsInteger      := TGlobal.GetInstance.EmpId;
      QueryCalcular.ParamByName('PEVI_PEDIDO_VENDA').AsInteger := pPedido;
    end
    else
    begin
//      QueryCalcular.SQL.Add('update TB_PEDIDO_VENDA_ITEM set                                                                                                                                 ');
//      QueryCalcular.SQL.Add('   PEVI_VALOR_UNITARIO_NF = cast(:ajuste as numeric(15,2)) * (case tb_pedido_venda_item.pevi_selecionado                                                        ');
//      QueryCalcular.SQL.Add('                                                                when ''S'' then ((tb_pedido_venda_item.pevi_valor_total - coalesce(tb_pedido_venda_item.pevi_desp_acessoria,0)) / tb_pedido_venda_item.pevi_quantidade)  ');
//      QueryCalcular.SQL.Add('                                                               when ''S'' then (tb_pedido_venda_item.pevi_valor_unitario -(coalesce(tb_pedido_venda_item.pevi_valor_desconto, 0) / tb_pedido_venda_item.pevi_quantidade)  ');
//      QueryCalcular.SQL.Add('                                                                                                                         +((coalesce(tb_pedido_venda_item.pevi_valor_acrescimo, 0) + coalesce(tb_pedido_venda_item.pevi_valor_frete_rat, 0)) ');
//      QueryCalcular.SQL.Add('                                                                                                                         / tb_pedido_venda_item.pevi_quantidade)) ');
//      QueryCalcular.SQL.Add('                                                                when ''N'' then 0                                                                               ');
//      QueryCalcular.SQL.Add('                                                               end),                                                                                            ');
//      QueryCalcular.SQL.Add('                                                                                                                                                                ');
//      QueryCalcular.SQL.Add('                                                                                                                               ');
//      QueryCalcular.SQL.Add('                                                                                                                               ');
//      QueryCalcular.SQL.Add('                                                                                                                               ');
//      QueryCalcular.SQL.Add('PEVI_VALOR_TOTAL_NF = cast(cast(:ajuste as numeric(15,2)) * ((case tb_pedido_venda_item.pevi_selecionado                      ');
//      QueryCalcular.SQL.Add('                                                                    when ''S'' then (tb_pedido_venda_item.pevi_valor_total)    ');
//      QueryCalcular.SQL.Add('                                                                    when ''N'' then 0                                          ');
//      QueryCalcular.SQL.Add('                                                              end) + coalesce(tb_pedido_venda_item.pevi_desp_acessoria,0)) as numeric(15,2)) ');
//      QueryCalcular.SQL.Add('   where (PEVI_EMPRESA = :PEVI_EMPRESA) and                                                                                    ');
//      QueryCalcular.SQL.Add('         (PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA)                                                                              ');
      QueryCalcular.SQL.Add('update TB_PEDIDO_VENDA_ITEM set                                                                                                                                 ');
      QueryCalcular.SQL.Add('   PEVI_VALOR_UNITARIO_NF = cast(:ajuste as numeric(15,2)) * (case tb_pedido_venda_item.pevi_selecionado                                                        ');
      QueryCalcular.SQL.Add('                                                                when ''S'' then ((tb_pedido_venda_item.pevi_valor_total - coalesce(tb_pedido_venda_item.pevi_desp_acessoria,0)) / tb_pedido_venda_item.pevi_quantidade)  ');
      QueryCalcular.SQL.Add('                                                                when ''N'' then 0                                                                               ');
      QueryCalcular.SQL.Add('                                                               end),                                                                                            ');
      QueryCalcular.SQL.Add('                                                                                                                                                                ');
      QueryCalcular.SQL.Add('                                                                                                                               ');
      QueryCalcular.SQL.Add('                                                                                                                               ');
      QueryCalcular.SQL.Add('                                                                                                                               ');
      QueryCalcular.SQL.Add('PEVI_VALOR_TOTAL_NF = cast(cast(:ajuste as numeric(15,2)) * ((case tb_pedido_venda_item.pevi_selecionado                      ');
      QueryCalcular.SQL.Add('                                                                    when ''S'' then (tb_pedido_venda_item.pevi_valor_total)    ');
      QueryCalcular.SQL.Add('                                                                    when ''N'' then 0                                          ');
      QueryCalcular.SQL.Add('                                                              end) + coalesce(tb_pedido_venda_item.pevi_desp_acessoria,0))as numeric(15,2)) ');
      QueryCalcular.SQL.Add('   where (PEVI_EMPRESA = :PEVI_EMPRESA) and                                                                                    ');
      QueryCalcular.SQL.Add('         (PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA)                                                                              ');

      QueryCalcular.ParamByName('ajuste').AsCurrency           := (pAjuste / 100);
      QueryCalcular.ParamByName('PEVI_EMPRESA').AsInteger      := TGlobal.GetInstance.EmpId;
      QueryCalcular.ParamByName('PEVI_PEDIDO_VENDA').AsInteger := pPedido;
    end;
    QueryCalcular.ExecSQL;
    QueryCalcular.Close;
  finally
    FreeAndNil(QueryCalcular);
  end;

  if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
    DMPedidoVenda.fdtrnsPedidoVenda.Commit;

  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
  UClassPedidoVenda.CalcularValorPedidoVenda('A');

  //Tive que apelar por causa do arredondamento
  if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString = 'M') then
  begin
    if (TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_TOTAL_NOTA.AsCurrency, 2) > 0) then
    begin
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_AJUSTE.AsCurrency > 99.99) then
      begin
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency -
            DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_NOTA.AsCurrency) > 0
        then
            UClassPedidoVenda.ArredondarValorNotaFiscal;
      end;

      // Calcular Total Nota
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
      UClassPedidoVenda.CalcularValorPedidoVenda('A');
    end;
  end;
end;

procedure MovimentarEstoque(pAcao : string);
var
  objProdutoMov: TProdutoItem;
  objProdutoChassi: TProdutoVeicChassi;
  vAberturaGrade: TParametro;
  vStatus, vSaida: string;
  vSaidaNumero: Integer;
  vPrecoCusto: Currency;
  ObjMovConta: TMovimentoConta;
  vQtdeEstoqueGrade: Currency;
begin
  vPrecoCusto := 0;
  // Se acao for INCLUIR ou ALTERAR ou EXCLUIR exclui toda movimentação existente para essa Nota Fiscal
  if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'E')then
  begin
    UClassProduto.ExcluirMovimentacaoEstoque('VENDA', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, 0, DMPedidoVenda.fdtrnsPedidoVenda);
    UClassMovimentoConta.ExcluirMovimentacaoConta('VENDA', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, DMPedidoVenda.fdtrnsPedidoVenda);
  end;

  // Se for igual a EXCLUI não processa
  if (pAcao <> 'E') then
  begin
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.DisableControls;
    try
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.First;
      while not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Eof) do
      begin
        // Se não for grade
        if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString <> 'G') then
        begin
          // Alimentar Objeto ProdutoItem para inclusão do registro de Movimentação
          objProdutoMov := TProdutoItem.Create;
          try
            objProdutoMov.PrdmProduto          := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger;
            objProdutoMov.PrdmOrigemMovimento  := 'VENDA';
            objProdutoMov.PrdmOrigemNumero     := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA.AsInteger;
            objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
            objProdutoMov.PrdmQuantidade       := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE.AsFloat;
            objProdutoMov.PrdmCustoUN          := UClassProduto.RetornarCustoMedio(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger);
            objProdutoMov.PrdmSetor            := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SETOR_MOV.AsInteger;

            objProdutoMov.PrdmCustoDia         := UClassProduto.RetornarCustoDia(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger);

            objProdutoMov.PrdmCustoDiaTotal    := (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat *
                                                   objProdutoMov.PrdmCustoDia);

            objProdutoMov.PrdmDtLancamento     := getNow();
            if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'F') then
            begin
              objProdutoMov.PrdmDtMovimento      := getDate;
              objProdutoMov.PrdmTipo             := 'SAI';
              objProdutoMov.PrdmHistorico        := 'SAÍDA REFERENTE A VENDA: '+ DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString;
            end;
            // Se for Cancelamento
            if (pAcao = 'C') then
            begin
              objProdutoMov.PrdmDtMovimento      := getDate;
              objProdutoMov.PrdmTipo           := 'ENT';
              objProdutoMov.PrdmHistorico      := 'ENTRADA REFERENTE AO CANCELAMENTO DO FATURAMENTO: '+ DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString;
            end;
            // Incluir Movimentação para o Produto
            UClassProduto.IncluirMovimentacaoProduto(objProdutoMov, DMPedidoVenda.fdtrnsPedidoVenda);
            // Lançar Movimento Plano de Contas
            if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'F') then
            begin
               vPrecoCusto := vPrecoCusto + objProdutoMov.PrdmCusto;
            end;
          finally
            FreeAndNil(objProdutoMov);
          end;
        end
        else
        begin
          vAberturaGrade.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
          vAberturaGrade.pInteger02 := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger;
          UClassPedidoVenda.AbrirQueryListaGradesItem(vAberturaGrade);
          try
            DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.First;
            while not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Eof) do
            begin
              vQtdeEstoqueGrade := 0;
              if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO.AsString = 'M') then
                vQtdeEstoqueGrade := (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_QUANTIDADE.AsFloat
                                      * DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO.AsFloat)
              else // Se for Dividir
              if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO.AsString = 'D') then
                vQtdeEstoqueGrade := (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_QUANTIDADE.AsFloat
                                      / DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO.AsFloat)
              else
                vQtdeEstoqueGrade := (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_QUANTIDADE.AsFloat);
              // Garantir quantidade a baixar no estoque
              if not (vQtdeEstoqueGrade > 0) then
                vQtdeEstoqueGrade := (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_QUANTIDADE.AsFloat);

              objProdutoMov := TProdutoItem.Create;
              try
                objProdutoMov.PrdmProduto          := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger;
                objProdutoMov.PrdmOrigemMovimento  := 'VENDA';
                objProdutoMov.PrdmOrigemNumero     := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA.AsInteger;
                objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
                objProdutoMov.PrdmQuantidade       := vQtdeEstoqueGrade;
                objProdutoMov.PrdmDtLancamento     := getNow();
                objProdutoMov.PrdmProdGrade        := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_GRADE.AsInteger;
                if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'F') then
                begin
                  objProdutoMov.PrdmDtMovimento      := getDate;
                  objProdutoMov.PrdmTipo             := 'SAI';
                  objProdutoMov.PrdmHistorico        := 'SAÍDA REFERENTE A VENDA: '+ DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString;
                end;
                // Se for Cancelamento
                if (pAcao = 'C') then
                begin
                  objProdutoMov.PrdmDtMovimento      := getDate;
                  objProdutoMov.PrdmTipo           := 'ENT';
                  objProdutoMov.PrdmHistorico      := 'ENTRADA REFERENTE AO CANCELAMENTO DO FATURAMENTO: '+ DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString;
                end;
                // Incluir Movimentação para o Produto
                UClassProduto.IncluirMovimentacaoProduto(objProdutoMov, DMPedidoVenda.fdtrnsPedidoVenda);
                // Lançar Movimento Plano de Contas
                if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'F') then
                begin
                  vPrecoCusto := vPrecoCusto + objProdutoMov.PrdmCusto;
                end;
              finally
                FreeAndNil(objProdutoMov);
              end;
              DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Next;
            end;
          finally
            UClassPedidoVenda.FecharQueryListaGradesItem();
          end;
        end;
        DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Next;
      end;
    finally
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.EnableControls;
    end;
    // Lançar Movimentação Creditando do Estoque e Debitando no Custo
    if (vPrecoCusto > 0) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_CUSTO_MEDIO.Ascurrency := vPrecoCusto;
    end;
  end;
end;

// Lançar Movimentação Plano de Contas
procedure LancarMovimentacaoPlanoContas();
var
  ObjMovConta: TMovimentoConta;
  ObjNatOp: TNaturezaOperacao;
  vValorPrazo: Currency;
  vContaCredito, vContaDebito, vIdMov: Integer;
  procedure MovimentarConta(pHistorico: String; pContaDebito, pContaCredito: Integer; pValor: Currency);
  var
    ObjMovConta : TMovimentoConta;
  begin
    ObjMovConta := TMovimentoConta.Create;
    try
      // Alimentar Objeto para passar por parametro
      ObjMovConta.MovContaDebito   := pContaDebito;
      ObjMovConta.MovContaCredito  := pContaCredito;
      ObjMovConta.MovStatus        := 'P';
      ObjMovConta.MovDtEmissao     := getDate;
      ObjMovConta.MovDtCompensado  := getDate;
      ObjMovConta.MovDtAgendado    := getDate;
      ObjMovConta.MovDtLancamento  := getNow;
      ObjMovConta.MovValor         := pValor;
      ObjMovConta.MovCompensado    := 'S';
      ObjMovConta.MovUsuario       := TGlobal.GetInstance.UsuId;
      ObjMovConta.MovHistorico     :=  pHistorico;
      ObjMovConta.MovObservacao    := EmptyStr;
      ObjMovConta.MovOrigem        := 'VENDA';
      ObjMovConta.MovIdOrigem      := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;

      UClassMovimentoConta.IncluirMovimentacaoConta(ObjMovConta, DMPedidoVenda.fdtrnsPedidoVenda)
    finally
      FreeAndnil(ObjMovConta);
    end;
  end;
begin
  ObjNatOp    := UClassNaturezaOperacao.RetornarDadosNatOp(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO.AsInteger);
  try
    // Se gera financeiro Lança Movimentação Plano Contas referente ao Financeiro
    if (ObjNatOp.NopGeraFinanceiro = 'S') then
    begin
      // Dinheiro
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO.AsCurrency > 0) and (ObjNatOp.NopContaDebitoAVista > 0) and (ObjNatOp.NopContaCreditoAVista > 0) then
        MovimentarConta('MOVIMENTO REF VENDA A VISTA NR: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString,
                        ObjNatOp.NopContaDebitoAVista, ObjNatOp.NopContaCreditoAVista, DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO.AsCurrency);

      // Crédito (Credita mesma conta Venda à Vista e Debita na Conta Crédito Clientes)
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO.AsCurrency > 0) and (TGlobal.GetInstance.EmpcContaCreditoCli > 0) and (ObjNatOp.NopContaCreditoAVista > 0) then
        MovimentarConta('MOVIMENTO REF CREDITO NA VENDA NR: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString,
                        TGlobal.GetInstance.EmpcContaCreditoCli, ObjNatOp.NopContaCreditoAVista, DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO.AsCurrency);

      // Cartao
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CARTAO.AsCurrency > 0) and (ObjNatOp.NopContaDebitoCartao > 0) and (ObjNatOp.NopContaCreditoCartao > 0) then
        MovimentarConta('MOVIMENTO REF VENDA A VISTA NO CARTAO NR: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString,
                        ObjNatOp.NopContaDebitoCartao, ObjNatOp.NopContaCreditoCartao, DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CARTAO.AsCurrency);

      // Prazo
      vValorPrazo := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency
                     + TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_IMPOSTO.AsCurrency, 2)
                     - DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBIDO.AsCurrency);

      if (vValorPrazo > 0) and (ObjNatOp.NopContaDebitoAPrazo > 0) and (ObjNatOp.NopContaCreditoAPrazo > 0) then
        MovimentarConta('MOVIMENTO REF VENDA NR: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString,
                        ObjNatOp.NopContaDebitoAPrazo, ObjNatOp.NopContaCreditoAPrazo, vValorPrazo);

      // Lançar movimentação Conta Estoque
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_CUSTO_MEDIO.AsCurrency > 0) and (TGlobal.GetInstance.EmpcContaCustoDep > 0) and (TGlobal.GetInstance.EmpcContaEstDep > 0) then
        MovimentarConta('MOVIMENTO DE ESTOQUE REF VENDA NR: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString,
                       TGlobal.GetInstance.EmpcContaCustoDep, TGlobal.GetInstance.EmpcContaEstDep, DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_CUSTO_MEDIO.AsCurrency);
    end
    else
    begin
      // Lançar movimentação Conta Estoque
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_CUSTO_MEDIO.AsCurrency > 0) and (ObjNatOp.NopContaDebitoAPrazo > 0) and (ObjNatOp.NopContaCreditoAPrazo > 0) then
        MovimentarConta('MOVIMENTO DE ESTOQUE REF BRINDE: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString,
                       ObjNatOp.NopContaDebitoAPrazo, ObjNatOp.NopContaCreditoAPrazo, DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_CUSTO_MEDIO.AsCurrency);
    end;
  finally
    FreeAndnil(ObjMovConta);
  end;
end;

// Gerar Nota Fiscal
procedure GerarNotaFiscal();
var
  vAbertura: TParametro;
  vNatOp: TNaturezaOperacao;
begin
  try
    // Incluir cabeçalho Nota fiscal
    if ( DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ORIGEM.AsString <> 'NFCE') then
      vAbertura.pString01 := EmptyStr
    else
      vAbertura.pString01 := 'NFCE';

    UClassNotaFiscalEmitida.IniciarCadastro('I', vAbertura);
    vAbertura.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ORIGEM.AsString <> 'NFCE') then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString := '55';
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger := TGlobal.GetInstance.EmpnSerieNFe;
    end
    else
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString := '65';
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger := TGlobal.GetInstance.EmpNFCeSerie;
    end;

    //aqui gero o número da nota mediante a configuração se vai tirar a nota depois do faturamento
    if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_GERADO_NF.AsString = 'D') then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger := UClassNotaFiscalEmitida.RetornaProximoNumeroNF(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString,
                                                                                                                   DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger);

      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CNF.AsInteger := GerarCodigoDFe(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger);
    end;

    vNatOp := UClassNaturezaOperacao.RetornarDadosNatOp(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO.AsInteger);// UClassNaturezaOperacao.RetornarNatOpPadrao();
    try
      if (vNatOp.NopId <= 0) then
        raise Exception.Create('Não foi encontrado Natureza de Operaação Padrão - VERIFIQUE!');
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger     := vNatOp.NopId;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString          := vNatOp.NopTipo;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ALIQ_CRED_ICMS.AsCurrency        := vNatOp.NopAliqCreditoIcms;
    finally
      FreeAndNil(vNatOp);
    end;

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger               := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DATA_SAIDA.AsDateTime           := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_SAIDA.AsDateTime;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PEDIDO_VENDA.AsInteger          := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_INTERMEDIADOR.AsInteger         := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_INTERMEDIADOR.AsInteger;

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CARGA.AsInteger > 0) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CARGA.AsInteger               := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CARGA.AsInteger;

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CARGA_ORDEM.AsInteger > 0) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CARGA_ORDEM.AsInteger               := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CARGA_ORDEM.AsInteger;

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger > 0) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORMA_PAGTO.AsInteger         := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger;

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESTACAR_TRANSP.AsString = 'S') then
    begin
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TRANSPORTADOR.AsInteger > 0) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TRANSPORTADOR.AsInteger     := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TRANSPORTADOR.AsInteger;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PLACA.AsString := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PLACA.AsString;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_UF_PLACA.AsString := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PLACA_UF.AsString;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_RNTRC.AsString := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_RNTRC.AsString;
    end;

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_REDESPACHO.AsInteger > 0) then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_REDESPACHO.AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_REDESPACHO.AsInteger;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TIPO_FRETE_RED.AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_FRETE_RED.AsInteger;
    end;

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TIPO_FRETE.AsString             := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_FRETE.AsString;

    //Frete
    //DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_FRETE_RAT.AsCurrency          := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_DESP_FRETE.AsCurrency;

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ALTERAR_DADOS_VOLUME.AsString   := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ALTERAR_VOLUME.AsString;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VOLUME.AsInteger                := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VOLUME.AsInteger;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PESO_LIQUIDO.AsCurrency         := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PESO_LIQUIDO.AsCurrency;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PESO_BRUTO.AsCurrency           := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PESO_BRUTO.AsCurrency;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DADOS_ADICIONAIS.AsString       := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_OBS_NOTA.AsString;

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ESPECIE.AsString   := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ESPECIE.AsString;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MARCA.AsString     := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_MARCA.AsString;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERACAO.AsString := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NUMERACAO.AsString;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VENDEDOR.AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsInteger;
    // PARA SABER SE A NOTA FOI GERADA SEPARADA DO PEDIDO
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_GERADO.AsString := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_GERADO_NF.AsString;

    {Pegar o valor das despesas na capa do pedido}
    //DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_DESPESAS.AsCurrency       := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESP_ACESSORIA.AsCurrency;


    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Post;

    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Edit;

    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    // Incluir Itens
    UClassPedidoVenda.GerarItensNotaFiscal();

    UClassNotaFiscalEmitida.AtualizarQueryListaItens(vAbertura);
    UClassNotaFiscalEmitida.CalcularValorNotaFiscal('I');

    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_NOTA.AsCurrency := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency +
                                                                   DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_FRETE.AsCurrency;

    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_IMPOSTO.AsCurrency := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_ST.AsCurrency, 2) +
                                                                     TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_FCP_ST.AsCurrency, 2) +
                                                                     TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_IPI.AsCurrency, 2);

    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_IRRF.AsCurrency := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_IRRF.AsCurrency, 2);

    UClassPedidoVenda.CalcularValorPedidoVenda('A');

    // Jogar valor da venda no total a receber para gerar financeiro
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBER.AsCurrency  := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency +
                                                                                 DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_FRETE.AsCurrency;


    UClassNotaFiscalEmitida.AtualizarQueryListaItens(vAbertura);
    UClassNotaFiscalEmitida.FinalizarCadastro('CON', 'I');

    // Comitar e fechar Transação
    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Commit;

    //aqui eu preciso de fazer o Calcul0 tirando o frent
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_DESP_FRETE.AsCurrency > 0) then
    begin
      UClassNotaFiscalEmitida.IniciarCadastro('A', vAbertura);
      UClassPedidoVenda.RecalcularFreteNFe(vAbertura.pInteger01);
      UClassNotaFiscalEmitida.AtualizarQueryListaItens(vAbertura);
      UClassNotaFiscalEmitida.FinalizarCadastro('CON', 'A');

      if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
        DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Commit;
    end;

  except
    on E : Exception do
    begin
      if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
        DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Rollback;

      UClassPedidoVenda.ExcluirNotaFiscal(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
      raise Exception.Create(e.Message);
    end;
  end;
end;

procedure ExcluirNotaFiscal(pNotaFiscal: Integer);
var
  vAbertura: TParametro;
begin
  vAbertura.pInteger01 := pNotaFiscal;
  // Incluir cabeçalho Nota fiscal
  UClassNotaFiscalEmitida.IniciarCadastro('E', vAbertura);
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'D') and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'G') then
    Exit;
  UClassNotaFiscalEmitida.FinalizarCadastro('CON', 'E');
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Edit;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.Clear;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Post;
  // Coloca novamente em edição
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Edit;
end;

procedure GerarItensNotaFiscal();
var
  pAbertura: TParametro;
  pObjCliente: TCliente;
  pObjNCMTributacao: TNCMTributo;
  vProduto: TProduto;
  vTipoProd: string;
  Query: TFDQuery;
begin
  // Limpar itens já lançados na nota atual
  UClassNotaFiscalEmitida.ExcluirNotaFiscalItem(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
  //   Abrir Query Nota Fiscal Item
  pAbertura.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
  pAbertura.pInteger02 := 0;

  // Abrir Query e percorrer importando os itens
   Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' select                                                                                                                                                            ');
    Query.SQL.Add('    (select first 1                                                                                                                                                ');
    Query.SQL.Add('         tb_pedido_venda_item_seq.pevi_sequencia                                                                                                                   ');
    Query.SQL.Add('     from tb_pedido_venda_item tb_pedido_venda_item_seq                                                                                                            ');
    Query.SQL.Add('     where                                                                                                                                                         ');
    Query.SQL.Add('           (tb_pedido_venda_item_seq.pevi_empresa = :pevi_empresa)                                                                                                 ');
    Query.SQL.Add('        and                                                                                                                                                        ');
    Query.SQL.Add('           (tb_pedido_venda_item_seq.pevi_pedido_venda = :pevi_pedido_venda)                                                                                       ');
    Query.SQL.Add('        and                                                                                                                                                        ');
    Query.SQL.Add('           (tb_pedido_venda_item_seq.pevi_produto = tb_pedido_venda_item.pevi_produto)                                                                             ');
    Query.SQL.Add('       and                                                                                                                                                         ');
    Query.SQL.Add('           (tb_pedido_venda_item_seq.pevi_selecionado = ''S'')                                                                                                     ');
    Query.SQL.Add('     ORDER BY tb_pedido_venda_item_seq.pevi_sequencia) AS sequencia,                                                                                               ');
    Query.SQL.Add('     tb_pedido_venda_item.pevi_un_venda,                                                                                                                           ');
    Query.SQL.Add('     tb_produto.prd_ncm,                                                                                                                                           ');
    Query.SQL.Add('     tb_pedido_venda_item.pevi_produto,                                                                                                                            ');
    Query.SQL.Add('     tb_pedido_venda_item.pevi_grade,                                                                                                                              ');
    Query.SQL.Add('     tb_pedido_venda_item.pevi_descricao,                                                                                                                          ');
    Query.SQL.Add('     sum (tb_pedido_venda_item.pevi_quantidade) as pevi_quantidade,                                                                                                ');
    Query.SQL.Add('     sum (tb_pedido_venda_item.pevi_valor_total_nf) as pevi_valor_total_nf,                                                                                        ');
    Query.SQL.Add('     tb_pedido_venda_item.pevi_fator_conversao,                                                                                                                    ');
    Query.SQL.Add('     tb_pedido_venda_item.pevi_qtde_conversao,                                                                                                                     ');
    Query.SQL.Add('     tb_pedido_venda_item.pevi_valor_unitario_nf,                                                                                                                  ');
    Query.SQL.Add('     tb_pedido_venda_item.pevi_valor_frete_rat,                                                                                                                        ');
    Query.SQL.Add('     tb_pedido_venda_item.pevi_acresc_rateado,                                                                                                                     ');
    Query.SQL.Add('     tb_pedido_venda_item.pevi_desc_rateado,                                                                                                                       ');
    Query.SQL.Add('     tb_pedido_venda_item.pevi_acresc_rateado,                                                                                                                     ');
    Query.SQL.Add('     tb_pedido_venda_item.pevi_valor_desconto,                                                                                                                     ');
    Query.SQL.Add('     tb_pedido_venda_item.pevi_valor_acrescimo,                                                                                                                    ');
    Query.SQL.Add('     tb_pedido_venda_item.pevi_peso_bruto,                                                                                                                         ');
    Query.SQL.Add('     tb_pedido_venda_item.pevi_peso_liquido,                                                                                                                       ');
    Query.SQL.Add('     tb_pedido_venda_item.pevi_metragem,                                                                                                                           ');
    Query.SQL.Add('     tb_pedido_venda_item.pevi_desp_acessoria,                                                                                                                     ');
    Query.SQL.Add('     tb_produto_tributo.prdt_empresa,                                                                                                                              ');
    Query.SQL.Add('     tb_produto_tributo.prdt_produto,                                                                                                                              ');
    Query.SQL.Add('     tb_produto_tributo.prdt_tipo_produto,                                                                                                                         ');
    Query.SQL.Add('     tb_produto_tributo.prdt_icms_cst,                                                                                                                             ');
    Query.SQL.Add('     tb_produto_tributo.prdt_icms_aliq,                                                                                                                            ');
    Query.SQL.Add('     tb_produto_tributo.prdt_icms_mod_bc,                                                                                                                          ');
    Query.SQL.Add('     tb_produto_tributo.prdt_icms_st_mod_bc,                                                                                                                       ');
    Query.SQL.Add('     tb_produto_tributo.prdt_icms_st_aliq,                                                                                                                         ');
    Query.SQL.Add('     tb_produto_tributo.prdt_icms_st_red_bc,                                                                                                                       ');
    Query.SQL.Add('     tb_produto_tributo.prdt_icms_red_bc,                                                                                                                          ');
    Query.SQL.Add('     tb_produto_tributo.prdt_ipi_cst,                                                                                                                              ');
    Query.SQL.Add('     tb_produto_tributo.prdt_ipi_aliq,                                                                                                                             ');
    Query.SQL.Add('     tb_produto_tributo.prdt_pis_cst_sai,                                                                                                                          ');
    Query.SQL.Add('     tb_produto_tributo.prdt_pis_nat,                                                                                                                              ');
    Query.SQL.Add('     tb_produto_tributo.prdt_pis_aliq_sai,                                                                                                                         ');
    Query.SQL.Add('     tb_produto_tributo.prdt_pis_cst_ent,                                                                                                                          ');
    Query.SQL.Add('     tb_produto_tributo.prdt_pis_aliq_ent,                                                                                                                         ');
    Query.SQL.Add('     tb_produto_tributo.prdt_confins_cst_sai,                                                                                                                      ');
    Query.SQL.Add('     tb_produto_tributo.prdt_confins_nat,                                                                                                                          ');
    Query.SQL.Add('     tb_produto_tributo.prdt_confins_aliq_sai,                                                                                                                     ');
    Query.SQL.Add('     tb_produto_tributo.prdt_confins_cst_ent,                                                                                                                      ');
    Query.SQL.Add('     tb_produto_tributo.prdt_confins_aliq_ent,                                                                                                                     ');
    Query.SQL.Add('     tb_produto_tributo.prdt_icms_origem,                                                                                                                          ');
    Query.SQL.Add('     tb_produto_tributo.prdt_icms_csosn,                                                                                                                           ');
    Query.SQL.Add('     tb_produto_tributo.prdt_icms_mva,                                                                                                                             ');
    Query.SQL.Add('     tb_produto_tributo.prdt_icms_aliq_cred,                                                                                                                       ');
    Query.SQL.Add('     tb_produto_tributo.prdt_irrf_aliq                                                                                                                             ');
    Query.SQL.Add(' from tb_pedido_venda_item                                                                                                                                         ');
    Query.SQL.Add('    left outer join tb_produto on (tb_pedido_venda_item.pevi_empresa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id)         ');
    Query.SQL.Add('    left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto)     ');
    Query.SQL.Add(' where                                                                                                                                                             ');
    Query.SQL.Add('       (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)                                                                                                         ');
    Query.SQL.Add('    and                                                                                                                                                            ');
    Query.SQL.Add('       (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_venda)                                                                                               ');
    Query.SQL.Add('    and                                                                                                                                                            ');
    Query.SQL.Add('       (tb_pedido_venda_item.pevi_selecionado = ''S'')                                                                                                             ');
    Query.SQL.Add('  group by                                                                                                                                                         ');
    Query.SQL.Add('         sequencia,                                                                                                                                                ');
    Query.SQL.Add('         tb_pedido_venda_item.pevi_un_venda,                                                                                                                       ');
    Query.SQL.Add('         tb_produto.prd_ncm,                                                                                                                                       ');
    Query.SQL.Add('         tb_pedido_venda_item.pevi_produto,                                                                                                                        ');
    Query.SQL.Add('         tb_pedido_venda_item.pevi_grade,                                                                                                                          ');
    Query.SQL.Add('         tb_pedido_venda_item.pevi_descricao,                                                                                                                      ');
    Query.SQL.Add('         tb_pedido_venda_item.pevi_valor_unitario_nf,                                                                                                              ');
    Query.SQL.Add('         tb_pedido_venda_item.pevi_fator_conversao,                                                                                                                ');
    Query.SQL.Add('         tb_pedido_venda_item.pevi_qtde_conversao,                                                                                                                 ');
    Query.SQL.Add('         tb_pedido_venda_item.pevi_acresc_rateado,                                                                                                                 ');
    Query.SQL.Add('         tb_pedido_venda_item.pevi_desc_rateado,                                                                                                                   ');
    Query.SQL.Add('         tb_pedido_venda_item.pevi_acresc_rateado,                                                                                                                 ');
    Query.SQL.Add('         tb_pedido_venda_item.pevi_valor_desconto,                                                                                                                 ');
    Query.SQL.Add('         tb_pedido_venda_item.pevi_valor_acrescimo,                                                                                                                ');
    Query.SQL.Add('         tb_pedido_venda_item.pevi_peso_bruto,                                                                                                                     ');
    Query.SQL.Add('         tb_pedido_venda_item.pevi_peso_liquido,                                                                                                                   ');
    Query.SQL.Add('         tb_pedido_venda_item.pevi_metragem,                                                                                                                       ');
    Query.SQL.Add('         tb_pedido_venda_item.pevi_desp_acessoria,                                                                                                                 ');
    Query.SQL.Add('         tb_pedido_venda_item.pevi_valor_frete_rat,                                                                                                                    ');
    Query.SQL.Add('         tb_pedido_venda_item.pevi_selecionado,                                                                                                                    ');
    Query.SQL.Add('         tb_produto_tributo.prdt_empresa,                                                                                                                          ');
    Query.SQL.Add('         tb_produto_tributo.prdt_produto,                                                                                                                          ');
    Query.SQL.Add('         tb_produto_tributo.prdt_tipo_produto,                                                                                                                     ');
    Query.SQL.Add('         tb_produto_tributo.prdt_icms_cst,                                                                                                                         ');
    Query.SQL.Add('         tb_produto_tributo.prdt_icms_aliq,                                                                                                                        ');
    Query.SQL.Add('         tb_produto_tributo.prdt_icms_mod_bc,                                                                                                                      ');
    Query.SQL.Add('         tb_produto_tributo.prdt_icms_st_mod_bc,                                                                                                                   ');
    Query.SQL.Add('         tb_produto_tributo.prdt_icms_st_aliq,                                                                                                                     ');
    Query.SQL.Add('         tb_produto_tributo.prdt_icms_st_red_bc,                                                                                                                   ');
    Query.SQL.Add('         tb_produto_tributo.prdt_icms_red_bc,                                                                                                                      ');
    Query.SQL.Add('         tb_produto_tributo.prdt_ipi_cst,                                                                                                                          ');
    Query.SQL.Add('         tb_produto_tributo.prdt_ipi_aliq,                                                                                                                         ');
    Query.SQL.Add('         tb_produto_tributo.prdt_pis_cst_sai,                                                                                                                      ');
    Query.SQL.Add('         tb_produto_tributo.prdt_pis_nat,                                                                                                                          ');
    Query.SQL.Add('         tb_produto_tributo.prdt_pis_aliq_sai,                                                                                                                     ');
    Query.SQL.Add('         tb_produto_tributo.prdt_pis_cst_ent,                                                                                                                      ');
    Query.SQL.Add('         tb_produto_tributo.prdt_pis_aliq_ent,                                                                                                                     ');
    Query.SQL.Add('         tb_produto_tributo.prdt_confins_cst_sai,                                                                                                                  ');
    Query.SQL.Add('         tb_produto_tributo.prdt_confins_nat,                                                                                                                      ');
    Query.SQL.Add('         tb_produto_tributo.prdt_confins_aliq_sai,                                                                                                                 ');
    Query.SQL.Add('         tb_produto_tributo.prdt_confins_cst_ent,                                                                                                                  ');
    Query.SQL.Add('         tb_produto_tributo.prdt_confins_aliq_ent,                                                                                                                 ');
    Query.SQL.Add('         tb_produto_tributo.prdt_icms_origem,                                                                                                                      ');
    Query.SQL.Add('         tb_produto_tributo.prdt_icms_csosn,                                                                                                                       ');
    Query.SQL.Add('         tb_produto_tributo.prdt_icms_mva,                                                                                                                         ');
    Query.SQL.Add('         tb_produto_tributo.prdt_icms_aliq_cred,                                                                                                                   ');
    Query.SQL.Add('         tb_produto_tributo.prdt_irrf_aliq                                                                                                                         ');
    Query.SQL.Add('  order by sequencia                                                                                                                                               ');

    Query.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

    Query.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevi_pedido_venda').AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
    Query.Open();
    Query.First;
    try
      while not(Query.Eof) do
      begin
        // Testando NCM
        if (Query.FieldByName('prdt_icms_csosn').AsString = EmptyStr) and ((TGlobal.GetInstance.EmpCrt = 1) or (TGlobal.GetInstance.EmpCrt = 4)) then
          raise Exception.Create('Produto: ' + Query.FieldByName('pevi_produto').AsString + ' - ' + Query.FieldByName('pevi_descricao').AsString + sLineBreak +
                                 'não possui CSOSN cadastrada.');

        // Inserir Nota Fiscal Item
        UClassNotaFiscalEmitida.IniciarCadastroItem('I', pAbertura);
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger         := Query.FieldByName('pevi_produto').AsInteger;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_DESCRICAO.AsString        := Query.FieldByName('pevi_descricao').AsString;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat        := Query.FieldByName('pevi_quantidade').AsFloat;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat    := (Query.FieldByName('pevi_valor_total_nf').AsFloat -
                                                                                      Query.FieldByName('pevi_desp_acessoria').AsFloat) /
                                                                                      Query.FieldByName('pevi_quantidade').AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsFloat    := TGlobal.GetInstance.Arredondar(Query.FieldByName('pevi_desp_acessoria').AsFloat, 2);
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO.AsString  := Query.FieldByName('pevi_fator_conversao').AsString;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO.AsFloat    := Query.FieldByName('pevi_qtde_conversao').AsFloat;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CUSTO.AsFloat             := UClassProduto.RetornarCustoDia(Query.FieldByName('pevi_produto').AsInteger); //Query.FieldByName('pevi_custo').AsFloat;

        // Apenas desconto rateado
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ACRESC_DESC_NF.AsString = 'R') then
        begin
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsFloat    := Query.FieldByName('pevi_desc_rateado').AsFloat;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsFloat    := Query.FieldByName('pevi_desp_acessoria').AsFloat;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat    := ((Query.FieldByName('pevi_valor_total_nf').AsFloat
                                                                                       + Query.FieldByName('pevi_desc_rateado').AsFloat)
                                                                                       / Query.FieldByName('pevi_quantidade').AsFloat);
        end
        else  // Desconto total
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ACRESC_DESC_NF.AsString = 'T') then
        begin
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsFloat    := Query.FieldByName('pevi_desc_rateado').AsFloat + Query.FieldByName('pevi_valor_desconto').AsFloat;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsFloat    := Query.FieldByName('pevi_desp_acessoria').AsFloat;
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat    := (((Query.FieldByName('pevi_valor_total_nf').AsFloat - Query.FieldByName('pevi_desp_acessoria').AsFloat)
                                                                                       + Query.FieldByName('pevi_desc_rateado').AsFloat + Query.FieldByName('pevi_valor_desconto').AsFloat)
                                                                                       / Query.FieldByName('pevi_quantidade').AsFloat);
        end;
        if (Query.FieldByName('pevi_un_venda').AsString <> EmptyStr) then
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString        := Query.FieldByName('pevi_un_venda').AsString;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_FRETE_RAT.AsFloat       := Query.FieldByName('pevi_valor_frete_rat').AsFloat;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PESO_BRUTO.AsFloat        := Query.FieldByName('pevi_peso_bruto').AsFloat;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PESO_LIQUIDO.AsFloat      := Query.FieldByName('pevi_peso_liquido').AsFloat;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_METRAGEM_CUBICA.AsFloat   := Query.FieldByName('pevi_metragem').AsFloat;

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString     := Query.FieldByName('prdt_tipo_produto').AsString;

        if (Query.FieldByName('prd_ncm').AsString <> EmptyStr) then
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString            := Query.FieldByName('prd_ncm').AsString;

        vProduto := UClassProduto.RetornarDadosProduto(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger);
        try
          // Tributação Produto
          UClassNotaFiscalEmitida.CarregarTributacao('I', vProduto);
        finally
          FreeAndNil(vProduto);
        end;

        UClassNotaFiscalEmitida.CalcularValorNotaFiscalItem('I');

        UClassNotaFiscalEmitida.FinalizarCadastroItem('CON', 'I');

        Query.Next;
      end;
    except
      on E : Exception do
      begin
        raise Exception.Create('Erro ao carregar Tributação produto: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsString + sLineBreak + e.Message);
      end;
    end;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

// Financeiro
procedure AbrirQueryListaRecebimentos(pPDV: integer);
begin
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Close;
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO.ParamByName('id_origem').AsInteger := pPDV;
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Open();

  DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Close;
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.ParamByName('id_origem').AsInteger := pPDV;
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Open();
end;

procedure AtualizarQueryListaRecebimentos(pPDV: integer);
begin
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO.ParamByName('id_origem').AsInteger := pPDV;
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Refresh();

  DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.ParamByName('id_origem').AsInteger := pPDV;
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Refresh();
end;

procedure FecharQueryListaRecebimentos();
begin
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Close;
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Close;
end;

procedure GerarFinanceiro();
var
  vTotalReceber: Currency; // Total Pedido + Impostos
  vValorSistemaN: Currency; // Valor do financeiro Sistema 'N'
  vValorEntSistemaN: Currency; // // Valor entrada do financeiro Sistema 'N'
  vValorRecebidoRestante: Currency; // Variavel recebe o restande do valor de entrada que será baixado nos recebimentos Sistema 'S'
  vValorControleEnt, vValorRecDinheiro, vValorRecCartao, vValorRecCheque, vValorRecCredito: Currency; // variavel usada para testar se o valor da moeda informada vai dar entrada nos recebimentos do Sistema N ou no sistema S
  vObjTipoMoedaSistemaN: Array of TEspecieMoeda;
  vObjTipoMoedaSistemaS: Array of TEspecieMoeda;
  vObjNotaFiscal: TNotaFiscalEmitida;
  ObjNatOp: TNaturezaOperacao;
  vContaCredito, vContaDebito: Integer;
  vPercComissao, vPercComissaoSup: Currency;
  i, j : Integer;
begin
  vContaCredito := 0;
  vContaDebito  := 0;
  ObjNatOp    := UClassNaturezaOperacao.RetornarDadosNatOp(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO.AsInteger);

  try
    vContaCredito := ObjNatOp.NopContaCreditoAPrazo;
    vContaDebito := ObjNatOp.NopContaDebitoAPrazo;
  finally
    FreeAndNil(ObjNatOp);
  end;

  vPercComissaoSup := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_COMISSAO_SUPERVISOR.AsCurrency;

  if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO.AsCurrency > 0) then
  begin
    vPercComissao := TGlobal.GetInstance.Arredondar(((DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_COMISSAO.AsCurrency * 100 /
                                                     DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency) + 0.001), 2);
  end
  else
    vPercComissao := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_COMISSAO.AsCurrency;

  vTotalReceber := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency, 2)
                 + TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_IMPOSTO.AsCurrency, 2);

  // Valor da Venda - Valor NF
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_AJUSTE.AsCurrency = 0) then
    vValorSistemaN := TGlobal.GetInstance.Arredondar(vTotalReceber, 2)
  else
    vValorSistemaN := TGlobal.GetInstance.Arredondar(vTotalReceber, 2)
                    - TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_NOTA.AsCurrency, 2);

  if (vValorSistemaN < 0) then
    vValorSistemaN := 0;

  // Se valor da entrada for maior que o valor Sistema N - Entrada recebe valor Sistema 'N' e restante entrada vai ser feita sistema 'S'
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBIDO.AsCurrency > vValorSistemaN) then
    vValorEntSistemaN := vValorSistemaN
  else
    vValorEntSistemaN := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBIDO.AsCurrency, 2);

  // Gerar Recebimentos Sistema - 'N'
  vValorControleEnt := 0;
  vValorRecDinheiro := 0;
  vValorRecCartao := 0;
  vValorRecCheque := 0;
  vValorRecCredito := 0;

  if (vValorSistemaN > 0) then
  begin
    // Separar o o valor a ser baixado em cada especie de pagamento DINHEIRO, CARTAO, CHEQUE  no recebimentos Sistema N
    i := 0;
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO.AsCurrency > 0) then
    begin
      SetLength(vObjTipoMoedaSistemaN, i + 1);
      vObjTipoMoedaSistemaN[i].EspMoeda   := 'CR';
      if ((vValorControleEnt + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO.AsCurrency) > vValorSistemaN) then
        vObjTipoMoedaSistemaN[i].EspValor   := vValorSistemaN
      else
        vObjTipoMoedaSistemaN[i].EspValor := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO.AsCurrency;
      vValorControleEnt := vValorControleEnt + vObjTipoMoedaSistemaN[i].EspValor;
      vValorRecCredito := vObjTipoMoedaSistemaN[i].EspValor;
      i := i + 1;
    end;
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO.AsCurrency > 0) then
    begin
      SetLength(vObjTipoMoedaSistemaN, i + 1);
      vObjTipoMoedaSistemaN[i].EspMoeda   := 'DN';
      if ((vValorControleEnt + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO.AsCurrency) > vValorSistemaN) then
        vObjTipoMoedaSistemaN[i].EspValor   := vValorSistemaN
      else
        vObjTipoMoedaSistemaN[i].EspValor := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO.AsCurrency;
      vValorControleEnt := vValorControleEnt + vObjTipoMoedaSistemaN[i].EspValor;
      vValorRecDinheiro := vObjTipoMoedaSistemaN[i].EspValor;
      i := i + 1;
    end;
    if (vValorControleEnt < vValorSistemaN) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CARTAO.AsCurrency > 0) then
    begin
      SetLength(vObjTipoMoedaSistemaN, i + 1);
      vObjTipoMoedaSistemaN[i].EspMoeda   := 'CC';
      if ((vValorControleEnt + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CARTAO.AsCurrency) > vValorSistemaN) then
        vObjTipoMoedaSistemaN[i].EspValor   := vValorSistemaN - vValorControleEnt
      else
        vObjTipoMoedaSistemaN[i].EspValor := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CARTAO.AsCurrency;
      vValorControleEnt := vValorControleEnt + vObjTipoMoedaSistemaN[i].EspValor;
      vValorRecCartao := vObjTipoMoedaSistemaN[i].EspValor;
      i := i + 1;
    end;
    if (vValorControleEnt < vValorSistemaN) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CHEQUE.AsCurrency > 0) then
    begin
      SetLength(vObjTipoMoedaSistemaN, i + 1);
      vObjTipoMoedaSistemaN[i].EspMoeda   := 'CH';
      if ((vValorControleEnt + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CHEQUE.AsCurrency) > vValorSistemaN) then
        vObjTipoMoedaSistemaN[i].EspValor   := vValorSistemaN - vValorControleEnt
      else
        vObjTipoMoedaSistemaN[i].EspValor := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CHEQUE.AsCurrency;
      vValorControleEnt := vValorControleEnt + vObjTipoMoedaSistemaN[i].EspValor;
      vValorRecCheque := vObjTipoMoedaSistemaN[i].EspValor;
      i := i + 1;
    end;

    UClassRecebimento.GerarRecebimentos(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger,
                                        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger,
                                        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger,
                                        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger,
                                        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsInteger,
                                        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SUPERVISOR.AsInteger,
                                        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_COD_TECNICO.AsInteger,
                                        'VENDA',
                                        'P' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString,
                                        'INCLUSÃO DO RECEBIMENTO PELA VENDA:' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString,
                                        'N',
                                        vObjTipoMoedaSistemaN,
                                        vValorSistemaN,
                                        vValorEntSistemaN,
                                        vPercComissao,
                                        vPercComissaoSup,
                                        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_SAIDA.AsDateTime,
                                        DMPedidoVenda.fdtrnsPedidoVenda,
                                        vContaDebito,
                                        vContaCredito,
                                        DMBoleto.fdqryTB_BOLETO_CONFBOLC_PREFIXO_PAG_FACIL.AsString);
  end;

  vValorRecebidoRestante := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBIDO.AsCurrency, 2)
                          - TGlobal.GetInstance.Arredondar(vValorEntSistemaN, 2);

  // Separar o o valor a ser baixado em cada especie de pagamento DINHEIRO, CARTAO, CHEQUE  no recebimentos Sistema S
  if (vValorRecebidoRestante > 0) then
  begin
    i := 0;
    if (vValorRecCredito < DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO.AsCurrency) then
    begin
      SetLength(vObjTipoMoedaSistemaS, i + 1);
      vObjTipoMoedaSistemaS[i].EspMoeda := 'CR';
      vObjTipoMoedaSistemaS[i].EspValor := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO.AsCurrency - vValorRecCredito;
      i := i + 1;
    end;
    if (vValorRecDinheiro < DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO.AsCurrency) then
    begin
      SetLength(vObjTipoMoedaSistemaS, i + 1);
      vObjTipoMoedaSistemaS[i].EspMoeda := 'DN';
      vObjTipoMoedaSistemaS[i].EspValor := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO.AsCurrency - vValorRecDinheiro;
      i := i + 1;
    end;
    if (vValorRecCartao < DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CARTAO.AsCurrency) then
    begin
      SetLength(vObjTipoMoedaSistemaS, i + 1);
      vObjTipoMoedaSistemaS[i].EspMoeda := 'CC';
      vObjTipoMoedaSistemaS[i].EspValor := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CARTAO.AsCurrency - vValorRecCartao;
      i := i + 1;
    end;
    if (vValorRecCheque < DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CHEQUE.AsCurrency) then
    begin
      SetLength(vObjTipoMoedaSistemaS, i + 1);
      vObjTipoMoedaSistemaS[i].EspMoeda := 'CH';
      vObjTipoMoedaSistemaS[i].EspValor := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CHEQUE.AsCurrency - vValorRecCheque;
      i := i + 1;
    end;
  end;
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_NOTA.AsCurrency > 0) then
  begin
    // Buscar numero da NF-e
    vObjNotaFiscal := UClassNotaFiscalEmitida.RetornarDadosNotaFiscal(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger);
    try
      // Gerar Recebimentos Sistema - 'S'
      UClassRecebimento.GerarRecebimentos(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger,
                                        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger,
                                        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger,
                                        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger,
                                        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsInteger,
                                        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SUPERVISOR.AsInteger,
                                        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_COD_TECNICO.AsInteger,
                                        'VENDA',
                                        IntToStr(vObjNotaFiscal.NfNumero),
                                        'INCLUSÃO DO RECEBIMENTO PELA VENDA:' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString,
                                        'S',
                                        vObjTipoMoedaSistemaS,
                                        TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_NOTA.AsCurrency, 2),
                                        vValorRecebidoRestante,
                                        vPercComissao,
                                        vPercComissaoSup,
                                        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_SAIDA.AsDateTime,
                                        DMPedidoVenda.fdtrnsPedidoVenda,
                                        vContaDebito,
                                        vContaCredito,
                                        DMBoleto.fdqryTB_BOLETO_CONFBOLC_PREFIXO_PAG_FACIL.AsString);
    finally
      FreeAndNil(vObjNotaFiscal);
    end;
  end;
end;

procedure ExcluiFinanceiro(pCancelarExcluir: String);
var
  registro: TBookmark;
begin
  try
    // Excluir Baixa dos Créditos
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO.AsCurrency > 0) then
      UClassRecebimento.ExcluirBaixaCredito('VENDA', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, DMPedidoVenda.fdtrnsPedidoVenda);

    // NÃO EXCLUIR BOLETOS : Diego
   //  UClassBoleto.ExcluirBoletos('PDV', 0, DMPDV.fdqryIMPORTAR_PDVPDV_ID.AsInteger, DMPDV.fdtransPDV);

    // Diego 17/08/2016
    if (pCancelarExcluir = 'C') then
      // CANCELAR RECEBIMENTOS CRIADOS ALTERADO POR DIEGO 11-08-2016
      UClassRecebimento.CancelarRecebimentoCriado('VENDA', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, DMPedidoVenda.fdtrnsPedidoVenda)
    else  // Excluir Recebimentos  COMENTADO POR DIEGO 11-08-2016 PARA CANCELAR RECEBIMENTOS AO INVÉS DE EXCLUÍ-LOS (Para evitar de ter que ficar deletando bordero item dentro do banco de dados)
      UClassRecebimento.ExcluirRecebimentosGerados('VENDA', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, DMPedidoVenda.fdtrnsPedidoVenda);

    // Excluir Movimentação de caixa
    UClassMovimentoCaixa.CancelarMovimentacaoCaixa('VENDA', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, DMPedidoVenda.fdtrnsPedidoVenda);

    // Cancelar Movimentação de Plano de Contas
    UClassMovimentoConta.CancelarMovimentacaoConta('VENDA', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, DMPedidoVenda.fdtrnsPedidoVenda);

    // Limpar Valor Recebido Dinheiro e Cartão se Query estiver em Edição ou inserção
    if not (DMPedidoVenda.fdqryTB_PEDIDO_VENDA.State in [dsEdit, dsInsert]) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Edit;

    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO.AsCurrency := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CARTAO.AsCurrency   := 0;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO.AsCurrency   := 0;
    UClassPedidoVenda.CalcularValorRecebido();
  except
    on E: Exception do
    begin
      DMPedidoVenda.fdtrnsPedidoVenda.RollbackRetaining;
      raise Exception.Create('Erro ao Excluir Financeiro: ' + E.Message);
    end;
  end;
end;

procedure GerarBoletos(pBoletoConf: integer; pImprimirBoleto: Boolean = True);
var
  registro: TBookmark;
  vBoleto:  TBoleto;
  vCliente: TCliente;
  vParcela, vTM: Integer;
  vAberturaConf: TParametro;
begin
  // NÃO EXCLUIR BOLETOS ass: Diego
  //UClassBoleto.ExcluirBoletos('PDV', 0, DMPDV.fdqryIMPORTAR_PDVPDV_ID.AsInteger, DMPDV.fdtransPDV);
  vParcela := 0;
  vTM := 0;
  // Incluir Boletos SISTEMA = SIM
  vAberturaConf.pInteger01 := pBoletoConf;
  UClassBoleto.AbrirQueryBoletoConf(vAberturaConf);

  vHint := TGlobal.GetInstance.MensagemAviso('GERANDO BOLETOS...', 000);
  registro := DMPedidoVenda.fdqryLISTA_RECEBIMENTO.GetBookmark;
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO.DisableControls;
  try
    DMPedidoVenda.fdqryLISTA_RECEBIMENTO.First;
    while not(DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Eof) do
    begin
      if (DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString = 'AB') then
      begin
        vBoleto := TBoleto.Create;
        vCliente := UClassCliente.RetornarDadosCliente(DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_CLIENTE.AsInteger);
        try
          vBoleto.BolId                   := TGlobal.GetInstance.proximoID('TB_BOLETO');
          vBoleto.BolBoletoConf           := pBoletoConf;
          vBoleto.BolSelecionado          := 'S';
          vBoleto.BolStatus               := 'A';
          vBoleto.BolCarteira             := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CARTEIRA.AsString;
          vBoleto.BolEspecieDoc           := DMBoleto.fdqryTB_BOLETO_CONFBOLC_ESPECIE_DOC.AsString;
          vBoleto.BolDocumento            := DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_DOCUMENTO.AsString;
          vBoleto.BolParcela              := vParcela + 1;
          vBoleto.BolDtDocumento          := DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_DT_EMISSAO.AsDateTime;
          vBoleto.BolDtVencimento         := DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime;
          vBoleto.BolDtLancamento         := getNow;

          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_PAG_FACIL.AsString = 'S') then
          begin
            vTM := Length(DMBoleto.fdqryTB_BOLETO_CONFBOLC_PREFIXO_PAG_FACIL.AsString);

            vBoleto.BolNossoNumero := DMBoleto.fdqryTB_BOLETO_CONFBOLC_PREFIXO_PAG_FACIL.AsString +
                                      TGlobal.GetInstance.PreencherEspacoEsquerda(IntToStr(TGlobal.GetInstance.proximoID('TB_PAG_FACIL')), '0', (10 - vTM));

            vBoleto.BolAvalistaNome           := TGlobal.GetInstance.EmpRazao_social;
            vBoleto.BolAvalistaCnpjCpf        := TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.EmpCnpj);
            vBoleto.BolAvalistaEndereco       := TGlobal.GetInstance.EmpEndereco;
            vBoleto.BolAvalistaNumero         := TGlobal.GetInstance.EmpNumero;
            vBoleto.BolAvalistaCompl          := TGlobal.GetInstance.EmpComplemento;
            vBoleto.BolAvalistaBairro         := TGlobal.GetInstance.EmpBairro;
            vBoleto.BolAvalistaCidade         := TGlobal.GetInstance.CidNome;
            vBoleto.BolAvalistaUf             := TGlobal.GetInstance.EstSigla;
            vBoleto.BolAvalistaFone           := TGlobal.GetInstance.EmpTelefone;
            vBoleto.BolAvalistaCep            := TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.EmpCep);
          end
          else
            vBoleto.BolNossoNumero := DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_ID.AsString;

          vBoleto.BolValorDocumento       := DMPedidoVenda.fdqryLISTA_RECEBIMENTOVALOR_ABERTO.AsCurrency;

          vBoleto.BolValorAbatimento      := 0;
          vBoleto.BolDtAbatimento         := 0;
          vBoleto.BolValorMoraJuros       := 0;
          vBoleto.BolDtMoraJuros          := 0;
          vBoleto.BolValorDesconto        := 0;
          vBoleto.BolDtDesconto           := 0;
          vBoleto.BolPercentualMulta      := 0;
          vBoleto.BolDtProtesto           := 0;
          vBoleto.BolcProtestoTipo        := EmptyStr;
          vBoleto.BolcJurosTipo           := EmptyStr;

          // abatimento
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_ABAT_VALOR.AsCurrency > 0) then
          begin
            vBoleto.BolValorAbatimento := DMBoleto.fdqryTB_BOLETO_CONFBOLC_ABAT_VALOR.AsCurrency;
            if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_ABAT_DIAS.AsInteger > 0) then
              vBoleto.BolDtAbatimento  := (DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime - DMBoleto.fdqryTB_BOLETO_CONFBOLC_ABAT_DIAS.AsInteger);
          end;

          // Desconto
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_DESC_VALOR.AsCurrency > 0) then
          begin
            vBoleto.BolValorDesconto := DMBoleto.fdqryTB_BOLETO_CONFBOLC_DESC_VALOR.AsCurrency;
            if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_DESC_DIAS.AsInteger > 0) then
              vBoleto.BolDtDesconto := (DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime - DMBoleto.fdqryTB_BOLETO_CONFBOLC_DESC_DIAS.AsInteger);
          end;

          // Juros SEMPRE TRANSFORMAR EM VALOR POR DIA
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_VALOR.AsCurrency > 0) then
          begin
            if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_TIPO.AsString = '2') then
            begin
              // Taxa juros mensal transformar em Valor Por dia
              vBoleto.BolCodigoMora := '1';
              vBoleto.BolValorMoraJuros := TGlobal.GetInstance.Arredondar((vBoleto.BolValorDocumento * (DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_VALOR.AsCurrency) / 100), 2);
              vBoleto.BolPercentualJuros := DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_VALOR.AsCurrency;
            end
            else
            begin
              vBoleto.BolCodigoMora := DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_TIPO.AsString;
              vBoleto.BolValorMoraJuros := DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_VALOR.AsCurrency;
              vBoleto.BolPercentualMulta := ((DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_VALOR.AsCurrency * 100) / DMPedidoVenda.fdqryLISTA_RECEBIMENTOVALOR_ABERTO.AsCurrency)
            end;

            if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_DIAS.AsInteger > 0) then
              vBoleto.BolDtMoraJuros := (DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime + DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_DIAS.AsInteger)
            else
              vBoleto.BolDtMoraJuros := 0;
          end;

          // Multa
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_VALOR.AsCurrency > 0) then
          begin
            if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_TIPO.AsString = '1') then
              vBoleto.BolPercentualMulta := ((DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_VALOR.AsCurrency * 100) / DMPedidoVenda.fdqryLISTA_RECEBIMENTOVALOR_ABERTO.AsCurrency)
            else
              vBoleto.BolPercentualMulta := DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_VALOR.AsCurrency;
          end;
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_DIAS.AsInteger > 0) then
            vBoleto.BolDtMulta := (DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime + DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_DIAS.AsInteger)
          else
            vBoleto.BolDtMulta := DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime;

          // Protesto
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_PROTESTO_DIAS.AsInteger > 0) then
          begin
            vBoleto.BolTipoProtesto := DMBoleto.fdqryTB_BOLETO_CONFBOLC_PROTESTO_TIPO.AsString;
            vBoleto.BolDtProtesto    := (DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime + DMBoleto.fdqryTB_BOLETO_CONFBOLC_PROTESTO_DIAS.AsInteger);
          end;

          vBoleto.BolLocalPag             := DMBoleto.fdqryTB_BOLETO_CONFBOLC_LOCAL_PAG.AsString; //'PAGAVÉL EM QUALQUER BANCO ATÉ O VENCIMENTO.';
          vBoleto.BolMensagem             := DMBoleto.fdqryTB_BOLETO_CONFBOLC_MENSAGEM.AsString;//'MORA DE 0,57 AO DIA, A PARTIR DE ' + DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsString + '. SE NÃO PAGO ENVIAR PARA CARTÓRIO 5 DIAS CORRIDOS APÓS O VENCIMENTO.';
          vBoleto.BolRecebimento          := DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger;
          vBoleto.BolOrigem               := 'VENDA';
          vBoleto.BolIdOrigem             := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;

          vBoleto.BolSacadoNome           := vCliente.CliRSocialNome;
          vBoleto.BolSacadoCnpjCpf        := TGlobal.GetInstance.RemoveMascara(vCliente.CliCnpjCpf);
          vBoleto.BolSacadoEndereco       := vCliente.CliEndereco;
          vBoleto.BolSacadoNumero         := vCliente.CliNumero;
          vBoleto.BolSacadoCompl          := vCliente.CliComplemento;
          vBoleto.BolSacadoBairro         := vCliente.CliBairro;
          vBoleto.BolSacadoCidade         := vCliente.CliCidade.CidNome;
          vBoleto.BolSacadoUf             := vCliente.CliCidade.CidUF;
          vBoleto.BolSacadoCep            := TGlobal.GetInstance.RemoveMascara(vCliente.CliCep);

          // Incluir Boleto
          UClassBoleto.IncluirBoleto(vBoleto, DMPedidoVenda.fdtrnsPedidoVenda);
        finally
          FreeAndNil(vCliente);
          FreeAndNil(vBoleto);
        end;
      end;
      DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Next;
    end;
  finally
    if (Registro <> nil) and (DMPedidoVenda.fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
    begin
      DMPedidoVenda.fdqryLISTA_RECEBIMENTO.GotoBookmark(Registro);
      DMPedidoVenda.fdqryLISTA_RECEBIMENTO.FreeBookmark(Registro);
    end;
    DMPedidoVenda.fdqryLISTA_RECEBIMENTO.EnableControls;
    DMPedidoVenda.fdqryLISTA_RECEBIMENTO.Refresh;
    FreeAndNil(vHint);
    UClassBoleto.FecharQueryBoletoConf;
  end;

  // INCLUIR BOLETO SISTEMA = NÃO
  vAberturaConf.pInteger01 := pBoletoConf;
  UClassBoleto.AbrirQueryBoletoConf(vAberturaConf);
  vHint := TGlobal.GetInstance.MensagemAviso('GERANDO BOLETOS 2...', 000);
  registro := DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.GetBookmark;
  DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.DisableControls;
  try
    DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.First;
    while not (DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Eof) do
    begin
      if (DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_STATUS.AsString = 'AB') then
      begin
        vBoleto := TBoleto.Create;
        vCliente := UClassCliente.RetornarDadosCliente(DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_CLIENTE.AsInteger);
        try
          vBoleto.BolId                   := TGlobal.GetInstance.proximoID('TB_BOLETO');
          vBoleto.BolBoletoConf           := pBoletoConf;
          vBoleto.BolSelecionado          := 'S';
          vBoleto.BolStatus               := 'A';
          vBoleto.BolCarteira             := DMBoleto.fdqryTB_BOLETO_CONFBOLC_CARTEIRA.AsString;
          vBoleto.BolEspecieDoc           := DMBoleto.fdqryTB_BOLETO_CONFBOLC_ESPECIE_DOC.AsString;
          vBoleto.BolDocumento            := DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_DOCUMENTO.AsString;
          vBoleto.BolParcela              := vParcela + 1;
          vBoleto.BolDtDocumento          := DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_DT_EMISSAO.AsDateTime;
          vBoleto.BolDtVencimento         := DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_DT_VENCIMENTO.AsDateTime;
          vBoleto.BolDtLancamento         := getNow;
          vBoleto.BolNossoNumero          := DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_ID.AsString;
          vBoleto.BolValorDocumento       := DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2VALOR_ABERTO.AsCurrency;
          vBoleto.BolValorAbatimento      := 0;
          vBoleto.BolDtAbatimento         := 0;
          vBoleto.BolValorMoraJuros       := 0;
          vBoleto.BolDtMoraJuros          := 0;
          vBoleto.BolValorDesconto        := 0;
          vBoleto.BolDtDesconto           := 0;
          vBoleto.BolPercentualMulta      := 0;
          vBoleto.BolDtProtesto           := 0;
          vBoleto.BolcProtestoTipo        := EmptyStr;
          vBoleto.BolcJurosTipo           := EmptyStr;

          // abatimento
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_ABAT_VALOR.AsCurrency > 0) then
          begin
            vBoleto.BolValorAbatimento := DMBoleto.fdqryTB_BOLETO_CONFBOLC_ABAT_VALOR.AsCurrency;
            if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_ABAT_DIAS.AsInteger > 0) then
              vBoleto.BolDtAbatimento  := (DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_DT_VENCIMENTO.AsDateTime - DMBoleto.fdqryTB_BOLETO_CONFBOLC_ABAT_DIAS.AsInteger);
          end;

          // Desconto
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_DESC_VALOR.AsCurrency > 0) then
          begin
            vBoleto.BolValorDesconto := DMBoleto.fdqryTB_BOLETO_CONFBOLC_DESC_VALOR.AsCurrency;
            if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_DESC_DIAS.AsInteger > 0) then
              vBoleto.BolDtDesconto := (DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_DT_VENCIMENTO.AsDateTime - DMBoleto.fdqryTB_BOLETO_CONFBOLC_DESC_DIAS.AsInteger);
          end;

          // Juros SEMPRE TRANSFORMAR EM VALOR POR DIA
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_VALOR.AsCurrency > 0) then
          begin
            if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_TIPO.AsString = '2') then
            begin
              // Taxa juros mensal transformar em Valor Por dia
              vBoleto.BolCodigoMora := '1';
              vBoleto.BolValorMoraJuros := TGlobal.GetInstance.Arredondar((vBoleto.BolValorDocumento * (DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_VALOR.AsCurrency) / 100), 2);
            end
            else
            begin
              vBoleto.BolCodigoMora := DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_TIPO.AsString;
              vBoleto.BolValorMoraJuros := DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_VALOR.AsCurrency;
            end;

            if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_DIAS.AsInteger > 0) then
              vBoleto.BolDtMoraJuros := (DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_DT_VENCIMENTO.AsDateTime + DMBoleto.fdqryTB_BOLETO_CONFBOLC_JUROS_DIAS.AsInteger)
            else
              vBoleto.BolDtMoraJuros := 0;
          end;

          // Multa
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_VALOR.AsCurrency > 0) then
          begin
            if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_TIPO.AsString = '1') then
              vBoleto.BolPercentualMulta := ((DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_VALOR.AsCurrency * 100) / DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2VALOR_ABERTO.AsCurrency)
            else
              vBoleto.BolPercentualMulta := DMBoleto.fdqryTB_BOLETO_CONFBOLC_MULTA_VALOR.AsCurrency;
          end;

          // Protesto
          if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_PROTESTO_DIAS.AsInteger > 0) then
          begin
            vBoleto.BolTipoProtesto := DMBoleto.fdqryTB_BOLETO_CONFBOLC_PROTESTO_TIPO.AsString;
            vBoleto.BolDtProtesto    := (DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_DT_VENCIMENTO.AsDateTime + DMBoleto.fdqryTB_BOLETO_CONFBOLC_PROTESTO_DIAS.AsInteger);
          end;

          vBoleto.BolLocalPag             := DMBoleto.fdqryTB_BOLETO_CONFBOLC_LOCAL_PAG.AsString; //'PAGAVÉL EM QUALQUER BANCO ATÉ O VENCIMENTO.';
          vBoleto.BolMensagem             := DMBoleto.fdqryTB_BOLETO_CONFBOLC_MENSAGEM.AsString;//'MORA DE 0,57 AO DIA, A PARTIR DE ' + DMPedidoVenda.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsString + '. SE NÃO PAGO ENVIAR PARA CARTÓRIO 5 DIAS CORRIDOS APÓS O VENCIMENTO.';
          vBoleto.BolRecebimento          := DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2REC_ID.AsInteger;
          vBoleto.BolOrigem               := 'VENDA';
          vBoleto.BolIdOrigem             := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;

          vBoleto.BolSacadoNome           := vCliente.CliRSocialNome;
          vBoleto.BolSacadoCnpjCpf        := TGlobal.GetInstance.RemoveMascara(vCliente.CliCnpjCpf);
          vBoleto.BolSacadoEndereco       := vCliente.CliEndereco;
          vBoleto.BolSacadoNumero         := vCliente.CliNumero;
          vBoleto.BolSacadoCompl          := vCliente.CliComplemento;
          vBoleto.BolSacadoBairro         := vCliente.CliBairro;
          vBoleto.BolSacadoCidade         := vCliente.CliCidade.CidNome;
          vBoleto.BolSacadoUf             := vCliente.CliCidade.CidUF;
          vBoleto.BolSacadoCep            := TGlobal.GetInstance.RemoveMascara(vCliente.CliCep);
          // Incluir Boleto
          UClassBoleto.IncluirBoleto(vBoleto, DMPedidoVenda.fdtrnsPedidoVenda);
        finally
          FreeAndNil(vCliente);
          FreeAndNil(vBoleto);
        end;
      end;
      DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Next;
    end;
  finally
    if (Registro <> nil) and (DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.RecordCount > 0) then
    begin
      DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.GotoBookmark(Registro);
      DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.FreeBookmark(Registro);
    end;
    DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.EnableControls;
    DMPedidoVenda.fdqryLISTA_RECEBIMENTO_2.Refresh;

    FreeAndNil(vHint);
    UClassBoleto.FecharQueryBoletoConf;
  end;
  if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
    DMPedidoVenda.fdtrnsPedidoVenda.CommitRetaining;

  if (pImprimirBoleto = True) then
  begin
    // Abrir Query Boletos

    try
      UClassBoleto.FiltrarQueryListaBoletos(EmptyStr,
                                            EmptyStr,
                                            EmptyStr,
                                            'VENDA',
                                            DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString,
                                            EmptyStr,
                                            EmptyStr,
                                            EmptyStr,
                                            0,
                                            0);
      // Imprimir boletos originados desse PDV
      UClassBoleto.ImprimirBoletos;
      UClassBoleto.MarcarBoletos('N');
    finally
      UClassBoleto.FecharQueryListaBoletos;
    end;
  end;
end;

// Abrir Query Mov. Contas
procedure AbrirQueryMovPlanoContas();
begin
  DMPedidoVenda.fdqryLISTA_MOVIMENTO_CONTA.Close;
  DMPedidoVenda.fdqryLISTA_MOVIMENTO_CONTA.ParamByName('mov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_MOVIMENTO_CONTA.ParamByName('mov_origem').AsString := 'VENDA';
  DMPedidoVenda.fdqryLISTA_MOVIMENTO_CONTA.ParamByName('mov_id_origem').AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
  DMPedidoVenda.fdqryLISTA_MOVIMENTO_CONTA.Open();
end;

procedure FecharQueryMovPlanoContas();
begin
  DMPedidoVenda.fdqryLISTA_MOVIMENTO_CONTA.Close;
end;

function RetornarQueryPesquisaPedidoVenda(): TFDQuery;
begin
  DMPedidoVenda.fdqryPESQUISA_PEDIDO_VENDA.Close;
  DMPedidoVenda.fdqryPESQUISA_PEDIDO_VENDA.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMPedidoVenda.fdqryPESQUISA_PEDIDO_VENDA;
end;

procedure FecharQueryPesquisaPedidoVenda();
begin
  DMPedidoVenda.fdqryPESQUISA_PEDIDO_VENDA.Close;
end;

procedure CarregarDadosFormaPagtoItem();
var
  objFormaPagto: TFormaPagto;
begin
  if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger > 0) then
    Exit;

  objFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger);
  try
    if (objFormaPagto.FpgAcrecDesc = 'A') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsFloat := objFormaPagto.FpgValorAcresDesc;
      if not(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString = 'M') then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO.AsString := 'P';
    end;

    if (objFormaPagto.FpgAcrecDesc = 'D') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat := objFormaPagto.FpgValorAcresDesc;
      if not(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM.AsString = 'M') then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString := 'P';
    end;
  finally
    FreeAndNil(objFormaPagto);
  end;
end;

// Grade
procedure AbrirQueryListaGradesItem(pAberturaItem : TParametro);
begin
  // Abrir Query Pedido Itens
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Close;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.ParamByName('pevg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.ParamByName('pevg_pedido').AsInteger := pAberturaItem.pInteger01;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.ParamByName('pevg_item').AsInteger := pAberturaItem.pInteger02;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Open();
end;

procedure FecharQueryListaGradesItem();
begin
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Close;
end;

procedure AbrirQueryListaGrades(pAbertura: TParametro);
begin
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_GRADE.Close;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_GRADE.ParamByName('pevg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_GRADE.ParamByName('pevg_pedido').AsInteger := pAbertura.pInteger01;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_GRADE.Open();
end;

procedure FecharQueryListaGrades();
begin
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_GRADE.Close;
end;

procedure AbrirPesquisaGrades();
begin
  UClassGrade.AbrirQueryPesquisaProdutoGrade(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger);
  try
    DMProduto.fdqryPESQUISA_PRODUTO_GRADE.First;
    DMPedidoVenda.fdmtbPRODUTO_GRADE.Open;
    while not(DMProduto.fdqryPESQUISA_PRODUTO_GRADE.Eof) do
    begin
      DMPedidoVenda.fdmtbPRODUTO_GRADE.Insert;
      DMPedidoVenda.fdmtbPRODUTO_GRADEPRDG_GRADE.AsInteger       := DMProduto.fdqryPESQUISA_PRODUTO_GRADEPRDG_GRADE.AsInteger;
      DMPedidoVenda.fdmtbPRODUTO_GRADEPRDG_DESCRICAO.AsString    := DMProduto.fdqryPESQUISA_PRODUTO_GRADEGRA_DESCRICAO.AsString;
      DMPedidoVenda.fdmtbPRODUTO_GRADEPRDG_REFERENCIA.AsString   := DMProduto.fdqryPESQUISA_PRODUTO_GRADEPRDG_REFERENCIA.AsString;
      DMPedidoVenda.fdmtbPRODUTO_GRADEPRDG_QUANTIDADE.AsCurrency := UClassPedidoVenda.RetornaQtdeGrade(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA.AsInteger,
                                                                                                                             DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger,
                                                                                                                             DMPedidoVenda.fdmtbPRODUTO_GRADEPRDG_GRADE.AsInteger);

      DMPedidoVenda.fdmtbPRODUTO_GRADE.Post;
      DMProduto.fdqryPESQUISA_PRODUTO_GRADE.Next;
    end;
  finally
    DMPedidoVenda.fdmtbPRODUTO_GRADE.First;
    UClassGrade.FecharQueryPesquisaProduto;
  end;
end;

procedure FecharPesquisaGrades();
begin
  DMPedidoVenda.fdmtbPRODUTO_GRADE.Close;
end;

function SequencialPedidoItensGrade(pPedido, pItem: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_pedido_venda_item_grade.pevg_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_pedido_venda_item_grade                                                   ');
    Query.SQL.Add('where                                                                             ');
    Query.SQL.Add('  (tb_pedido_venda_item_grade.pevg_empresa = :pevg_empresa) and                   ');
    Query.SQL.Add('  (tb_pedido_venda_item_grade.pevg_pedido_venda = :pevg_pedido_venda) and         ');
    Query.SQL.Add('  (tb_pedido_venda_item_grade.pevg_pedido_venda_item = :pevg_pedido_venda_item)             ');
    Query.ParamByName('pevg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevg_pedido_venda').AsInteger := pPedido;
    Query.ParamByName('pevg_pedido_venda_item').AsInteger := pItem;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

function RetornaQtdeGrade(pPedido, pItem, pGrade: Integer): Currency;
var
  Query: TFDQuery;
  Qtde: Currency;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select coalesce(tb_pedido_venda_item_grade.pevg_quantidade, 0) as qtde               ');
    Query.SQL.Add(' from tb_pedido_venda_item_grade                                                      ');
    Query.SQL.Add(' where                                                                                ');
    Query.SQL.Add('   (tb_pedido_venda_item_grade.pevg_empresa = :pevg_empresa) and                      ');
    Query.SQL.Add('   (tb_pedido_venda_item_grade.pevg_pedido_venda = :pevg_pedido_venda) and            ');
    Query.SQL.Add('   (tb_pedido_venda_item_grade.pevg_pedido_venda_item = :pevg_pedido_venda_item) and  ');
    Query.SQL.Add('   (tb_pedido_venda_item_grade.pevg_grade = :pevg_grade)                              ');

    Query.ParamByName('pevg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevg_pedido_venda').AsInteger := pPedido;
    Query.ParamByName('pevg_pedido_venda_item').AsInteger := pItem;
    Query.ParamByName('pevg_grade').AsInteger := pGrade;
    Query.Open;

    Qtde := Query.FieldByName('qtde').AsCurrency;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := Qtde;
end;

procedure CalcularQtdeItem();
var
  vQtde: Currency;
begin
  vQtde := 0;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.DisableControls;
  try
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.First;
    while not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Eof) do
    begin
      vQtde := vQtde + DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_QUANTIDADE.AsCurrency;
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Next;
    end;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency := vQtde;
  finally
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.EnableControls;
  end;
end;

procedure ExcluirGradesPedido(pPedido: Integer; pItem: Integer = 0);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_pedido_venda_item_grade                      ');
    Query.SQL.Add(' where (pevg_empresa = :pevg_empresa)                        ');
    Query.SQL.Add('      and (pevg_pedido_venda = :pevg_pedido_venda)           ');
    if (pItem > 0) then
      Query.SQL.Add('      and (pevg_pedido_venda_item = :pevg_pedido_venda_item) ');
    Query.ParamByName('pevg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevg_pedido_venda').AsInteger := pPedido;
    if (pItem > 0) then
      Query.ParamByName('pevg_pedido_venda_item').AsInteger := pItem;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure IncluirGradesItemPedido();
begin
  UClassPedidoVenda.ExcluirGradesPedido(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA.AsInteger,
                                        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger);

  DMPedidoVenda.fdmtbPRODUTO_GRADE.DisableControls;
  DMPedidoVenda.fdmtbPRODUTO_GRADE.Filter := '(prdg_quantidade > 0)';
  DMPedidoVenda.fdmtbPRODUTO_GRADE.Filtered := True;
  try
    DMPedidoVenda.fdmtbPRODUTO_GRADE.First;
    while not(DMPedidoVenda.fdmtbPRODUTO_GRADE.Eof) do
    begin
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.Insert;
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_EMPRESA.AsInteger           := TGlobal.GetInstance.EmpId;
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_PEDIDO_VENDA.AsInteger      := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA.AsInteger;
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_PEDIDO_VENDA_ITEM.AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger;
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_SEQUENCIA.AsInteger         := UClassPedidoVenda.SequencialPedidoItensGrade(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA.AsInteger, DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger);
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_GRADE.AsInteger             := DMPedidoVenda.fdmtbPRODUTO_GRADEPRDG_GRADE.AsInteger;
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADEPEVG_QUANTIDADE.AsCurrency       := DMPedidoVenda.fdmtbPRODUTO_GRADEPRDG_QUANTIDADE.AsCurrency;
      DMPedidoVenda.fdmtbPRODUTO_GRADE.Next;
    end;
  finally
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM_GRADE.First;
    DMPedidoVenda.fdmtbPRODUTO_GRADE.Filtered := False;
    DMPedidoVenda.fdmtbPRODUTO_GRADE.EnableControls;
  end;
end;

procedure RetornarDadosPesquisaPedidoVenda(pPedido: integer);
var
  SqlPadrao: String;
begin

  DMPedidoVenda.fdqryPESQUISA_PEDIDO_VENDA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoVenda.fdqryPESQUISA_PEDIDO_VENDA);
  DMPedidoVenda.fdqryPESQUISA_PEDIDO_VENDA.SQL.Clear;
  DMPedidoVenda.fdqryPESQUISA_PEDIDO_VENDA.SQL.Add(SqlPadrao);
  DMPedidoVenda.fdqryPESQUISA_PEDIDO_VENDA.SQL.Add(' where (tb_pedido_venda.pev_empresa = :pev_empresa)');
  DMPedidoVenda.fdqryPESQUISA_PEDIDO_VENDA.SQL.Add(' and   (tb_pedido_venda.pev_status <> ' + QuotedStr('C') + ')' );

  if (pPedido > 0) then
    DMPedidoVenda.fdqryPESQUISA_PEDIDO_VENDA.SQL.Add(' and (tb_pedido_venda.pev_id = ' + IntToStr(pPedido) + ')' );

  DMPedidoVenda.fdqryPESQUISA_PEDIDO_VENDA.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryPESQUISA_PEDIDO_VENDA.Open;
end;

procedure AtualizarCargaPedido(pPedido, pTransportador, pTipoFrete, pCarga, pOrdem: Integer; pStatus, pPlaca, pPlacaUF, pRNTRC: string; pDtSaida: TDate; pTransacao: TFDTransaction);
// Não pode alterar informações de Pedidos FATURADOS ou CANCELADOS
var
  QueryAlterarItens: TFDQuery;
begin
  QueryAlterarItens := TFDQuery.Create(nil);
  try
    QueryAlterarItens.Connection := DMBase.fdconBase;
    QueryAlterarItens.Transaction := pTransacao;

    // Exclui todos os itens
    if (pCarga > 0) then
    begin
      QueryAlterarItens.Close;
      QueryAlterarItens.SQL.Clear;
      QueryAlterarItens.SQL.Add(' update TB_PEDIDO_VENDA set                  ');
      QueryAlterarItens.SQL.Add('     PEV_CARGA = :PEV_CARGA                 ');
      QueryAlterarItens.SQL.Add(' where (PEV_EMPRESA = :PEV_EMPRESA) and      ');
      QueryAlterarItens.SQL.Add('       (PEV_ID = :PEV_ID)                    ');
      QueryAlterarItens.ParamByName('PEV_CARGA').AsInteger         := pCarga;
      QueryAlterarItens.ParamByName('PEV_EMPRESA').AsInteger       := TGlobal.GetInstance.EmpId;
      QueryAlterarItens.ParamByName('PEV_ID').AsInteger            := pPedido;
      QueryAlterarItens.ExecSQL;
      QueryAlterarItens.Close;
    end;

    // Exclui todos os itens
    QueryAlterarItens.Close;
    QueryAlterarItens.SQL.Clear;
    QueryAlterarItens.SQL.Add(' update TB_PEDIDO_VENDA set                  ');
    QueryAlterarItens.SQL.Add('     PEV_STATUS = :PEV_STATUS,               ');
    QueryAlterarItens.SQL.Add('     PEV_TIPO_FRETE = :PEV_TIPO_FRETE,       ');
    QueryAlterarItens.SQL.Add('     PEV_TRANSPORTADOR = :PEV_TRANSPORTADOR, ');
    QueryAlterarItens.SQL.Add('     PEV_DT_SAIDA = :PEV_DT_SAIDA,           ');
    QueryAlterarItens.SQL.Add('     PEV_CARGA = :PEV_CARGA,                 ');
    QueryAlterarItens.SQL.Add('     PEV_CARGA_ORDEM = :PEV_CARGA_ORDEM,     ');
    QueryAlterarItens.SQL.Add('     PEV_PLACA = :PEV_PLACA,                 ');
    QueryAlterarItens.SQL.Add('     PEV_PLACA_UF = :PEV_PLACA_UF,           ');
    QueryAlterarItens.SQL.Add('     PEV_RNTRC = :PEV_RNTRC                  ');
    QueryAlterarItens.SQL.Add(' where (PEV_EMPRESA = :PEV_EMPRESA) and      ');
    QueryAlterarItens.SQL.Add('       (PEV_ID = :PEV_ID) and                ');
    QueryAlterarItens.SQL.Add('       (PEV_STATUS <> ''C'') and             ');
    QueryAlterarItens.SQL.Add('       (PEV_STATUS <> ''F'')                 ');

    QueryAlterarItens.ParamByName('PEV_STATUS').AsString         := pStatus;
    QueryAlterarItens.ParamByName('PEV_TIPO_FRETE').AsInteger    := pTipoFrete;
    QueryAlterarItens.ParamByName('PEV_TRANSPORTADOR').AsInteger := pTransportador;
    QueryAlterarItens.ParamByName('PEV_DT_SAIDA').AsDateTime     := pDtSaida;

    if (pCarga > 0) then
      QueryAlterarItens.ParamByName('PEV_CARGA').AsInteger         := pCarga
    else
      QueryAlterarItens.ParamByName('PEV_CARGA').Clear;

    if (pOrdem > 0) then
      QueryAlterarItens.ParamByName('PEV_CARGA_ORDEM').AsInteger         := pOrdem
    else
      QueryAlterarItens.ParamByName('PEV_CARGA_ORDEM').Clear;

    QueryAlterarItens.ParamByName('PEV_PLACA').AsString          := pPlaca;
    QueryAlterarItens.ParamByName('PEV_PLACA_UF').AsString       := pPlacaUF;
    QueryAlterarItens.ParamByName('PEV_RNTRC').AsString          := pRNTRC;
    QueryAlterarItens.ParamByName('PEV_EMPRESA').AsInteger       := TGlobal.GetInstance.EmpId;
    QueryAlterarItens.ParamByName('PEV_ID').AsInteger            := pPedido;
    QueryAlterarItens.ExecSQL;
    QueryAlterarItens.Close;

  finally
    FreeAndNil(QueryAlterarItens);
  end;
end;

//Relatório de Pedidos de Venda
procedure AbrirQueryRelatorioPedido(pTipoData, pStatus, pQuebra: String; pDataInicial, pDataFinal : TDate; pFormaPgto, pVendedor, pCliente, pNatOperacao, pGrupoCliente: integer);
var
  SqlPadrao: String;
begin
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.Close;
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Clear;
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add(' select                                                                                                       ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_pedido_venda.pev_empresa,                                                                             ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_pedido_venda.pev_id,                                                                                  ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_pedido_venda.pev_dt_emissao,                                                                          ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_pedido_venda.pev_sub_total,                                                                           ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_pedido_venda.pev_saldo_flex,                                                                           ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_pedido_venda.pev_valor_total,                                                                         ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_pedido_venda.pev_valor_desconto,                                                                      ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_pedido_venda.pev_valor_acrescimo,                                                                     ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     case tb_pedido_venda.pev_status when ''A'' then ''ABERTO''                                               ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                                     when ''F'' then ''FATURADO''                                             ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                                     when ''C'' then ''CANCELADO''                                            ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                                     when ''B'' then ''BLOQUEADO''                                            ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                                     when ''G'' then ''EM CARGA''                                            ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                                     when ''O'' then ''ORCAMENTO''                                            ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     end as pev_status,                                                                                       ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_pedido_venda.pev_valor_comissao,                                                                      ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_cliente.cli_rsocial_nome,                                                                             ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_cliente_grupo.clig_descricao,                                                                         ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_vendedor.vdr_rsocial_nome,                                                                            ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_forma_pagto.fpg_descricao,                                                                            ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_pedido_venda.pev_cliente,                                                                             ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_pedido_venda.pev_vendedor,                                                                            ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_pedido_venda.pev_forma_pagamento,                                                                     ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_pedido_venda.pev_dt_faturamento,                                                                      ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_pedido_venda.pev_natureza_operacao,                                                                   ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_natureza_operacao.nop_descricao,                                                                      ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     case :pQuebra when ''C'' then ''CIDADE: '' || coalesce(tb_cidade.cid_nome, ''NAO INFORMADA'')            ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                   when ''E'' then ''DT. EMISSÃO: '' || extract(day from tb_pedido_venda.pev_dt_emissao) || ''/'' || extract(month from tb_pedido_venda.pev_dt_emissao) || ''/'' || extract(year from tb_pedido_venda.pev_dt_emissao) ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                   when ''F'' then ''DT. FATURAMENTO: '' || extract(day from tb_pedido_venda.pev_dt_faturamento) || ''/'' || extract(month from tb_pedido_venda.pev_dt_faturamento) || ''/'' || extract(year from tb_pedido_venda.pev_dt_faturamento) ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                   when ''P'' then ''FORMA PGTO: '' || coalesce(tb_pedido_venda.pev_forma_pagamento || '' - '' || tb_forma_pagto.fpg_descricao, ''NAO INFORMADA'') ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                   when ''N'' then ''NAT. OPERAÇÃO: '' || tb_pedido_venda.pev_natureza_operacao || '' - '' || tb_natureza_operacao.nop_descricao                   ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                   when ''R'' then ''REGIÃO: '' || coalesce(tb_cliente.cli_regiao || '' - '' || tb_regiao.reg_descricao, ''NAO INFORMADA'')                        ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                   when ''V'' then ''VENDEDOR: '' || tb_pedido_venda.pev_vendedor || '' - '' || tb_vendedor.vdr_fantasia_apelido                                   ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     end as pev_tit_quebra,                                                                                   ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     case :pQuebra when ''C'' then tb_cidade.cid_nome                                                         ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                   when ''E'' then tb_pedido_venda.pev_dt_emissao                                             ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                   when ''F'' then tb_pedido_venda.pev_dt_faturamento                                         ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                   when ''P'' then tb_forma_pagto.fpg_descricao                                               ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                   when ''N'' then tb_natureza_operacao.nop_descricao                                         ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                   when ''R'' then tb_regiao.reg_descricao                                                    ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('                   when ''V'' then tb_vendedor.vdr_fantasia_apelido                                           ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     end as pev_quebra,                                                                                       ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('     tb_tabela_preco.tbp_descricao                                                                            ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add(' from tb_pedido_venda                                                                                         ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    left outer join tb_cliente on (tb_pedido_venda.pev_cliente = tb_cliente.cli_id) and (tb_pedido_venda.pev_empresa = tb_cliente.cli_empresa)                                         ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    left outer join tb_vendedor on (tb_pedido_venda.pev_vendedor = tb_vendedor.vdr_id) and (tb_pedido_venda.pev_empresa = tb_vendedor.vdr_empresa)                                     ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    left outer join tb_forma_pagto on (tb_pedido_venda.pev_forma_pagamento = tb_forma_pagto.fpg_id) and (tb_pedido_venda.pev_empresa = tb_forma_pagto.fpg_empresa)                     ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    left outer join tb_natureza_operacao on (tb_pedido_venda.pev_empresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_venda.pev_natureza_operacao = tb_natureza_operacao.nop_id) ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    left outer join tb_cliente_grupo on (tb_cliente.cli_grupo = tb_cliente_grupo.clig_id) and (tb_cliente.cli_empresa = tb_cliente_grupo.clig_empresa)                                 ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    left outer join tb_tabela_preco on (tb_pedido_venda.pev_empresa = tb_tabela_preco.tbp_empresa) and (tb_pedido_venda.pev_tabela_preco = tb_tabela_preco.tbp_id)                     ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id)                                                                                                            ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regiao.reg_id)                                                                                                            ');

  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add(' where                                                                                                        ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    (                                                                                                         ');
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('       (tb_pedido_venda.pev_empresa = :pev_empresa)                                                           ');

  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add(' and (coalesce(tb_pedido_venda.pev_origem, ''NFE'') <> ''NFCE'') ');

  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    and (tb_pedido_venda.pev_valor_total     > 0)                                                             ');

  //filtro pela data de emissão ou faturamento
  if (pTipoData = 'E') then
    DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    and (tb_pedido_venda.pev_dt_emissao between :data_inicial and :data_final) ')
  else
    DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    and (tb_pedido_venda.pev_dt_faturamento between :data_inicial and :data_final) ');

  //filtro pelo status da venda aberto ou faturado
  if (pStatus = EmptyStr) then
    DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    and (tb_pedido_venda.pev_status <> ''C'')                                                          ')
  else
  begin
    if (pStatus = 'A') then
      DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    and ((tb_pedido_venda.pev_status = ''A'') or (tb_pedido_venda.pev_status = ''G''))                                                          ')
    else
      DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    and (tb_pedido_venda.pev_status = ' + QuotedStr(pStatus) + ')' );
  end;

  //filtro pelo cliente desejado
  if (pCliente > 0) then
    DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    and (tb_pedido_venda.pev_cliente = ' + QuotedStr(IntToStr(pCliente)) + ')' );

  //filtro pelo vendedor desejado
  if (pVendedor > 0) then
    DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    and (tb_pedido_venda.pev_vendedor = ' + QuotedStr(IntToStr(pVendedor)) + ')' );

  //filtro pela forma pgto desejada
  if (pFormaPgto > 0) then
    DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    and (tb_pedido_venda.pev_forma_pagamento = ' + QuotedStr(IntToStr(pFormaPgto)) + ')' );

  //filtro pela forma pgto desejada
  if (pNatOperacao > 0) then
    DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    and (tb_pedido_venda.pev_natureza_operacao = ' + QuotedStr(IntToStr(pNatOperacao)) + ')' );

  //filtro pela grupo do cliente desejado
  if (pGrupoCliente > 0) then
    DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('    and (tb_cliente.cli_grupo = ' + QuotedStr(IntToStr(pGrupoCliente)) + ')' );


  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('   )  ');

  if (pTipoData = 'E') then
    DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('order by pev_quebra, tb_pedido_venda.pev_dt_emissao, tb_pedido_venda.pev_id ')
  else
    DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.SQL.Add('order by pev_quebra, tb_pedido_venda.pev_dt_faturamento, tb_pedido_venda.pev_id ');

  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.ParamByName('data_inicial').AsDate := pDataInicial;
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.ParamByName('data_final').AsDate := pDataFinal;
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.ParamByName('pQuebra').AsString := pQuebra;
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.Open();
end;

procedure AbrirQueryRelatorioVendaGrupoCliente(pCliente, pGrupoCliente: string; pDataInicial, pDataFinal : TDate);
var
  SqlPadrao: String;
begin
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoVenda.fdqryREL_GRUPO_CLIENTE);
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Clear;
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Add(SqlPadrao);
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Add(' where                                                                                                        ');
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Add('    (                                                                                                         ');
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Add('       (tb_pedido_venda.pev_empresa = :pev_empresa)                                                           ');
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Add('    and (tb_natureza_operacao.nop_descricao <> '''')                                                          ');
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Add('    and (tb_pedido_venda.pev_valor_total     > 0)                                                             ');
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Add('    and (tb_pedido_venda.pev_dt_faturamento between :data_inicial and :data_final)                         ');
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Add('    and (tb_pedido_venda.pev_status = ''F'')                                                               ');

  //filtro pelo cliente desejado
  if (pCliente <> EmptyStr) then
    DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Add('    and (tb_pedido_venda.pev_cliente = ' + QuotedStr(pCliente) + ')' );

  //filtro pela grupo do cliente desejado
  if (pGrupoCliente <> EmptyStr) then
    DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Add('    and (tb_cliente.cli_grupo = ' + QuotedStr(pGrupoCliente) + ')' );

  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Add('   )  ');

  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Add('  group by tb_pedido_venda.pev_empresa,         ');
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Add('         tb_natureza_operacao.nop_descricao,    ');
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Add('         tb_cliente.cli_rsocial_nome,           ');
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Add('         tb_pedido_venda.pev_cliente            ');

  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.SQL.Add('order by tb_natureza_operacao.nop_descricao, tb_cliente.cli_rsocial_nome');

  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.ParamByName('data_inicial').AsDate := pDataInicial;
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.ParamByName('data_final').AsDate := pDataFinal;
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.Open();
end;

//Query do relatório sintético
procedure AbrirQueryRelVendasProdutos(pSistema, pStatus, pFiltro, pGrupo, pSubGrupo, pMarca, pProduto,
                                      pCliente, pVendedor, pCidade, pEstado, pNatOp, pOrdem, pGrupoCliente, pRedeCliente,
                                      pBairroCliente, pPisCofins, pQualCusto, pRegiao, pFilPed, pFilPre, pFilECF, pFilNFc: string;
                                      pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.SQL.Clear;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.SQL.Add(SqlPadrao);

  if (pOrdem = 'VENDA') then  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.SQL.Add(' order by pevi_item_total DESC                                                        ');
  if (pOrdem = 'QTDE') then   DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.SQL.Add(' order by pevi_quantidade DESC                                                        ');
  if (pOrdem = 'CUSTO') then  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.SQL.Add(' order by pevi_custo_total DESC                                                       ');
  if (pOrdem = 'MARGEM') then DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.SQL.Add(' order by pevi_margem DESC                                                            ');

  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('Sistema').AsString := pSistema;
  //DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('LocalVenda').AsString := pLocalVenda;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('Status').AsString := pStatus;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('Tipo').AsString := pFiltro;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('Ordem').AsString := pOrdem;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('grupo').AsInteger := StrToIntDef(pGrupo, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('subgrupo').AsInteger := StrToIntDef(pSubGrupo, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('marca').AsInteger := StrToIntDef(pMarca, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('produto').AsInteger := StrToIntDef(pProduto, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('cliente').AsInteger := StrToIntDef(pCliente, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('vendedor').AsInteger := StrToIntDef(pVendedor, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('cidade').AsInteger := StrToIntDef(pCidade, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('estado').AsInteger := StrToIntDef(pEstado, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('natop').AsInteger := StrToIntDef(pNatOp, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('grupocliente').AsInteger := StrToIntDef(pGrupoCliente, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('redecliente').AsInteger := StrToIntDef(pRedeCliente, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('bairrocliente').AsString := pBairroCliente;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('piscofins').AsString := pPisCofins;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('pcusto').AsString := pQualCusto;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('pregiao').AsInteger := StrToIntDef(pRegiao, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('data_inicial').AsDate := pDataInicial;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('data_final').AsDate := pDataFinal;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('pfilped').AsString := pFilPed;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('pfilpre').AsString := pFilPre;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('pfilecf').AsString := pFilECF;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.ParamByName('pfilnfc').AsString := pFilNFc;

  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.Open;
end;

procedure FecharQueryRelatorioPedido;
begin
  DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.Close;
end;

//Query Analitico Relatório
procedure AbrirQueryRelVendasProdutosItens(pSistema, pFiltro, pCodAgrupar, pGrupo, pMarca, pProduto,
                                           pCliente, pVendedor, pCidade, pNatOp, pOrdem: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.SQL.Clear;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.SQL.Add(SqlPadrao);

  if (StrToIntDef(pCodAgrupar, 0) > 0) then
    DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.SQL.Add(' where (sp_relatorio_produtos_vendidos.agrupar_codigo = ' + pCodAgrupar + ') ')
  else
    DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.SQL.Add(' where (sp_relatorio_produtos_vendidos.agrupar_codigo is null) ');

  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.SQL.Add(' group by nfi_empresa, nfi_produto, prd_descricao, prd_pis, prd_cofins ');

  if (pOrdem = 'VENDA') then  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.SQL.Add(' order by nfi_valor_total DESC  ');
  if (pOrdem = 'QTDE') then   DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.SQL.Add(' order by nfi_quantidade DESC   ');
  if (pOrdem = 'CUSTO') then  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.SQL.Add(' order by nfi_custo_total DESC  ');
  if (pOrdem = 'MARGEM') then DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.SQL.Add(' order by nfi_margem DESC       ');

  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.ParamByName('Sistema').AsString := pSistema;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.ParamByName('Tipo').AsString := pFiltro;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.ParamByName('Ordem').AsString := pOrdem;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.ParamByName('grupo').AsInteger := StrToIntDef(pGrupo, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.ParamByName('marca').AsInteger := StrToIntDef(pMarca, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.ParamByName('produto').AsInteger := StrToIntDef(pProduto, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.ParamByName('cliente').AsInteger := StrToIntDef(pCliente, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.ParamByName('vendedor').AsInteger := StrToIntDef(pVendedor, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.ParamByName('cidade').AsInteger := StrToIntDef(pCidade, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.ParamByName('natop').AsInteger := StrToIntDef(pNatOp, -1);
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.ParamByName('data_inicial').AsDate := pDataInicial;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.ParamByName('data_final').AsDate := pDataFinal;

  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.Open;
end;

procedure FecharQueryRelVendasProdutos;
begin
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.Close;
end;

//Query Analitico Relatório
procedure AbrirQueryRelProdutosVendidos(pSistema, pStatus, pFiltro, pGrupo, pSubGrupo, pMarca, pProduto,
                                        pCliente, pVendedor, pCidade, pEstado, pNatOp, pOrdem, pGrupoCliente, pRedeCliente, pBairroCliente,
                                        pPisCofins, pQualCusto, pRegiao, pFilPed, pFilPre, pFilECF, pFilNFc: string;
                                        pDataInicial, pDataFinal: TDate);
begin
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.Close;
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Clear;
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add(' select                                                                                                                                                    ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       sp_relatorio_produtos_vendidos.empresa as pevi_empresa,                                                                                             ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       sp_relatorio_produtos_vendidos.agrupar_codigo as agrupar_codigo,                                                                                    ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       coalesce (sp_relatorio_produtos_vendidos.agrupar_descricao, ''SEM '' || :tipo) as agrupar_descricao,                                                ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       sp_relatorio_produtos_vendidos.produto as pevi_produto,                                                                                             ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       sp_relatorio_produtos_vendidos.produto_descricao as prd_descricao,                                                                                  ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       sp_relatorio_produtos_vendidos.pis as prd_pis,                                                                                                      ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       sp_relatorio_produtos_vendidos.cofins as prd_cofins,                                                                                                ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       sum(sp_relatorio_produtos_vendidos.custo_total) as pevi_custo_total,                                                                                ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       sum(sp_relatorio_produtos_vendidos.quantidade) as pevi_quantidade,                                                                                  ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       sum(sp_relatorio_produtos_vendidos.venda_total) as pevi_valor_total,                                                                                ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       sum(sp_relatorio_produtos_vendidos.vlr_devolvido) as pevi_devolvido,                                                                                ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       sum(sp_relatorio_produtos_vendidos.qtd_devolvido) as pevi_qtde_dev,                                                                                 ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       sum(sp_relatorio_produtos_vendidos.custo_devolvido) as pevi_custo_dev,                                                                              ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       case when sum(sp_relatorio_produtos_vendidos.custo_total) > 0 then ((sum(sp_relatorio_produtos_vendidos.venda_total) - sum(sp_relatorio_produtos_vendidos.custo_total)) / sum(sp_relatorio_produtos_vendidos.custo_total) * 100) ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('                                                                     else 0                                                                                                                                                             ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       end as pevi_margem,                                                                                                                                                                                                              ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       (select first 1 tb_prod_codigo_barras.prdc_cod_barras from tb_prod_codigo_barras                                                                    ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       where (tb_prod_codigo_barras.prdc_empresa = :empresa)                                                                                               ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('           and (tb_prod_codigo_barras.prdc_produto = sp_relatorio_produtos_vendidos.produto)                                                               ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('           and (tb_prod_codigo_barras.prdc_principal =  ''S'')                                                                                             ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('       ) as prd_cod_barras                                                                                                                                 ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add(' from sp_relatorio_produtos_vendidos(:sistema,                                                                    ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('                                     :status,                                                                     ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('                                     :tipo,                                                                       ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('                                     :ordem,                                                                      ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('                                     :empresa,                                                                    ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('                                     :grupo,                                                                      ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('                                     :subgrupo,                                                                   ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('                                     :marca,                                                                      ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('                                     :produto,                                                                    ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('                                     :cliente,                                                                    ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('                                     :vendedor,                                                                   ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('                                     :cidade,                                                                     ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('                                     :estado,                                                                     ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('                                     :natop,                                                                      ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('                                     :grupocliente,                                                               ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('                                     :redecliente,                                                                ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('                                     :bairrocliente,                                                              ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('                                     :piscofins,                                                                  ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('                                     :pcusto,                                                                     ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('                                     :pregiao,                                                                    ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('                                     :pfilped,                                                                    ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('                                     :pfilpre,                                                                    ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('                                     :pfilecf,                                                                    ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('                                     :pfilnfc,                                                                    ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('                                     :data_inicial,                                                               ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add('                                     :data_final)                                                                 ');
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add(' group by pevi_empresa, agrupar_descricao, agrupar_codigo, pevi_produto, prd_descricao, prd_pis, prd_cofins       ');

  if (pOrdem = 'VENDA') then  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add(' order by agrupar_descricao, agrupar_codigo, pevi_valor_total DESC  ');
  if (pOrdem = 'QTDE') then   DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add(' order by agrupar_descricao, agrupar_codigo, pevi_quantidade DESC   ');
  if (pOrdem = 'CUSTO') then  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add(' order by agrupar_descricao, agrupar_codigo, pevi_custo_total DESC  ');
  if (pOrdem = 'MARGEM') then DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.Add(' order by agrupar_descricao, agrupar_codigo, pevi_margem DESC       ');

  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('Sistema').AsString := pSistema;
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('Status').AsString := pStatus;
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('Tipo').AsString := pFiltro;
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('Ordem').AsString := pOrdem;
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('grupo').AsInteger := StrToIntDef(pGrupo, -1);
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('subgrupo').AsInteger := StrToIntDef(pSubGrupo, -1);
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('marca').AsInteger := StrToIntDef(pMarca, -1);
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('produto').AsInteger := StrToIntDef(pProduto, -1);
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('cliente').AsInteger := StrToIntDef(pCliente, -1);
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('vendedor').AsInteger := StrToIntDef(pVendedor, -1);
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('cidade').AsInteger := StrToIntDef(pCidade, -1);
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('estado').AsInteger := StrToIntDef(pEstado, -1);
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('natop').AsInteger := StrToIntDef(pNatOp, -1);
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('grupocliente').AsInteger := StrToIntDef(pGrupoCliente, -1);
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('redecliente').AsInteger := StrToIntDef(pRedeCliente, -1);
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('bairrocliente').AsString := pBairroCliente;
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('piscofins').AsString := pPisCofins;
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('pcusto').AsString := pQualCusto;
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('pregiao').AsInteger := StrToIntDef(pRegiao, -1);
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('data_inicial').AsDate := pDataInicial;
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('data_final').AsDate := pDataFinal;
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('pfilped').AsString := pFilPed;
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('pfilpre').AsString := pFilPre;
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('pfilecf').AsString := pFilECF;
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.ParamByName('pfilnfc').AsString := pFilNFc;

  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlvendprod.txt');

  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.Open;
end;

procedure FecharQueryRelProdutosVendidos;
begin
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.Close;
end;

procedure FecharQueryRelVendasProdutosItens;
begin
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS_ITEM.Close;
end;

procedure FecharQueryRelatorioVendaGrupoCliente;
begin
  DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.Close;
end;

procedure AbrirQueryEtqPedido(pPedido: integer);
begin
  DMPedidoVenda.fdqryETQ_PEDIDO_VENDA.Close;
  DMPedidoVenda.fdqryETQ_PEDIDO_VENDA.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryETQ_PEDIDO_VENDA.ParamByName('pev_id').AsInteger := pPedido;
  DMPedidoVenda.fdqryETQ_PEDIDO_VENDA.Open;
end;

procedure FecharQueryEtqPedido();
begin
  DMPedidoVenda.fdqryETQ_PEDIDO_VENDA.Close;
end;

procedure FiltrarQueryItem(pCodBarras: String; NrVenda : Integer);
var
  SqlPadrao: String;               //MUDAR A SQL DESTA PROCEDURE POIS ESTÁ APONTANDO PARA O PDV ARMOL.
begin
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM);
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Clear;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Add(SqlPadrao);
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Add(' where ( tb_pdv_item.pdv_item_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId)+' )');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Add(' and ( tb_pdv_item.pdv_item_venda_id = ' + IntToStr(NrVenda) + ' )');
  if (pCodBarras <> EmptyStr) then
  begin
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Add(' and ((UPPER(PDV_ITEM_PROD_COD_BARRAS) = ' + QuotedStr(Trim(pCodBarras)) + ')');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Add(' or (UPPER(PDV_ITEM_PRODUTO) = ' + QuotedStr(Trim(pCodBarras)) + '))');
  end;
  //showmessage('Sql ' + DMPDV.fdqryLista_PDV_ITEM.SQL.Text);
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Open();
end;

procedure LimparFiltroItem(sqlPadrao : string);
begin
  FecharQueryListaItens;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Text := sqlPadrao;
  //AbrirQueryListaItens(pAbertura);
end;

function CancelaItem : Boolean;
begin
  Result := False;
  try
    UClassProduto.ExcluirMovimentacaoEstoque('PDV', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger, DMConferePedidoTablet.fdtransConferePedidoTablet);
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Delete;
    LimparFiltroItem(sqlPadraoLista);

    CalcularValorPedidoVenda('A');
    if (DMConferePedidoTablet.fdtransConferePedidoTablet.Active) then
      DMConferePedidoTablet.fdtransConferePedidoTablet.CommitRetaining;

  except
     raise Exception.Create('Erro ao estornar item da conferência!');
  end;
  Result := True;
end;

procedure GuardaSQLPadrao;
begin
  sqlPadraoLista := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Text;
end;

procedure IncluirItem(Qtd_Digitada : Currency; pObjProduto: TProdutoPedidoVenda);
var
  Query: TFDQuery;

  function RetornaQtdRegistradaItemConferencia(pObjProduto : TProdutoPedidoVenda): Currency;
  var
    qry : TFDQuery;
  begin
    Result := 0;
    qry := TFDQuery.Create(nil);
    qry.Connection := DMBase.fdconBase;
    qry.Transaction := DMConferePedidoTablet.fdtransConferePedidoTablet;
    try
      qry.SQL.Clear;
      qry.SQL.Add(' select                                                           ');
      qry.SQL.Add('     tb_pedido_venda_item.pevi_quantidade                         ');
      qry.SQL.Add('from tb_pedido_venda_item                                         ');
      qry.SQL.Add('where                                                             ');
      qry.SQL.Add('    (                                                             ');
      qry.SQL.Add('       (tb_pedido_venda_item.pevi_empresa = :pevi_emprsa)         ');
      qry.SQL.Add(' and                                                              ');
      qry.SQL.Add('  (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_venda)   ');
      qry.SQL.Add(' and                                                              ');
      qry.SQL.Add('        (tb_pedido_venda_item.pevi_produto = :pevi_produto)       ');
      qry.SQL.Add('    )                                                             ');

      qry.ParamByName('pevi_emprsa').AsInteger       := TGlobal.GetInstance.EmpId;
      qry.ParamByName('pevi_pedido_venda').AsInteger := pObjProduto.FPpvIdPedido;
      qry.ParamByName('pevi_produto').AsInteger      := pObjProduto.FPpvProduto;
      qry.Open;

      if (qry.RecordCount > 0) then
        Result := qry.FieldByName('pevi_quantidade').AsCurrency
      else
        Result := 0;

      if (DMConferePedidoTablet.fdtransConferePedidoTablet.Active) then
        DMConferePedidoTablet.fdtransConferePedidoTablet.CommitRetaining;
    finally
      FreeAndNil(qry);
    end;
  end;
begin
  begin
    Query := TFDQuery.Create(nil);
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMConferePedidoTablet.fdtransConferePedidoTablet;
    try
      Query.SQL.Clear;
      Query.SQL.Add(' update or insert into TB_PEDIDO_VENDA_ITEM (PEVI_EMPRESA, PEVI_PEDIDO_VENDA, PEVI_SEQUENCIA, PEVI_PRODUTO,             ');
      Query.SQL.Add('                                    PEVI_QUANTIDADE, PEVI_UN_VENDA, PEVI_VALOR_UNITARIO, PEVI_VALOR_DESCONTO,           ');
      Query.SQL.Add('                                    PEVI_VALOR_TOTAL, PEVI_VALOR_ACRESCIMO, PEVI_VALOR_FRETE, PEVI_QTDE_ESTOQUE,        ');
      Query.SQL.Add('                                    PEVI_GRADE, PEVI_SUB_TOTAL, PEVI_VALOR_COMISSAO, PEVI_DESCRICAO,                    ');
      Query.SQL.Add('                                    PEVI_DESCONTO, PEVI_ACRESCIMO, PEVI_COMISSAO, PEVI_FRETE,                           ');
      Query.SQL.Add('                                    PEVI_FATOR_CONVERSAO, PEVI_QTDE_CONVERSAO, PEVI_TIPO_PRODUTO,                       ');
      Query.SQL.Add('                                    PEVI_VALOR_UNITARIO_NF, PEVI_VALOR_TOTAL_NF, PEVI_SELECIONADO,                      ');
      Query.SQL.Add('                                    PEVI_DESC_RATEADO, PEVI_ACRESC_RATEADO, PEVI_TIPO_DESCONTO,                         ');
      Query.SQL.Add('                                    PEVI_TIPO_ACRESCIMO, PEVI_METRAGEM, PEVI_PESO_BRUTO, PEVI_PESO_LIQUIDO,             ');
      Query.SQL.Add('                                    PEVI_TABELA_PRECO, PEVI_TIPO_TABELA_PRECO, PEVI_TABELA_PRECO_DESC_ACRE)             ');
      Query.SQL.Add(' values (:PEVI_EMPRESA, :PEVI_PEDIDO_VENDA, :PEVI_SEQUENCIA, :PEVI_PRODUTO, :PEVI_QUANTIDADE, :PEVI_UN_VENDA,           ');
      Query.SQL.Add('         :PEVI_VALOR_UNITARIO, :PEVI_VALOR_DESCONTO, :PEVI_VALOR_TOTAL, :PEVI_VALOR_ACRESCIMO, :PEVI_VALOR_FRETE,       ');
      Query.SQL.Add('         :PEVI_QTDE_ESTOQUE, :PEVI_GRADE, :PEVI_SUB_TOTAL, :PEVI_VALOR_COMISSAO, :PEVI_DESCRICAO, :PEVI_DESCONTO,       ');
      Query.SQL.Add('         :PEVI_ACRESCIMO, :PEVI_COMISSAO, :PEVI_FRETE, :PEVI_FATOR_CONVERSAO, :PEVI_QTDE_CONVERSAO, :PEVI_TIPO_PRODUTO, ');
      Query.SQL.Add('         :PEVI_VALOR_UNITARIO_NF, :PEVI_VALOR_TOTAL_NF, :PEVI_SELECIONADO, :PEVI_DESC_RATEADO, :PEVI_ACRESC_RATEADO,    ');
      Query.SQL.Add('         :PEVI_TIPO_DESCONTO, :PEVI_TIPO_ACRESCIMO, :PEVI_METRAGEM, :PEVI_PESO_BRUTO, :PEVI_PESO_LIQUIDO,               ');
      Query.SQL.Add('         :PEVI_TABELA_PRECO, :PEVI_TIPO_TABELA_PRECO, :PEVI_TABELA_PRECO_DESC_ACRE)                                     ');
      Query.SQL.Add('matching (PEVI_EMPRESA, PEVI_PEDIDO_VENDA, PEVI_SEQUENCIA)                                                              ');

      Query.ParamByName('PEVI_EMPRESA').AsInteger                  := TGlobal.GetInstance.EmpId;
      Query.ParamByName('PEVI_PEDIDO_VENDA').AsInteger             := pObjProduto.FPpvIdPedido;
      Query.ParamByName('PEVI_SEQUENCIA').AsInteger                := SequencialPedidoItens(pObjProduto.FPpvIdPedido);
      Query.ParamByName('PEVI_PRODUTO').AsInteger                  := pObjProduto.PpvProduto;
      Query.ParamByName('PEVI_QUANTIDADE').AsCurrency              := Qtd_Digitada + RetornaQtdRegistradaItemConferencia(pObjProduto);
      Query.ParamByName('PEVI_UN_VENDA').AsString                  := pObjProduto.FPpvUNVenda;
      Query.ParamByName('PEVI_VALOR_UNITARIO').AsCurrency          := pObjProduto.PpvValorUnitario;
      Query.ParamByName('PEVI_VALOR_DESCONTO').AsCurrency          := pObjProduto.PpvValorDesconto;
      Query.ParamByName('PEVI_VALOR_ACRESCIMO').AsCurrency         := pObjProduto.PpvValorAcrescimo;
      Query.ParamByName('PEVI_VALOR_FRETE').AsCurrency             := pObjProduto.PpvValorFrete;
      //Query.ParamByName('PEVI_QTDE_ESTOQUE').AsCurrency            := pObjProduto.ppvq;       {Alterar}
      Query.ParamByName('PEVI_SUB_TOTAL').AsCurrency               := pObjProduto.FPpvSubTotal; {Alterar}
      Query.ParamByName('PEVI_VALOR_COMISSAO').AsCurrency          := pObjProduto.FPpvValorComissao;
      Query.ParamByName('PEVI_ACRESCIMO').AsCurrency               := pObjProduto.FPpvAcrescimo;
      Query.ParamByName('PEVI_COMISSAO').AsCurrency                := pObjProduto.FPpvComissao;
      Query.ParamByName('PEVI_FRETE').AsCurrency                   := pObjProduto.FPpvFrete;
      Query.ParamByName('PEVI_FATOR_CONVERSAO').AsString           := pObjProduto.FPpvFatorConversao;
      Query.ParamByName('PEVI_QTDE_CONVERSAO').AsCurrency          := pObjProduto.FPpvQtdConversao;
      Query.ParamByName('PEVI_TIPO_PRODUTO').AsString              := pObjProduto.FPpvTipoProduto;
      Query.ParamByName('PEVI_VALOR_UNITARIO_NF').AsCurrency       := pObjProduto.FPpvValorUnitarioNF;
      Query.ParamByName('PEVI_VALOR_TOTAL_NF').AsCurrency          := pObjProduto.FPpvValorTotalNF;
      Query.ParamByName('PEVI_SELECIONADO').AsString               := pObjProduto.FPpvSelecionado;
      Query.ParamByName('PEVI_DESC_RATEADO').AsCurrency            := pObjProduto.FPpvDescontoRateado;
      Query.ParamByName('PEVI_ACRESC_RATEADO').AsCurrency          := pObjProduto.FPpvAcrescimoRateado;
      Query.ParamByName('PEVI_TIPO_DESCONTO').AsString             := pObjProduto.FPpvTipoDesconto;
      Query.ParamByName('PEVI_TIPO_ACRESCIMO').AsString            := pObjProduto.FPpvTipoAcrescimo;
      Query.ParamByName('PEVI_METRAGEM').AsCurrency                := pObjProduto.FPpvMetragem;
      Query.ParamByName('PEVI_PESO_BRUTO').AsCurrency              := pObjProduto.FPpvPesoBruto;
      Query.ParamByName('PEVI_PESO_LIQUIDO').AsCurrency            := pObjProduto.FPpvPesoLiquido;
      Query.ParamByName('PEVI_TABELA_PRECO').AsInteger             := pObjProduto.FPpvTabelaPreco;
      Query.ParamByName('PEVI_TIPO_TABELA_PRECO').AsString         := pObjProduto.FPpvTipoTabelaPreco;
      Query.ParamByName('PEVI_TABELA_PRECO_DESC_ACRE').AsCurrency  := pObjProduto.FPpvTabPrecoDescAcre;

      if (pObjProduto.PpvDesconto > 0) then
      begin
        Query.ParamByName('PEVI_DESCONTO').AsCurrency :=  (Qtd_Digitada * (pObjProduto.PpvDesconto));
        Query.ParamByName('PEVI_VALOR_TOTAL').AsCurrency := (Qtd_Digitada * (pObjProduto.PpvValorUnitario -  pObjProduto.PpvDesconto));
      end
      else
      begin
        Query.ParamByName('PEVI_VALOR_TOTAL').AsCurrency := Qtd_Digitada * pObjProduto.PpvValorUnitario;
        Query.ParamByName('PEVI_DESCONTO').AsCurrency := 0;
      end;

      if (pObjProduto.PpvGrade > 0) then
      begin
        Query.ParamByName('PEVI_DESCRICAO').AsString := pObjProduto.PpvDescricao + ' ' + UClassProduto.RetornarDadosProdutoGrade(pObjProduto.PpvProduto, pObjProduto.PpvGrade).PrdgDescGrade;
        Query.ParamByName('PEVI_GRADE').AsInteger := pObjProduto.PpvGrade
      end
      else
      begin
        Query.ParamByName('PEVI_DESCRICAO').AsString := pObjProduto.PpvDescricao;
        Query.ParamByName('PEVI_GRADE').IsNull;
      end;

      Query.ExecSQL;

      if (DMConferePedidoTablet.fdtransConferePedidoTablet.Active) then
        DMConferePedidoTablet.fdtransConferePedidoTablet.CommitRetaining;
    finally
      FreeAndNil(Query);
    end;
  end;
end;

// Importação do Pedido de Compra de outra empresa
procedure AbrirQueryImportarCompra(pEmpresa, pCompra: Integer);
begin
  DMPedidoVenda.fdqryIMPORTAR_PEDIDO_COMPRA.Close;
  DMPedidoVenda.fdqryIMPORTAR_PEDIDO_COMPRA.ParamByName('pdc_empresa').AsInteger := pEmpresa;
  DMPedidoVenda.fdqryIMPORTAR_PEDIDO_COMPRA.ParamByName('pdc_id').AsInteger := pCompra;
  DMPedidoVenda.fdqryIMPORTAR_PEDIDO_COMPRA.Open();

  DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.Close;
  DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.Open;
  DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.EmptyDataSet;
end;

procedure AbrirQueryImportarCompraItem(pEmpresa, pCompra: Integer);
begin
  DMPedidoVenda.fdqryIMPORTAR_PEDIDO_COMPRA_ITEM.Close;
  DMPedidoVenda.fdqryIMPORTAR_PEDIDO_COMPRA_ITEM.ParamByName('pdci_empresa').AsInteger := pEmpresa;
  DMPedidoVenda.fdqryIMPORTAR_PEDIDO_COMPRA_ITEM.ParamByName('pdci_pedido_compra').AsInteger := pCompra;
  DMPedidoVenda.fdqryIMPORTAR_PEDIDO_COMPRA_ITEM.Open();
end;
procedure FecharQueryImportarCompra();
begin
  DMPedidoVenda.fdqryIMPORTAR_PEDIDO_COMPRA.Close;
  DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.Close;
end;

procedure CarregarItensPedido();
var
  vProdutoId: Integer;
begin
  UClassPedidoVenda.AbrirQueryImportarCompraItem(DMPedidoVenda.fdqryIMPORTAR_PEDIDO_COMPRAPDC_EMPRESA.AsInteger, DMPedidoVenda.fdqryIMPORTAR_PEDIDO_COMPRAPDC_ID.AsInteger);
  DMPedidoVenda.fdqryIMPORTAR_PEDIDO_COMPRA_ITEM.First;
  DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.DisableControls;
  while not(DMPedidoVenda.fdqryIMPORTAR_PEDIDO_COMPRA_ITEM.Eof) do
  begin
    vProdutoId := 0;
    with DMPedidoVenda do
    begin
      fdmtbPEDIDO_COMPRA_ITENS.Insert;
      fdmtbPEDIDO_COMPRA_ITENSITEM_SEQ.AsInteger             := fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_SEQUENCIA.AsInteger;
      fdmtbPEDIDO_COMPRA_ITENSITEM_COD_PROD.AsInteger        := fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger;
      fdmtbPEDIDO_COMPRA_ITENSITEM_DESCRICAO.AsString        := fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPRD_DESCRICAO.AsString;
      fdmtbPEDIDO_COMPRA_ITENSITEM_QTDE.AsCurrency           := fdqryIMPORTAR_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsCurrency;

      // preencher Produto Equivalente se existir
      vProdutoId := UClassProduto.RetornarProdutoEquivalente(DMEmpresa.fdqryPESQUISA_EMPRESAEMP_CNPJ.AsString,
                                                             DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_COD_PROD.AsString,
                                                             DMPedidoVenda.fdtrnsPedidoVenda);
      if not(vProdutoId > 0) then
      begin
        vProdutoId := UClassProduto.RetornarProdutoMesmaDescricao(TGlobal.GetInstance.GetInstance.EmpId,
                                                                  Trim(DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_DESCRICAO.AsString),
                                                                  DMPedidoVenda.fdtrnsPedidoVenda);
      end;
      if (vProdutoId > 0) then
      begin
        DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_PROD_ID.AsInteger := vProdutoId;
        UClassPedidoVenda.CarregarDadosProduto;
      end;
      fdmtbPEDIDO_COMPRA_ITENS.Post;
      fdqryIMPORTAR_PEDIDO_COMPRA_ITEM.Next;
    end;
  end;
  DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.EnableControls;
end;

procedure ImportarItensCompra(pParametroAbertura: TParametro);
var
  pAbertura: TParametro;
begin
  // Excluir todos os itens já existentes
  UClassPedidoVenda.ExcluirPedidoVendaItem(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);

  DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.DisableControls;
  DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.First;
  while not(DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.Eof) do
  begin
    {Inserindo itens no pedido de venda}
    pAbertura.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
    UClassPedidoVenda.IniciarCadastroItem('I', pAbertura);
    with DMPedidoVenda do
    begin
      fdqryTB_PEDIDO_VENDA_ITEMPEVI_EMPRESA.AsInteger         := tglobal.GetInstance.EmpId;
      fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger         := DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_PROD_ID.AsInteger;
      fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency     := DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_QTDE.AsCurrency;
      fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency := DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_VALOR_UNITARIO.AsCurrency;
      fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCRICAO.AsString        := DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_PROD_DESCRICAO.AsString;
      fdqryTB_PEDIDO_VENDA_ITEMPEVI_UN_VENDA.AsString         := DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_UN.AsString;
    end;
    UClassPedidoVenda.FinalizarCadastroItem('CON', 'I', 'P');

    // Atualizar Tabela que Liga os Produtos dos Clientes/Fornecedores com os Produtos do sistema
    UClassProduto.AtualizarTabelaProdXMLImportado(DMEmpresa.fdqryPESQUISA_EMPRESAEMP_CNPJ.AsString,
                                                  DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_COD_PROD.AsString,
                                                  DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_PROD_ID.AsInteger,
                                                  DMPedidoVenda.fdtrnsPedidoVenda);
    DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.Next;
  end;
  DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.EnableControls;
end;

procedure CarregarDadosProduto();
var
  vProduto: TProduto;
begin
  DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.Edit;
  DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_PROD_DESCRICAO.Clear;
  DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_VALOR_TOTAL.Clear;
  if not(DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_PROD_ID.AsInteger > 0) then
  begin
    DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_VALOR_UNITARIO.Clear;
    Exit;
  end;
  vProduto := UClassProduto.RetornarDadosProduto(DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_PROD_ID.AsInteger);
  try
    if (vProduto.PrdID = 0) then
    begin
      DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_PROD_ID.Clear;
      raise Exception.Create('Produto informado não cadastrado');
    end;
    if (vProduto.PrdStatus = 'I') then
    begin
      DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_PROD_ID.Clear;
      raise Exception.Create('Produto INATIVO não pode ser informado.');
    end;
    DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_PROD_DESCRICAO.AsString   := vProduto.PrdDescricao;
    DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_UN.AsString               := vProduto.PrdUNVenda;
    if not(DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_VALOR_UNITARIO.AsCurrency > 0) then
      DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_VALOR_UNITARIO.AsCurrency := vProduto.PrdPrecoVenda;
    DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_VALOR_TOTAL.AsCurrency    := (DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_QTDE.AsCurrency * DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_VALOR_UNITARIO.AsCurrency);
  finally
    FreeAndNil(vProduto);
  end;
end;

// Relatorio Separação de Pedidos
procedure AlterarSelecaoPedidosRelSeparacao(pValor: string);
var
  registro: TBookmark;
begin
  if not(DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.Active) then
    Exit;
  registro := DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.GetBookmark;
  DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.DisableControls;
  try
    DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.First;
    while not(DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.Eof) do
    begin
      if (DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SELPEV_SEL_IMPRESSAO.AsString <> pValor) then
      begin
        DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.Edit;
        DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SELPEV_SEL_IMPRESSAO.AsString := pValor;
        DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.Post;
      end;
      DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.Next;
    end;
  finally
    if (registro <> nil) and (DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.RecordCount > 0) then
    begin
      DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.GotoBookmark(registro);
      DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.FreeBookmark(registro);
    end;
    DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.Refresh;
    DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.EnableControls;
  end;
end;

procedure AbrirQueryRelSeparacaoPedidosSel(pRegiao, pVendedor, pCidade: Integer; pDataInicial, pDataFinal: TDate);
var
  sqlPadrao: string;
begin
  DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.Close;
  vSqlPadraoBol := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL);
  DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.SQL.Clear;
  DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.SQL.Add(vSqlPadraoBol);

  DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.SQL.Add('where (tb_pedido_venda.pev_empresa = :pev_empresa)');
  DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.SQL.Add('  and                                         ');
  DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.SQL.Add('  (                                           ');
  DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.SQL.Add('    (tb_pedido_venda.pev_status = ''A'')      ');
  DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.SQL.Add(' and (coalesce(tb_pedido_venda.pev_origem, ''NFE'') <> ''NFCE'') ');

  if (pRegiao > 0)then
    DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.SQL.Add(' and (tb_cliente.cli_regiao = ' + IntToStr(pRegiao) + ')');

  if (pCidade > 0)then
    DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.SQL.Add(' and (tb_cliente.cli_cidade = ' + IntToStr(pCidade) + ')');

  if (pVendedor > 0)then
    DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.SQL.Add(' and (tb_pedido_venda.pev_vendedor = ' + IntToStr(pVendedor) + ')');

  if (pDataFinal > 0)then
    DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.SQL.Add(' and (tb_pedido_venda.pev_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and '+ TGlobal.GetInstance.DataSQL(pDataFinal) + ' ) ');

  DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.SQL.Add('  )                                           ');

  DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.Open();
end;

procedure FecharQueryRelSeparacaoPedidoSel();
begin
  DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_SEL.Close();
end;

procedure AbrirQueryRelSeparacaoPedidoImprimir();
begin
  DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_IMPRIMIR.Close;
  DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_IMPRIMIR.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_IMPRIMIR.Open();
end;

procedure FecharQueryRelSeparacaoPedidoImprimir();
begin
  DMPedidoVenda.fdqryREL_SEPARAR_PEDIDOS_IMPRIMIR.Close;
end;

function RetornarValorAplicarDesc(pPedido: Integer): Currency;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select coalesce(sum(tb_pedido_venda_item.pevi_valor_total), 0) as valor_total   ');
    Query.SQL.Add('  from tb_pedido_venda_item                                                      ');
    Query.SQL.Add('  where                                                                          ');
    Query.SQL.Add('       (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)                       ');
    Query.SQL.Add('    and                                                                          ');
    Query.SQL.Add('       (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_venda)             ');
    Query.SQL.Add('    and                                                                          ');
    Query.SQL.Add('       (tb_pedido_venda_item.pevi_aplica_desconto <> ''N'')                      ');
    Query.ParamByName('pevi_empresa').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevi_pedido_venda').AsInteger := pPedido;
    Query.Open;
    Result := Query.FieldByName('valor_total').AsCurrency;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

  // Ordens de Produção
procedure AbrirQueryOP(pPedidoVenda: Integer);
begin
  DMPedidoVenda.fdqryLISTA_ORDEM_PRODUCAO.Close;
  DMPedidoVenda.fdqryLISTA_ORDEM_PRODUCAO.ParamByName('op_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_ORDEM_PRODUCAO.ParamByName('op_id_origem').AsInteger := pPedidoVenda;
  DMPedidoVenda.fdqryLISTA_ORDEM_PRODUCAO.Open();

  DMPedidoVenda.fdqryLISTA_ORDEM_PRODUCAO_ITEM.Close;
  DMPedidoVenda.fdqryLISTA_ORDEM_PRODUCAO_ITEM.ParamByName('opi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_ORDEM_PRODUCAO_ITEM.ParamByName('op_id_origem').AsInteger := pPedidoVenda;
  DMPedidoVenda.fdqryLISTA_ORDEM_PRODUCAO_ITEM.Open();
end;

procedure FecharQueryOP();
begin
  DMPedidoVenda.fdqryLISTA_ORDEM_PRODUCAO_ITEM.Close;
  DMPedidoVenda.fdqryLISTA_ORDEM_PRODUCAO.Close;
end;

procedure GerarOrdensProducao();
var
  registro: TBookmark;
begin
  registro := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.GetBookmark;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.DisableControls;
  try
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.First;
    while not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Eof) do
    begin
      if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SELECIONADO.AsString <> 'S')
       or ((DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString <> 'P')
        and (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString <> 'S'))then
      begin
        DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Next;
        Continue;
      end;
      UClassPedidoVenda.IncluirOrdemProducao();

      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Next;
    end;
  finally
    if (Registro <> nil) and (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.RecordCount > 0) then
    begin
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.GotoBookmark(Registro);
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.FreeBookmark(Registro);
    end;
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.EnableControls;
  end;
end;

procedure IncluirOrdemProducao();
var
  vAberturaOP: TParametro;
  vProduto: TProduto;
begin
  vAberturaOP.pString01  := 'PED.VENDA';
  vAberturaOP.pInteger02 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
  UClassOrdemProducao.IniciarCadastro('I', vAberturaOP);
  try
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_PRODUTO.AsInteger        := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger;
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_DT_EMISSAO.AsDateTime    := getDate();
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_DT_LANCAMENTO.AsDateTime := getNow;
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_QUANTIDADE.AsCurrency    := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsInteger;
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_TIPO_PRODUTO.AsString    := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString;
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_UNIDADE.AsString         := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_UN_VENDA.AsString;
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_DESCRICAO.AsString       := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_DESCRICAO.AsString;
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_SEQ_ORIGEM.AsInteger     := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger;

    // Incluir Produtos / Serviços que compoem produto da OP
    UClassOrdemProducao.IncluirProdutosComposicao;
    UClassOrdemProducao.FinalizarCadastro('CON', 'I');
  except
    on E : Exception do
    begin
      UClassOrdemProducao.FinalizarCadastro('CAN', 'I');
      raise Exception.Create('Erro ai Gerar O.P. ' + e.Message);
    end;
  end;
end;

procedure CalculaDespesaAcessoria();
var
  objFormaPagto: TFormaPagto;
begin
  if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger > 0) then
    Exit;
  objFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger);
  try
    if (objFormaPagto.FpgAplicarDespesa = 'S') and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency <= objFormaPagto.FpgValorPedidoDespesa) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESP_ACESSORIA.AsCurrency := objFormaPagto.FpgValorDespesa
    else
     DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESP_ACESSORIA.AsCurrency := 0;
  finally
    FreeAndNil(objFormaPagto);
  end;
end;

//Impressão Fast
procedure AbrirQueryImpressaoPedidoMestreFast(pPedido_Inicial, pPedido_Final: Integer; pCarga: Integer; pAjuste: Currency = -1);
var
  sqlPadrao: string;
begin
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.Close;
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Clear;
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('select                                                                                                                                       ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_pedido_venda.pev_empresa,                                                                                                             ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_pedido_venda.pev_id,                                                                                                                  ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_pedido_venda.pev_dt_emissao,                                                                                                          ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_pedido_venda.pev_dt_lancamento,                                                                                                       ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_pedido_venda.pev_dt_entrega,                                                                                                          ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_pedido_venda.pev_dt_embalagem,                                                                                                        ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_pedido_venda.pev_carga,                                                                                                               ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_pedido_venda.pev_carga_ordem,                                                                                                         ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_pedido_venda.pev_tipo_frete,                                                                                                          ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_pedido_venda.pev_dt_faturamento,                                                                                                      ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_pedido_venda.pev_ajuste,                                                                                                              ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_pedido_venda.pev_peso_bruto,                                                                                                          ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_pedido_venda.pev_qtde_itens,                                                                                                          ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_pedido_venda.pev_volume,                                                                                                              ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_pedido_venda.pev_transportador,                                                                                                       ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_transportador.transp_rsocial_nome,                                                                                                    ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_recepcao_pedido.recp_id,                                                                                                              ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_pedido_venda.pev_cliente,                                                                                                             ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_pedido_venda.pev_valor_desconto,                                                                                                      ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_pedido_venda.pev_valor_acrescimo,                                                                                                     ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_pedido_venda.pev_status,                                                                                                              ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_pedido_venda.pev_valor_total,                                                                                                         ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_pedido_venda.pev_relato_cliente,                                                                                                      ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_pedido_venda.pev_relato_tecnico,                                                                                                      ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_pedido_venda.pev_sub_total,                                                                                                           ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_pedido_venda.pev_volume,                                                                                                              ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_pedido_venda.pev_observacao,                                                                                                          ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_pedido_venda.pev_vendedor,                                                                                                            ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_cliente.cli_rsocial_nome,                                                                                                             ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_cliente.cli_fantasia_apelido,                                                                                                         ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    coalesce(tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_rsocial_nome) as vdr_rsocial_nome,                                            ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_vendedor.vdr_cnpj_cpf,                                                                                                                ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_vendedor.vdr_cep,                                                                                                                     ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_vendedor.vdr_telefone,                                                                                                                ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_vendedor.vdr_cnpj_cpf,                                                                                                                ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    est_vend.est_sigla as est_sigla_vend,                                                                                                                      ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_forma_pagto.fpg_descricao,                                                                                                            ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_forma_pagto.fpg_ajustar,                                                                                                              ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_forma_pagto.fpg_nr_parcelas,                                                                                                          ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_forma_pagto.fpg_imprime_no_pedido,                                                                                                    ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_pedido_venda.pev_forma_pagamento,                                                                                                     ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_cliente.cli_tipo_pessoa,                                                                                                              ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_cliente.cli_cnpj_cpf,                                                                                                                 ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_cliente.cli_ie_rg,                                                                                                                    ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_cliente.cli_endereco,                                                                                                                 ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_cliente.cli_numero,                                                                                                                   ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_cliente.cli_bairro,                                                                                                                   ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_cidade.cid_nome,                                                                                                                      ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_estado.est_sigla,                                                                                                                     ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_cliente.cli_telefone,                                                                                                                 ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_cliente.cli_cep,                                                                                                                      ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_cliente.cli_email,                                                                                                                    ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_cliente.cli_complemento,                                                                                                              ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_cliente.cli_celular,                                                                                                                  ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_cliente.cli_fax,                                                                                                                      ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_usuario.usu_nome,                                                                                                                     ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_pedido_venda.pev_endereco_entrega,                                                                                                    ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_endereco.end_endereco,                                                                                                                ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_endereco.end_numero,                                                                                                                  ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_endereco.end_complemento,                                                                                                             ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_endereco.end_bairro,                                                                                                                  ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_endereco_cid.cid_nome as end_cid_nome,                                                                                                ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_endereco_est.est_sigla as end_est_sigla,                                                                                              ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_endereco.end_cep,                                                                                                                     ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_endereco.end_cnpj,                                                                                                                    ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_colaborador.col_apelido,                                                                                                              ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    (select                                                                                                                                  ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('       sum ((select coalesce(valor_aberto, 0) from sp_recebimento_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date))) as VALOR_ABERTO  ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('     from tb_recebimento                                                                                                                                     ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('     where                                                                                                                                                   ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('        (                                                                                                                                                    ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('           (tb_recebimento.rec_empresa = :pev_empresa)                                                                                                       ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('        and                                                                                                                                                  ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('           (tb_recebimento.rec_cliente = tb_pedido_venda.pev_cliente)                                                                                        ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('        and                                                                                                                                                  ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('           (tb_recebimento.rec_aberto = ''S'')                                                                                                               ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('        and                                                                                                                                                  ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('           (tb_recebimento.rec_tipo <> ''CR'')                                                                                                               ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('        )                                                                                                                                                    ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    ) as pev_valor_aberto,                                                                                                                                   ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    (select                                                                                                                                                  ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('       sum ((select coalesce(valor_aberto, 0) from sp_recebimento_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date))) as VALOR_CREDITO ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('     from tb_recebimento                                                                                                                                     ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('     where                                                                                                                                                   ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('        (                                                                                                                                                    ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('           (tb_recebimento.rec_empresa = :pev_empresa)                                                                                                       ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('        and                                                                                                                                                  ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('           (tb_recebimento.rec_cliente = tb_pedido_venda.pev_cliente)                                                                                        ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('        and                                                                                                                                                  ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('           (tb_recebimento.rec_aberto = ''S'')                                                                                                               ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('        and                                                                                                                                                  ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('           (tb_recebimento.rec_tipo = ''CR'')                                                                                                                ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('        )                                                                                                                                                    ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    ) as pev_valor_credito,                                                                                                                                  ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('    tb_tabela_preco.tbp_descricao                                                                                                                            ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('from tb_pedido_venda                                                                                                                                         ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('   left outer join tb_recepcao_pedido on (tb_pedido_venda.pev_empresa = tb_recepcao_pedido.recp_empresa) and (tb_pedido_venda.pev_pedido_tablet = tb_recepcao_pedido.recp_id and (tb_pedido_venda.pev_vendedor = tb_recepcao_pedido.recp_vendedor))  ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('   left outer join tb_cliente on (tb_pedido_venda.pev_empresa = tb_cliente.cli_empresa) and (tb_pedido_venda.pev_cliente = tb_cliente.cli_id)                                   ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id)                                                                                                      ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('   left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id)                                                                                                       ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('   left outer join tb_vendedor on (tb_pedido_venda.pev_empresa = tb_vendedor.vdr_empresa) and (tb_pedido_venda.pev_vendedor = tb_vendedor.vdr_id)                               ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('   left outer join tb_cidade cid_vend on (tb_vendedor.vdr_cidade = cid_vend.cid_id)                                                                                             ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('   left outer join tb_estado est_vend on (cid_vend.cid_estado = est_vend.est_id)                                                                                                ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('   left outer join tb_transportador on (tb_pedido_venda.pev_empresa = tb_transportador.transp_empresa) and (tb_pedido_venda.pev_transportador = tb_transportador.transp_id)     ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('   left outer join tb_forma_pagto on (tb_pedido_venda.pev_empresa = tb_forma_pagto.fpg_empresa) and (tb_pedido_venda.pev_forma_pagamento = tb_forma_pagto.fpg_id)               ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('   left outer join tb_usuario on (tb_pedido_venda.pev_usuario = tb_usuario.usu_id)                                                                                              ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('   left outer join tb_endereco on (tb_pedido_venda.pev_endereco_entrega = tb_endereco.end_id)                                                                                   ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('   left outer join tb_cidade tb_endereco_cid on (tb_endereco.end_cidade = tb_endereco_cid.cid_id)                                                                               ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('   left outer join tb_estado tb_endereco_est on (tb_cidade.cid_estado = tb_endereco_est.est_id)                                                                                 ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('   left outer join tb_colaborador on (tb_pedido_venda.pev_empresa = tb_colaborador.col_empresa) and (tb_pedido_venda.pev_separador = tb_colaborador.col_id)                     ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('   left outer join tb_tabela_preco on (tb_pedido_venda.pev_empresa = tb_tabela_preco.tbp_empresa) and (tb_pedido_venda.pev_tabela_preco = tb_tabela_preco.tbp_id)               ');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('where ((tb_pedido_venda.pev_empresa = :pev_empresa)');
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add(' and (coalesce(tb_pedido_venda.pev_origem, ''NFE'') <> ''NFCE'') ');

  if (pCarga = 0)then
    DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add(' and (tb_pedido_venda.pev_id between ' + IntToStr(pPedido_Inicial) + ' and '+ IntToStr(pPedido_Final) + ' ) ')
  else
    DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add(' and (tb_pedido_venda.pev_carga = '+ IntToStr(pCarga) + ' ) ');

  if (pAjuste > -1)then
    DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add(' and (tb_pedido_venda.pev_ajuste = '+ CurrToStr(pAjuste) + ' ) ');

  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add('  )                                           ');

  if (pCarga = 0)then
    DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add(' order by tb_pedido_venda.pev_id              ')
  else
    DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.Add(' order by tb_pedido_venda.pev_carga_ordem     ');

  DMPedidoVenda.fdqryImprime_Pedido_Mestre.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMPedidoVenda.fdqryImprime_Pedido_Mestre.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.Open;
end;

procedure AbrirQueryImpressaoPedidoDetalheFast(pPedido: Integer);
begin
  DMPedidoVenda.fdqryImprime_Pedido_Detalhe.Close;
  DMPedidoVenda.fdqryImprime_Pedido_Detalhe.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryImprime_Pedido_Detalhe.ParamByName('pevi_pedido').AsInteger := pPedido;
  DMPedidoVenda.fdqryImprime_Pedido_Detalhe.Open;
end;

procedure AbrirQueryImpressaoPedidoFinanceiroFast(pPedido: Integer);
begin
  DMPedidoVenda.fdqryImprime_Pedido_Financeiro.Close;
  DMPedidoVenda.fdqryImprime_Pedido_Financeiro.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryImprime_Pedido_Financeiro.ParamByName('id_origem').AsInteger := pPedido;
  DMPedidoVenda.fdqryImprime_Pedido_Financeiro.Open;
end;

procedure FecharQueryImpressaoPedidoMestreFast;
begin
  DMPedidoVenda.fdqryImprime_Pedido_Mestre.Close;
  if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
    DMPedidoVenda.fdtrnsPedidoVenda.Commit;
end;

procedure FecharQueryImpressaoPedidoDetalheFast;
begin
  DMPedidoVenda.fdqryImprime_Pedido_Detalhe.Close;
  if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
    DMPedidoVenda.fdtrnsPedidoVenda.Commit;
end;

procedure FecharQueryImpressaoPedidoFinanceiroFast;
begin
  DMPedidoVenda.fdqryImprime_Pedido_Financeiro.Close;
  if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
    DMPedidoVenda.fdtrnsPedidoVenda.Commit;
end;

procedure ImprimePedidoFast(pPedido_Inicial, pPedido_Final: integer; pCarga: integer; pAjuste: Currency = -1; pModelo: string = ''; pReduzido: string = 'N');
var
  registro          : TBookmark;
  ParametroAbertura : TParametro;
  vAjusteForma      : string;
begin
  try
    vAjusteForma := '';

    // Memory Table Capa
    DMPedidoVenda.fdmPedidoCapa.Open;
    DMPedidoVenda.fdmPedidoCapa.EmptyDataSet;
    // Memory Table Itens
    DMPedidoVenda.fdmPedidoItens.Open;
    DMPedidoVenda.fdmPedidoItens.EmptyDataSet;
    // Memory Table Financeiro
    DMPedidoVenda.fdmPedidoFinanceiro.Open;
    DMPedidoVenda.fdmPedidoFinanceiro.EmptyDataSet;
    // Memory Table Grade
    DMPedidoVenda.fdmPedidoGrade.Open;
    DMPedidoVenda.fdmPedidoGrade.EmptyDataSet;
    // Memory Table Observacao
    DMPedidoVenda.fdmPedidoItensObs.Open;
    DMPedidoVenda.fdmPedidoItensObs.EmptyDataSet;

    try
      AbrirQueryImpressaoPedidoMestreFast(pPedido_Inicial, pPedido_Final, pCarga, pAjuste);
      if (DMPedidoVenda.fdqryImprime_Pedido_Mestre.RecordCount > 0) then
      begin

        while not(DMPedidoVenda.fdqryImprime_Pedido_Mestre.Eof) do
        begin

          if (pCarga > 0) then
            DMPedidoVenda.fdmPedidoCapa.IndexFieldNames := 'PC_CARGA_ORDEM'
          else
            DMPedidoVenda.fdmPedidoCapa.IndexFieldNames := 'PC_NUMERO';

          DMPedidoVenda.fdmPedidoCapa.Insert;

          DMPedidoVenda.fdqryPedidoCapaPC_FILTRO.AsString             := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_ID.AsString;

          DMPedidoVenda.fdqryPedidoCapaPC_NUMERO.AsInteger            := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_ID.AsInteger;
          DMPedidoVenda.fdqryPedidoCapaPC_DT_VENDA.AsDateTime         := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_DT_EMISSAO.AsDateTime;
          DMPedidoVenda.fdqryPedidoCapaPC_DT_FATURADO.AsDateTime      := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_DT_FATURAMENTO.AsDateTime;
          DMPedidoVenda.fdqryPedidoCapaPC_DT_PEDIDO.AsDateTime        := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_DT_EMISSAO.AsDateTime;
          DMPedidoVenda.fdqryPedidoCapaPC_DT_ENTREGA.AsDateTime       := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_DT_ENTREGA.AsDateTime;
          DMPedidoVenda.fdqryPedidoCapaPC_DT_EMBALAGEM.AsDateTime     := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_DT_EMBALAGEM.AsDateTime;
          DMPedidoVenda.fdqryPedidoCapaPC_USUARIO.AsString            := DMPedidoVenda.fdqryImprime_Pedido_MestreUSU_NOME.AsString;

          DMPedidoVenda.fdqryPedidoCapaPC_CLIENTE.AsInteger           := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_CLIENTE.AsInteger;
          DMPedidoVenda.fdqryPedidoCapaPC_NOME_CLIENTE.AsString       := DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_RSOCIAL_NOME.AsString;
          DMPedidoVenda.fdqryPedidoCapaPC_FANTASIA.AsString           := DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_FANTASIA_APELIDO.AsString;
          DMPedidoVenda.fdqryPedidoCapaPC_TELEFONE.AsString           := DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_TELEFONE.AsString;
          DMPedidoVenda.fdqryPedidoCapaPC_CLIENTE_EMAIL.AsString      := DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_EMAIL.AsString;
          DMPedidoVenda.fdqryPedidoCapaPC_SEPARADOR.AsString          := DMPedidoVenda.fdqryImprime_Pedido_MestreCOL_APELIDO.AsString;

          DMPedidoVenda.fdqryPedidoCapaPC_ENDERECO.AsString           := DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_ENDERECO.AsString + ' ' +
                                                                         DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_NUMERO.AsString;
          DMPedidoVenda.fdqryPedidoCapaPC_BAIRRO.AsString             := DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_BAIRRO.AsString;
          DMPedidoVenda.fdqryPedidoCapaPC_CIDADE.AsString             := DMPedidoVenda.fdqryImprime_Pedido_MestreCID_NOME.AsString;
          DMPedidoVenda.fdqryPedidoCapaPC_ESTADO.AsString             := DMPedidoVenda.fdqryImprime_Pedido_MestreEST_SIGLA.AsString;
          DMPedidoVenda.fdqryPedidoCapaPC_CEP.AsString                := TGlobal.GetInstance.FormatarCampo('CEP', DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_CEP.AsString);
          DMPedidoVenda.fdqryPedidoCapaPC_COMPLEMENTO.AsString         := DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_COMPLEMENTO.AsString;

          if (Trim(DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_TELEFONE.AsString) <> EmptyStr) then
            DMPedidoVenda.fdqryPedidoCapaPC_TODOS_TEL.AsString := DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_TELEFONE.AsString;

          if (Trim(DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_FAX.AsString) <> EmptyStr) then
          begin
            if (DMPedidoVenda.fdqryPedidoCapaPC_TODOS_TEL.AsString <> EmptyStr) then
              DMPedidoVenda.fdqryPedidoCapaPC_TODOS_TEL.AsString := DMPedidoVenda.fdqryPedidoCapaPC_TODOS_TEL.AsString + '/' +
                                                                    DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_FAX.AsString
            else
              DMPedidoVenda.fdqryPedidoCapaPC_TODOS_TEL.AsString := DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_FAX.AsString;
          end;

          if (Trim(DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_CELULAR.AsString) <> EmptyStr) then
          begin
            if (DMPedidoVenda.fdqryPedidoCapaPC_TODOS_TEL.AsString <> EmptyStr) then
              DMPedidoVenda.fdqryPedidoCapaPC_TODOS_TEL.AsString := DMPedidoVenda.fdqryPedidoCapaPC_TODOS_TEL.AsString + '/' +
                                                                    DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_CELULAR.AsString
            else
              DMPedidoVenda.fdqryPedidoCapaPC_TODOS_TEL.AsString := DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_CELULAR.AsString;
          end;

          if (DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_ENDERECO_ENTREGA.AsInteger > 0) then
          begin
            DMPedidoVenda.fdqryPedidoCapaPC_ENTREGA_CODIGO.AsInteger  := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_ENDERECO_ENTREGA.AsInteger;
            DMPedidoVenda.fdqryPedidoCapaPC_ENTREGA_ENDERECO.AsString := DMPedidoVenda.fdqryImprime_Pedido_MestreEND_ENDERECO.AsString + ' ' +
                                                                         DMPedidoVenda.fdqryImprime_Pedido_MestreEND_NUMERO.AsString;
            DMPedidoVenda.fdqryPedidoCapaPC_ENTREGA_BAIRRO.AsString   := DMPedidoVenda.fdqryImprime_Pedido_MestreEND_BAIRRO.AsString;
            DMPedidoVenda.fdqryPedidoCapaPC_ENTREGA_CIDADE.AsString   := DMPedidoVenda.fdqryImprime_Pedido_MestreEND_CID_NOME.AsString;
            DMPedidoVenda.fdqryPedidoCapaPC_ENTREGA_ESTADO.AsString   := DMPedidoVenda.fdqryImprime_Pedido_MestreEND_EST_SIGLA.AsString;
            DMPedidoVenda.fdqryPedidoCapaPC_ENTREGA_CEP.AsString      := TGlobal.GetInstance.FormatarCampo('CEP', DMPedidoVenda.fdqryImprime_Pedido_MestreEND_CEP.AsString);
            DMPedidoVenda.fdqryPedidoCapaPC_ENTREGA_CNPJ.AsString     := TGlobal.GetInstance.FormatarCampo('CNPJ', DMPedidoVenda.fdqryImprime_Pedido_MestreEND_CNPJ.AsString);
          end;

          if (DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_TIPO_PESSOA.AsString = 'F') then
            DMPedidoVenda.fdqryPedidoCapaPC_CNPJ_CPF.AsString         := TGlobal.GetInstance.FormatarCampo('CPF', DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_CNPJ_CPF.AsString)
          else
            DMPedidoVenda.fdqryPedidoCapaPC_CNPJ_CPF.AsString         := TGlobal.GetInstance.FormatarCampo('CNPJ', DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_CNPJ_CPF.AsString);

          DMPedidoVenda.fdqryPedidoCapaPC_IE_CI.AsString              := DMPedidoVenda.fdqryImprime_Pedido_MestreCLI_IE_RG.AsString;

          DMPedidoVenda.fdqryPedidoCapaPC_VENDEDOR.AsInteger          := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_VENDEDOR.AsInteger;
          DMPedidoVenda.fdqryPedidoCapaPC_NOME_VENDEDOR.AsString      := DMPedidoVenda.fdqryImprime_Pedido_MestreVDR_RSOCIAL_NOME.AsString;
          DMPedidoVenda.fdmPedidoCapaPC_VEND_CPF.AsString             := DMPedidoVenda.fdqryImprime_Pedido_MestreVDR_CNPJ_CPF.AsString;
          DMPedidoVenda.fdmPedidoCapaPC_VEND_CEP.AsString             := DMPedidoVenda.fdqryImprime_Pedido_MestreVDR_CEP.AsString;
          DMPedidoVenda.fdmPedidoCapaPC_VEND_UF.AsString              := DMPedidoVenda.fdqryImprime_Pedido_MestreEST_SIGLA_VEND.AsString;
          DMPedidoVenda.fdmPedidoCapaPC_VEND_TEL.AsString             := DMPedidoVenda.fdqryImprime_Pedido_MestreVDR_TELEFONE.AsString;


          DMPedidoVenda.fdqryPedidoCapaPC_NUMERO_PED_VEND.AsInteger   := DMPedidoVenda.fdqryImprime_Pedido_MestreRECP_ID.AsInteger;
          DMPedidoVenda.fdqryPedidoCapaPC_CARGA.AsInteger             := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_CARGA.AsInteger;
          DMPedidoVenda.fdmPedidoCapaPC_CARGA_ORDEM.AsInteger         := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_CARGA_ORDEM.AsInteger;
          DMPedidoVenda.fdqryPedidoCapaPC_TRANSPORTADOR.AsInteger     := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_TRANSPORTADOR.AsInteger;
          DMPedidoVenda.fdqryPedidoCapaPC_NOME_TRANSPORTADOR.AsString := DMPedidoVenda.fdqryImprime_Pedido_MestreTRANSP_RSOCIAL_NOME.AsString;

          case DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_TIPO_FRETE.AsInteger of
            0 : DMPedidoVenda.fdqryPedidoCapaPC_TIPO_FRETE.AsString := 'EMITENTE';
            1 : DMPedidoVenda.fdqryPedidoCapaPC_TIPO_FRETE.AsString := 'DESTINATARIO';
            2 : DMPedidoVenda.fdqryPedidoCapaPC_TIPO_FRETE.AsString := 'TERCEIROS';
            3 : DMPedidoVenda.fdqryPedidoCapaPC_TIPO_FRETE.AsString := 'SEM FRETE';
          end;

          DMPedidoVenda.fdqryPedidoCapaPC_FORMA_PGTO.AsInteger        := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_FORMA_PAGAMENTO.AsInteger;
          DMPedidoVenda.fdqryPedidoCapaPC_PARCELAS.AsInteger          := DMPedidoVenda.fdqryImprime_Pedido_MestreFPG_NR_PARCELAS.AsInteger;

          vAjusteForma := DMPedidoVenda.fdqryImprime_Pedido_MestreFPG_IMPRIME_NO_PEDIDO.AsString;

          DMPedidoVenda.fdqryPedidoCapaPC_DESC_FORMA_PGTO.AsString    := DMPedidoVenda.fdqryImprime_Pedido_MestreFPG_DESCRICAO.AsString;
          DMPedidoVenda.fdqryPedidoCapaPC_AJUSTE.AsCurrency           := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_AJUSTE.AsCurrency;

          DMPedidoVenda.fdqryPedidoCapaPC_PESO.AsCurrency             := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_PESO_BRUTO.AsCurrency;
          DMPedidoVenda.fdqryPedidoCapaPC_QTDE_ITENS.AsCurrency       := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_QTDE_ITENS.AsCurrency;
          DMPedidoVenda.fdqryPedidoCapaPC_VOLUME.AsCurrency           := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_VOLUME.AsCurrency;
          //DMPedidoVenda.fdqryPedidoCapaPC_VLR_FRETE.AsCurrency        := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_AJUSTE.AsCurrency;

          DMPedidoVenda.fdqryPedidoCapaPC_VLR_ACRESCIMO.AsCurrency    := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_VALOR_ACRESCIMO.AsCurrency;
          DMPedidoVenda.fdqryPedidoCapaPC_VLR_DESCONTO.AsCurrency     := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_VALOR_DESCONTO.AsCurrency;
          DMPedidoVenda.fdqryPedidoCapaPC_VLR_PRODUTOS.AsCurrency     := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_SUB_TOTAL.AsCurrency;
          DMPedidoVenda.fdqryPedidoCapaPC_VLR_TOTAL.AsCurrency        := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_VALOR_TOTAL.AsCurrency;

          DMPedidoVenda.fdqryPedidoCapaPC_OBSERVACAO.AsString         := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_OBSERVACAO.AsString;

          DMPedidoVenda.fdqryPedidoCapaPC_VLR_ABERTO.AsCurrency        := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_VALOR_ABERTO.AsCurrency;
          DMPedidoVenda.fdqryPedidoCapaPC_VALOR_CREDITO.AsCurrency     := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_VALOR_CREDITO.AsCurrency;
          DMPedidoVenda.fdqryPedidoCapaPC_DT_LANCAMENTO.AsDateTime     := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_DT_LANCAMENTO.AsDateTime;

          //Relato
          DMPedidoVenda.fdqryPedidoCapaPC_RELATO_CLIENTE.AsString     := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_RELATO_CLIENTE.AsString;
          DMPedidoVenda.fdqryPedidoCapaPC_RELATO_TECNICO.AsString     := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_RELATO_TECNICO.AsString;
          DMPedidoVenda.fdqryPedidoCapaPC_TABELA_PRECO.AsString       := DMPedidoVenda.fdqryImprime_Pedido_MestreTBP_DESCRICAO.AsString;

          DMPedidoVenda.fdmPedidoCapa.Post;

          AbrirQueryImpressaoPedidoFinanceiroFast(DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_ID.AsInteger);
          DMPedidoVenda.fdqryImprime_Pedido_Financeiro.First;
          if (DMPedidoVenda.fdqryImprime_Pedido_Financeiro.RecordCount > 0) then
          begin
            while not(DMPedidoVenda.fdqryImprime_Pedido_Financeiro.Eof) do
            begin

              DMPedidoVenda.fdmPedidoFinanceiro.Insert;

                DMPedidoVenda.fdqryPedidoFinanceiroPF_FILTRO.AsString          := DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_ID.AsString;
                DMPedidoVenda.fdqryPedidoFinanceiroPF_DOCUMENTO.AsString       := DMPedidoVenda.fdqryImprime_Pedido_FinanceiroREC_DOCUMENTO.AsString;
                DMPedidoVenda.fdqryPedidoFinanceiroPF_VLR_DOCUMENTO.AsCurrency := DMPedidoVenda.fdqryImprime_Pedido_FinanceiroVALOR_DOCUMENTO.AsCurrency;
                DMPedidoVenda.fdqryPedidoFinanceiroPF_DT_VENCIMENTO.AsDateTime := DMPedidoVenda.fdqryImprime_Pedido_FinanceiroREC_DT_VENCIMENTO.AsDateTime;

              DMPedidoVenda.fdmPedidoFinanceiro.Post;

              DMPedidoVenda.fdqryImprime_Pedido_Financeiro.Next;
            end;
          end;

          UClassPedidoVenda.AbrirQueryImpressaoPedidoDetalheFast(DMPedidoVenda.fdqryImprime_Pedido_MestrePEV_ID.AsInteger);

          if (DMPedidoVenda.fdqryImprime_Pedido_Detalhe.RecordCount > 0) then
          begin
            while not(DMPedidoVenda.fdqryImprime_Pedido_Detalhe.Eof) do
            begin

              DMPedidoVenda.fdmPedidoItens.Insert;
              DMPedidoVenda.fdqryPedidoItensPI_FILTRO.AsString           := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_PEDIDO_VENDA.AsString;
              DMPedidoVenda.fdqryPedidoItensPI_FILTRO_GRADE.AsString     := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_PEDIDO_VENDA.AsString +
                                                                            '-' +
                                                                            DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_SEQUENCIA.AsString;

              DMPedidoVenda.fdqryPedidoItensPI_SEQUENCIA.AsInteger       := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_SEQUENCIA.AsInteger;
              DMPedidoVenda.fdqryPedidoItensPI_PRODUTO.AsInteger         := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_PRODUTO.AsInteger;
              DMPedidoVenda.fdqryPedidoItensPI_DESCRICAO.AsString        := DMPedidoVenda.fdqryImprime_Pedido_DetalhePRD_DESCRICAO.AsString;
              DMPedidoVenda.fdqryPedidoItensPI_DESCRICAO_PEDIDO.AsString := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_DESCRICAO.AsString;
              DMPedidoVenda.fdqryPedidoItensPI_UNIDADE.AsString          := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_UN_VENDA.AsString;
              DMPedidoVenda.fdqryPedidoItensPI_DESC_UNIDADE.AsString     := DMPedidoVenda.fdqryImprime_Pedido_DetalheUN_DESCRICAO.AsString;
              DMPedidoVenda.fdqryPedidoItensPI_QTDE.AsCurrency           := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_QUANTIDADE.AsCurrency;
              DMPedidoVenda.fdqryPedidoItensPI_UNITARIO.AsCurrency       := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_VALOR_UNITARIO.AsCurrency;
              DMPedidoVenda.fdqryPedidoItensPI_VLR_ITEM.AsCurrency       := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_VALOR_TOTAL.AsCurrency;
              DMPedidoVenda.fdqryPedidoItensPI_SUB_TOTAL.AsCurrency      := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_SUB_TOTAL.AsCurrency;
              DMPedidoVenda.fdqryPedidoItensPI_VLR_DESCONTO.AsCurrency   := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_VALOR_DESCONTO.AsCurrency;
              DMPedidoVenda.fdqryPedidoItensPI_VLR_ACRESCIMO.AsCurrency  := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_VALOR_ACRESCIMO.AsCurrency;
              DMPedidoVenda.fdqryPedidoItensPI_MARCA.AsString            := DMPedidoVenda.fdqryImprime_Pedido_DetalhePMAR_DESCRICAO.AsString;
              DMPedidoVenda.fdqryPedidoItensPI_GRUPO.AsString            := DMPedidoVenda.fdqryImprime_Pedido_DetalhePGRU_DESCRICAO.AsString;
              DMPedidoVenda.fdqryPedidoItensPI_VOLUME.AsFloat            := DMPedidoVenda.fdqryImprime_Pedido_DetalhePRD_QTDE_CAIXA.AsFloat;
              DMPedidoVenda.fdqryPedidoItensPI_CODIGO_BARRAS.AsString    := DMPedidoVenda.fdqryImprime_Pedido_DetalhePRD_COD_BARRAS.AsString;
              DMPedidoVenda.fdqryPedidoItensPI_NCM.AsString              := DMPedidoVenda.fdqryImprime_Pedido_DetalhePRD_NCM.AsString;
              DMPedidoVenda.fdqryPedidoItensPI_OBSERVACAO.AsString       := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_OBSERVACAO.AsString;
              DMPedidoVenda.fdqryPedidoItensPI_FILTRO_OBS.AsString       := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_PEDIDO_VENDA.AsString +
                                                                            '-' +
                                                                            DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_SEQUENCIA.AsString +
                                                                            '-' +
                                                                            DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_PRODUTO.AsString;
              DMPedidoVenda.fdmPedidoItens.Post;

//              if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
//              begin
                if not(DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_OBSERVACAO.AsString = EmptyStr) then
                begin
                  DMPedidoVenda.fdmPedidoItensObs.Insert;
                    DMPedidoVenda.fdqryPedidoItensObsPCO_FILTRO.AsString       := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_PEDIDO_VENDA.AsString +
                                                                                  '-' +
                                                                                  DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_SEQUENCIA.AsString +
                                                                                  '-' +
                                                                                  DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_PRODUTO.AsString;
                    DMPedidoVenda.fdqryPedidoItensObsPCO_OBSERVACAO.AsString   := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_OBSERVACAO.AsString;
                  DMPedidoVenda.fdmPedidoItensObs.Post;
                end;
//              end;

              UClassPedidoVenda.AbrirQueryImpressaoItensGrade(DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_PEDIDO_VENDA.AsInteger,
                                                              DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_SEQUENCIA.AsInteger);

              //Dados Pedido Grade
              if (DMPedidoVenda.fdqryIMPRIME_PEDIDO_GRADE.RecordCount > 0) then
              begin
                while not (DMPedidoVenda.fdqryIMPRIME_PEDIDO_GRADE.Eof) do
                begin
                  DMPedidoVenda.fdmPedidoGrade.Insert;
                  DMPedidoVenda.fdqryPedidoGradePG_FILTRO.AsString           := DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_PEDIDO_VENDA.AsString +
                                                                                '-' +
                                                                                DMPedidoVenda.fdqryImprime_Pedido_DetalhePEVI_SEQUENCIA.AsString;

                  DMPedidoVenda.fdqryPedidoGradePG_SEQUENCIA.AsInteger       := DMPedidoVenda.fdqryIMPRIME_PEDIDO_GRADEPEVG_SEQUENCIA.AsInteger;
                  DMPedidoVenda.fdqryPedidoGradePG_DESCRICAO.AsString        := DMPedidoVenda.fdqryIMPRIME_PEDIDO_GRADEGRA_DESCRICAO.AsString;
                  DMPedidoVenda.fdqryPedidoGradePG_QUANTIDADE.AsCurrency     := DMPedidoVenda.fdqryIMPRIME_PEDIDO_GRADEPEVG_QUANTIDADE.AsCurrency;
                  DMPedidoVenda.fdqryPedidoGradePG_VOLUME.AsFloat            := DMPedidoVenda.fdqryImprime_Pedido_DetalhePRD_QTDE_CAIXA.AsFloat;

                  DMPedidoVenda.fdmPedidoGrade.Post;

                  DMPedidoVenda.fdqryIMPRIME_PEDIDO_GRADE.Next;
                end;
              end;

              DMPedidoVenda.fdqryImprime_Pedido_Detalhe.Next;
            end;
          end;

          DMPedidoVenda.fdqryImprime_Pedido_Mestre.Next;
        end;
      end;

      // Ordenar conforme configuração
      if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ORDEM_ITENS_IMP.AsString = 'GRUPO') then
        DMPedidoVenda.fdmPedidoItens.IndexFieldNames := 'PI_FILTRO; PI_GRUPO; PI_DESCRICAO'
      else
      if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ORDEM_ITENS_IMP.AsString = 'SEQUENCIA') then
        DMPedidoVenda.fdmPedidoItens.IndexFieldNames := 'PI_FILTRO; PI_SEQUENCIA'
      else
      if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ORDEM_ITENS_IMP.AsString = 'CODIGO') then
        DMPedidoVenda.fdmPedidoItens.IndexFieldNames := 'PI_FILTRO; PI_PRODUTO'
      else
        DMPedidoVenda.fdmPedidoItens.IndexFieldNames := 'PI_FILTRO; PI_DESCRICAO';

      if FileExists(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_IMPRESSAO.AsString) then
      begin
        if (DMPedidoVenda.fdmPedidoCapa.RecordCount > 0) then
        begin
          DMPedidoVenda.fdmPedidoCapa.Refresh;
          DMPedidoVenda.fdmPedidoItens.Refresh;
          DMPedidoVenda.fdmPedidoFinanceiro.Refresh;

          if (pModelo = EmptyStr) then
          begin
            // Abro o arquivo para impressão
            DMPedidoVenda.frxPedido.Clear;

            DMPedidoVenda.frxPedido.LoadFromFile(DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_IMPRESSAO.AsString);

            DMPedidoVenda.frxPedido.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
            DMPedidoVenda.frxPedido.variables['vEndereco']    := QuotedStr(TGlobal.GetInstance.EmpEndereco + ', ' + TGlobal.GetInstance.EmpNumero);
            DMPedidoVenda.frxPedido.variables['vCidade']      := QuotedStr(TGlobal.GetInstance.CidNome + ' - ' + TGlobal.GetInstance.EstSigla);
            DMPedidoVenda.frxPedido.variables['vCep']         := QuotedStr(TGlobal.GetInstance.EmpCep);
            DMPedidoVenda.frxPedido.variables['vBairro']      := QuotedStr(TGlobal.GetInstance.EmpBairro);
            DMPedidoVenda.frxPedido.variables['vTelefone']    := QuotedStr(TGlobal.GetInstance.EmpTelefone);

            //Alteração para Thaís Café da Fé
            if UpperCase(Trim(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDANOP_DESCRICAO.AsString)) = 'VENDA' then
              DMPedidoVenda.frxPedido.Variables['vNaturezaOP'] := QuotedStr('PEDIDO DE VENDA')
            else if UpperCase(Trim(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDANOP_DESCRICAO.AsString)) = 'BONIFICAÇÃO' then
              DMPedidoVenda.frxPedido.Variables['vNaturezaOP'] := QuotedStr('BONIFICAÇÃO');

            if (vAjusteForma = 'S') then
               DMPedidoVenda.frxPedido.variables['vImprime']  := QuotedStr('S')
            else
               DMPedidoVenda.frxPedido.variables['vImprime']  := QuotedStr('N');

            if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_COPIAS.AsInteger > 0) then
              DMPedidoVenda.frxPedido.PrintOptions.Copies := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_COPIAS.AsInteger
            else
              DMPedidoVenda.frxPedido.PrintOptions.Copies := 1;

            if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_FOLHA.AsString = 'R') then
              DMPedidoVenda.frxPedido.PrintOptions.PrintMode := pmJoin;

            DMPedidoVenda.frxPedido.PrepareReport();

            if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_MOSTRAR_IMPRESSAO.AsString = 'S') then
              if (pReduzido = 'N') then
                begin
                  DMPedidoVenda.frxPedido.ShowReport()
                end
              else
                begin
                  DMPedidoVenda.frxPedidoReduzido.ShowReport()
                end
            else
              if (pReduzido = 'N') then
                begin
                  DMPedidoVenda.frxPedido.Print()
                end
              else
                begin
                  DMPedidoVenda.frxPedidoReduzido.Print()
                end;
          end
          else
          if (pModelo = '1') then
          begin
            DMPedidoVenda.frxInovaSeg01.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
            DMPedidoVenda.frxInovaSeg01.variables['vEndereco']    := QuotedStr(TGlobal.GetInstance.EmpEndereco + ', ' + TGlobal.GetInstance.EmpNumero);
            DMPedidoVenda.frxInovaSeg01.variables['vCidade']      := QuotedStr(TGlobal.GetInstance.CidNome + ' - ' + TGlobal.GetInstance.EstSigla);
            DMPedidoVenda.frxInovaSeg01.variables['vCep']         := QuotedStr(TGlobal.GetInstance.EmpCep);
            DMPedidoVenda.frxInovaSeg01.variables['vBairro']      := QuotedStr(TGlobal.GetInstance.EmpBairro);
            DMPedidoVenda.frxInovaSeg01.variables['vTelefone']    := QuotedStr(TGlobal.GetInstance.EmpTelefone);

            if (vAjusteForma = 'S') then
               DMPedidoVenda.frxInovaSeg01.variables['vImprime']  := QuotedStr('S')
            else
               DMPedidoVenda.frxInovaSeg01.variables['vImprime']  := QuotedStr('N');

            if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_COPIAS.AsInteger > 0) then
              DMPedidoVenda.frxInovaSeg01.PrintOptions.Copies := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_COPIAS.AsInteger
            else
              DMPedidoVenda.frxInovaSeg01.PrintOptions.Copies := 1;

            if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_FOLHA.AsString = 'R') then
              DMPedidoVenda.frxInovaSeg01.PrintOptions.PrintMode := pmJoin;

            DMPedidoVenda.frxInovaSeg01.PrepareReport();

            if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_MOSTRAR_IMPRESSAO.AsString = 'S') then
              DMPedidoVenda.frxInovaSeg01.ShowReport()
            else
              DMPedidoVenda.frxInovaSeg01.Print();
          end;
          if (pModelo = '2') then
          begin
            DMPedidoVenda.frxInovaSeg02.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
            DMPedidoVenda.frxInovaSeg02.variables['vEndereco']    := QuotedStr(TGlobal.GetInstance.EmpEndereco + ', ' + TGlobal.GetInstance.EmpNumero);
            DMPedidoVenda.frxInovaSeg02.variables['vCidade']      := QuotedStr(TGlobal.GetInstance.CidNome + ' - ' + TGlobal.GetInstance.EstSigla);
            DMPedidoVenda.frxInovaSeg02.variables['vCep']         := QuotedStr(TGlobal.GetInstance.EmpCep);
            DMPedidoVenda.frxInovaSeg02.variables['vBairro']      := QuotedStr(TGlobal.GetInstance.EmpBairro);
            DMPedidoVenda.frxInovaSeg02.variables['vTelefone']    := QuotedStr(TGlobal.GetInstance.EmpTelefone);

            if (vAjusteForma = 'S') then
               DMPedidoVenda.frxInovaSeg02.variables['vImprime']  := QuotedStr('S')
            else
               DMPedidoVenda.frxInovaSeg02.variables['vImprime']  := QuotedStr('N');

            if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_COPIAS.AsInteger > 0) then
              DMPedidoVenda.frxInovaSeg02.PrintOptions.Copies := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_COPIAS.AsInteger
            else
              DMPedidoVenda.frxInovaSeg02.PrintOptions.Copies := 1;

            if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_FOLHA.AsString = 'R') then
              DMPedidoVenda.frxInovaSeg02.PrintOptions.PrintMode := pmJoin;

            DMPedidoVenda.frxInovaSeg02.PrepareReport();

            if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_MOSTRAR_IMPRESSAO.AsString = 'S') then
              DMPedidoVenda.frxInovaSeg02.ShowReport()
            else
              DMPedidoVenda.frxInovaSeg02.Print();
          end;
          if (pModelo = '3') then
          begin
            DMPedidoVenda.frxInovaSeg03.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
            DMPedidoVenda.frxInovaSeg03.variables['vEndereco']    := QuotedStr(TGlobal.GetInstance.EmpEndereco + ', ' + TGlobal.GetInstance.EmpNumero);
            DMPedidoVenda.frxInovaSeg03.variables['vCidade']      := QuotedStr(TGlobal.GetInstance.CidNome + ' - ' + TGlobal.GetInstance.EstSigla);
            DMPedidoVenda.frxInovaSeg03.variables['vCep']         := QuotedStr(TGlobal.GetInstance.EmpCep);
            DMPedidoVenda.frxInovaSeg03.variables['vBairro']      := QuotedStr(TGlobal.GetInstance.EmpBairro);
            DMPedidoVenda.frxInovaSeg03.variables['vTelefone']    := QuotedStr(TGlobal.GetInstance.EmpTelefone);

            if (vAjusteForma = 'S') then
               DMPedidoVenda.frxInovaSeg03.variables['vImprime']  := QuotedStr('S')
            else
               DMPedidoVenda.frxInovaSeg03.variables['vImprime']  := QuotedStr('N');

            if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_COPIAS.AsInteger > 0) then
              DMPedidoVenda.frxInovaSeg03.PrintOptions.Copies := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_COPIAS.AsInteger
            else
              DMPedidoVenda.frxInovaSeg03.PrintOptions.Copies := 1;

            if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_FOLHA.AsString = 'R') then
              DMPedidoVenda.frxInovaSeg03.PrintOptions.PrintMode := pmJoin;

            DMPedidoVenda.frxInovaSeg03.PrepareReport();

            if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_MOSTRAR_IMPRESSAO.AsString = 'S') then
              DMPedidoVenda.frxInovaSeg03.ShowReport()
            else
              DMPedidoVenda.frxInovaSeg03.Print();
          end;
        end;
      end;
    finally
      FreeAndNil(vHint);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure AbrirQueryLocalizacaoGeografica(pIdPedidoVenda, pIdVendedor : integer);
begin
  DMPedidoVenda.fdqryLOCALIZACAO_GEOGRAFICA.Close;
  DMPedidoVenda.fdqryLOCALIZACAO_GEOGRAFICA.ParamByName('loc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLOCALIZACAO_GEOGRAFICA.ParamByName('loc_pedido').AsInteger := pIdPedidoVenda;
  DMPedidoVenda.fdqryLOCALIZACAO_GEOGRAFICA.ParamByName('loc_vendedor').AsInteger := pIdVendedor;
  DMPedidoVenda.fdqryLOCALIZACAO_GEOGRAFICA.Open();
end;

procedure FecharQueryLocalizacaoGeografica;
begin
  DMPedidoVenda.fdqryLOCALIZACAO_GEOGRAFICA.Close;
end;

//Etiquetas
procedure AbrirQueryListaItensEtiquetas(pPedido: integer);
var
  SqlPadrao: String;
begin
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM);
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Clear;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Add(SqlPadrao);
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Add(' where                                                             ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Add('  (                                                                ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Add('     (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)           ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Add('  and                                                              ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Add('     (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_venda) ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Add('  and                                                              ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Add('     (coalesce(tb_pedido_venda.pev_origem, ''NFE'') <> ''NFCE'')   ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Add('  )                                                                ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Add('  order by tb_pedido_venda_item.pevi_sequencia                     ');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.ParamByName('pevi_pedido_venda').AsInteger := pPedido;

  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Open();
end;

procedure FecharQueryListaItensEtiquetas();
begin
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Close;
  if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
    DMPedidoVenda.fdtrnsPedidoVenda.Commit;
end;

procedure AbrirQueryPedidoVendaEtiquetas(pPedido: Integer);
begin
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.Close;
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.ParamByName('pevi_id').AsInteger := pPedido;
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.Open();
end;

procedure FecharQueryPedidoVendaEtiquetas;
begin
  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.Close;
end;

procedure AtualizarQuantidadeItemEtiqueta(pPedido: integer);
var
  Query: TFDQuery;
  vQtde, vValor: Currency;
  registro: TBookmark;
begin
  try
    Query             := TFDQuery.Create(nil);
    Query.Connection  := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.SQL.Clear;
    Query.SQL.Add(' UPDATE tb_pedido_venda_item SET                                                                   ');
    Query.SQL.Add('     tb_pedido_venda_item.pevi_quantidade_etiqueta = tb_pedido_venda_item.pevi_quantidade          ');
    Query.SQL.Add(' where                                                                                             ');
    Query.SQL.Add('  (                                                                                                ');
    Query.SQL.Add('      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)                                          ');
    Query.SQL.Add('   and                                                                                             ');
    Query.SQL.Add('      (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_venda)                                ');
    Query.SQL.Add('   )                                                                                               ');
    Query.ParamByName('pevi_empresa').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevi_pedido_venda').AsInteger := pPedido;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarQuantidadeItemEtiquetaCX(pPedido: integer);
var
  Query, QueryUpDate: TFDQuery;
  vQtde, vValor: Currency;
  registro: TBookmark;
begin
  try
    Query             := TFDQuery.Create(nil);
    Query.Connection  := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.SQL.Clear;
    Query.SQL.Add(' Select                             ');
    Query.SQL.Add('     tb_pedido_venda_item.pevi_produto,                 ');
    Query.SQL.Add('     tb_pedido_venda_item.pevi_pedido_venda,            ');
    Query.SQL.Add('     tb_pedido_venda_item.pevi_quantidade,              ');
    Query.SQL.Add('     tb_produto.prd_qtde_caixa,                         ');
    Query.SQL.Add('     case when tb_produto.prd_qtde_caixa > 0 then round(coalesce(tb_pedido_venda_item.pevi_quantidade,0) / coalesce(tb_produto.prd_qtde_caixa,0) + 0.5) ');
    Query.SQL.Add('                                             else 0     ');
    Query.SQL.Add('     end as pevi_etiqueta_cx                            ');
    Query.SQL.Add(' from tb_pedido_venda_item                              ');
    Query.SQL.Add('    left outer join tb_produto on (tb_pedido_venda_item.pevi_empresa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id) ');
    Query.SQL.Add(' where                                                  ');
    Query.SQL.Add('  (                                                     ');
    Query.SQL.Add('      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)  ');
    Query.SQL.Add('   and                                                  ');
    Query.SQL.Add('      (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_venda) ');
    Query.SQL.Add('   )                                                    ');
    Query.ParamByName('pevi_empresa').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevi_pedido_venda').AsInteger := pPedido;
    Query.Open;
    if Query.RecordCount > 0 then
    begin
      QueryUpDate             := TFDQuery.Create(nil);
      QueryUpDate.Connection  := DMBase.fdconBase;
      QueryUpDate.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
      while not(Query.Eof) do
      begin
        QueryUpDate.SQL.Clear;
        QueryUpDate.SQL.Add(' UPDATE tb_pedido_venda_item SET                                                                   ');
        QueryUpDate.SQL.Add('     tb_pedido_venda_item.pevi_quantidade_etiqueta_cx = :pevi_qtde_etiqueta_cx                     ');
        QueryUpDate.SQL.Add(' where                                                                                             ');
        QueryUpDate.SQL.Add('  (                                                                                                ');
        QueryUpDate.SQL.Add('      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)                                          ');
        QueryUpDate.SQL.Add('   and                                                                                             ');
        QueryUpDate.SQL.Add('      (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_venda)                                ');
        QueryUpDate.SQL.Add('   and                                                                                             ');
        QueryUpDate.SQL.Add('      (tb_pedido_venda_item.pevi_produto = :pevi_produto)                                          ');
        QueryUpDate.SQL.Add('   )                                                                                               ');
        QueryUpDate.ParamByName('pevi_empresa').AsInteger    := TGlobal.GetInstance.EmpId;
        QueryUpDate.ParamByName('pevi_pedido_venda').AsInteger := pPedido;
        QueryUpDate.ParamByName('pevi_produto').AsInteger := Query.FieldByName('pevi_produto').AsInteger;
        QueryUpDate.ParamByName('pevi_qtde_etiqueta_cx').AsInteger := Query.FieldByName('pevi_etiqueta_cx').AsInteger;
        QueryUpDate.ExecSQL;
        QueryUpDate.Close;
        Query.Next;
      end;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

//Selecionar Pedidos
procedure AbrirQuerySelecionarPedidos(pDataInicial, pDataFinal: TDate);
begin
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.Close;
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Clear;
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add(' select                                                     ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_empresa,                           ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_id,                                ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_carga,                             ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_selecionado,                       ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_carga_ordem,                       ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_dt_emissao,                        ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_dt_entrega,                        ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_cliente,                           ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_ajuste,                            ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_cliente.cli_rsocial_nome,                           ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_estado.est_sigla,                                   ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_cidade.cid_nome,                                    ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_valor_total,                       ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_peso_bruto,                        ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_peso_liquido,                      ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_metragem_cubica,                   ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_volume,                            ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_cliente.cli_endereco,                               ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_cliente.cli_numero,                                 ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_cliente.cli_bairro,                                 ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_cliente.cli_complemento,                            ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_cliente.cli_regiao,                                 ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_vendedor,                          ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_vendedor.vdr_fantasia_apelido,                      ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_forma_pagto.fpg_descricao,                          ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_pedido_venda.pev_forma_pagamento,                   ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_natureza_operacao.nop_descricao,                    ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     tb_regiao.reg_descricao,                               ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('     (select first 1                                        ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('         coalesce(tb_pedido_venda_item.pevi_produto, 0)     ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('      from tb_pedido_venda_item                             ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('      left outer join tb_produto on (tb_pedido_venda_item.pevi_empresa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id) ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('      where                                                                                                                                                  ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('      (                                                                                                                                                      ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('        (tb_pedido_venda_item.pevi_empresa = tb_pedido_venda.pev_empresa)                                                                                    ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('       and                                                                                                                                                   ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('        (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda.pev_id)                                                                                    ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('       and                                                                                                                                                   ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('        ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_pedido_venda_item.pevi_empresa, tb_pedido_venda_item.pevi_produto, current_date)) < tb_pedido_venda_item.pevi_qtde_estoque ) ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('      ) order by tb_pedido_venda_item.pevi_sequencia) as produto_negativo                                                                                          ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add(' from tb_pedido_venda                                                                                                                                              ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('    left outer join tb_cliente on (tb_pedido_venda.pev_empresa = tb_cliente.cli_empresa) and (tb_pedido_venda.pev_cliente = tb_cliente.cli_id)                     ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('    left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id)                                                                                        ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('    left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id)                                                                                         ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('    left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regiao.reg_id)                                                                                        ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('    left outer join tb_vendedor on (tb_pedido_venda.pev_empresa = tb_vendedor.vdr_empresa) and (tb_pedido_venda.pev_vendedor = tb_vendedor.vdr_id)                 ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('    left outer join tb_forma_pagto on (tb_pedido_venda.pev_empresa = tb_forma_pagto.fpg_empresa) and (tb_pedido_venda.pev_forma_pagamento = tb_forma_pagto.fpg_id) ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('    left outer join tb_natureza_operacao on (tb_pedido_venda.pev_empresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_venda.pev_natureza_operacao = tb_natureza_operacao.nop_id) ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('where (tb_pedido_venda.pev_empresa = :pev_empresa)');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('  and                                         ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('  (                                           ');
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('    (tb_pedido_venda.pev_status = ''A'')      ');

  if (pDataFinal > 0)then
    DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add(' and (tb_pedido_venda.pev_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and '+ TGlobal.GetInstance.DataSQL(pDataFinal) + ' ) ');

  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.SQL.Add('  ) order by tb_pedido_venda.pev_id               ');

  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.Open();

end;

procedure FecharQuerySelecionarPedidos();
begin
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.close;
end;

procedure AlterarSelecaoPedidos(pValor: string);
var
  registro: TBookmark;
begin
  if not(DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.Active) then
    Exit;
  registro := DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.GetBookmark;
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.DisableControls;
  try
    DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.First;
    while not(DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.Eof) do
    begin
      if (DMPedidoVenda.fdqrySELECIONAR_PEDIDOSPEV_SELECIONADO.AsString <> pValor) then
      begin
        DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.Edit;
        DMPedidoVenda.fdqrySELECIONAR_PEDIDOSPEV_SELECIONADO.AsString := pValor;
        DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.Post;
      end;
      DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.Next;
    end;
  finally
    if (registro <> nil) and (DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.RecordCount > 0) then
    begin
      DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.GotoBookmark(registro);
      DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.FreeBookmark(registro);
    end;
    DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.Refresh;
    DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.EnableControls;
  end;
end;

procedure AbrirQuerySelecionarItensPedidos(pDataInicial, pDataFinal: TDate);
begin
  DMPedidoVenda.fdqrySEL_PEDIDO_VENDA_ITEM.Close;
  vSqlPadraoBol := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoVenda.fdqrySEL_PEDIDO_VENDA_ITEM);
  DMPedidoVenda.fdqrySEL_PEDIDO_VENDA_ITEM.SQL.Clear;
  DMPedidoVenda.fdqrySEL_PEDIDO_VENDA_ITEM.SQL.Add(vSqlPadraoBol);
  DMPedidoVenda.fdqrySEL_PEDIDO_VENDA_ITEM.SQL.Add('where (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)');
  DMPedidoVenda.fdqrySEL_PEDIDO_VENDA_ITEM.SQL.Add('  and                                         ');
  DMPedidoVenda.fdqrySEL_PEDIDO_VENDA_ITEM.SQL.Add('  (                                           ');
  DMPedidoVenda.fdqrySEL_PEDIDO_VENDA_ITEM.SQL.Add('    (tb_pedido_venda.pev_status = ''A'')      ');

  if (pDataFinal > 0)then
    DMPedidoVenda.fdqrySEL_PEDIDO_VENDA_ITEM.SQL.Add(' and (tb_pedido_venda.pev_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and '+ TGlobal.GetInstance.DataSQL(pDataFinal) + ' ) ');

  DMPedidoVenda.fdqrySEL_PEDIDO_VENDA_ITEM.SQL.Add('  ) order by tb_pedido_venda_item.pevi_pedido_venda, tb_pedido_venda_item.pevi_sequencia ');
  DMPedidoVenda.fdqrySEL_PEDIDO_VENDA_ITEM.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqrySEL_PEDIDO_VENDA_ITEM.Open();
end;

procedure FecharQuerySelecionarItensPedidos();
begin
  DMPedidoVenda.fdqrySEL_PEDIDO_VENDA_ITEM.close;
end;

procedure AbrirQueryPedidosSelecionados(pOrdem: integer);
var
  vSqlPadrao: string;
begin
  DMPedidoVenda.fdqryREL_PED_PRODUCAO.Close;
  vSqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoVenda.fdqryREL_PED_PRODUCAO);
  DMPedidoVenda.fdqryREL_PED_PRODUCAO.SQL.Clear;
  DMPedidoVenda.fdqryREL_PED_PRODUCAO.SQL.Add(vSqlPadrao);
  DMPedidoVenda.fdqryREL_PED_PRODUCAO.SQL.Add(' where                                                                  ');
  DMPedidoVenda.fdqryREL_PED_PRODUCAO.SQL.Add('    (                                                                   ');
  DMPedidoVenda.fdqryREL_PED_PRODUCAO.SQL.Add('       (tb_pedido_venda_item_grade.pevg_empresa = :pevi_empresa)        ');
  DMPedidoVenda.fdqryREL_PED_PRODUCAO.SQL.Add('    and                                                                 ');
  DMPedidoVenda.fdqryREL_PED_PRODUCAO.SQL.Add('       (tb_pedido_venda.pev_selecionado = ''S'')                        ');
  DMPedidoVenda.fdqryREL_PED_PRODUCAO.SQL.Add('    )                                                                   ');
  DMPedidoVenda.fdqryREL_PED_PRODUCAO.SQL.Add(' group by tb_pedido_venda_item.pevi_produto,                            ');
  DMPedidoVenda.fdqryREL_PED_PRODUCAO.SQL.Add('          tb_produto.prd_descricao,                                     ');
  DMPedidoVenda.fdqryREL_PED_PRODUCAO.SQL.Add('          tb_pedido_venda_item_grade.pevg_grade,                        ');
  DMPedidoVenda.fdqryREL_PED_PRODUCAO.SQL.Add('          tb_grade.gra_descricao                                        ');

  if (pOrdem = 0) then
    DMPedidoVenda.fdqryREL_PED_PRODUCAO.SQL.Add(' order by tb_produto.prd_descricao                                    ')
  else
    DMPedidoVenda.fdqryREL_PED_PRODUCAO.SQL.Add(' order by tb_pedido_venda_item.pevi_produto                           ');

  DMPedidoVenda.fdqryREL_PED_PRODUCAO.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryREL_PED_PRODUCAO.Open();
end;

procedure DesmarcarTodasImpressoes(pTransacao: TFDTransaction; pEmpresa: integer = 0);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_PEDIDO_VENDA                    ');
    Query.SQL.Add(' set PEV_SEL_IMPRESSAO = ''N''               ');
    Query.SQL.Add(' where (PEV_EMPRESA = :PEV_EMPRESA) and   ');
    Query.SQL.Add('       ((PEV_SEL_IMPRESSAO = ''S'') or (PEV_SEL_IMPRESSAO IS NULL)) ');

    if (pEmpresa = 0) then
      Query.ParamByName('PEV_EMPRESA').AsInteger  := TGlobal.GetInstance.EmpId
    else
      Query.ParamByName('PEV_EMPRESA').AsInteger  := pEmpresa;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure DesmarcarTodosPedidosSelecionados(pTransacao: TFDTransaction; pEmpresa: integer = 0);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_PEDIDO_VENDA                    ');
    Query.SQL.Add(' set PEV_SELECIONADO = ''N''               ');
    Query.SQL.Add(' where (PEV_EMPRESA = :PEV_EMPRESA) and   ');
    Query.SQL.Add('       ((PEV_SELECIONADO = ''S'') or (PEV_SELECIONADO IS NULL)) ');

    if (pEmpresa = 0) then
      Query.ParamByName('PEV_EMPRESA').AsInteger  := TGlobal.GetInstance.EmpId
    else
      Query.ParamByName('PEV_EMPRESA').AsInteger  := pEmpresa;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure RecalcularComissao(pComissao: Currency);
var
  vAberturaItem: TParametro;
begin
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.DisableControls;
  try
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.First;
    while not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Eof) do
    begin
      vAberturaItem.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
      vAberturaItem.pInteger02 := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger;
      UClassPedidoVenda.IniciarCadastroItem('A', vAberturaItem);
      try
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_COMISSAO.AsCurrency := pComissao;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_COMISSAO.AsCurrency := ((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency * pComissao) / 100);
      finally
        UClassPedidoVenda.FinalizarCadastroItem('CON', 'A', 'P');
      end;
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Next;
    end;
  finally
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.EnableControls;
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
    UClassPedidoVenda.CalcularValorPedidoVenda('A');
  end;
end;

//Configuracao
procedure AbrirQueryListaNFCe();
begin
  DMPedidoVenda.fdqryLISTA_NFCE.Close;
  DMPedidoVenda.fdqryLISTA_NFCE.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_NFCE.Open();
end;

procedure FecharQueryListaNFCe();
begin
  DMPedidoVenda.fdqryLISTA_NFCE.Close;
  if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
    DMPedidoVenda.fdtrnsPedidoVenda.Commit;
end;

procedure AbrirQueryConfNFCe(pAbertura: TParametro);
begin
  DMPedidoVenda.fdqryTB_NFCE_CONF.Close;
  DMPedidoVenda.fdqryTB_NFCE_CONF.ParamByName('nfcec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryTB_NFCE_CONF.ParamByName('nfcec_id').AsInteger := pAbertura.pInteger01;
  DMPedidoVenda.fdqryTB_NFCE_CONF.Open;
end;

procedure GerandoNFCe();
begin
  try
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_SAIDA.AsDateTime < Date) then
      raise Exception.Create('Data de saída não pode ser menor que a data atual');

    try
      if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.State in [dsEdit]) then
      begin
        DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Post;
      end;
      // Excluir financeiro se houver algum gerado
      UClassPedidoVenda.ExcluiFinanceiro('E');
      UClassPedidoVenda.AtualizarQueryListaRecebimentos(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger);

      // Calcular
      // Se o pedido veio do Tablet não calcula desconto pois desconto já vem calculado
      UClassPedidoVenda.CalcularValorNotaFiscal(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger,
                                                DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_AJUSTE.AsCurrency,
                                                DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ACRESC_DESC_NF.AsString);
    finally
      FreeAndNil(vHint);
    end;

    UClassPedidoVenda.ExcluirNotaFiscal(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.AsInteger);
    UClassPedidoVenda.GerarNotaFiscal;

    DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_TOTAL_RECEBER.AsCurrency :=  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency
                                                                    + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_IMPOSTO.AsCurrency;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure CarregarConfigNFCe();
var
  vArquivoINI: TIniFile;
  vCaminhoINI: string;
  vECF: Integer;
  vAberturaNFCe: TParametro;
begin
  vCaminhoINI := ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj + '\ConfiguraNFCe.Ini';

  if not FileExists(vCaminhoINI) then
    Exit;

  vArquivoINI := TIniFile.Create(vCaminhoINI);

  try
    vAberturaNFCe.pInteger01 := vArquivoINI.ReadInteger ('NFCE', 'NFCE', vECF);;

    UClassPedidoVenda.AbrirQueryConfNFCe(vAberturaNFCe);

    if not(DMPedidoVenda.fdqryTB_NFCE_CONFNFCEC_ID.AsInteger > 0) then
    begin
      DMPedidoVenda.fdqryTB_NFCE_CONF.Close;
      Exit;
    end;

    //UClassOrcamento.CarregarConfiguracaoBalanca();
  finally
    FreeAndNil(vArquivoINI);
  end;
end;

function RetornarNumeroNotaFiscal(pPedido: integer): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add('select tb_pedido_venda.pev_nota_fiscal                 ');
    Query.SQL.Add('from tb_pedido_venda                                   ');
    Query.SQL.Add('where                                                  ');
    Query.SQL.Add('       (tb_pedido_venda.pev_empresa = :pev_empresa)    ');
    Query.SQL.Add('   and (tb_pedido_venda.pev_id = :pev_id)              ');
    Query.ParamByName('pev_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pev_id').AsInteger := pPedido;
    Query.Open;

    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('pev_nota_fiscal').AsInteger
    else
      Result := 0;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function VerificaSeExisteNotaFiscal(pNF: integer): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' select tb_nota_fiscal.nf_id                       ');
    Query.SQL.Add(' from tb_nota_fiscal                               ');
    Query.SQL.Add(' where                                             ');
    Query.SQL.Add('     (tb_nota_fiscal.nf_empresa = :nf_empresa)     ');
    Query.SQL.Add('   and                                             ');
    Query.SQL.Add('     (tb_nota_fiscal.nf_id = :nf_id)               ');
    Query.ParamByName('nf_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nf_id').AsInteger := pNF;
    Query.Open;

    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('nf_id').AsInteger
    else
      Result := 0;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;
function RetornarValorDesconto(pPedido: integer; pTipo: string): Currency;
var
  Query: TFDQuery;
begin
  Result := 0;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' select                                                                                 ');
    Query.SQL.Add('     Sum(tb_pedido_venda_item.pevi_valor_desconto) as pevi_valor_desconto,              ');
    Query.SQL.Add('     Sum(tb_pedido_venda_item.pevi_valor_acrescimo) as pevi_valor_acrescimo,            ');
    Query.SQL.Add('     Sum(tb_pedido_venda_item.pevi_desc_rateado) as pevi_desc_rateado,                  ');
    Query.SQL.Add('     Sum(tb_pedido_venda_item.pevi_acresc_rateado) as pevi_acresc_rateado               ');
    Query.SQL.Add(' from tb_pedido_venda_item                                                              ');
    Query.SQL.Add(' where                                                                                  ');
    Query.SQL.Add('    (                                                                                   ');
    Query.SQL.Add('       (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)                              ');
    Query.SQL.Add('     and                                                                                ');
    Query.SQL.Add('       (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_venda)                    ');
    Query.SQL.Add('    )                                                                                   ');
    Query.ParamByName('pevi_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevi_pedido_venda').AsInteger := pPedido;
    Query.Open;

    if (pTipo = 'D') then //Desconto item
      Result := Query.FieldByName('pevi_valor_desconto').AsCurrency
    else
    if (pTipo = 'A') then //Acrescimo item
      Result := Query.FieldByName('pevi_valor_acrescimo').AsCurrency
    else
    if (pTipo = 'DR') then //Desconto Rateado
      Result := Query.FieldByName('pevi_desc_rateado').AsCurrency
    else
    if (pTipo = 'AR') then //Acrescimo Rateado
      Result := Query.FieldByName('pevi_acresc_rateado').AsCurrency;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;


procedure CarregarConfiguracaoIni();
var
  ArquivoINI : TIniFile;
begin
  vPedidoConf := TPedidoVendaConfigLocal.Create;
  ArquivoINI := TIniFile.Create(ExtractFilePath(Application.ExeName) + 'Conf.INI');
  try
    vPedidoConf.ConfTodosPedidos := ArquivoINI.ReadString('PEDIDO VENDA', 'MostrarTodos', 'N');
    vPedidoConf.ConfFiltrarUsuario := ArquivoINI.ReadString('PEDIDO VENDA', 'FiltrarPorUsuario', 'N');
    vPedidoConf.ConfVendedor := 0;
  finally
    ArquivoINI.Free;
  end;
end;

procedure AbrirQueryListaIntermediador;
begin
  DMPedidoVenda.fdqryLISTA_INTERMEDIADOR.Close;
  //DMNotaFiscalEmitida.fdqryLISTA_INTERMEDIADOR.ParamByName('int_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_INTERMEDIADOR.Open();
end;

procedure AbrirQueryListaFormaPgtoLiberada();
begin
  DMPedidoVenda.fdqryLISTA_PGTO_LIB.Close;
  DMPedidoVenda.fdqryLISTA_PGTO_LIB.ParamByName('pvpl_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_PGTO_LIB.Open();
end;

function VerificaSeExisteFormaPgtoLiberada(pCodigo: Integer): Boolean;
var
  Query: TFDQuery;
  existe: Boolean;
begin

  Query := TFDQuery.Create(nil);
  existe := False;
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select tb_pedido_venda_pg_lib.pvpl_forma_pgto                    ');
    Query.SQL.Add(' from tb_pedido_venda_pg_lib                                      ');
    Query.SQL.Add(' where                                                            ');
    Query.SQL.Add('     (tb_pedido_venda_pg_lib.pvpl_empresa = :pvpl_empresa)        ');
    Query.SQL.Add('   and                                                            ');
    Query.SQL.Add('     (tb_pedido_venda_pg_lib.pvpl_forma_pgto = :pvpl_forma_pgto)  ');
    Query.ParamByName('pvpl_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pvpl_forma_pgto').AsInteger := pCodigo;
    Query.Open;
    if (Query.RecordCount > 0) then
      existe := True;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := existe;
end;

procedure InserirTabelaFormaPgtoLiberada(pCodigo: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_PEDIDO_VENDA_PG_LIB (PVPL_EMPRESA,     ');
    Query.SQL.Add('                                     PVPL_FORMA_PGTO)  ');
    Query.SQL.Add('                             values (:PVPL_EMPRESA,    ');
    Query.SQL.Add('                                     :PVPL_FORMA_PGTO) ');
    Query.ParamByName('PVPL_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('PVPL_FORMA_PGTO').AsInteger := pCodigo;
    Query.ExecSQL();
    if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
      DMPedidoVenda.fdtrnsPedidoVenda.Commit;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ArredondarValorNotaFiscal(pValorDif: Currency = 0);
var
  Query, QueryCalcular: TFDQuery;
  vAdDif: Currency;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select first 1                                                     ');
    Query.SQL.Add('     tb_pedido_venda_item.pevi_sequencia,                           ');
    Query.SQL.Add('     tb_pedido_venda_item.pevi_quantidade                           ');
    Query.SQL.Add(' from tb_pedido_venda_item                                          ');
    Query.SQL.Add(' where                                                              ');
    Query.SQL.Add('     (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)            ');
    Query.SQL.Add('   and                                                              ');
    Query.SQL.Add('     (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_venda)  ');
    Query.SQL.Add(' order by tb_pedido_venda_item.pevi_valor_total desc                ');
    Query.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pevi_pedido_venda').AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      if (pValorDif > 0) then
      begin
        vAdDif := pValorDif;

        // Calcular Itens
        QueryCalcular := TFDQuery.Create(nil);
        try
          QueryCalcular.Connection := DMBase.fdconBase;
          QueryCalcular.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
          // Exclui todos os itens
          QueryCalcular.Close;
          QueryCalcular.SQL.Clear;
          QueryCalcular.SQL.Add('  update tb_pedido_venda_item set                                                                        ');
          QueryCalcular.SQL.Add('  tb_pedido_venda_item.pevi_valor_total_nf = cast(tb_pedido_venda_item.pevi_valor_total +                ');
          QueryCalcular.SQL.Add('                                                         cast(:vAdDif as numeric(15,2)) as numeric(15,2))');
          QueryCalcular.SQL.Add('  where (tb_pedido_venda_item.pevi_empresa = :pevi_empresa) and                                          ');
          QueryCalcular.SQL.Add('        (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_venda) and                                ');
          QueryCalcular.SQL.Add('        (tb_pedido_venda_item.pevi_sequencia = :pevi_sequencia)                                          ');

          QueryCalcular.ParamByName('vAdDif').AsCurrency           := vAdDif;
          QueryCalcular.ParamByName('pevi_empresa').AsInteger      := TGlobal.GetInstance.EmpId;
          QueryCalcular.ParamByName('pevi_pedido_venda').AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
          QueryCalcular.ParamByName('pevi_sequencia').AsInteger := Query.FieldByName('pevi_sequencia').AsInteger;
          QueryCalcular.ExecSQL;
          QueryCalcular.Close;
        finally
          FreeAndNil(QueryCalcular);
        end;

      end
      else
      begin
        vAdDif := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency -
                                                  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_NOTA.AsCurrency), 2);

        // Calcular Itens
        QueryCalcular := TFDQuery.Create(nil);
        try
          QueryCalcular.Connection := DMBase.fdconBase;
          QueryCalcular.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
          // Exclui todos os itens
          QueryCalcular.Close;
          QueryCalcular.SQL.Clear;
          QueryCalcular.SQL.Add('  update tb_pedido_venda_item set                                                                        ');
          QueryCalcular.SQL.Add('  tb_pedido_venda_item.pevi_valor_unitario_nf = cast(((tb_pedido_venda_item.pevi_valor_total +           ');
          QueryCalcular.SQL.Add('                                                      cast(:vAdDif as numeric(15,4))) /                  ');
          QueryCalcular.SQL.Add('                                                      tb_pedido_venda_item.pevi_quantidade) as numeric(15,4)),      ');

          QueryCalcular.SQL.Add('  tb_pedido_venda_item.pevi_valor_total_nf = cast(cast(((tb_pedido_venda_item.pevi_valor_total +         ');
          QueryCalcular.SQL.Add('                                                         cast(:vAdDif as numeric(15,4))) /               ');
          QueryCalcular.SQL.Add('                                                         tb_pedido_venda_item.pevi_quantidade) as numeric(15,4)) *  ');
          QueryCalcular.SQL.Add('                                                         tb_pedido_venda_item.pevi_quantidade as numeric(15,2))     ');
          QueryCalcular.SQL.Add('  where (tb_pedido_venda_item.pevi_empresa = :pevi_empresa) and                                          ');
          QueryCalcular.SQL.Add('        (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_venda) and                                ');
          QueryCalcular.SQL.Add('        (tb_pedido_venda_item.pevi_sequencia = :pevi_sequencia)                                          ');

          QueryCalcular.ParamByName('vAdDif').AsCurrency           := vAdDif;
          QueryCalcular.ParamByName('pevi_empresa').AsInteger      := TGlobal.GetInstance.EmpId;
          QueryCalcular.ParamByName('pevi_pedido_venda').AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
          QueryCalcular.ParamByName('pevi_sequencia').AsInteger := Query.FieldByName('pevi_sequencia').AsInteger;
          QueryCalcular.ExecSQL;
          QueryCalcular.Close;
        finally
          FreeAndNil(QueryCalcular);
        end;
      end;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;

  if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
    DMPedidoVenda.fdtrnsPedidoVenda.Commit;
end;

function RetornarStatusPedido(pPedido: integer): string;
var
  Query: TFDQuery;
begin
  Result := 'A';
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' select                                                                                 ');
    Query.SQL.Add('     tb_pedido_venda.pev_status                                                         ');
    Query.SQL.Add(' from tb_pedido_venda                                                                   ');
    Query.SQL.Add(' where                                                                                  ');
    Query.SQL.Add('    (                                                                                   ');
    Query.SQL.Add('       (tb_pedido_venda.pev_empresa = :pev_empresa)                                     ');
    Query.SQL.Add('     and                                                                                ');
    Query.SQL.Add('       (tb_pedido_venda.pev_id = :pev_id)                                               ');
    Query.SQL.Add('    )                                                                                   ');
    Query.ParamByName('pev_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pev_id').AsInteger := pPedido;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('pev_status').AsString;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure RecalcularFreteNFe(pNota: integer);
var
  Qry: TFDQuery;
begin
  Qry := TFDQuery.Create(nil);
  try
    Qry.Connection := DMBase.fdconBase;
    Qry.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    Qry.Close;
    Qry.SQL.Clear;
    Qry.SQL.Add(' update tb_nota_fiscal_item                                                                                                                        ');
    Qry.SQL.Add(' set                                                                                                                                               ');
    Qry.SQL.Add('     tb_nota_fiscal_item.nfi_valor_sub_total = (tb_nota_fiscal_item.nfi_valor_sub_total - coalesce(tb_nota_fiscal_item.nfi_valor_frete_rat, 0)),   ');
    Qry.SQL.Add('     tb_nota_fiscal_item.nfi_valor_unitario = cast(((tb_nota_fiscal_item.nfi_valor_sub_total -                                                     ');
    Qry.SQL.Add('                                                     coalesce(tb_nota_fiscal_item.nfi_valor_frete_rat, 0)) /                                       ');
    Qry.SQL.Add('                                                     tb_nota_fiscal_item.nfi_quantidade) as Numeric(15,4)),                                        ');
    Qry.SQL.Add('     tb_nota_fiscal_item.nfi_valor_frete = coalesce(tb_nota_fiscal_item.nfi_valor_frete_rat, 0)                                                    ');
    Qry.SQL.Add(' where (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa) and                                                                                        ');
    Qry.SQL.Add('       (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)                                                                                    ');
    Qry.ParamByName('nfi_empresa').AsInteger      := TGlobal.GetInstance.EmpId;
    Qry.ParamByName('nfi_nota_fiscal').AsInteger := pNota;
    Qry.ExecSQL;
    Qry.Close;
  finally
    FreeAndNil(Qry);
  end;
end;

procedure AbrirQueryListaSeparador;
begin
  DMPedidoVenda.fdqryLISTA_SEPARADOR.Close;
    DMPedidoVenda.fdqryLISTA_SEPARADOR.ParamByName('col_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_SEPARADOR.Open();
end;

function VerificaPedidoFatCarga(pCodigo: Integer): Boolean;
var
  Query: TFDQuery;
  existe: Boolean;
begin
  Query := TFDQuery.Create(nil);
  existe := False;
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select count(*) as qtde                             ');
    Query.SQL.Add(' from tb_recebimento                                 ');
    Query.SQL.Add(' where                                               ');
    Query.SQL.Add('     (tb_recebimento.rec_empresa = :rec_empresa)     ');
    Query.SQL.Add('   and                                               ');
    Query.SQL.Add('     (tb_recebimento.rec_id_origem = :rec_id_origem)  ');
    Query.SQL.Add('   and                                               ');
    Query.SQL.Add('     (tb_recebimento.rec_origem = ''VENDA'')         ');
    Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rec_id_origem').AsInteger := pCodigo;
    Query.Open;
    if (Query.RecordCount > 0) then
      existe := True;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := existe;
end;

procedure RetornarProdutosConsignado(pVendedor, pNatureza: Integer; pDataInicial, pDataFinal: TDate);
begin
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.Close;
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Clear;
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('select a.produto,                                                                       ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('     a.referencia,                                                                      ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('     a.codigo,                                                                          ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('     a.tipo_produto,                                                                    ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('     a.descricao,                                                                       ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('     a.unidade,                                                                         ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('     a.unitario,                                                                        ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('     sum(a.qtde_consig) as qtde_consig,                                                 ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('     sum(a.valor_consig) as valor_consig,                                               ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('     sum(a.qtde_dev) as qtde_dev,                                                       ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('     sum(a.valor_dev) as valor_dev,                                                     ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('     sum(a.qtde_total) as qtde_total,                                                   ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('     sum(a.valor_total) as valor_total                                                  ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add(' from(                                                                                  ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('   select                                                                               ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('       tb_pedido_venda_item.pevi_produto as produto,                                    ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('       tb_pedido_venda_item.pevi_tipo_produto as tipo_produto,                          ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('       tb_produto.prd_referencia as referencia,                                         ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('       tb_produto.prd_id as codigo,                                                     ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('       (tb_produto.prd_descricao) as descricao,                                         ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('       tb_pedido_venda_item.pevi_un_venda as unidade,                                   ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('       tb_pedido_venda_item.pevi_valor_unitario as unitario,                            ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('       tb_pedido_venda_item.pevi_quantidade as qtde_consig,                             ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('       tb_pedido_venda_item.pevi_valor_total as valor_consig,                           ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('       0 as qtde_dev,                                                                   ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('       0 as valor_dev,                                                                  ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('       tb_pedido_venda_item.pevi_quantidade as qtde_total,                              ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('       tb_pedido_venda_item.pevi_valor_total as valor_total                             ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('   from tb_pedido_venda_item                                                            ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('      left outer join tb_produto on (tb_pedido_venda_item.pevi_empresa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id)                      ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('      left outer join tb_pedido_venda on (tb_pedido_venda.pev_empresa = tb_pedido_venda_item.pevi_empresa) and (tb_pedido_venda.pev_id = tb_pedido_venda_item.pevi_pedido_venda)  ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('   where                                                                                ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('         (tb_pedido_venda_item.pevi_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') ');

  if (pVendedor > 0) then
    DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add(' and (tb_pedido_venda.pev_vendedor = ' + IntToStr(pVendedor) + ') ');

  if (pNatureza > 0) then
    DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add(' and (tb_pedido_venda.pev_natureza_operacao = ' + IntToStr(pNatureza) + ') ');

  if (pDataFinal >= pDataInicial) and (pDataFinal > 0) then
    DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add(' and (tb_pedido_venda.pev_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and '+ TGlobal.GetInstance.DataSQL(pDataFinal) + ' ) ');

  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('                                                                                        ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('   union all                                                                            ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('   select                                                                               ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('       tb_devolucao_item.devi_produto as produto,                                       ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('       tb_devolucao_item.devi_tipo_produto as tipo_produto,                             ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('       tb_produto.prd_referencia as referencia,                                         ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('       tb_produto.prd_id as codigo,                                                     ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('       (tb_produto.prd_descricao) as descricao,                                         ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('       tb_devolucao_item.devi_un_venda as unidade,                                      ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('       tb_devolucao_item.devi_valor_unitario as unitario,                               ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('       0 as qtde_consig,                                                                ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('       0 as valor_consig,                                                               ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('       (tb_devolucao_item.devi_quantidade) as qtde_dev,                                 ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('       (tb_devolucao_item.devi_valor_total) as valor_dev,                               ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('       cast((tb_devolucao_item.devi_quantidade * -1) as numeric(15, 6)) as qtde_total,  ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('       cast((tb_devolucao_item.devi_valor_total * - 1) as numeric(15, 4)) as valor_total ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('   from tb_devolucao_item                                                                ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('      left outer join tb_produto on (tb_devolucao_item.devi_empresa = tb_produto.prd_empresa) and (tb_devolucao_item.devi_produto = tb_produto.prd_id)           ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('      left outer join tb_devolucao on (tb_devolucao.dev_empresa = tb_devolucao_item.devi_empresa) and (tb_devolucao.dev_id = tb_devolucao_item.devi_devolucao)   ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('   where                                                                                ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('         (tb_devolucao_item.devi_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') ');

  if (pDataFinal >= pDataInicial) and (pDataFinal > 0) then
  begin
    DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('       and                                                                              ');
    DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('         (tb_devolucao.dev_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and '+ TGlobal.GetInstance.DataSQL(pDataFinal) + ' ) ');
  end;

  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add(' )a                                                                                     ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('                                                                                        ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('                                                                                        ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('  group by 1,2,3,4,5,6,7                                                                ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('                                                                                        ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.SQL.Add('  order by a.descricao                                                                  ');
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.Open();
end;

end.

