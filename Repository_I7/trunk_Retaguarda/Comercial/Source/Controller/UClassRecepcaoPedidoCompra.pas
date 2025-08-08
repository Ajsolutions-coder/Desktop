unit UClassRecepcaoPedidoCompra;

interface

uses UClassGlobal, UDMRecepcaoPedidoCompra, System.SysUtils, FireDAC.Comp.Client, UDMBase, DB, System.Classes;

  procedure AbrirQueryLista;
  procedure FecharQueryLista();
  procedure FiltrarQueryRecepcaoPedidoCompra(pStatus, pPedido, pDestino, pFornecedor:string; pRecInicial, pRecFinal: TDate);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure CalcularValorPedidoCompra(Acao: string);
  procedure MovimentarEstoque(pAcao : string);

  // Importar Pedido Compra
  procedure AbrirQueryImportarPedidoCompra(pPedido: integer);
  procedure FecharQueryImportarPedidoCompra();
  procedure AbrirQueryPedidoCompraItem(pPedido: integer);
  procedure FecharQueryPedidoCompraItem();
  procedure AtualizarDadosPedidoCompra(pAcao: String);
  function RetornarQueryPesquisaPedidoCompra(): TFDQuery;
  procedure FecharQueryPesquisaPedidoCompra();

  // Itens Recebidos
  function LocalizarItemPedidoCompra(pPedido: Integer; pCodBarras: string): TFDQuery;
  procedure AtualizarQtdeRecebidaStatusItem(pNovaQtdeRecebida: Real);
  procedure LimparRecebimentosItensPedidoCompra();
  function RetornarQueryPesquisaPedidoCompraItem(pPedido: integer): TFDQuery;
  procedure FecharQueryPesquisaPedidoCompraItem();

  procedure AbrirQueryPesquisaItemGrade(pPedidoCompra, pProduto: Integer);
  procedure FecharQueryPesquisaItemGrade();

  var
  // Querys para Lançar a Auditoria
    QryAnterior, QryNovo, QryAnteriorConf, QryNovoConf: TFDQuery;
    QryItemAnterior, QryItemNovo: TFDQuery;
    vAcaoManutencao: string; // Variavel que vai controlar a Ação do formulario de Manutenção
                             // Importante para verificar se Manutenção Abriu como Edição grava Auditoria dos Itens

implementation

uses UClassAuditoria, UClassProduto;

