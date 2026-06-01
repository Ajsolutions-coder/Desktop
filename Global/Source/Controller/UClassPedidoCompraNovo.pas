unit UClassPedidoCompraNovo;

interface

uses

  UClassGlobal, UDMPedidoCompraNovo, System.SysUtils, FireDAC.Comp.Client, UDMBase, DB, System.Classes,
  Messages, Variants, Dialogs, ComObj, Vcl.Controls, UClassPlanoContas,
  {UClassMovPlanoContas,} UDMPlanoContas, System.Math, UClassProduto, Forms, CxGridDBTableView;

type
  TPedidoCompra = Class
  Protected
    FPdcEmpresa: Integer;
    FPdcID: Integer;
    FPdcDtEmissao: TDate;
    FPdcFornecedor: Integer;
    FPdcStatus: String;
    FPdcNaturezaOperacao: Integer;
    FPdcTipoData: String;
    FPdcDtinicial: TDate;
    FPdcDtFinal: TDate;
    FPdcRazaoSocial: String;
  Published
    property PdcEmpresa          : Integer   read FPdcEmpresa           write FPdcEmpresa;
    property PdcID               : Integer   read FPdcID                write FPdcID;
    property PdcDtEmissao        : TDate     read FPdcDtEmissao         write FPdcDtEmissao;
    property PdcFornecedor       : Integer   read FPdcFornecedor        write FPdcFornecedor;
    property PdcStatus           : String    read FPdcStatus            write FPdcStatus;
    property PdcNaturezaOperacao : Integer   read FPdcNaturezaOperacao  write FPdcNaturezaOperacao;
    property PdcTipoData         : String    read FPdcTipoData          write FPdcTipoData;
    property PdcDtinicial        : TDate     read FPdcDtinicial         write FPdcDtinicial;
    property PdcDtFinal          : TDate     read FPdcDtFinal           write FPdcDtFinal;
    property PdcRazaoSocial      : String    read FPdcRazaoSocial       write FPdcRazaoSocial;
  End;

  procedure AbrirQueryLista;
  procedure FecharQueryLista();
  procedure FiltrarQuery(pObjPedidoCompra: TPedidoCompra; pFiltro: String = ''; pOrder: String = '');
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure AbrirQueryLookups(pAcao: String);
  procedure FecharQueryLookups();
  procedure OnCalcFields();
  procedure CalcularValorPedidoCompra(Acao: string);
  procedure AtualizarCargaPedido(pPedido, pCarga, pOrdem: Integer; pStatus: string; pTransacao: TFDTransaction);
  function RetornaQueryPesquisa(ID_Pedido : integer = 0) : TFDQuery;
  function RetornarStatusPedido(pPedido: integer; pTransacao: TFDTransaction): string;
  function RetornaNatOp(pPedido : integer) : integer;
  procedure AbrirQueryPesquisaSemNF();
  // Itens
  procedure AbrirQueryListaItens(pAberturaItem: TParametro);
  procedure FecharQueryListaItens();
  procedure FinalizarCadastroItem(Botao, Acao: string);
  procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
  procedure AbrirQueryItem(pAbertura: TParametro);
  function SequencialPedidoCompraItem(pNotaFiscal: Integer): Integer;
  procedure ExcluirPedidoCompraItem(pPedidoCompra: integer; pQtdeZerada: Boolean  = False);
  procedure CalcularValorUnitario();
  procedure CalcularValorUnitarioRecebido();
  procedure CalcularValorPedidoCompraItem(Acao: string);
  function VerificaExistenciaProduto(pPedidoCompra, pProduto, pSeq: Integer; pUn: string; pVariacao: integer = 0): Boolean;

  // Importar Catalogo
  procedure AbrirQueryLookupImportarProdutos();
  procedure FecharQueryLookupImportarProdutos();
  procedure ImportarProdutos(pGrupo, pMarca, pTipoEstoque, pOpcaoEstoque, pOpcaoQtde: Integer; pAcimaMinimo: Currency);
  function VerificaProdutosImportado(pPedidoCompra, pCatalogo: integer): Boolean;
  procedure ImportarProdutosSugestao(pGrupo, pMarca, pTipoEstoque, pOpcaoEstoque, pOpcaoQtde, pFornecedor, pDias: Integer);
  // Impressao e envio Pedido Compra
  procedure AbrirQueryRelPedidoCompra(pPedidoCompra: Integer; pCarga: integer = 0);
  procedure FecharQueryRelPedidoCompra;
  procedure GerarRelatorio(pPedidoCompra: Integer);
  procedure MontarImpressao(pPedidoCompra: Integer; pCarga: Integer = 0);
  procedure ExportarRelPDF(pPedidoCompra: Integer);
  procedure EnviarPedidoEmail(pAssunto, pMensagem: string; pListaDestinatarios, pListaAnexos: TStringList);
  procedure ImprimirPedidoCompra(pPedidoCompra: Integer; pCarga: Integer = 0);
  procedure ImprimirPedidoCompraExcel(pPedidoCompra: Integer);

  //  Configuração Pedido Compra
  procedure AbrirQueryConf();
  procedure FecharQueryConf();
  procedure IniciarCadastroConf();
  procedure FinalizarCadastroConf(Botao: string);
  procedure GerarExcel(Consulta: TFDQuery ; cPath: string);

  // Receber Pedido de Compra
  procedure ReceberTudo(pPedidoCompra: Integer);
  procedure MovimentarEstoque(pAcao : string);
  procedure AtualizarDadosPedidoCompra();
  procedure MudarStatusDosItens(pPedidoCompra: Integer);
  function VerificaQuantidadeRecebida(pPedidoCompra: Integer): Currency;
  procedure RetirarNumeroNotaFiscal(pPedidoCompra: Integer);
  procedure IncluirNotaFiscalRecebida();
  procedure GerarPedidoCompraRestante();
  procedure ReceberItensNF(pPedidoCompra: Integer; Transacao: TFdTransaction);
  // Relatorio itens comprados
  procedure AbrirQueryItensComprados(pQuebra, pStatus, pTipoData, pGrupo, pMarca, pFornecedor, pProduto: string; pDataInicial, pDataFinal: TDate);
  procedure FecharQueryItensComprados();

  // Financeiro
  procedure AbrirQueryListaPagamentos(pIdOrigem: Integer);
  procedure FecharQueryListaPagamentos();
  procedure AbrirQueryListaPagamentosNF(pIdOrigem: Integer);
  procedure FecharQueryListaPagamentosNF();
  procedure ExcluiFinanceiro();
  procedure PreencherContas();
  procedure LancarMovimentacaoPlanoContas();
  procedure GerarPedidoCompraSugestao();
  // Lançar Custo
//  procedure AbrirQueryListaCusto(pPedido: integer);
//  procedure FecharQueryListaCusto();
//  procedure AbrirTelaComposicaoPrecoProduto();
//  procedure AtualizarPrecoCustoProduto(pComposicaoPreco: TProdutoComposicaoPreco);
//  procedure IncluirCustosProdutos();
//  procedure ExcluirCustoProduto(pNotaFiscal: integer);
//  procedure CalcularAlterarPrecoVenda();
//  procedure CalcularAlterarMarkup();
//  procedure CalcularLucroProduto();
//  procedure CalcularValorCustoAdicional();
//  procedure AtualizarCustoProdutos();
//  procedure AtualizarStatus;
//  procedure IncluirNotaFiscalRecebida();
//  procedure CalcularPrecoVendaProduto();
//  procedure CalcularLucroNovo;
//  procedure CalcularCustonovo();
//  function EnviarProdutosGondola(pRegistros: TCxGridDBTableView): integer;
//  procedure AplicarPrecoSugerido(pRegistros: TCxGridDBTableView);

  // Lotes Produto
  procedure AbrirProdutoLote(pPedido: integer);
  procedure AbrirMovLote(pNotaFiscal, pProduto: integer);
  procedure FecharProdutoLote;

  // Desmembramento
  function GerarLoteDesmembramento(pPedido: Integer): Integer;
  function RetornarExistenciaProdutoDesmembravel(pPedido: Integer): Boolean;

  procedure GravarCaminhoJson(pPedido: Integer; pArquivo: String);
  procedure SalvarPedidoJSON(pPedido: Integer; pFile: string);

  function AbrirManutencao(AOwner: TComponent; pAcao: String; pAbertura: TParametro): integer;
  procedure CalcularDescontoPedido(pTipo: string; pValor: Currency);
  procedure RatearDescontoPedidoItem(pPedido: Integer; pValor: Currency);
  procedure LimparDescontoPedidoItem(pPedido: Integer);

  function RetornarDadosPedidoCompra(pPedido: integer): TPedidoCompra;

  procedure AlterarStatusPedidoCompra(pAbertura: TParametro);

  procedure AbrirQueryPesquisa(pObjPedidoCompra: TPedidoCompra; pFiltro: String = ''; pOrder: String = '');

  // Situações
  procedure IncluirDadosSituacaoPedidoCompra(pTipoAcao: string; pSituacao: integer = 0);
  procedure AbrirQuerySituacao(pAbertura: TParametro);
  procedure AbrirQueryListaSituacoes(pAberturaItem: TParametro);
  procedure FecharQueryListaSituacoes();
  procedure FinalizarCadastroSituacao(Botao, Acao: string);
  procedure IniciarCadastroSituacao(Acao: string; pAbertura: TParametro);
  function SequencialPedidoCompraSituacao(pID: Integer; Transacao: TFdTransaction = nil): Integer;
  procedure ExcluirAPedidoCompraSituacao(pID: Integer; Transacao: TFdTransaction = nil);
  procedure AlterarSituacaoPedidoCompra(pID: Integer);
  function RetornarSituacaoAtualPedidoCompra(pID: Integer; Transacao: TFdTransaction = nil): Integer;

  procedure AbrirQueryLookupsSit(Acao: string);
  function RetornarUltimaSituacaoValida(pID: Integer; Transacao: TFdTransaction = nil): Integer;
  procedure ExcluirPedidoCompraSituacoes(pPedidoCompra: integer);

  //Controle Qualidade
  procedure AbrirProdutoLoteContQualidade(pPedido: integer);
  procedure AbrirMovLoteContQualidade(pPedido, pProduto: integer);
  procedure FecharProdutoLoteContQualidade;
  procedure ExcluirMovimentacaoContQualidade;
  procedure AbrirControleQualidade(pPedido: integer);

  var
  // Querys para Lançar a Auditoria
    QryAnterior, QryNovo, QryAnteriorConf, QryNovoConf: TFDQuery;
    QryItemAnterior, QryItemNovo: TFDQuery;
    QrySitAnterior, QrySitNovo: TFDQuery;
    vAcaoManutencao: string; // Variavel que vai controlar a Ação do formulario de Manutenção
                             // Importante para verificar se Manutenção Abriu como Edição grava Auditoria dos Itens
    vAcaoConf: string;

implementation

uses UClassAuditoria, UClassUnidadeMedida, UClassProdMarca,
  UClassProdGrupo, UDMProduto, {UClassPessoa, UPessoaModel, UNaturezaOperacaoCadController,}
  UClassFornecedor, UClassNotaFiscalRecebida, UManNotaFiscalRecebida,
  UDMNotaFiscalRecebida, UClassPagamento, {UClassLoteProducao, UDMLoteProducao,}
  UGeradorRelatorio, UDMGeradorRelatorios, {UClassProdutoEstoque,} UClassGondola,
  UClassPedidoCompraNovoCusto, {UClassLocalEstoque,} UManPedidoCompraNovo,
  UClassRegistroUtilizado, {UClassNotaFiscalRecebidaLote},
  {UClassProdutoComposicao,} UClassSituacao, UManPedidoCompraNovoSit,
  UDMPedidoCompraNovoControleQualidade;

function RetornaQueryPesquisa(ID_Pedido : integer = 0) : TFDQuery;
begin
  DMPedidoCompraNovo.fdqryPESQUISA_PEDIDO_COMPRA.Close;
  DMPedidoCompraNovo.fdqryPESQUISA_PEDIDO_COMPRA.ParamByName('pdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  if ID_Pedido > 0  then
   DMPedidoCompraNovo.fdqryPESQUISA_PEDIDO_COMPRA.ParamByName('pdc_id').AsInteger := ID_Pedido;
  Result := DMPedidoCompraNovo.fdqryPESQUISA_PEDIDO_COMPRA;
end;

function RetornarStatusPedido(pPedido: integer; pTransacao: TFDTransaction): string;
begin

end;

function RetornaNatOp(pPedido : integer) : integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select first 1                                                 ');
    Query.SQL.Add('     coalesce(tb_pedido_compra.pdc_natureza_operacao, 0) as id  ');
    Query.SQL.Add(' from tb_pedido_compra                                          ');
    Query.SQL.Add(' where                                                          ');
    Query.SQL.Add('       (tb_pedido_compra.pdc_empresa = :pdc_empresa)            ');
    Query.SQL.Add('    and                                                         ');
    Query.SQL.Add('       (tb_pedido_compra.pdc_id = :pdc_id)                      ');
    Query.SQL.Add(' order by tb_pedido_compra.pdc_id desc                          ');

    Query.ParamByName('pdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pdc_id').AsInteger := pPedido;
    Query.Open;
    Result := Query.FieldByName('id').AsInteger;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryLista;
begin
  DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA.Close;
  DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA.ParamByName('pdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA.Open();
end;

procedure FecharQueryLista();
begin
  DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA.Close;
  if (DMPedidoCompraNovo.fdtrnsPedidoCompra.Active) then
    DMPedidoCompraNovo.fdtrnsPedidoCompra.Commit;
end;

procedure FiltrarQuery(pObjPedidoCompra: TPedidoCompra; pFiltro: String = ''; pOrder: String = '');
var
  SqlPadrao: String;
begin
  DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA);
  DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA.SQL.Clear;
  DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA.SQL.Add(SqlPadrao);
  DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA.SQL.Add(' where (tb_pedido_compra.pdc_empresa = :pdc_empresa)');

  if (pObjPedidoCompra.PdcStatus <> EmptyStr) then
    DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA.SQL.Add(' and (tb_pedido_compra.pdc_status = ' + QuotedStr(pObjPedidoCompra.PdcStatus) + ')' );

  if (pObjPedidoCompra.PdcFornecedor > 0) then
    DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA.SQL.Add(' and (tb_pedido_compra.pdc_fornecedor = ' + IntToStr(pObjPedidoCompra.PdcFornecedor) + ')' );

  //Natureza de operação
  if (pObjPedidoCompra.PdcNaturezaOperacao > 0) then
    DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA.SQL.Add(' and (tb_pedido_compra.pdc_natureza_operacao = ' + IntToStr(pObjPedidoCompra.PdcNaturezaOperacao) + ')' );

  if ((pObjPedidoCompra.PdcDtFinal  > 0) and (pObjPedidoCompra.PdcDtFinal >= pObjPedidoCompra.PdcDtInicial)) then
  begin
    //Data Emissao
    if (pObjPedidoCompra.PdcTipoData = 'E') then
      DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA.SQL.Add(' and (tb_pedido_compra.pdc_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pObjPedidoCompra.PdcDtInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pObjPedidoCompra.PdcDtFinal) + ')' );
    //Data Faturamento
    if (pObjPedidoCompra.PdcTipoData = 'V') then
      DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA.SQL.Add(' and (tb_pedido_compra.pdc_dt_envio between ' + TGlobal.GetInstance.DataSQL(pObjPedidoCompra.PdcDtInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pObjPedidoCompra.PdcDtFinal) + ')' );
    //Data Entrega
    if (pObjPedidoCompra.PdcTipoData = 'R') then
      DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA.SQL.Add(' and (tb_pedido_compra.pdc_dt_recebimento between ' + TGlobal.GetInstance.DataSQL(pObjPedidoCompra.PdcDtInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pObjPedidoCompra.PdcDtFinal) + ')' );
  end;

  if (pFiltro <> EmptyStr) then
    DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA.SQL.Add(' and (' + pFiltro + ')');

  if (pOrder <> EmptyStr) then
    DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA.SQL.Add(pOrder)
  else
    DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA.SQL.Add(' order by tb_pedido_compra.pdc_id desc');
  DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA.ParamByName('pdc_empresa').AsInteger := Tglobal.GetInstance.EmpId;
  DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA.Open();
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
var
  vNatOpPadrao: TNaturezaOperacao;
begin
  if not(Assigned(pAbertura.pTransacao)) then
    DMPedidoCompraNovo.fdtrnsPedidoCompra.StartTransaction;

  DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Close;
  vAcaoManutencao := Acao;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    UClassPedidoCompraNovo.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Insert;

    // 3 - Buscar o ultimo sequencial
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_PEDIDO_COMPRA');
    pAbertura.pInteger01 := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;

    // 4 - Preecher os campos chave
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_STATUS.AsString := 'A';
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_DT_LANCAMENTO.AsDateTime := getNow;
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_DT_EMISSAO.AsDateTime := getDate;
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_VALOR_PEDIDO.AsCurrency := 0;
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_VALOR_DESCONTO.AsCurrency := 0;
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_VALOR_FRETE.AsCurrency := 0;
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_VALOR_DESPESAS.AsCurrency := 0;
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_VALOR_IPI.AsCurrency := 0;
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_USUARIO.AsFloat := TGlobal.GetInstance.UsuId;

    if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_CONFPDCC_INCLUIR_RECEBIDO.AsString = 'S') then
      DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime := getDate;

    vNatOpPadrao := TNaturezaOperacaoCadController.RetornarNatOpPadraoCompra;
    try
      if (vNatOpPadrao.NopId > 0) then
        DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_NATUREZA_OPERACAO.asinteger := vNatOpPadrao.NopId;
    finally
      FreeAndNil(vNatOpPadrao);
    end;

    UClassPedidoCompraNovo.IncluirDadosSituacaoPedidoCompra('INCLUIR');

    // 5 - Aplicar um commit não cíclico
    if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.State in [dsEdit, dsInsert]) then
      DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Post;

    if (DMPedidoCompraNovo.fdtrnsPedidoCompra.Active) then
      DMPedidoCompraNovo.fdtrnsPedidoCompra.CommitRetaining;

    UClassPedidoCompraNovo.AbrirQuery(pAbertura);
    // 6 - Colocar o dataset em modo de edição
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Edit;

  end;
  if (Acao = 'A') or (Acao = 'R') or (Acao = 'N') then
  begin
    // 1 - Abrir o dataset
    UClassPedidoCompraNovo.AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Edit;

    if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_STATUS.AsString = 'E') then
    begin
      DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_STATUS.AsString := 'A';
      DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_DT_ENVIO.Clear;
    end;

    //Se não for manual vem zerado
    if not(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_SITUACAO.AsInteger > 0) then
      UClassPedidoCompraNovo.IncluirDadosSituacaoPedidoCompra('INCLUIR');

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := TFDTransaction(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction);
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.SQL.Text;
    QryAnterior.ParamByName('pdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('pdc_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassPedidoCompraNovo.AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vPedidoId, vDesc: string; // Variavel para armazenar ID e Nome para Auditoria
  vPedido: Integer;
begin
  vPedido := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
  if (Botao = 'CON') then
  begin
    vPedidoId   := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString;
    vDesc := 'PEDIDO COMPRA: ' + DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'R') or (Acao = 'N') then
    begin
      // Calcular totais
      UClassPedidoCompraNovo.CalcularValorPedidoCompra(Acao);
      if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_DT_ENVIO.AsDateTime > 0) and (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_STATUS.AsString = 'A') then
        DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_STATUS.AsString := 'E';

      DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_DESMEMBRAR.AsString := iif(TNotaFiscalRecebidaLote.RetornarExistenciaProdutoDesmembravel(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger), 'S', 'N');

      if (Acao = 'R') or (Acao = 'N') or (Acao = 'D') or (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime > 0)  then
      begin
        // Movimenta Estoque
        UClassPedidoCompraNovo.MovimentarEstoque(Acao);
        // Alterar Status Pedido
        UClassPedidoCompraNovo.AtualizarDadosPedidoCompra();
        // Lançar Movimentação Plano de Contas
        UClassPedidoCompraNovo.LancarMovimentacaoPlanoContas();

        // Se natureza da Operação estiver marcado para atualizar custo
        if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ATUALIZAR_CUSTO.AsString = 'S') then
        begin
          if not(DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.RecordCount > 0) then
          begin
            vHint := TGlobal.GetInstance.MensagemAviso('INCLUINDO CUSTOS...', 0);
            try
              UClassPedidoCompraNovoCusto.IncluirCustosProdutos();
              DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.Refresh;
            finally
              FreeAndNil(vHint);
            end;
          end;
          UClassPedidoCompraNovoCusto.AtualizarCustoProdutos();
        end;
      end;
    end
    else
    if (Acao = 'C') then
    begin
      // Se status Recebido Cancela Recebimento
      if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_STATUS.AsString = 'R') or (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_STATUS.AsString = 'P') then
      begin
        // Movimenta Estoque
        UClassPedidoCompraNovo.MovimentarEstoque(Acao);

        // Se acao for INCLUIR ou ALTERAR exclui toda movimentação existente para essa Compra
        if DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_MOVIMENTA_ESTOQUE.asString <> 'N' then
          UClassProdutoEstoque.ExcluirMovimentacaoEstoque('COMPRA', DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger, TFDTransaction(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction));

        UClassPedidoCompraNovoCusto.ExcluirCustoProduto(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);
        // Mudar status dos itens
        UClassPedidoCompraNovo.MudarStatusDosItens(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);

        // Cancelar Movimentações de Plano de Contas Geradas pelo pedido
        UClassMovPlanoContas.CancelarMovimentoPlanoContas('COMPRA', DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger, TFDTransaction(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction));

        DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Edit;
        DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.Clear;

        // Calcular totais
        DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.Refresh;
        UClassPedidoCompraNovo.CalcularValorPedidoCompra('A');

        // Se data de Envio Maior que 0 Status ENVIADO
        if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_CARGA.AsInteger > 0) then
          DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_STATUS.AsString := 'L'
        else
        if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_DT_ENVIO.AsDateTime > 0) then
          DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_STATUS.AsString := 'E'
        else
          DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_STATUS.AsString := 'A';

        //volta o último status valido
        UClassPedidoCompraNovo.IncluirDadosSituacaoPedidoCompra('', RetornarUltimaSituacaoValida(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger,
                                                                                             TFDTransaction(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction)));
      end
      else
      begin
        // cancelar financeiro 18/02/2022 - lucas
        UClassPagamento.CancelarPagamentoCriado('COMPRA', DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger, TFDTransaction(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction));

        // Coloca Query em Edição e muda Status para CANCELADO
        DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Edit;
        DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_STATUS.AsString := 'C';

        //Retira o número da nota fiscal do pedido
        UClassPedidoCompraNovo.RetirarNumeroNotaFiscal(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);

        UClassPedidoCompraNovo.IncluirDadosSituacaoPedidoCompra('CANCELAR');  
      end;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Itens
      UClassPedidoCompraNovo.ExcluirPedidoCompraItem(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);

      UClassPedidoCompraNovoCusto.ExcluirCustoProduto(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);
      // Excluir Movimentações de Plano de Contas Geradas pelo pedido
      UClassMovPlanoContas.ExcluirMovimentoPlanoContas('COMPRA', DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger, TFDTransaction(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction));

      // Excluir financeiro 18/02/2022 - lucas
      UClassPagamento.ExcluirPagamentosGerados('COMPRA', DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger, TFDTransaction(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction));

      // Excluir Situações
      UClassPedidoCompraNovo.ExcluirPedidoCompraSituacoes(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);

      // Excluir Nota Fiscal
      DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if ((Acao = 'R') or (Acao = 'N')) then  Acao := 'A';
      QryNovo := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA;
      UClassAuditoria.AuditarQuery('TB_PEDIDO_COMPRA', 'PEDIDO COMPRA', vPedidoId, vDesc, Acao, getNow, QryAnterior, QryNovo, TFDTransaction(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction), TGlobal.GetInstance.UsuId);
    end;
    // Gravar Pedido
    if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.State in [dsEdit, dsInsert]) then
      DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Post;
    // Comitar e fechar Transação
    if (DMPedidoCompraNovo.fdtrnsPedidoCompra.Active) then
      DMPedidoCompraNovo.fdtrnsPedidoCompra.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') or (Acao = 'N') then
    begin
      if (not(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Active)) then
        Exit;
      // Excluir Itens
      UClassPedidoCompraNovo.ExcluirPedidoCompraItem(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);

      UClassPedidoCompraNovoCusto.ExcluirCustoProduto(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);

      // Excluir Situações
      UClassPedidoCompraNovo.ExcluirPedidoCompraSituacoes(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);

      // Excluir Demonstrativo
      DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Delete;
      if (DMPedidoCompraNovo.fdtrnsPedidoCompra.Active) then
        DMPedidoCompraNovo.fdtrnsPedidoCompra.Commit;

      TGlobal.GetInstance.DeletarID('TB_PEDIDO_COMPRA', vPedido, True);
    end
    else
    begin
      if (Acao = 'R') then
      begin

      end;

      if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.State in [dsEdit]) then
        DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Cancel;

      if (DMPedidoCompraNovo.fdtrnsPedidoCompra.Active) then
        DMPedidoCompraNovo.fdtrnsPedidoCompra.Rollback;
    end;
  end;

  // Gerar Pedido De compra da Diferenca
  if (Botao = 'CON') and ((Acao = 'R') or (Acao = 'A') ) and (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime > 0) then
      GerarPedidoCompraRestante;
  // Fechar Query Lista Itens
  UClassPedidoCompraNovo.FecharQueryListaItens;
  // Fechar Lotes
  UClassPedidoCompraNovo.FecharProdutoLote;
  // Fechar Query Manutenção
  DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Close;
  // Fechar Query Lookup
  UClassPedidoCompraNovo.FecharQueryLookups;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
  // Controle Qualidade
  DMPedidoCompraNovoControleQualidade.fdqryLISTA_CONTROLE_QUALIDADE.Close;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // ATENÇÃO: Se transação veio como parametro Muda tranzação das Querys Mas ? preciso Voltar quando fechar a tela de manutenção
  if Assigned(pAbertura.pTransacao) then
  begin
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction := pAbertura.pTransacao;
    DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.Transaction := pAbertura.pTransacao;
  end
  else
  begin
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction := DMPedidoCompraNovo.fdtrnsPedidoCompra;
    DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.Transaction := DMPedidoCompraNovo.fdtrnsPedidoCompra;
  end;
