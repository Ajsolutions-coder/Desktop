unit UClassPedidoVenda;

interface

uses UClassGlobal, UDMPedidoVenda, System.SysUtils, FireDAC.Comp.Client, UDMBase, DB, UClassAuditoria, Vcl.Controls,
     UClassCliente, UClassRecebimento, UClassBoleto, System.Variants,
     Vcl.Dialogs, System.Math, System.IniFiles, Vcl.Forms, ACBrDFeUtil,
     frxClass, system.DateUtils;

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

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure AbrirQuery(pAbertura: TParametro);
  procedure FiltrarQueryPedidoVenda(pStatus,
                                    pTipoData,
                                    pPedidoCliente,
                                    pPedidoVendedor,
                                    pCodigoPedido,
                                    pCliente,
                                    pVendedor,
                                    pNatOp,
                                    pFormaPagto,
                                    pTipoFrete,
                                    pTransportador,
                                    pProduto,
                                    pNomePaciente: string;
                                    pDataInicial,
                                    pDataFinal: TDate);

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
  procedure AbrirQueryImpressao(pPedido: integer);
  procedure FecharQueryImpressao;
  procedure AbrirQueryImpressaoItens(pPedido: integer);

  procedure CalcularDescontoPedido(pTipo: string; pValor: Currency);
  procedure CalcularAcrescimoPedido(pTipo: string; pValor: Currency);
  procedure RatearDescontoPedidoItem(pPedido: Integer; pValor: Currency);
  procedure RatearAcrescimoPedidoItem(pPedido: Integer; pValor: Currency);
  procedure RetornarDadosPesquisaPedidoVenda(pPedido: integer);
  procedure AtualizarCargaPedido(pPedido, pTransportador, pTipoFrete, pCarga, pOrdem: Integer; pStatus, pPlaca, pPlacaUF, pRNTRC: string; pDtSaida: TDate; pTransacao: TFDTransaction);

  // Itens
  procedure AbrirQueryItem(pAbertura: TParametro);
  procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
  function VerificaExistenciaProduto(pPedido, pProduto: integer; pUN: String): Boolean;
  procedure AbrirQueryListaItens(pAberturaItem : TParametro);
  procedure AtualizarQueryListaItens(pAberturaItem : TParametro);
  function VerificarItemEstoqueZerado(pPDV: integer): Boolean;
  procedure ExcluirPedidoVendaItem(pPedido: integer);
  procedure RacalcularItensPedido(pDescAcres: Boolean);

  procedure FiltrarQueryItem(pCodBarras: String; NrVenda : Integer);
  procedure LimparFiltroItem(sqlPadrao : string);
  procedure GuardaSQLPadrao;
  //Método para inclusão do item no pedido pela CONFERÊNCIA.

  procedure RatearOutrasDespesasAcessorias();  //Rateia o valor de outras despesas da capa para os itens sem somar no total do item.
  procedure CalculaDespesaAcessoria();

  //procedure AtualizarQueryListaItens(pAberturaItem: TParametro);
  procedure FecharQueryListaItens();
  procedure FinalizarCadastroItem(Botao, Acao, Origem: string);

  function SequencialPedidoItens(pPedido: Integer): Integer;
  function SequencialPedidoItensEntrega(pPedido, pSeqProduto: Integer): Integer;
  procedure CalcularValorPedidoItem(Acao, Origem: string; pRecalculando: string = 'N');
  procedure CalcularValorPedidoItemExportacaoRecepcao(Acao: string);
  procedure CalcularSaldoFlexItem(Acao: string);
  procedure CalcularSaldoFlexItemNovo(Acao: string);
  function RetornarQueryPesquisaPedidoVenda(): TFDQuery;
  procedure FecharQueryPesquisaPedidoVenda();
  procedure CarregarDadosFormaPagtoItem();

  // Faturamento
  procedure AlterarSelecaoItens(pPDV: Integer; pSelecionar: string);
  procedure CalcularValorNotaFiscal(pPedido: Integer; pAjuste: Currency; pDestacaDescAcresc: string);

  // Financeiro
  procedure AbrirQueryListaRecebimentos(pPDV: integer);
  procedure AtualizarQueryListaRecebimentos(pPDV: integer);
  procedure FecharQueryListaRecebimentos();
  procedure GerarFinanceiro();
  procedure ExcluiFinanceiro(pCancelarExcluir: String);
  procedure GerarBoletos(pBoletoConf: integer; pImprimirBoleto: Boolean = True);

  //Configuraçãoes padrão do pedido de venda
  procedure AbrirQueryConf();
  procedure FecharQueryConf();
  procedure IniciarCadastroConf();
  procedure FinalizarCadastroConf(Botao: string);
  procedure CarregarConfiguracaoIni();

  //Desconto
  function RetornarValorAplicarDesc(pPedido: Integer): Currency;

  //Selecionar Pedidos
  procedure AbrirQuerySelecionarPedidos(pDataInicial, pDataFinal: TDate);

  procedure FecharQuerySelecionarPedidos();
  procedure AlterarSelecaoPedidos(pValor: string);
  procedure DesmarcarTodasImpressoes(pTransacao: TFDTransaction; pEmpresa: integer = 0);
  procedure DesmarcarTodosPedidosSelecionados(pTransacao: TFDTransaction; pEmpresa: integer = 0);

  function RetornarValorDesconto(pPedido: integer; pTipo: string): Currency;

  procedure AbrirQueryGerarRecebimento(pId: Integer);
  procedure GerarFinanceiroGuia(pGuia, pCliente: Integer);
  procedure AtualizaStatusPedido(pId: integer; pStatus: string);

  procedure AbrirQueryClientePedido();
  procedure AbrirQueryDependentePedido(pCliente: Integer);

  procedure AbrirQueryRelFechaEmpresa(pEmpresa: integer; pDataInicial, pDataFinal: TDate; pTodos: string);

  function RetornaQueryPedidoVendaPaciente(): TFDQuery;

  function CalcularDataVencimento(DataInicial: TDateTime; DiaVencimento: Word; pInicioAno: Boolean = False): TDateTime;

  function VerificarExistenciaIDGuia(pId: Integer): Boolean;

  var
  // Querys para Lançar a Auditoria
    vValorAplicavel: Currency;
    sqlPadraoLista, vSqlPadraoPesquisaProduto: string;
    QryAnterior, QryNovo: TFDQuery;
    vHint: THintWindow;
    vNotaFiscal, vRecibo: Integer;
    QryItemAnterior, QryItemNovo: TFDQuery;
    vAcaoManutencao: string; // Variavel que vai controlar a Ação do formulario de Manutenção
                             // Importante para verificar se Manutenção Abriu como Edição grava Auditoria dos Itens
    vPedidoConf: TPedidoVendaConfigLocal; //Configuração do Ini, pois, aqui é individual
    vRecalculando: string; //Saber se esta recalculando o pedido de venda
implementation