procedure AbrirQueryLista;
begin
  DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_RECEPCAO.ParamByName('pcr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_RECEPCAO.ParamByName('pcr_dt_recebimento').AsDate := getDate;
  DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_RECEPCAO.Open();
end;

procedure FecharQueryLista();
begin
  DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_RECEPCAO.Close;
  if (DMRecepcaoPedidoCompra.fdtrnsRecepcaoPedidoCompra.Active) then
    DMRecepcaoPedidoCompra.fdtrnsRecepcaoPedidoCompra.Commit;
end;

procedure FiltrarQueryRecepcaoPedidoCompra(pStatus, pPedido, pDestino, pFornecedor:string; pRecInicial, pRecFinal: TDate);
var
  SqlPadrao: String;
begin
  DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_RECEPCAO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_RECEPCAO);
  DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_RECEPCAO.SQL.Clear;
  DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_RECEPCAO.SQL.Add(SqlPadrao);
  DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_RECEPCAO.SQL.Add(' where (tb_pedido_compra_recepcao.pcr_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pStatus <> EmptyStr) then
    DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_RECEPCAO.SQL.Add(' and (tb_pedido_compra_recepcao.pcr_status = ' + QuotedStr(pStatus) + ')' );

  if (pPedido <> EmptyStr) then
    DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_RECEPCAO.SQL.Add(' and (tb_pedido_compra_recepcao.pcr_pedido_compra = ' + pPedido + ')' );

  if (pDestino <> EmptyStr) then
    DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_RECEPCAO.SQL.Add(' and (tb_pedido_compra.pdc_destino = ' + QuotedStr(pDestino) + ')' );

  if (pFornecedor <> EmptyStr) then
    DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_RECEPCAO.SQL.Add(' and (tb_pedido_compra.pdc_fornecedor = ' + pFornecedor + ')' );

  if ((pRecInicial  > 0) and (pRecFinal >= pRecInicial)) then
    DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_RECEPCAO.SQL.Add(' and (tb_pedido_compra_recepcao.pcr_dt_recebimento between ' + TGlobal.GetInstance.DataSQL(pRecInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pRecFinal) + ')' );

  DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_RECEPCAO.SQL.Add(' order by tb_pedido_compra_recepcao.pcr_id desc');
  DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_RECEPCAO.Open();
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMRecepcaoPedidoCompra.fdtrnsRecepcaoPedidoCompra.StartTransaction;
  DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAO.Close;
  vAcaoManutencao := Acao;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    pAbertura.pInteger02 := 0;
    UClassRecepcaoPedidoCompra.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_PEDIDO_COMPRA_RECEPCAO');

    // 4 - Preecher os campos chave
    DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_STATUS.AsString := 'P';
    DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_DT_LANCAMENTO.AsDateTime := getNow;
    DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_DT_RECEBIMENTO.AsDateTime := getDate;
    DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_VALOR_TOTAL.AsCurrency := 0;
    DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_USUARIO.AsFloat := TGlobal.GetInstance.UsuId;

    // 5 - Aplicar um commit não cíclico
    if (DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAO.State in [dsEdit, dsInsert]) then
      DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAO.Post;
    if (DMRecepcaoPedidoCompra.fdtrnsRecepcaoPedidoCompra.Active) then
      DMRecepcaoPedidoCompra.fdtrnsRecepcaoPedidoCompra.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAO.Edit;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    UClassRecepcaoPedidoCompra.AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAO.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMRecepcaoPedidoCompra.fdtrnsRecepcaoPedidoCompra;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAO.SQL.Text;
    QryAnterior.ParamByName('pcr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('pcr_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassRecepcaoPedidoCompra.AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vPedidoId, vDesc: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vPedidoId   := DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_ID.AsString;
    vDesc := 'RECEPCAO PEDIDO COMPRA NÚMERO: ' + DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_PEDIDO_COMPRA.AsString;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      UClassRecepcaoPedidoCompra.MovimentarEstoque(Acao);
      // Calcular totais
      UClassRecepcaoPedidoCompra.CalcularValorPedidoCompra(Acao);
      // Alterar Status Pedido
      UClassRecepcaoPedidoCompra.AtualizarDadosPedidoCompra(Acao);
      // Status Recepção
      DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_STATUS.AsString := DMRecepcaoPedidoCompra.fdqryIMPORTAR_PEDIDO_COMPRAPDC_STATUS.AsString;
    end
    else
    if (Acao = 'E') then
    begin
      UClassRecepcaoPedidoCompra.MovimentarEstoque(Acao);
      // Excluir Qtde Recebida dos itens de compra
      UClassRecepcaoPedidoCompra.LimparRecebimentosItensPedidoCompra();
      // Alterar Status Pedido
      UClassRecepcaoPedidoCompra.AtualizarDadosPedidoCompra(Acao);
      // Excluir Recepcao Pedido
      DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAO;
      UClassAuditoria.AuditarQuery('TB_PEDIDO_COMPRA_RECEPCAO', 'RECEPCAO PEDIDO COMPRA', vPedidoId, vDesc, Acao, getNow, QryAnterior, QryNovo, DMRecepcaoPedidoCompra.fdtrnsRecepcaoPedidoCompra, TGlobal.GetInstance.UsuId);
    end;
    // Gravar Pedido
    if (DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAO.State in [dsEdit, dsInsert]) then
      DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAO.Post;
    // Comitar e fechar Transação
    if (DMRecepcaoPedidoCompra.fdtrnsRecepcaoPedidoCompra.Active) then
      DMRecepcaoPedidoCompra.fdtrnsRecepcaoPedidoCompra.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      // Excluir Qtde Recebida dos itens de compra
      UClassRecepcaoPedidoCompra.LimparRecebimentosItensPedidoCompra();

      // Excluir Demonstrativo
      DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAO.Delete;
      if (DMRecepcaoPedidoCompra.fdtrnsRecepcaoPedidoCompra.Active) then
        DMRecepcaoPedidoCompra.fdtrnsRecepcaoPedidoCompra.Commit;
    end
    else
    begin
      if (DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAO.State in [dsEdit]) then
        DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAO.Cancel;
      if (DMRecepcaoPedidoCompra.fdtrnsRecepcaoPedidoCompra.Active) then
        DMRecepcaoPedidoCompra.fdtrnsRecepcaoPedidoCompra.Rollback;
    end;
  end;
  // Fechar Query Pedido Compra e seus Itens
  UClassRecepcaoPedidoCompra.FecharQueryImportarPedidoCompra;
  // Fechar Query Manutenção
  DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAO.Close;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir Query Lista Itens
//  UClassRecepcaoPedidoCompra.AbrirQueryListaItens(pAbertura);

  // Abrir Query para manutenção da Nota Fiscal
  DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAO.Close;
  DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAO.ParamByName('pcr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAO.ParamByName('pcr_id').AsInteger := pAbertura.pInteger01;
  DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAO.Open;
end;

procedure CalcularValorPedidoCompra(Acao: string);
begin
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    // Calcular Valor Pedido
    DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAO.OnCalcFields(DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_RECEPCAO);
    DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_VALOR_TOTAL.AsCurrency := DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAOFC_VALOR_TOTAL.AsCurrency
  end;
end;

procedure MovimentarEstoque(pAcao : string);
var
  objProdutoMov: TProdutoItem;
begin
  // Se acao for INCLUIR ou ALTERAR exclui toda movimentação existente para essa Compra
  UClassProduto.ExcluirMovimentacaoEstoque('COMPRA', DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_PEDIDO_COMPRA.AsInteger, 0, DMRecepcaoPedidoCompra.fdtrnsRecepcaoPedidoCompra);
  if (pAcao = 'E') then
    Exit;
  // Percorre Itens para lançar movimentação
  DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.DisableControls;
  DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.First;
  while not(DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Eof) do
  begin
    if (DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency > 0) then
    begin
    // Alimentar Objeto ProdutoItem para inclusão do registro de Movimentação
      objProdutoMov := TProdutoItem.Create;
      try
        objProdutoMov.PrdmProduto          := DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger;
        objProdutoMov.PrdmOrigemMovimento  := 'COMPRA';
        objProdutoMov.PrdmOrigemNumero     := DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_PEDIDO_COMPRA.AsInteger;
        objProdutoMov.PrdmOrigemItem       := DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_SEQUENCIA.AsInteger;
        objProdutoMov.PrdmProdGrade            := DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_GRADE.AsInteger;
        objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
        objProdutoMov.PrdmQuantidade       := DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency;
        objProdutoMov.PrdmDtLancamento     := getNow();
        objProdutoMov.PrdmDtMovimento      := DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_DT_RECEBIMENTO.AsDateTime;
        objProdutoMov.PrdmTipo             := 'ENT';
        objProdutoMov.PrdmHistorico        := 'ENTRADA REFERENTE A RECEPCAO DO PEDIDO DE COMPRA: '+ DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_PEDIDO_COMPRA.AsString;
        // Incluir Movimentação para o Produto
        UClassProduto.IncluirMovimentacaoProduto(objProdutoMov, DMRecepcaoPedidoCompra.fdtrnsRecepcaoPedidoCompra);
      finally
        FreeAndNil(objProdutoMov);
      end;
    end;
    DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Next;
  end;
  DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.EnableControls;
end;

// Importar Pedido Compra
procedure AbrirQueryImportarPedidoCompra(pPedido: integer);
begin
  // Abrir Itens
  UClassRecepcaoPedidoCompra.AbrirQueryPedidoCompraItem(pPedido);

  DMRecepcaoPedidoCompra.fdqryIMPORTAR_PEDIDO_COMPRA.Close;
  DMRecepcaoPedidoCompra.fdqryIMPORTAR_PEDIDO_COMPRA.ParamByName('pdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoPedidoCompra.fdqryIMPORTAR_PEDIDO_COMPRA.ParamByName('pdc_id').AsInteger := pPedido;
  DMRecepcaoPedidoCompra.fdqryIMPORTAR_PEDIDO_COMPRA.Open;
end;

procedure FecharQueryImportarPedidoCompra();
begin
  UClassRecepcaoPedidoCompra.FecharQueryPedidoCompraItem;
  DMRecepcaoPedidoCompra.fdqryIMPORTAR_PEDIDO_COMPRA.Close;
end;

procedure AbrirQueryPedidoCompraItem(pPedido: integer);
begin
  DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Close;
  DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.ParamByName('pdci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.ParamByName('pdci_pedido_compra').AsInteger := pPedido;
  DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Open;
end;

procedure FecharQueryPedidoCompraItem();
begin
  DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Close;
end;

procedure AtualizarDadosPedidoCompra(pAcao: string);
var
  registro: TBookmark;
  vStatusPedido: string;
  vDataRecebimento: TDate;
begin
  if not(DMRecepcaoPedidoCompra.fdqryIMPORTAR_PEDIDO_COMPRA.Active) then
    Exit;
  if (pAcao = 'E') then
  begin
    // Se Excluir Recepção Status Pedido Compra retorna para E - ENVIADO e dt Recebimento nula
    vStatusPedido := 'E';
    vDataRecebimento := 0;
  end;
  if (pAcao = 'I') or (pAcao = 'A') then
  begin
    // Inicializa com RECEBIDO
    vStatusPedido := 'R';
      // Verificar Status
    registro := DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.GetBookmark;
    DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.DisableControls;
    DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.First;
    while not(DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Eof) do
    begin
      // Se encontrar algum item em ABERTO o PARCIAMENTE RECEBIDO Pedido está Parcialmente Recebido
      if (DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_STATUS.AsString = 'A')
       or (DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_STATUS.AsString = 'P')then
      begin
        vStatusPedido := 'P';
        Break;
      end;
      DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Next;
    end;
    DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.EnableControls;
    if (Registro <> nil) and (DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.RecordCount > 0) then
    begin
      DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.GotoBookmark(Registro);
      DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.FreeBookmark(Registro);
    end;
    // Data Recebimento
    vDataRecebimento := DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_DT_RECEBIMENTO.AsDateTime;
  end;
  // Atualizar Dados
  DMRecepcaoPedidoCompra.fdqryIMPORTAR_PEDIDO_COMPRA.Edit;
  DMRecepcaoPedidoCompra.fdqryIMPORTAR_PEDIDO_COMPRAPDC_STATUS.AsString := vStatusPedido;
  if (vDataRecebimento > 0 ) then
    DMRecepcaoPedidoCompra.fdqryIMPORTAR_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime := vDataRecebimento
  else
    DMRecepcaoPedidoCompra.fdqryIMPORTAR_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.IsNull;
  // Gravar e Comitar
  DMRecepcaoPedidoCompra.fdqryIMPORTAR_PEDIDO_COMPRA.Post;
  if (DMRecepcaoPedidoCompra.fdtrnsRecepcaoPedidoCompra.Active) then
    DMRecepcaoPedidoCompra.fdtrnsRecepcaoPedidoCompra.CommitRetaining;
end;

function RetornarQueryPesquisaPedidoCompra(): TFDQuery;
begin
  DMRecepcaoPedidoCompra.fdqryPESQUISA_PEDIDO_COMPRA.ParamByName('pdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMRecepcaoPedidoCompra.fdqryPESQUISA_PEDIDO_COMPRA;
end;

procedure FecharQueryPesquisaPedidoCompra();
begin
  DMRecepcaoPedidoCompra.fdqryPESQUISA_PEDIDO_COMPRA.Close;
end;

// Lançar Itens Recebidos
function LocalizarItemPedidoCompra(pPedido: Integer; pCodBarras: string): TFDQuery;
var
  Query: TFDQuery;
  vSequencia: Integer;
begin
  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMRecepcaoPedidoCompra.fdtrnsRecepcaoPedidoCompra;
  Query.Close;
  Query.SQL.Clear;
  Query.SQL.Add(' select                                                                   ');
  Query.SQL.Add('     tb_pedido_compra_item.pdci_produto,                                  ');
  Query.SQL.Add('     coalesce (tb_pedido_compra_item.pdci_sequencia, 0) as pdci_sequencia ');
  Query.SQL.Add(' from tb_pedido_compra_item                                               ');
  Query.SQL.Add('    left outer join tb_produto on (tb_pedido_compra_item.pdci_empresa = tb_produto.prd_empresa) and (tb_pedido_compra_item.pdci_produto = tb_produto.prd_id) ');
  Query.SQL.Add(' where                                                                    ');
  Query.SQL.Add('    (                                                                     ');
  Query.SQL.Add('       (tb_pedido_compra_item.pdci_empresa = :pdci_empresa)               ');
  Query.SQL.Add('    and                                                                   ');
  Query.SQL.Add('       (tb_pedido_compra_item.pdci_pedido_compra = :pdci_pedido_compra)   ');
  Query.SQL.Add('   and                                                                                                            ');
  Query.SQL.Add('     ((tb_pedido_compra_item.pdci_produto = :prd_cod_barras)                                                                                                            ');
  Query.SQL.Add('   or                                                                                                            ');
  Query.SQL.Add('       (tb_pedido_compra_item.pdci_produto in (select  tb_prod_codigo_barras.prdc_produto                         ');
  Query.SQL.Add('                                                 from tb_prod_codigo_barras                                       ');
  Query.SQL.Add('                                                 where                                                            ');
  Query.SQL.Add('                                                       (tb_prod_codigo_barras.prdc_empresa = :pdci_empresa)       ');
  Query.SQL.Add('                                                   and (tb_prod_codigo_barras.prdc_cod_barras = :prd_cod_barras)  ');
  Query.SQL.Add('                                               )                                                                  ');
  Query.SQL.Add('       ))                                                                                                          ');
  Query.SQL.Add('    )                                                                                                             ');
  Query.ParamByName('pdci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Query.ParamByName('pdci_pedido_compra').AsInteger := pPedido;
  Query.ParamByName('prd_cod_barras').AsString := pCodBarras;
  Query.Open;

  Result := Query;
end;

procedure AtualizarQtdeRecebidaStatusItem(pNovaQtdeRecebida: Real);
begin
  // Colocar em edição e alterar qtde recebida e Status
  DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Edit;
  DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsCurrency := pNovaQtdeRecebida;
  DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_ESTOQUE.AsCurrency := (pNovaQtdeRecebida * DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPRD_QTDE_ARMOL.AsCurrency);
  if (DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsCurrency = 0) then
    DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_STATUS.AsString := 'A'
  else
  if (DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsCurrency < DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsCurrency ) then
    DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_STATUS.AsString := 'P'
  else
  if (DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsCurrency >= DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsCurrency) then
    DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_STATUS.AsString := 'R';
  // Gravar e Comitar
  DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Post;
  if (DMRecepcaoPedidoCompra.fdtrnsRecepcaoPedidoCompra.Active) then
    DMRecepcaoPedidoCompra.fdtrnsRecepcaoPedidoCompra.CommitRetaining;
end;

procedure LimparRecebimentosItensPedidoCompra();
var
  Registro: TBookmark;
begin
  if not(DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Active) then
    Exit;
  Registro := DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.GetBookmark;
  DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.DisableControls;
  DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.First;
  while not(DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Eof) do
  begin
    UClassRecepcaoPedidoCompra.AtualizarQtdeRecebidaStatusItem(0);
    DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Next;
  end;
  DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.EnableControls;
  if (Registro <> nil) and (DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.RecordCount > 0) then
  begin
    DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.GotoBookmark(Registro);
    DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.FreeBookmark(Registro);
  end;
end;

function RetornarQueryPesquisaPedidoCompraItem(pPedido: integer): TFDQuery;
begin
  DMRecepcaoPedidoCompra.fdqryPESQUISA_PEDIDO_COMPRA_ITEM.ParamByName('pdci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoPedidoCompra.fdqryPESQUISA_PEDIDO_COMPRA_ITEM.ParamByName('pdci_pedido_compra').AsInteger := pPedido;
  Result := DMRecepcaoPedidoCompra.fdqryPESQUISA_PEDIDO_COMPRA_ITEM;
end;

procedure FecharQueryPesquisaPedidoCompraItem();
begin
  DMRecepcaoPedidoCompra.fdqryPESQUISA_PEDIDO_COMPRA_ITEM.Close;
end;

procedure AbrirQueryPesquisaItemGrade(pPedidoCompra, pProduto: Integer);
begin
  DMRecepcaoPedidoCompra.fdqryPESQUISA_GRADE_ITEM.ParamByName('pdci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRecepcaoPedidoCompra.fdqryPESQUISA_GRADE_ITEM.ParamByName('pdci_pedido_compra').AsInteger := pPedidoCompra;
  DMRecepcaoPedidoCompra.fdqryPESQUISA_GRADE_ITEM.ParamByName('pdci_produto').AsInteger := pProduto;
  DMRecepcaoPedidoCompra.fdqryPESQUISA_GRADE_ITEM.Open();
end;

procedure FecharQueryPesquisaItemGrade();
begin
  DMRecepcaoPedidoCompra.fdqryPESQUISA_GRADE_ITEM.Close();
end;

end.