//  // Abrir Query Lista Recebimentos
  UClassPedidoCompraNovo.AbrirQueryListaPagamentos(pAbertura.pInteger01);
  UClassPedidoCompraNovo.AbrirQueryListaPagamentosNF(pAbertura.pInteger01);
  // Abrir Query Lista Custos
  UClassPedidoCompraNovoCusto.AbrirQueryListaCusto(pAbertura.pInteger01);
  // Abrir Query Lista Itens
  UClassPedidoCompraNovo.AbrirQueryListaItens(pAbertura);

  // Abrir Query para manutenção da Nota Fiscal
  DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Close;
  DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.ParamByName('pdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.ParamByName('pdc_id').AsInteger := pAbertura.pInteger01;
  DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Open;
end;

procedure AbrirQueryLookups(pAcao: String);
begin
  // Abrir Query para Lookup
  TNaturezaOperacaoCadController.AbrirPesquisa(pAcao, 'R');
  UClassFornecedor.AbrirQueryPesquisa(pAcao);
  UClassUnidadeMedida.AbrirQueryPesquisa;
  UClassLocalEstoque.AbrirQueryPesquisa(pAcao);
end;

procedure FecharQueryLookups();
begin
  UClassFornecedor.FecharQueryPesquisa;
  UClassUnidadeMedida.FecharQueryPesquisa;
  TNaturezaOperacaoCadController.FecharPesquisa;
  UClassLocalEstoque.FecharQueryPesquisa;
end;

procedure OnCalcFields();
var
  registro: TBookmark;
begin
  DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_TOTAL_PEDIDO.AsCurrency := 0;
  DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_TOTAL_RECEBIDO.AsCurrency := 0;
  DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_TOTAL_IPI.AsCurrency    := 0;
  DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_VALOR_VENDA.AsCurrency  := 0;
  DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_PESO_BRUTO.AsFloat := 0;
  DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_PESO_LIQUIDO.AsFloat := 0;
  DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_METRAGEM_CUBICA.AsFloat := 0;
  DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_VOLUME.AsFloat := 0;
  registro := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.GetBookmark;
  DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.DisableControls;
  try
    DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.First;
    while not(DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.Eof) do
    begin
      DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_TOTAL_PEDIDO.AsCurrency := (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_TOTAL_PEDIDO.AsCurrency +
                                                          DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_PEDIDO.AsCurrency);

      DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_TOTAL_RECEBIDO.AsCurrency := (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_TOTAL_RECEBIDO.AsCurrency +
                                                          DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_RECEBIDO.AsCurrency);

      DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_TOTAL_IPI.AsCurrency    := (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_TOTAL_IPI.AsCurrency +
                                                          DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_IPI.AsCurrency);

      DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_VALOR_VENDA.AsCurrency  := (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_VALOR_VENDA.AsCurrency +
                                                         (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_PRECO_VENDA.AsCurrency *
                                                          DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsCurrency));

      DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_PESO_BRUTO.AsFloat := (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_PESO_BRUTO.AsFloat
                                                   + (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_PESO_BRUTO.AsFloat * DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat));

      DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_PESO_LIQUIDO.AsFloat := (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_PESO_LIQUIDO.AsFloat
                                                   + (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_PESO_LIQUIDO.AsFloat * DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat));

      DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_METRAGEM_CUBICA.AsFloat := (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_METRAGEM_CUBICA.AsFloat
                                                        + (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_METRAGEM.AsFloat * DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat));

      DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_VOLUME.AsInteger := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_VOLUME.AsInteger + DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VOLUME_ITEM.AsInteger;

      DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.Next;
    end;
    //Calculo total do pedido
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_TOTAL_PEDIDO.AsCurrency := ((DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_TOTAL_PEDIDO.AsCurrency +
                                                                      DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_VALOR_FRETE.AsCurrency +
                                                                      DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_VALOR_DESPESAS.AsCurrency) -
                                                                      DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_VALOR_DESCONTO.AsCurrency);
  finally
    if (Registro <> nil) and (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.RecordCount > 0) then
    begin
      DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.GotoBookmark(Registro);
      DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.FreeBookmark(Registro);
    end;
    DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.EnableControls;
  end;

  DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_TOTAL_FINANCEIRO.AsCurrency := 0;
  registro := DMPedidoCompraNovo.fdqryLISTA_PAGAMENTO.GetBookmark;
  DMPedidoCompraNovo.fdqryLISTA_PAGAMENTO.DisableControls;
  try
    DMPedidoCompraNovo.fdqryLISTA_PAGAMENTO.First;
    while not(DMPedidoCompraNovo.fdqryLISTA_PAGAMENTO.Eof) do
    begin
      DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_TOTAL_FINANCEIRO.AsCurrency := (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_TOTAL_FINANCEIRO.AsCurrency
                                                      + DMPedidoCompraNovo.fdqryLISTA_PAGAMENTOPAG_VALOR.AsCurrency);

      DMPedidoCompraNovo.fdqryLISTA_PAGAMENTO.Next;
    end;
  finally
    if (Registro <> nil) and (DMPedidoCompraNovo.fdqryLISTA_PAGAMENTO.RecordCount > 0) then
    begin
      DMPedidoCompraNovo.fdqryLISTA_PAGAMENTO.GotoBookmark(Registro);
      DMPedidoCompraNovo.fdqryLISTA_PAGAMENTO.FreeBookmark(Registro);
    end;
    DMPedidoCompraNovo.fdqryLISTA_PAGAMENTO.EnableControls;
  end;
end;

procedure CalcularValorPedidoCompra(Acao: string);
begin
  if ((Acao = 'I') or (Acao = 'A') or (Acao = 'R')) then
  begin
    // Calcular Valor Pedido
    UClassPedidoCompraNovo.OnCalcFields();
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_VALOR_PEDIDO.AsCurrency := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_TOTAL_PEDIDO.AsCurrency;
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_VALOR_RECEBIDO.AsCurrency := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_TOTAL_RECEBIDO.AsCurrency;

    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_PESO_BRUTO.AsCurrency      := TGlobal.GetInstance.Arredondar(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_PESO_BRUTO.AsCurrency, 2);
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_PESO_LIQUIDO.AsCurrency    := TGlobal.GetInstance.Arredondar(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_PESO_LIQUIDO.AsCurrency, 2);
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_METRAGEM_CUBICA.AsCurrency := TGlobal.GetInstance.Arredondar(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_METRAGEM_CUBICA.AsCurrency, 2);
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_VOLUME.AsCurrency          := TGlobal.GetInstance.Arredondar(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAFC_VOLUME.AsCurrency, 2);

    // Custo Total
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_CUSTO_TOTAL.AsCurrency := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_VALOR_RECEBIDO.AsCurrency +
                                                                      DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_CUSTO_ADICIONAL.AsCurrency;
  end;
end;

procedure AtualizarCargaPedido(pPedido, pCarga, pOrdem: Integer; pStatus: string; pTransacao: TFDTransaction);
// Pedidos FATURADOS ou CANCELADOS alterar apenas carga
var
  QueryAlterarItens: TFDQuery;
begin
  QueryAlterarItens := TFDQuery.Create(nil);
  try
    QueryAlterarItens.Connection := DMBase.fdconBase;
    QueryAlterarItens.Transaction := pTransacao;
    QueryAlterarItens.SQL.Clear;
    QueryAlterarItens.SQL.Add(' update TB_PEDIDO_COMPRA set                 ');
    QueryAlterarItens.SQL.Add('     PDC_STATUS = :PDC_STATUS,               ');
    QueryAlterarItens.SQL.Add('     PDC_CARGA = :PDC_CARGA,                 ');
    QueryAlterarItens.SQL.Add('     PDC_CARGA_ORDEM = :PDC_CARGA_ORDEM      ');
    QueryAlterarItens.SQL.Add(' where (PDC_EMPRESA = :PDC_EMPRESA) and      ');
    QueryAlterarItens.SQL.Add('       (PDC_ID = :PDC_ID)                    ');
    QueryAlterarItens.ParamByName('PDC_STATUS').AsString         := pStatus;
    if (pCarga > 0) then
      QueryAlterarItens.ParamByName('PDC_CARGA').AsInteger         := pCarga
    else
      QueryAlterarItens.ParamByName('PDC_CARGA').Clear;

    if (pOrdem > 0) then
      QueryAlterarItens.ParamByName('PDC_CARGA_ORDEM').AsInteger         := pOrdem
    else
      QueryAlterarItens.ParamByName('PDC_CARGA_ORDEM').Clear;

    QueryAlterarItens.ParamByName('PDC_EMPRESA').AsInteger       := TGlobal.GetInstance.EmpId;
    QueryAlterarItens.ParamByName('PDC_ID').AsInteger            := pPedido;
    QueryAlterarItens.ExecSQL;
    QueryAlterarItens.Close;
  finally
    FreeAndNil(QueryAlterarItens);
  end;
end;

// Itens
procedure AbrirQueryListaItens(pAberturaItem: TParametro);
begin
  DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.Close;
  DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.ParamByName('pdci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.ParamByName('pdci_pedido_compra').AsInteger := pAberturaItem.pInteger01;
  DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.Open();
end;


procedure FecharQueryListaItens();
begin
   DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.Close;
end;

procedure FinalizarCadastroItem(Botao, Acao: string);
var
  mensagem: string;
  vPedidoID, vDescPedido: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vPedidoID   := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString;
    vDescPedido := 'Item: ' + DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsString + ' - ' + DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_DESCRICAO.AsString;
    if (Acao = 'V') or (Acao = 'A') or (Acao = 'I') then
    begin
      // Calcular totais Bordero
      if (Acao <> 'V') then
      begin
        UClassPedidoCompraNovo.CalcularValorPedidoCompraItem(Acao);
        if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsCurrency = 0) then
          DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_STATUS.AsString := 'A'
        else
        if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsCurrency < DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsCurrency ) then
          DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_STATUS.AsString := 'P'
        else
        if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsCurrency >= DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsCurrency) then
          DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_STATUS.AsString := 'R';

        // validar casas decimais da unidade de medida
        UClassUnidadeMedida.ValidarCasasDecimais(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_UNIDADE.AsString, DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat);
        UClassUnidadeMedida.ValidarCasasDecimais(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_UNIDADE.AsString, DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsFloat);

      end;
      if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEM.State in [dsEdit, dsInsert]) then
        DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEM.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Nota Fiscal
      DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEM.Delete;
    end;
    // Auditar se Estiver Alterando OS e Ação do Item for diferente de Visualizar
    if (vAcaoManutencao = 'A') and (Acao <> 'V') then
    begin
      QryItemNovo := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEM;
      UClassAuditoria.AuditarQuery('TB_PEDIDO_COMPRA', 'PEDIDO COMPRA ITEM', vPedidoID, vDescPedido, Acao, getNow, QryItemAnterior, QryItemNovo, TFDTransaction(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction), TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEM.State in [dsEdit, dsInsert]) then
      DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEM.Cancel;
  end;
  DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEM.Close;
end;

procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
begin
  DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEM.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryItem(pAbertura);

    // 2 - Incluir o novo registro
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEM.Insert;

    // 3 - Buscar o ultimo sequencial
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PEDIDO_COMPRA.AsInteger := pAbertura.pInteger01;
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_SEQUENCIA.AsInteger := UClassPedidoCompraNovo.SequencialPedidoCompraItem(pAbertura.pInteger01);

    // 4 - Preecher os campos chave
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_STATUS.AsString         := 'A';
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsInteger := 0;
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsInteger    := 0;
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsFloat  := 0;
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UN_RECEBIDO.AsFloat  := 0;
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_ST.AsFloat           := 0;
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_IPI.AsFloat          := 0;
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_PEDIDO.AsFloat       := 0;
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_RECEBIDO.AsFloat     := 0;
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UN_RECEBIDO.AsFloat  := 0;
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_DESCONTO.AsFloat           := 0;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEM.Edit;

    // Copiar Query para Auditar
    QryItemAnterior := TFDQuery.Create(nil);
    QryItemAnterior.Connection := DMBase.fdconBase;
    QryItemAnterior.Transaction := TFDTransaction(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction);
    QryItemAnterior.Close;
    QryItemAnterior.SQL.Clear;
    QryItemAnterior.SQL.Text := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEM.SQL.Text;
    QryItemAnterior.ParamByName('pdci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryItemAnterior.ParamByName('pdci_pedido_compra').AsInteger := pAbertura.pInteger01;
    QryItemAnterior.ParamByName('pdci_sequencia').AsInteger := pAbertura.pInteger02;
    QryItemAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
  end;
end;

procedure AbrirQueryItem(pAbertura: TParametro);
begin
  DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEM.Transaction := TFDTransaction(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction);
  // Abrir Query para manutenção do Item Nf
  DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEM.Close;
  DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEM.ParamByName('pdci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEM.ParamByName('pdci_pedido_compra').AsInteger := pAbertura.pInteger01;
  DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEM.ParamByName('pdci_sequencia').AsInteger := pAbertura.pInteger02;
  DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEM.Open;
end;

function SequencialPedidoCompraItem(pNotaFiscal: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := TFDTransaction(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction);
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_pedido_compra_item.pdci_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_pedido_compra_item                                                   ');
    Query.SQL.Add('where                                                                              ');
    Query.SQL.Add('  (tb_pedido_compra_item.pdci_empresa = :pdci_empresa) and                     ');
    Query.SQL.Add('  (tb_pedido_compra_item.pdci_pedido_compra = :pdci_pedido_compra) ');
    Query.ParamByName('pdci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pdci_pedido_compra').AsInteger := pNotaFiscal;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure ExcluirPedidoCompraItem(pPedidoCompra: integer; pQtdeZerada: Boolean  = False);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := TFDTransaction(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction);

    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_pedido_compra_item               ');
    Query.SQL.Add(' where (pdci_empresa = :pdci_empresa) and        ');
    Query.SQL.Add('      (pdci_pedido_compra = :pdci_pedido_compra) ');
    if (pQtdeZerada) then
      Query.SQL.Add('  and (coalesce(pdci_quantidade, 0) = 0)    ');

    Query.ParamByName('pdci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pdci_pedido_compra').AsInteger := pPedidoCompra;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CalcularValorUnitario();
begin
  // Calcular Valor unitario
  if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat > 0) then
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsCurrency := TGlobal.GetInstance.Arredondar(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_PEDIDO.AsFloat
                                                                                                             / DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat, 4);
end;

procedure CalcularValorUnitarioRecebido();
begin
  // Calcular Valor unitario
  if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsFloat > 0) then
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UN_RECEBIDO.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_RECEBIDO.AsFloat
                                                                                                               - DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_IPI.AsFloat
                                                                                                               - DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_ST.AsFloat
                                                                                                               + DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_DESCONTO.AsFloat)
                                                                                                             / DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsFloat, 4);
end;

procedure CalcularValorPedidoCompraItem(Acao: string);
begin
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    // Calcular Valor Produtos ou SubTotal (Qtde * Unitário)
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_PEDIDO.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat
                                                                                                            * DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsFloat), 2);
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_RECEBIDO.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsFloat
                                                                                                             * DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UN_RECEBIDO.AsFloat)
                                                                                                             - DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_DESCONTO.AsFloat
                                                                                                             + DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_IPI.AsFloat
                                                                                                             + DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_ST.AsFloat, 2);

//    Comentado por Diego 27-09-2016 ao fazer Fator de cnversão
//    if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency > 0) then
//    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency := TGlobal.GetInstance.Arredondar(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsCurrency * DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_CAIXA_MASTER.AsCurrency, 4);


    // Calcular Qtde que irá movimentar o estoque
    // Se ainda não foi recebido utiliza Qtde Pedido
    if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime > 0) then
    begin
      // Se fator de conversão for Multiplicar
      if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_FATOR_CONVERSAO.AsString = 'M') then
        DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsFloat := (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsFloat
                                                                                    * DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_CONVERSAO.AsFloat)
      else // Se for Dividir
      if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_FATOR_CONVERSAO.AsString = 'D') then
        DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsFloat := (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsFloat
                                                                                    / DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_CONVERSAO.AsFloat)
      else
        DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsFloat := (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsFloat);
    end
    else
    begin
      // Se fator de conversão for Multiplicar
      if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_FATOR_CONVERSAO.AsString = 'M') then
        DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsFloat := (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat
                                                                                    * DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_CONVERSAO.AsFloat)
      else // Se for Dividir
      if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_FATOR_CONVERSAO.AsString = 'D') then
        DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsFloat := (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat
                                                                                    / DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_CONVERSAO.AsFloat)
      else
        DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsFloat := (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat);

    end;
    try
      if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_TIPO_PRODUTO.AsString = 'B') then
      begin
        if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VOLUME_ITEM.AsInteger <= 0) then
          DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VOLUME_ITEM.AsInteger := 1;
      end
      else
      begin
        SetRoundMode(rmUp);
        if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_FATOR_VOLUME.AsString = 'D') and (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VOLUME.AsInteger > 0) then
          DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VOLUME_ITEM.AsInteger := Round(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat / DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VOLUME.AsInteger)
        else
        if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_FATOR_VOLUME.AsString = 'M') and (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VOLUME.AsInteger > 0) then
          DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VOLUME_ITEM.AsInteger := Round(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat * DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VOLUME.AsInteger)
        else
          DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VOLUME_ITEM.AsInteger := Round(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat);
      end;
    finally
      SetRoundMode(rmNearest);
    end;
  end;
end;

function VerificaExistenciaProduto(pPedidoCompra, pProduto, pSeq: Integer; pUn: string; pVariacao: integer = 0): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := TFDTransaction(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction);
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select first 1 tb_pedido_compra_item.pdci_produto                 ');
    Query.SQL.Add('from tb_pedido_compra_item                                        ');
    Query.SQL.Add('where                                                             ');
    Query.SQL.Add('      (tb_pedido_compra_item.pdci_empresa = :pdci_empresa)        ');
    Query.SQL.Add('   and (tb_pedido_compra_item.pdci_pedido_compra = :pdci_pedido_compra) ');
    Query.SQL.Add('   and (tb_pedido_compra_item.pdci_produto = :pdci_produto)        ');
    Query.SQL.Add('   and (tb_pedido_compra_item.pdci_unidade = :pdci_unidade)        ');
    Query.SQL.Add('   and (tb_pedido_compra_item.pdci_sequencia <> :pdci_sequencia)   ');

    if (pVariacao > 0) then
    begin
      Query.SQL.Add('   and (tb_pedido_compra_item.pdci_variacao = :pdci_variacao)        ');
      Query.ParamByName('pdci_variacao').AsInteger   := pVariacao;
    end;

    Query.ParamByName('pdci_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pdci_pedido_compra').AsInteger := pPedidoCompra;
    Query.ParamByName('pdci_produto').AsInteger   := pProduto;
    Query.ParamByName('pdci_unidade').AsString    := pUn;
    Query.ParamByName('pdci_sequencia').AsInteger := pSeq;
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

// Importar Catalogo
procedure AbrirQueryLookupImportarProdutos();
begin
  UClassProdGrupo.AbrirQueryLista;
  UClassProdMarca.AbrirQueryLista;
end;

procedure FecharQueryLookupImportarProdutos();
begin
  UClassProdGrupo.FecharQueryLista;
  UClassProdMarca.FecharQueryLista;
end;

procedure ImportarProdutos(pGrupo, pMarca, pTipoEstoque, pOpcaoEstoque, pOpcaoQtde: Integer; pAcimaMinimo: Currency);
var
  vParametroAbertura: TParametro;
  vQtde: Currency;
  Query: TFDQuery;
  function RetornarQuantidadeCompra(pEstoque, pEstoqueMinimo: Currency): Integer;
  begin
    vQtde := 0;
    // 0 - QTDE ZERADA  1 - ATENDER AO MINIMO  2 - ZERAR O ESTOQUE
    if (pOpcaoEstoque = 2) then
      pEstoqueMinimo := 0;

    if (pOpcaoQtde > 0) then
    begin
      vQtde := Round(((pEstoqueMinimo - pEstoque)
                 + (pEstoqueMinimo * (pAcimaMinimo / 100)))) ;
    end;
    if (vQtde < 0) then
      vQtde := 0;

    Result := Round(vQtde);
  end;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := TFDTransaction(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction);
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                  ');
    Query.SQL.Add('     tb_produto.prd_id,                                  ');
    Query.SQL.Add('     tb_produto.prd_tipo_produto,                        ');
    Query.SQL.Add('     tb_produto.prd_descricao,                           ');
    Query.SQL.Add('     tb_produto.prd_referencia,                          ');
    Query.SQL.Add('     tb_produto.prd_un_compra,                           ');
    Query.SQL.Add('     tb_produto.prd_preco_custo,                         ');
    Query.SQL.Add('     tb_produto.prd_referencia,                          ');
    Query.SQL.Add('     coalesce(tb_produto.prd_estoque_minimo_nf, 0) as prd_estoque_minimo_nf, ');
    Query.SQL.Add('     coalesce(tb_produto.prd_estoque_minimo, 0) as prd_estoque_minimo,        ');
    Query.SQL.Add('     (select coalesce (produto_estoque, 0) from sp_produto_estoque (:prd_empresa, tb_produto.prd_id, current_date) ) as estoque_produto,      ');
    Query.SQL.Add('     (select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (:prd_empresa, tb_produto.prd_id, current_date) ) as estoque_produto_nf ');
    Query.SQL.Add(' from tb_produto                                        ');
    Query.SQL.Add(' where                                                  ');
    Query.SQL.Add('       ( (coalesce(tb_produto.prd_empresa, 0) = 0) or (tb_produto.prd_empresa = :prd_empresa))  and                                                 ');
    Query.SQL.Add('       (tb_produto.prd_status <> ''I'')  and                                                 ');
    Query.SQL.Add('       (tb_produto.prd_tipo_produto <> ''S'') and (tb_produto.prd_tipo_produto <> ''U'') and (tb_produto.prd_tipo_produto <> ''M'') ');
    if (pGrupo > 0) then
      Query.SQL.Add('       and (tb_produto.prd_grupo = ' + IntToStr(pGrupo) + ')');
    if (pMarca > 0) then
      Query.SQL.Add('       and (tb_produto.prd_marca = ' + IntToStr(pMarca) + ')');

    if (pOpcaoEstoque =1) then  // 0 - Todos  1 - Abaixo do minimo 2 - Estoque negativo
    begin
      if (pTipoEstoque = 0) then // 0 - LOJA  1 - DEPOSITO
        Query.SQL.Add('       and ((select coalesce (produto_estoque, 0) from sp_produto_estoque (:prd_empresa, tb_produto.prd_id, current_date) ) < tb_produto.prd_estoque_minimo) ')
      else
        Query.SQL.Add('       and ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (:prd_empresa, tb_produto.prd_id, current_date) ) < tb_produto.prd_estoque_minimo_nf) ');
    end
    else
    if (pOpcaoEstoque = 2) then  // 0 - Todos  1 - Abaixo do minimo 2 - Estoque negativo
    begin
      if (pTipoEstoque = 0) then // 0 - LOJA  1 - DEPOSITO
        Query.SQL.Add('       and ((select coalesce (produto_estoque, 0) from sp_produto_estoque (:prd_empresa, tb_produto.prd_id, current_date) ) < 0) ')
      else
        Query.SQL.Add('       and ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (:prd_empresa, tb_produto.prd_id, current_date) ) < 0) ');
    end;
    Query.SQL.Add(' order by prd_descricao ');
    Query.ParamByName('prd_empresa').Asinteger := Tglobal.GetInstance.EmpId;
    Query.Open();

    // Preencher Parametro Abertura para Abrir Query Item
    vParametroAbertura.pInteger01 := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
    Query.First;
    while not(Query.Eof) do
    begin
      // Incluir Item Pedido de Compra
      UClassPedidoCompraNovo.IniciarCadastroItem('I', vParametroAbertura);
      DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger         := Query.FieldByName('prd_id').AsInteger;
      DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_DESCRICAO.AsString        := Query.FieldByName('prd_descricao').AsString;
      DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsCurrency := Query.FieldByName('prd_preco_custo').AsCurrency;
      DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_UNIDADE.AsString          := Query.FieldByName('prd_un_compra').AsString;
      DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_REFERENCIA.AsString       := Query.FieldByName('prd_referencia').AsString;
      DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_TIPO_PRODUTO.AsString     := Query.FieldByName('prd_tipo_produto').AsString;

      if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_CAIXA_MASTER.AsCurrency  > 1) then
      begin
        DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_FATOR_CONVERSAO.AsString   := 'M';
        DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_CONVERSAO.AsCurrency  := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_CAIXA_MASTER.AsCurrency;
      end;
      if (pTipoEstoque = 0) then // 0 - LOJA  1 - DEPOSITO
        DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat        := RetornarQuantidadeCompra(Query.FieldByName('estoque_produto').AsCurrency, Query.FieldByName('prd_estoque_minimo').AsCurrency)
      else
        DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat        := RetornarQuantidadeCompra(Query.FieldByName('estoque_produto_nf').AsCurrency, Query.FieldByName('prd_estoque_minimo_nf').AsCurrency);
      UClassPedidoCompraNovo.FinalizarCadastroItem('CON', 'I');

      Query.Next;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ImportarProdutosSugestao(pGrupo, pMarca, pTipoEstoque, pOpcaoEstoque, pOpcaoQtde, pFornecedor, pDias: Integer);
var
  vParametroAbertura: TParametro;
  vQtde: Currency;
  Query: TFDQuery;
  Incluir: String;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := TFDTransaction(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction);
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select ');
    Query.SQL.Add('prd_empresa, ');
    Query.SQL.Add('prd_id, ');
    Query.SQL.Add('prd_codigo, ');
    Query.SQL.Add('prd_referencia, ');
    Query.SQL.Add('prd_tipo_produto, ');
    Query.SQL.Add('prd_descricao, ');
    Query.SQL.Add('prd_un_venda, ');
    Query.SQL.Add('prd_un_compra, ');
    Query.SQL.Add('prd_preco_custo, ');
    Query.SQL.Add('prd_preco_venda, ');
    Query.SQL.Add('total_vendido_inventariado,' );
    Query.SQL.Add('estoque_inventariado_atual  , ');
    Query.SQL.Add('(estoque_inventariado_atual - coalesce(total_vendido_inventariado, 0)) * -1  a_comprar_inventariado, ');
    Query.SQL.Add('prd_preco_custo * ((estoque_inventariado_atual - coalesce(total_vendido_inventariado, 0)) * -1) total_custo_inventariado,  ');
    Query.SQL.Add('total_vendido_contabil, ');
    Query.SQL.Add('estoque_contabil_atual, ');
    Query.SQL.Add('(estoque_contabil_atual - coalesce(total_vendido_contabil, 0)) * -1  a_comprar_contabil,  ');
    Query.SQL.Add('prd_preco_custo * ( (estoque_contabil_atual - coalesce(total_vendido_contabil, 0)) * -1) total_custo_contabil  ');
    Query.SQL.Add('from (  ');
    Query.SQL.Add('with vendas_inventario as (  ');
    Query.SQL.Add('select  ');
    Query.SQL.Add('p.prd_empresa,  ');
    Query.SQL.Add('p.prd_id, ');
    Query.SQL.Add('p.prd_codigo, ');
    Query.SQL.Add('p.prd_referencia, ');
    Query.SQL.Add('p.prd_tipo_produto, ');
    Query.SQL.Add('p.prd_descricao, ');
    Query.SQL.Add('p.prd_un_venda, ');
    Query.SQL.Add('p.prd_un_compra, ');
    Query.SQL.Add('p.prd_preco_custo, ');
    Query.SQL.Add('p.prd_preco_venda, ');
    Query.SQL.Add('sum(pvi.pevi_qtde_estoque) as total_vendido ');
    Query.SQL.Add(' from tb_produto p ');
    Query.SQL.Add(' inner join tb_produto_custo on p.prd_id = tb_produto_custo.prdc_produto and prdc_fornecedor = :fornecedor ');
    Query.SQL.Add(' left join tb_pedido_venda_item pvi on pvi.pevi_produto = p.prd_id  and :prd_empresa = pvi.pevi_empresa ');
    Query.SQL.Add(' left join tb_pedido_venda pv on pv.pev_empresa = pvi.pevi_empresa and pv.pev_id = pvi.pevi_pedido_venda ');
    Query.SQL.Add(' where pv.pev_dt_faturamento between current_date - cast(:dias as int) and current_date ');
    Query.SQL.Add(' group by 1,2,3,4, 5, 6, 7, 8, 9, 10), ');
    Query.SQL.Add('vendas_contabil as ( ');
    Query.SQL.Add('select ');
    Query.SQL.Add('pp.prd_empresa, ');
    Query.SQL.Add('pp.prd_id, ');
    Query.SQL.Add('pp.prd_codigo, ');
    Query.SQL.Add('pp.prd_referencia, ');
    Query.SQL.Add('pp.prd_tipo_produto, ');
    Query.SQL.Add('pp.prd_descricao, ');
    Query.SQL.Add('pp.prd_un_venda, ');
    Query.SQL.Add('pp.prd_un_compra, ');
    Query.SQL.Add('pp.prd_preco_custo, ');
    Query.SQL.Add('pp.prd_preco_venda, ');
    Query.SQL.Add('sum(nfi.nfi_qtde_estoque) as total_vendido ');
    Query.SQL.Add(' from tb_produto pp ');
    Query.SQL.Add(' inner join tb_produto_custo on pp.prd_id = tb_produto_custo.prdc_produto and prdc_fornecedor = :fornecedor ');
    Query.SQL.Add(' left join tb_nota_fiscal_item nfi on nfi.nfi_produto = pp.prd_id  and :prd_empresa = nfi.nfi_empresa ');
    Query.SQL.Add(' left join tb_nota_fiscal nf on nf.nf_empresa = nfi.nfi_empresa and nf.nf_id = nfi.nfi_nota_fiscal ');
    Query.SQL.Add(' where nf.nf_entrada_saida = ''S'' and nf.nf_dt_emissao between current_date - cast(:dias as int) and current_date ');
    Query.SQL.Add(' group by 1,2,3,4, 5, 6, 7, 8,9, 10) ');
    Query.SQL.Add(' select ');
    Query.SQL.Add(' pro.prd_empresa, ');
    Query.SQL.Add(' pro.prd_id, ');
    Query.SQL.Add(' pro.prd_codigo, ');
    Query.SQL.Add(' pro.prd_referencia, ');
    Query.SQL.Add(' pro.prd_tipo_produto, ');
    Query.SQL.Add(' pro.prd_descricao, ');
    Query.SQL.Add(' pro.prd_un_venda, ');
    Query.SQL.Add(' pro.prd_un_compra, ');
    Query.SQL.Add(' pro.prd_preco_custo, ');
    Query.SQL.Add(' pro.prd_preco_venda, ');
    Query.SQL.Add(' vendas_inventario.total_vendido as total_vendido_inventariado, ');
    Query.SQL.Add(' vendas_contabil.total_vendido as total_vendido_contabil , ');
    Query.SQL.Add(' (select PRODUTO_ESTOQUE from sp_produto_estoque(:prd_empresa, pro.prd_id, current_date)) as estoque_inventariado_atual, ');
    Query.SQL.Add(' (select PRODUTO_ESTOQUE from sp_produto_estoque_nf(:prd_empresa, pro.prd_id, current_date)) as estoque_contabil_atual ');
    Query.SQL.Add(' from tb_produto pro ');
    Query.SQL.Add(' inner join vendas_inventario on vendas_inventario.prd_id = pro.prd_id ');
    Query.SQL.Add(' left join vendas_contabil on vendas_contabil.prd_id = pro.prd_id  ');
    Query.SQL.Add(' where   iif(:fornecedor > 0 , pro.prd_id in  (select prdc_produto from tb_produto_custo where prdc_fornecedor = :fornecedor), pro.prd_id > 0 ) ');
    Query.SQL.Add('  and ');
    Query.SQL.Add('                 (                                                         ');
    Query.SQL.Add('                   ((coalesce(:grupo, 0) > 0) and (pro.prd_grupo = :grupo)) ');
    Query.SQL.Add('                   or ');
    Query.SQL.Add('                   ((coalesce(:grupo, 0) = 0) and (coalesce(pro.prd_grupo, 0) >= 0)) ');
    Query.SQL.Add('                 )  ');
    Query.SQL.Add('  and ');
    Query.SQL.Add('                 (                                                         ');
    Query.SQL.Add('                   ((coalesce(:subgrupo, 0) > 0) and (pro.prd_subgrupo = :subgrupo)) ');
    Query.SQL.Add('                   or ');
    Query.SQL.Add('                   ((coalesce(:subgrupo, 0) = 0) and (coalesce(pro.prd_subgrupo, 0) >= 0)) ');
    Query.SQL.Add('                 ) ');
    Query.SQL.Add('     and ');
    Query.SQL.Add('                 (                                                         ');
    Query.SQL.Add('                   ((coalesce(:marca, 0) > 0) and (pro.prd_marca = :marca)) ');
    Query.SQL.Add('                   or ');
    Query.SQL.Add('                   ((coalesce(:marca, 0) = 0) and (coalesce(pro.prd_marca, 0) >= 0)) ');
    Query.SQL.Add('                 ) ');
    Query.SQL.Add(' ) ');
    Query.SQL.Add(' where  (estoque_inventariado_atual - coalesce(total_vendido_inventariado, 0)) < 0  or ');
    Query.SQL.Add(' (estoque_contabil_atual - coalesce(total_vendido_contabil, 0)) < 0 ');

    Query.ParamByName('prd_empresa').Asinteger := Tglobal.GetInstance.EmpId;
    Query.ParamByName('dias').value := pDias;
    Query.ParamByName('fornecedor').value := pFornecedor;
    Query.ParamByName('grupo').value := pGrupo;
    Query.ParamByName('subgrupo').value := 0;
    Query.ParamByName('marca').value := pMarca;

    Query.Open();

    // Preencher Parametro Abertura para Abrir Query Item
    vParametroAbertura.pInteger01 := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
    Query.First;
    while not(Query.Eof) do
    begin
      // Incluir Item Pedido de Compra
      incluir := 'S';

      if (pTipoEstoque = 0) and (Query.FieldByName('a_comprar_inventariado').asFloat <= 0) then
      Incluir:= 'N';

      if (pTipoEstoque = 1) and (Query.FieldByName('a_comprar_contabil').asFloat <= 0) then
      Incluir:= 'N';

      if incluir = 'S' then
      begin
          UClassPedidoCompraNovo.IniciarCadastroItem('I', vParametroAbertura);
          DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger         := Query.FieldByName('prd_id').AsInteger;
          DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsCurrency := Query.FieldByName('prd_preco_custo').AsCurrency;
          DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_UNIDADE.AsString          := Query.FieldByName('prd_un_compra').AsString;
          DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_REFERENCIA.AsString       := Query.FieldByName('prd_referencia').AsString;
          DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_TIPO_PRODUTO.AsString     := Query.FieldByName('prd_tipo_produto').AsString;

          if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_CAIXA_MASTER.AsCurrency  > 1) then
          begin
            DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_FATOR_CONVERSAO.AsString   := 'M';
            DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_CONVERSAO.AsCurrency  := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_CAIXA_MASTER.AsCurrency;
          end;

          if (pTipoEstoque = 0) then // 0 - LOJA  1 - DEPOSITO
            begin
            DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat        := Query.FieldByName('a_comprar_inventariado').asFloat  ;
            DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_DESCRICAO.AsString        := Query.FieldByName('prd_descricao').AsString + ' (' + Query.FieldByName('a_comprar_inventariado').AsString + ')' ;
            end
          else
            begin
            DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat        := Query.FieldByName('a_comprar_contabil').asFloat;
            DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_DESCRICAO.AsString        := Query.FieldByName('prd_descricao').AsString + ' (' + Query.FieldByName('a_comprar_contabil').AsString + ')' ;
            end;

          UClassPedidoCompraNovo.FinalizarCadastroItem('CON', 'I');
      end;
      Query.Next;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure GerarPedidoCompraSugestao();