uses UDMBoleto, UDMEmpresa,
  UClassCaixa, UClassMovimentoCaixa,
  UClassMovimentoConta, UClassFormaPagto, UClassTabelaPreco, UClassDiversos,
  UClassFornecedor, UClassProcedimento, UDMCidade, UDMEstado, UDMRecebimento, UDMCliente, UDMFormaPagto, UClassSequencial;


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
    UClassAuditoria.AuditarQuery('TB_PEDIDO_VENDA_CONFIG', 'PEDIDO VENDA CONFIG', DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_EMPRESA.AsString, 'CONFIGURACAO PEDIDO COMPRA', vAcaoConf, getNow, QryAnteriorConf, QryNovoConf, DMPedidoVenda.fdtrnsPedidoVenda, TGlobal.GetInstance.UsuId);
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

procedure AbrirQueryLista();
var
  SqlPadrao: String;
begin
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Close;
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

  // Abrir Query Recebimentos
  UClassPedidoVenda.AbrirQueryListaRecebimentos(pAbertura.pInteger01);

  // Abrir Query Recebimentos
  UClassCliente.AbrirQueryPesquisa;

  // Abrir Query Recebimentos
  UClassTabelaPreco.AbrirQueryPesquisa;

  // Abrir Query Recebimentos
  UClassFormaPagto.AbrirQueryPesquisa;

  // Abrir Query Recebimentos
  UClassDiversos.AbrirQueryPesquisaTipoGuia;

  // Abrir Query Recebimentos
  UClassFornecedor.AbrirQueryPesquisa;

  //Abrur a Query de Configuração
  UclassPedidoVenda.AbrirQueryConf;

  DMCidade.fdqryLISTA_CIDADE.Close;
  DMCidade.fdqryLISTA_CIDADE.Open();

  DMCidade.fdqryLISTA_ESTADO.Close;
  DMCidade.fdqryLISTA_ESTADO.Open();

  UclassPedidoVenda.AbrirQueryClientePedido;

  // Abrir Query para manutenção da Pedido
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Close;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA.ParamByName('pev_id').AsInteger := pAbertura.pInteger01;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Open;

  UClassPedidoVenda.AbrirQueryDependentePedido(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger);
end;

procedure AbrirQueryListaItens(pAberturaItem : TParametro);
begin
  // Abrir Query Pedido Itens
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Close;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.ParamByName('pevi_pedido_venda').AsInteger := pAberturaItem.pInteger01;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Open();

end;

procedure AtualizarQueryListaItens(pAberturaItem : TParametro);
begin
  // Abrir Query Pedido Itens
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.ParamByName('pevi_pedido_venda').AsInteger := pAberturaItem.pInteger01;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh();
end;

procedure FecharQueryListaItens();
begin
  // Fechar Query Pedido Itens
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Close;
end;

procedure FiltrarQueryPedidoVenda(pStatus,
                                  pTipoData,
                                  pPedidoCliente,
                                  pPedidoVendedor,
                                  pCodigoPedido,
                                  pCliente,
                                  pVendedor,
                                  pNatOp,
                                  pFormaPagto,
                                  pTipoFrete,
                                  pTransportador,
                                  pProduto,
                                  pNomePaciente: string;
                                  pDataInicial,
                                  pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA);
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Clear;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(SqlPadrao);
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' where (tb_guias.pev_empresa = :pev_empresa )');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (coalesce(tb_guias.pev_origem, ''NFE'') <> ''NFCE'') ');

  //Status venda
  if (pStatus <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_guias.pev_status = ' + QuotedStr(pStatus) + ')' );

  //Código pedido do cliente
  if (pPedidoCliente <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_guias.pev_cod_ped_cliente = ' + QuotedStr(pPedidoCliente) + ')' );

  //Código pedido do vendedor
  if (pPedidoVendedor <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_guias.pev_cod_ped_vendedor = ' + QuotedStr(pPedidoVendedor) + ')' );

  //Código pedido de venda
  if (pCodigoPedido <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_guias.pev_id = ' + QuotedStr(pCodigoPedido) + ')' );

  //Data Emissao
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) and (pTipoData = 'EMISSAO') then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_guias.pev_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  //Data Faturamento
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) and (pTipoData = 'FATURAMENTO') then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_guias.pev_dt_faturamento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  //Data Entrega
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) and (pTipoData = 'ENTREGA') then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_guias.pev_dt_entrega between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  //Cliente
  if (pCliente <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_guias.pev_cliente = ' + QuotedStr(pCliente) + ')' );

  //Vendedor
  if (pVendedor <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_guias.pev_vendedor = ' + QuotedStr(pVendedor) + ')' );

  //Natureza de operação
  if (pNatOp <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_guias.pev_natureza_operacao = ' + QuotedStr(pNatOp) + ')' );

  //Forma de pagamento
  if (pFormaPagto <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_guias.pev_forma_pagamento = ' + QuotedStr(pFormaPagto) + ')' );

  //Tipo de frete
  if (pTipoFrete <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_guias.pev_tipo_frete = ' + QuotedStr(pTipoFrete) + ')' );

  //Transportador
  if (pTransportador <> EmptyStr) then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_guias.pev_transportador = ' + QuotedStr(pTransportador) + ')' );

  //Transportador
  if (pNomePaciente <> EmptyStr) then
  begin
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('  AND (                                                                                                   ' );
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('        (COALESCE(tb_guias.pev_dependente, 0) = 0 AND tb_guias.pev_rsocial_nome = :tpnome)                ' );
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('        OR (tb_guias.pev_cliente = tb_guias.pev_dependente AND tb_cliente.cli_rsocial_nome = :tpnome)     ' );
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('        OR (tb_guias.pev_dependente IS NOT NULL AND tb_dependente.dep_nome = :tpnome)                     ' );
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('      )                                                                                                   ' );
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.ParamByName('tpnome').AsString := pNomePaciente;
  end;

  //Produto
  if (pProduto <> EmptyStr) then
  begin
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' and (tb_guias.pev_id in (select tb_guias_item.pevi_pedido_venda                                               ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('                                   from tb_guias_item                                                                 ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('                                   where                                                                                     ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('                                     (tb_guias_item.pevi_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')       ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('                                     and                                                                                     ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('                                     (tb_guias_item.pevi_procedimento = ' + pProduto + ')                                  ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('                                )                                                                                            ');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add('     )                                                                                                                       ');
  end;

  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Add(' order by tb_guias.pev_id desc');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.ParamByName('pev_empresa').AsInteger := TGlobal.FInstance.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Open();
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
var
  vobjCaixa: TCaixa;
begin
  if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
    DMPedidoVenda.fdtrnsPedidoVenda.Rollback;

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
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_GUIAS');

    while VerificarExistenciaIDGuia(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger) do
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger := UClassSequencial.RetornarID('TB_GUIAS', 0) + 1;
      TGlobal.GetInstance.AtualizarSequencia('TB_GUIAS', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, True);
    end;


    pAbertura.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;

    // 4 - Preecher os campos chave
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_USUARIO.asinteger := TGlobal.GetInstance.UsuId;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'A';
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ACRESC_DESC_NF.AsString := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_ENVIA_DESCONTO_NOTA.AsString;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_DESCONTO.AsString := 'R';
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_EMISSAO.AsDateTime := getDate;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_LANCAMENTO.AsDateTime := getDate;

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
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PARCELAS.AsString := '1';

    // 5 - Aplicar um commit não cíclico
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA.State in [dsEdit, dsInsert]) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Post;
    if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
      DMPedidoVenda.fdtrnsPedidoVenda.CommitRetaining;

    UClassPedidoVenda.AbrirQuery(pAbertura);
    // 6 - Colocar o dataset em modo de edição
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Edit;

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

    // Abrir Novamente as Querys
  end;

  if (Acao = 'A') or (Acao = 'F') or (Acao = 'FC') then  // FC = FATURAR CARGA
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
  vId, vCliente: Integer;
  objClienteCPF,  objClienteNome: TCliente;
