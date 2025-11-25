unit UClassCotacao;

interface

uses
  UClassGlobal, FireDAC.Comp.Client,UDMBase, DB, UDMCotacao, Vcl.Dialogs, Vcl.Controls, System.SysUtils;

type
    TCotacao = Class
  Protected
    FPpvEmpresa          : Integer;

  Published
    property PpvEmpresa          : Integer   read FPpvEmpresa            write FPpvEmpresa             ;

  End;

  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure AbrirQueryListaItens(pAberturaItem : TParametro);
  procedure FecharQueryListaItens();
  procedure AtualizarQueryListaItens(pAberturaItem : TParametro);

  //Itens
  procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastroItem(Botao, Acao: string);
  procedure AbrirQueryItem(pAbertura: TParametro);
  function SequencialCotacaoItens(pCotacao: Integer): Integer;

  //Fechamento cotação
  procedure AbrirQueryFechamento(pId: Integer);
  procedure FecharCotacao(pId: Integer; pStatus: string);
  procedure AtualizarStatusCotacao(pId: Integer; pStatus: string);
  procedure AtualizarStatusItemFechamento(pId, pSequencial, pPosicao: Integer; pGanhou: string);

  //Relatorio
  procedure AbrirQueryRelCotacaoGanhador(pCotacao: Integer; pFornecedor: string);

  var
    QryAnterior, QryNovo: TFDQuery;
    QryItemAnterior, QryItemNovo: TFDQuery;
    vAcaoManutencao: string;
    vHint: THintWindow;

implementation

uses
  UClassAuditoria, UClassProduto;

