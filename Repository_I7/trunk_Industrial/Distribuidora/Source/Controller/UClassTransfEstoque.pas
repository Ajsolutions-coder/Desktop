unit UClassTransfEstoque;

interface

uses UClassGlobal, db, UDMTransfEstoque, FireDAC.Comp.Client, UDMBase, System.SysUtils, UClassProduto;

  procedure AbrirQueryLista;
  procedure FecharQueryLista();
  procedure FiltrarQueryTransf(pCodigo, pStatus, pEmpresa, pProduto: string; pDataInicial, pDataFinal: TDate);
  function SequencialTransf(pSeq: Integer): Integer;
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure MovimentarEstoque(pAcao: string);
  procedure AbrirQuery(pAbertura: TParametro);

  // Itens
  procedure AbrirQueryListaItens(pAberturaItem: TParametro);
  procedure FecharQueryListaItens();
  procedure AbrirQueryItem(pAbertura: TParametro);
  procedure FinalizarCadastroItem(Botao, Acao: string);
  procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
  function SequencialTransfItem(pTransf: Integer): Integer;
  procedure ExcluirTransfItem(pTransf: integer);
  function RetornarProdutoEquivalente(pEmitente, pProduto: String; pTransacao: TFDTransaction): Integer;

  function RetornarDadosProdutoOutEmp(pEmpresa, pProdutoId: Integer): TProduto;
  function RetornarQueryPesquisaProdOutEmpresa(pEmpresa: Integer): TFDQuery;
  procedure ImportarProdutos(pGrupo, pMarca,  pOpcaoEstoque, pOpcaoQtde: Integer);

  procedure AbrirQueryImpressaoTransferencia(pId: Integer);

  var
    QryAnterior, QryNovo: TFDQuery;
    QryItemAnterior, QryItemNovo: TFDQuery;
    vAcaoManutencao: string; // Variavel que vai controlar a Ação do formulario de Manutenção
                             // Importante para verificar se Manutenção Abriu como Edição grava Auditoria dos Itens

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa, UClassSetorMov;