begin
  vId := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
  vCliente := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger;
  if (Botao = 'CON') then
  begin
    vAudID   := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString;

    vAudDescricao := 'GUIA : ' +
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

      if (Acao = 'I') then
      begin
        objClienteCPF := TCliente.Create;
        try
          if ((not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CNPJ_CPF.AsString = EmptyStr)) or
             (not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_RSOCIAL_NOME.AsString = EmptyStr)))
          then
          begin
            objClienteCPF := UClassCliente.RetornarDadosCliente(0,
                                                                DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CNPJ_CPF.AsString);

            objClienteNome := UClassCliente.RetornarDadosCliente(0,
                                                                 EmptyStr,
                                                                 EmptyStr,
                                                                 False,
                                                                 Trim(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_RSOCIAL_NOME.AsString));


            if (objClienteCPF.CliId = 0) and (objClienteNome.CliId = 0) then
            begin
              ParametroAberturaNFe.pInteger01 := 0;
              ParametroAberturaNFe.pString09 := 'GUIA';

              UClassCliente.IniciarCadastro('I', ParametroAberturaNFe);
                DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger := DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger;
                DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.AsString := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CNPJ_CPF.AsString;
                DMCliente.fdqryTB_CLIENTECLI_RSOCIAL_NOME.AsString := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_RSOCIAL_NOME.AsString;
                DMCliente.fdqryTB_CLIENTECLI_FANTASIA_APELIDO.AsString := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_RSOCIAL_NOME.AsString;
                DMCliente.fdqryTB_CLIENTECLI_IE_RG.AsString := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_IE_RG.AsString;
                DMCliente.fdqryTB_CLIENTECLI_CEP.AsString := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CEP.AsString;
                DMCliente.fdqryTB_CLIENTECLI_ENDERECO.AsString := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ENDERECO.AsString;
                DMCliente.fdqryTB_CLIENTECLI_NUMERO.AsString := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NUMERO.AsString;
                DMCliente.fdqryTB_CLIENTECLI_BAIRRO.AsString := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_BAIRRO.AsString;

                //Procuro estado
                if (DMCidade.fdqryLISTA_ESTADO.Locate('EST_SIGLA', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_UF.AsString)) then
                begin
                  if (DMCidade.fdqryLISTA_CIDADE.Locate('CID_NOME; CID_ESTADO', VarArrayOf([DMCliente.fdqryTB_CLIENTECLI_CIDADE.AsString,
                                                                                            DMCidade.fdqryLISTA_ESTADOEST_ID.AsInteger]), []))
                  then
                    DMCliente.fdqryTB_CLIENTECLI_CIDADE.AsInteger := DMCidade.fdqryLISTA_CIDADECID_ID.AsInteger;
                end;
              UClassCliente.FinalizarCadastro('CON', 'I');
            end;
          end;
        finally
          FreeAndNil(objClienteCPF);
          FreeAndNil(objClienteNome);
        end;
      end;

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

      if (Acao = 'I') or (Acao = 'A') then
      begin
        UClassMovimentoCaixa.ExcluirMovimentacaoCaixa('GUIA', vId, DMPedidoVenda.fdtrnsPedidoVenda);
        UClassPedidoVenda.GerarFinanceiroGuia(vId, vCliente);
        UClassPedidoVenda.AtualizaStatusPedido(vId, 'F');
      end;
    end
    else
    if (Acao = 'F') or (Acao = 'FC')  then    // FC = FATURAR CARGA
    begin
      // Calcular totais
      UClassPedidoVenda.CalcularValorPedidoVenda(Acao);

      vHint := TGlobal.GetInstance.MensagemAviso('FINALIZANDO FATURAMENTO...', 0);
      try
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO.AsCurrency > 0) then
          UClassRecebimento.BaixarCreditosCliente(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger,
                                                  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger,
                                                  DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO.AsCurrency,
                                                  'GUIA',
                                                  DMPedidoVenda.fdtrnsPedidoVenda);
      finally
        FreeAndNil(vHint);
      end;

      // Lançar Movimentação do Caixa
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CAIXA.AsInteger > 0) then
      begin
        UClassPedidoVenda.LancarMovimentacaoCaixa;
      end;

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

        vHint := TGlobal.GetInstance.MensagemAviso('CANCELANDO FATURAMENTO...', 0);
        try
          if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Active) then
            UClassPedidoVenda.CalcularValorNotaFiscal(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, 0, DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ACRESC_DESC_NF.AsString);

          if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Active) then
            UClassPedidoVenda.AlterarSelecaoItens(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, 'N');

          // Voltar Status para 'A'
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Edit;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'C';

          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL.Clear;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_IMPOSTO.AsCurrency := 0;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_NOTA.AsCurrency := 0;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_FATURAMENTO.Clear;

          DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Post;
        finally
          FreeAndNil(vHint);
        end;

    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Pedido de venda
      UClassPedidoVenda.ExcluirPedidoVendaItem(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if (Acao = 'F') or (Acao = 'FC')  then vAcaoAud := 'A' else vAcaoAud := Acao;
      QryNovo := DMPedidoVenda.fdqryTB_PEDIDO_VENDA;
      UClassAuditoria.AuditarQuery('TB_PEDIDO_VENDA', 'GUIA', vAudID, vAudDescricao, vAcaoAud, getNow, QryAnterior, QryNovo, DMPedidoVenda.fdtrnsPedidoVenda, TGlobal.GetInstance.UsuId);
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
  // Fechar Query Manutenção Nota Fiscal
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Close;
  // Fechar Query Lista Recebimentos
  UClassPedidoVenda.FecharQueryListaRecebimentos();
  // Fechar Query Lista Recebimentos
  UClassPedidoVenda.FecharQueryListaRecebimentos();
  // Fechar Query Lista Itens
  UClassPedidoVenda.FecharQueryListaItens;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;

  DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.Filtered := False;
  DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.Close;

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
//                                                                        + DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_ACRES_RAT.AsCurrency
//                                                                        - DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_DESC_RAT.AsCurrency, 2);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_COMISSAO.AsCurrency  := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_COMISSAO.AsCurrency, 2);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_COMISSAO_SUPERVISOR.AsCurrency  := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_COMISSAO_SUPERVISOR.AsCurrency, 2);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TOTAL_NOTA.AsCurrency      := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_TOTAL_NOTA.AsCurrency, 2) + TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_IMPOSTO.AsCurrency, 2);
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
    Query.SQL.Add('  ((tb_recebimento_item.rit_origem_movimento <> ''GUIA'') and ');
    Query.SQL.Add('  (tb_recebimento_item.rit_origem_numero <> :pedido)) and ');
    Query.SQL.Add('  (tb_recebimento_item.rit_recebimento in  (select tb_recebimento.rec_id from tb_recebimento ');
    Query.SQL.Add('                                            where ');
    Query.SQL.Add('                                              (tb_recebimento.rec_empresa = tb_recebimento_item.rit_empresa) and ');
    Query.SQL.Add('                                              (tb_recebimento.rec_tipo = ''DP'') and ');
    Query.SQL.Add('                                              (tb_recebimento.rec_status <> ''CN'') and ');
    Query.SQL.Add('                                              (tb_recebimento.rec_origem = ''GUIA'') and ');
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
begin
  DMPedidoVenda.fdtrnsPedidoVenda.StartTransaction;
  try
    vParametro.pInteger01 := pIdPedido;
    UClassPedidoVenda.AbrirQuery(vParametro);
    vIDPedidoVenda := Tglobal.GetInstance.proximoID('TB_PEDIDO_VENDA');

    // Duplicar Pedido
    TGlobal.GetInstance.DuplicarQuery(DMPedidoVenda.fdqryTB_PEDIDO_VENDA,
                                      'PEV_ID',
                                      vIDPedidoVenda,
                                      DMPedidoVenda.fdtrnsPedidoVenda);
    // Limpar dados liberação
    UClassPedidoVenda.LimparDadosLiberacao(vIDPedidoVenda);

    UClassAuditoria.AuditarQuery('TB_PEDIDO VENDA', 'GUIA', IntToStr(vIDPedidoVenda), 'INCLUSAO POR DUPLICACAO DE GUIA : ' + IntToStr(pIdPedido), 'I', getNow, QryAnterior, QryNovo, DMPedidoVenda.fdtrnsPedidoVenda, TGlobal.GetInstance.UsuId);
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

// movimentação de Caixa
procedure LancarMovimentacaoCaixa();
  procedure MovimentarCaixa(pMoeda: string; pValor: Currency);
  var
    ObjMovCaixa : TMovimentoCaixa;
    vDescMoeda: string;
  begin
    if (pMoeda = 'PX') then
      vDescMoeda := 'PIX'
    else
    if (pMoeda = 'DN') then
      vDescMoeda := 'DINHEIRO'
    else
    if (pMoeda = 'CC') then
      vDescMoeda := 'CARTAO CRE'
    else
    if (pMoeda = 'CD') then
      vDescMoeda := 'CARTAO DEB';

    ObjMovCaixa := TMovimentoCaixa.Create;
    try
      // Alimentar Objeto para passar por parametro
      ObjMovCaixa.MovCaixa         := DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_CAIXA.AsInteger;
      ObjMovCaixa.MovDebitoCredito := 'C';
      ObjMovCaixa.MovDtEmissao     := getDate;
      ObjMovCaixa.MovValor         := pValor;
      ObjMovCaixa.MovCompensado    := 'S';
      ObjMovCaixa.MovStatus        := 'P';
      ObjMovCaixa.MovDtCompensado  := DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_DT_EMISSAO.AsDateTime;
      ObjMovCaixa.MovDtAgendado    := DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_DT_EMISSAO.AsDateTime;
      ObjMovCaixa.MovUsuario       := TGlobal.GetInstance.UsuId;
      ObjMovCaixa.MovDtLancamento  := getNow;
      ObjMovCaixa.MovHistorico     := 'CREDITO REF ' + vDescMoeda + ' GUIA: ' + DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_ID.AsString;
      ObjMovCaixa.MovObservacao    := EmptyStr;
      ObjMovCaixa.MovOrigem        := 'GUIA';
      ObjMovCaixa.MovEspecieMoeda  := pMoeda;
      ObjMovCaixa.MovIdOrigem      := DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_ID.AsInteger;
      ObjMovCaixa.MovCliente       := DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_CLIENTE.AsInteger;

      // Lançar movimentação conta bancária
      UClassMovimentoCaixa.IncluirMovimentacaoCaixa(ObjMovCaixa, DMPedidoVenda.fdtrnsPedidoVenda);
    finally
      FreeAndnil(ObjMovCaixa);
    end;
  end;
begin
  // Dinheiro
  if (DMPedidoVenda.fdqryGERAR_RECEBIMENTOFPG_ESPECIE_MOEDA.AsString = 'PX') then
    MovimentarCaixa('PX', DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_VALOR_TOTAL.AsCurrency);

  if (DMPedidoVenda.fdqryGERAR_RECEBIMENTOFPG_ESPECIE_MOEDA.AsString = 'DN') then
    MovimentarCaixa('DN', DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_VALOR_TOTAL.AsCurrency);
  // Cartao CREDITO
  if (DMPedidoVenda.fdqryGERAR_RECEBIMENTOFPG_ESPECIE_MOEDA.AsString = 'CC') then
    MovimentarCaixa('CC', DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_VALOR_TOTAL.AsCurrency);

  if (DMPedidoVenda.fdqryGERAR_RECEBIMENTOFPG_ESPECIE_MOEDA.AsString = 'CD') then
    MovimentarCaixa('CD', DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_VALOR_TOTAL.AsCurrency);
end;

procedure AbrirQueryImpressao(pPedido: integer);
begin
  DMPedidoVenda.fdqryIMPRIME_PEDIDO.Close;
  DMPedidoVenda.fdqryIMPRIME_PEDIDO.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryIMPRIME_PEDIDO.ParamByName('pev_id').AsInteger := pPedido;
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
  DMPedidoVenda.fdqryIMPRIME_PROCEDIMENTOS.Close;
  DMPedidoVenda.fdqryIMPRIME_PROCEDIMENTOS.ParamByName('pevi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryIMPRIME_PROCEDIMENTOS.ParamByName('pevi_pedido_venda').AsInteger := pPedido;
  DMPedidoVenda.fdqryIMPRIME_PROCEDIMENTOS.Open;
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

     if (vPorcentagem > vTabelaPreco.TbpExcedente) then
       raise Exception.Create('Valor de desconto extrapola % máxima da Tabela de Preço. Verifique!');
  end
  else
  if (pTipo = 'P') then
  begin
    if (pValor > 100) then
      raise Exception.Create('Valor do DESCONTO inválido.');
    // Variavel que armazena porcentagem recebe valor que veio por parametro
    //    vValorDesconto := ((pValor * 100) / (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency));
    vPorcentagem := pValor;

    if (vPorcentagem > vTabelaPreco.TbpExcedente) then
      raise Exception.Create('Valor de desconto extrapola % máxima da Tabela de Preço. Verifique!');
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

     if (vPorcentagem > vTabelaPreco.TbpExcedente) then
       raise Exception.Create('Valor de desconto extrapola % máxima da Tabela de Preço. Verifique!');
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
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency      := 1;

    // 4 - Preecher os campos chave
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_COMISSAO.AsFloat := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_COMISSAO.AsFloat;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_COMISSAO_SUPERVISOR.AsFloat := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_COMISSAO_SUPERVISOR.AsFloat;
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO.AsInteger > 0) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO.AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO.AsInteger;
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


procedure FinalizarCadastroItem(Botao, Acao, Origem: string);  //Origem indica se vem do mobile (M) ou de pedido digitado(P); Leo
var
  mensagem: string;
  vPedidoID, vDescPedido: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vPedidoID   := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString;
    vDescPedido := Copy('Item: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PROCEDIMENTO.AsString + ' - ' + UClassProcedimento.RetornaDadosProcedimento(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PROCEDIMENTO.AsString).PProDescricao,01,100);
    if (Acao = 'I') or (Acao = 'V') or (Acao = 'A')then
    begin
      if (Acao <> 'V') then
        CalcularValorPedidoItem(Acao, Origem, vRecalculando);

      // Gravar Pedido
      if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.State in [dsEdit, dsInsert]) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir item pedido
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Delete;

    end;
    // Auditar se Estiver Alterando Pedido e Ação do Item for diferente de Visualizar
    if (vAcaoManutencao = 'A') and (Acao <> 'V') then
    begin
      QryItemNovo := DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM;
      UClassAuditoria.AuditarQuery('TB_PEDIDO_VENDA', 'GUIAS ITEM', vPedidoID, vDescPedido, Acao, getNow, QryItemAnterior, QryItemNovo, DMPedidoVenda.fdtrnsPedidoVenda, TGlobal.GetInstance.UsuId);
    end;
    if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
      DMPedidoVenda.fdtrnsPedidoVenda.CommitRetaining;
  end;
  if (Botao = 'CAN') then
  begin
    // Excluir item pedido
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.State in [dsEdit, dsInsert]) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Cancel;
  end;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEM.Close;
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
    Query.SQL.Add('select coalesce(max(tb_guias_item.pevi_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_guias_item                                                   ');
    Query.SQL.Add('where                                                                       ');
    Query.SQL.Add('  (tb_guias_item.pevi_empresa = :pevi_empresa) and                   ');
    Query.SQL.Add('  (tb_guias_item.pevi_pedido_venda = :pevi_pedido_venda)             ');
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
        UClassPedidoVenda.FinalizarCadastroItem('CON', 'A', 'P');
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
        //if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_RECALCULAR_DESC.AsString = 'S') then
        //begin
          if(Origem = 'M')then
          begin
            if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_VERSAO_TABLET.AsString = 'N') then
              DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat), 4)
            else
              DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat), 4);
          end
          else
            DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat *
                                                                                                                     DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat), 2);
        //end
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
//        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_RECALCULAR_ACRE.AsString = 'S') then
//        begin
          if(Origem = 'M')then
          begin
            if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_VERSAO_TABLET.AsString = 'N') then
              DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsFloat * DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat), 4)
            else
              DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsFloat), 4)
          end
          else
            DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat *
                                                                                      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsFloat), 2)
