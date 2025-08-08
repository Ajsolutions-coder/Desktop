unit UClassOrdemProducao;

interface

uses UClassGlobal, db, FireDAC.Comp.Client, UDMBase, System.SysUtils, Vcl.Controls;

  procedure AbrirQuery(pAbertura: TParametro);
  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FiltrarQueryOP(pStatus, pCodigo, pColaborador, pProduto, pTipoData: string; pDataInicial, pDataFinal: TDate);

  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure MovimentarEstoqueProdutoAcabado(pAcao : string);
  procedure MovimentarEstoqueMatPrima(pAcao : string);

  procedure AbrirQueryListaItens(pAbertura: TParametro);
  procedure FecharQueryListaItens();
  function SequencialOPItens(pOP: Integer): Integer;
  procedure AbrirQueryItem(pAbertura: TParametro);
  procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastroItem(Botao, Acao: string);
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

  //Configuração da impressão
  procedure AbrirQueryConf();
  procedure IniciarCadastroConf();
  procedure FinalizarCadastroConf(Botao: string);

var
  vAcaoManutencao: string;
  QryAnterior, QryNovo: TFDQuery;
  vNotaFiscal: Integer;
  QryItemAnterior, QryItemNovo: TFDQuery;
  QryAnteriorConf, QryNovoConf: TFDQuery;
  vAcaoConf: string;


implementation

uses UDMOrdemProducao, UClassAuditoria, UClassProduto;