procedure AbrirQueryLista();
begin
  DMCotacao.fdqryLISTA_COTACAO.Close;
  DMCotacao.fdqryLISTA_COTACAO.ParamByName('cot_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCotacao.fdqryLISTA_COTACAO.Open();
end;

procedure FecharQueryLista();
begin
  DMCotacao.fdqryLISTA_COTACAO.Close;
  if (DMCotacao.fdtrnsCotacao.Active) then
    DMCotacao.fdtrnsCotacao.Commit;
end;

procedure AbrirQueryListaItens(pAberturaItem : TParametro);
begin
  // Abrir Query Pedido Itens
  DMCotacao.fdqryLISTA_COTACAO_ITEM.Close;
  DMCotacao.fdqryLISTA_COTACAO_ITEM.ParamByName('coti_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCotacao.fdqryLISTA_COTACAO_ITEM.ParamByName('coti_cotacao').AsInteger := pAberturaItem.pInteger01;
  DMCotacao.fdqryLISTA_COTACAO_ITEM.Open();
end;

procedure FecharQueryListaItens();
begin
  // Fechar Query Pedido Itens
  DMCotacao.fdqryLISTA_COTACAO_ITEM.Close;
end;

procedure AtualizarQueryListaItens(pAberturaItem : TParametro);
begin
  // Abrir Query Pedido Itens
  DMCotacao.fdqryLISTA_COTACAO_ITEM.ParamByName('coti_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCotacao.fdqryLISTA_COTACAO_ITEM.ParamByName('coti_cotacao').AsInteger := pAberturaItem.pInteger01;
  DMCotacao.fdqryLISTA_COTACAO_ITEM.Refresh();
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMCotacao.fdtrnsCotacao.StartTransaction;
  DMCotacao.fdqryTB_COTACAO.Close;
  vAcaoManutencao := Acao;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    pAbertura.pInteger02 := 0;
    UClassCotacao.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMCotacao.fdqryTB_COTACAO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMCotacao.fdqryTB_COTACAOCOT_EMPRESA.AsInteger        := TGlobal.GetInstance.EmpId;
    DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger             := TGlobal.GetInstance.proximoID('TB_COTACAO');
    DMCotacao.fdqryTB_COTACAOCOT_DT_LANCAMENTO.AsDateTime := getNow;
    DMCotacao.fdqryTB_COTACAOCOT_HORA_ABERTURA.AsDateTime := getNow;

    // 4 - Preecher os campos chave
    DMCotacao.fdqryTB_COTACAOCOT_STATUS.AsString := 'D';
    DMCotacao.fdqryTB_COTACAOCOT_DT_ABERTURA.AsDateTime := getDate;

    // 5 - Aplicar um commit não cíclico
    if (DMCotacao.fdqryTB_COTACAO.State in [dsEdit, dsInsert]) then
      DMCotacao.fdqryTB_COTACAO.Post;

    if (DMCotacao.fdtrnsCotacao.Active) then
      DMCotacao.fdtrnsCotacao.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    DMCotacao.fdqryTB_COTACAO.Edit;

    // Abrir Novamente as Querys
  end;

  if (Acao = 'A') or (Acao = 'F') or (Acao = 'FC') then  // FC = FATURAR CARGA
  begin
    // 1 - Abrir o dataset
    UclassCotacao.AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMCotacao.fdqryTB_COTACAO.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMCotacao.fdtrnsCotacao;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMCotacao.fdqryTB_COTACAO.SQL.Text;
    QryAnterior.ParamByName('cot_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('cot_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    UclassCotacao.AbrirQuery(pAbertura);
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
  vId := DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger;
  if (Botao = 'CON') then
  begin
    vAudID   := DMCotacao.fdqryTB_COTACAOCOT_ID.AsString;
    vAudDescricao := 'COTACAO : ' + DMCotacao.fdqryTB_COTACAOCOT_ID.AsString;

    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      //Muda status para aberta
      if (Acao = 'I') or (Acao = 'A') then
      begin
        if ((DMCotacao.fdqryTB_COTACAOCOT_STATUS.AsString = 'D') and (DMCotacao.fdqryLISTA_COTACAO_ITEM.RecordCount > 0)) then
          DMCotacao.fdqryTB_COTACAOCOT_STATUS.AsString := 'A';
      end;

      // Gravar Cotacao
      if (DMCotacao.fdqryTB_COTACAO.State in [dsEdit, dsInsert]) then
        DMCotacao.fdqryTB_COTACAO.Post;
    end
    else
    if (Acao = 'F') then    // F = Fechar cotação
    begin
      vHint := TGlobal.GetInstance.MensagemAviso('FECHANDO COTAÇÃO...', 0);
      try
        //Fechar a cotação
      finally
        FreeAndNil(vHint);
      end;

      DMCotacao.fdqryTB_COTACAOCOT_STATUS.AsString := 'F';
      DMCotacao.fdqryTB_COTACAOCOT_DT_FECHAMENTO.AsDateTime := Date;

      // Gravar Cotacao
      if (DMCotacao.fdqryTB_COTACAO.State in [dsEdit, dsInsert]) then
        DMCotacao.fdqryTB_COTACAO.Post;
    end
    else
    if (Acao = 'C') then
    begin
      // Se estiver Cancelando Cotacao
      if (DMCotacao.fdqryTB_COTACAOCOT_STATUS.AsString = 'A') then
      begin
        // Cancelando a cotação
        DMCotacao.fdqryTB_COTACAO.Edit;
        DMCotacao.fdqryTB_COTACAOCOT_STATUS.AsString := 'C';
        //DMCotacao.fdqryTB_COTACAOPEV_DT_CANCELAMENTO.AsDateTime := getDate;
        DMCotacao.fdqryTB_COTACAO.Post;
      end;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Cotação
      //UClassCotacao.ExcluirPedidoVendaItem(DMCotacao.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);
      DMCotacao.fdqryTB_COTACAO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if (Acao = 'F') or (Acao = 'FC')  then vAcaoAud := 'A' else vAcaoAud := Acao;
      QryNovo := DMCotacao.fdqryTB_COTACAO;
      UClassAuditoria.AuditarQuery('TB_COTACAO', 'COTACAO', vAudID, vAudDescricao, vAcaoAud, getNow, QryAnterior, QryNovo, DMCotacao.fdtrnsCotacao, TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMCotacao.fdtrnsCotacao.Active) then
      DMCotacao.fdtrnsCotacao.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      if (not(DMCotacao.fdqryTB_COTACAO.Active)) then
        Exit;
      // Excluir Pedido de venda
      //UClassPedidoVenda.ExcluirPedidoVendaItem(DMCotacao.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);
      DMCotacao.fdqryTB_COTACAO.Delete;
      if (DMCotacao.fdtrnsCotacao.Active) then
        DMCotacao.fdtrnsCotacao.Commit;

      TGlobal.GetInstance.DeletarID('TB_PEDIDO_VENDA', vId);
    end
    else
    if (Acao = 'F') then
    begin
      // Alterar os itens da cotação
      // Comitar
      if (DMCotacao.fdtrnsCotacao.Active) then
        DMCotacao.fdtrnsCotacao.Commit;
    end
    else
    begin
      if (DMCotacao.fdqryTB_COTACAO.State in [dsEdit]) then
        DMCotacao.fdqryTB_COTACAO.Cancel;
      if (DMCotacao.fdtrnsCotacao.Active) then
        DMCotacao.fdtrnsCotacao.Rollback;
    end;
  end;
  // Fechar Query Manutenção Nota Fiscal
  DMCotacao.fdqryTB_COTACAO.Close;
  // Fechar Query Lista Itens
  UClassCotacao.FecharQueryListaItens;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;

  // Comitar e fechar Transação
  if (DMCotacao.fdtrnsCotacao.Active) then
    DMCotacao.fdtrnsCotacao.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir Query Lista Itens
  UClassCotacao.AbrirQueryListaItens(pAbertura);

  // Abrir Query para manutenção da Pedido
  DMCotacao.fdqryTB_COTACAO.Close;
  DMCotacao.fdqryTB_COTACAO.ParamByName('cot_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCotacao.fdqryTB_COTACAO.ParamByName('cot_id').AsInteger := pAbertura.pInteger01;
  DMCotacao.fdqryTB_COTACAO.Open;
end;

procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
begin
  DMCotacao.fdqryTB_COTACAO_ITEM.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryItem(pAbertura);

    // 2 - Incluir o novo registro
    DMCotacao.fdqryTB_COTACAO_ITEM.Insert;

    // 3 - Buscar o ultimo sequencial
    DMCotacao.fdqryTB_COTACAO_ITEMCOTI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMCotacao.fdqryTB_COTACAO_ITEMCOTI_COTACAO.AsInteger := pAbertura.pInteger01;
    DMCotacao.fdqryTB_COTACAO_ITEMCOTI_SEQUENCIA.AsInteger := SequencialCotacaoItens(pAbertura.pInteger01);
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMCotacao.fdqryTB_COTACAO_ITEM.Edit;

    // Copiar Query para Auditar
    QryItemAnterior := TFDQuery.Create(nil);
    QryItemAnterior.Connection := DMBase.fdconBase;
    QryItemAnterior.Transaction := DMCotacao.fdtrnsCotacao;
    QryItemAnterior.Close;
    QryItemAnterior.SQL.Clear;
    QryItemAnterior.SQL.Text := DMCotacao.fdqryTB_COTACAO_ITEM.SQL.Text;
    QryItemAnterior.ParamByName('coti_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryItemAnterior.ParamByName('coti_cotacao').AsInteger := pAbertura.pInteger01;
    QryItemAnterior.ParamByName('coti_sequencia').AsInteger := pAbertura.pInteger02;
    QryItemAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
  end;
end;

procedure FinalizarCadastroItem(Botao, Acao: string);
var
  mensagem: string;
  vCotacaoID, vDescCotacao: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vCotacaoID   := DMCotacao.fdqryTB_COTACAOCOT_ID.AsString;
    vDescCotacao := Copy('Item: ' + DMCotacao.fdqryTB_COTACAO_ITEMCOTI_PRODUTO.AsString + ' - ' + UClassProduto.RetornarDadosProduto(DMCotacao.fdqryTB_COTACAO_ITEMCOTI_PRODUTO.AsInteger).PrdDescricao,01,100);
    if (Acao = 'I') or (Acao = 'V') or (Acao = 'A')then
    begin
      //if (Acao <> 'V') then
        //CalcularValorPedidoItem(Acao);

      // Gravar Cotação
      if (DMCotacao.fdqryTB_COTACAO_ITEM.State in [dsEdit, dsInsert]) then
        DMCotacao.fdqryTB_COTACAO_ITEM.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir item cotação
      DMCotacao.fdqryTB_COTACAO_ITEM.Delete;
    end;
    // Auditar se Estiver Alterando Cotação e Ação do Item for diferente de Visualizar
    if (vAcaoManutencao = 'A') and (Acao <> 'V') then
    begin
      QryItemNovo := DMCotacao.fdqryTB_COTACAO_ITEM;
      UClassAuditoria.AuditarQuery('TB_PEDIDO_VENDA', 'PEDIDO VENDA ITEM', vCotacaoID, vDescCotacao, Acao, getNow, QryItemAnterior, QryItemNovo, DMCotacao.fdtrnsCotacao, TGlobal.GetInstance.UsuId);
    end;
    if (DMCotacao.fdtrnsCotacao.Active) then
      DMCotacao.fdtrnsCotacao.CommitRetaining;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMCotacao.fdqryTB_COTACAO_ITEM.State in [dsEdit, dsInsert]) then
      DMCotacao.fdqryTB_COTACAO_ITEM.Cancel;
  end;
  DMCotacao.fdqryTB_COTACAO_ITEM.Close;
end;


procedure AbrirQueryItem(pAbertura: TParametro);
begin
  // Abrir Query para manutenção do Item do Pedido
  DMCotacao.fdqryTB_COTACAO_ITEM.Close;
  DMCotacao.fdqryTB_COTACAO_ITEM.ParamByName('coti_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCotacao.fdqryTB_COTACAO_ITEM.ParamByName('coti_cotacao').AsInteger := pAbertura.pInteger01;
  DMCotacao.fdqryTB_COTACAO_ITEM.ParamByName('coti_sequencia').AsInteger := pAbertura.pInteger02;
  DMCotacao.fdqryTB_COTACAO_ITEM.Open;
end;

function SequencialCotacaoItens(pCotacao: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCotacao.fdtrnsCotacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_cotacao_item.coti_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_cotacao_item                                                   ');
    Query.SQL.Add('where                                                                  ');
    Query.SQL.Add('  (tb_cotacao_item.coti_empresa = :coti_empresa) and                   ');
    Query.SQL.Add('  (tb_cotacao_item.coti_cotacao = :coti_cotacao)                       ');
    Query.ParamByName('coti_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('coti_cotacao').AsInteger := pCotacao;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

//Fechamento cotação
procedure AbrirQueryFechamento(pId: Integer);
begin
  // Abrir Query itens lançados
  DMCotacao.fdqryCOTACAO_FECHAMENTO.Close;
  DMCotacao.fdqryCOTACAO_FECHAMENTO.ParamByName('cotl_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCotacao.fdqryCOTACAO_FECHAMENTO.ParamByName('cotl_cotacao').AsInteger := pId;
  DMCotacao.fdqryCOTACAO_FECHAMENTO.Open;
  // Abrir query todos fornecedores
  DMCotacao.fdqryCOTACAO_FORNECEDOR.Close;
  DMCotacao.fdqryCOTACAO_FORNECEDOR.ParamByName('cotl_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCotacao.fdqryCOTACAO_FORNECEDOR.ParamByName('cotl_cotacao').AsInteger := pId;
  DMCotacao.fdqryCOTACAO_FORNECEDOR.Open;
  // Abrir query listagem de itens da cotação
  // Abrir query todos fornecedores
  DMCotacao.fdqryCOTACAO_ITENS.Close;
  DMCotacao.fdqryCOTACAO_ITENS.ParamByName('cotl_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCotacao.fdqryCOTACAO_ITENS.ParamByName('cotl_cotacao').AsInteger := pId;
  DMCotacao.fdqryCOTACAO_ITENS.Open;
end;

procedure FecharCotacao(pId: Integer; pStatus: string);
var
  Query: TFDQuery;
  vProduto, vPosicao: Integer;
  vPreco: Currency;
  vGanhou: string;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCotacao.fdtrnsCotacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                                                                                                                          ');
    Query.SQL.Add('    tb_cotacao_lancamento.cotl_id,                                                                                                                                               ');
    Query.SQL.Add('    tb_cotacao_lancamento.cotl_fornecedor,                                                                                                                                       ');
    Query.SQL.Add('    tb_cotacao_lancamento.cotl_produto,                                                                                                                                          ');
    Query.SQL.Add('    tb_cotacao_lancamento.cotl_preco_digitado,                                                                                                                                   ');
    Query.SQL.Add('    tb_cotacao_lancamento.cotl_item_vencedor,                                                                                                                                    ');
    Query.SQL.Add('    tb_cotacao_lancamento.cotl_posicao                                                                                                                                           ');
    Query.SQL.Add(' from tb_cotacao_lancamento                                                                                                                                                      ');
    Query.SQL.Add('   left outer join tb_cotacao on (tb_cotacao_lancamento.cotl_empresa = tb_cotacao.cot_empresa) and (tb_cotacao_lancamento.cotl_cotacao = tb_cotacao.cot_id)                      ');
    Query.SQL.Add('   left outer join tb_fornecedor on (tb_cotacao_lancamento.cotl_empresa = tb_fornecedor.for_empresa) and (tb_cotacao_lancamento.cotl_fornecedor = tb_fornecedor.for_id)          ');
    Query.SQL.Add(' where                                                                                                                                                                           ');
    Query.SQL.Add('   (                                                                                                                                                                             ');
    Query.SQL.Add('      (tb_cotacao_lancamento.cotl_empresa = :cotl_empresa)                                                                                                                       ');
    Query.SQL.Add('   and                                                                                                                                                                           ');
    Query.SQL.Add('      (tb_cotacao_lancamento.cotl_cotacao = :cotl_cotacao)                                                                                                                       ');
    Query.SQL.Add('   )                                                                                                                                                                             ');
    Query.SQL.Add(' order by tb_cotacao_lancamento.cotl_produto_descricao,                                                                                                                          ');
    Query.SQL.Add('         tb_cotacao_lancamento.cotl_preco_digitado                                                                                                                               ');
    Query.ParamByName('cotl_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cotl_cotacao').AsInteger := pId;
    Query.Open;
    if Query.RecordCount > 0 then
    begin
      Query.First;
      while not(Query.Eof) do
      begin
        if ((vProduto = 0) or (vProduto <> Query.FieldByName('cotl_produto').AsInteger)) then
        begin
          vPosicao := 0;
          vPreco   := 0;
          vProduto := Query.FieldByName('cotl_produto').AsInteger;
        end;

        if ((vPreco = 0) or (vPreco <> Query.FieldByName('cotl_preco_digitado').AsCurrency)) then
        begin
          vPosicao := vPosicao + 1;
          vPreco   := Query.FieldByName('cotl_preco_digitado').AsCurrency;
        end;

        if (vPosicao = 1) then
          vGanhou := 'S'
        else
          vGanhou := 'N';

        UClassCotacao.AtualizarStatusItemFechamento(pId, Query.FieldByName('cotl_id').AsInteger, vPosicao, vGanhou);

        Query.Next
      end;
    end;
    Query.Close;

    UClassCotacao.AtualizarStatusCotacao(pId, pStatus);

    if (DMCotacao.fdtrnsCotacao.Active) then
      DMCotacao.fdtrnsCotacao.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarStatusCotacao(pId: Integer; pStatus: string);
var
  Query: TFDQuery;
  vProduto, vPosicao: Integer;
  vPreco: Currency;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCotacao.fdtrnsCotacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_COTACAO                                ');
    Query.SQL.Add(' set COT_STATUS = :COT_STATUS,                    ');
    Query.SQL.Add('     COT_DT_FECHAMENTO = :COT_DT_FECHAMENTO,      ');
    Query.SQL.Add('     COT_HORA_FECHAMENTO = :COT_HORA_FECHAMENTO   ');
    Query.SQL.Add(' where                                            ');
    Query.SQL.Add('    (COT_EMPRESA = :COT_EMPRESA)                  ');
    Query.SQL.Add('  and                                             ');
    Query.SQL.Add('    (COT_ID = :COT_ID)                            ');
    Query.ParamByName('COT_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('COT_ID').AsInteger      := pId;
    Query.ParamByName('COT_STATUS').AsString   := pStatus;
    Query.ParamByName('COT_DT_FECHAMENTO').AsDate := getNow;
    Query.ParamByName('COT_HORA_FECHAMENTO').AsTime := getNow;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AtualizarStatusItemFechamento(pId, pSequencial, pPosicao: Integer; pGanhou: string);
var
  Query: TFDQuery;
  vProduto, vPosicao: Integer;
  vPreco: Currency;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCotacao.fdtrnsCotacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_COTACAO_LANCAMENTO                     ');
    Query.SQL.Add(' set COTL_ITEM_VENCEDOR = :COTL_ITEM_VENCEDOR,    ');
    Query.SQL.Add('     COTL_POSICAO       = :COTL_POSICAO           ');
    Query.SQL.Add(' where                                            ');
    Query.SQL.Add('    (COTL_EMPRESA = :COTL_EMPRESA)                ');
    Query.SQL.Add('  and                                             ');
    Query.SQL.Add('    (COTL_COTACAO = :COTL_COTACAO)                ');
    Query.SQL.Add('  and                                             ');
    Query.SQL.Add('    (COTL_ID = :COTL_ID)                          ');
    Query.ParamByName('COTL_EMPRESA').AsInteger      := TGlobal.GetInstance.EmpId;
    Query.ParamByName('COTL_COTACAO').AsInteger      := pId;
    Query.ParamByName('COTL_ID').AsInteger           := pSequencial;
    Query.ParamByName('COTL_POSICAO').AsInteger      := pPosicao;
    Query.ParamByName('COTL_ITEM_VENCEDOR').AsString := pGanhou;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryRelCotacaoGanhador(pCotacao: Integer; pFornecedor: string);
begin
  // Abrir Query ganhadores
  DMCotacao.fdqryREL_GANHADORES.Close;
  DMCotacao.fdqryREL_GANHADORES.ParamByName('cotl_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCotacao.fdqryREL_GANHADORES.ParamByName('cotl_cotacao').AsInteger := pCotacao;
  DMCotacao.fdqryREL_GANHADORES.ParamByName('cotl_fornecedor').AsString := pFornecedor;
  DMCotacao.fdqryREL_GANHADORES.Open();
end;

end.