//        end;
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
                                                                                                           + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESC_RATEADO.AsCurrency
                                                                                                           + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_FRETE.AsCurrency, 4);

    end
    else
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar(DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL.AsCurrency
                                                                                                           - DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO.AsCurrency
                                                                                                           - DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO_FORMA.AsCurrency
                                                                                                           - DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESC_RATEADO.AsCurrency
                                                                                                           + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO.AsCurrency
                                                                                                           + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO_FORMA.AsCurrency
                                                                                                           + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESC_RATEADO.AsCurrency
                                                                                                           + DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_FRETE.AsCurrency, 2);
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
      QueryCalcular.SQL.Add('                                                               when ''S'' then (tb_pedido_venda_item.pevi_valor_unitario -(tb_pedido_venda_item.pevi_valor_desconto / tb_pedido_venda_item.pevi_quantidade)  ');
      QueryCalcular.SQL.Add('                                                                                                                         +(tb_pedido_venda_item.pevi_valor_acrescimo / tb_pedido_venda_item.pevi_quantidade)) ');
      QueryCalcular.SQL.Add('                                                               when ''N'' then 0                                                                                                                             ');
      QueryCalcular.SQL.Add('                                                              end),                                                                                                                                          ');
      QueryCalcular.SQL.Add('PEVI_VALOR_TOTAL_NF = round(cast(:ajuste as numeric(15,2)) * ((case tb_pedido_venda_item.pevi_selecionado                      ');
      QueryCalcular.SQL.Add('                                                                    when ''S'' then (tb_pedido_venda_item.pevi_valor_total)    ');
      QueryCalcular.SQL.Add('                                                                    when ''N'' then 0                                          ');
      QueryCalcular.SQL.Add('                                                              end) + coalesce(tb_pedido_venda_item.pevi_desp_acessoria,0)), 2)             ');
      QueryCalcular.SQL.Add('  where (PEVI_EMPRESA = :PEVI_EMPRESA) and                                                                                                                                                                   ');
      QueryCalcular.SQL.Add('        (PEVI_PEDIDO_VENDA = :PEVI_PEDIDO_VENDA)                                                                                                                                                             ');

      QueryCalcular.ParamByName('ajuste').AsCurrency           := (pAjuste / 100);
      QueryCalcular.ParamByName('PEVI_EMPRESA').AsInteger      := TGlobal.GetInstance.EmpId;
      QueryCalcular.ParamByName('PEVI_PEDIDO_VENDA').AsInteger := pPedido;
    end
    else
    begin
      QueryCalcular.SQL.Add('update TB_PEDIDO_VENDA_ITEM set                                                                                                                                 ');
      QueryCalcular.SQL.Add('   PEVI_VALOR_UNITARIO_NF = cast(:ajuste as numeric(15,2)) * (case tb_pedido_venda_item.pevi_selecionado                                                        ');
      QueryCalcular.SQL.Add('                                                                when ''S'' then ((tb_pedido_venda_item.pevi_valor_total - coalesce(tb_pedido_venda_item.pevi_desp_acessoria,0)) / tb_pedido_venda_item.pevi_quantidade)  ');
      QueryCalcular.SQL.Add('                                                                when ''N'' then 0                                                                               ');
      QueryCalcular.SQL.Add('                                                               end),                                                                                            ');
      QueryCalcular.SQL.Add('                                                                                                                                                                ');
      QueryCalcular.SQL.Add('                                                                                                                               ');
      QueryCalcular.SQL.Add('                                                                                                                               ');
      QueryCalcular.SQL.Add('                                                                                                                               ');
      QueryCalcular.SQL.Add('PEVI_VALOR_TOTAL_NF = round(cast(:ajuste as numeric(15,2)) * ((case tb_pedido_venda_item.pevi_selecionado                      ');
      QueryCalcular.SQL.Add('                                                                    when ''S'' then (tb_pedido_venda_item.pevi_valor_total)    ');
      QueryCalcular.SQL.Add('                                                                    when ''N'' then 0                                          ');
      QueryCalcular.SQL.Add('                                                              end) + coalesce(tb_pedido_venda_item.pevi_desp_acessoria,0)), 2) ');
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
  // Calcular Total Nota
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
  UClassPedidoVenda.CalcularValorPedidoVenda('A');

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
  vContaCredito, vContaDebito: Integer;
  vPercComissao, vPercComissaoSup: Currency;
  i, j : Integer;
