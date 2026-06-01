unit UClassPedidoCompra;

interface

uses UClassGlobal, UDMPedidoCompra, UClassFornecedor, System.SysUtils, FireDAC.Comp.Client, UDMBase, DB, System.Classes,
     Messages, Variants, Dialogs, ComObj, Vcl.Forms, Vcl.Controls, System.Math, CxGridDBTableView;

  procedure AbrirQueryLista;
  procedure FecharQueryLista();
  procedure FiltrarQueryPedidoCompra(pStatus, pPedido, pFornecedor, pProduto, pTipoData:string; pDataInicial, pDataFinal: TDate);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure AbrirQueryLookups();
  procedure FecharQueryLookups();
  procedure CalcularValorPedidoCompra(Acao: string);
  function RetornaQueryPesquisa(ID_Pedido : integer) : TFDQuery;

  // Itens
  procedure AbrirQueryListaItens(pAberturaItem: TParametro);
  procedure FecharQueryListaItens();
  procedure FinalizarCadastroItem(Botao, Acao: string);
  procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
  procedure AbrirQueryItem(pAbertura: TParametro);
  function SequencialPedidoCompraItem(pNotaFiscal: Integer): Integer;
  procedure ExcluirPedidoCompraItem(pPedidoCompra: integer);
  procedure CalcularValorUnitario();
  procedure CalcularValorPedidoCompraItem(Acao: string);
  function VerificaExistenciaProduto(pPedidoCompra, pProduto, pGrade: Integer): Boolean;

  // Importar Catalogo
  procedure AbrirQueryLookupImportarProdutos();
  procedure FecharQueryLookupImportarProdutos();
  procedure ImportarProdutos(pGrupo, pMarca, pTipoEstoque, pOpcaoEstoque, pOpcaoQtde: Integer; pAcimaMinimo: Currency);
  function VerificaProdutosImportado(pPedidoCompra, pCatalogo: integer): Boolean;

  // Impressao e envio Pedido Compra
  procedure AbrirQueryRelPedidoCompra(pPedidoCompra: Integer);
  procedure FecharQueryRelPedidoCompra;
  procedure MontarImpressao(pPedidoCompra: Integer);
  procedure MontarImpressaoConferencia(pPedidoCompra: Integer);
  procedure ExportarRelPDF(pPedidoCompra: Integer);
  procedure EnviarPedidoEmail(pAssunto, pMensagem: string; pListaDestinatarios, pListaAnexos: TStringList);
  procedure ImprimirPedidoCompra(pPedidoCompra: Integer);
  procedure ImprimirPedidoCompraConferencia(pPedidoCompra: Integer);
  procedure ImprimirPedidoCompraExcel(pPedidoCompra: Integer);

  //  Configuração Pedido Compra
  procedure AbrirQueryConf();
  procedure IniciarCadastroConf();
  procedure FinalizarCadastroConf(Botao: string);
  procedure GerarExcel(Consulta: TFDQuery ; cPath: string);

  // Receber Pedido de Compra
  procedure ReceberTudo(pPedidoCompra: Integer);
  procedure MovimentarEstoque(pAcao : string);
  procedure AtualizarDadosPedidoCompra(pAcao: string);
  procedure MudarStatusDosItens(pPedidoCompra: Integer);
  function VerificaQuantidadeRecebida(pPedidoCompra: Integer): Currency;
  procedure RetirarNumeroNotaFiscal(pPedidoCompra: Integer);

  // Relatorio itens comprados
  procedure AbrirQueryItensComprados(pQuebra, pSistema, pStatus, pTipoData, pGrupo, pMarca, pFornecedor, pProduto: string; pDataInicial, pDataFinal: TDate);
  procedure FecharQueryItensComprados();

  // Financeiro
  procedure AbrirQueryListaPagamentos(pAberturaItem: TParametro);
  procedure AtualizarQueryListaPagamentos(pAberturaItem: TParametro);
  procedure FecharQueryListaPagamentos();
  procedure ExcluirFinanceiro();

  // Lançar Custo
  procedure AbrirQueryListaCusto(pPedidoCompra: integer);
  procedure AtualizarQueryListaCusto(pPedidoCompra: integer);
  procedure FecharQueryListaCusto();
  procedure AbrirQueryCusto(pAbertura: TParametro);
  procedure IncluirCustoProdutos();
  procedure ExcluirCustoProduto(pPedidoCompra: integer);
  procedure IniciarProdutoCusto(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastroCusto(Botao, Acao: string);
  function ConferirRecebimentoProdutos() : Integer;
  procedure CalcularPrecoVendaProduto();
  procedure CalcularLucroProduto();
  procedure CalcularCustoAdicional(pValor: Currency);
  procedure MarcarDesmarcarCustos(pSelecionar: string);
  procedure DesmarcarGondola();
  procedure AtualizarCustoProdutos();
  procedure EnviarProdutosGondola();

  //Gerar novo pedido com quantidades faltantes no pedido recebido
  procedure GerarPedidoExcedente(pAbertura : TParametro);
  function IncluirPedidoExcedenteMestre(pAbertura: TParametro): integer;

  // Selecionar Recebimentos
  procedure AbrirQuerySelecionarProdutos(pAbertura: TParametro);
  procedure FecharQuerySelecionarProdutos;
  procedure MarcarProdutos(str: string);
  procedure FiltrarQuerySelecionarProdutos(pTipoProd, pQualEstoque, pOpcoes, pPosicao: string; pDias, pGrupo, pMarca: Integer; pDtInicial, pDtFinal: TDate);
  procedure ImportarItensPedidoCompra();

  procedure AlterarStatusPedidoCompra(pStatus: string; pID: Integer);
  function AbrirManutencao(AOwner: TComponent; pAcao: String; pAbertura: TParametro): integer;

  procedure OnCalcFields();

  var
  // Querys para Lançar a Auditoria
    QryAnterior, QryNovo, QryAnteriorConf, QryNovoConf: TFDQuery;
    QryItemAnterior, QryItemNovo: TFDQuery;
    vAcaoManutencao: string; // Variavel que vai controlar a Ação do formulario de Manutenção
                             // Importante para verificar se Manutenção Abriu como Edição grava Auditoria dos Itens
    vAcaoConf: string;

implementation

uses UClassAuditoria, UClassUnidadeMedida, UClassProdMarca,
  UClassProdGrupo, UClassProduto, UDMProduto, UClassPagamento, UClassRegistroUtilizado, UManPedidoCompra;

function RetornaQueryPesquisa(ID_Pedido : integer) : TFDQuery;
begin
  DMPedidoCompra.fdqryPESQUISA_PEDIDO_COMPRA.Close;
  DMPedidoCompra.fdqryPESQUISA_PEDIDO_COMPRA.ParamByName('pdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompra.fdqryPESQUISA_PEDIDO_COMPRA.ParamByName('pdc_id').AsInteger := ID_Pedido;
  Result := DMPedidoCompra.fdqryPESQUISA_PEDIDO_COMPRA;
end;

procedure AbrirQueryLista;
var
  SqlPadrao: String;
begin
  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA);
  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.SQL.Clear;
  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.SQL.Add(SqlPadrao);

  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.SQL.Add(' where                                                         ');
  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.SQL.Add('   (                                                           ');
  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.SQL.Add('      (tb_pedido_compra.pdc_empresa = :pdc_empresa)            ');

  if ((TGlobal.GetInstance.EmpTipoEmpresa = 'B') or (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_MOSTRAR_ABERTAS.AsString = 'S')) then //semijoias
    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.SQL.Add(' and ((tb_pedido_compra.pdc_status = ''A'') or (tb_pedido_compra.pdc_status = ''P''))  ')
  else
  begin
    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.SQL.Add('   and (tb_pedido_compra.pdc_dt_emissao = :pdc_dt_emissao)   ');
    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.ParamByName('pdc_dt_emissao').AsDate := getDate;
  end;

  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.SQL.Add('   )                                                           ');
  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.SQL.Add('order by tb_pedido_compra.pdc_id desc                          ');

  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.ParamByName('pdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.Open();
end;

procedure FecharQueryLista();
begin
  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.Close;
  if (DMPedidoCompra.fdtrnsPedidoCompra.Active) then
    DMPedidoCompra.fdtrnsPedidoCompra.Commit;
end;

procedure FiltrarQueryPedidoCompra(pStatus, pPedido, pFornecedor, pProduto, pTipoData:string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA);
  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.SQL.Clear;
  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.SQL.Add(SqlPadrao);
  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.SQL.Add(' where (tb_pedido_compra.pdc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pStatus <> EmptyStr) then
    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.SQL.Add(' and (tb_pedido_compra.pdc_status = ' + QuotedStr(pStatus) + ')' );

  if (pPedido <> EmptyStr) then
    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.SQL.Add(' and (tb_pedido_compra.pdc_id = ' + pPedido + ')' );

  if (pFornecedor <> EmptyStr) then
    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.SQL.Add(' and (tb_pedido_compra.pdc_fornecedor = ' + pFornecedor + ')' );


   //Data Emissao
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) and (pTipoData = 'E') then
    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.SQL.Add(' and (tb_pedido_compra.pdc_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );
  //Data Faturamento
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) and (pTipoData = 'N') then
    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.SQL.Add(' and (tb_pedido_compra.pdc_dt_envio between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );
  //Data Entrega
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) and (pTipoData = 'R') then
    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.SQL.Add(' and (tb_pedido_compra.pdc_dt_recebimento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );
  //Produto
  if (pProduto <> EmptyStr) then
  begin
    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.SQL.Add(' and (tb_pedido_compra.pdc_id in (select tb_pedido_compra_item.pdci_pedido_compra                                               ');
    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.SQL.Add('                                   from tb_pedido_compra_item                                                                 ');
    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.SQL.Add('                                   where                                                                                     ');
    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.SQL.Add('                                     (tb_pedido_compra_item.pdci_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')       ');
    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.SQL.Add('                                     and                                                                                     ');
    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.SQL.Add('                                     (tb_pedido_compra_item.pdci_produto = ' + pProduto + ')                                  ');
    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.SQL.Add('                                )                                                                                            ');
    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.SQL.Add('     )                                                                                                                       ');
  end;

  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.SQL.Add(' order by tb_pedido_compra.pdc_id desc');
  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.Open();
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMPedidoCompra.fdtrnsPedidoCompra.StartTransaction;
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.Close;
  vAcaoManutencao := Acao;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    pAbertura.pInteger02 := 0;
    UClassPedidoCompra.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.Insert;

    // 3 - Buscar o ultimo sequencial
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_PEDIDO_COMPRA');
    pAbertura.pInteger01 := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;

    // 4 - Preecher os campos chave
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_STATUS.AsString := 'A';
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_LANCAMENTO.AsDateTime := getNow;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_EMISSAO.AsDateTime := getDate;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_TOTAL.AsCurrency := 0;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_DESCONTO.AsCurrency := 0;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_FRETE.AsCurrency := 0;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_DESPESAS.AsCurrency := 0;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_IPI.AsCurrency := 0;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_USUARIO.AsFloat := TGlobal.GetInstance.UsuId;

    // 5 - Aplicar um commit não cíclico
    if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.State in [dsEdit, dsInsert]) then
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.Post;
    if (DMPedidoCompra.fdtrnsPedidoCompra.Active) then
      DMPedidoCompra.fdtrnsPedidoCompra.CommitRetaining;

    UClassPedidoCompra.AbrirQuery(pAbertura);
    // 6 - Colocar o dataset em modo de edição
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.Edit;

  end;
  if (Acao = 'A') or (Acao = 'R') or (Acao = 'N') then
  begin
    // 1 - Abrir o dataset
    UClassPedidoCompra.AbrirQuery(pAbertura);

    // 2 - Colocar o dataset em modo de edição
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.Edit;
    if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_STATUS.AsString = 'E') then
    begin
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_STATUS.AsString := 'A';
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_ENVIO.Clear;
    end;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMPedidoCompra.fdtrnsPedidoCompra;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.SQL.Text;
    QryAnterior.ParamByName('pdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('pdc_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassPedidoCompra.AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vPedidoId, vDesc: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vPedidoId   := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString;
    vDesc := 'PEDIDO COMPRA: ' + DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'E') or (Acao = 'R') or (Acao = 'N') then
    begin
      // Calcular totais
      UClassPedidoCompra.CalcularValorPedidoCompra(Acao);
      if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_ENVIO.AsDateTime > 0) and (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_STATUS.AsString = 'A') then
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_STATUS.AsString := 'E';

      if (Botao = 'CON') and (Acao = 'R') then
      begin
        // Lançamento dos custos
        if (Acao = 'I') or (Acao = 'R') and (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_OBRIGAR_CUSTOS.AsString = 'S') then
        begin
          if not(DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Active) or not(DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.RecordCount > 0) then
          begin
            UClassPedidoCompra.IncluirCustoProdutos();
            DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Refresh;
          end;
          // Alterar Preço de Custo e Venda dos produtos
          UClassPedidoCompra.AtualizarCustoProdutos();
        end;

        // Enviar produtos pra Gôndola
        UClassPedidoCompra.EnviarProdutosGondola();

        // Desmarcar Gôndola
        UClassPedidoCompra.DesmarcarGondola();

        // Desmarcar custos
        UClassPedidoCompra.MarcarDesmarcarCustos('N');
      end;

      if (Acao = 'R') or (Acao = 'N') then
      begin
        // Movimenta Estoque
        UClassPedidoCompra.MovimentarEstoque(Acao);
        // Alterar Status Pedido
        UClassPedidoCompra.AtualizarDadosPedidoCompra(Acao);
      end;
    end
    else
    if (Acao = 'C') then
    begin
      // Se status Recebido Cancela Recebimento
      if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_STATUS.AsString = 'R') or (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_STATUS.AsString = 'P') then
      begin
        //Exluir Custos dos Produtos.
        UClassProduto.ExcluirProdutoCusto('COMPRA', DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger, DMPedidoCompra.fdtrnsPedidoCompra);

        // Excluir Pagamentos
        UClassPedidoCompra.ExcluirFinanceiro();

        // Movimenta Estoque
        UClassPedidoCompra.MovimentarEstoque(Acao);

        // Se acao for INCLUIR ou ALTERAR exclui toda movimentação existente para essa Compra
        UClassProduto.ExcluirMovimentacaoEstoque('COMPRA', DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger, 0, DMPedidoCompra.fdtrnsPedidoCompra);

        // Mudar status dos itens
        UClassPedidoCompra.MudarStatusDosItens(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);

        DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.Edit;
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.Clear;
        // Se data de Envio Maior que 0 Status ENVIADO
        if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_ENVIO.AsDateTime > 0) then
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_STATUS.AsString := 'E'
        else
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_STATUS.AsString := 'A';
      end
      else
      begin
        // Coloca Query em Edição e muda Status para CANCELADO
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.Edit;
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_STATUS.AsString := 'C';
        //Retira o número da nota fiscal do pedido
        UClassPedidoCompra.RetirarNumeroNotaFiscal(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);
      end;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Itens
      UClassPedidoCompra.ExcluirPedidoCompraItem(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);

      // Excluir Pedido Compra
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if ((Acao = 'R') or (Acao = 'N')) then  Acao := 'A';
      QryNovo := DMPedidoCompra.fdqryTB_PEDIDO_COMPRA;
      UClassAuditoria.AuditarQuery('TB_PEDIDO_COMPRA', 'PEDIDO COMPRA', vPedidoId, vDesc, Acao, getNow, QryAnterior, QryNovo, DMPedidoCompra.fdtrnsPedidoCompra, TGlobal.GetInstance.UsuId);
    end;
    // Gravar Pedido
    if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.State in [dsEdit, dsInsert]) then
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.Post;
    // Comitar e fechar Transação
    if (DMPedidoCompra.fdtrnsPedidoCompra.Active) then
      DMPedidoCompra.fdtrnsPedidoCompra.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') or (Acao = 'N') then
    begin
      if (not(DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.Active)) then
        Exit;

      // Excluir Itens
      UClassPedidoCompra.ExcluirPedidoCompraItem(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);

      // Excluir Demonstrativo
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.Delete;
      if (DMPedidoCompra.fdtrnsPedidoCompra.Active) then
        DMPedidoCompra.fdtrnsPedidoCompra.Commit;
    end
    else
    if (Acao = 'R') then
    begin
      //Excluir Financeiro
      UClassPedidoCompra.ExcluirFinanceiro;

      UClassPedidoCompra.MudarStatusDosItens(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);

      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.Clear;

      // Gravar Pedido
      if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.State in [dsEdit, dsInsert]) then
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.Post;
      if (DMPedidoCompra.fdtrnsPedidoCompra.Active) then
        DMPedidoCompra.fdtrnsPedidoCompra.Commit;
    end
    else
    begin
      if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.State in [dsEdit]) then
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.Cancel;
      if (DMPedidoCompra.fdtrnsPedidoCompra.Active) then
        DMPedidoCompra.fdtrnsPedidoCompra.Rollback;
    end;
  end;
  // Fechar Query Lista Itens
  UClassPedidoCompra.FecharQueryListaItens;
  // Fechar Query Manutenção
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.Close;
  // Fechar Query Lookup
  UClassPedidoCompra.FecharQueryLookups;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir todas Querys Lookups Necessárias
  UClassPedidoCompra.AbrirQueryLookups();

  // Abrir Query Lista Itens
  UClassPedidoCompra.AbrirQueryListaItens(pAbertura);

  // Abrir Query Lista Recebimentos
  UClassPedidoCompra.AbrirQueryListaPagamentos(pAbertura);

  // Abrir Query Lista Custos
  UClassPedidoCompra.AbrirQueryListaCusto(pAbertura.pInteger01);

  // Abrir Query para manutenção da Nota Fiscal
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.Close;
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.ParamByName('pdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.ParamByName('pdc_id').AsInteger := pAbertura.pInteger01;
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.Open;
end;

procedure AbrirQueryLookups();
begin
  // Abrir Query para Lookup
  UClassFornecedor.AbrirQueryPesquisa;
  UClassUnidadeMedida.AbrirQueryPesquisa;
end;

procedure FecharQueryLookups();
begin
  UClassFornecedor.FecharQueryPesquisa;
  UClassUnidadeMedida.FecharQueryPesquisa;
end;

procedure CalcularValorPedidoCompra(Acao: string);
var
  vVALOR_PEDIDO: Currency;
  vVALOR_RECEBIDO: Currency;
  vPESO_BRUTO: Currency;
  vPESO_LIQUIDO: Currency;
  vMETRAGEM_CUBICA: Currency;
  vVOLUME: Currency;
  vCUSTO_TOTAL: Currency;
begin
  if ((Acao = 'I') or (Acao = 'A') or (Acao = 'R')) then
  begin
    // Calcular Valor Pedido
    UClassPedidoCompra.OnCalcFields();

    vVALOR_PEDIDO := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_TOTAL_PEDIDO.AsCurrency;
    vVALOR_RECEBIDO := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_TOTAL_RECEBIDO.AsCurrency;
    vPESO_BRUTO := TGlobal.GetInstance.Arredondar(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_PESO_BRUTO.AsCurrency, 2);
    vPESO_LIQUIDO := TGlobal.GetInstance.Arredondar(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_PESO_LIQUIDO.AsCurrency, 2);
    vMETRAGEM_CUBICA := TGlobal.GetInstance.Arredondar(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_METRAGEM_CUBICA.AsCurrency, 2);
    vVOLUME := TGlobal.GetInstance.Arredondar(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_VOLUME.AsCurrency, 2);
    vCUSTO_TOTAL := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_RECEBIDO.AsCurrency +
                                                                      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_CUSTO_ADICIONAL.AsCurrency;


    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_PEDIDO.AsCurrency  := vVALOR_PEDIDO;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_RECEBIDO.AsCurrency := vVALOR_RECEBIDO;

    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_PESO_BRUTO.AsCurrency := vPESO_BRUTO;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_PESO_LIQUIDO.AsCurrency := vPESO_LIQUIDO;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_METRAGEM_CUBICA.AsCurrency := vMETRAGEM_CUBICA;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VOLUME.AsCurrency := vVOLUME;

    // Custo Total
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_CUSTO_TOTAL.AsCurrency := vCUSTO_TOTAL;
  end;

//
//
//  if ((Acao = 'I') or (Acao = 'A') or (Acao = 'R') or (Acao = 'N')) then
//  begin
//    // Calcular Valor Pedido
//    //DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.OnCalcFields(DMPedidoCompra.fdqryTB_PEDIDO_COMPRA);
//
//
//
//
//    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_TOTAL.AsCurrency := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_TOTAL_PEDIDO.AsCurrency;
//
//    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_RECEBIDO.AsCurrency := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_TOTAL_RECEBIDO.AsCurrency;
//    // Custo Total
//    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_TOTAL_CUSTO.AsCurrency := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_TOTAL_CUSTO.AsCurrency;
//    // Custo total recebido
//    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_TOTAL_CUSTO_RECEBIDO.AsCurrency := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_TOTAL_CUSTO_RECEBIDO.AsCurrency
//                                                                               + DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_CUSTO_ADICIONAL.AsCurrency;
//  end;
end;

// Itens
procedure AbrirQueryListaItens(pAberturaItem: TParametro);
begin
  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Close;
  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.ParamByName('pdci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.ParamByName('pdci_pedido_compra').AsInteger := pAberturaItem.pInteger01;
  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Open();
end;

procedure FecharQueryListaItens();
begin
   DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Close;
  if (DMPedidoCompra.fdtrnsPedidoCompra.Active) then
    DMPedidoCompra.fdtrnsPedidoCompra.CommitRetaining;
end;

procedure FinalizarCadastroItem(Botao, Acao: string);
var
  mensagem: string;
  vPedidoID, vDescPedido: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vPedidoID   := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString;
    vDescPedido := 'Item: ' + DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsString + ' - ' + DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_DESCRICAO.AsString;

    if (Acao = 'V') or (Acao = 'A') or (Acao = 'I') then
    begin
      // Calcular totais
      if (Acao <> 'V') then
      begin
        UClassPedidoCompra.CalcularValorPedidoCompraItem(Acao);
        if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsCurrency = 0) then
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_STATUS.AsString := 'A'
        else
        if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsCurrency < DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsCurrency ) then
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_STATUS.AsString := 'P'
        else
        if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsCurrency >= DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsCurrency) then
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_STATUS.AsString := 'R';
      end;
      if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEM.State in [dsEdit, dsInsert]) then
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEM.Post;

      if (DMPedidoCompra.fdtrnsPedidoCompra.Active) then
        DMPedidoCompra.fdtrnsPedidoCompra.CommitRetaining;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Nota Fiscal
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEM.Delete;
    end;
    // Auditar se Estiver Alterando OS e Ação do Item for diferente de Visualizar
    if (vAcaoManutencao = 'A') and (Acao <> 'V') then
    begin
      QryItemNovo := DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEM;
      UClassAuditoria.AuditarQuery('TB_PEDIDO_COMPRA', 'PEDIDO COMPRA ITEM', vPedidoID, vDescPedido, Acao, getNow, QryItemAnterior, QryItemNovo, DMPedidoCompra.fdtrnsPedidoCompra, TGlobal.GetInstance.UsuId);
    end;
    if (DMPedidoCompra.fdtrnsPedidoCompra.Active) then
      DMPedidoCompra.fdtrnsPedidoCompra.CommitRetaining;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEM.State in [dsEdit, dsInsert]) then
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEM.Cancel;
    if (DMPedidoCompra.fdtrnsPedidoCompra.Active) then
      DMPedidoCompra.fdtrnsPedidoCompra.Rollback;
  end;
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEM.Close;
end;

procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
begin
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEM.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryItem(pAbertura);

    // 2 - Incluir o novo registro
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEM.Insert;

    // 3 - Buscar o ultimo sequencial
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PEDIDO_COMPRA.AsInteger := pAbertura.pInteger01;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_SEQUENCIA.AsInteger := UClassPedidoCompra.SequencialPedidoCompraItem(pAbertura.pInteger01);
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_SETOR_MOV.AsInteger := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_SETOR_MOV.AsInteger;

    // 4 - Preecher os campos chave
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_STATUS.AsString                := 'A';
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsInteger        := 0;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsInteger           := 0;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsFloat         := 0;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNIT_RECEBIDO.AsFloat    := 0;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_IPI.AsFloat              := 0;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_TOTAL.AsFloat            := 0;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_TOTAL_RECEBIDO.AsFloat   := 0;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEM.Edit;

    if (vAcaoManutencao = 'R') then
    begin
      if not (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNIT_RECEBIDO.AsFloat > 0) then
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNIT_RECEBIDO.AsFloat  := DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsFloat;

      if not (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsInteger > 0) then
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsInteger      := DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsInteger;

      if not (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_TOTAL_RECEBIDO.AsFloat > 0) then
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_TOTAL_RECEBIDO.AsFloat := DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_TOTAL.AsFloat;
    end;

    // Copiar Query para Auditar
    QryItemAnterior := TFDQuery.Create(nil);
    QryItemAnterior.Connection := DMBase.fdconBase;
    QryItemAnterior.Transaction := DMPedidoCompra.fdtrnsPedidoCompra;
    QryItemAnterior.Close;
    QryItemAnterior.SQL.Clear;
    QryItemAnterior.SQL.Text := DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEM.SQL.Text;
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
  // Abrir Query para manutenção do Item Nf
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEM.Close;
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEM.ParamByName('pdci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEM.ParamByName('pdci_pedido_compra').AsInteger := pAbertura.pInteger01;
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEM.ParamByName('pdci_sequencia').AsInteger := pAbertura.pInteger02;
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEM.Open;
end;

function SequencialPedidoCompraItem(pNotaFiscal: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoCompra.fdtrnsPedidoCompra;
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

procedure ExcluirPedidoCompraItem(pPedidoCompra: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoCompra.fdtrnsPedidoCompra;

    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_pedido_compra_item            ');
    Query.SQL.Add(' where (pdci_empresa = :pdci_empresa) and     ');
    Query.SQL.Add('      (pdci_pedido_compra = :pdci_pedido_compra)  ');
    Query.ParamByName('pdci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pdci_pedido_compra').AsInteger := pPedidoCompra;
    Query.ExecSQL;
    if (DMPedidoCompra.fdtrnsPedidoCompra.Active) then
      DMPedidoCompra.fdtrnsPedidoCompra.CommitRetaining;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CalcularValorUnitario();
begin
  // Calcular Valor unitario
  if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat > 0) then
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_TOTAL.AsFloat
                                                                                                             - DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_IPI.AsFloat)
                                                                                                             / DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat, 4);
  // Calcular Valor Total unitario
  if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_CONVERSAO.AsFloat > 0) then
  begin
    if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsFloat > 0) then
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNIT_RECEBIDO.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_TOTAL_RECEBIDO.AsFloat
                                                                                                               - DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_IPI.AsFloat)
                                                                                                               / (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsFloat *
                                                                                                                  DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_CONVERSAO.AsFloat), 4);
  end
  else
  begin
    if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsFloat > 0) then
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNIT_RECEBIDO.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_TOTAL_RECEBIDO.AsFloat
                                                                                                               - DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_IPI.AsFloat)
                                                                                                               / (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsFloat), 4);

  end;
