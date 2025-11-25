unit UClassOrdemProducao;

interface

uses UClassGlobal, db, FireDAC.Comp.Client, UDMBase, System.SysUtils, Vcl.Controls,
  UClassMovimentoConta, UClassPlanoContas, UDMPlanoContas;

  procedure AbrirQuery(pAbertura: TParametro);
  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FiltrarQueryOP(pStatus, pCodigo, pColaborador, pProduto, pTipoData: string; pDataInicial, pDataFinal: TDate);

  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure CalcularValorOrdemProducao(pAcao: string);
  procedure MovimentarEstoqueProdutoAcabado(pAcao : string);
  procedure MovimentarEstoqueMatPrima(pAcao : string);

  procedure LancarMovimentacaoPlanoContas();
  procedure AbrirQueryMovPlanoContas();
  procedure FecharQueryMovPlanoContas();

  procedure AbrirQueryListaItens(pAbertura: TParametro);
  procedure FecharQueryListaItens();

  // Envasamento
  procedure AbrirQueryEnvasamento(pAbertura: TParametro);
  procedure AbrirQueryEnvasamentoOPAutomatica(pOrdem: Integer);
  procedure FecharQueryEnvasamentoOPAutomatica();
  procedure AbrirQueryOPAutomatica(pOrdem: Integer);
  procedure FecharQueryOPAutomatica();
  procedure FecharQueryEnvasamento();
  procedure AbrirQueryEtiquetaEnvasamento(pProduto, pOrdemProducao: Integer);
  procedure FecharQueryEtiquetaEnvasamento();

  procedure AbrirQueryListaEnvasamento(pProduto, pOrdemProducao: Integer);
  procedure FecharQueryListaEnvasamento();
  procedure IniciarCadastroEnvasamentoOP(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastroEnvasamentoOP(Botao, Acao: string);
  function SequencialEnvasamento(pEnvasamento: Integer): Integer;
  procedure IncluirProdutosComposicaoEnvasamento();
  procedure CalcularQtdEnvasamento(pAcao: string);

  // Lote
  function SequencialOPLote(pProduto: Integer): Integer;

  function SequencialOPItens(pOP: Integer): Integer;
  function SequencialOPEItens(pOP: Integer): Integer;
  procedure AbrirQueryItem(pAbertura: TParametro);
  procedure AbrirQueryEnvasaItem(pAbertura: TParametro);
  procedure AbrirQueryListaEnvasaItem(pAbertura: TParametro);
  procedure FecharQueryListaEnvasaItem;
  procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
  procedure IniciarCadastroEnvasaItem(Acao: string; pAbertura: TParametro);

  procedure FinalizarCadastroItem(Botao, Acao: string);
  procedure FinalizarCadastroEnvasaItem(Botao, Acao: string);
  procedure IncluirProdutosComposicao();


  procedure AbrirQueryImpressao(pOrigem: string; pIdOrigem: Integer);
  procedure AbrirQueryImpressaoItens(pIdOrdemProducao: Integer);
  procedure FecharQueryImpressao();
  procedure FecharQueryImpressaoItens();
  procedure CalcularValorOpItem;
  procedure ImprimirOrdemProducao(pOP: integer);

  //Relatorios
  procedure AbrirQueryRelOrdemProducaoSintetico(pTipo: string; pDataInicial, pDataFinal: TDate);
  procedure FecharQueryRelOrdemProducaoSintetico();

var
  vAcaoManutencao: string;
  QryAnterior, QryNovo: TFDQuery;
  vNotaFiscal: Integer;
  QryItemAnterior, QryItemNovo: TFDQuery;


implementation

uses UDMOrdemProducao, UClassAuditoria, UClassProduto, UDMProduto;


procedure AbrirQueryLista();
begin
  DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO.Close;
  DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO.ParamByName('op_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//  DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO.ParamByName('op_dt_emissao').AsDate := getDate;
  DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO.Open();
end;

procedure FecharQueryLista();
begin
  DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO.Close;
end;

procedure FiltrarQueryOP(pStatus, pCodigo, pColaborador, pProduto, pTipoData: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO);
  DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO.SQL.Clear;
  DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO.SQL.Add(SqlPadrao);
  DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO.SQL.Add(' where (tb_ordem_producao.op_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  //Status
  if (pStatus <> EmptyStr) then
    DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO.SQL.Add(' and (tb_ordem_producao.op_status = ' + QuotedStr(pStatus) + ')' );

  //Código
  if (pCodigo <> EmptyStr) then
    DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO.SQL.Add(' and (tb_ordem_producao.op_id = ' + pCodigo + ')' );

  //Cólaborador
  if (pColaborador <> EmptyStr) then
    DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO.SQL.Add(' and (tb_ordem_producao.op_colaborador = ' + pColaborador + ')' );

  //Data Emissao
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) and (pTipoData = 'EMISSAO') then
    DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO.SQL.Add(' and (tb_ordem_producao.op_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  //Data Producao
  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) and (pTipoData = 'PRODUCAO') then
    DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO.SQL.Add(' and (tb_ordem_producao.op_dt_producao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  // Producao
  if (pProduto <> EmptyStr) then
    DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO.SQL.Add(' and (tb_ordem_producao.op_produto = ' + pProduto + ')' );

  DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO.SQL.Add(' order by tb_ordem_producao.op_id desc');
  DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  //   Abrir Query Lista Itens por casa dos campos calculados
  UClassOrdemProducao.AbrirQueryListaItens(pAbertura);

  // Abrir Query para manutenção da Pedido
  DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO.Close;
  DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO.ParamByName('op_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO.ParamByName('op_id').AsInteger := pAbertura.pInteger01;
  DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO.Open;
end;

procedure AbrirQueryOPAutomatica(pOrdem: Integer);
begin
  DMOrdemProducao.fdqryLISTA_OP_AUTOMATICA.Close;
  DMOrdemProducao.fdqryLISTA_OP_AUTOMATICA.ParamByName('op_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemProducao.fdqryLISTA_OP_AUTOMATICA.ParamByName('op_id').AsInteger      := pOrdem;
  DMOrdemProducao.fdqryLISTA_OP_AUTOMATICA.Open;
end;

procedure FecharQueryOPAutomatica();
begin
  DMOrdemProducao.fdqryLISTA_OP_AUTOMATICA.Close;
end;

procedure AbrirQueryEnvasamento(pAbertura: TParametro);
begin
  DMOrdemProducao.fdqryTB_ENVASAMENTO.Close;
  DMOrdemProducao.fdqryTB_ENVASAMENTO.ParamByName('ope_empresa').AsInteger        := TGlobal.GetInstance.EmpId;
  DMOrdemProducao.fdqryTB_ENVASAMENTO.ParamByName('ope_ordem_producao').AsInteger := pAbertura.pInteger01;
  DMOrdemProducao.fdqryTB_ENVASAMENTO.ParamByName('ope_sequencia').AsInteger      := pAbertura.pInteger02;
  DMOrdemProducao.fdqryTB_ENVASAMENTO.Open;
end;

procedure AbrirQueryEnvasamentoOPAutomatica(pOrdem: Integer);
begin
  DMOrdemProducao.fdqryLISTA_ENVASAMENTO_OP_AUTOMATICA.Close;
  DMOrdemProducao.fdqryLISTA_ENVASAMENTO_OP_AUTOMATICA.ParamByName('ope_empresa').AsInteger        := TGlobal.GetInstance.EmpId;
  DMOrdemProducao.fdqryLISTA_ENVASAMENTO_OP_AUTOMATICA.ParamByName('ope_ordem_producao').AsInteger := pOrdem;
  DMOrdemProducao.fdqryLISTA_ENVASAMENTO_OP_AUTOMATICA.Open;
end;

procedure FecharQueryEtiquetaEnvasamento();
begin
  DMOrdemProducao.fdqryETIQUETA_ENVASAMENTO.Close;
end;

procedure FecharQueryEnvasamento();
begin
  DMOrdemProducao.fdqryTB_ENVASAMENTO.Close;
end;

procedure FecharQueryEnvasamentoOPAutomatica();
begin
  DMOrdemProducao.fdqryLISTA_ENVASAMENTO_OP_AUTOMATICA.Close;
end;

procedure FecharQueryListaEnvasamento();
begin
  DMOrdemProducao.fdqryLISTA_ENVASAMENTO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMOrdemProducao.fdtrnsOrdemProducao.StartTransaction;
  DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO.Close;
  vAcaoManutencao := Acao;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    UClassOrdemProducao.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_ORDEM_PRODUCAO');

    // 4 - Preecher os campos chave
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_USUARIO.asinteger   := TGlobal.GetInstance.UsuId;
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_STATUS.AsString     := 'A';
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ORIGEM.AsString     := pAbertura.pString01;
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID_ORIGEM.AsInteger := pAbertura.pInteger02;
//    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_QTDE_PRODUTOS.AsInteger := 0;

    // 5 - Aplicar um commit não cíclico
    if (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO.State in [dsEdit, dsInsert]) then
      DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO.Post;
    if (DMOrdemProducao.fdtrnsOrdemProducao.Active) then
      DMOrdemProducao.fdtrnsOrdemProducao.CommitRetaining;

    //   Abrir Query Lista Itens e composição de produtos novamente para utilizar a Id da capa
    pAbertura.pInteger01 := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsInteger;
    UClassOrdemProducao.AbrirQueryListaItens(pAbertura);

    // 6 - Colocar o dataset em modo de edição
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO.Edit;
  end;

  if (Acao = 'A') or (Acao = 'P')then
  begin
    // 1 - Abrir o dataset
    UClassOrdemProducao.AbrirQuery(pAbertura);

    UClassOrdemProducao.AbrirQueryListaEnvasamento(DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_PRODUTO.AsInteger, DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsInteger);

    // 2 - Colocar o dataset em modo de edição
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMOrdemProducao.fdtrnsOrdemProducao;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO.SQL.Text;
    QryAnterior.ParamByName('op_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('op_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassOrdemProducao.AbrirQuery(pAbertura);
    UClassOrdemProducao.AbrirQueryListaEnvasamento(DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_PRODUTO.AsInteger, DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsInteger);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vStatusNF: string;
  vAudID, vAudDescricao: string;     // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vAudID        := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsString;
    vAudDescricao := 'FICHA PRODUCAO : ' + DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (Acao <> 'V') then
      begin
        UClassOrdemProducao.CalcularValorOrdemProducao(Acao);

        // Exclui movimentos se já existirem
        UClassProduto.ExcluirMovimentacaoEstoque('ORD.PROD', DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsInteger, 0, DMOrdemProducao.fdtrnsOrdemProducao);
        UClassProduto.ExcluirMovimentacaoEstoqueNF('ORD.PROD',
                                                   DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsInteger,
                                                   0,
                                                   DMOrdemProducao.fdtrnsOrdemProducao);

        //DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_STATUS.AsString := 'A';

        if (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_DT_PRODUCAO.AsDateTime > 0) and (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_STATUS.AsString <> 'E') then
        begin
          DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_STATUS.AsString := 'P';
          // Movimentar Estoque Materia Prima
          UClassOrdemProducao.MovimentarEstoqueMatPrima('P');
          // Movimentar Estoque Produto Acabado
          UClassOrdemProducao.MovimentarEstoqueProdutoAcabado('P');
          // Lançar mov plano contas
          UClassOrdemProducao.LancarMovimentacaoPlanoContas();
        end;
      end;
      // Gravar Nota Fiscal
      if (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO.State in [dsEdit, dsInsert]) then
        DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO.Post;
    end
    else
    if (Acao = 'C') then
    begin
      // Cancelar Movimentação de Estoque
      if (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_STATUS.AsString = 'P') then
      begin
        // Movimentar Estoque Materia Prima
        UClassOrdemProducao.MovimentarEstoqueMatPrima(Acao);
        // Movimentar Estoque Produto Acabado
        UClassOrdemProducao.MovimentarEstoqueProdutoAcabado(Acao);

        UClassMovimentoConta.CancelarMovimentacaoConta('ORD.PROD', DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsInteger, DMOrdemProducao.fdtrnsOrdemProducao);
      end;
      // Cancelando o pedido
      DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO.Edit;
      DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_STATUS.AsString := 'C';
      DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO.Post;
    end
    else
    if (Acao = 'P') then
    begin
      UClassOrdemProducao.CalcularValorOrdemProducao(Acao);

      DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO.Edit;

      if (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_STATUS.AsString = 'A') then
      begin
        DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_STATUS.AsString := 'E';
        DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_DT_PRODUCAO.AsDateTime := getDate;
        // Movimentar Estoque Materia Prima
        UClassOrdemProducao.MovimentarEstoqueMatPrima(Acao);            // Essa linha era mais abaixo, Foi passada para cá porque a Tecmar quis que ao Salvar a OS já baixasse Mat. Prima.
      end
      else
      if (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_STATUS.AsString = 'E') then
      begin
        DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_STATUS.AsString := 'P';
        DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_DT_PRODUCAO.AsDateTime := getDate;
        // Movimentar Estoque
        //         // Movimentar Estoque Materia Prima
        //        UClassOrdemProducao.MovimentarEstoqueMatPrima(Acao);       // Esse é o lugar original desta linha. Foi passada mais para cima porque a Tecmar quis que ao Salvar a OS já baixasse Mat. Prima.
        // Movimentar Estoque Produto Acabado
        UClassOrdemProducao.MovimentarEstoqueProdutoAcabado(Acao);
        // Lançar mov plano contas
        UClassOrdemProducao.LancarMovimentacaoPlanoContas();
      end;
      DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Pedido de venda
//      UClassFichaProducao.ExcluirFichaProducaoItem(DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_ID.AsInteger);
      DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if Acao = 'P' then Acao := 'A';
      QryNovo := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO;
      UClassAuditoria.AuditarQuery('TB_ORDEM_PRODUCAO', 'ORDEM PRODUCAO', vAudID, vAudDescricao, Acao, getNow, QryAnterior, QryNovo, DMOrdemProducao.fdtrnsOrdemProducao, TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMOrdemProducao.fdtrnsOrdemProducao.Active) then
      DMOrdemProducao.fdtrnsOrdemProducao.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      if (not(DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO.Active)) then
        Exit;
      DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO.Delete;
      if (DMOrdemProducao.fdtrnsOrdemProducao.Active) then
        DMOrdemProducao.fdtrnsOrdemProducao.Commit;
    end
    else
    begin
      if (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO.State in [dsEdit]) then
        DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO.Cancel;
      if (DMOrdemProducao.fdtrnsOrdemProducao.Active) then
        DMOrdemProducao.fdtrnsOrdemProducao.Rollback;
    end;
  end;
  // Fechar Query Manutenção Nota Fiscal
  DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO.Close;
  // Fechar Query Lista Itens
  UClassOrdemProducao.FecharQueryListaItens;

  UClassOrdemProducao.FecharQueryListaEnvasamento;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure CalcularValorOrdemProducao(pAcao: string);
begin
  if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'P') then
  begin
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOCalcFields(DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO);
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_VALOR_TOTAL.AsCurrency := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOFC_VALOR_TOTAL.AsCurrency;
  end;
end;

procedure CalcularQtdEnvasamento(pAcao: string);
begin
  if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'P') then
  begin
    DMOrdemProducao.fdqryTB_ENVASAMENTOCalcFields(DMOrdemProducao.fdqryTB_ENVASAMENTO);
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_QTD_TOTAL_ENVASADO.AsFloat := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOFC_QTD_ENVASADA.AsFloat;
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_RESTANTE_A_ENVASAR.AsFloat := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_QUANTIDADE.AsFloat - DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOFC_QTD_ENVASADA.AsFloat;
  end;
end;

function SequencialOPItens(pOP: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrdemProducao.fdtrnsOrdemProducao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_ordem_producao_item.opi_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_ordem_producao_item                                                  ');
    Query.SQL.Add('where                                                                        ');
    Query.SQL.Add('  (tb_ordem_producao_item.opi_empresa = :opi_empresa) and                    ');
    Query.SQL.Add('  (tb_ordem_producao_item.opi_ordem_producao = :opi_ordem_producao)          ');
    Query.ParamByName('opi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('opi_ordem_producao').AsInteger := pOP;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

function SequencialOPEItens(pOP: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrdemProducao.fdtrnsOrdemProducao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_ordem_prod_envasa_item.opei_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_ordem_prod_envasa_item                                                   ');
    Query.SQL.Add('where                                                                            ');
    Query.SQL.Add('  (tb_ordem_prod_envasa_item.opei_empresa = :opei_empresa) and                   ');
    Query.SQL.Add('  (tb_ordem_prod_envasa_item.opei_ordem_producao = :opei_ordem_producao)         ');
    Query.ParamByName('opei_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('opei_ordem_producao').AsInteger := pOP;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

function SequencialOPLote(pProduto: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrdemProducao.fdtrnsOrdemProducao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_ordem_producao.op_seq_lote), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_ordem_producao                                                ');
    Query.SQL.Add('where                                                                 ');
    Query.SQL.Add('  (tb_ordem_producao.op_empresa = :op_empresa) and                    ');
    Query.SQL.Add('  (tb_ordem_producao.op_produto = :op_produto)                        ');
    Query.ParamByName('op_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('op_produto').AsInteger := pProduto;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

function SequencialEnvasamento(pEnvasamento: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrdemProducao.fdtrnsOrdemProducao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_ordem_producao_envasamento.ope_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_ordem_producao_envasamento                                                  ');
    Query.SQL.Add('where                                                                               ');
    Query.SQL.Add('  (tb_ordem_producao_envasamento.ope_empresa = :ope_empresa) and                    ');
    Query.SQL.Add('  (tb_ordem_producao_envasamento.ope_ordem_producao = :ope_ordem_producao)          ');
    Query.ParamByName('ope_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ope_ordem_producao').AsInteger := pEnvasamento;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;


procedure AbrirQueryListaItens(pAbertura: TParametro);
begin
  DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO_ITEM.Close;
  DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO_ITEM.ParamByName('opi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO_ITEM.ParamByName('opi_ordem_producao').AsInteger := pAbertura.pInteger01;
  DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO_ITEM.Open;
end;

procedure FecharQueryListaItens();
begin
  DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO_ITEM.Close;
end;

procedure AbrirQueryListaEnvasamento(pProduto, pOrdemProducao: Integer);
begin
  DMOrdemProducao.fdqryLISTA_ENVASAMENTO.Close;
  DMOrdemProducao.fdqryLISTA_ENVASAMENTO.ParamByName('ope_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemProducao.fdqryLISTA_ENVASAMENTO.ParamByName('ope_produto').AsInteger := pProduto;
  DMOrdemProducao.fdqryLISTA_ENVASAMENTO.ParamByName('ope_ordem_producao').AsInteger := pOrdemProducao;
  DMOrdemProducao.fdqryLISTA_ENVASAMENTO.Open;
end;

procedure AbrirQueryEtiquetaEnvasamento(pProduto, pOrdemProducao: Integer);
begin
  DMOrdemProducao.fdqryETIQUETA_ENVASAMENTO.Close;
  DMOrdemProducao.fdqryETIQUETA_ENVASAMENTO.ParamByName('ope_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemProducao.fdqryETIQUETA_ENVASAMENTO.ParamByName('ope_produto').AsInteger := pProduto;
  DMOrdemProducao.fdqryETIQUETA_ENVASAMENTO.ParamByName('ope_ordem_producao').AsInteger := pOrdemProducao;
  DMOrdemProducao.fdqryETIQUETA_ENVASAMENTO.Open;
end;


procedure AbrirQueryItem(pAbertura: TParametro);
begin
  // Abrir Query para manutenção da Pedido
  DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEM.Close;
  DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEM.ParamByName('opi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEM.ParamByName('opi_ordem_producao').AsInteger := pAbertura.pInteger01;
  DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEM.ParamByName('opi_sequencia').AsInteger := pAbertura.pInteger02;
  DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEM.Open;
end;

procedure AbrirQueryEnvasaItem(pAbertura: TParametro);
begin
  DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEM.Close;
  DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEM.ParamByName('opei_empresa').AsInteger        := TGlobal.GetInstance.EmpId;
  DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEM.ParamByName('opei_ordem_producao').AsInteger := pAbertura.pInteger01;
  DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEM.ParamByName('opei_sequencia').AsInteger      := pAbertura.pInteger02;
  DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEM.Open;
end;

procedure AbrirQueryListaEnvasaItem(pAbertura: TParametro);
begin
  DMOrdemProducao.fdqryLISTA_ORDEM_PROD_ENVASA_ITEM.Close;
  DMOrdemProducao.fdqryLISTA_ORDEM_PROD_ENVASA_ITEM.ParamByName('opei_empresa').AsInteger        := TGlobal.GetInstance.EmpId;
  DMOrdemProducao.fdqryLISTA_ORDEM_PROD_ENVASA_ITEM.ParamByName('opei_ordem_producao').AsInteger := pAbertura.pInteger01;
  DMOrdemProducao.fdqryLISTA_ORDEM_PROD_ENVASA_ITEM.ParamByName('opei_produto').AsInteger        := pAbertura.pInteger02;
  DMOrdemProducao.fdqryLISTA_ORDEM_PROD_ENVASA_ITEM.Open;
end;

procedure FecharQueryListaEnvasaItem();
begin
  DMOrdemProducao.fdqryLISTA_ORDEM_PROD_ENVASA_ITEM.Close;
end;

procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
begin
  DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEM.Close;
  vAcaoManutencao := Acao;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    UClassOrdemProducao.AbrirQueryItem(pAbertura);

    // 2 - Incluir o novo registro
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEM.Insert;

    // 3 - Buscar o ultimo sequencial
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEMOPI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEMOPI_ORDEM_PRODUCAO.AsInteger := pAbertura.pInteger01;
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEMOPI_SEQUENCIA.AsInteger := UClassOrdemProducao.SequencialOPItens(pAbertura.pInteger01);

    // 4 - Preecher os campos chave
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEMOPI_DT_EMISSAO.AsDateTime     := getDate;
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEMOPI_QUANTIDADE.AsCurrency     := 0;
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEMOPI_VALOR_UNITARIO.AsCurrency := 0;
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEMOPI_VALOR_TOTAL.AsCurrency    := 0;

    // 6 - Colocar o dataset em modo de edição
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEM.Edit;
  end;

  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    UClassOrdemProducao.AbrirQueryItem(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEM.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMOrdemProducao.fdtrnsOrdemProducao;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEM.SQL.Text;
    QryAnterior.ParamByName('opi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('opi_ordem_producao').AsInteger := pAbertura.pInteger01;
    QryAnterior.ParamByName('opi_sequencia').AsInteger := pAbertura.pInteger02;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassOrdemProducao.AbrirQueryItem(pAbertura);
  end;
end;

procedure IniciarCadastroEnvasaItem(Acao: string; pAbertura: TParametro);
begin
  DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEM.Close;
  vAcaoManutencao := Acao;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    UClassOrdemProducao.AbrirQueryEnvasaItem(pAbertura);

    // 2 - Incluir o novo registro
    DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEM.Insert;

    // 3 - Buscar o ultimo sequencial
    DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_EMPRESA.AsInteger        := TGlobal.GetInstance.EmpId;
    DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_ORDEM_PRODUCAO.AsInteger := pAbertura.pInteger01;
    DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_SEQUENCIA.AsInteger      := UClassOrdemProducao.SequencialOPEItens(pAbertura.pInteger01);

    // 4 - Preecher os campos chave
    DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_DT_EMISSAO.AsDateTime     := getDate;
    DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_QUANTIDADE.AsCurrency     := 0;
    DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_VALOR_UNITARIO.AsCurrency := 0;
    DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_VALOR_TOTAL.AsCurrency    := 0;

    // 6 - Colocar o dataset em modo de edição
    DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEM.Edit;
  end;

  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    UClassOrdemProducao.AbrirQueryEnvasaItem(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEM.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMOrdemProducao.fdtrnsOrdemProducao;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEM.SQL.Text;
    QryAnterior.ParamByName('opei_empresa').AsInteger        := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('opei_ordem_producao').AsInteger := pAbertura.pInteger01;
    QryAnterior.ParamByName('opei_sequencia').AsInteger      := pAbertura.pInteger02;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassOrdemProducao.AbrirQueryEnvasaItem(pAbertura);
  end;
end;

procedure FinalizarCadastroItem(Botao, Acao: string);
var
  mensagem: string;
  vStatusNF: string;
  vAudID, vAudDescricao: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vAudID   := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsString;
    vAudDescricao := 'FICHA PRODUCAO : ' + DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsString + ' ITEM: ' + DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEMOPI_PRODUTO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (Acao <> 'V') then
        UClassOrdemProducao.CalcularValorOpItem;
      // Gravar Nota Fiscal
      if (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEM.State in [dsEdit, dsInsert]) then
        DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEM.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Pedido de venda
//      UClassFichaProducao.ExcluirFichaProducaoItem(DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_ID.AsInteger);
      DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEM.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if Acao = 'F' then Acao := 'A';
      QryNovo := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEM;
      UClassAuditoria.AuditarQuery('TB_ORDEM_PRODUCAO', 'ORDEM PRODUCAO ITEM', vAudID, vAudDescricao, Acao, getNow, QryAnterior, QryNovo, DMOrdemProducao.fdtrnsOrdemProducao, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      if (not(DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEM.Active)) then
        Exit;
      // Excluir Pedido de venda
//      UClassFichaProducao.ExcluirFichaProducaoItem(DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_ID.AsInteger);
      DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEM.Delete;
    end
    else
    begin
      if (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEM.State in [dsEdit]) then
        DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEM.Cancel;
    end;
  end;
  // Fechar Query Manutenção Nota Fiscal
  DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEM.Close;
  // Fechar Query Itens
  // Fechar Query Lista Itens
//  UClassFichaProducao.FecharQueryListaItens;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure FinalizarCadastroEnvasaItem(Botao, Acao: string);
var
  mensagem: string;
  vStatusNF: string;
  vAudID, vAudDescricao: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vAudID   := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsString;
    vAudDescricao := 'FICHA PRODUCAO : ' + DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsString + ' ITEM: ' + DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_PRODUTO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (Acao <> 'V') then
        ////////////UClassOrdemProducao.CalcularValorOpItem;
      // Gravar Nota Fiscal
      if (DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEM.State in [dsEdit, dsInsert]) then
        DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEM.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Pedido de venda
//      UClassFichaProducao.ExcluirFichaProducaoItem(DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_ID.AsInteger);
      DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEM.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if Acao = 'F' then Acao := 'A';
      QryNovo := DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEM;
      UClassAuditoria.AuditarQuery('TB_ORDEM_PRODUCAO', 'ORDEM PRODUCAO ENVASA ITEM', vAudID, vAudDescricao, Acao, getNow, QryAnterior, QryNovo, DMOrdemProducao.fdtrnsOrdemProducao, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      if (not(DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEM.Active)) then
        Exit;
      // Excluir Pedido de venda
//      UClassFichaProducao.ExcluirFichaProducaoItem(DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_ID.AsInteger);
      DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEM.Delete;
    end
    else
    begin
      if (DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEM.State in [dsEdit]) then
        DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEM.Cancel;
    end;
  end;

  DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEM.Close;
  DMOrdemProducao.fdqryLISTA_ORDEM_PROD_ENVASA_ITEM.Refresh;

  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure IniciarCadastroEnvasamentoOP(Acao: string; pAbertura: TParametro);
begin
  DMOrdemProducao.fdqryTB_ENVASAMENTO.Close;
  vAcaoManutencao := Acao;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    //pAbertura.pInteger02 := 0;
    UClassOrdemProducao.AbrirQueryEnvasamento(pAbertura);
    // 2 - Incluir o novo registro
    DMOrdemProducao.fdqryTB_ENVASAMENTO.Insert;
    // 6 - Colocar o dataset em modo de edição

    DMOrdemProducao.fdqryTB_ENVASAMENTOOPE_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMOrdemProducao.fdqryTB_ENVASAMENTOOPE_ORDEM_PRODUCAO.AsInteger := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsInteger;
    DMOrdemProducao.fdqryTB_ENVASAMENTOOPE_SEQUENCIA.AsInteger := UClassOrdemProducao.SequencialEnvasamento(DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsInteger);

    // 4 - Preecher os campos chave
    DMOrdemProducao.fdqryTB_ENVASAMENTOOPE_DT_EMISSAO.AsDateTime := getDate;
    DMOrdemProducao.fdqryTB_ENVASAMENTOOPE_QUANTIDADE.AsCurrency := 0;
    DMOrdemProducao.fdqryTB_ENVASAMENTOOPE_PRODUTO.AsInteger     := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_PRODUTO.AsInteger; //pAbertura.pInteger02;
    DMOrdemProducao.fdqryTB_ENVASAMENTOOPE_LOTE.AsInteger        := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_SEQ_LOTE.AsInteger;

    DMOrdemProducao.fdqryTB_ENVASAMENTO.Edit;
  end;

  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    UClassOrdemProducao.AbrirQueryEnvasamento(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMOrdemProducao.fdqryTB_ENVASAMENTO.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMOrdemProducao.fdtrnsOrdemProducao;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMOrdemProducao.fdqryTB_ENVASAMENTO.SQL.Text;
    QryAnterior.ParamByName('ope_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('ope_ordem_producao').AsInteger := pAbertura.pInteger01;
    QryAnterior.ParamByName('ope_sequencia').AsInteger := pAbertura.pInteger02;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassOrdemProducao.AbrirQueryEnvasamento(pAbertura);
  end;
end;

procedure FinalizarCadastroEnvasamentoOP(Botao, Acao: string);
var
  mensagem: string;
  vStatusNF: string;
  vAudID, vAudDescricao: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vAudID   := DMOrdemProducao.fdqryTB_ENVASAMENTOOPE_SEQUENCIA.AsString;
    vAudDescricao := 'ENVASAMENTO : ' + DMOrdemProducao.fdqryTB_ENVASAMENTOOPE_SEQUENCIA.AsString + ' ITEM: ' + DMOrdemProducao.fdqryTB_ENVASAMENTOOPE_PRODUTO_ENVASAMENTO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (Acao <> 'V') then

      if (DMOrdemProducao.fdqryTB_ENVASAMENTO.State in [dsEdit, dsInsert]) then
        DMOrdemProducao.fdqryTB_ENVASAMENTO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMOrdemProducao.fdqryTB_ENVASAMENTO.Delete;
    end;

    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if Acao = 'F' then Acao := 'A';
      QryNovo := DMOrdemProducao.fdqryTB_ENVASAMENTO;
      UClassAuditoria.AuditarQuery('TB_ORDEM_PRODUCAO_ENVASAMENTO', 'ENVASAMENTO', vAudID, vAudDescricao, Acao, getNow, QryAnterior, QryNovo, DMOrdemProducao.fdtrnsOrdemProducao, TGlobal.GetInstance.UsuId);
    end;
  end;

  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      if (not(DMOrdemProducao.fdqryTB_ENVASAMENTO.Active)) then
        Exit;

      DMOrdemProducao.fdqryTB_ENVASAMENTO.Delete;
    end
    else
    begin
      if (DMOrdemProducao.fdqryTB_ENVASAMENTO.State in [dsEdit]) then
        DMOrdemProducao.fdqryTB_ENVASAMENTO.Cancel;
    end;
  end;

  DMOrdemProducao.fdqryTB_ENVASAMENTO.Close;

  DMOrdemProducao.fdqryLISTA_ORDEM_PROD_ENVASA_ITEM.Close;
  DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEM.Close;      // Jorginho

  DMOrdemProducao.fdtrnsOrdemProducao.CommitRetaining;

  UClassAuditoria.FecharQueryAuditoriaRegistro;

  //UClassOrdemProducao.AbrirQueryListaEnvasamento(DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_PRODUTO.AsInteger, DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsInteger);

  //DMOrdemProducao.fdqryLISTA_ENVASAMENTO.Post;
  DMOrdemProducao.fdqryLISTA_ENVASAMENTO.Refresh;
end;

procedure IncluirProdutosComposicao();
var
  Query: TFDQuery;
  vAberturaOpItem: TParametro;

  //Truncar : Double;
  //Arredondar: Double;

begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrdemProducao.fdtrnsOrdemProducao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                      ');
    Query.SQL.Add('     tb_produto_composicao.prdc_empresa,                     ');
    Query.SQL.Add('     tb_produto_composicao.prdc_produto,                     ');
    Query.SQL.Add('     tb_produto_composicao.prdc_materia_prima,               ');
    Query.SQL.Add('     tb_produto_composicao.prdc_quantidade,                  ');
    Query.SQL.Add('     tb_produto_composicao.prdc_dt_inicio,                   ');
    Query.SQL.Add('     tb_produto_composicao.prdc_unidade,                     ');
    Query.SQL.Add('     tb_produto_composicao.prdc_tipo_produto,                ');
    Query.SQL.Add('     tb_produto.prd_preco_venda                              ');
    Query.SQL.Add(' from tb_produto_composicao                                  ');
    Query.SQL.Add('     left outer join tb_produto on (tb_produto_composicao.prdc_empresa = tb_produto.prd_empresa) and (tb_produto_composicao.prdc_materia_prima = tb_produto.prd_id)');
    Query.SQL.Add(' where                                                       ');
    Query.SQL.Add('    (                                                        ');
    Query.SQL.Add('       (tb_produto_composicao.prdc_empresa = :prdc_empresa)  ');
    Query.SQL.Add('    and                                                      ');
    Query.SQL.Add('       (tb_produto_composicao.prdc_produto = :prdc_produto)  ');
    Query.SQL.Add('    )                                                        ');
    Query.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prdc_produto').AsInteger := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_PRODUTO.AsInteger;
    Query.Open;
    Query.First;
    while not(Query.Eof) do
    begin
      vAberturaOpItem.pInteger01 := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsInteger;;
      UClassOrdemProducao.IniciarCadastroItem('I', vAberturaOpItem);
      try
        DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEMOPI_PRODUTO.AsInteger         := Query.FieldByName('prdc_materia_prima').AsInteger;

        DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEMOPI_QUANTIDADE.AsCurrency     := Round(TGlobal.GetInstance.Arredondar((Query.FieldByName('prdc_quantidade').AsCurrency * DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_QUANTIDADE.AsCurrency), 6));

        // Testando para ver se resolverá para a Tecmar.
        //Truncar    := Trunc(DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEMOPI_QUANTIDADE.AsCurrency);
        //Arredondar := Round(DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEMOPI_QUANTIDADE.AsCurrency);

        DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEMOPI_VALOR_UNITARIO.AsCurrency := UClassProduto.RetornarCustoMedio(Query.FieldByName('prdc_materia_prima').AsInteger, getDate);
        DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEMOPI_UNIDADE.AsString          := Query.FieldByName('prdc_unidade').AsString;
        DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEMOPI_TIPO_PRODUTO.AsString     := Query.FieldByName('prdc_tipo_produto').AsString;
        UClassOrdemProducao.FinalizarCadastroItem('CON', 'I');
      except
        on E : Exception do
        begin
          UClassOrdemProducao.FinalizarCadastroItem('CAN', 'I');
          raise Exception.Create('Erro ai Gerar Item da O.P ' + e.Message);
        end;
      end;
      Query.Next;
    end;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

procedure IncluirProdutosComposicaoEnvasamento();
var
  Query: TFDQuery;
  vAberturaOpItem: TParametro;

  //Truncar : Double;
  //Arredondar: Double;

begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrdemProducao.fdtrnsOrdemProducao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                      ');
    Query.SQL.Add('     tb_produto_composicao.prdc_empresa,                     ');
    Query.SQL.Add('     tb_produto_composicao.prdc_produto,                     ');
    Query.SQL.Add('     tb_produto_composicao.prdc_materia_prima,               ');
    Query.SQL.Add('     tb_produto_composicao.prdc_quantidade,                  ');
    Query.SQL.Add('     tb_produto_composicao.prdc_dt_inicio,                   ');
    Query.SQL.Add('     tb_produto_composicao.prdc_unidade,                     ');
    Query.SQL.Add('     tb_produto_composicao.prdc_tipo_produto,                ');
    Query.SQL.Add('     tb_produto.prd_preco_venda                              ');
    Query.SQL.Add(' from tb_produto_composicao                                  ');
    Query.SQL.Add('     left outer join tb_produto on (tb_produto_composicao.prdc_empresa = tb_produto.prd_empresa) and (tb_produto_composicao.prdc_materia_prima = tb_produto.prd_id)');
    Query.SQL.Add(' where                                                       ');
    Query.SQL.Add('    (                                                        ');
    Query.SQL.Add('       (tb_produto_composicao.prdc_empresa = :prdc_empresa)  ');
    Query.SQL.Add('    and                                                      ');
    Query.SQL.Add('       (tb_produto_composicao.prdc_produto = :prdc_produto)  ');
    Query.SQL.Add('    )                                                        ');
    Query.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prdc_produto').AsInteger := DMOrdemProducao.fdqryTB_ENVASAMENTOOPE_PRODUTO_ENVASAMENTO.AsInteger;
    Query.Open;
    Query.First;
    while not(Query.Eof) do
    begin
      vAberturaOpItem.pInteger01 := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsInteger;
      UClassOrdemProducao.IniciarCadastroEnvasaItem('I', vAberturaOpItem);
      try
        DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_PRODUTO.AsInteger        := DMOrdemProducao.fdqryTB_ENVASAMENTOOPE_PRODUTO_ENVASAMENTO.AsInteger;
        DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_PRODUTO_ENVASA.AsInteger := Query.FieldByName('prdc_materia_prima').AsInteger;
        DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_QUANTIDADE.AsCurrency    := Round(TGlobal.GetInstance.Arredondar((Query.FieldByName('prdc_quantidade').AsCurrency * DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_QUANTIDADE.AsCurrency), 6));

        // Testando para ver se resolverá para a Tecmar.
        //Truncar    := Trunc(DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEMOPI_QUANTIDADE.AsCurrency);
        //Arredondar := Round(DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEMOPI_QUANTIDADE.AsCurrency);

        DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_VALOR_UNITARIO.AsCurrency := UClassProduto.RetornarCustoMedio(Query.FieldByName('prdc_materia_prima').AsInteger, getDate);
        DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_UNIDADE.AsString          := Query.FieldByName('prdc_unidade').AsString;
        DMOrdemProducao.fdqryTB_ORDEM_PROD_ENVASA_ITEMOPEI_TIPO_PRODUTO.AsString     := Query.FieldByName('prdc_tipo_produto').AsString;
        UClassOrdemProducao.FinalizarCadastroEnvasaItem('CON', 'I');
      except
        on E : Exception do
        begin
          UClassOrdemProducao.FinalizarCadastroEnvasaItem('CAN', 'I');
          raise Exception.Create('Erro ai Gerar Item da O.P ' + e.Message);
        end;
      end;
      Query.Next;
    end;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

procedure MovimentarEstoqueProdutoAcabado(pAcao : string);
var
  objProdutoMov: TProdutoItem;
  vStatus, vSaida: string;
  vSaidaNumero: Integer;
begin
  // Se for igual a EXCLUI não processa
  if (pAcao <> 'E') then
  begin
    // Alimentar Objeto ProdutoItem para inclusão do registro de Movimentação
    objProdutoMov := TProdutoItem.Create;
    try
      objProdutoMov.PrdmProduto          := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_PRODUTO.AsInteger;
      objProdutoMov.PrdmOrigemMovimento  := 'ORD.PROD';
      objProdutoMov.PrdmOrigemNumero     := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsInteger;
      objProdutoMov.PrdmOrigemItem       := 0;
      objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
      objProdutoMov.PrdmQuantidade       := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_QUANTIDADE.AsFloat;
      objProdutoMov.PrdmCustoUN          := TGlobal.GetInstance.Arredondar(DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_VALOR_TOTAL.AsFloat / DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_QUANTIDADE.AsFloat, 4);
      objProdutoMov.PrdmCusto            := TGlobal.GetInstance.Arredondar(DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_VALOR_TOTAL.AsFloat, 2);
      objProdutoMov.PrdmDtLancamento     := getNow();
      if (pAcao = 'P') then
      begin
        objProdutoMov.PrdmDtMovimento    := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_DT_PRODUCAO.AsDateTime;
        objProdutoMov.PrdmTipo           := 'ENT';
        objProdutoMov.PrdmHistorico      := 'ENTRADA REFERENTE A ORDEM DE PRODUCAO: '+ DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsString;
      end;
      // Se for Cancelamento
      if (pAcao = 'C') then
      begin
        objProdutoMov.PrdmDtMovimento      := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_DT_PRODUCAO.AsDateTime;
        objProdutoMov.PrdmTipo             := 'SAI';
        objProdutoMov.PrdmHistorico        := 'SAÍDA REF. CANC. DA ORDEM DE PRODUCAO: '+ DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsString;
      end;
      // Incluir Movimentação para o Produto (ESTOQUE REAL)
      UClassProduto.IncluirMovimentacaoProduto(objProdutoMov, DMOrdemProducao.fdtrnsOrdemProducao);
      // Incluir Movimentação para o Produto (ESTOQUE FISCAL)
      UClassProduto.IncluirMovimentacaoProdutoNF(objProdutoMov, DMOrdemProducao.fdtrnsOrdemProducao);
    finally
      FreeAndNil(objProdutoMov);
    end;
  end;
end;

procedure MovimentarEstoqueMatPrima(pAcao : string);
var
  objProdutoMov: TProdutoItem;
  vStatus, vSaida: string;
  vSaidaNumero: Integer;
begin
  // Se for igual a EXCLUI não processa
   if (pAcao <> 'E') then
  begin
    DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO_ITEM.DisableConstraints;
    DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO_ITEM.First;
    while not(DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO_ITEM.Eof) do
    begin
      // Alimentar Objeto ProdutoItem para inclusão do registro de Movimentação
      objProdutoMov := TProdutoItem.Create;
      try
        objProdutoMov.PrdmProduto          := DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_PRODUTO.AsInteger;
        objProdutoMov.PrdmOrigemMovimento  := 'ORD.PROD';
        objProdutoMov.PrdmOrigemNumero     := DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_ORDEM_PRODUCAO.AsInteger;
        objProdutoMov.PrdmOrigemItem       := DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_SEQUENCIA.AsInteger;
        objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
        objProdutoMov.PrdmQuantidade       := DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_QUANTIDADE.AsFloat;
        objProdutoMov.PrdmDtLancamento     := getNow();
        objProdutoMov.PrdmFornecedor       := DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_FORNECEDOR.AsInteger;
        objProdutoMov.PrdmLote             := DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_LOTE.AsString;

        if (pAcao = 'P') then
        begin
          objProdutoMov.PrdmDtMovimento    := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_DT_PRODUCAO.AsDateTime;
          objProdutoMov.PrdmTipo           := 'SAI';
          objProdutoMov.PrdmHistorico      := 'SAIDA REFERENTE ORDEM DE PRODUCAO: '+ DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_ORDEM_PRODUCAO.AsString + ' PRODUTO: ' + DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_PRODUTO.AsString;
        end;
        // Se for Cancelamento
        if (pAcao = 'C') then
        begin
          objProdutoMov.PrdmDtMovimento      := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_DT_PRODUCAO.AsDateTime;
          objProdutoMov.PrdmTipo             := 'ENT';
          objProdutoMov.PrdmHistorico        := 'ENTRADA REF. CANC. DA ORDEM DE PRODUCAO: '+ DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_ORDEM_PRODUCAO.AsString + ' PRODUTO: ' + DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_PRODUTO.AsString;
        end;
        // Incluir Movimentação para o Produto (ESTOQUE REAL)
        UClassProduto.IncluirMovimentacaoProduto(objProdutoMov, DMOrdemProducao.fdtrnsOrdemProducao);
        // Incluir Movimentação para o Produto (ESTOQUE FISCAL)
        UClassProduto.IncluirMovimentacaoProdutoNF(objProdutoMov, DMOrdemProducao.fdtrnsOrdemProducao);
      finally
        FreeAndNil(objProdutoMov);
      end;
       DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO_ITEM.Next;
    end;
    DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO_ITEM.EnableControls;
  end;
end;

procedure LancarMovimentacaoPlanoContas();
var
  Query: TFDQuery;
  vContaProduto: Integer;
  vProduto: TProduto;
  vPlanoEstoque: Integer;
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
      ObjMovConta.MovOrigem        := 'ORD.PROD';
      ObjMovConta.MovIdOrigem      := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsInteger;

      UClassMovimentoConta.IncluirMovimentacaoConta(ObjMovConta, DMOrdemProducao.fdtrnsOrdemProducao)
    finally
      FreeAndnil(ObjMovConta);
    end;
  end;
begin
  UClassMovimentoConta.ExcluirMovimentacaoConta('ORD.PROD', DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsInteger, DMOrdemProducao.fdtrnsOrdemProducao);

  UClassPlanoContas.AbrirConfPlanoContas;
  vProduto := UClassProduto.RetornarDadosProduto(DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_PRODUTO.AsInteger);
  try
    if (vProduto.PrdPlanoContas > 0) then
      vPlanoEstoque := vProduto.PrdPlanoContas
    else
      vPlanoEstoque := DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_ESTOQUE.AsInteger;
  finally
    FreeAndNil(vProduto);
    UClassPlanoContas.FecharConfPlanoContas;
  end;

  if not(vPlanoEstoque > 0) then
    exit;

  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrdemProducao.fdtrnsOrdemProducao;

    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' select                                                                         ');
    Query.SQL.Add('    tb_produto.prd_plano_contas,                                                ');
    Query.SQL.Add('     sum(coalesce(tb_ordem_producao_item.opi_valor_total, 0)) as valor_total    ');
    Query.SQL.Add(' from tb_ordem_producao_item                                                    ');
    Query.SQL.Add('    left outer join tb_produto on (tb_ordem_producao_item.opi_empresa = tb_produto.prd_empresa) and (tb_ordem_producao_item.opi_produto = tb_produto.prd_id) ');
    Query.SQL.Add(' where                                                                          ');
    Query.SQL.Add('       (tb_ordem_producao_item.opi_empresa = :opi_empresa)                      ');
    Query.SQL.Add('    and                                                                         ');
    Query.SQL.Add('       (tb_ordem_producao_item.opi_ordem_producao = :opi_ordem_producao)        ');
    Query.SQL.Add('    and                                                                         ');
    Query.SQL.Add('        (coalesce(tb_produto.prd_plano_contas, 0) > 0)                          ');
    Query.SQL.Add('   group by tb_produto.prd_plano_contas                                         ');

    Query.ParamByName('opi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('opi_ordem_producao').AsInteger := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsInteger;
    Query.Open;
    Query.First;

    while not(Query.Eof) do
    begin
      if (Query.FieldByName('valor_total').AsCurrency > 0) and (Query.FieldByName('prd_plano_contas').AsInteger > 0) then
      begin
          MovimentarConta('MOVIMENTO REF A PROD UTILIZADO NA ORD.PROD NR: ' + DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsString,
                     vPlanoEstoque, Query.FieldByName('prd_plano_contas').AsInteger, Query.FieldByName('valor_total').AsCurrency)
       end;
      Query.Next;
    end;

    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' select                                                                         ');
    Query.SQL.Add('     tb_ordem_producao_item.opi_tipo_produto,                                   ');
    Query.SQL.Add('     sum(coalesce(tb_ordem_producao_item.opi_valor_total, 0)) as valor_total    ');
    Query.SQL.Add(' from tb_ordem_producao_item                                                    ');
    Query.SQL.Add('    left outer join tb_produto on (tb_ordem_producao_item.opi_empresa = tb_produto.prd_empresa) and (tb_ordem_producao_item.opi_produto = tb_produto.prd_id) ');
    Query.SQL.Add(' where                                                                          ');
    Query.SQL.Add('       (tb_ordem_producao_item.opi_empresa = :opi_empresa)                      ');
    Query.SQL.Add('    and                                                                         ');
    Query.SQL.Add('       (tb_ordem_producao_item.opi_ordem_producao = :opi_ordem_producao)        ');
    Query.SQL.Add('    and                                                                         ');
    Query.SQL.Add('        not(coalesce(tb_produto.prd_plano_contas, 0) > 0)                          ');
    Query.SQL.Add('   group by tb_ordem_producao_item.opi_tipo_produto                             ');

    Query.ParamByName('opi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('opi_ordem_producao').AsInteger := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsInteger;
    Query.Open;
    Query.First;
    UClassPlanoContas.AbrirConfPlanoContas;
    try
      while not(Query.Eof) do
      begin
        if (Query.FieldByName('valor_total').AsCurrency > 0) then
        begin
          if (Query.FieldByName('opi_tipo_produto').AsString = 'M') then
            MovimentarConta('MOVIMENTO REF A MP UTILIZADA NA ORD.PROD NR: ' + DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsString,
                            vPlanoEstoque,
                            DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_EST_MATERIA_PRIMA.AsInteger,
                            Query.FieldByName('valor_total').AsCurrency)
          else
          if (Query.FieldByName('opi_tipo_produto').AsString = 'E') then
            MovimentarConta('MOVIMENTO REF A EMB UTILIZADA NA ORD.PROD NR: ' + DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsString,
                            vPlanoEstoque,
                            DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_EST_EMBALAGEM.AsInteger,
                            Query.FieldByName('valor_total').AsCurrency)
          else
          if (Query.FieldByName('opi_tipo_produto').AsString = 'U') then
            MovimentarConta('MOVIMENTO REF A USO CONSUMO UTILIZADO NA ORD.PROD NR: ' + DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsString,
                            vPlanoEstoque,
                            DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_EST_USO_CONSUMO.AsInteger,
                            Query.FieldByName('valor_total').AsCurrency);
        end;
        Query.Next;
      end;
    finally
      UClassPlanoContas.FecharConfPlanoContas;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

// Abrir Query Mov. Contas
procedure AbrirQueryMovPlanoContas();
begin
  DMOrdemProducao.fdqryLISTA_MOVIMENTO_CONTA.Close;
  DMOrdemProducao.fdqryLISTA_MOVIMENTO_CONTA.ParamByName('mov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemProducao.fdqryLISTA_MOVIMENTO_CONTA.ParamByName('mov_origem').AsString := 'ORD.PROD';
  DMOrdemProducao.fdqryLISTA_MOVIMENTO_CONTA.ParamByName('mov_id_origem').AsInteger := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsInteger;
  DMOrdemProducao.fdqryLISTA_MOVIMENTO_CONTA.Open();
end;

procedure FecharQueryMovPlanoContas();
begin
  DMOrdemProducao.fdqryLISTA_MOVIMENTO_CONTA.Close;
end;

procedure AbrirQueryImpressao(pOrigem: string; pIdOrigem: Integer);
var
  sqlPadraoRel: string;
begin
  DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO.Close;
  sqlPadraoRel := TGlobal.GetInstance.RetornarCorpoSql(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO);
  DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO.SQL.Clear;
  DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO.SQL.add(sqlPadraoRel);
  DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO.SQL.Add('where (tb_ordem_producao.op_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')');
  if (pOrigem = 'MANUAL') then
    DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO.SQL.Add(' and (tb_ordem_producao.op_id = ' + IntToStr(pIdOrigem) + ')')
  else
  begin
    DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO.SQL.Add(' and (tb_ordem_producao.op_origem = ' + QuotedStr(pOrigem) + ')');
    DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO.SQL.Add(' and (tb_ordem_producao.op_id_origem = ' + IntToStr(pIdOrigem) + ')');
  end;
  DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO.Open();
end;

procedure AbrirQueryImpressaoItens(pIdOrdemProducao: Integer);
begin
  DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEM.Close;

  DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEM.ParamByName('opi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEM.ParamByName('opi_ordem_producao').AsInteger := pIdOrdemProducao;
  DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEM.Open();
end;

procedure FecharQueryImpressao();
begin
  DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO.Close;
end;

procedure FecharQueryImpressaoItens();
begin
  DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEM.Close;
end;

procedure CalcularValorOpItem;
begin
  DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEMOPI_VALOR_TOTAL.AsCurrency := (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEMOPI_VALOR_UNITARIO.AsCurrency
                                                                           * DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEMOPI_QUANTIDADE.AsCurrency);
end;

procedure ImprimirOrdemProducao(pOP: integer);
var
  vRegistroOP: TBookmark;
  vRegistroOPItem: TBookmark;
  vHint: THintWindow;
  procedure IncrementaLinha();
  begin
//    if (DMOrdemProducao.Linha = 65) then
//      DMOrdemProducao.rdprtOrdemProducao.Novapagina
//    else
//      DMOrdemProducao.Linha := DMOrdemProducao.Linha + 1;
  end;
begin
//  vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE... GERANDO IMPRESSÃO...', 0);
//  UClassOrdemProducao.AbrirQueryImpressao('MANUAL', pOP);
//  try
////    DMOrdemProducao.rdprtOrdemProducao.Abrir;
////    DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO.First;
////    while not(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO.Eof) do
////    begin
////      DMOrdemProducao.rdprtOrdemProducao.ImpVal(DMOrdemProducao.Linha, 02, '00000000', DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOOP_ID.AsInteger, []);
////      DMOrdemProducao.rdprtOrdemProducao.ImpVal(DMOrdemProducao.Linha, 14, '######0', DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOOP_PRODUTO.AsInteger, []);
////      DMOrdemProducao.rdprtOrdemProducao.ImpF(DMOrdemProducao.Linha, 23, Copy(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOPRD_DESCRICAO.AsString, 01, 30), []);
////      DMOrdemProducao.rdprtOrdemProducao.ImpF(DMOrdemProducao.Linha, 54, DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOOP_UNIDADE.AsString, []);
////      DMOrdemProducao.rdprtOrdemProducao.ImpF(DMOrdemProducao.Linha, 57, DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOTIPO_PRODUTO.AsString, []);
////      DMOrdemProducao.rdprtOrdemProducao.ImpVal(DMOrdemProducao.Linha, 71, ',0.###', DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOOP_QUANTIDADE.AsCurrency, []);
////      DMOrdemProducao.rdprtOrdemProducao.ImpF(DMOrdemProducao.Linha, 80, Copy(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOCOL_NOME.AsString, 01, 15), []);
////      IncrementaLinha();
////      UClassOrdemProducao.AbrirQueryImpressaoItens(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOOP_ID.AsInteger);
////      if (DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEM.RecordCount > 0) then
////      begin
////        try
////          DMOrdemProducao.rdprtOrdemProducao.LinhaH(DMOrdemProducao.Linha, 01, 96, 0, false);
////          IncrementaLinha();
////          DMOrdemProducao.rdprtOrdemProducao.ImpF(DMOrdemProducao.Linha, 09, 'PROD/SERV  DESCRICAO                                          UN  QUANTIDADE ' , [negrito]);
////          IncrementaLinha;
////          DMOrdemProducao.rdprtOrdemProducao.LinhaH(DMOrdemProducao.Linha, 09, 84, 0, false);
////          IncrementaLinha;
////          DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEM.First;
////          while not(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEM.Eof) do
////          begin
////            DMOrdemProducao.rdprtOrdemProducao.ImpVal(DMOrdemProducao.Linha, 11, '0000000', DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_PRODUTO.AsInteger, []);
////            DMOrdemProducao.rdprtOrdemProducao.ImpF(DMOrdemProducao.Linha, 20, Copy(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMPRD_DESCRICAO.AsString, 01, 45), []);
////            DMOrdemProducao.rdprtOrdemProducao.ImpF(DMOrdemProducao.Linha, 71, DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_UNIDADE.AsString, []);
////            DMOrdemProducao.rdprtOrdemProducao.ImpVal(DMOrdemProducao.Linha, 75, '##,##0.0000', DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_QUANTIDADE.AsCurrency, []);
////            IncrementaLinha();
////            DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEM.Next;
////          end;
//        finally
//          UClassOrdemProducao.FecharQueryImpressaoItens;
//        end;
//      end;
//      if (DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOOP_OBSERVACAO.AsString <> EmptyStr) then
//      begin
//        DMOrdemProducao.rdprtOrdemProducao.Impf(DMOrdemProducao.Linha, 1, '  OBSERVACAO: ', [negrito]);
//        IncrementaLinha();
//        DMOrdemProducao.rdprtOrdemProducao.Imp(DMOrdemProducao.Linha, 1, '  ' + Copy(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOOP_OBSERVACAO.AsString, 01, 90));
//        IncrementaLinha();
//        DMOrdemProducao.rdprtOrdemProducao.Imp(DMOrdemProducao.Linha, 1, '  ' + Copy(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOOP_OBSERVACAO.AsString, 91, 180));
//        IncrementaLinha();
//        DMOrdemProducao.rdprtOrdemProducao.Imp(DMOrdemProducao.Linha, 1, '  ' + Copy(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOOP_OBSERVACAO.AsString, 181, 271));
//        IncrementaLinha();
//      end;
//      DMOrdemProducao.rdprtOrdemProducao.LinhaH(DMOrdemProducao.Linha, 01, 96, 0, false);
//      IncrementaLinha();
//      DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO.Next;
//    end;
//    IncrementaLinha();
//    IncrementaLinha();
//    DMOrdemProducao.rdprtOrdemProducao.Impf(DMOrdemProducao.Linha, 30, '_________________________________________  ', []);
//    IncrementaLinha();
//    DMOrdemProducao.rdprtOrdemProducao.Impf(DMOrdemProducao.Linha, 40, 'ASSINATURA RESPONSAVEL', [negrito]);
//  finally
//    DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO.EnableControls;
//    FreeAndNil(vHint);
//    DMOrdemProducao.rdprtOrdemProducao.Fechar;
//    FecharQueryImpressao;
//  end;
end;

// Relatórios
procedure AbrirQueryRelOrdemProducaoSintetico(pTipo: string; pDataInicial, pDataFinal: TDate);
begin
  if (pTipo = 'S') then
  begin
    DMOrdemProducao.fdqryRel_Prod_Ordem_Prod_Sintetico.Close;
    DMOrdemProducao.fdqryRel_Prod_Ordem_Prod_Sintetico.ParamByName('op_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMOrdemProducao.fdqryRel_Prod_Ordem_Prod_Sintetico.ParamByName('DataInicial').AsDate := pDataInicial;
    DMOrdemProducao.fdqryRel_Prod_Ordem_Prod_Sintetico.ParamByName('DataFinal').AsDate := pDataFinal;
    DMOrdemProducao.fdqryRel_Prod_Ordem_Prod_Sintetico.Open();
  end;

  if (pTipo = 'A') then
  begin
    DMOrdemProducao.fdqryRel_Prod_Ordem_Prod_Analitico.Close;
    DMOrdemProducao.fdqryRel_Prod_Ordem_Prod_Analitico.ParamByName('opi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMOrdemProducao.fdqryRel_Prod_Ordem_Prod_Analitico.ParamByName('DataInicial').AsDate := pDataInicial;
    DMOrdemProducao.fdqryRel_Prod_Ordem_Prod_Analitico.ParamByName('DataFinal').AsDate := pDataFinal;
    DMOrdemProducao.fdqryRel_Prod_Ordem_Prod_Analitico.Open();
  end;

  if (pTipo = 'P') then
  begin
    DMOrdemProducao.fdqryRel_Prod_Ordem_Producao.Close;
    DMOrdemProducao.fdqryRel_Prod_Ordem_Producao.ParamByName('opi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMOrdemProducao.fdqryRel_Prod_Ordem_Producao.ParamByName('DataInicial').AsDate := pDataInicial;
    DMOrdemProducao.fdqryRel_Prod_Ordem_Producao.ParamByName('DataFinal').AsDate := pDataFinal;
    DMOrdemProducao.fdqryRel_Prod_Ordem_Producao.Open();
  end;

end;

procedure FecharQueryRelOrdemProducaoSintetico();
begin
  DMOrdemProducao.fdqryRel_Prod_Ordem_Prod_Sintetico.Close;
  DMOrdemProducao.fdqryRel_Prod_Ordem_Prod_Analitico.Close;
  DMOrdemProducao.fdqryRel_Prod_Ordem_Producao.Close;
end;

end.