begin
  vContaCredito := 0;
  vContaDebito  := 0;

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
                                        'GUIA',
                                        'G' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString,
                                        'INCLUSÃO DO RECEBIMENTO PELA GUIA:' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString,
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
end;

procedure ExcluiFinanceiro(pCancelarExcluir: String);
var
  registro: TBookmark;
begin
  try
    // Excluir Baixa dos Créditos
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO.AsCurrency > 0) then
      UClassRecebimento.ExcluirBaixaCredito('GUIA', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, DMPedidoVenda.fdtrnsPedidoVenda);

    // Diego 17/08/2016
    if (pCancelarExcluir = 'C') then
      // CANCELAR RECEBIMENTOS CRIADOS ALTERADO POR DIEGO 11-08-2016
      UClassRecebimento.CancelarRecebimentoCriado('GUIA', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, DMPedidoVenda.fdtrnsPedidoVenda)
    else  // Excluir Recebimentos  COMENTADO POR DIEGO 11-08-2016 PARA CANCELAR RECEBIMENTOS AO INVÉS DE EXCLUÍ-LOS (Para evitar de ter que ficar deletando bordero item dentro do banco de dados)
      UClassRecebimento.ExcluirRecebimentosGerados('GUIA', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, DMPedidoVenda.fdtrnsPedidoVenda);

    // Excluir Movimentação de caixa
    UClassMovimentoCaixa.CancelarMovimentacaoCaixa('GUIA', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, DMPedidoVenda.fdtrnsPedidoVenda);

    // Cancelar Movimentação de Plano de Contas
    UClassMovimentoConta.CancelarMovimentacaoConta('GUIA', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, DMPedidoVenda.fdtrnsPedidoVenda);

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
          vBoleto.BolOrigem               := 'GUIA';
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
          vBoleto.BolOrigem               := 'GUIA';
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
      UClassBoleto.FiltrarQueryListaBoletos(EmptyStr, EmptyStr, EmptyStr, 'GUIA', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString, EmptyStr, EmptyStr, 0, 0,0,0);
      // Imprimir boletos originados desse PDV
      UClassBoleto.ImprimirBoletos;
      UClassBoleto.MarcarBoletos('N');
    finally
      UClassBoleto.FecharQueryListaBoletos;
    end;
  end;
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
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO.AsString := 'P';
    end;

    if (objFormaPagto.FpgAcrecDesc = 'D') then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsFloat := objFormaPagto.FpgValorAcresDesc;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString := 'P';
    end;
  finally
    FreeAndNil(objFormaPagto);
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