end;

procedure CalcularValorPedidoCompraItem(Acao: string);
begin
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    // Calcular Valor Produtos ou SubTotal (Qtde * Unitário)
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_PEDIDO.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat
                                                                                                            * DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsFloat), 2);
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_RECEBIDO.AsCurrency := TGlobal.GetInstance.Arredondar((DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsFloat
                                                                                                             * DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UN_RECEBIDO.AsFloat)
                                                                                                             - DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_DESCONTO.AsFloat
                                                                                                             + DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_IPI.AsFloat
                                                                                                             + DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_ST.AsFloat, 2);

//    Comentado por Diego 27-09-2016 ao fazer Fator de cnversão
//    if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency > 0) then
//    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency := TGlobal.GetInstance.Arredondar(DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsCurrency * DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_CAIXA_MASTER.AsCurrency, 4);


    // Calcular Qtde que irá movimentar o estoque
    // Se ainda não foi recebido utiliza Qtde Pedido
    if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime > 0) then
    begin
      // Se fator de conversão for Multiplicar
      if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_FATOR_CONVERSAO.AsString = 'M') then
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsFloat := (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsFloat
                                                                                    * DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_CONVERSAO.AsFloat)
      else // Se for Dividir
      if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_FATOR_CONVERSAO.AsString = 'D') then
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsFloat := (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsFloat
                                                                                    / DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_CONVERSAO.AsFloat)
      else
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsFloat := (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsFloat);
    end
    else
    begin
      // Se fator de conversão for Multiplicar
      if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_FATOR_CONVERSAO.AsString = 'M') then
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsFloat := (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat
                                                                                    * DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_CONVERSAO.AsFloat)
      else // Se for Dividir
      if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_FATOR_CONVERSAO.AsString = 'D') then
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsFloat := (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat
                                                                                    / DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_CONVERSAO.AsFloat)
      else
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsFloat := (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat);

    end;
    try
      if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_TIPO_PRODUTO.AsString = 'B') then
      begin
        if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VOLUME_ITEM.AsInteger <= 0) then
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VOLUME_ITEM.AsInteger := 1;
      end
      else
      begin
        SetRoundMode(rmUp);
        if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_FATOR_VOLUME.AsString = 'D') and (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VOLUME.AsInteger > 0) then
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VOLUME_ITEM.AsInteger := Round(DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat / DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VOLUME.AsInteger)
        else
        if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_FATOR_VOLUME.AsString = 'M') and (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VOLUME.AsInteger > 0) then
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VOLUME_ITEM.AsInteger := Round(DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat * DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VOLUME.AsInteger)
        else
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VOLUME_ITEM.AsInteger := Round(DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat);
      end;
    finally
      SetRoundMode(rmNearest);
    end;
  end;
end;

function VerificaExistenciaProduto(pPedidoCompra, pProduto, pGrade: Integer): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoCompra.fdtrnsPedidoCompra;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select first 1 tb_pedido_compra_item.pdci_produto                 ');
    Query.SQL.Add('from tb_pedido_compra_item                                        ');
    Query.SQL.Add('where                                                             ');
    Query.SQL.Add('      (tb_pedido_compra_item.pdci_empresa = :pdci_empresa)        ');
    Query.SQL.Add('   and (tb_pedido_compra_item.pdci_pedido_compra = :pdci_pedido_compra) ');
    Query.SQL.Add('   and (tb_pedido_compra_item.pdci_produto = :pdci_produto)        ');
    if (pGrade > 0) then
      Query.SQL.Add('   and (tb_pedido_compra_item.pdci_grade   = :pdci_grade)        ');
    Query.ParamByName('pdci_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pdci_pedido_compra').AsInteger := pPedidoCompra;
    Query.ParamByName('pdci_produto').AsInteger  := pProduto;
    if (pGrade > 0) then
      Query.ParamByName('pdci_grade').AsInteger  := pGrade;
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
  function RetornarQuantidadeCompra(pEstoque, pEstoqueMinimo, pCaixaMaster: Currency): Integer;
  begin
    vQtde := 0;
    // 0 - QTDE ZERADA  1 - ATENDER AO MINIMO  2 - ZERAR O ESTOQUE
    if (pOpcaoEstoque = 2) then
      pEstoqueMinimo := 0;

    if (pOpcaoQtde > 0) then
    begin
      vQtde := Round(((pEstoqueMinimo - pEstoque)
                 + (pEstoqueMinimo * (pAcimaMinimo / 100)))) ;

      if (pCaixaMaster > 0) then
        vQtde := vQtde / pCaixaMaster;
      if (vQtde < 0) then
        vQtde := 0;
    end;
    Result := Round(vQtde);
  end;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoCompra.fdtrnsPedidoCompra;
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
    Query.SQL.Add('     coalesce(tb_produto.prd_caixa_master, 0) as prd_caixa_master, ');
    Query.SQL.Add('     coalesce(tb_produto.prd_estoque_minimo_nf, 0) as prd_estoque_minimo_nf, ');
    Query.SQL.Add('     coalesce(tb_produto.prd_estoque_minimo, 0) as prd_estoque_minimo,        ');
    Query.SQL.Add('     (select coalesce (produto_estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.prd_id, current_date) ) as estoque_produto,      ');
    Query.SQL.Add('     (select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, current_date) ) as estoque_produto_nf ');
    Query.SQL.Add(' from tb_produto                                        ');
    Query.SQL.Add(' where                                                  ');
    Query.SQL.Add('       (tb_produto.prd_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')  and                                                 ');
    Query.SQL.Add('       (tb_produto.prd_status <> ''I'')  and                                                 ');
    Query.SQL.Add('       (tb_produto.prd_tipo_produto <> ''S'') ');
    if (pGrupo > 0) then
      Query.SQL.Add('       and (tb_produto.prd_grupo = ' + IntToStr(pGrupo) + ')');
    if (pMarca > 0) then
      Query.SQL.Add('       and (tb_produto.prd_marca = ' + IntToStr(pMarca) + ')');

    if (pOpcaoEstoque =1) then  // 0 - Todos  1 - Abaixo do minimo 2 - Estoque negativo
    begin
      if (pTipoEstoque = 0) then // 0 - LOJA  1 - DEPOSITO
        Query.SQL.Add('       and ((select coalesce (produto_estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.prd_id, current_date) ) < tb_produto.prd_estoque_minimo) ')
      else
        Query.SQL.Add('       and ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, current_date) ) < tb_produto.prd_estoque_minimo_nf) ');
    end
    else
    if (pOpcaoEstoque = 2) then  // 0 - Todos  1 - Abaixo do minimo 2 - Estoque negativo
    begin
      if (pTipoEstoque = 0) then // 0 - LOJA  1 - DEPOSITO
        Query.SQL.Add('       and ((select coalesce (produto_estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.prd_id, current_date) ) < 0) ')
      else
        Query.SQL.Add('       and ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, current_date) ) < 0) ');
    end;
    Query.SQL.Add(' order by prd_descricao ');
    Query.Open();

    // Preencher Parametro Abertura para Abrir Query Item
    vParametroAbertura.pInteger01 := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
    Query.First;
    while not(Query.Eof) do
    begin
      if (Query.FieldByName('prd_tipo_produto').AsString = 'G') then
      begin
        // Abrir Grade
        UClassProduto.AbrirQueryListaGrade(Query.FieldByName('prd_id').AsInteger);
        if (DMProduto.fdqryLISTA_PRODUTO_GRADE.RecordCount > 0) then
        begin
          while not(DMProduto.fdqryLISTA_PRODUTO_GRADE.Eof) do
          begin
            // Incluir Item Pedido de Compra
            UClassPedidoCompra.IniciarCadastroItem('I', vParametroAbertura);
            DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger         := Query.FieldByName('prd_id').AsInteger;
            DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_DESCRICAO.AsString        := Query.FieldByName('prd_descricao').AsString + ' - ' + DMProduto.fdqryLISTA_PRODUTO_GRADEGRA_DESCRICAO.AsString;
            DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsCurrency := Query.FieldByName('prd_preco_custo').AsCurrency;
            DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_UNIDADE.AsString          := Query.FieldByName('prd_un_compra').AsString;
            DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat        := RetornarQuantidadeCompra(DMProduto.fdqryLISTA_PRODUTO_GRADEESTOQUE_GRADE.AsCurrency, Query.FieldByName('prd_estoque_minimo').AsCurrency, Query.FieldByName('prd_caixa_master').AsCurrency);
            DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_GRADE.AsInteger           := DMProduto.fdqryLISTA_PRODUTO_GRADEPRDG_GRADE.AsInteger;
            if (DMProduto.fdqryLISTA_PRODUTO_GRADEPRDG_REFERENCIA.AsString <> EmptyStr) then
              DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_REFERENCIA.AsString := DMProduto.fdqryLISTA_PRODUTO_GRADEPRDG_REFERENCIA.AsString
            else
              DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_REFERENCIA.AsString := Query.FieldByName('prd_referencia').AsString;
            UClassPedidoCompra.FinalizarCadastroItem('CON', 'I');
            DMProduto.fdqryLISTA_PRODUTO_GRADE.Next;
          end;
        end
        else
        begin
            // Incluir Item Pedido de Compra
          UClassPedidoCompra.IniciarCadastroItem('I', vParametroAbertura);
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger         := Query.FieldByName('prd_id').AsInteger;
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_DESCRICAO.AsString        := Query.FieldByName('prd_descricao').AsString + ' - ' + DMProduto.fdqryLISTA_PRODUTO_GRADEGRA_DESCRICAO.AsString;
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsCurrency := Query.FieldByName('prd_preco_custo').AsCurrency;
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_UNIDADE.AsString          := Query.FieldByName('prd_un_compra').AsString;
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_REFERENCIA.AsString       := Query.FieldByName('prd_referencia').AsString;;
          if (pTipoEstoque = 0) then // 0 - LOJA  1 - DEPOSITO
            DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat        := RetornarQuantidadeCompra(Query.FieldByName('estoque_produto').AsCurrency, Query.FieldByName('prd_estoque_minimo').AsCurrency, Query.FieldByName('prd_caixa_master').AsCurrency)
          else
            DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat        := RetornarQuantidadeCompra(Query.FieldByName('estoque_produto_nf').AsCurrency, Query.FieldByName('prd_estoque_minimo_nf').AsCurrency, Query.FieldByName('prd_caixa_master').AsCurrency);
          UClassPedidoCompra.FinalizarCadastroItem('CON', 'I');
        end;
        // Fechar Grade
        DMProduto.fdqryLISTA_PRODUTO_GRADE.Close;
      end
      else
      begin
        // Incluir Item Pedido de Compra
        UClassPedidoCompra.IniciarCadastroItem('I', vParametroAbertura);
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger         := Query.FieldByName('prd_id').AsInteger;
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_DESCRICAO.AsString        := Query.FieldByName('prd_descricao').AsString + ' - ' + DMProduto.fdqryLISTA_PRODUTO_GRADEGRA_DESCRICAO.AsString;
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsCurrency := Query.FieldByName('prd_preco_custo').AsCurrency;
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_UNIDADE.AsString          := Query.FieldByName('prd_un_compra').AsString;
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_REFERENCIA.AsString       := Query.FieldByName('prd_referencia').AsString;;
        if (pTipoEstoque = 0) then // 0 - LOJA  1 - DEPOSITO
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat        := RetornarQuantidadeCompra(Query.FieldByName('estoque_produto').AsCurrency, Query.FieldByName('prd_estoque_minimo').AsCurrency, Query.FieldByName('prd_caixa_master').AsCurrency)
        else
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat        := RetornarQuantidadeCompra(Query.FieldByName('estoque_produto_nf').AsCurrency, Query.FieldByName('prd_estoque_minimo_nf').AsCurrency, Query.FieldByName('prd_caixa_master').AsCurrency);
        UClassPedidoCompra.FinalizarCadastroItem('CON', 'I');
      end;
      Query.Next;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