var
  vParametroAbertura: TParametro;
begin

  vParametroAbertura.pInteger01 := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;

  DMProduto.fdqryLISTA_PRODUTO_ANALISE.Filtered := False;
  DMProduto.fdqryLISTA_PRODUTO_ANALISE.Filter := 'prd_selecionado = ''S''';
  DMProduto.fdqryLISTA_PRODUTO_ANALISE.Filtered := True;
  try
    DMProduto.fdqryLISTA_PRODUTO_ANALISE.First;
    while not(DMProduto.fdqryLISTA_PRODUTO_ANALISE.Eof) do
    begin
      if (DMProduto.fdqryLISTA_PRODUTO_ANALISEFC_QTDE_COMPRAR.AsCurrency > 0) or (DMProduto.fdqryLISTA_PRODUTO_ANALISEFC_QTDE_DIGITADA.AsCurrency > 0) then
      begin

          UClassPedidoCompraNovo.IniciarCadastroItem('I', vParametroAbertura);
          DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger         := DMProduto.fdqryLISTA_PRODUTO_ANALISEPRD_ID.AsInteger;
          DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_DESCRICAO.AsString        := DMProduto.fdqryLISTA_PRODUTO_ANALISEPRD_descricao.AsString ;
          DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsCurrency := DMProduto.fdqryLISTA_PRODUTO_ANALISEPRD_preco_custo.AsCurrency;
          DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_UNIDADE.AsString          := DMProduto.fdqryLISTA_PRODUTO_ANALISEPRD_un_compra.AsString;
          DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_REFERENCIA.AsString       := DMProduto.fdqryLISTA_PRODUTO_ANALISEPRD_referencia.AsString;
          DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_TIPO_PRODUTO.AsString     := DMProduto.fdqryLISTA_PRODUTO_ANALISEPRD_tipo_produto.AsString;
          DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat        := iif((DMProduto.fdqryLISTA_PRODUTO_ANALISEFC_QTDE_DIGITADA.AsCurrency > 0), DMProduto.fdqryLISTA_PRODUTO_ANALISEFC_QTDE_DIGITADA.AsCurrency, DMProduto.fdqryLISTA_PRODUTO_ANALISEFC_QTDE_COMPRAR.AsCurrency);

          UClassPedidoCompraNovo.FinalizarCadastroItem('CON', 'I');
      end;
      DMProduto.fdqryLISTA_PRODUTO_ANALISE.Next;
    end;
  finally
    DMProduto.fdqryLISTA_PRODUTO_ANALISE.Filtered := False;
  end;

end;


function VerificaProdutosImportado(pPedidoCompra, pCatalogo: integer): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := TFDTransaction(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction);
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select first 1 tb_pedido_compra_item.pdci_catalogo                        ');
    Query.SQL.Add('from tb_pedido_compra_item                                               ');
    Query.SQL.Add('where                                                                    ');
    Query.SQL.Add('      (tb_pedido_compra_item.pdci_empresa = :pdci_empresa)               ');
    Query.SQL.Add('   and (tb_pedido_compra_item.pdci_pedido_compra = :pdci_pedido_compra)  ');
    Query.SQL.Add('   and (tb_pedido_compra_item.pdci_catalogo = :pdci_catalogo)            ');
    Query.ParamByName('pdci_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pdci_pedido_compra').AsInteger := pPedidoCompra;
    Query.ParamByName('pdci_catalogo').AsInteger  := pCatalogo;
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

// Impressao e envio Pedido Compra
procedure AbrirQueryRelPedidoCompra(pPedidoCompra: Integer; pCarga: integer = 0);
var
  SqlPadrao: String;