procedure AbrirQueryLista();
begin
  DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO.Close;
  DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO.ParamByName('op_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//  DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO.ParamByName('op_dt_emissao').AsDate := getDate;
  DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO.Open();

  //Abrir Configuração
  UClassOrdemProducao.AbrirQueryConf;
end;

procedure FecharQueryLista();
begin
  DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO.Close;
  DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_CONF.Close;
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
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vStatusNF: string;
  vAudID, vAudDescricao: string; // Variavel para armazenar ID e Nome para Auditoria
  pAbertura: TParametro;
begin
  if (Botao = 'CON') then
  begin
    pAbertura.pInteger01 := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsInteger;

    vAudID   := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsString;
    vAudDescricao := 'FICHA PRODUCAO : ' + DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      // Gravar Nota Fiscal
      if (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO.State in [dsEdit, dsInsert]) then
        DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO.Post;


      if (Acao = 'I') or (Acao = 'A') then
      begin
        if DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_CONFOPC_FINALIZAR.AsString = 'P' then
        begin

          // Fechar Query Manutenção Nota Fiscal
          DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO.Close;

          UClassOrdemProducao.IniciarCadastro('P', pAbertura);

          DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_STATUS.AsString := 'E';
          DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_DT_PRODUCAO.AsDateTime := getDate;

          UClassOrdemProducao.FinalizarCadastro('CON', 'P');
        end;
      end;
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
      end;
      // Cancelando o pedido
      DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO.Edit;
      DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_STATUS.AsString := 'C';
      DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO.Post;
    end
    else
    if (Acao = 'P') then
    begin
      // Cancelar Movimentação de Estoque
//      UClassFichaProducao.MovimentarEstoque(Acao);
      // Cancelando o pedido
      DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO.Edit;
      if (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_STATUS.AsString = 'A') then
        DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_STATUS.AsString := 'E'
      else
      if (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_STATUS.AsString = 'E') then
      begin
        DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_STATUS.AsString := 'P';
        DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_DT_PRODUCAO.AsDateTime := getDate;
        // Movimentar Estoque
         // Movimentar Estoque Materia Prima
        UClassOrdemProducao.MovimentarEstoqueMatPrima(Acao);
        // Movimentar Estoque Produto Acabado
        UClassOrdemProducao.MovimentarEstoqueProdutoAcabado(Acao);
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
      // Excluir Pedido de venda
//      UClassFichaProducao.ExcluirFichaProducaoItem(DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_ID.AsInteger);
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
  // Fechar Query Itens
  // Fechar Query Lista Itens
//  UClassFichaProducao.FecharQueryListaItens;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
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


procedure AbrirQueryListaItens(pAbertura: TParametro);
begin
  // Abrir Query para manutenção da Pedido
  DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO_ITEM.Close;
  DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO_ITEM.ParamByName('opi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO_ITEM.ParamByName('opi_ordem_producao').AsInteger := pAbertura.pInteger01;
  DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO_ITEM.Open;
end;

procedure FecharQueryListaItens();
begin
  // Fechar Query para manutenção da Pedido
  DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO_ITEM.Close;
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

procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
begin
  DMOrdemProducao.fdtrnsOrdemProducao.StartTransaction;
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
    // Comitar e fechar Transação
    if (DMOrdemProducao.fdtrnsOrdemProducao.Active) then
      DMOrdemProducao.fdtrnsOrdemProducao.Commit;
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
      if (DMOrdemProducao.fdtrnsOrdemProducao.Active) then
        DMOrdemProducao.fdtrnsOrdemProducao.Commit;
    end
    else
    begin
      if (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEM.State in [dsEdit]) then
        DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEM.Cancel;
      if (DMOrdemProducao.fdtrnsOrdemProducao.Active) then
        DMOrdemProducao.fdtrnsOrdemProducao.Rollback;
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

procedure IncluirProdutosComposicao();
var
  Query: TFDQuery;
  vAberturaOpItem: TParametro;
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
        DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEMOPI_QUANTIDADE.AsCurrency     := TGlobal.GetInstance.Arredondar((Query.FieldByName('prdc_quantidade').AsCurrency * DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_QUANTIDADE.AsCurrency), 4);
        DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEMOPI_VALOR_UNITARIO.AsCurrency := Query.FieldByName('prd_preco_venda').AsCurrency;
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
        objProdutoMov.PrdmDtMovimento      := getDate;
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
        if (pAcao = 'P') then
        begin
          objProdutoMov.PrdmDtMovimento    := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_DT_PRODUCAO.AsDateTime;
          objProdutoMov.PrdmTipo           := 'SAI';
          objProdutoMov.PrdmHistorico      := 'SAIDA REFERENTE ORDEM DE PRODUCAO: '+ DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_ORDEM_PRODUCAO.AsString + ' PRODUTO: ' + DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_PRODUTO.AsString;
        end;
        // Se for Cancelamento
        if (pAcao = 'C') then
        begin
          objProdutoMov.PrdmDtMovimento      := getDate;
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
  vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE... GERANDO IMPRESSÃO...', 0);
  UClassOrdemProducao.AbrirQueryImpressao('MANUAL', pOP);
//  try
//    DMOrdemProducao.rdprtOrdemProducao.Abrir;
//    DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO.First;
//    while not(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO.Eof) do
//    begin
//      DMOrdemProducao.rdprtOrdemProducao.ImpVal(DMOrdemProducao.Linha, 02, '00000000', DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOOP_ID.AsInteger, []);
//      DMOrdemProducao.rdprtOrdemProducao.ImpVal(DMOrdemProducao.Linha, 14, '######0', DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOOP_PRODUTO.AsInteger, []);
//      DMOrdemProducao.rdprtOrdemProducao.ImpF(DMOrdemProducao.Linha, 23, Copy(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOPRD_DESCRICAO.AsString, 01, 30), []);
//      DMOrdemProducao.rdprtOrdemProducao.ImpF(DMOrdemProducao.Linha, 54, DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOOP_UNIDADE.AsString, []);
//      DMOrdemProducao.rdprtOrdemProducao.ImpF(DMOrdemProducao.Linha, 57, DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOTIPO_PRODUTO.AsString, []);
//      DMOrdemProducao.rdprtOrdemProducao.ImpVal(DMOrdemProducao.Linha, 71, ',0.###', DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOOP_QUANTIDADE.AsCurrency, []);
//      DMOrdemProducao.rdprtOrdemProducao.ImpF(DMOrdemProducao.Linha, 80, Copy(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOCOL_NOME.AsString, 01, 15), []);
//      IncrementaLinha();
//      UClassOrdemProducao.AbrirQueryImpressaoItens(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAOOP_ID.AsInteger);
//      if (DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEM.RecordCount > 0) then
//      begin
//        try
//          DMOrdemProducao.rdprtOrdemProducao.LinhaH(DMOrdemProducao.Linha, 01, 96, 0, false);
//          IncrementaLinha();
//          DMOrdemProducao.rdprtOrdemProducao.ImpF(DMOrdemProducao.Linha, 09, 'PROD/SERV  DESCRICAO                                          UN  QUANTIDADE ' , [negrito]);
//          IncrementaLinha;
//          DMOrdemProducao.rdprtOrdemProducao.LinhaH(DMOrdemProducao.Linha, 09, 84, 0, false);
//          IncrementaLinha;
//          DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEM.First;
//          while not(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEM.Eof) do
//          begin
//            DMOrdemProducao.rdprtOrdemProducao.ImpVal(DMOrdemProducao.Linha, 11, '0000000', DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_PRODUTO.AsInteger, []);
//            DMOrdemProducao.rdprtOrdemProducao.ImpF(DMOrdemProducao.Linha, 20, Copy(DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMPRD_DESCRICAO.AsString, 01, 45), []);
//            DMOrdemProducao.rdprtOrdemProducao.ImpF(DMOrdemProducao.Linha, 71, DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_UNIDADE.AsString, []);
//            DMOrdemProducao.rdprtOrdemProducao.ImpVal(DMOrdemProducao.Linha, 75, '##,##0.000', DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_QUANTIDADE.AsCurrency, []);
//            IncrementaLinha();
//            DMOrdemProducao.fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEM.Next;
//          end;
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

//Configuração da impressão
procedure AbrirQueryConf();
begin
  // Abrir Query para manutenção das configurações de impressão.
  DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_CONF.Close;
  DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_CONF.ParamByName('opc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_CONF.Open;
end;

procedure IniciarCadastroConf();
begin
  // Abrir Query Configuração
  UClassOrdemProducao.AbrirQueryConf;
  // Se não encontrar registro inclui um registro de configuração
  if (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_CONF.RecordCount = 0) then
  begin
    vAcaoConf := 'I';
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_CONF.Insert;
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_CONFOPC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
  end
  else // Se encontrar coloca em edição
  begin
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_CONF.Edit;
    vAcaoConf := 'A';
    // Copiar Query para Auditar
    QryAnteriorConf := TFDQuery.Create(nil);
    QryAnteriorConf.Connection := DMBase.fdconBase;
    QryAnteriorConf.Transaction := DMOrdemProducao.fdtrnsOrdemProducao;
    QryAnteriorConf.Close;
    QryAnteriorConf.SQL.Clear;
    QryAnteriorConf.SQL.Text := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_CONF.SQL.Text;
    QryAnteriorConf.ParamByName('opc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnteriorConf.Open;
  end;
end;

procedure FinalizarCadastroConf(Botao: string);
begin
  if (Botao = 'CON') then
  begin
    // Gravar Auditoria
    QryNovoConf := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_CONF;
    UClassAuditoria.AuditarQuery('TB_ORDEM_PRODUCAO_CONF',
                                 'ORDEM PRODUCAO CONFIG',
                                 DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_CONFOPC_EMPRESA.AsString,
                                 'CONFIGURACAO ORDEM SERVICO',
                                 vAcaoConf,
                                 getNow,
                                 QryAnteriorConf,
                                 QryNovoConf,
                                 DMOrdemProducao.fdtrnsOrdemProducao,
                                 TGlobal.GetInstance.UsuId);
    // Gravar configuração
    if (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_CONF.State in [dsEdit, dsInsert]) then
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_CONF.Post;
    // Comitar e fechar Transação
    if (DMOrdemProducao.fdtrnsOrdemProducao.Active) then
      DMOrdemProducao.fdtrnsOrdemProducao.Commit;
  end
  else
  if (Botao = 'CAN') then
  begin
    if (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_CONF.State in [dsEdit]) then
      DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_CONF.Cancel;
    if (DMOrdemProducao.fdtrnsOrdemProducao.Active) then
      DMOrdemProducao.fdtrnsOrdemProducao.Rollback;
  end;
  DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_CONF.Close;
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

end.