function VerificaProdutosImportado(pPedidoCompra, pCatalogo: integer): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoCompra.fdtrnsPedidoCompra;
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
procedure AbrirQueryRelPedidoCompra(pPedidoCompra: Integer);
begin
  DMPedidoCompra.fdqryRel_Pedido_Compra.Close;
  DMPedidoCompra.fdqryRel_Pedido_Compra.ParamByName('pdci_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
  //DMPedidoCompra.fdqryRel_Pedido_Compra.ParamByName('prd_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
  DMPedidoCompra.fdqryRel_Pedido_Compra.ParamByName('pdci_pedido_compra').AsInteger := pPedidoCompra;
  DMPedidoCompra.fdqryRel_Pedido_Compra.Open;
end;

procedure FecharQueryRelPedidoCompra;
begin
  DMPedidoCompra.fdqryRel_Pedido_Compra.Close;
end;

procedure MontarImpressao(pPedidoCompra: Integer);
begin
  try
    UClassPedidoCompra.AbrirQueryRelPedidoCompra(pPedidoCompra);
    DMPedidoCompra.frxrprtPedidoCompra.variables['vTituloRelatorio'] := QuotedStr('Pedido de Compra');
    DMPedidoCompra.frxrprtPedidoCompra.variables['vDescFiltros']     := QuotedStr('Pedido: ' + IntToStr(pPedidoCompra));
    DMPedidoCompra.frxrprtPedidoCompra.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
    DMPedidoCompra.frxrprtPedidoCompra.variables['vEndEmpresa1']     := QuotedStr(TGlobal.GetInstance.EmpEndereco);
    DMPedidoCompra.frxrprtPedidoCompra.variables['vEndEmpresa2']     := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                                '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure MontarImpressaoConferencia(pPedidoCompra: Integer);
begin
  try
    UClassPedidoCompra.AbrirQueryRelPedidoCompra(pPedidoCompra);
//    DMPedidoCompra.frxrprtRelPedidoCompraConfere.variables['vTituloRelatorio'] := QuotedStr('Pedido de Compra');
//    DMPedidoCompra.frxrprtRelPedidoCompraConfere.variables['vDescFiltros']     := QuotedStr('Pedido: ' + IntToStr(pPedidoCompra));
//    DMPedidoCompra.frxrprtRelPedidoCompraConfere.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
//    DMPedidoCompra.frxrprtRelPedidoCompraConfere.variables['vEndEmpresa1']     := QuotedStr(TGlobal.GetInstance.EmpEndereco);
//    DMPedidoCompra.frxrprtRelPedidoCompraConfere.variables['vEndEmpresa2']     := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
//                                                                                  '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
//                                                                                  '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));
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
    if (not (DirectoryExists(DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_CAMINHO_PEDIDO_ENVIADO.AsString))) then
      raise Exception.Create('Pasta de Pedidos Enviados informada na configuração de Pedido de Compra não existe - VERIFIQUE');
    // Gerar e Salvar PDF
    DMPedidoCompra.frxPDFExport.FileName := 'Pedido ' + IntToStr(pPedidoCompra) + '.pdf';
    DMPedidoCompra.frxPDFExport.DefaultPath := DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_CAMINHO_PEDIDO_ENVIADO.AsString;
    DMPedidoCompra.frxPDFExport.ShowDialog := False;
    DMPedidoCompra.frxPDFExport.ShowProgress := False;
    DMPedidoCompra.frxPDFExport.OverwritePrompt := False;
    DMPedidoCompra.frxrprtPedidoCompra.PrepareReport();
    DMPedidoCompra.frxrprtPedidoCompra.Export(DMPedidoCompra.frxPDFExport);
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Exportar PDF: ' + E.Message);
    end;
  end;
end;

procedure EnviarPedidoEmail(pAssunto, pMensagem: string; pListaDestinatarios, pListaAnexos: TStringList);
var
  i: integer;
begin
  try
    // Gerar e Salvar PDF
    UClassPedidoCompra.MontarImpressao(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);
    UClassPedidoCompra.ExportarRelPDF(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);
    // Enviar Email
    DMPedidoCompra.ACBrMail.Clear;
    DMPedidoCompra.ACBrMail.Host := DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_HOST.AsString;
    DMPedidoCompra.ACBrMail.Port := DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_PORTA.AsString;
    DMPedidoCompra.ACBrMail.Username := DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_EMAIL.AsString;
    DMPedidoCompra.ACBrMail.Password := DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_SENHA.AsString;
    DMPedidoCompra.ACBrMail.From := DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_EMAIL.AsString; //TGlobal.GetInstance.EmpRazao_social;
    DMPedidoCompra.ACBrMail.SetSSL := (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_EMAIL_SSL.AsString = 'S');
    DMPedidoCompra.ACBrMail.SetTLS := (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_EMAIL_SSL.AsString = 'S');
    DMPedidoCompra.ACBrMail.ReadingConfirmation := False; //Pede confirmaÃ§Ã£o de leitura do email
    DMPedidoCompra.ACBrMail.UseThread := False;           //Aguarda Envio do Email(nÃ£o usa thread)
    DMPedidoCompra.ACBrMail.Subject := pAssunto;
    DMPedidoCompra.ACBrMail.AltBody.Text := pMensagem;
    DMPedidoCompra.ACBrMail.Body.Text := pMensagem;

    for i := 0 to pListaDestinatarios.Count -1 do
    begin
      DMPedidoCompra.ACBrMail.AddAddress(pListaDestinatarios[i]);
    end;

    // Anexos
    if Assigned(pListaAnexos) then
    begin
      for i := 0 to pListaAnexos.Count - 1 do
      begin
        DMPedidoCompra.ACBrMail.AddAttachment(pListaAnexos[i]);
      end;
    end;

    DMPedidoCompra.ACBrMail.Send(false);
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Enviar Email: ' + E.Message);
    end;
  end;
end;

procedure ImprimirPedidoCompra(pPedidoCompra: Integer);
begin
  UClassPedidoCompra.MontarImpressao(pPedidoCompra);
  DMPedidoCompra.frxrprtPedidoCompra.ShowReport();
end;

procedure ImprimirPedidoCompraConferencia(pPedidoCompra: Integer);
begin
  UClassPedidoCompra.MontarImpressaoConferencia(pPedidoCompra);
//  DMPedidoCompra.frxrprtRelPedidoCompraConfere.ShowReport();
end;

procedure ImprimirPedidoCompraExcel(pPedidoCompra: Integer);
begin
  UClassPedidoCompra.MontarImpressao(pPedidoCompra);
  DMPedidoCompra.frxrprtPedidoCompra.ShowReport();
//  DMPedidoCompra.frxrprtPedidoCompra.Export(DMPedidoCompra.frxlsxprt1);
end;

//  Configuração Pedido Compra
procedure AbrirQueryConf();
begin
  // Abrir Query para manutenção da Nota Fiscal
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONF.Close;
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONF.ParamByName('pdcc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONF.Open;
end;

procedure IniciarCadastroConf();
begin
  // Abrir Query Configuração
  UClassPedidoCompra.AbrirQueryConf;
  // Se não encontrar registro inclui um registro de configuração
  if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONF.RecordCount = 0) then
  begin
    vAcaoConf := 'I';
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONF.Insert;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
  end
  else // Se encontrar coloca em edição
  begin
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONF.Edit;
    vAcaoConf := 'A';
    // Copiar Query para Auditar
    QryAnteriorConf := TFDQuery.Create(nil);
    QryAnteriorConf.Connection := DMBase.fdconBase;
    QryAnteriorConf.Transaction := DMPedidoCompra.fdtrnsPedidoCompra;
    QryAnteriorConf.Close;
    QryAnteriorConf.SQL.Clear;
    QryAnteriorConf.SQL.Text := DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONF.SQL.Text;
    QryAnteriorConf.ParamByName('pdcc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnteriorConf.Open;
  end;
end;

procedure FinalizarCadastroConf(Botao: string);
begin
  if (Botao = 'CON') then
  begin
    // Gravar Auditoria
    QryNovoConf := DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONF;
    UClassAuditoria.AuditarQuery('TB_PEDIDO_COMPRA_CONF', 'PEDIDO COMPRA CONF', DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_EMPRESA.AsString, 'CONFIGURACAO PEDIDO COMPRA', vAcaoConf, getNow, QryAnteriorConf, QryNovoConf, DMPedidoCompra.fdtrnsPedidoCompra, TGlobal.GetInstance.UsuId);
    // Gravar Pedido conf
    if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONF.State in [dsEdit, dsInsert]) then
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONF.Post;
    // Comitar e fechar Transação
    if (DMPedidoCompra.fdtrnsPedidoCompra.Active) then
      DMPedidoCompra.fdtrnsPedidoCompra.Commit;
  end
  else
  if (Botao = 'CAN') then
  begin
    if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONF.State in [dsEdit]) then
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONF.Cancel;
    if (DMPedidoCompra.fdtrnsPedidoCompra.Active) then
      DMPedidoCompra.fdtrnsPedidoCompra.Rollback;
  end;
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONF.Close;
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
    ShowMessage('Erro. Versão do Ms-Excel Incompatível');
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
// Receber Pedido de Compra Total
procedure ReceberTudo(pPedidoCompra: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection  := DMBase.fdconBase;
    Query.Transaction := TFDTransaction(DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.Transaction);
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

procedure MovimentarEstoque(pAcao : string);
var
  objProdutoMov: TProdutoItem;
begin
//  // Se acao for INCLUIR ou ALTERAR exclui toda movimentação existente para essa Compra
//  UClassProduto.ExcluirMovimentacaoEstoque('COMPRA', DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger, 0, DMPedidoCompra.fdtrnsPedidoCompra);
  if (pAcao = 'E') then
    Exit;
  // Percorre Itens para lançar movimentação
  //DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Refresh;
  //DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.DisableControls;
  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.First;
  while not(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Eof) do
  begin
    if (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsCurrency > 0) then
    begin
    // Alimentar Objeto ProdutoItem para inclusão do registro de Movimentação
      objProdutoMov := TProdutoItem.Create;
      try
        objProdutoMov.PrdmProduto          := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger;
        objProdutoMov.PrdmOrigemMovimento  := 'COMPRA';
        objProdutoMov.PrdmOrigemNumero     := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
        objProdutoMov.PrdmOrigemItem       := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_SEQUENCIA.AsInteger;
        objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
        objProdutoMov.PrdmQuantidade       := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency;
        objProdutoMov.PrdmCustoUN          := (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_TOTAL_RECEBIDO.AsCurrency / DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency);
        objProdutoMov.PrdmCusto            := (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_TOTAL_RECEBIDO.AsCurrency);
        objProdutoMov.PrdmDtLancamento     := getNow();
        objProdutoMov.PrdmSetor            := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_SETOR_MOV.AsInteger;

        if (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_TIPO_PRODUTO.AsString = 'G') then
          objProdutoMov.PrdmProdGrade        := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_GRADE.AsInteger;

        if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'R') or (pAcao = 'N') then
        begin
          objProdutoMov.PrdmDtMovimento      := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime;
          objProdutoMov.PrdmTipo           := 'ENT';
          objProdutoMov.PrdmHistorico      := 'ENTRADA REFERENTE AO RECEBIMENTO DO PEDIDO DE COMPRA: '+ DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString;
        end;
        // Se for Cancelamento
        if (pAcao = 'C') then
        begin
          objProdutoMov.PrdmDtMovimento      := getDate;
          objProdutoMov.PrdmTipo             := 'SAI';
          objProdutoMov.PrdmHistorico        := 'SAÍDA REFERENTE AO CANCELAMENTO DO RECEBIMENTO DO PEDIDO DE COMPRA: '+ DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString;
        end;

        // Incluir Movimentação para o Produto
        UClassProduto.IncluirMovimentacaoProduto(objProdutoMov, DMPedidoCompra.fdtrnsPedidoCompra);
      finally
        FreeAndNil(objProdutoMov);
      end;
    end;
    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Next;
  end;
  //DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.EnableControls;
end;