begin
  DMPedidoCompraNovo.fdqryIMP_PEDIDO_COMPRA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoCompraNovo.fdqryIMP_PEDIDO_COMPRA);
  DMPedidoCompraNovo.fdqryIMP_PEDIDO_COMPRA.SQL.Clear;
  DMPedidoCompraNovo.fdqryIMP_PEDIDO_COMPRA.SQL.Add(SqlPadrao);
  DMPedidoCompraNovo.fdqryIMP_PEDIDO_COMPRA.SQL.Add(' where (tb_pedido_compra.pdc_empresa = :pdc_empresa)');
  if (pCarga > 0) then
    DMPedidoCompraNovo.fdqryIMP_PEDIDO_COMPRA.SQL.Add(' and (tb_pedido_compra.pdc_carga = :pdc_carga)')
  else
    DMPedidoCompraNovo.fdqryIMP_PEDIDO_COMPRA.SQL.Add(' and (tb_pedido_compra.pdc_id = :pdc_id)');
  DMPedidoCompraNovo.fdqryIMP_PEDIDO_COMPRA.SQL.Add(' order by tb_pedido_compra.pdc_id');

  DMPedidoCompraNovo.fdqryIMP_PEDIDO_COMPRA.ParamByName('pdc_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
  if (pCarga > 0) then
    DMPedidoCompraNovo.fdqryIMP_PEDIDO_COMPRA.ParamByName('pdc_carga').AsInteger := pCarga
  else
    DMPedidoCompraNovo.fdqryIMP_PEDIDO_COMPRA.ParamByName('pdc_id').AsInteger := pPedidoCompra;



  DMPedidoCompraNovo.fdqryIMP_PEDIDO_COMPRA.Open;


  DMPedidoCompraNovo.fdqryIMP_PEDIDO_COMPRA_ITEM.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoCompraNovo.fdqryIMP_PEDIDO_COMPRA_ITEM);
  DMPedidoCompraNovo.fdqryIMP_PEDIDO_COMPRA_ITEM.SQL.Clear;
  DMPedidoCompraNovo.fdqryIMP_PEDIDO_COMPRA_ITEM.SQL.Add(SqlPadrao);

  DMPedidoCompraNovo.fdqryIMP_PEDIDO_COMPRA_ITEM.SQL.Add(' where (tb_pedido_compra_item.pdci_empresa = :pdci_empresa)');
  if (pCarga > 0) then
    DMPedidoCompraNovo.fdqryIMP_PEDIDO_COMPRA_ITEM.SQL.Add(' and (tb_pedido_compra.pdc_carga = :pdc_carga)')
  else
    DMPedidoCompraNovo.fdqryIMP_PEDIDO_COMPRA_ITEM.SQL.Add(' and (tb_pedido_compra_item.pdci_pedido_compra = :pdci_pedido_compra)');
  DMPedidoCompraNovo.fdqryIMP_PEDIDO_COMPRA_ITEM.SQL.Add(' order by tb_pedido_compra_item.pdci_pedido_compra, tb_pedido_compra_item.pdci_descricao');

  DMPedidoCompraNovo.fdqryIMP_PEDIDO_COMPRA_ITEM.ParamByName('pdci_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
  if (pCarga > 0) then
    DMPedidoCompraNovo.fdqryIMP_PEDIDO_COMPRA_ITEM.ParamByName('pdc_carga').AsInteger := pCarga
  else
    DMPedidoCompraNovo.fdqryIMP_PEDIDO_COMPRA_ITEM.ParamByName('pdci_pedido_compra').AsInteger := pPedidoCompra;



  DMPedidoCompraNovo.fdqryIMP_PEDIDO_COMPRA_ITEM.Open;
end;

procedure FecharQueryRelPedidoCompra;
begin
  DMPedidoCompraNovo.fdqryIMP_PEDIDO_COMPRA.Close;
  DMPedidoCompraNovo.fdqryIMP_PEDIDO_COMPRA_ITEM.Close;
end;

procedure GerarRelatorio(pPedidoCompra: Integer);
begin
  try
    UClassPedidoCompraNovo.MontarImpressao(pPedidoCompra);
    DMPedidoCompraNovo.frxrprtPedidoCompra.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure MontarImpressao(pPedidoCompra: Integer; pCarga: Integer = 0);
begin
  try
    UGeradorRelatorio.PrepararRelatorio(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_CONFPDCC_ARQUIVO_IMP_COMPRA.AsInteger, pPedidoCompra, 0, '', True, False, False, False, '', 1);

//    UClassPedidoCompraNovo.AbrirQueryRelPedidoCompra(pPedidoCompra, pCarga);
//    DMPedidoCompraNovo.frxrprtPedidoCompra.variables['vTituloRelatorio'] := QuotedStr('Pedido de Compra');
//    DMPedidoCompraNovo.frxrprtPedidoCompra.variables['vDescFiltros']     := QuotedStr('Pedido: ' + IntToStr(pPedidoCompra));
//    DMPedidoCompraNovo.frxrprtPedidoCompra.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
//    DMPedidoCompraNovo.frxrprtPedidoCompra.variables['vEndEmpresa1']     := QuotedStr(TGlobal.GetInstance.EmpEndereco);
//    DMPedidoCompraNovo.frxrprtPedidoCompra.variables['vEndEmpresa2']     := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
//                                                                '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
//                                                                '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure ExportarRelPDF(pPedidoCompra: Integer);
begin
  try
    // Verificar Existencia pasta PEDIDO DE COMPRA
    if (not (DirectoryExists(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_CONFPDCC_CAMINHO_PEDIDO_ENVIADO.AsString))) then
      raise Exception.Create('Pasta de Pedidos Enviados informada na configuração de Pedido de Compra não existe - VERIFIQUE');

    UGeradorRelatorio.PrepararRelatorio(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_CONFPDCC_ARQUIVO_IMP_COMPRA.AsInteger, pPedidoCompra, 0, '', True, False, False, False, '', 1);
    DMGeradorRelatorios.frxPDFExport1.FileName := 'Pedido-' + IntToStr(pPedidoCompra) + '.pdf';
    DMGeradorRelatorios.frxPDFExport1.DefaultPath := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_CONFPDCC_CAMINHO_PEDIDO_ENVIADO.AsString;
    DMGeradorRelatorios.frxPDFExport1.ShowDialog := False;
    DMGeradorRelatorios.frxPDFExport1.ShowProgress := False;
    DMGeradorRelatorios.frxPDFExport1.OverwritePrompt := False;
    DMGeradorRelatorios.frxPreview.Export(DMGeradorRelatorios.frxPDFExport1);

  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Exportar PDF: ' + E.Message);
    end;
  end;
end;

procedure EnviarPedidoEmail(pAssunto, pMensagem: string; pListaDestinatarios, pListaAnexos: TStringList);
begin
  try
    // Gerar e Salvar PDF
    UClassPedidoCompraNovo.ExportarRelPDF(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);
    // Enviar Email
    TGlobal.GetInstance.EnviarEmail(pAssunto, pMensagem, pListaAnexos, pListaDestinatarios);
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Enviar Email: ' + E.Message);
    end;
  end;
end;

procedure ImprimirPedidoCompra(pPedidoCompra: Integer; pCarga: Integer = 0);
begin
  UClassPedidoCompraNovo.MontarImpressao(pPedidoCompra, pCarga);
  DMPedidoCompraNovo.frxrprtPedidoCompra.ShowReport();
end;


procedure ImprimirPedidoCompraExcel(pPedidoCompra: Integer);
begin
  UClassPedidoCompraNovo.MontarImpressao(pPedidoCompra);
  DMPedidoCompraNovo.frxrprtPedidoCompra.ShowReport();
//  DMPedidoCompraNovo.frxrprtPedidoCompra.Export(DMPedidoCompraNovo.frxlsxprt1);
end;

//  Configuração Pedido Compra
procedure AbrirQueryConf();
begin
  UClassPedidoCompraNovo.AbrirQueryLookupsSit('A');

  DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_CONF.Close;
  DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_CONF.ParamByName('pdcc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_CONF.Open;
end;

procedure FecharQueryConf();
begin
  UClassSituacao.FecharQueryPesquisa;
  DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_CONF.Close;
end;

//  Configuração Pedido Compra
procedure AbrirQueryPesquisaSemNF();
begin
  DMPedidoCompraNovo.fdqryPESQUISA_PEDIDO_COMPRA_SEM_NOTA.Close;
  DMPedidoCompraNovo.fdqryPESQUISA_PEDIDO_COMPRA_SEM_NOTA.ParamByName('pdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompraNovo.fdqryPESQUISA_PEDIDO_COMPRA_SEM_NOTA.Open;
end;

procedure IniciarCadastroConf();
begin
  // Abrir Query Configuração
  UClassPedidoCompraNovo.AbrirQueryConf;
  // Se não encontrar registro inclui um registro de configuração
  if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_CONF.RecordCount = 0) then
  begin
    vAcaoConf := 'I';
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_CONF.Insert;
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_CONFPDCC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
  end
  else // Se encontrar coloca em edição
  begin
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_CONF.Edit;
    vAcaoConf := 'A';
    // Copiar Query para Auditar
    QryAnteriorConf := TFDQuery.Create(nil);
    QryAnteriorConf.Connection := DMBase.fdconBase;
    QryAnteriorConf.Transaction := DMPedidoCompraNovo.fdtrnsPedidoCompra;
    QryAnteriorConf.Close;
    QryAnteriorConf.SQL.Clear;
    QryAnteriorConf.SQL.Text := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_CONF.SQL.Text;
    QryAnteriorConf.ParamByName('pdcc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnteriorConf.Open;
  end;
end;

procedure FinalizarCadastroConf(Botao: string);
begin
  if (Botao = 'CON') then
  begin
    // Gravar Auditoria
    QryNovoConf := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_CONF;
    UClassAuditoria.AuditarQuery('TB_PEDIDO_COMPRA_CONF', 'PEDIDO COMPRA CONF', DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_CONFPDCC_EMPRESA.AsString, 'CONFIGURACAO PEDIDO COMPRA', vAcaoConf, getNow, QryAnteriorConf, QryNovoConf, DMPedidoCompraNovo.fdtrnsPedidoCompra, TGlobal.GetInstance.UsuId);
    // Gravar Pedido conf
    if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_CONF.State in [dsEdit, dsInsert]) then
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_CONF.Post;
    // Comitar e fechar Transação
    if (DMPedidoCompraNovo.fdtrnsPedidoCompra.Active) then
      DMPedidoCompraNovo.fdtrnsPedidoCompra.Commit;
  end
  else
  if (Botao = 'CAN') then
  begin
    if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_CONF.State in [dsEdit]) then
      DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_CONF.Cancel;
    if (DMPedidoCompraNovo.fdtrnsPedidoCompra.Active) then
      DMPedidoCompraNovo.fdtrnsPedidoCompra.Rollback;
  end;
  DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_CONF.Close;
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure GerarExcel(Consulta: TFDQuery ; cPath: string);
var
  coluna, linha: integer;
  excel: variant;
  valor: string;
begin
  try
    excel := CreateOleObject('Excel.Application');
    excel.Workbooks.add(1);
  except
    ShowMessage('Erro. Versão do Ms-Excel Incompatével');
    Exit;
  end;

  excel.visible := false;
  Consulta.First;
  try
    for linha := 0 to Consulta.RecordCount - 1 do
    begin
      for coluna := 1 to Consulta.FieldCount do
        begin
          valor := Consulta.Fields[coluna - 1].AsString;
          excel.cells[linha + 2, coluna] := valor;
        end;
      Consulta.Next;
    end;
    for coluna := 1 to Consulta.FieldCount do
    begin
      valor := Consulta.Fields[coluna - 1].DisplayLabel;
      excel.cells[1, coluna] := valor;
    end;

    excel.columns.AutoFit;
    excel.DisplayAlerts := false;     //Evita pedir a confirmação de sobreposição
    //excel.ActiveWorkbook.SaveAs(cPath+'Invoice.xls', xlnormal, '', '', False, false);
    excel.ActiveWorkbook.SaveAs(cPath+'Invoice.xls');

    excel.Quit;
    excel := unassigned;
  except
    excel.WorkBooks.Disconnect; //desconecta sua aplicação do documento aberto no excel.
    excel.Application.Disconnect; //desconecta sua aplicação do Excel

    ShowMessage('Aconteceu um erro desconhecido durante a conversão da tabela para o Ms-Excel');
  end;
end;

// Receber Pedido de Compra Total
procedure ReceberTudo(pPedidoCompra: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection  := DMBase.fdconBase;
    Query.Transaction := TFDTransaction(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction);
    Query.Close;
    //Aplicando a diferença no total do desconto
    Query.SQL.Clear;
    Query.SQL.Add(' UPDATE tb_pedido_compra_item                                                                                                       ');
    Query.SQL.Add(' SET tb_pedido_compra_item.pdci_qtde_recebida = tb_pedido_compra_item.pdci_quantidade,                                              ');
    Query.SQL.Add('     tb_pedido_compra_item.pdci_valor_un_recebido = tb_pedido_compra_item.pdci_valor_unitario,                                              ');
    Query.SQL.Add('     tb_pedido_compra_item.pdci_valor_recebido = tb_pedido_compra_item.pdci_valor_pedido,                                              ');
    Query.SQL.Add('     tb_pedido_compra_item.pdci_valor_ipi = 0,                                              ');
    Query.SQL.Add('     tb_pedido_compra_item.pdci_valor_st = 0,                                              ');
    Query.SQL.Add('     tb_pedido_compra_item.pdci_qtde_estoque = (case tb_pedido_compra_item.pdci_fator_conversao when ''M'' then (tb_pedido_compra_item.pdci_quantidade * tb_pedido_compra_item.pdci_qtde_conversao) ');
    Query.SQL.Add('                                                                                                when ''D'' then (tb_pedido_compra_item.pdci_quantidade / tb_pedido_compra_item.pdci_qtde_conversao) ');
    Query.SQL.Add('                                                                                                else tb_pedido_compra_item.pdci_quantidade                                                          ');
    Query.SQL.Add('                                                                                                                                                                                                    ');
    Query.SQL.Add('                                                end),                                                                                                                                               ');
    Query.SQL.Add('     tb_pedido_compra_item.pdci_status       = ''R''                                                                                ');
    Query.SQL.Add(' where                                                                                                                              ');
    Query.SQL.Add('    (tb_pedido_compra_item.pdci_empresa = :pdci_empresa)                                                                            ');
    Query.SQL.Add('     and                                                                                                                            ');
    Query.SQL.Add('    (tb_pedido_compra_item.pdci_pedido_compra = :pdci_id)                                                                           ');
    Query.ParamByName('pdci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pdci_id').AsInteger := pPedidoCompra;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ReceberItensNF(pPedidoCompra: Integer; Transacao: TFdTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection  := DMBase.fdconBase;
    Query.Transaction := TFDTransaction(Transacao);
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' UPDATE tb_pedido_compra_item ');
    Query.SQL.Add(' SET tb_pedido_compra_item.pdci_qtde_recebida = (select coalesce(sum(tb_nota_fiscal_item.nfi_quantidade), 0) from tb_nota_fiscal_item where tb_nota_fiscal_item.nfi_empresa = :pdci_empresa and');
    Query.SQL.Add('     tb_nota_fiscal_item.nfi_nota_fiscal = (select first 1 nf_id from tb_nota_fiscal where nf_empresa = :pdci_empresa and nf_pedido_compra = :pdci_id) and tb_nota_fiscal_item.nfi_produto = tb_pedido_compra_item.pdci_produto),');
    Query.SQL.Add('     tb_pedido_compra_item.pdci_valor_un_recebido = (select coalesce(avg(tb_nota_fiscal_item.nfi_valor_unitario), 0) from tb_nota_fiscal_item where tb_nota_fiscal_item.nfi_empresa = :pdci_empresa and');
    Query.SQL.Add('     tb_nota_fiscal_item.nfi_nota_fiscal = (select first 1 nf_id from tb_nota_fiscal where nf_empresa = :pdci_empresa and nf_pedido_compra =  :pdci_id) and tb_nota_fiscal_item.nfi_produto = tb_pedido_compra_item.pdci_produto),');
    Query.SQL.Add('     tb_pedido_compra_item.pdci_valor_recebido = (select coalesce(sum(tb_nota_fiscal_item.nfi_valor_total), 0) from tb_nota_fiscal_item where tb_nota_fiscal_item.nfi_empresa = :pdci_empresa and');
    Query.SQL.Add('     tb_nota_fiscal_item.nfi_nota_fiscal = (select first 1 nf_id from tb_nota_fiscal where nf_empresa = :pdci_empresa and nf_pedido_compra = :pdci_id) and tb_nota_fiscal_item.nfi_produto = tb_pedido_compra_item.pdci_produto),');
    Query.SQL.Add('     tb_pedido_compra_item.pdci_valor_ipi = 0,');
    Query.SQL.Add('     tb_pedido_compra_item.pdci_valor_st = 0,  ');
    Query.SQL.Add('     tb_pedido_compra_item.pdci_qtde_estoque = (case tb_pedido_compra_item.pdci_fator_conversao when ''M'' then ((select coalesce(sum(tb_nota_fiscal_item.nfi_quantidade), 0) from tb_nota_fiscal_item where tb_nota_fiscal_item.nfi_empresa = :pdci_empresa and');
    Query.SQL.Add(' tb_nota_fiscal_item.nfi_nota_fiscal = (select first 1 nf_id from tb_nota_fiscal where nf_empresa = :pdci_empresa and nf_pedido_compra = :pdci_id) and tb_nota_fiscal_item.nfi_produto = tb_pedido_compra_item.pdci_produto)');
    Query.SQL.Add('  * tb_pedido_compra_item.pdci_qtde_conversao) when ''D'' then ((select coalesce(sum(tb_nota_fiscal_item.nfi_quantidade), 0) from tb_nota_fiscal_item where tb_nota_fiscal_item.nfi_empresa = :pdci_empresa and');
    Query.SQL.Add(' tb_nota_fiscal_item.nfi_nota_fiscal = (select first 1 nf_id from tb_nota_fiscal where nf_empresa = :pdci_empresa and nf_pedido_compra = :pdci_id) and tb_nota_fiscal_item.nfi_produto = tb_pedido_compra_item.pdci_produto) )');
    Query.SQL.Add(' / tb_pedido_compra_item.pdci_qtde_conversao else tb_pedido_compra_item.pdci_quantidade');
    Query.SQL.Add('                                                end),');
    Query.SQL.Add('     tb_pedido_compra_item.pdci_status       = ''R'' ');
    Query.SQL.Add('  where                                              ');
    Query.SQL.Add('    (tb_pedido_compra_item.pdci_empresa = :pdci_empresa)');
    Query.SQL.Add('     and                                                ');
    Query.SQL.Add('    (tb_pedido_compra_item.pdci_pedido_compra = :pdci_id) ');
    Query.ParamByName('pdci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pdci_id').AsInteger := pPedidoCompra;
    Query.ExecSQL;
    if DMPedidoCompraNovo.fdtrnsPedidoCompra.Active then
       DMPedidoCompraNovo.fdtrnsPedidoCompra.CommitRetaining;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure MovimentarEstoque(pAcao : string);
var
  objProdutoMov: TProdutoItem;
begin
//  // Se acao for INCLUIR ou ALTERAR exclui toda movimentação existente para essa Compra
  UClassProdutoEstoque.ExcluirMovimentacaoEstoque('COMPRA', DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger, TFDTransaction(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction));
  if (pAcao = 'E') or not(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime > 0) then
    Exit;
  // Percorre Itens para lançar movimentação
  //DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.Refresh;

  if DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_MOVIMENTA_ESTOQUE.asString = 'N' then
   exit ;

  DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.DisableControls;
  try
     DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.First;
       while not(DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.Eof) do
       begin
              if (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsCurrency > 0) then
              begin
              // Alimentar Objeto ProdutoItem para inclusão do registro de Movimentação
                objProdutoMov := TProdutoItem.Create;
                try
                  objProdutoMov.PrdmProduto          := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger;
                  objProdutoMov.PrdmPessoa           := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger;
                  objProdutoMov.PrdmOrigemMovimento  := 'COMPRA';
                  objProdutoMov.PrdmOrigemNumero     := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
                  objProdutoMov.PrdmOrigemItem       := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_SEQUENCIA.AsInteger;
                  objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
                  objProdutoMov.PrdmQuantidade       := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency;
                  objProdutoMov.PrdmCustoUN          := (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_RECEBIDO.AsCurrency / DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency);
                  objProdutoMov.PrdmCusto            := (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_RECEBIDO.AsCurrency);
                  objProdutoMov.PrdmDtLancamento     := getNow();
                  objProdutoMov.PrdmLocal            := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_LOCAL_ESTOQUE.AsInteger;
                  objProdutoMov.PrdmVariacao         := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VARIACAO.AsInteger;

                  if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'R') or (pAcao = 'N') then
                  begin
                    objProdutoMov.PrdmDtMovimento      := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime;
                    objProdutoMov.PrdmTipo           := 'ENT';
                    objProdutoMov.PrdmHistorico      := 'ENTRADA REFERENTE AO RECEBIMENTO DO PEDIDO DE COMPRA: '+ DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString;
                  end;
                  // Se for Cancelamento
                  if (pAcao = 'C') then
                  begin
                    objProdutoMov.PrdmDtMovimento      := getDate;
                    objProdutoMov.PrdmTipo             := 'SAI';
                    objProdutoMov.PrdmHistorico        := 'SAÍDA REFERENTE AO CANCELAMENTO DO RECEBIMENTO DO PEDIDO DE COMPRA: '+ DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString;
                  end;

                  // Incluir Movimentação para o Produto
                  UClassProdutoEstoque.IncluirMovimentacaoProduto(objProdutoMov, TFDTransaction(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction));
                finally
                  FreeAndNil(objProdutoMov);
                end;
              end;
              UClassProdutoEstoque.AtualizarUltimoFornecedor(DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger, TFDTransaction(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction));

              DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.Next;
       end;
  finally
      DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.EnableControls;
  end;


end;

procedure AtualizarDadosPedidoCompra();
var
  registro: TBookmark;
  vStatusPedido: string;
  vRecebidoTotal: Boolean;
  vDataRecebimento: TDate;
begin
  if (UClassPedidoCompraNovo.VerificaQuantidadeRecebida(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger) > 0) then
  begin
    // Inicializa com RECEBIDO
    vStatusPedido := 'R';
    vRecebidoTotal := True;
    // Verificar Status
    registro := DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.GetBookmark;
    DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.DisableControls;
    DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.First;
    while not(DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.Eof) do
    begin
      // Se encontrar algum item em ABERTO o PARCIAMENTE RECEBIDO Pedido está Parcialmente Recebido
      if (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_STATUS.AsString = 'A')
       or (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_STATUS.AsString = 'P')
      then
      begin
        vStatusPedido := 'R';
        vRecebidoTotal := False;
        Break;
      end;
      DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.Next;
    end;
    DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.EnableControls;
    if (Registro <> nil) and (DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.RecordCount > 0) then
    begin
      DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.GotoBookmark(Registro);
      DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.FreeBookmark(Registro);
    end;
    // Atualizar Dados
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_STATUS.AsString := vStatusPedido;

    if vRecebidoTotal then    
      UClassPedidoCompraNovo.IncluirDadosSituacaoPedidoCompra('REC_TOTAL')
    else  
      UClassPedidoCompraNovo.IncluirDadosSituacaoPedidoCompra('REC_PARCIAL');
  end
  else
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.IsNull;

end;

procedure MudarStatusDosItens(pPedidoCompra: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := TFDTransaction(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction);
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_PEDIDO_COMPRA_ITEM                                       ');
    Query.SQL.Add(' set                                                                ');
    Query.SQL.Add('     PDCI_QTDE_RECEBIDA = ''0'',                                    ');
    Query.SQL.Add('     PDCI_VALOR_UN_RECEBIDO = ''0'',                                ');
    Query.SQL.Add('     PDCI_VALOR_RECEBIDO = ''0'',                                   ');
    Query.SQL.Add('     PDCI_QTDE_ESTOQUE = ''0'',                                     ');
    Query.SQL.Add('     PDCI_STATUS = ''A''                                            ');
    Query.SQL.Add(' where (PDCI_EMPRESA = :PDCI_EMPRESA) and                           ');
    Query.SQL.Add('       (PDCI_PEDIDO_COMPRA = :PDCI_PEDIDO_COMPRA)                   ');
    Query.ParamByName('pdci_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pdci_pedido_compra').AsInteger := pPedidoCompra;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

function VerificaQuantidadeRecebida(pPedidoCompra: Integer): Currency;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := TFDTransaction(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction);
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' Select                                                         ');
    Query.SQL.Add(' sum(tb_pedido_compra_item.pdci_qtde_recebida) as Qtde_Recebida ');
    Query.SQL.Add(' from tb_pedido_compra_item                                     ');
    Query.SQL.Add(' where                                                          ');
    Query.SQL.Add('   (tb_pedido_compra_item.pdci_empresa = :pdci_empresa)         ');
    Query.SQL.Add('   and                                                          ');
    Query.SQL.Add('   (tb_pedido_compra_item.pdci_pedido_compra = :pdci_id)        ');
    Query.ParamByName('pdci_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pdci_id').AsInteger := pPedidoCompra;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('Qtde_Recebida').AsCurrency
    else
      Result := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure RetirarNumeroNotaFiscal(pPedidoCompra: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := TFDTransaction(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction);
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_NOTA_FISCAL                                              ');
    Query.SQL.Add(' set                                                                ');
    Query.SQL.Add('     NF_PEDIDO_COMPRA = Null                                        ');
    Query.SQL.Add(' where (NF_EMPRESA = :NF_EMPRESA) and                               ');
    Query.SQL.Add('       (NF_PEDIDO_COMPRA = :NF_PEDIDO_COMPRA)                       ');
    Query.ParamByName('nf_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nf_pedido_compra').AsInteger := pPedidoCompra;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

// Relatorio itens comprados
procedure AbrirQueryItensComprados(pQuebra, pStatus, pTipoData, pGrupo, pMarca, pFornecedor, pProduto: string; pDataInicial, pDataFinal: TDate);
  var
  SqlPadrao: String;
begin
  DMPedidoCompraNovo.fdqryREL_ITENS_COMPRADOS.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoCompraNovo.fdqryREL_ITENS_COMPRADOS);
  DMPedidoCompraNovo.fdqryREL_ITENS_COMPRADOS.SQL.Clear;
  DMPedidoCompraNovo.fdqryREL_ITENS_COMPRADOS.SQL.Add(SqlPadrao);
  DMPedidoCompraNovo.fdqryREL_ITENS_COMPRADOS.SQL.Add(' where                                                       ');
  DMPedidoCompraNovo.fdqryREL_ITENS_COMPRADOS.SQL.Add('       (tb_pedido_compra_item.pdci_empresa = :empresa)       ');
  if (pStatus <> EmptyStr) then
  begin
    if (pStatus = 'A') then
      DMPedidoCompraNovo.fdqryREL_ITENS_COMPRADOS.SQL.Add('     and  (tb_pedido_compra.pdc_status = in (''A'', ''E''))    ');
    DMPedidoCompraNovo.fdqryREL_ITENS_COMPRADOS.SQL.Add('     and  (tb_pedido_compra.pdc_status = ' + QuotedStr(pStatus)+ ')    ');
  end
  else
    DMPedidoCompraNovo.fdqryREL_ITENS_COMPRADOS.SQL.Add('     and  (tb_pedido_compra.pdc_status <> ''C'')   ');
  if (pFornecedor <> EmptyStr) then
    DMPedidoCompraNovo.fdqryREL_ITENS_COMPRADOS.SQL.Add('     and  (tb_pedido_compra.pdc_fornecedor = ' + pFornecedor+ ')    ');
  if (pProduto <> EmptyStr) then
    DMPedidoCompraNovo.fdqryREL_ITENS_COMPRADOS.SQL.Add('     and  (tb_pedido_compra_item.pdci_produto = ' + pProduto + ')    ');
  if (pGrupo <> EmptyStr) then
    DMPedidoCompraNovo.fdqryREL_ITENS_COMPRADOS.SQL.Add('     and  (tb_produto.prd_grupo = ' + pGrupo + ')    ');
  if (pMarca <> EmptyStr) then
    DMPedidoCompraNovo.fdqryREL_ITENS_COMPRADOS.SQL.Add('     and  (tb_produto.prd_marca = ' + pMarca + ')    ');
  if (pTipoData = 'E') then
    DMPedidoCompraNovo.fdqryREL_ITENS_COMPRADOS.SQL.Add('      and (tb_pedido_compra.pdc_dt_emissao between :dt_inicial and :dt_final) ')
  else
  if (pTipoData = 'R') then
    DMPedidoCompraNovo.fdqryREL_ITENS_COMPRADOS.SQL.Add('      and (tb_pedido_compra.pdc_dt_recebimento between :dt_inicial and :dt_final) ')
  else
  if (pTipoData = 'V') then
    DMPedidoCompraNovo.fdqryREL_ITENS_COMPRADOS.SQL.Add('      and (tb_pedido_compra.pdc_dt_envio between :dt_inicial and :dt_final) ');
  DMPedidoCompraNovo.fdqryREL_ITENS_COMPRADOS.SQL.Add('    group by COD_QUEBRA, DESC_QUEBRA, tb_pedido_compra_item.pdci_empresa, tb_pedido_compra_item.pdci_produto, tb_produto.prd_descricao, tb_pedido_compra_item.pdci_unidade, tb_produto.prd_un_venda ');
  DMPedidoCompraNovo.fdqryREL_ITENS_COMPRADOS.SQL.Add('    order by DESC_QUEBRA, tb_produto.prd_descricao            ');


  DMPedidoCompraNovo.fdqryREL_ITENS_COMPRADOS.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompraNovo.fdqryREL_ITENS_COMPRADOS.ParamByName('quebra').AsString := pQuebra;
  DMPedidoCompraNovo.fdqryREL_ITENS_COMPRADOS.ParamByName('dt_inicial').AsDate := pDataInicial;
  DMPedidoCompraNovo.fdqryREL_ITENS_COMPRADOS.ParamByName('dt_final').AsDate := pDataFinal;
  DMPedidoCompraNovo.fdqryREL_ITENS_COMPRADOS.Open;
end;

procedure FecharQueryItensComprados();
begin
  DMPedidoCompraNovo.fdqryREL_ITENS_COMPRADOS.Close;
end;

procedure IncluirNotaFiscalRecebida();
var
  vAberturaNF: TParametro;
begin
  vAberturaNF.pInteger01 := 0;
  vAberturaNF.pInteger02 := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
  vAberturaNF.pInteger03 := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_NATUREZA_OPERACAO.AsInteger;
  vAberturaNF.pInteger04 := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger;
  FrmManNotaFiscalRecebida := TFrmManNotaFiscalRecebida.Create(nil, 'I', vAberturaNF);
  try
     FrmManNotaFiscalRecebida.ShowModal;
  finally
    FreeAndNil(FrmManNotaFiscalRecebida);
  end;

end;
//
//procedure CalcularPrecoVendaProduto();
//begin
//  DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO.AsCurrency := UClassProduto.CalcularPrecoVenda(DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO.AsCurrency,
//  DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_LUCRO_NOVO.AsCurrency)
//end;
//
//procedure CalcularLucroNovo;
//begin
//  DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_LUCRO_NOVO.AsCurrency :=
//  TGlobal.GetInstance.Arredondar(TProdutoPreco.CalcularLucro(DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_MOEDA.AsInteger,
//                                                             DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO.AsCurrency,
//                                                             DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO.AsCurrency), 2);
//end;
//
//procedure CalcularCustonovo();
//begin
//  DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO.AsCurrency := (DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_COMPRA.AsCurrency
//                                                                            + DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_ADICIONAL.AsCurrency);
//  DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_SUG.AsCurrency :=  UClassProduto.CalcularPrecoVenda(DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO.AsCurrency,
//                                                                                                              DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_LUCRO.AsCurrency);
//end;
//
//procedure AtualizarStatus;
//begin
//  if (DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO.asCurrency = DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA.AsCurrency) then
//  begin
//    if (DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRD_USAR_LIGACAO.asString = 'S') then
//      DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_ALTERAR_PRECO.AsString := 'L'
//    else
//      DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_ALTERAR_PRECO.AsString := 'N';
//  end
//  else
//  if (DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO.asCurrency = DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_SUG.AsCurrency) then
//    DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_ALTERAR_PRECO.AsString := 'G'
//  else
//    DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_ALTERAR_PRECO.AsString := 'S';
//end;

function EnviarProdutosGondola(pRegistros: TCxGridDBTableView): integer;
var
  vRegistro: TBookmark;
  objGondola: TGondola;
  I, vQtde: Integer;
begin
  vQtde := 0;
  DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.DisableControls;
  try
    for I := 0 to pRegistros.Controller.SelectedRecordCount - 1 do
    begin
      if (I mod 10 = 0) then
        Application.ProcessMessages;
      // Incluir Produto Custo
      objGondola := TGondola.Create;
      try
        objGondola.GdlProduto := Integer(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDC_PRODUTO').Index]);
        objGondola.GdlQuantidade := Integer(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PDCI_QUANTIDADE').Index]);
        objGondola.GdlUN         := VarToStrDef(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDC_UN_COMPRA').Index], '');
        objGondola.GdlDescricao  := VarToStrDef(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRD_DESCRICAO').Index], '');

        UClassGondola.IncluirProdutoGondola(objGondola, DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida);
        Inc(vQtde);
      finally
        FreeAndNil(objGondola);
      end;
    end;
  finally
    DMNotaFiscalRecebida.fdqryLISTA_PRODUTO_CUSTO.EnableControls;
    Result := vQtde;
  end;
end;

procedure AplicarPrecoSugerido(pRegistros: TCxGridDBTableView);
var
  vRegistro: TBookmark;
  objGondola: TGondola;
  I, vQtde: Integer;
  vItem: Variant;
begin
  vQtde := 0;
  DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.DisableControls;
  vRegistro := DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.Bookmark;
  try
    for I := 0 to pRegistros.Controller.SelectedRecordCount - 1 do
    begin
      if (I mod 10 = 0) then
        Application.ProcessMessages;
      vItem := pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('PRDC_ORIGEM_ITEM').Index];
      DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.Locate('prdc_origem_item', vItem);
      if not(DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRD_USAR_LIGACAO.asString = 'S') then
      begin
        DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.Edit;
        DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO.AsCurrency := DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_SUG.AsCurrency;
        UClassPedidoCompraNovoCusto.AtualizarStatus;
        UClassPedidoCompraNovoCusto.CalcularLucroNovo;
        DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.Post;
      end;
    end;
  finally
    if (vRegistro <> nil) and (DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.RecordCount > 0) then
    begin
      DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.GotoBookmark(vRegistro);
      DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.FreeBookmark(vRegistro);
    end;
    DMPedidoCompraNovo.fdqryLISTA_PRODUTO_CUSTO.EnableControls;
  end;
end;

// Pagamentos
procedure AbrirQueryListaPagamentos(pIdOrigem: Integer);
begin
  DMPedidoCompraNovo.fdqryLISTA_PAGAMENTO.Close;
  DMPedidoCompraNovo.fdqryLISTA_PAGAMENTO.ParamByName('pag_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompraNovo.fdqryLISTA_PAGAMENTO.ParamByName('origem').AsString := 'COMPRA';
  DMPedidoCompraNovo.fdqryLISTA_PAGAMENTO.ParamByName('id_origem').AsInteger := pIdOrigem;
  DMPedidoCompraNovo.fdqryLISTA_PAGAMENTO.Open();
end;

procedure FecharQueryListaPagamentos();
begin
   DMPedidoCompraNovo.fdqryLISTA_PAGAMENTO.Close;
end;

procedure AbrirQueryListaPagamentosNF(pIdOrigem: Integer);
begin
  DMPedidoCompraNovo.fdqryLISTA_PAGAMENTO_NF.Close;
  DMPedidoCompraNovo.fdqryLISTA_PAGAMENTO_NF.ParamByName('pag_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompraNovo.fdqryLISTA_PAGAMENTO_NF.ParamByName('origem').AsString := 'NF.REC';
  DMPedidoCompraNovo.fdqryLISTA_PAGAMENTO_NF.ParamByName('id_origem').AsInteger := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_NOTA_FISCAL.AsInteger;
  DMPedidoCompraNovo.fdqryLISTA_PAGAMENTO_NF.Open();
end;

procedure FecharQueryListaPagamentosNF();
begin
   DMPedidoCompraNovo.fdqryLISTA_PAGAMENTO_NF.Close;
end;

procedure ExcluiFinanceiro();
var
  registro: TBookmark;
begin
  // Excluir Recebimentos
  try
    if (DMPedidoCompraNovo.fdqryLISTA_PAGAMENTO.RecordCount > 0) then
      UClassPagamento.ExcluirPagamentosGerados('COMPRA',
                                                   DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger,
                                                   TFDTransaction(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction));

  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Excluir Financeiro: ' + E.Message);
    end;
  end;
end;

procedure PreencherContas();
var
  vPessoa: TPessoa;
  vNatOp: TNaturezaOperacao;
begin
  // Lançar Movimentação Debitando no Estoque
  // e Creditando na Contas a pagar do fornecedor se Gera Financeiro, ou na Conta configurada na Natureza de Operação;
  if not(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_NATUREZA_OPERACAO.AsInteger > 0) or not(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger > 0) then
    exit;
  UClassPlanoContas.AbrirConfPlanoContas;
  try
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_CONTA_DEBITO.AsInteger := DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_ESTOQUE.AsInteger;
    if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_GERA_FINANCEIRO.AsString = 'S') then
    begin
      vPessoa := UClassPessoa.RetornarDadosPessoa(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger);
      try
        if (vPessoa.PesContaPagar > 0) then
          DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_CONTA_CREDITO.AsInteger := vPessoa.PesContaPagar;
      finally
        FreeAndNil(vPessoa);
      end;
    end
    else
    begin
      vNatOp := TNaturezaOperacaoCadController.RetornarDadosNatOp(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_NATUREZA_OPERACAO.AsInteger);
      try
        if (vNatOp.NopPlanoContas > 0) then
          DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_CONTA_CREDITO.AsInteger := vNatOp.NopPlanoContas;
      finally
        FreeAndNil(vNatOp);
      end;
    end;
  finally
    UClassPlanoContas.FecharConfPlanoContas;
  end;
end;

procedure LancarMovimentacaoPlanoContas();
var
  ObjMovConta : TMovimentoPlanoContas;
begin
{  if not(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_CONTA_CREDITO.AsInteger > 0) or
     not(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_CONTA_DEBITO.AsInteger > 0) or
     not(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_VALOR_RECEBIDO.AsCurrency > 0)
  then
    exit;
  ObjMovConta := TMovimentoPlanoContas.Create;
  try
    ObjMovConta.MovContaDebito   := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_CONTA_DEBITO.AsInteger;
    ObjMovConta.MovContaCredito  := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_CONTA_CREDITO.AsInteger;
    ObjMovConta.MovStatus        := 'P';
    ObjMovConta.MovDtEmissao     := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime;
    ObjMovConta.MovDtCompensado  := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime;
    ObjMovConta.MovDtAgendado    := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime;
    ObjMovConta.MovDtLancamento  := getNow;
    ObjMovConta.MovValor         := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_VALOR_RECEBIDO.AsCurrency;
    ObjMovConta.MovCompensado    := 'S';
    ObjMovConta.MovUsuario       := TGlobal.GetInstance.UsuId;
    ObjMovConta.MovHistorico     := 'MOVIMENTO REF COMPRA: ' + DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString;
    ObjMovConta.MovObservacao    := EmptyStr;
    ObjMovConta.MovOrigem        := 'COMPRA';
    ObjMovConta.MovIdOrigem      := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;

    ObjMovConta.MovId := UClassMovPlanoContas.RetornarIdMovimentoPlanoContas('COMPRA', DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger, TFDTransaction(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction));
    UClassMovPlanoContas.IncluirMovimentacaoConta(ObjMovConta, TFDTransaction(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction));
  finally
    FreeAndnil(ObjMovConta);
  end;}
end;


procedure GerarPedidoCompraRestante();
var pAbertura: TParametro;
    Query: TFDQuery;
begin
  try
    Query := TFDQuery.Create(nil);
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := TFDTransaction(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction);

    Query.SQL.Clear;
    Query.SQL.Add(' select  *                                                                                 ');
    Query.SQL.Add('  from tb_pedido_compra_item                                                               ');
    Query.SQL.Add('  inner join tb_pedido_compra on (tb_pedido_compra.pdc_id = tb_pedido_compra_item.pdci_pedido_Compra ');
    Query.SQL.Add('                              and tb_pedido_compra.pdc_empresa = tb_pedido_compra_item.pdci_empresa) ');
    Query.SQL.Add('    left outer join tb_produto on (tb_pedido_compra_item.pdci_produto = tb_produto.prd_id) ');
    Query.SQL.Add('  where                                                                                    ');
    Query.SQL.Add('      (tb_pedido_compra_item.pdci_empresa = :pdci_empresa)                                 ');
    Query.SQL.Add('  and                                                                                      ');
    Query.SQL.Add('      (tb_pedido_compra_item.pdci_pedido_compra = :pdci_pedido_compra)                     ');
    Query.SQL.Add('  and                                                                                      ');
    Query.SQL.Add('      (coalesce(tb_pedido_compra_item.pdci_quantidade, 0) > coalesce(tb_pedido_compra_item.PDCI_QTDE_RECEBIDA, 0) ) ');

    Query.ParamByName('pdci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pdci_pedido_compra').AsInteger := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.asInteger;
    Query.Open();

    Query.first;

    if query.RecordCount > 0  then
    begin
        if (MessageDlg('Existem Produtos não entregues nesse pedido de compra. ' + #13 +  'Deseja Gerar um Pedido de Compra com os produtos restantes?', mtConfirmation, mbYesNo, 0, mbNo ) = mrNo) then
        Exit;

        InitParametro(pAbertura);
        UClassPedidoCompraNovo.IniciarCadastro('I', pAbertura);
        pAbertura.pInteger01 := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.asInteger;
        DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_OBSERVACAO.asstring := 'Originado do Pedido de Compra n.: ' +  Query.FieldByName('PDCI_PEDIDO_COMPRA').asString;
        DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.asInteger := Query.FieldByName('PDC_FORNECEDOR').asInteger;
        while not query.eof do
        begin
           UClassPedidoCompraNovo.IniciarCadastroItem('I', pAbertura);
           DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.value := Query.FieldByName('PDCI_PRODUTO').value;
           DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_UNIDADE.value := Query.FieldByName('PDCI_UNIDADE').value;
           DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.asCurrency := Query.FieldByName('PDCI_QUANTIDADE').AsCurrency - Query.FieldByName('PDCI_QTDE_RECEBIDA').AsCurrency;
           DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.asCurrency := Query.FieldByName('PDCI_VALOR_UNITARIO').asCurrency;
           DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_STATUS.value := 'A';
           DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_DESCRICAO.value := Query.FieldByName('PDCI_DESCRICAO').value;
           DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.asCurrency := 0;
           DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_TIPO_PRODUTO.value := Query.FieldByName('PDCI_TIPO_PRODUTO').value;
           DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_FATOR_CONVERSAO.value := Query.FieldByName('PDCI_FATOR_CONVERSAO').value;
           DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_IPI.asCurrency := Query.FieldByName('PDCI_VALOR_IPI').asCurrency;
           DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_CONVERSAO.value := Query.FieldByName('PDCI_QTDE_CONVERSAO').value;
           DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_PEDIDO.asCurrency := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.asCurrency * DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.asCurrency;
           DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_ST.asCurrency := Query.FieldByName('PDCI_VALOR_ST').asCurrency;
            DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_RECEBIDO.asCurrency := 0;
           UClassPedidoCompraNovo.FinalizarCadastroItem('CON', 'I');
           Query.next;
        end;
        UClassPedidoCompraNovo.FinalizarCadastro('CON', 'D');
        UClassPedidoCompraNovo.IniciarCadastro('A', pAbertura);
        UClassPedidoCompraNovo.CalcularValorPedidoCompra('A');
        UClassPedidoCompraNovo.FinalizarCadastro('CON', 'D');
     end;

  finally
  FreeAndNil(Query);
  end;
end;


// Lotes Produto
procedure AbrirProdutoLote(pPedido: integer);
begin
  DMPedidoCompraNovo.fdqryLISTA_PRODUTOS.Close;
  DMPedidoCompraNovo.fdqryLISTA_PRODUTOS.ParamByName('pdci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompraNovo.fdqryLISTA_PRODUTOS.ParamByName('pdci_pedido_compra').AsInteger := pPedido;
  DMPedidoCompraNovo.fdqryLISTA_PRODUTOS.Open();
end;

procedure AbrirMovLote(pNotaFiscal, pProduto: integer);
begin
  DMPedidoCompraNovo.fdqryLISTA_LOTES.Close;
  DMPedidoCompraNovo.fdqryLISTA_LOTES.ParamByName('lmov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompraNovo.fdqryLISTA_LOTES.ParamByName('lmov_id_origem').AsInteger := pNotaFiscal;
  DMPedidoCompraNovo.fdqryLISTA_LOTES.ParamByName('lot_produto').AsInteger := pProduto;
  DMPedidoCompraNovo.fdqryLISTA_LOTES.Open();
end;

procedure FecharProdutoLote;
begin
  DMPedidoCompraNovo.fdqryLISTA_PRODUTOS.Close;
  DMPedidoCompraNovo.fdqryLISTA_LOTES.Close;
end;

// Desmembramento
function GerarLoteDesmembramento(pPedido: Integer): Integer;
var
  Query: TFDQuery;
  vLote: Integer;
  vAberturaLote, vAberturaNF: TParametro;
begin
  vLote := 0;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := TFDTransaction(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction);
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                                    ');
    Query.SQL.Add('        tb_pedido_compra_item.pdci_produto,                                                ');
    Query.SQL.Add('        tb_pedido_compra_item.pdci_variacao,                                               ');
    Query.SQL.Add('        tb_produto.prd_un_venda,                                                           ');
    Query.SQL.Add('        sum(coalesce(tb_pedido_compra_item.pdci_qtde_estoque, 0)) as pdci_qtde_estoque     ');
    Query.SQL.Add('  from tb_pedido_compra_item                                                               ');
    Query.SQL.Add('    left outer join tb_produto on (tb_pedido_compra_item.pdci_produto = tb_produto.prd_id) ');
    Query.SQL.Add('  where                                                                                    ');
    Query.SQL.Add('      (tb_pedido_compra_item.pdci_empresa = :pdci_empresa)                                 ');
    Query.SQL.Add('  and                                                                                      ');
    Query.SQL.Add('      (tb_pedido_compra_item.pdci_pedido_compra = :pdci_pedido_compra)                     ');
    Query.SQL.Add('  and                                                                                      ');
    Query.SQL.Add('      (coalesce(tb_pedido_compra_item.pdci_qtde_estoque, 0) > 0)                           ');
    Query.SQL.Add('  and                                                                                      ');
    Query.SQL.Add('      (tb_pedido_compra_item.pdci_tipo_produto = ''D'')                                    ');
    Query.SQL.Add('  group by 1,2,3   '); //tb_pedido_compra_item.pdci_produto, tb_produto.prd_un_venda                     ');

    Query.ParamByName('pdci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pdci_pedido_compra').AsInteger := pPedido;
    Query.Open();
    if not(Query.RecordCount > 0) then
      raise Exception.Create('Pedido Compra não possui item desmembrável.');

    Query.First;
    while not(Query.Eof) do
    begin
      if (TProdutoComposicao.VerificarTemComposicao(Query.FieldByName('pdci_produto').AsInteger, TFDTransaction(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction))) then
      begin
        if (vLote = 0) then
        begin
          vAberturaLote.pInteger01 := 0;
          vAberturaLote.pString01 := 'COMPRA';
          vAberturaLote.pInteger02 := pPedido;
          UClassLoteProducao.IniciarCadastro('I', vAberturaLote);
          vLote := DMLoteProducao.fdqryTB_LOTE_PRODUCAOLOT_ID.AsInteger;
        end;
        UClassLoteProducao.VarrerComposicaoProduto('COMPRA',
                                                   Query.FieldByName('pdci_produto').AsInteger,
                                                   pPedido,
                                                   vLote,
                                                   Query.FieldByName('pdci_qtde_estoque').AsCurrency,
                                                   DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida,
                                                   Query.FieldByName('pdci_variacao').AsInteger);
      end;
      Query.Next;
    end;
    if (DMLoteProducao.fdqryTB_LOTE_PRODUCAO.Active) then
      UClassLoteProducao.FinalizarCadastro('CON', 'I');

    if (vLote > 0) then
    begin
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' update tb_pedido_compra set                                ');
      Query.SQL.Add('      tb_pedido_compra.pdc_lote_producao = :pdc_lote_producao ');
      Query.SQL.Add('  where                                                   ');
      Query.SQL.Add('      (tb_pedido_compra.pdc_empresa = :pdc_empresa)           ');
      Query.SQL.Add('  and                                                     ');
      Query.SQL.Add('      (tb_pedido_compra.pdc_id = :pdc_id)                    ');
      Query.ParamByName('pdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('pdc_id').AsInteger := pPedido;
      Query.ParamByName('pdc_lote_producao').AsInteger := vLote;
      Query.ExecSQL();
      if DMPedidoCompraNovo.fdtrnsPedidoCompra.Active then
        DMPedidoCompraNovo.fdtrnsPedidoCompra.Commit;
    end
    else
    begin
      raise Exception.Create('Lote Produção não foi gerado.' + 'Verifique se produtos demembráveis possuim produtos finais.');
    end;
  finally
    FreeAndNil(Query);
  end;

end;

function RetornarExistenciaProdutoDesmembravel(pPedido: Integer): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoCompraNovo.fdtrnsPedidoCompra;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('  select count(tb_pedido_compra_item.pdci_sequencia) qtde    ');
    Query.SQL.Add('  from tb_pedido_compra_item                                 ');
    Query.SQL.Add('  where                                                      ');
    Query.SQL.Add('      (tb_pedido_compra_item.pdci_empresa = :pdci_empresa)   ');
    Query.SQL.Add('  and                                                        ');
    Query.SQL.Add('      (tb_pedido_compra_item.pdci_pedido_compra = :pdci_pedido_compra) ');
    Query.SQL.Add('  and                                                        ');
    Query.SQL.Add('    (tb_pedido_compra_item.pdci_tipo_produto = ''D'')        ');
    Query.ParamByName('pdci_empresa').AsInteger     := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pdci_pedido_compra').AsInteger := pPedido;

    Query.Open;
    Result := (Query.FieldByName('qtde').AsInteger > 0);
  finally
    FreeAndNil(Query);
  end;
end;
procedure GravarCaminhoJson(pPedido: Integer; pArquivo: String);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoCompraNovo.fdtrnsPedidoCompra;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_pedido_compra set                                ');
    Query.SQL.Add('      tb_pedido_compra.pdc_caminho_json = :pdc_caminho_json ');
    Query.SQL.Add('  where                                                   ');
    Query.SQL.Add('      (tb_pedido_compra.pdc_empresa = :pdc_empresa)           ');
    Query.SQL.Add('  and                                                     ');
    Query.SQL.Add('      (tb_pedido_compra.pdc_id = :pdc_id)                    ');
    Query.ParamByName('pdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pdc_id').AsInteger := pPedido;
    Query.ParamByName('pdc_caminho_json').AsString := pArquivo;
    Query.ExecSQL;
	finally
    FreeAndNil(Query);
  end;
end;
procedure SalvarPedidoJSON(pPedido: Integer; pFile: string);
begin
  DMPedidoCompraNovo.fdqryJSON.Close;
  DMPedidoCompraNovo.fdqryJSON.ParamByName('pdci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompraNovo.fdqryJSON.ParamByName('pdci_pedido_compra').AsInteger := pPedido;
  DMPedidoCompraNovo.fdqryJSON.Open;
  try
  DMPedidoCompraNovo.FDBatchMoveJSONWriter1.FileName := pFile;
    DMPedidoCompraNovo.fdbtchmvJSON.Execute;
  finally
    DMPedidoCompraNovo.fdqryJSON.Close;
    GravarCaminhoJson(pPedido, pFile);
  end;
end;

function AbrirManutencao(AOwner: TComponent; pAcao: String;
  pAbertura: TParametro): integer;
var
  Permissao: TPermissao;
begin
  result := 0;
  Permissao := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Pedido_Compra');
  if (pAcao = 'I') and not(Permissao.pIncluir = 'S')  then
    raise Exception.Create('Usuário não tem permissão para incluir');
  if (pAcao = 'A') and not(Permissao.pAlterar = 'S')  then
    raise Exception.Create('Usuário não tem permissão para alterar');
  if (pAcao = 'E') and not(Permissao.pExcluir = 'S')  then
    raise Exception.Create('Usuário não tem permissão para excluir');

  if not(TRegistroUtilizado.VerificarRegistro('COMPRA', IntToStr(pAbertura.pInteger01), pAcao)) then
    Exit;
  try
    FrmManPedidoCompra := TFrmManPedidoCompra.Create(AOwner, pAcao, pAbertura);
    if (FrmManPedidoCompra.ShowModal = mrOk) then
      result := FrmManPedidoCompra.ParametroAbertura.pInteger01
    else
      result := 0;
  finally
    FreeAndNil(FrmManPedidoCompra);
  end;

end;

procedure RatearDescontoPedidoItem(pPedido: Integer; pValor: Currency);
var
  QueryCalcular: TFDQuery;
begin
  // Calcular Itens
  QueryCalcular := TFDQuery.Create(nil);
  try
    QueryCalcular.Connection := DMBase.fdconBase;
    QueryCalcular.Transaction := DMPedidoCompraNovo.fdtrnsPedidoCompra;

    QueryCalcular.Close;
    QueryCalcular.SQL.Clear;

    QueryCalcular.SQL.Add('  update TB_PEDIDO_COMPRA_ITEM set ');
    QueryCalcular.SQL.Add
      ('  PDCI_DESCONTO = round(((PDCI_VALOR_RECEBIDO - coalesce(PDCI_DESCONTO, 0))  ');
    QueryCalcular.SQL.Add
      ('                          *  cast(:Desc as numeric(15, 4))), 2) , ');
    QueryCalcular.SQL.Add
      ('  PDCI_VALOR_RECEBIDO = ((PDCI_VALOR_RECEBIDO - coalesce(PDCI_DESCONTO, 0))                                 ');
    QueryCalcular.SQL.Add
      ('                                 ');
    QueryCalcular.SQL.Add
      ('                    - round(((PDCI_VALOR_RECEBIDO - coalesce(PDCI_DESCONTO, 0))                          ');
    QueryCalcular.SQL.Add
      ('                     *  cast(:Desc as numeric(15, 4))), 2)) ');
    QueryCalcular.SQL.Add
      ('  where (PDCI_EMPRESA = :PDCI_EMPRESA) and                                                               ');
    QueryCalcular.SQL.Add
      ('        (PDCI_PEDIDO_COMPRA = :PDCI_PEDIDO_COMPRA)                                                                                                                   ');

    //showmessage(QueryCalcular.SQL.text);
    QueryCalcular.ParamByName('Desc').AsCurrency := (pValor / 100);
    QueryCalcular.ParamByName('PDCI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    QueryCalcular.ParamByName('PDCI_PEDIDO_COMPRA').AsInteger := pPedido;

    QueryCalcular.ExecSQL;
    QueryCalcular.Close;

  finally
    FreeAndNil(QueryCalcular);
  end;

end;

procedure LimparDescontoPedidoItem(pPedido: Integer);
var
  QueryCalcular: TFDQuery;
begin
  // Calcular Itens
  QueryCalcular := TFDQuery.Create(nil);
  try
    QueryCalcular.Connection := DMBase.fdconBase;
    QueryCalcular.Transaction := DMPedidoCompraNovo.fdtrnsPedidoCompra;

    QueryCalcular.Close;
    QueryCalcular.SQL.Clear;

    QueryCalcular.SQL.Add('  update TB_PEDIDO_COMPRA_ITEM set ');
    QueryCalcular.SQL.Add
      ('  PDCI_DESCONTO = 0,  ');
    QueryCalcular.SQL.Add
      ('  PDCI_VALOR_RECEBIDO = coalesce(cast(coalesce(cast(PDCI_VALOR_UN_RECEBIDO as numeric(15,6)) ,0) * coalesce(cast(PDCI_QTDE_RECEBIDA as numeric(15,6)), 0) as Numeric(15,6) ) ,0) ');
    QueryCalcular.SQL.Add
      ('  where (PDCI_EMPRESA = :PDCI_EMPRESA) and                                                               ');
    QueryCalcular.SQL.Add
      ('        (PDCI_PEDIDO_COMPRA = :PDCI_PEDIDO_COMPRA)                                                                                                                   ');

    QueryCalcular.ParamByName('PDCI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    QueryCalcular.ParamByName('PDCI_PEDIDO_COMPRA').AsInteger := pPedido;

    QueryCalcular.ExecSQL;
    QueryCalcular.Close;

  finally
    FreeAndNil(QueryCalcular);
  end;

end;

procedure CalcularDescontoPedido(pTipo: string; pValor: Currency);
var
  vPorcentagem: Currency;
  // guarda desconto em porcentagem para aplicar nos itens
  vValorDesconto: Currency;
  // Armazenar Valor total de desconto que deve ser aplicado;
  vValorDiferencaDesconto: Currency;
  // Vai receber a diferença entre o desconto solicitado e o que o sistema calculou
  vValorAplicavel: Currency;


  procedure AplicarDiferencaDesconto(pValorDesc: Currency);
  var
    Query: TFDQuery;
  begin
    // Calcular Itens
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMPedidoCompraNovo.fdtrnsPedidoCompra;
      // Exclui todos os itens
      Query.Close;
      Query.SQL.Clear;

      Query.SQL.Add
        ('  update TB_PEDIDO_COMPRA_ITEM set                                                                                                     ');
      Query.SQL.Add
        ('    TB_PEDIDO_COMPRA_ITEM.PDCI_DESCONTO = (coalesce(TB_PEDIDO_COMPRA_ITEM.PDCI_DESCONTO,0) + cast(:Valor as numeric(15, 2))),   ');
      Query.SQL.Add
        ('    TB_PEDIDO_COMPRA_ITEM.PDCI_VALOR_RECEBIDO = (TB_PEDIDO_COMPRA_ITEM.PDCI_VALOR_RECEBIDO - cast(:Valor as numeric(15, 2)))                  ');
      Query.SQL.Add
        ('  where                                                                                                                               ');
      Query.SQL.Add
        ('       (TB_PEDIDO_COMPRA_ITEM.PDCI_EMPRESA = :PDCI_EMPRESA) and                                                                        ');
      Query.SQL.Add
        ('       (TB_PEDIDO_COMPRA_ITEM.PDCI_PEDIDO_COMPRA = :PDCI_PEDIDO_COMPRA) and                                                              ');
      Query.SQL.Add
        ('       (TB_PEDIDO_COMPRA_ITEM.pDCi_sequencia in (select first 1 MAIOR_ITEM.pDCI_sequencia FROM tb_pedido_compra_item MAIOR_ITEM         ');
      Query.SQL.Add
        ('                                                where                                                                                 ');
      Query.SQL.Add
        ('                                                  (MAIOR_ITEM.PDCI_EMPRESA = :PDCI_EMPRESA) and                                       ');
      Query.SQL.Add
        ('                                                  (MAIOR_ITEM.PDCI_PEDIDO_COMPRA = :PDCI_PEDIDO_COMPRA)                              ');
      Query.SQL.Add
        ('                                                   order by MAIOR_ITEM.PDCI_VALOR_RECEBIDO desc ))                                         ');

      Query.ParamByName('Valor').AsCurrency := pValorDesc;
      Query.ParamByName('PDCI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('PDCI_PEDIDO_COMPRA').AsInteger := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
      Query.ExecSQL;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
  end;

begin
  // Toda vez antes de Calcular Desconto deve calcular primeiro com ZERO para zerar os descontos
  LimparDescontoPedidoItem(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);
  DMPedidoCompraNovo.fdqryLISTA_PEDIDO_Compra_ITEM.Refresh;

  UClassPedidoCompraNovo.CalcularValorPedidoCompra('A');

  vValorAplicavel := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_VALOR_RECEBIDO.ascurrency;

  if (pTipo = 'V') then
  begin
    vValorDesconto := pValor;
    if (vValorAplicavel <= vValorDesconto) then
      raise Exception.Create('Valor do DESCONTO inválido.');
    // Encontrar porcentagem equivalente ao valor de desconto informado
    // pValor       esta para  PorcentagemDescnonto  assim como
    // TotalPedido  esta para  100%
    vPorcentagem := ((pValor * 100) / (vValorAplicavel));
  end
  else if (pTipo = 'P') then
  begin
    if (pValor > 100) then
      raise Exception.Create('Valor do DESCONTO inválido.');
    // Variavel que armazena porcentagem recebe valor que veio por parametro
    // vValorDesconto := ((pValor * 100) / (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency));
    vPorcentagem := pValor;
  end
  else if (pTipo = 'T') then
  begin
    // Calcular Valor de desconto = Valor Total do pedido - Desconto dos itens - Valor que pedido deve apresentar
    vValorDesconto := (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_VALOR_RECEBIDO.AsCurrency - pValor);
    if (vValorDesconto >= vValorAplicavel) then
      raise Exception.Create('Valor do DESCONTO inválido.');
    // Encontrar porcentagem equivalente ao valor de desconto informado
    // pValor       esta para  PorcentagemDescnonto  assim como
    // TotalPedido  esta para  100%
    vPorcentagem := ((vValorDesconto * 100) / vValorAplicavel);
  end;

  // Calcular Total Pedido
  UClassPedidoCompraNovo.RatearDescontoPedidoItem(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger, vPorcentagem);

  DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.Refresh;
  UClassPedidoCompraNovo.CalcularValorPedidoCompra('A');

  vValorDiferencaDesconto := 0;

  // Se desconto em valor e não deu o valor esperado calcula a diferença e coloca no item de maior valor
  if (pTipo = 'T') or (pTipo = 'V') then
  begin
    // Diferenca é Desconto Desejável do Desconto total que foi calculado pelo sistema
    vValorDiferencaDesconto := (vValorDesconto - (vValorAplicavel - DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_VALOR_RECEBIDO.AsCurrency));
  end;

  // Se a diferença for maior que zero soma no desconto do maior item
  if (vValorDiferencaDesconto <> 0) then
  begin
    AplicarDiferencaDesconto(vValorDiferencaDesconto);
    DMPedidoCompraNovo.fdqryLISTA_PEDIDO_COMPRA_ITEM.Refresh;
    UClassPedidoCompraNovo.CalcularValorPedidoCompra('A');
  end;

end;

function RetornarDadosPedidoCompra(pPedido: integer): TPedidoCompra;
var
  objPedCompra: TPedidoCompra;
  Query: TFDQuery;
begin
  objPedCompra := TPedidoCompra.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoCompraNovo.fdtrnsPedidoCompra;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                                                              ');
    Query.SQL.Add('     tb_pedido_compra.pdc_id,                                                                                        ');
    Query.SQL.Add('     tb_pedido_compra.pdc_status,                                                                                    ');
    Query.SQL.Add('     tb_pedido_compra.pdc_dt_emissao,                                                                                ');
    Query.SQL.Add('     tb_pedido_compra.pdc_fornecedor,                                                                                ');
    Query.SQL.Add('     tb_pessoa.pes_rsocial_nome                                                                                      ');
    Query.SQL.Add(' from tb_pedido_compra                                                                                               ');
    Query.SQL.Add('    left outer join tb_pessoa on (tb_pedido_compra.pdc_fornecedor = tb_pessoa.pes_id)                                ');
    Query.SQL.Add(' where                                                                                                               ');
    Query.SQL.Add('       (tb_pedido_compra.pdc_empresa = :pdc_empresa)                                                                 ');
    Query.SQL.Add('     and                                                                                                             ');
    Query.SQL.Add('       (tb_pedido_compra.pdc_status <> ''C'')                                                                        ');
    Query.SQL.Add('     and                                                                                                             ');
    Query.SQL.Add('       (tb_pedido_compra.pdc_id = :pdc_id)                                                                           ');
    Query.SQL.Add(' order by tb_pedido_compra.pdc_dt_lancamento desc                                                                    ');
    Query.ParamByName('pdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pdc_id').AsInteger := pPedido;
    Query.Open;
    Query.FetchAll;
    if (Query.RecordCount > 0) then
    begin
      objPedCompra.PdcID          :=  Query.FieldByName('pdc_id').AsInteger;
      objPedCompra.PdcStatus      :=  Query.FieldByName('pdc_status').AsString;
      objPedCompra.PdcDtEmissao   :=  Query.FieldByName('pdc_dt_emissao').AsDateTime;
      objPedCompra.PdcFornecedor  :=  Query.FieldByName('pdc_fornecedor').AsInteger;
      objPedCompra.PdcRazaoSocial :=  Query.FieldByName('pes_rsocial_nome').AsString;
    end
    else
    begin
      objPedCompra.PdcID := 0;
    end;
    Query.Close;
    Result := objPedCompra;
  finally
    FreeAndNil(Query);
  end;
end;

  procedure AlterarStatusPedidoCompra(pAbertura: TParametro);
begin
  //Altero o Status
  UClassPedidoCompraNovo.IniciarCadastro('A', pAbertura);
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_STATUS.AsString := pAbertura.pString01;
  UClassPedidoCompraNovo.FinalizarCadastro('CON', 'A');
end;

procedure AbrirQueryPesquisa(pObjPedidoCompra: TPedidoCompra; pFiltro: String = ''; pOrder: String = '');
var
  SqlPadrao: string;
begin
  DMPedidoCompraNovo.fdqryPESQUISA_PEDIDO_COMPRA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoCompraNovo.fdqryPESQUISA_PEDIDO_COMPRA, False);
  DMPedidoCompraNovo.fdqryPESQUISA_PEDIDO_COMPRA.SQL.Clear;
  DMPedidoCompraNovo.fdqryPESQUISA_PEDIDO_COMPRA.SQL.Add(SqlPadrao);
  DMPedidoCompraNovo.fdqryPESQUISA_PEDIDO_COMPRA.SQL.Add(' where (tb_pedido_compra.pdc_empresa = :pdc_empresa)');

  if (pObjPedidoCompra.PdcStatus <> EmptyStr) then
    DMPedidoCompraNovo.fdqryPESQUISA_PEDIDO_COMPRA.SQL.Add(' and (tb_pedido_compra.pdc_status = ' + QuotedStr(pObjPedidoCompra.PdcStatus) + ')' );

  if (pObjPedidoCompra.PdcFornecedor > 0) then
    DMPedidoCompraNovo.fdqryPESQUISA_PEDIDO_COMPRA.SQL.Add(' and (tb_pedido_compra.pdc_fornecedor = ' + IntToStr(pObjPedidoCompra.PdcFornecedor) + ')' );

  //Natureza de operação
  if (pObjPedidoCompra.PdcNaturezaOperacao > 0) then
    DMPedidoCompraNovo.fdqryPESQUISA_PEDIDO_COMPRA.SQL.Add(' and (tb_pedido_compra.pdc_natureza_operacao = ' + IntToStr(pObjPedidoCompra.PdcNaturezaOperacao) + ')' );

  if ((pObjPedidoCompra.PdcDtFinal  > 0) and (pObjPedidoCompra.PdcDtFinal >= pObjPedidoCompra.PdcDtInicial)) then
  begin
    //Data Emissao
    if (pObjPedidoCompra.PdcTipoData = 'E') then
      DMPedidoCompraNovo.fdqryPESQUISA_PEDIDO_COMPRA.SQL.Add(' and (tb_pedido_compra.pdc_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pObjPedidoCompra.PdcDtInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pObjPedidoCompra.PdcDtFinal) + ')' );
    //Data Faturamento
    if (pObjPedidoCompra.PdcTipoData = 'V') then
      DMPedidoCompraNovo.fdqryPESQUISA_PEDIDO_COMPRA.SQL.Add(' and (tb_pedido_compra.pdc_dt_envio between ' + TGlobal.GetInstance.DataSQL(pObjPedidoCompra.PdcDtInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pObjPedidoCompra.PdcDtFinal) + ')' );
    //Data Entrega
    if (pObjPedidoCompra.PdcTipoData = 'R') then
      DMPedidoCompraNovo.fdqryPESQUISA_PEDIDO_COMPRA.SQL.Add(' and (tb_pedido_compra.pdc_dt_recebimento between ' + TGlobal.GetInstance.DataSQL(pObjPedidoCompra.PdcDtInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pObjPedidoCompra.PdcDtFinal) + ')' );
  end;

  // Natureza de operação
  if (pObjPedidoCompra.PdcNaturezaOperacao > 0) then
    DMPedidoCompraNovo.fdqryPESQUISA_PEDIDO_COMPRA.SQL.Add(' and (tb_pedido_compra.pdc_natureza_operacao = ' +
      IntToStr(pObjPedidoCompra.PdcNaturezaOperacao) + ')');

  if (pFiltro <> EmptyStr) then
    DMPedidoCompraNovo.fdqryPESQUISA_PEDIDO_COMPRA.SQL.Add(' and (' + pFiltro + ')');

  if (pOrder <> EmptyStr) then
    DMPedidoCompraNovo.fdqryPESQUISA_PEDIDO_COMPRA.SQL.Add(pOrder)
  else
    DMPedidoCompraNovo.fdqryPESQUISA_PEDIDO_COMPRA.SQL.Add(' order by tb_pedido_compra.pdc_id desc');

  DMPedidoCompraNovo.fdqryPESQUISA_PEDIDO_COMPRA.ParamByName('pdc_empresa').AsInteger := Tglobal.GetInstance.EmpId;
  DMPedidoCompraNovo.fdqryPESQUISA_PEDIDO_COMPRA.Open();
end;

// Situações
procedure IncluirDadosSituacaoPedidoCompra(pTipoAcao: string; pSituacao: integer);
var
  vAberturaSituacao: TParametro;
  vCodigoSituacao: integer;
begin
  // Incluir Situacao de Abertura da OS
  if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_CONFPDCC_SITUACAO_INCLUIR.AsInteger > 0) then
  begin
    // Gravar por causa da chave estrangeira
    DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Post;
    vAberturaSituacao.pInteger01 := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
    UClassPedidoCompraNovo.IniciarCadastroSituacao('I', vAberturaSituacao);
    try
      if (pTipoAcao = 'INCLUIR') then
        vCodigoSituacao := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_CONFPDCC_SITUACAO_INCLUIR.AsInteger
      else
      if (pTipoAcao = 'ENVIAR') then
        vCodigoSituacao := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_CONFPDCC_SITUACAO_ENVIAR.AsInteger
      else
      if (pTipoAcao = 'CANCELAR') then
        vCodigoSituacao := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_CONFPDCC_SITUACAO_CANCELAR.AsInteger
      else
      if (pTipoAcao = 'REC_TOTAL') then
        vCodigoSituacao := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_CONFPDCC_SITUACAO_REC_TOTAL.AsInteger
      else
      if (pTipoAcao = 'REC_PARCIAL') then
        vCodigoSituacao := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA_CONFPDCC_SITUACAO_REC_PARCIAL.AsInteger;

      if (pSituacao > 0) then
        vCodigoSituacao := pSituacao;

      DMPedidoCompraNovo.fdqryTB_PED_COMPRA_SITPDCS_SITUACAO.AsInteger := vCodigoSituacao;
    finally
      UClassPedidoCompraNovo.FinalizarCadastroSituacao('CON', 'I');
      DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Edit;
      DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_SITUACAO.AsInteger := vCodigoSituacao;
    end;
  end;
end;

procedure AbrirQuerySituacao(pAbertura: TParametro);
begin
  DMPedidoCompraNovo.fdqryTB_PED_COMPRA_SIT.Close;
  DMPedidoCompraNovo.fdqryTB_PED_COMPRA_SIT.ParamByName('pdcs_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompraNovo.fdqryTB_PED_COMPRA_SIT.ParamByName('pdcs_pedido_compra').AsInteger := pAbertura.pInteger01;
  DMPedidoCompraNovo.fdqryTB_PED_COMPRA_SIT.ParamByName('pdcs_sequencia').AsInteger := pAbertura.pInteger02;
  DMPedidoCompraNovo.fdqryTB_PED_COMPRA_SIT.Open;
end;

procedure AbrirQueryListaSituacoes(pAberturaItem: TParametro);
begin
  DMPedidoCompraNovo.fdqryLISTA_PED_COMPRA_SIT.Close;
  DMPedidoCompraNovo.fdqryLISTA_PED_COMPRA_SIT.ParamByName('pdcs_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompraNovo.fdqryLISTA_PED_COMPRA_SIT.ParamByName('pdcs_pedido_compra').AsInteger := pAberturaItem.pInteger01;
  DMPedidoCompraNovo.fdqryLISTA_PED_COMPRA_SIT.Open();
end;

procedure FecharQueryListaSituacoes();
begin
  DMPedidoCompraNovo.fdqryLISTA_PED_COMPRA_SIT.Close;
end;

procedure FinalizarCadastroSituacao(Botao, Acao: string);
var
  mensagem: string;
  vPDCID, vPDCItem: string; // Variavel para armazenar ID e Nome para Auditoria
  vSituacao: TSituacao;
  vCodSituacao: Integer;
begin
  if (Botao = 'CON') then
  begin
    vCodSituacao := DMPedidoCompraNovo.fdqryTB_PED_COMPRA_SITPDCS_SITUACAO.AsInteger;
    vPDCID := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString;
    vSituacao := UClassSituacao.RetornaDadosSituacao(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_SITUACAO.AsInteger);
    try
      vPDCItem := 'Situação: ' + DMPedidoCompraNovo.fdqryTB_PED_COMPRA_SITPDCS_SITUACAO.AsString + ' - ' + vSituacao.SitDescricao;
    finally
      FreeAndNil(vSituacao);
    end;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      // Gravar OS Item
      if (DMPedidoCompraNovo.fdqryTB_PED_COMPRA_SIT.State in [dsEdit, dsInsert]) then
        DMPedidoCompraNovo.fdqryTB_PED_COMPRA_SIT.Post;
    end
    else if (Acao = 'E') then
    begin
      // Excluir OS
      DMPedidoCompraNovo.fdqryTB_PED_COMPRA_SIT.Delete;
    end;
    // Auditar se Estiver Alterando OS e Ação do Item for diferente de Visualizar
    if (vAcaoManutencao = 'A') and (Acao <> 'V') then
    begin
      QrySitAnterior := DMPedidoCompraNovo.fdqryTB_PED_COMPRA_SIT;
      UClassAuditoria.AuditarQuery('TB_PEDIDO_COMPRA',
                                   'PEDIDO COMPRA SITUAÇÃO',
                                   vPDCID,
                                   vPDCItem,
                                   Acao,
                                   getNow,
                                   QrySitAnterior,
                                   QrySitNovo,
                                   DMPedidoCompraNovo.fdtrnsPedidoCompra,
                                   TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMPedidoCompraNovo.fdqryTB_PED_COMPRA_SIT.State in [dsEdit, dsInsert]) then
      DMPedidoCompraNovo.fdqryTB_PED_COMPRA_SIT.Cancel;
  end;
  DMPedidoCompraNovo.fdqryTB_PED_COMPRA_SIT.Close;
end;

procedure IniciarCadastroSituacao(Acao: string; pAbertura: TParametro);
begin
  DMPedidoCompraNovo.fdqryTB_PED_COMPRA_SIT.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQuerySituacao(pAbertura);

    // 2 - Incluir o novo registro
    DMPedidoCompraNovo.fdqryTB_PED_COMPRA_SIT.Insert;

    // 3 - Buscar o ultimo sequencial
    DMPedidoCompraNovo.fdqryTB_PED_COMPRA_SITPDCS_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMPedidoCompraNovo.fdqryTB_PED_COMPRA_SITPDCS_PEDIDO_COMPRA.AsInteger := pAbertura.pInteger01;
    DMPedidoCompraNovo.fdqryTB_PED_COMPRA_SITPDCS_SEQUENCIA.AsInteger := UClassPedidoCompraNovo.SequencialPedidoCompraSituacao(pAbertura.pInteger01);

    // 4 - Preecher os campos chave
    DMPedidoCompraNovo.fdqryTB_PED_COMPRA_SITPDCS_DATA.AsDateTime := getDate;
    DMPedidoCompraNovo.fdqryTB_PED_COMPRA_SITPDCS_HORA.AsDateTime := getNow;
    DMPedidoCompraNovo.fdqryTB_PED_COMPRA_SITPDCS_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuerySituacao(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMPedidoCompraNovo.fdqryTB_PED_COMPRA_SIT.Edit;

    // Copiar Query para Auditar
    QrySitAnterior := TFDQuery.Create(nil);
    QrySitAnterior.Connection := DMBase.fdconBase;
    QrySitAnterior.Transaction := DMPedidoCompraNovo.fdtrnsPedidoCompra;
    QrySitAnterior.Close;
    QrySitAnterior.SQL.Clear;
    QrySitAnterior.SQL.Text := DMPedidoCompraNovo.fdqryTB_PED_COMPRA_SIT.SQL.Text;
    QrySitAnterior.ParamByName('pdcs_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QrySitAnterior.ParamByName('pdcs_pedido_compra').AsInteger := pAbertura.pInteger01;
    QrySitAnterior.ParamByName('pdcs_sequencia').AsInteger := pAbertura.pInteger02;
    QrySitAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    AbrirQuerySituacao(pAbertura);
  end;
end;

function SequencialPedidoCompraSituacao(pID: Integer; Transacao: TFdTransaction = nil): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;

    if Transacao = nil then
      Query.Transaction := DMPedidoCompraNovo.fdtrnsPedidoCompra
    else
      Query.Transaction := Transacao;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_pedido_compra_sit.pdcs_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_pedido_compra_sit                                                   ');
    Query.SQL.Add('where                                                                       ');
    Query.SQL.Add('  (tb_pedido_compra_sit.pdcs_empresa = :pdcs_empresa) and                   ');
    Query.SQL.Add('  (tb_pedido_compra_sit.pdcs_pedido_compra = :pdcs_pedido_compra)           ');
    Query.ParamByName('pdcs_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pdcs_pedido_compra').AsInteger := pID;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure ExcluirAPedidoCompraSituacao(pID: Integer; Transacao: TFdTransaction = nil);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;

    if Transacao = nil then
      Query.Transaction := DMPedidoCompraNovo.fdtrnsPedidoCompra
    else
      Query.Transaction := Transacao;

    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_pedido_compra_sit                     ');
    Query.SQL.Add(' where (pdcs_empresa = :pdcs_empresa) and             ');
    Query.SQL.Add('      (pdcs_pedido_compra = :pdcs_pedido_compra)      ');
    Query.ParamByName('pdcs_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pdcs_pedido_compra').AsInteger := pID;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AlterarSituacaoPedidoCompra(pID: Integer);
var
  pAberturaPed, pAberturaSit: TParametro;
begin
  pAberturaPed.pInteger01 := pID;
  UClassPedidoCompraNovo.IniciarCadastro('A', pAberturaPed);
  try
    pAberturaSit.pInteger01 := DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
    pAberturaSit.pInteger02 := 0;
    FrmManPedidoCompraSit := TFrmManPedidoCompraSit.Create(nil, 'I', pAberturaSit);
    try
      if (FrmManPedidoCompraSit.ShowModal = mrok) then
      begin
        DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_SITUACAO.AsInteger := UClassPedidoCompraNovo.RetornarSituacaoAtualPedidoCompra(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);
        UClassPedidoCompraNovo.FinalizarCadastro('CON', 'A');
      end;
    finally
      FrmManPedidoCompraSit.Release;
    end;
  finally
    if (DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Active) then
      UClassPedidoCompraNovo.FinalizarCadastro('CAN', 'A');
  end;
end;

function RetornarSituacaoAtualPedidoCompra(pID: Integer; Transacao: TFdTransaction = nil): Integer;
var
  Query: TFDQuery;
  vSituacao: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;

    if Transacao = nil then
      Query.Transaction := DMPedidoCompraNovo.fdtrnsPedidoCompra
    else
      Query.Transaction := Transacao;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select first 1                                                                                     ');
    Query.SQL.Add('     coalesce(tb_pedido_compra_sit.pdcs_situacao, 0) as pdcs_situacao                               ');
    Query.SQL.Add(' from tb_pedido_compra_sit                                                                          ');
    Query.SQL.Add(' where                                                                                              ');
    Query.SQL.Add('       (tb_pedido_compra_sit.pdcs_empresa = :pdcs_empresa)                                          ');
    Query.SQL.Add('    and                                                                                             ');
    Query.SQL.Add('       (tb_pedido_compra_sit.pdcs_pedido_compra = :pdcs_pedido_compra)                              ');
    Query.SQL.Add(' order by tb_pedido_compra_sit.pdcs_data desc, tb_pedido_compra_sit.pdcs_hora desc                  ');
    Query.ParamByName('pdcs_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pdcs_pedido_compra').AsInteger := pID;
    Query.Open;
    vSituacao := Query.FieldByName('pdcs_situacao').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
    Result := vSituacao;
  end;
end;

procedure AbrirQueryLookupsSit(Acao: string);
begin
  UClassPessoa.AbrirQueryPesquisa(Acao);
  UClassSituacao.AbrirQueryPesquisa(Acao, 'PC');
end;

procedure FecharQueryLookup;
begin
  UClassPessoa.FecharQueryPesquisa;
  UClassSituacao.FecharQueryPesquisa;
end;

function RetornarUltimaSituacaoValida(pID: Integer; Transacao: TFdTransaction = nil): Integer;
var
  Query: TFDQuery;
  vSituacao: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;

    if Transacao = nil then
      Query.Transaction := DMPedidoCompraNovo.fdtrnsPedidoCompra
    else
      Query.Transaction := Transacao;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select first 1                                                                              ');
    Query.SQL.Add('    coalesce(sit.pdcs_situacao, 0) as pdcs_situacao                                          ');
    Query.SQL.Add(' from tb_pedido_compra_sit sit                                                               ');
    Query.SQL.Add('    left outer join tb_pedido_compra_config conf on (conf.pdcc_empresa = sit.pdcs_empresa)   ');
    Query.SQL.Add(' where                                                                                       ');
    Query.SQL.Add('    (sit.pdcs_empresa = :pdcs_empresa)                                                       ');
    Query.SQL.Add('    and (sit.pdcs_pedido_compra = :pdcs_pedido_compra)                                       ');
    Query.SQL.Add('    and (sit.pdcs_situacao <> conf.pdcc_situacao_rec_parcial)                                ');
    Query.SQL.Add('    and (sit.pdcs_situacao <> conf.pdcc_situacao_rec_total)                                  ');
    Query.SQL.Add('    and (sit.pdcs_situacao <> conf.pdcc_situacao_cancelar)                                   ');
    Query.SQL.Add(' order by sit.pdcs_data desc, sit.pdcs_hora desc                                             ');
    Query.ParamByName('pdcs_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pdcs_pedido_compra').AsInteger := pID;
    Query.Open;
    vSituacao := Query.FieldByName('pdcs_situacao').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
    Result := vSituacao;
  end;
end;

procedure ExcluirPedidoCompraSituacoes(pPedidoCompra: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := TFDTransaction(DMPedidoCompraNovo.fdqryTB_PEDIDO_COMPRA.Transaction);

    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_pedido_compra_sit                ');
    Query.SQL.Add(' where (pdcs_empresa = :pdcs_empresa) and        ');
    Query.SQL.Add('      (pdcs_pedido_compra = :pdcs_pedido_compra) ');
    Query.ParamByName('pdcs_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pdcs_pedido_compra').AsInteger := pPedidoCompra;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

//Controle de Qualidade
procedure AbrirProdutoLoteContQualidade(pPedido: integer);
begin
  DMPedidoCompraNovoControleQualidade.fdqryLISTA_PRODUTOS.Close;
  DMPedidoCompraNovoControleQualidade.fdqryLISTA_PRODUTOS.ParamByName('pdci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompraNovoControleQualidade.fdqryLISTA_PRODUTOS.ParamByName('pdci_pedido_compra').AsInteger := pPedido;
  DMPedidoCompraNovoControleQualidade.fdqryLISTA_PRODUTOS.Open();
end;

procedure AbrirMovLoteContQualidade(pPedido, pProduto: integer);
begin
  DMPedidoCompraNovoControleQualidade.fdqryLISTA_LOTES.Close;
  DMPedidoCompraNovoControleQualidade.fdqryLISTA_LOTES.ParamByName('lmov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompraNovoControleQualidade.fdqryLISTA_LOTES.ParamByName('lmov_id_origem').AsInteger := pPedido;
  DMPedidoCompraNovoControleQualidade.fdqryLISTA_LOTES.ParamByName('lot_produto').AsInteger := pProduto;
  DMPedidoCompraNovoControleQualidade.fdqryLISTA_LOTES.Open();
end;

procedure FecharProdutoLoteContQualidade;
begin
  DMPedidoCompraNovoControleQualidade.fdqryLISTA_PRODUTOS.Close;
  DMPedidoCompraNovoControleQualidade.fdqryLISTA_LOTES.Close;
end;

procedure ExcluirMovimentacaoContQualidade;
var
  Query: TFDQuery;
  vSituacao: Integer;
begin
//  Query := TFDQuery.Create(nil);
//  try
//    Query.Connection := DMBase.fdconBase;
//
//    if Transacao = nil then
//      Query.Transaction := DMPedidoCompraNovo.fdtrnsPedidoCompra
//    else
//      Query.Transaction := Transacao;
//
//    Query.Close;
//    Query.SQL.Clear;
//    Query.SQL.Add(' select first 1                                                                              ');
//    Query.SQL.Add('    coalesce(sit.pdcs_situacao, 0) as pdcs_situacao                                          ');
//    Query.SQL.Add(' from tb_pedido_compra_sit sit                                                               ');
//    Query.SQL.Add('    left outer join tb_pedido_compra_config conf on (conf.pdcc_empresa = sit.pdcs_empresa)   ');
//    Query.SQL.Add(' where                                                                                       ');
//    Query.SQL.Add('    (sit.pdcs_empresa = :pdcs_empresa)                                                       ');
//    Query.SQL.Add('    and (sit.pdcs_pedido_compra = :pdcs_pedido_compra)                                       ');
//    Query.SQL.Add('    and (sit.pdcs_situacao <> conf.pdcc_situacao_rec_parcial)                                ');
//    Query.SQL.Add('    and (sit.pdcs_situacao <> conf.pdcc_situacao_rec_total)                                  ');
//    Query.SQL.Add('    and (sit.pdcs_situacao <> conf.pdcc_situacao_cancelar)                                   ');
//    Query.SQL.Add(' order by sit.pdcs_data desc, sit.pdcs_hora desc                                             ');
//    Query.ParamByName('pdcs_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//    Query.ParamByName('pdcs_pedido_compra').AsInteger := pID;
//    Query.Open;
//    vSituacao := Query.FieldByName('pdcs_situacao').AsInteger;
//    Query.Close;
//  finally
//    FreeAndNil(Query);
//    Result := vSituacao;
//  end;

end;

procedure AbrirControleQualidade(pPedido: integer);
begin
  DMPedidoCompraNovoControleQualidade.fdqryLISTA_CONTROLE_QUALIDADE.Close;
  DMPedidoCompraNovoControleQualidade.fdqryLISTA_CONTROLE_QUALIDADE.ParamByName('clq_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompraNovoControleQualidade.fdqryLISTA_CONTROLE_QUALIDADE.ParamByName('clq_id_origem').AsInteger := pPedido;
  DMPedidoCompraNovoControleQualidade.fdqryLISTA_CONTROLE_QUALIDADE.Open();
end;

end.