procedure AbrirQueryLista;
begin
  DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE.Close;
  DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE.ParamByName('tre_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//  DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE.ParamByName('tre_dt_emissao').AsDate := getDate;
  DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE.Open();
end;

procedure FecharQueryLista();
begin
  DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE.Close;
end;

procedure FiltrarQueryTransf(pCodigo, pStatus, pEmpresa, pProduto: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE);
  DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE.SQL.Clear;
  DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE.SQL.Add(SqlPadrao);
  DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE.SQL.Add(' where (tb_transf_estoque.tre_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pStatus <> EmptyStr) then
    DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE.SQL.Add(' and (tb_transf_estoque.tre_status = ' + QuotedStr(pStatus) + ')' );

  if (pCodigo <> EmptyStr) then
    DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE.SQL.Add(' and (tb_transf_estoque.tre_id = ' + pCodigo + ')' );

  if (pEmpresa <> EmptyStr) then
    DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE.SQL.Add(' and (tb_transf_estoque.tre_empresa_destinada = ' + pEmpresa + ')' );

   //Data Emissao
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE.SQL.Add(' and (tb_transf_estoque.tre_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  //Produto
  if (pProduto <> EmptyStr) then
  begin
    DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE.SQL.Add(' and (tb_transf_estoque.tre_id in (select tb_transf_estoque_item.trei_transf_estoque                                               ');
    DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE.SQL.Add('                                   from tb_transf_estoque_item                                                                 ');
    DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE.SQL.Add('                                   where                                                                                     ');
    DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE.SQL.Add('                                     (tb_transf_estoque_item.trei_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')       ');
    DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE.SQL.Add('                                     and                                                                                     ');
    DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE.SQL.Add('                                     (tb_transf_estoque_item.trei_produto = ' + pProduto + ')                                  ');
    if (pEmpresa <> EmptyStr) then
      DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE.SQL.Add(' and (tb_transf_estoque_item.trei_empresa_destinada = ' + pEmpresa + ')' );
    DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE.SQL.Add('                                )                                                                                            ');
    DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE.SQL.Add('     )                                                                                                                       ');
  end;

  DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE.SQL.Add(' order by tb_transf_estoque.tre_id desc');
  DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
//  Abrir Query Lookup empresa
  UClassEmpresa.AbrirQueryPesquisa(TGlobal.GetInstance.EmpId);

  // Abrir Query Lista Itens
  UClassTransfEstoque.AbrirQueryListaItens(pAbertura);

  // Abrir Query para manutenção da Nota Fiscal
  DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE.Close;
  DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE.ParamByName('tre_id').AsInteger := pAbertura.pInteger01;
  DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE.Open;
end;

function SequencialTransf(pSeq: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection  := DMBase.fdconBase;
    Query.Transaction := DMTransfEstoque.fdtrnsTransfEstoque;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select (coalesce(max(tb_transf_estoque.tre_id), 0) + Cast(:pAdicionar as integer)) sequencial ');
    Query.SQL.Add('from tb_transf_estoque                                                                        ');
    Query.ParamByName('pAdicionar').AsInteger := pSeq;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
var
  i: Integer;
  vPodeVolta: Boolean;
label
  DeuErroSequencial;
begin
  DMTransfEstoque.fdtrnsTransfEstoque.StartTransaction;
  DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE.Close;
  vAcaoManutencao := Acao;
  vPodeVolta := False;
  i := 0;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset

    pAbertura.pInteger01 := 0;
    pAbertura.pInteger02 := 0;
    UClassTransfEstoque.AbrirQuery(pAbertura);

    DeuErroSequencial:

    i := i + 1;

    // 2 - Incluir o novo registro
    DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE.Insert;

    // 3 - Buscar o ultimo sequencial
    DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_ID.AsInteger := SequencialTransf(i);
    pAbertura.pInteger01 := DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_ID.AsInteger;

    // 4 - Preecher os campos chave
    DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_STATUS.AsString          := 'A';
    DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_DT_LANCAMENTO.AsDateTime := getNow;
    DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_DT_EMISSAO.AsDateTime    := getDate;
    DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_USUARIO.AsInteger        := TGlobal.GetInstance.UsuId;

    // Abrir Query Lista Itens
    UClassTransfEstoque.AbrirQueryListaItens(pAbertura);
//
//    // 5 - Aplicar um commit não cíclico
    try
      if (DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE.State in [dsEdit, dsInsert]) then
        DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE.Post;
    except
      DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE.Cancel;
      vPodeVolta := True
    end;

    if vPodeVolta then
      goto DeuErroSequencial;
//
//    if (DMTransfEstoque.fdtrnsTransfEstoque.Active) then
//      DMTransfEstoque.fdtrnsTransfEstoque.CommitRetaining;
//
    // 6 - Colocar o dataset em modo de edição
    DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE.Edit;

  end;
  if (Acao = 'A') or (Acao = 'R') or (Acao = 'N') then
  begin
    // 1 - Abrir o dataset
    UClassTransfEstoque.AbrirQuery(pAbertura);

    // 2 - Colocar o dataset em modo de edição

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMTransfEstoque.fdtrnsTransfEstoque;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE.SQL.Text;
    QryAnterior.ParamByName('tre_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassTransfEstoque.AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vPedidoId, vDesc: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vPedidoId   := DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_ID.AsString;
    vDesc := 'TRANSF. ESTOQUE: ' + DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_ID.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'R') or (Acao = 'N') then
    begin
      // Movimenta Estoque
      UClassTransfEstoque.MovimentarEstoque(Acao);
    end
    else
    if (Acao = 'C') then
    begin
      // Se acao for INCLUIR ou ALTERAR exclui toda movimentação existente para essa Compra
      UClassTransfEstoque.MovimentarEstoque(Acao);
      DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE.Edit;
      DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_STATUS.AsString := 'C';
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE;
      UClassAuditoria.AuditarQuery('TB_TRANSF_ESTOQUE',
                                   'TRANSF.ESTOQUE',
                                   vPedidoId,
                                   vDesc,
                                   Acao,
                                   getNow,
                                   QryAnterior,
                                   QryNovo,
                                   DMTransfEstoque.fdtrnsTransfEstoque,
                                   TGlobal.GetInstance.UsuId);
    end;
    // Gravar Pedido
    if (DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE.State in [dsEdit, dsInsert]) then
      DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE.Post;
    // Comitar e fechar Transação
    if (DMTransfEstoque.fdtrnsTransfEstoque.Active) then
      DMTransfEstoque.fdtrnsTransfEstoque.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE.State in [dsEdit]) then
      DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE.Cancel;
    if (DMTransfEstoque.fdtrnsTransfEstoque.Active) then
      DMTransfEstoque.fdtrnsTransfEstoque.Rollback;
  end;
  // Fechar Query Lista Itens
  UClassTransfEstoque.FecharQueryListaItens;
  // Fechar Query Manutenção
  DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE.Close;

  // Fechar query lookup empresa
  UClassEmpresa.FecharQueryPesquisa;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure MovimentarEstoque(pAcao: string);
var
  objProdutoMov: TProdutoItem;
  objProdutoChassi: TProdutoVeicChassi;
  pAberturaVeiculo: TParametro;
  vEmpresa: Integer; // Variavel pra guardar a empresa logada
  vSetorMov: TSetorMov;
begin
  vEmpresa := TGlobal.GetInstance.EmpId;
  // Excluir Mov Empresa Logada
  UClassProduto.ExcluirMovimentacaoEstoque('TRANSF',
                                           DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_ID.AsInteger,
                                           0,
                                           DMTransfEstoque.fdtrnsTransfEstoque);

  if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
  begin
    vSetorMov := UClassSetorMov.RetornarDadosSetorMov(DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_SETOR_DESTINO.AsInteger);
    if (vSetorMov.SetorEmpCopia > 0) then
    begin
      UClassProduto.ExcluirMovimentacaoEstoqueMov('TRANSF',
                                                   DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_ID.AsInteger,
                                                   0,
                                                   vSetorMov.SetorEmpCopia,
                                                   DMTransfEstoque.fdtrnsTransfEstoque);
    end;
  end;

  // Excluir Mov Empresa Destinada
  if not(TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
  begin
    TGlobal.GetInstance.EmpId := DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_EMPRESA_DESTINADA.AsInteger;

    try
      UClassProduto.ExcluirMovimentacaoEstoque('TRANSF',
                                               DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_ID.AsInteger,
                                               0,
                                               DMTransfEstoque.fdtrnsTransfEstoque);
    finally
      TGlobal.GetInstance.EmpId := vEmpresa;
    end;
  end;

  if ((pAcao = 'I') or (pAcao = 'A')) then
  begin
    // Percorre Itens para lançar movimentação
    DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEM.DisableControls;
    try
      DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEM.First;
      while not(DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEM.Eof) do
      begin
        // PRODUTO SAINDO DA EMPRESA
        objProdutoMov := TProdutoItem.Create;
        try
          objProdutoMov.PrdmProduto          := DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEMTREI_PRODUTO.AsInteger;
          objProdutoMov.PrdmOrigemMovimento  := 'TRANSF';
          objProdutoMov.PrdmOrigemNumero     := DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEMTREI_TRANSF_ESTOQUE.AsInteger;
          objProdutoMov.PrdmOrigemItem       := DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEMTREI_SEQUENCIA.AsInteger;
          objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
          objProdutoMov.PrdmQuantidade       := DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEMTREI_QUANTIDADE.AsCurrency;
          objProdutoMov.PrdmDtLancamento     := getNow();
          objProdutoMov.PrdmDtMovimento      := DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_DT_EMISSAO.AsDateTime;
          objProdutoMov.PrdmTipo             := 'SAI';
          objProdutoMov.PrdmSetor            := DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_SETOR_ORIGEM.AsInteger;
          objProdutoMov.PrdmHistorico        := 'SAIDA REF A TRANSFERENCIA: '+ DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_ID.AsString;
          // Incluir Movimentação para o Produto
          UClassProduto.IncluirMovimentacaoProduto(objProdutoMov, DMTransfEstoque.fdtrnsTransfEstoque);
        finally
          FreeAndNil(objProdutoMov);
        end;

        // PRODUTO ENTRANDO NA EMRESA DESTINO
        objProdutoMov := TProdutoItem.Create;

        try
          if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
          begin
            objProdutoMov.PrdmProduto          := DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEMTREI_PRODUTO.AsInteger;
            objProdutoMov.PrdmHistorico        := 'ENTRADA REF A TRANSFERENCIA: '+ DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_ID.AsString
          end
          else
          begin
            objProdutoMov.PrdmProduto          := DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEMTREI_PRODUTO_DETINADO.AsInteger;
            TGlobal.GetInstance.EmpId          := DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_EMPRESA_DESTINADA.AsInteger;
            objProdutoMov.PrdmHistorico        := 'ENTRADA REF A TRANSFERENCIA: '+ DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_ID.AsString + ' EMP: ' + DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_EMPRESA.AsString;
          end;

          objProdutoMov.PrdmOrigemMovimento  := 'TRANSF';
          objProdutoMov.PrdmOrigemNumero     := DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEMTREI_TRANSF_ESTOQUE.AsInteger;
          objProdutoMov.PrdmOrigemItem       := DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEMTREI_SEQUENCIA.AsInteger;
          objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
          objProdutoMov.PrdmQuantidade       := DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEMTREI_QUANTIDADE.AsCurrency;
          objProdutoMov.PrdmDtLancamento     := getNow();
          objProdutoMov.PrdmDtMovimento      := DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_DT_EMISSAO.AsDateTime;
          objProdutoMov.PrdmTipo             := 'ENT';
          objProdutoMov.PrdmSetor            := DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_SETOR_DESTINO.AsInteger;

          // Incluir Movimentação para o Produto
          UClassProduto.IncluirMovimentacaoProduto(objProdutoMov, DMTransfEstoque.fdtrnsTransfEstoque);
        finally
          FreeAndNil(objProdutoMov);
          TGlobal.GetInstance.EmpId := vEmpresa;
        end;

        // Atualizar Tabela que Liga os Produtos dos Clientes/Fornecedores com os Produtos do sistema
        UClassProduto.AtualizarTabelaProdXMLImportado(DMEmpresa.fdqryPESQUISA_EMPRESAEMP_CNPJ.AsString,
                                                      DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEMTREI_PRODUTO_DETINADO.AsString,
                                                      DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEMTREI_PRODUTO.AsInteger,
                                                      DMTransfEstoque.fdtrnsTransfEstoque);

        DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEM.Next;
      end;
    finally
      DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEM.EnableControls;
      TGlobal.GetInstance.EmpId := vEmpresa;
    end;
  end;
end;


// Itens
procedure AbrirQueryListaItens(pAberturaItem: TParametro);
begin
  DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEM.Close();
  DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEM.ParamByName('trei_transf_estoque').AsInteger := pAberturaItem.pInteger01;
  DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEM.Open();
end;

procedure FecharQueryListaItens();
begin
   DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEM.Close;
end;

procedure FinalizarCadastroItem(Botao, Acao: string);
var
  mensagem: string;
  vPedidoID, vDescPedido: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vPedidoID   := DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_ID.AsString;
    vDescPedido := 'Item: ' + DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEMTREI_SEQUENCIA.AsString;
    if (Acao = 'V') or (Acao = 'A') or (Acao = 'I') then
    begin
      // Calcular totais Bordero
      if (DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEM.State in [dsEdit, dsInsert]) then
        DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEM.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Nota Fiscal
      DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEM.Delete;
    end;
    // Auditar se Estiver Alterando OS e Ação do Item for diferente de Visualizar
    if (vAcaoManutencao = 'A') and (Acao <> 'V') then
    begin
      QryItemNovo := DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEM;
      UClassAuditoria.AuditarQuery('TB_TRANSF_ESTOQUE_ITEM', 'TRANSF ESTOQUE ITEM', vPedidoID, vDescPedido, Acao, getNow, QryItemAnterior, QryItemNovo, DMTransfEstoque.fdtrnsTransfEstoque, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEM.State in [dsEdit, dsInsert]) then
      DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEM.Cancel;
  end;
  DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEM.Close;
end;

procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
begin
  DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEM.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryItem(pAbertura);

    // 2 - Incluir o novo registro
    DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEM.Insert;

    // 3 - Buscar o ultimo sequencial
    DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEMTREI_EMPRESA.AsInteger           := TGlobal.GetInstance.EmpId;
    DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEMTREI_TRANSF_ESTOQUE.AsInteger    := pAbertura.pInteger01;
    DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEMTREI_SEQUENCIA.AsInteger         := UClassTransfEstoque.SequencialTransfItem(pAbertura.pInteger01);
    DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEMTREI_EMPRESA_DESTINADA.AsInteger := pAbertura.pInteger03;
    DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEMTREI_QUANTIDADE.AsCurrency       := 0;

   end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEM.Edit;

    // Copiar Query para Auditar
    QryItemAnterior := TFDQuery.Create(nil);
    QryItemAnterior.Connection := DMBase.fdconBase;
    QryItemAnterior.Transaction := DMTransfEstoque.fdtrnsTransfEstoque;
    QryItemAnterior.Close;
    QryItemAnterior.SQL.Clear;
    QryItemAnterior.SQL.Text := DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEM.SQL.Text;
    QryItemAnterior.ParamByName('trei_transf_estoque').AsInteger := pAbertura.pInteger01;
    QryItemAnterior.ParamByName('trei_sequencia').AsInteger      := pAbertura.pInteger02;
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
  DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEM.Close;
  DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEM.ParamByName('trei_transf_estoque').AsInteger := pAbertura.pInteger01;
  DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEM.ParamByName('trei_sequencia').AsInteger      := pAbertura.pInteger02;
  DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEM.Open;
end;

function SequencialTransfItem(pTransf: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection  := DMBase.fdconBase;
    Query.Transaction := DMTransfEstoque.fdtrnsTransfEstoque;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_transf_estoque_item.trei_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_transf_estoque_item                                                   ');
    Query.SQL.Add('where                                                                         ');
    Query.SQL.Add('  (tb_transf_estoque_item.trei_transf_estoque = :trei_transf_estoque)         ');
    Query.ParamByName('trei_transf_estoque').AsInteger := pTransf;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure ExcluirTransfItem(pTransf: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMTransfEstoque.fdtrnsTransfEstoque;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_transf_estoque_item                ');
    Query.SQL.Add(' where                                             ');
    Query.SQL.Add('      (trei_transf_estoque = :trei_transf_estoque) ');
    Query.ParamByName('trei_transf_estoque').AsInteger := pTransf;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarProdutoEquivalente(pEmitente, pProduto: String; pTransacao: TFDTransaction): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                  ');
    Query.SQL.Add('    coalesce(tb_prod_xml_importado.pxi_cod_prod_emit, 0) as pxi_produto ');
    Query.SQL.Add('from tb_prod_xml_importado                                              ');
    Query.SQL.Add('   left outer join tb_produto on (tb_prod_xml_importado.pxi_empresa = tb_produto.prd_empresa) and (tb_prod_xml_importado.pxi_produto = tb_produto.prd_id) ');
    Query.SQL.Add('where                                                                   ');
    Query.SQL.Add('      (tb_prod_xml_importado.pxi_empresa = :pxi_empresa)                ');
    Query.SQL.Add('   and                                                                  ');
    Query.SQL.Add('      (tb_prod_xml_importado.pxi_emitente = :pxi_emitente)              ');
    Query.SQL.Add('   and                                                                  ');
    Query.SQL.Add('      (tb_prod_xml_importado.pxi_produto = :pxi_cod_prod_emit)          ');
    Query.SQL.Add('   and                                                                  ');
    Query.SQL.Add('      (tb_produto.prd_status <> ''I'')                                  ');
    Query.ParamByName('pxi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pxi_emitente').AsString := pEmitente;
    Query.ParamByName('pxi_cod_prod_emit').AsString := pProduto;
    Query.Open();
    Result := StrToIntDef(Query.FieldByName('pxi_produto').AsString, 0);
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarDadosProdutoOutEmp(pEmpresa, pProdutoId: Integer): TProduto;
var
  Query: TFDQuery;
  vProduto: TProduto;
begin
  vProduto := TProduto.Create;
  Query := TFDQuery.Create(nil);
  try
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMTransfEstoque.fdtrnsTransfEstoque;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('select                                                    ');
      Query.SQL.Add('    tb_produto.prd_empresa,                               ');
      Query.SQL.Add('    tb_produto.prd_id,                                    ');
      Query.SQL.Add('    tb_produto.prd_descricao,                             ');
      Query.SQL.Add('    tb_produto.prd_status                                 ');
      Query.SQL.Add('from tb_produto                                           ');
      Query.SQL.Add('where                                                     ');
      Query.SQL.Add('      (tb_produto.prd_empresa = :prd_empresa)             ');
      Query.SQL.Add('   and (tb_produto.prd_id = :prd_id)                      ');
      Query.ParamByName('prd_empresa').AsInteger := pEmpresa;
      Query.ParamByName('prd_id').AsInteger := pProdutoId;
      Query.Open;
      if (Query.RecordCount > 0) then
      begin
        vProduto.PrdID                 :=   Query.FieldByName('prd_id').AsInteger;
        vProduto.PrdDescricao          :=   Query.FieldByName('prd_descricao').AsString;
        vProduto.PrdStatus             :=   Query.FieldByName('prd_status').AsString;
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

function RetornarQueryPesquisaProdOutEmpresa(pEmpresa: Integer): TFDQuery;
begin
  DMTransfEstoque.fdqryPESQUISA_PRODUTO_ESTOQUE.ParamByName('prd_empresa').AsInteger := pEmpresa;
  DMTransfEstoque.fdqryPESQUISA_PRODUTO_ESTOQUE.ParamByName('Estoque').AsString := 'R';
  Result := DMTransfEstoque.fdqryPESQUISA_PRODUTO_ESTOQUE;
end;

procedure ImportarProdutos(pGrupo, pMarca,  pOpcaoEstoque, pOpcaoQtde: Integer);
var
  vParametroAbertura: TParametro;
  vQtde: Currency;
  Query: TFDQuery;
  vProdutoId: Integer;
  vEmpresa: Integer;
begin
  vEmpresa := TGlobal.GetInstance.EmpId;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMTransfEstoque.fdtrnsTransfEstoque;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                  ');
    Query.SQL.Add('     tb_produto.prd_id,                                  ');
    Query.SQL.Add('     tb_produto.prd_descricao,                           ');
    Query.SQL.Add('    (select first 1 tb_prod_codigo_barras.prdc_cod_barras from tb_prod_codigo_barras   ');
    Query.SQL.Add('            where (tb_prod_codigo_barras.prdc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')                  ');
    Query.SQL.Add('               and (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)            ');
    Query.SQL.Add('               and (tb_prod_codigo_barras.prdc_principal =  ''S'')) as prd_cod_barras, ');
    Query.SQL.Add('     (select coalesce (produto_estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.prd_id, current_date) ) as estoque_produto ');
    Query.SQL.Add(' from tb_produto                                        ');
    Query.SQL.Add(' where                                                  ');
    Query.SQL.Add('       (tb_produto.prd_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')  and                                                 ');
    Query.SQL.Add('       (tb_produto.prd_status <> ''I'')  and                                                 ');
    Query.SQL.Add('       (tb_produto.prd_tipo_produto <> ''S'') ');

    if (pGrupo > 0) then
      Query.SQL.Add('       and (tb_produto.prd_grupo = ' + IntToStr(pGrupo) + ')');
    if (pMarca > 0) then
      Query.SQL.Add('       and (tb_produto.prd_marca = ' + IntToStr(pMarca) + ')');

    if (pOpcaoEstoque = 1) then  // 0 - Todos  1 - Estoque Positivo
    begin
      Query.SQL.Add('       and ((select coalesce (produto_estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.prd_id, current_date) ) > 0) ')
    end;

    Query.SQL.Add(' order by prd_descricao ');
    Query.Open();

    // Preencher Parametro Abertura para Abrir Query Item
    vParametroAbertura.pInteger01 := DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_ID.AsInteger;
    vParametroAbertura.pInteger02 := 0;
    vParametroAbertura.pInteger03 := DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_EMPRESA_DESTINADA.AsInteger;
    Query.First;
    while not(Query.Eof) do
    begin
        // Incluir Item Pedido de Compra
      UClassTransfEstoque.IniciarCadastroItem('I', vParametroAbertura);

      DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEMTREI_PRODUTO.AsInteger         := Query.FieldByName('prd_id').AsInteger;
      if (pOpcaoQtde = 0) then // 0 - LOJA  1 - DEPOSITO
        DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEMTREI_QUANTIDADE.AsFloat        := 0
      else
        DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEMTREI_QUANTIDADE.AsFloat        := Query.FieldByName('estoque_produto').AsCurrency;

      // preencher Produto Equivalente se existir
      vProdutoId := UClassTransfEstoque.RetornarProdutoEquivalente(DMEmpresa.fdqryPESQUISA_EMPRESAEMP_CNPJ.AsString,
                                                                   DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEMTREI_PRODUTO.AsString,
                                                                   DMTransfEstoque.fdtrnsTransfEstoque);
      // Buscar por codigo barras
      TGlobal.GetInstance.EmpId := DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_EMPRESA_DESTINADA.AsInteger;
      try
        if not(vProdutoId > 0) and (Query.FieldByName('prd_cod_barras').AsString <> EmptyStr) then
        begin
          vProdutoId := UClassProduto.RetonarProdutoCodBarras(Trim(Query.FieldByName('prd_cod_barras').AsString)).PrdcProduto;
        end;
        if not(vProdutoId > 0) then
        begin
          vProdutoId := UClassProduto.RetornarProdutoMesmaDescricao(TGlobal.GetInstance.GetInstance.EmpId,
                                                                    Trim(Query.FieldByName('prd_descricao').AsString),
                                                                    DMTransfEstoque.fdtrnsTransfEstoque);
        end;
        if (vProdutoId > 0) then
        begin
          DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEMTREI_PRODUTO_DETINADO.AsInteger := vProdutoId;
        end;
      finally
        TGlobal.GetInstance.EmpId := vEmpresa;
      end;

      UClassTransfEstoque.FinalizarCadastroItem('CON', 'I');
      Query.Next;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryImpressaoTransferencia(pId: Integer);
begin
  DMTransfEstoque.fdqryREL_TRANS.Close;
  DMTransfEstoque.fdqryREL_TRANS.ParamByName('trei_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMTransfEstoque.fdqryREL_TRANS.ParamByName('trei_transf_estoque').AsInteger := pId;
  DMTransfEstoque.fdqryREL_TRANS.Open;
end;

end.