procedure AtualizarDadosPedidoCompra(pAcao: string);
var
  registro: TBookmark;
  vStatusPedido: string;
  vDataRecebimento: TDate;
begin
  if (pAcao = 'R') or (pAcao = 'N') then
  begin
    if (UClassPedidoCompra.VerificaQuantidadeRecebida(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger) > 0) then
    begin
      // Inicializa com RECEBIDO
      vStatusPedido := 'R';
      // Verificar Status
      registro := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.GetBookmark;
      DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.DisableControls;
      DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.First;
      while not(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Eof) do
      begin
        // Se encontrar algum item em ABERTO o PARCIAMENTE RECEBIDO Pedido está Parcialmente Recebido
        if (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_STATUS.AsString = 'A')
         or (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_STATUS.AsString = 'P')then
        begin
          vStatusPedido := 'P';
          Break;
        end;
        DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Next;
      end;
      DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.EnableControls;
      if (Registro <> nil) and (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.RecordCount > 0) then
      begin
        DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.GotoBookmark(Registro);
        DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.FreeBookmark(Registro);
      end;

      // Atualizar Dados
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.Edit;
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_STATUS.AsString := vStatusPedido;
//
//      if (vDataRecebimento > 0 ) then
//        DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime := vDataRecebimento
//      else
//        DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.IsNull;
    end
    else
    begin
      // Atualizar Dados
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.Edit;
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.IsNull;
    end;
  end;

  // Gravar e Comitar
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.Post;
  if (DMPedidoCompra.fdtrnsPedidoCompra.Active) then
    DMPedidoCompra.fdtrnsPedidoCompra.CommitRetaining;
end;