procedure GuardaSQLPadrao;
begin
  sqlPadraoLista := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.SQL.Text;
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

//Gerar Recebimento
procedure AbrirQueryGerarRecebimento(pId: Integer);
begin
  DMPedidoVenda.fdqryGERAR_RECEBIMENTO.Close;
  DMPedidoVenda.fdqryGERAR_RECEBIMENTO.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryGERAR_RECEBIMENTO.ParamByName('pev_id').AsInteger := pId;
  DMPedidoVenda.fdqryGERAR_RECEBIMENTO.Open;
end;

procedure GerarFinanceiroGuia(pGuia, pCliente: Integer);
var
  QueryParcelas, Query: TFDQuery;
  vValorTotalParcelado, vValorParcela, vValorComissao, vValorComissaoSup : Currency;
  vParcela: Integer;
  objRecebimentoItem: TRecebimentoItem;
  objRecebimento: TRecebimento;
  objCliente: TCliente;

  vInicioAno: Boolean;
  pDiaRef, pDiaVenc: word;
  vDataVencimento, pDataReferencia: TDateTime;

procedure BaixarRecebimentoDinheiro(pNumDoc: string);
  var
    vIndiceEspecieMoeda: Integer;
  begin
    Query := TFDQuery.Create(nil);
    try
      // Buscar ID do Recebimento que será baixado
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
      Query.SQL.Add(' select first 1 tb_recebimento.rec_id from tb_recebimento ');
      Query.SQL.Add(' where                                                    ');
      Query.SQL.Add('       (tb_recebimento.rec_empresa = :rec_empresa)        ');
      Query.SQL.Add('    and                                                   ');
      Query.SQL.Add('       (tb_recebimento.rec_origem = :rec_origem)          ');
      Query.SQL.Add('    and                                                   ');
      Query.SQL.Add('       (tb_recebimento.rec_id_origem = :rec_id_origem)    ');
      Query.SQL.Add('    and                                                   ');
      Query.SQL.Add('       (tb_recebimento.rec_sistema = :rec_sistema)        ');
      Query.SQL.Add('    and                                                   ');
      Query.SQL.Add('       (tb_recebimento.rec_status <> ''CN'')              ');
      Query.SQL.Add('    and                                                   ');
      Query.SQL.Add('       (tb_recebimento.rec_documento = :rec_documento)    ');

      Query.SQL.Add(' order by tb_recebimento.rec_id                           ');
      Query.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('rec_origem').AsString := 'GUIA';
      Query.ParamByName('rec_id_origem').AsInteger := pGuia;
      Query.ParamByName('rec_sistema').AsString := 'N';
      Query.ParamByName('rec_documento').AsString := pNumDoc;
      Query.Open();

      // Incluir Baixar Recebimento com Entrada
      objRecebimentoItem := TRecebimentoItem.Create;
      try
        if (Query.RecordCount > 0) then
        begin
          objRecebimentoItem.RitRecebimento := Query.FieldByName('rec_id').AsInteger;
          objRecebimentoItem.RitAcao := 'RC';
          objRecebimentoItem.RitDtAcao := getDate;
          objRecebimentoItem.RitValor := vValorParcela;

          if (DMPedidoVenda.fdqryGERAR_RECEBIMENTOFPG_ESPECIE_MOEDA.AsString = 'PX') then
            objRecebimentoItem.RitHistorico := 'BAIXA REFERENTE A RECEBIMENTO EM PIX';

          if (DMPedidoVenda.fdqryGERAR_RECEBIMENTOFPG_ESPECIE_MOEDA.AsString = 'DN') then
            objRecebimentoItem.RitHistorico := 'BAIXA REFERENTE A RECEBIMENTO EM DINHEIRO';

          if (DMPedidoVenda.fdqryGERAR_RECEBIMENTOFPG_ESPECIE_MOEDA.AsString = 'CD') then
            objRecebimentoItem.RitHistorico := 'BAIXA REFERENTE A RECEBIMENTO EM CARTAO CREDITO';

          if (DMPedidoVenda.fdqryGERAR_RECEBIMENTOFPG_ESPECIE_MOEDA.AsString = 'CC') then
            objRecebimentoItem.RitHistorico := 'BAIXA REFERENTE A RECEBIMENTO EM CARTAO DEBITO';

          if (DMPedidoVenda.fdqryGERAR_RECEBIMENTOFPG_ESPECIE_MOEDA.AsString = 'BL') then
            objRecebimentoItem.RitHistorico := 'BAIXA REFERENTE A RECEBIMENTO POR EMPRESA';

          objRecebimentoItem.RitDtLancamento := getNow;
          objRecebimentoItem.RitOrigemMovimento := 'GUIA';
          objRecebimentoItem.RitOrigemNumero := pGuia;
          objRecebimentoItem.RitUsuario := TGlobal.GetInstance.UsuId;
          objRecebimentoItem.RitEspecieMoeda := DMPedidoVenda.fdqryGERAR_RECEBIMENTOFPG_ESPECIE_MOEDA.AsString;
          UClassRecebimento.LancarBaixaRecebimento(objRecebimentoItem, DMPedidoVenda.fdtrnsPedidoVenda);
        end
        else
          raise Exception.Create('Erro ao lançar Entrada do Recebimento.');
      finally
        FreeAndNil(objRecebimentoItem);
      end;
    finally
      FreeAndNil(Query);
    end;
  end;

  procedure MovimentarCaixa(pMoeda: string; pValor: Currency);
  var
    ObjMovCaixa : TMovimentoCaixa;
    vDescMoeda: string;
  begin
    if (pMoeda = 'PX') then
      vDescMoeda := 'PIX'
    else
    if (pMoeda = 'DN') then
      vDescMoeda := 'DINHEIRO'
    else
    if (pMoeda = 'CC') then
      vDescMoeda := 'CARTAO CRE'
    else
    if (pMoeda = 'CD') then
      vDescMoeda := 'CARTAO DEB';

    ObjMovCaixa := TMovimentoCaixa.Create;
    try
      // Alimentar Objeto para passar por parametro
      ObjMovCaixa.MovCaixa         := DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_CAIXA.AsInteger;
      ObjMovCaixa.MovDebitoCredito := 'C';
      ObjMovCaixa.MovDtEmissao     := getDate;
      ObjMovCaixa.MovValor         := pValor;
      ObjMovCaixa.MovCompensado    := 'S';
      ObjMovCaixa.MovStatus        := 'P';
      ObjMovCaixa.MovDtCompensado  := DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_DT_EMISSAO.AsDateTime;
      ObjMovCaixa.MovDtAgendado    := DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_DT_EMISSAO.AsDateTime;
      ObjMovCaixa.MovUsuario       := TGlobal.GetInstance.UsuId;
      ObjMovCaixa.MovDtLancamento  := getNow;
      ObjMovCaixa.MovHistorico     := 'CREDITO REF ' + vDescMoeda + ' GUIA: ' + DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_ID.AsString;
      ObjMovCaixa.MovObservacao    := EmptyStr;
      ObjMovCaixa.MovOrigem        := 'GUIA';
      ObjMovCaixa.MovEspecieMoeda  := pMoeda;
      ObjMovCaixa.MovIdOrigem      := DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_ID.AsInteger;
      ObjMovCaixa.MovCliente       := DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_CLIENTE.AsInteger;

      // Lançar movimentação conta bancária
      UClassMovimentoCaixa.IncluirMovimentacaoCaixa(ObjMovCaixa, DMPedidoVenda.fdtrnsPedidoVenda);
    finally
      FreeAndnil(ObjMovCaixa);
    end;
  end;

begin
  vRecibo := TGlobal.GetInstance.proximoID('TB_NUMERO_RECIBO');

  UClassPedidoVenda.AbrirQueryGerarRecebimento(pGuia);

  //Deleto pra garantir
  UClassRecebimento.ExcluirRecebimentosGerados('GUIA',
                                               pGuia,
                                               DMPedidoVenda.fdtrnsPedidoVenda);

  vValorTotalParcelado := 0;
  vValorComissao := 0;
  vValorComissaoSup := 0;
  vValorParcela := TGlobal.GetInstance.Arredondar((DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_VALOR_TOTAL.AsCurrency /
                                                   DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_PARCELAS.AsInteger), 2);

  vInicioAno := (MonthOf(DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_DT_EMISSAO.AsDateTime) = 1);
  vParcela := 0;

  pDiaRef := DayOf(DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_DT_EMISSAO.AsDateTime);
  pDiaVenc := pDiaRef;

  pDataReferencia := DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_DT_EMISSAO.AsDateTime;

  for vParcela := 1 to DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_PARCELAS.AsInteger do
  begin
    if (vParcela = DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_PARCELAS.AsInteger) then
      vValorParcela := DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_VALOR_TOTAL.AsCurrency - vValorTotalParcelado;

    vValorTotalParcelado := vValorTotalParcelado + vValorParcela;

   if (vParcela = 1) then
     vDataVencimento := CalcularDataVencimento(pDataReferencia, Trunc(pDiaVenc), False)
   else
     vDataVencimento := CalcularDataVencimento(vDataVencimento, Trunc(pDiaVenc));

    objCliente := UClassCliente.RetornarDadosCliente(DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_CLIENTE.AsInteger);

    try
      objRecebimento := TRecebimento.Create;
      try
        objRecebimento.RecTipo          := 'DP';
        if (DMPedidoVenda.fdqryGERAR_RECEBIMENTOFPG_ESPECIE_MOEDA.AsString = 'DN') or
           (DMPedidoVenda.fdqryGERAR_RECEBIMENTOFPG_ESPECIE_MOEDA.AsString = 'PX') or
           ((DMPedidoVenda.fdqryGERAR_RECEBIMENTOFPG_ESPECIE_MOEDA.AsString = 'BL') and
           (objCliente.CliGrupo > 0))
        then
          objRecebimento.RecStatus        := 'BX'
        else
          objRecebimento.RecStatus        := 'AB';

        objRecebimento.RecCliente       := DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_CLIENTE.AsInteger;
        objRecebimento.RecDtEmissao     := DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_DT_EMISSAO.AsDateTime;
        objRecebimento.RecFormaPagto    := DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_FORMA_PAGAMENTO.AsInteger;

        objRecebimento.RecDtVencimento  := vDataVencimento; //DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_DT_EMISSAO.AsDateTime +
                                                            //(DMPedidoVenda.fdqryGERAR_RECEBIMENTOFPG_INTERVALO.AsInteger * vParcela);

        objRecebimento.RecDtLancamento  := getNow();
        objRecebimento.RecDocumento     := 'G' + IntToStr(vRecibo) + '-' + IntToStr(vParcela);
        objRecebimento.RecValor         :=  vValorParcela;
        objRecebimento.RecVendedor      :=  DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_VENDEDOR.AsInteger;
        objRecebimento.RecAberto        := 'S';
        objRecebimento.RecUsuario       :=  TGlobal.GetInstance.UsuId;
        objRecebimento.RecOrigem        := 'GUIA';
        objRecebimento.RecIdOrigem      := DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_ID.AsInteger;
        objRecebimento.RecObservacao    := 'INCLUSÃO DO RECEBIMENTO PELA GUIA: ' + DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_ID.AsString;
        objRecebimento.RecSistema       := 'N';
        if ((DMPedidoVenda.fdqryGERAR_RECEBIMENTOFPG_ESPECIE_MOEDA.AsString = 'CC') or
           (DMPedidoVenda.fdqryGERAR_RECEBIMENTOFPG_ESPECIE_MOEDA.AsString = 'CD'))
        then
        begin
          objRecebimento.RecStatus        := 'PC';
          objRecebimento.RecPagoCartao    := 'S';
        end
        else
        begin
          objRecebimento.RecPagoCartao    := 'N';
        end;

        objRecebimento.RecVendedor      := DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_VENDEDOR.AsInteger;
        objRecebimento.RecObservacao    := Trim(Copy(DMPedidoVenda.fdqryGERAR_RECEBIMENTOPEV_OBSERVACAO.AsString, 1 ,80));
        objRecebimento.RecDiasCarencia    := objCliente.CliDiasCarencia;
        UClassRecebimento.IncluirRecebimento(objRecebimento, DMPedidoVenda.fdtrnsPedidoVenda);

        if (DMPedidoVenda.fdqryGERAR_RECEBIMENTOFPG_ESPECIE_MOEDA.AsString = 'DN') or
           (DMPedidoVenda.fdqryGERAR_RECEBIMENTOFPG_ESPECIE_MOEDA.AsString = 'CC') or
           (DMPedidoVenda.fdqryGERAR_RECEBIMENTOFPG_ESPECIE_MOEDA.AsString = 'CD') or
           (DMPedidoVenda.fdqryGERAR_RECEBIMENTOFPG_ESPECIE_MOEDA.AsString = 'PX') or
           ((DMPedidoVenda.fdqryGERAR_RECEBIMENTOFPG_ESPECIE_MOEDA.AsString = 'BL') and
           (objCliente.CliGrupo > 0))
        then
          BaixarRecebimentoDinheiro(objRecebimento.RecDocumento);
      finally
        FreeAndNil(objRecebimento);
        if (DMPedidoVenda.fdqryGERAR_RECEBIMENTOFPG_ESPECIE_MOEDA.AsString = 'DN') or
           (DMPedidoVenda.fdqryGERAR_RECEBIMENTOFPG_ESPECIE_MOEDA.AsString = 'CC') or
           (DMPedidoVenda.fdqryGERAR_RECEBIMENTOFPG_ESPECIE_MOEDA.AsString = 'CD') or
           (DMPedidoVenda.fdqryGERAR_RECEBIMENTOFPG_ESPECIE_MOEDA.AsString = 'PX')
        then
          UClassPedidoVenda.LancarMovimentacaoCaixa;
      end;
    finally
      FreeAndNil(objCliente);
    end;
  end;