procedure MudarStatusDosItens(pPedidoCompra: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoCompra.fdtrnsPedidoCompra;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_PEDIDO_COMPRA_ITEM                                       ');
    Query.SQL.Add(' set                                                                ');
    Query.SQL.Add('     PDCI_QTDE_RECEBIDA = ''0'',                                    ');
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

procedure ExcluirFinanceiro();
var
  registro: TBookmark;
begin
  // Excluir Recebimentos
  try
    if (DMPedidoCompra.fdqryLISTA_PAGAMENTO.RecordCount > 0) then
      UClassPagamento.ExcluirPagamentosGerados('COMPRA',
                                                   DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger,
                                                   DMPedidoCompra.fdtrnsPedidoCompra);

  except
    on E: Exception do
    begin
      DMPedidoCompra.fdtrnsPedidoCompra.RollbackRetaining;
      raise Exception.Create('Erro ao Excluir Financeiro: ' + E.Message);
    end;
  end;
end;

function VerificaQuantidadeRecebida(pPedidoCompra: Integer): Currency;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoCompra.fdtrnsPedidoCompra;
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
    Query.Transaction := DMPedidoCompra.fdtrnsPedidoCompra;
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
procedure AbrirQueryItensComprados(pQuebra, pSistema, pStatus, pTipoData, pGrupo, pMarca, pFornecedor, pProduto: string; pDataInicial, pDataFinal: TDate);
  var
  SqlPadrao: String;
begin
  DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.Close;
  DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Clear;

  if (pSistema = 'N') then
  begin
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add(' select                                                                                  ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     tb_pedido_compra_item.pdci_empresa,                                                 ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     tb_pedido_compra_item.pdci_produto,                                                 ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     tb_produto.prd_descricao,                                                           ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     sum(Cast(coalesce(tb_pedido_compra_item.pdci_quantidade,0) as numeric(15,6))) as qtde_pedida, ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     sum(coalesce(tb_pedido_compra_item.pdci_qtde_recebida,0)) as qtde_recebida,         ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     sum(coalesce(tb_pedido_compra_item.pdci_qtde_estoque,0)) as qtde_estoque,           ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     sum(Cast(coalesce(tb_pedido_compra_item.pdci_valor_total,0) as numeric(15,4))) as valor_total, ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     tb_produto.prd_un_venda,                                                            ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     (select coalesce (produto_estoque, 0) from sp_produto_estoque(tb_pedido_compra_item.pdci_empresa, tb_pedido_compra_item.pdci_produto, current_date) ) as estoque_produto, ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     tb_pedido_compra_item.pdci_unidade,                                                 ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     case :quebra when ''GRUPO'' then coalesce(tb_produto.prd_grupo, 0)                  ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('                  when ''MARCA'' then coalesce(tb_produto.prd_marca, 0)                  ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('                  when ''FORNECEDOR'' then coalesce(tb_pedido_compra.pdc_fornecedor, 0)  ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     end as COD_QUEBRA,                                                                  ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     case :quebra when ''GRUPO'' then coalesce(trim(tb_prod_grupo.pgru_descricao), '' SEM GRUPO'')             ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('                  when ''MARCA'' then coalesce(trim(tb_prod_marca.pmar_descricao), '' SEM MARCA'')             ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('                  when ''FORNECEDOR'' then coalesce(trim(tb_fornecedor.for_rsocial_nome), '' SEM FORNECEDOR'') ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     end as DESC_QUEBRA,                                                                                       ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     cast(:quebra as varchar(20)) as QUEBRA                                              ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add(' from tb_pedido_compra_item                                                              ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('    left outer join tb_pedido_compra on (tb_pedido_compra_item.pdci_empresa = tb_pedido_compra.pdc_empresa) and (tb_pedido_compra_item.pdci_pedido_compra = tb_pedido_compra.pdc_id) ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('    left outer join tb_fornecedor on (tb_pedido_compra.pdc_empresa = tb_fornecedor.for_empresa) and (tb_pedido_compra.pdc_fornecedor = tb_fornecedor.for_id)                         ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('    left outer join tb_produto on (tb_pedido_compra_item.pdci_empresa = tb_produto.prd_empresa) and (tb_pedido_compra_item.pdci_produto = tb_produto.prd_id)                         ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('    left outer join tb_prod_marca on (tb_produto.prd_empresa = tb_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_marca.pmar_id)                                        ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('    left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_grupo.pgru_id)                                        ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add(' where                                                       ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('       (tb_pedido_compra_item.pdci_empresa = :empresa)       ');

    if (pStatus <> EmptyStr) then
    begin
      if (pStatus = 'A') then
        DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     and  (tb_pedido_compra_item.pdci_status = ''A''))    ')
      else
      if (pStatus = 'R') then
        DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     and  (tb_pedido_compra_item.pdci_status in (''P'', ''R''))    ')
      else
        DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     and  (tb_pedido_compra.pdc_status = ' + QuotedStr(pStatus)+ ')    ');
    end
    else
      DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     and  (tb_pedido_compra.pdc_status <> ''C'')   ');

    if (pFornecedor <> EmptyStr) then
      DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     and  (tb_pedido_compra.pdc_fornecedor = ' + pFornecedor+ ')    ');
    if (pProduto <> EmptyStr) then
      DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     and  (tb_pedido_compra_item.pdci_produto = ' + pProduto + ')    ');
    if (pGrupo <> EmptyStr) then
      DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     and  (tb_produto.prd_grupo = ' + pGrupo + ')    ');
    if (pMarca <> EmptyStr) then
      DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     and  (tb_produto.prd_marca = ' + pMarca + ')    ');
    if (pTipoData = 'E') then
      DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('      and (tb_pedido_compra.pdc_dt_emissao between :dt_inicial and :dt_final) ')
    else
    if (pTipoData = 'R') then
      DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('      and (tb_pedido_compra.pdc_dt_recebimento between :dt_inicial and :dt_final) ')
    else
    if (pTipoData = 'V') then
      DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('      and (tb_pedido_compra.pdc_dt_envio between :dt_inicial and :dt_final) ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('    group by COD_QUEBRA, DESC_QUEBRA, tb_pedido_compra_item.pdci_empresa, tb_pedido_compra_item.pdci_produto, tb_produto.prd_descricao, tb_pedido_compra_item.pdci_unidade, tb_produto.prd_un_venda ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('    order by DESC_QUEBRA, tb_produto.prd_descricao            ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/relpedcompra.txt');
  end
  else
  begin
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add(' select                                                                                 ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     (tb_nota_fiscal_item.nfi_empresa) as pdci_empresa,                                 ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     (tb_nota_fiscal_item.nfi_produto) as pdci_produto,                                 ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     tb_produto.prd_descricao,                                                          ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     sum(coalesce(tb_nota_fiscal_item.nfi_quantidade,0)) as qtde_recebida,              ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     sum(Cast(coalesce(0,0) as numeric(15,6))) as qtde_pedida,                          ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     sum(coalesce(tb_nota_fiscal_item.nfi_qtde_estoque,0)) as qtde_estoque,             ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     sum(Cast(coalesce(tb_nota_fiscal_item.nfi_valor_total, 0) as numeric(15,4))) as valor_total, ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     tb_produto.prd_un_venda,                                                           ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     (select coalesce (produto_estoque, 0) from sp_produto_estoque(tb_nota_fiscal_item.nfi_empresa, tb_nota_fiscal_item.nfi_produto, current_date) ) as estoque_produto, ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     (tb_nota_fiscal_item.nfi_unidade) as pdci_unidade,                                 ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     case :quebra when ''GRUPO'' then coalesce(tb_produto.prd_grupo, 0)                 ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('                  when ''MARCA'' then coalesce(tb_produto.prd_marca, 0)                 ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('                  when ''FORNECEDOR'' then coalesce(tb_nota_fiscal.nf_fornecedor, 0)    ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     end as COD_QUEBRA,                                                                 ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     case :quebra when ''GRUPO'' then coalesce(trim(tb_prod_grupo.pgru_descricao), '' SEM GRUPO'')              ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('                  when ''MARCA'' then coalesce(trim(tb_prod_marca.pmar_descricao), '' SEM MARCA'')              ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('                  when ''FORNECEDOR'' then coalesce(trim(tb_fornecedor.for_rsocial_nome), '' SEM FORNECEDOR'')  ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     end as DESC_QUEBRA,                                                                                        ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     cast(:quebra as varchar(20)) as QUEBRA                                                                     ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add(' from tb_nota_fiscal_item                                                                                       ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('    inner join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id)      ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('    left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa = tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = tb_fornecedor.for_id)               ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('    inner join tb_produto on (tb_nota_fiscal_item.nfi_empresa = tb_produto.prd_empresa) and (tb_nota_fiscal_item.nfi_produto = tb_produto.prd_id)                    ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('    left outer join tb_prod_marca on (tb_produto.prd_empresa = tb_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_marca.pmar_id)                        ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('    left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_grupo.pgru_id)                        ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('    left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_empresa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf_natureza_operacao = tb_natureza_operacao.nop_id) ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add(' where                                                                               ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('    (tb_nota_fiscal_item.nfi_empresa = :empresa)       ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('       and (tb_nota_fiscal.nf_dt_emissao between :dt_inicial and :dt_final) ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('       and  (tb_natureza_operacao.nop_emitir_receber = ''R'')    ');

    if (pFornecedor <> EmptyStr) then
      DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     and  (tb_nota_fiscal.nf_fornecedor = ' + pFornecedor+ ')    ');

    if (pProduto <> EmptyStr) then
      DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     and  (tb_nota_fiscal_item.nfi_produto = ' + pProduto + ')    ');

    if (pGrupo <> EmptyStr) then
      DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     and  (tb_produto.prd_grupo = ' + pGrupo + ')    ');

    if (pMarca <> EmptyStr) then
      DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('     and  (tb_produto.prd_marca = ' + pMarca + ')    ');

    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('    group by COD_QUEBRA, DESC_QUEBRA, tb_nota_fiscal_item.nfi_empresa, tb_nota_fiscal_item.nfi_produto, tb_produto.prd_descricao, tb_nota_fiscal_item.nfi_unidade, tb_produto.prd_un_venda ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.Add('    order by DESC_QUEBRA, tb_produto.prd_descricao            ');
    DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/relpedcompra.txt');
  end;

  DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.ParamByName('quebra').AsString := pQuebra;
  DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.ParamByName('dt_inicial').AsDate := pDataInicial;
  DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.ParamByName('dt_final').AsDate := pDataFinal;

//  raise Exception.Create('Error Message');

  DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.Open;
end;

procedure FecharQueryItensComprados();
begin
  DMPedidoCompra.fdqryREL_ITENS_COMPRADOS.Close;
end;

// Pagamentos
procedure AbrirQueryListaPagamentos(pAberturaItem: TParametro);
begin
  DMPedidoCompra.fdqryLISTA_PAGAMENTO.Close;
  DMPedidoCompra.fdqryLISTA_PAGAMENTO.ParamByName('pag_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompra.fdqryLISTA_PAGAMENTO.ParamByName('ped_compra').AsInteger := pAberturaItem.pInteger01;
  DMPedidoCompra.fdqryLISTA_PAGAMENTO.Open();
end;

procedure AtualizarQueryListaPagamentos(pAberturaItem: TParametro);
begin
  DMPedidoCompra.fdqryLISTA_PAGAMENTO.ParamByName('pag_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompra.fdqryLISTA_PAGAMENTO.ParamByName('ped_compra').AsInteger := pAberturaItem.pInteger01;
  DMPedidoCompra.fdqryLISTA_PAGAMENTO.Refresh();
end;

procedure FecharQueryListaPagamentos();
begin
   DMPedidoCompra.fdqryLISTA_PAGAMENTO.Close;
end;

procedure ExcluiFinanceiro();
var
  registro: TBookmark;
begin
  // Excluir Recebimentos
  try
    if (DMPedidoCompra.fdqryLISTA_PAGAMENTO.RecordCount > 0) then
      UClassPagamento.ExcluirPagamentosGerados('COMPRA',
                                                   DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger,
                                                   DMPedidoCompra.fdtrnsPedidoCompra);

  except
    on E: Exception do
    begin
      DMPedidoCompra.fdtrnsPedidoCompra.RollbackRetaining;
      raise Exception.Create('Erro ao Excluir Financeiro: ' + E.Message);
    end;
  end;
end;

procedure AbrirQueryListaCusto(pPedidoCompra: integer);
begin

  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Close;
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.ParamByName('prdc_origem').AsString := 'COMPRA';
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.ParamByName('prdc_origem_id').AsInteger := pPedidoCompra;
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Open();
end;


procedure AtualizarQueryListaCusto(pPedidoCompra: integer);

begin

  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Close;
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.ParamByName('prdc_origem').AsString := 'COMPRA';
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.ParamByName('prdc_origem_id').AsInteger := pPedidoCompra;
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Refresh();
end;



procedure FecharQueryListaCusto();

begin

  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Close;
end;


procedure AbrirQueryCusto(pAbertura: TParametro);

begin

  DMPedidoCompra.fdqryTB_PRODUTO_CUSTO.Close;
  DMPedidoCompra.fdqryTB_PRODUTO_CUSTO.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompra.fdqryTB_PRODUTO_CUSTO.ParamByName('prdc_produto').AsInteger := pAbertura.pInteger01;
  DMPedidoCompra.fdqryTB_PRODUTO_CUSTO.ParamByName('prdc_sequencia').AsInteger := pAbertura.pInteger02;
  DMPedidoCompra.fdqryTB_PRODUTO_CUSTO.Open();
end;


procedure IncluirCustoProdutos();
var
  objProdutCusto: TProdutoCusto;
  vPrecoCustoNovo: Currency;
  vValorRecebido: Currency;
  vQtdeEstoque: Currency;
begin
  UClassPedidoCompra.ExcluirCustoProduto(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);

  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Refresh;
  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.DisableControls;
  try
    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.First;

    while not DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Eof do
    begin
      if DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsCurrency > 0 then
      begin
        objProdutCusto := TProdutoCusto.Create;
        try
          vQtdeEstoque :=
            DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency;

          if vQtdeEstoque <= 0 then
          begin
            DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Next;
            Continue;
          end;

          // Verifique se no seu dataset o campo correto é PDCI_VALOR_RECEBIDO
          // ou PDCI_VALOR_TOTAL_RECEBIDO.
          vValorRecebido := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_RECEBIDO.AsCurrency;
          vPrecoCustoNovo := TGlobal.GetInstance.Arredondar(vValorRecebido / vQtdeEstoque, 4);
          objProdutCusto.PrdcProduto := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger;
          objProdutCusto.PrdcDtMovimento := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_EMISSAO.AsDateTime;
          objProdutCusto.PrdcFornecedor := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger;
          objProdutCusto.PrdcPrecoCusto := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsCurrency;
          objProdutCusto.PrdcCustoAdicional := 0;
          objProdutCusto.PrdcPrecoNota := vPrecoCustoNovo;
          objProdutCusto.PrdcLucro := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_LUCRO.AsCurrency;
          objProdutCusto.PrdcLucroNovo := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_LUCRO.AsCurrency;
          objProdutCusto.PrdcPrecoVenda := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_PRECO_VENDA.AsCurrency;
          objProdutCusto.PrdcOrigem := 'COMPRA';
          objProdutCusto.PrdcOrigemID := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
          objProdutCusto.PrdcOrigemItem := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_SEQUENCIA.AsInteger;
          objProdutCusto.PrdcAlterarVenda := 'N';
          objProdutCusto.PrdcSelecionado  := 'N';
          objProdutCusto.PrdcGondola      := 'N';
          // Primeiro calcula o custo novo
          objProdutCusto.PrdcPrecoCustoNovo := vPrecoCustoNovo;
          // Depois calcula preço de venda novo
          objProdutCusto.PrdcPrecoVendaNovo := objProdutCusto.PrdcPrecoCustoNovo +
                                               (objProdutCusto.PrdcPrecoCustoNovo *
                                               objProdutCusto.PrdcLucroNovo / 100);

          objProdutCusto.PrdcPrecoCustoLiq := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNIT_RECEBIDO.AsCurrency;
          objProdutCusto.PrdcPrecoVendaSug := objProdutCusto.PrdcPrecoCustoNovo +
                                              (objProdutCusto.PrdcPrecoCustoNovo *
                                              objProdutCusto.PrdcLucroNovo / 100);

          UClassProduto.IncluirProdutoCusto(objProdutCusto, DMPedidoCompra.fdtrnsPedidoCompra);

        finally
          FreeAndNil(objProdutCusto);
        end;
      end;

      DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Next;
    end;

  finally
    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.EnableControls;
  end;
end;

procedure ExcluirCustoProduto(pPedidoCompra: integer);
var

  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoCompra.fdtrnsPedidoCompra;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_PRODUTO_CUSTO                              ');

    Query.SQL.Add(' where (PRDC_EMPRESA = :PRDC_EMPRESA) and                  ');
    Query.SQL.Add('       (PRDC_ORIGEM = :PRDC_ORIGEM) and                    ');
    Query.SQL.Add('       (PRDC_ORIGEM_ID = :PRDC_ORIGEM_ID)                  ');

    Query.ParamByName('PRDC_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('PRDC_ORIGEM').AsString     := 'COMPRA';
    Query.ParamByName('PRDC_ORIGEM_ID').AsInteger := pPedidoCompra;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;


procedure IniciarProdutoCusto(Acao: string; pAbertura: TParametro);
begin

  vAcaoManutencao := Acao;
  // 1 - Abrir o dataset
  UClassPedidoCompra.AbrirQueryCusto(pAbertura);
  if (Acao = 'A') then
    DMPedidoCompra.fdqryTB_PRODUTO_CUSTO.Edit;
end;

procedure FinalizarCadastroCusto(Botao, Acao: string);
var

  mensagem: string;
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'V') or (Acao = 'A') then
    begin
      if (DMPedidoCompra.fdqryTB_PRODUTO_CUSTO.State in [dsEdit, dsInsert]) then
        DMPedidoCompra.fdqryTB_PRODUTO_CUSTO.Post;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMPedidoCompra.fdqryTB_PRODUTO_CUSTO.State in [dsEdit, dsInsert]) then
      DMPedidoCompra.fdqryTB_PRODUTO_CUSTO.Cancel;
  end;
  DMPedidoCompra.fdqryTB_PRODUTO_CUSTO.Close;
end;

// Verifica se todos os produtos estão com as quantidades recebidas > 0 para gerar os custos.
function ConferirRecebimentoProdutos() : Integer;

var

  i : Integer;

begin

  i := 0;

  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Refresh;

  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.DisableControls;
  try
    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.First;
    while not(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Eof) do
    begin
      if not(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsCurrency > 0) then
        i := i + 1;

      DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Next;
    end;
  finally
    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.EnableControls;
    Result := i;
  end;
end;

procedure CalcularPrecoVendaProduto();
var

  vCustoTotal: Currency;

begin

  // Custo total = Custo Adicional

  vCustoTotal := DMPedidoCompra.fdqryTB_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO.AsCurrency + DMPedidoCompra.fdqryTB_PRODUTO_CUSTOPRDC_CUSTO_ADICIONAL.AsCurrency;

  // Preço de venda = Custo total + Lucro(%)
  DMPedidoCompra.fdqryTB_PRODUTO_CUSTOPRDC_PRECO_VENDA_SUG.AsCurrency := vCustoTotal + (vCustoTotal * DMPedidoCompra.fdqryTB_PRODUTO_CUSTOPRDC_LUCRO_NOVO.AsCurrency / 100);
end;

procedure CalcularLucroProduto();
var

  vCustoTotal: Currency;

begin

  // Custo total = Custo  Custo Adicional

  vCustoTotal := DMPedidoCompra.fdqryTB_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO.AsCurrency + DMPedidoCompra.fdqryTB_PRODUTO_CUSTOPRDC_CUSTO_ADICIONAL.AsCurrency;

  // Preço de venda = Custo total + Lucro(%)
  DMPedidoCompra.fdqryTB_PRODUTO_CUSTOPRDC_LUCRO_NOVO.AsCurrency := ((DMPedidoCompra.fdqryTB_PRODUTO_CUSTOPRDC_PRECO_VENDA_SUG.AsCurrency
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
  vPorcentagem := ((pValor * 100) / (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_TOTAL.AsCurrency));

  // Calcular Itens
  QueryCalcular := TFDQuery.Create(nil);
  try
    QueryCalcular.Connection := DMBase.fdconBase;
    QueryCalcular.Transaction := DMPedidoCompra.fdtrnsPedidoCompra;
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


    QueryCalcular.ParamByName('Perc').AsCurrency := (vPorcentagem / 100);
    QueryCalcular.ParamByName('PRDC_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    QueryCalcular.ParamByName('PRDC_ORIGEM').AsString := 'COMPRA';
    QueryCalcular.ParamByName('PRDC_ORIGEM_ID').AsInteger := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
    QueryCalcular.ExecSQL;
    QueryCalcular.Close;
  finally
    FreeAndNil(QueryCalcular);
  end;

  // Calcular Total Pedido
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Refresh;
  UClassPedidoCompra.CalcularValorPedidoCompra('A');

  vValorDiferencaCusto := 0;
  // Diferenca é Desconto Desejável do Desconto total que foi calculado pelo sistema
  vValorDiferencaCusto := (pValor - DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_CUSTO_ADICIONAL.AsCurrency);

  // Se a diferença for maior que zero soma no desconto do maior item
  if (vValorDiferencaCusto <> 0) then
  begin
    DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Refresh;
    // Custo
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_CUSTO_ADICIONAL.AsCurrency := pValor;
    UClassPedidoCompra.CalcularValorPedidoCompra('A');
  end;
end;

procedure MarcarDesmarcarCustos(pSelecionar: string);
var

  vRegistro: TBookmark;
begin
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.DisableControls;
  vRegistro := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Bookmark;
  try
    DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.First;
    while not(DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Eof) do
    begin
      DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Edit;
      if not(DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRD_LIGACAO.AsInteger > 0)then
        DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_SELECIONADO.AsString := pSelecionar;
      DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Post;
      DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Next;
    end;
  finally
    if (vRegistro <> nil) and (DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.RecordCount > 0) then
    begin
      DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.GotoBookmark(vRegistro);
      DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.FreeBookmark(vRegistro);
    end;
    DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.EnableControls;
  end;

end;

procedure DesmarcarGondola();
var

  Query: TFDQuery;

begin

  Query := TFDQuery.Create(nil);

  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMPedidoCompra.fdtrnsPedidoCompra;
  try
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_PRODUTO_CUSTO set                  ');
    Query.SQL.Add('     PRDC_GONDOLA = ''N''                     ');
    Query.SQL.Add(' where (PRDC_EMPRESA = :PRDC_EMPRESA) and     ');
    Query.SQL.Add('       (PRDC_ORIGEM = ''COMPRA'') and         ');
    Query.SQL.Add('       (PRDC_ORIGEM_ID = :PRDC_ORIGEM_ID)     ');

    Query.ParamByName('PRDC_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('PRDC_ORIGEM_ID').AsInteger := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarCustoProdutos();
var

  objProdutCusto: TProdutoCusto;

begin

  // Percorre Itens para lançar movimentação
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.RecordCount;

  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.FetchAll;
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.First;
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.DisableControls;
  try
    while not(DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Eof) do
    begin
      // Incluir Produto Custo
      objProdutCusto := TProdutoCusto.Create;
      try
        objProdutCusto.PrdcProduto          := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRODUTO.AsInteger;
        objProdutCusto.PrdcCustoAdicional   := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_ADICIONAL.AsCurrency;
        objProdutCusto.PrdcPrecoCustoNovo   := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO.AsCurrency;
        objProdutCusto.PrdcPrecoCustoLiq    := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_LIQ.AsCurrency;
        DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Edit;
        DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO.AsCurrency := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRD_PRECO_VENDA.AsCurrency;
        DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Post;
        // Se Produto Custo permite alterar PRECO DE VENDA NOVO = PRECO DE VENDA SUGERIDO
        if (DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_SELECIONADO.AsString = 'S') then
        begin
          DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Edit;
          DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_ALTERAR_PRECO.AsString := 'S';
          DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO.AsCurrency := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_SUG.AsCurrency;
          DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Post;

          objProdutCusto.PrdcPrecoVendaNovo   := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO.AsCurrency;
          objProdutCusto.PrdcLucroNovo        := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_LUCRO_NOVO.AsCurrency;
        end
        else
        begin
          objProdutCusto.PrdcPrecoVendaNovo   := DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRD_PRECO_VENDA.AsCurrency;
          objProdutCusto.PrdcLucroNovo        := ((objProdutCusto.PrdcPrecoVendaNovo
                                                   - (objProdutCusto.PrdcPrecoCustoNovo + objProdutCusto.PrdcCustoAdicional))
                                                   / (objProdutCusto.PrdcPrecoCustoNovo + objProdutCusto.PrdcCustoAdicional) * 100);
          if (objProdutCusto.PrdcLucroNovo < 0) then
            objProdutCusto.PrdcLucroNovo := 0;
        end;
        UClassProduto.AtualizarCustoVenda(objProdutCusto, DMPedidoCompra.fdtrnsPedidoCompra);
      finally
        FreeAndNil(objProdutCusto);
      end;
      DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Next;
    end;
  finally
    DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.EnableControls;
    if (DMPedidoCompra.fdtrnsPedidoCompra.Active) then
      DMPedidoCompra.fdtrnsPedidoCompra.CommitRetaining;
  end;

end;

procedure EnviarProdutosGondola();
var

  objProdutCusto: TProdutoCusto;

begin

  // Percorre Itens para lançar movimentação
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.RecordCount;

  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.FetchAll;
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.First;
  DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.DisableControls;
  try
    while not(DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Eof) do
    begin
      // Mandar Produto para a gondola
      if (DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_GONDOLA.AsString = 'S') then
      begin
        UClassProduto.EnviarProdutoGondola(DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRODUTO.AsInteger);
      end;
      DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.Next;
    end;
  finally
    DMPedidoCompra.fdqryLISTA_PRODUTO_CUSTO.EnableControls;
    if (DMPedidoCompra.fdtrnsPedidoCompra.Active) then
      DMPedidoCompra.fdtrnsPedidoCompra.CommitRetaining;
  end;

end;

procedure GerarPedidoExcedente(pAbertura : TParametro);
var
  Query : TFDQuery;
  pAberturaItem : TParametro;
begin
  try
    //Sql para pegar os itens do pedido anterior com as diferenças nas quantidades.
    Query := TFDQuery.Create(nil);
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoCompra.fdtrnsPedidoCompra;

    Query.SQL.Clear;
    Query.SQL.Add('select                                                                                                                                                     ');
    Query.SQL.Add('    tb_pedido_compra_item.pdci_produto,                                                                                                                    ');
    Query.SQL.Add('    tb_produto.prd_descricao,                                                                                                                              ');
    Query.SQL.Add('    tb_pedido_compra_item.pdci_quantidade,                                                                                                                 ');
    Query.SQL.Add('    tb_pedido_compra_item.pdci_qtde_recebida,                                                                                                              ');
    Query.SQL.Add('    (tb_pedido_compra_item.pdci_quantidade - tb_pedido_compra_item.pdci_qtde_recebida) as qtd_diferenca,                                                   ');
    Query.SQL.Add('    tb_pedido_compra_item.pdci_valor_unitario,                                                                                                             ');
    Query.SQL.Add('    tb_pedido_compra_item.pdci_valor_total,                                                                                                                ');
    Query.SQL.Add('    tb_pedido_compra_item.pdci_unidade,                                                                                                                    ');
    Query.SQL.Add('    tb_pedido_compra_item.pdci_caixa_master,                                                                                                               ');
    Query.SQL.Add('    tb_pedido_compra_item.pdci_fator_conversao,                                                                                                            ');
    Query.SQL.Add('    tb_pedido_compra_item.pdci_setor_mov,                                                                                                                  ');
    Query.SQL.Add('    tb_pedido_compra_item.pdci_qtde_conversao                                                                                                              ');
    Query.SQL.Add('from tb_pedido_compra_item                                                                                                                                 ');
    Query.SQL.Add('  left outer join tb_produto on (tb_pedido_compra_item.pdci_empresa = tb_produto.prd_empresa) and (tb_pedido_compra_item.pdci_produto = tb_produto.prd_id) ');
    Query.SQL.Add('where                                                                                                                                                      ');
    Query.SQL.Add('   (                                                                                                                                                       ');
    Query.SQL.Add('      (tb_pedido_compra_item.pdci_empresa = :pdci_empresa)                                                                                                 ');
    Query.SQL.Add('   and                                                                                                                                                     ');
    Query.SQL.Add('      (tb_pedido_compra_item.pdci_pedido_compra = :pdci_pedido_compra)                                                                                     ');
    Query.SQL.Add('   and                                                                                                                                                     ');
    Query.SQL.Add('      (tb_pedido_compra_item.pdci_status <> ''R'')                                                                                                         ');
    Query.SQL.Add('   )                                                                                                                                                       ');
    Query.SQL.Add('order by tb_pedido_compra_item.pdci_produto                                                                                                                ');

    Query.ParamByName('pdci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pdci_pedido_compra').AsInteger := pAbertura.pInteger01;
    Query.Open;

    // Incluir a capa do pedido com os dados
    UclassPedidoCompra.IncluirPedidoExcedenteMestre(pAbertura);

    // Incluir os itens excedentes
    if (Query.RecordCount > 0) then
    begin
      Query.First;
      try
        while not(Query.Eof) do
        begin
          pAbertura.pInteger02 := 0;
          AbrirQueryItem(pAbertura);

          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEM.Insert;

          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_EMPRESA.AsInteger       := TGlobal.GetInstance.EmpId;
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PEDIDO_COMPRA.AsInteger := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_SEQUENCIA.AsInteger     := UClassPedidoCompra.SequencialPedidoCompraItem(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger);

          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger              := Query.FieldByName('pdci_produto').AsInteger;
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_DESCRICAO.AsString             := Query.FieldByName('prd_descricao').AsString;
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_STATUS.AsString                := 'A';
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsInteger        := 0;
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsInteger           := Query.FieldByName('qtd_diferenca').AsInteger;
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsFloat         := Query.FieldByName('pdci_valor_unitario').AsFloat;
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNIT_RECEBIDO.AsFloat    := 0;
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_IPI.AsFloat              := 0;
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_TOTAL.AsFloat            := Query.FieldByName('qtd_diferenca').AsInteger * Query.FieldByName('pdci_valor_unitario').AsFloat;
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_TOTAL_RECEBIDO.AsFloat   := 0;
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_UNIDADE.AsString               := Query.FieldByName('pdci_unidade').AsString;
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_CAIXA_MASTER.AsFloat           := Query.FieldByName('pdci_caixa_master').AsFloat;
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_FATOR_CONVERSAO.AsString       := Query.FieldByName('pdci_fator_conversao').AsString;
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_CONVERSAO.AsFloat         := Query.FieldByName('pdci_qtde_conversao').AsFloat;
          DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_SETOR_MOV.AsInteger            := Query.FieldByName('pdci_setor_mov').AsInteger;

          UClassPedidoCompra.FinalizarCadastroItem('CON', 'I');

          pAberturaItem.pInteger01 := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
          DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Refresh;
          DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Last;
          Query.Next;
        end;
      finally
        if (DMPedidoCompra.fdtrnsPedidoCompra.Active) then
          DMPedidoCompra.fdtrnsPedidoCompra.CommitRetaining;
      end;

    end;

    // Chamar o finalizar cadastro
    UClassPedidoCompra.CalcularValorPedidoCompra('I');
    UClassPedidoCompra.FinalizarCadastro('CON', 'I');
  finally
    FreeAndNil(Query);
    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA.Refresh;
  end;
end;

function IncluirPedidoExcedenteMestre(pAbertura: TParametro): integer;
var
  Query : TFDQuery;
begin
  try
    //Sql para pegar os dados da capa do pedido.
    Query := TFDQuery.Create(nil);
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoCompra.fdtrnsPedidoCompra;

    Query.SQL.Clear;
    Query.SQL.Add('select                                                                                     ');
    Query.SQL.Add('   tb_pedido_compra.pdc_fornecedor,                                                        ');
    Query.SQL.Add('   tb_pedido_compra.pdc_setor_mov                                                          ');
    Query.SQL.Add('from tb_pedido_compra                                                                      ');
    Query.SQL.Add('where                                                                                      ');
    Query.SQL.Add('   (                                                                                       ');
    Query.SQL.Add('      (tb_pedido_compra.pdc_empresa = :pdc_empresa)                                        ');
    Query.SQL.Add('   and                                                                                     ');
    Query.SQL.Add('      (tb_pedido_compra.pdc_id = :pdc_pedido_compra)                                       ');
    Query.SQL.Add('   )                                                                                       ');

    Query.ParamByName('pdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pdc_pedido_compra').AsInteger := pAbertura.pInteger01;
    Query.Open;

    DMPedidoCompra.fdtrnsPedidoCompra.StartTransaction;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.Close;

    pAbertura.pInteger01 := 0;
    pAbertura.pInteger02 := 0;

    UClassPedidoCompra.AbrirQuery(pAbertura);

    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.Insert;

    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_PEDIDO_COMPRA');
    pAbertura.pInteger01 := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;

    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_STATUS.AsString           := 'A';
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger      := Query.FieldByName('pdc_fornecedor').AsInteger;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_LANCAMENTO.AsDateTime  := getNow;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_EMISSAO.AsDateTime     := getDate;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_TOTAL.AsCurrency    := 0;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_DESCONTO.AsCurrency := 0;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_FRETE.AsCurrency    := 0;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_DESPESAS.AsCurrency := 0;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_IPI.AsCurrency      := 0;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_USUARIO.AsFloat           := TGlobal.GetInstance.UsuId;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_SETOR_MOV.AsInteger      := Query.FieldByName('pdc_setor_mov').AsInteger;

    if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.State in [dsEdit, dsInsert]) then
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.Post;

    if (DMPedidoCompra.fdtrnsPedidoCompra.Active) then
      DMPedidoCompra.fdtrnsPedidoCompra.CommitRetaining;

    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA.Edit;
    UClassPedidoCompra.AbrirQueryListaItens(pAbertura);
  finally
    FreeAndNil(Query);
  end;
end;

// Selecionar Recebimentos
procedure AbrirQuerySelecionarProdutos(pAbertura: TParametro);
begin
  DMPedidoCompra.fdqrySEL_PRODUTO.Close;
  DMPedidoCompra.fdqrySEL_PRODUTO.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompra.fdqrySEL_PRODUTO.ParamByName('QualEstoque').AsString := pAbertura.pString01;
  DMPedidoCompra.fdqrySEL_PRODUTO.Open();
end;

procedure FecharQuerySelecionarProdutos;
begin
  DMPedidoCompra.fdqrySEL_PRODUTO.Close;
end;

procedure MarcarProdutos(str: string);
var
  registro: TBookmark;
begin
  if not(DMPedidoCompra.fdqrySEL_PRODUTO.active) then
    exit;
  registro := DMPedidoCompra.fdqrySEL_PRODUTO.GetBookmark;
  DMPedidoCompra.fdqrySEL_PRODUTO.DisableControls;
  try
    DMPedidoCompra.fdqrySEL_PRODUTO.First;
    while not(DMPedidoCompra.fdqrySEL_PRODUTO.Eof) do
    begin
      DMPedidoCompra.fdqrySEL_PRODUTO.Edit;
      DMPedidoCompra.fdqrySEL_PRODUTOPRD_SELECIONADO.AsString := str;
      DMPedidoCompra.fdqrySEL_PRODUTO.Post;
      DMPedidoCompra.fdqrySEL_PRODUTO.Next
    end;
  finally
    if (Registro <> nil) and (DMPedidoCompra.fdqrySEL_PRODUTO.RecordCount > 0) then
    begin
      DMPedidoCompra.fdqrySEL_PRODUTO.GotoBookmark(Registro);
      DMPedidoCompra.fdqrySEL_PRODUTO.FreeBookmark(Registro);
    end;
    DMPedidoCompra.fdqrySEL_PRODUTO.EnableControls;
  end;
end;

procedure FiltrarQuerySelecionarProdutos(pTipoProd, pQualEstoque, pOpcoes, pPosicao: string; pDias, pGrupo, pMarca: Integer; pDtInicial, pDtFinal: TDate);
var
  SqlPadrao: String;
begin
  DMPedidoCompra.fdqrySEL_PRODUTO.Close;
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Clear;
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add(' select                                                                                                                                         ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('     tb_produto.prd_empresa,                                                                                                                    ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('     tb_produto.prd_id,                                                                                                                         ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('     tb_produto.prd_status,                                                                                                                     ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('     tb_produto.prd_tipo_produto,                                                                                                               ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('     (select first 1 tb_prod_codigo_barras.prdc_cod_barras from tb_prod_codigo_barras                                                           ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('         where (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)                                                                              ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('            and (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)                                                                        ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('            and (tb_prod_codigo_barras.prdc_principal =  ''S'')                                                                                 ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('      ) as prd_cod_barras,                                                                                                                      ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('     tb_produto.prd_descricao,                                                                                                                  ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('     tb_produto.prd_un_compra,                                                                                                                  ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('     coalesce(tb_produto.prd_caixa_master, 1) as prd_caixa_master,                                                                              ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('     tb_produto.prd_un_venda,                                                                                                                   ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('     tb_produto.prd_preco_custo,                                                                                                                ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('     tb_produto.prd_preco_venda,                                                                                                                ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('     tb_produto.prd_selecionado,                                                                                                                ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('     tb_produto.prd_fracionado,                                                                                                                 ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('     cast(:dias as Integer) as dias_comprar,                                                                                                    ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('     (cast(:dt_final as Date) - cast(:dt_inicial as Date)) as dias_diferenca,                                                                   ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('     case :QualEstoque when ''L'' then (select coalesce (custo_medio, 0) from sp_produto_custo_medio_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data))                ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('                        when ''D'' then (select coalesce (custo_medio, 0) from sp_produto_custo_medio (tb_produto.prd_empresa, tb_produto.prd_id, :data)) ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('     end as prd_custo_medio,                                                                                                                          ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('     case :QualEstoque when ''L'' then (select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data)) ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('                        when ''D'' then (select coalesce (produto_estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.prd_id, :data)) ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('     end as prd_estoque,                                                                                                                         ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('     (select                                                                                                                                     ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('             coalesce(sum(coalesce(tb_pedido_venda_item.pevi_quantidade, 0)), 0) as qtde_vendida                                                 ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('         from tb_pedido_venda_item                                                                                                               ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('            left outer join tb_pedido_venda on (tb_pedido_venda_item.pevi_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda.pev_id) ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('         where                                                                                                                                                                         ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('               (tb_pedido_venda_item.pevi_empresa = tb_produto.prd_empresa)                                                                                                            ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('            and                                                                                                                                                                        ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('               (tb_pedido_venda_item.pevi_produto = tb_produto.prd_id)                                                                                                                 ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('             and                                                                                                                                                                       ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('               (tb_pedido_venda.pev_status = ''F'')                                                                                                                                    ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('            and                                                                                                                                                                        ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('               (tb_pedido_venda.pev_dt_faturamento between :dt_inicial and :dt_final)                                                                                                  ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('          ) as qtde_vendida                                                                                                                                                            ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add(' from tb_produto                                                                                                                                                                       ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add(' where  (tb_produto.prd_empresa = :prd_empresa) ');
  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('    and (tb_produto.prd_status <> ''I'')                    ');

  if (pTipoProd <> EmptyStr) then
    DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('    and (tb_produto.prd_tipo_produto = ' + QuotedStr(pTipoProd) + ')   ');

  if (pGrupo > 0) then
    DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('    and (tb_produto.prd_grupo = ' + IntToStr(pGrupo) + ') ');

  if (pMarca > 0) then
    DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add('    and (tb_produto.prd_marca = ' + IntToStr(pMarca) + ') ');

  if (pQualEstoque = 'L') then
  begin
    if (pPosicao = 'P') then
      DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add(' and ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data)) > 0) ')
    else
    if (pPosicao = 'Z') then
      DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add(' and ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data)) = 0) ')
    else
    if (pPosicao = 'N') then
      DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add(' and ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data)) < 0) ')
    else
    if (pPosicao = 'A') then
      DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add(' and ((select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, :data)) < tb_produto.prd_estoque_minimo_nf) ');
  end
  else
  begin
    if (pPosicao = 'P') then
      DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add(' and ((select coalesce (produto_estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.prd_id, :data)) > 0) ')
    else
    if (pPosicao = 'Z') then
      DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add(' and ((select coalesce (produto_estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.prd_id, :data)) = 0) ')
    else
    if (pPosicao = 'N') then
      DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add(' and ((select coalesce (produto_estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.prd_id, :data)) < 0) ')
    else
    if (pPosicao = 'A') then
      DMPedidoCompra.fdqrySEL_PRODUTO.SQL.Add(' and ((select coalesce (produto_estoque, 0) from sp_produto_estoque(tb_produto.prd_empresa, tb_produto.prd_id, :data)) < tb_produto.prd_estoque_minimo) ');
  end;

  DMPedidoCompra.fdqrySEL_PRODUTO.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPedidoCompra.fdqrySEL_PRODUTO.ParamByName('QualEstoque').AsString  := pQualEstoque;
  DMPedidoCompra.fdqrySEL_PRODUTO.ParamByName('data').AsDate           := getDate;
  DMPedidoCompra.fdqrySEL_PRODUTO.ParamByName('dias').AsInteger        := pDias;
  DMPedidoCompra.fdqrySEL_PRODUTO.ParamByName('dt_inicial').AsDate     := pDtInicial;
  DMPedidoCompra.fdqrySEL_PRODUTO.ParamByName('dt_final').AsDate       := pDtFinal;
  DMPedidoCompra.fdqrySEL_PRODUTO.Open();

  DMPedidoCompra.fdqrySEL_PRODUTO.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlcompra.txt');

  DMPedidoCompra.fdqrySEL_PRODUTO.Filtered := False;

  if (pOpcoes = 'N') then
    DMPedidoCompra.fdqrySEL_PRODUTO.Filtered := True;
end;

procedure ImportarItensPedidoCompra();
var
  registro: TBookmark;
  vParametroAbertura: TParametro;
begin
  try
    registro := DMPedidoCompra.fdqrySEL_PRODUTO.GetBookmark;
    DMPedidoCompra.fdqrySEL_PRODUTO.DisableControls;
    DMPedidoCompra.fdqrySEL_PRODUTO.Filtered := False;
    DMPedidoCompra.fdqrySEL_PRODUTO.Filter := 'PRD_SELECIONADO = ''S''';
    DMPedidoCompra.fdqrySEL_PRODUTO.Filtered := True;
    DMPedidoCompra.fdqrySEL_PRODUTO.First;
    while (not(DMPedidoCompra.fdqrySEL_PRODUTO.Eof)) do
    begin
      vParametroAbertura.pInteger01 := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
      // Incluir Item Pedido de Compra
      UClassPedidoCompra.IniciarCadastroItem('I', vParametroAbertura);
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger          := DMPedidoCompra.fdqrySEL_PRODUTOPRD_ID.AsInteger;
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_DESCRICAO.AsString         := DMPedidoCompra.fdqrySEL_PRODUTOPRD_DESCRICAO.AsString;
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsCurrency  := DMPedidoCompra.fdqrySEL_PRODUTOPRD_PRECO_CUSTO.AsCurrency;
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_UNIDADE.AsString           := DMPedidoCompra.fdqrySEL_PRODUTOPRD_UN_COMPRA.AsString;
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat         := DMPedidoCompra.fdqrySEL_PRODUTOFC_QTDE_PEDIR.AsCurrency;
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_CAIXA_MASTER.AsCurrency    := DMPedidoCompra.fdqrySEL_PRODUTOPRD_CAIXA_MASTER.AsInteger;
      if (DMPedidoCompra.fdqrySEL_PRODUTOPRD_CAIXA_MASTER.AsInteger > 0) then
      begin
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_FATOR_CONVERSAO.AsString   := 'M';
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_CONVERSAO.AsCurrency  := DMPedidoCompra.fdqrySEL_PRODUTOPRD_CAIXA_MASTER.AsInteger;
      end;
      UClassPedidoCompra.FinalizarCadastroItem('CON', 'I');
      DMPedidoCompra.fdqrySEL_PRODUTO.Next
    end;
  finally
    DMPedidoCompra.fdqrySEL_PRODUTO.Filtered := False;
    if (Registro <> nil) and (DMPedidoCompra.fdqrySEL_PRODUTO.RecordCount > 0) then
    begin
      DMPedidoCompra.fdqrySEL_PRODUTO.GotoBookmark(Registro);
      DMPedidoCompra.fdqrySEL_PRODUTO.FreeBookmark(Registro);
    end;
    DMPedidoCompra.fdqrySEL_PRODUTO.EnableControls;
  end;
end;

procedure AlterarStatusPedidoCompra(pStatus: string; pID: Integer);
var
   Query : TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMPedidoCompra.fdtrnsPedidoCompra;
  try
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update TB_PEDIDO_COMPRA set PDC_STATUS = :PDC_STATUS where (PDC_EMPRESA = :PDC_EMPRESA) and (PDC_ID = :PDC_ID)');
    Query.ParamByName('PDC_EMPRESA').AsInteger := tglobal.GetInstance.EmpId;
    Query.ParamByName('PDC_ID').AsInteger  := pId;
    Query.ParamByName('PDC_STATUS').AsString  := pStatus;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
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

  if not(UClassRegistroUtilizado.VerificarRegistro('COMPRA', IntToStr(pAbertura.pInteger01), pAcao)) then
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

procedure OnCalcFields();
var
  registro: TBookmark;
begin
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_TOTAL_PEDIDO.AsCurrency := 0;
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_TOTAL_RECEBIDO.AsCurrency := 0;
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_TOTAL_IPI.AsCurrency    := 0;
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_VALOR_VENDA.AsCurrency  := 0;
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_PESO_BRUTO.AsFloat := 0;
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_PESO_LIQUIDO.AsFloat := 0;
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_METRAGEM_CUBICA.AsFloat := 0;
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_VOLUME.AsFloat := 0;
  registro := DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.GetBookmark;
  DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.DisableControls;
  try
    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.First;
    while not(DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Eof) do
    begin
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_TOTAL_PEDIDO.AsCurrency := (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_TOTAL_PEDIDO.AsCurrency +
                                                          DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_PEDIDO.AsCurrency);

      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_TOTAL_RECEBIDO.AsCurrency := (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_TOTAL_RECEBIDO.AsCurrency +
                                                          DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_RECEBIDO.AsCurrency);

      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_TOTAL_IPI.AsCurrency    := (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_TOTAL_IPI.AsCurrency +
                                                          DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VALOR_IPI.AsCurrency);

      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_VALOR_VENDA.AsCurrency  := (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_VALOR_VENDA.AsCurrency +
                                                         (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_PRECO_VENDA.AsCurrency *
                                                          DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsCurrency));

      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_PESO_BRUTO.AsFloat := (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_PESO_BRUTO.AsFloat
                                                   + (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_PESO_BRUTO.AsFloat * DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat));

      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_PESO_LIQUIDO.AsFloat := (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_PESO_LIQUIDO.AsFloat
                                                   + (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_PESO_LIQUIDO.AsFloat * DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat));

      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_METRAGEM_CUBICA.AsFloat := (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_METRAGEM_CUBICA.AsFloat
                                                        + (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_METRAGEM.AsFloat * DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat));

      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_VOLUME.AsInteger := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_VOLUME.AsInteger + DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_VOLUME_ITEM.AsInteger;

      DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Next;
    end;
    //Calculo total do pedido
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_TOTAL_PEDIDO.AsCurrency := ((DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_TOTAL_PEDIDO.AsCurrency +
                                                                      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_FRETE.AsCurrency +
                                                                      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_DESPESAS.AsCurrency) -
                                                                      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_VALOR_DESCONTO.AsCurrency);
  finally
    if (Registro <> nil) and (DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.RecordCount > 0) then
    begin
      DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.GotoBookmark(Registro);
      DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.FreeBookmark(Registro);
    end;
    DMPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.EnableControls;
  end;

  DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_TOTAL_FINANCEIRO.AsCurrency := 0;
  registro := DMPedidoCompra.fdqryLISTA_PAGAMENTO.GetBookmark;
  DMPedidoCompra.fdqryLISTA_PAGAMENTO.DisableControls;
  try
    DMPedidoCompra.fdqryLISTA_PAGAMENTO.First;
    while not(DMPedidoCompra.fdqryLISTA_PAGAMENTO.Eof) do
    begin
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_TOTAL_FINANCEIRO.AsCurrency := (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAFC_TOTAL_FINANCEIRO.AsCurrency
                                                      + DMPedidoCompra.fdqryLISTA_PAGAMENTOPAG_VALOR.AsCurrency);

      DMPedidoCompra.fdqryLISTA_PAGAMENTO.Next;
    end;
  finally
    if (Registro <> nil) and (DMPedidoCompra.fdqryLISTA_PAGAMENTO.RecordCount > 0) then
    begin
      DMPedidoCompra.fdqryLISTA_PAGAMENTO.GotoBookmark(Registro);
      DMPedidoCompra.fdqryLISTA_PAGAMENTO.FreeBookmark(Registro);
    end;
    DMPedidoCompra.fdqryLISTA_PAGAMENTO.EnableControls;
  end;
end;

end.