end;

procedure AtualizaStatusPedido(pId: integer; pStatus: string);
var
   Query : TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
  try
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update TB_GUIAS set PEV_STATUS = :PEV_STATUS where (PEV_EMPRESA = :PEV_EMPRESA) and (PEV_ID = :PEV_ID)');
    Query.ParamByName('PEV_EMPRESA').AsInteger := tglobal.GetInstance.EmpId;
    Query.ParamByName('PEV_ID').AsInteger  := pId;
    Query.ParamByName('PEV_STATUS').AsString := pStatus;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryClientePedido();
begin
  DMPedidoVenda.fdqryLISTA_CLIENTE.Close;
  DMPedidoVenda.fdqryLISTA_CLIENTE.ParamByName('cli_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_CLIENTE.Open;
end;

procedure AbrirQueryDependentePedido(pCliente: Integer);
begin
  DMPedidoVenda.fdqryLISTA_DEPENDENTE.Close;
  DMPedidoVenda.fdqryLISTA_DEPENDENTE.ParamByName('cli_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryLISTA_DEPENDENTE.ParamByName('cli_id').AsInteger := pCliente;
  DMPedidoVenda.fdqryLISTA_DEPENDENTE.Open;
end;

procedure AbrirQueryRelFechaEmpresa(pEmpresa: integer; pDataInicial, pDataFinal: TDate; pTodos: string);
var
  Ano, Mes, Dia: Word;
  vDataC: TDate;
begin
  DecodeDate(pDataInicial, Ano, Mes, Dia);
  // Se for janeiro, voltar para dezembro do ano anterior
  if Mes = 1 then
  begin
    Mes := 12;
    Dec(Ano); // Reduz um ano
  end
  else
    Dec(Mes); // Apenas reduz o mês
  // Retorna a nova data no primeiro dia do mês anterior
  vDataC := EncodeDate(Ano, Mes, Dia);

  DMPedidoVenda.fdqryREL_FECHAMENTO_EMPRESA.Close;
  DMPedidoVenda.fdqryREL_FECHAMENTO_EMPRESA.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoVenda.fdqryREL_FECHAMENTO_EMPRESA.ParamByName('data1').AsDate := pDataInicial;
  DMPedidoVenda.fdqryREL_FECHAMENTO_EMPRESA.ParamByName('data2').AsDate := pDataFinal;

  DMPedidoVenda.fdqryREL_FECHAMENTO_EMPRESA.ParamByName('dataC1').AsDate := vDataC;
  DMPedidoVenda.fdqryREL_FECHAMENTO_EMPRESA.ParamByName('dataC2').AsDate := pDataInicial;

  DMPedidoVenda.fdqryREL_FECHAMENTO_EMPRESA.ParamByName('pEmpresa').AsInteger := pEmpresa;
  DMPedidoVenda.fdqryREL_FECHAMENTO_EMPRESA.ParamByName('pTodos').AsString := pTodos;
  DMPedidoVenda.fdqryREL_FECHAMENTO_EMPRESA.Open;
end;

function RetornaQueryPedidoVendaPaciente(): TFDQuery;
begin
  DMPedidoVenda.fdqryPESQUISA_PV_NOME.Close;
  DMPedidoVenda.fdqryPESQUISA_PV_NOME.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMPedidoVenda.fdqryPESQUISA_PV_NOME;
end;

function CalcularDataVencimento(DataInicial: TDateTime; DiaVencimento: Word; pInicioAno: Boolean = False): TDateTime;
var
  Ano, Mes, Dia: Word;
  DataFinal: TDateTime;
begin
  // Obtém o ano e mês da data inicial
  DecodeDate(DataInicial, Ano, Mes, Dia);

  // Adiciona um mês à data inicial
  if not (pInicioAno) then
    DataFinal := IncMonth(DataInicial, 1)
  else
    DataFinal := DataInicial;

  // Ajusta o mês para garantir que a data final esteja no mês correto
  DecodeDate(DataFinal, Ano, Mes, Dia);

  // Ajusta o dia da data final para o dia de vencimento
  // Se o dia do vencimento é maior do que o último dia do mês, ajusta para o último dia do mês
  if DiaVencimento > DaysInMonth(DataFinal) then
    DiaVencimento := DaysInMonth(DataFinal);

  DataFinal := EncodeDate(Ano, Mes, DiaVencimento);

  Result := DataFinal;
end;

function VerificarExistenciaIDGuia(pId: Integer): Boolean;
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
    Query.SQL.Add(' select                                     ');
    Query.SQL.Add('     tb_guias.pev_id                        ');
    Query.SQL.Add(' from tb_guias                              ');
    Query.SQL.Add(' where                                      ');
    Query.SQL.Add('     (tb_guias.pev_empresa = :pev_empresa)  ');
    Query.SQL.Add('  and                                       ');
    Query.SQL.Add('     (tb_guias.pev_id = :pev_id)            ');
    Query.ParamByName('pev_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pev_id').AsInteger := pId;
    Query.Open;
    Result := (Query.RecordCount > 0);
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

end.
