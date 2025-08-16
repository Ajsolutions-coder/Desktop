unit UClassCotacaoProposta;

interface

uses UClassGlobal, UDMBase, SysUtils, Classes, StrUtils, db, FireDAC.Comp.Client, Controls;

type
  TCotacaoProposta = Class
  Protected
  Published
   class procedure AbrirQueryLista(pAbertura: TParametro);
   class procedure FecharQueryLista();
   class procedure AbrirQueryListaFornecedores(pAbertura: TParametro);
   class procedure AbrirQueryListaPropostasForn(pAbertura: TParametro);
   class procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
   class procedure FinalizarCadastro(Botao, Acao: string);
   class procedure AbrirQuery(pAbertura: TParametro);
   class procedure AbrirQueryLookups(pAcao: String);
   class procedure FecharQueryLookups();
   class procedure CalcularValor(Acao: string);
   class function AbrirManutencao(AOwner: TComponent; pAcao: String; pAbertura: TParametro): integer;
   class function VerificaExistenciaFornecedor(pCotacao, pFornecedor, pItem, pID: Integer): Integer;
   class function DesmarcarPropostas(pCotacao, pItem, pID: Integer): Boolean;
   class procedure DefinirFornecedorVencedor(pCotacao, pFornecedor: Integer);
   class procedure ExcluirCotacaoPropostas(pCotacao: Integer; pItem: Integer = 0);
   class procedure EscolherPropostasVencedoras(pCotacao: Integer; pTipo: Integer; pTodos: Boolean);
  End;

  var
    QryAnteriorItem, QryNovoItem: TFDQuery;

implementation

{ TCotacaoProposta }

uses UDMCotacao, UManCotacaoItem, UClassProduto, UClassAuditoria, UClassCotacao,
  UClassFornecedor, UManCotacaoProposta;

class function TCotacaoProposta.AbrirManutencao(AOwner: TComponent; pAcao: String;
  pAbertura: TParametro): integer;
begin
  result := 0;
  try
    FrmManCotacaoProposta := TFrmManCotacaoProposta.Create(AOwner, pAcao, pAbertura);
    if (FrmManCotacaoProposta.ShowModal = mrOk) then
      result := FrmManCotacaoProposta.ParametroAbertura.pInteger01
    else
      result := 0;
  finally
    FreeAndNil(FrmManCotacaoProposta);
  end;
end;

class procedure TCotacaoProposta.AbrirQuery(pAbertura: TParametro);
begin
  DMCotacao.fdqryTB_COTACAO_PROPOSTA.Close;
  DMCotacao.fdqryTB_COTACAO_PROPOSTA.ParamByName('cotp_cotacao').Asinteger := pAbertura.pInteger01;
  DMCotacao.fdqryTB_COTACAO_PROPOSTA.ParamByName('cotp_id').Asinteger := pAbertura.pInteger02;
  DMCotacao.fdqryTB_COTACAO_PROPOSTA.Open;
end;

class procedure TCotacaoProposta.AbrirQueryLista(pAbertura: TParametro);
begin
  DMCotacao.fdqryLISTA_COTACAO_PROPOSTA.Close;
  DMCotacao.fdqryLISTA_COTACAO_PROPOSTA.ParamByName('prd_empresa').Asinteger := TGlobal.GetInstance.EmpId;
  DMCotacao.fdqryLISTA_COTACAO_PROPOSTA.ParamByName('cotp_cotacao').Asinteger := pAbertura.pInteger01;
  DMCotacao.fdqryLISTA_COTACAO_PROPOSTA.ParamByName('cotp_item').Asinteger := pAbertura.pInteger02;
  DMCotacao.fdqryLISTA_COTACAO_PROPOSTA.Open;
end;

class procedure TCotacaoProposta.AbrirQueryListaFornecedores(
  pAbertura: TParametro);
begin
  DMCotacao.fdqryLISTA_FORNECEDORES.Close;
  DMCotacao.fdqryLISTA_FORNECEDORES.ParamByName('for_empresa').Asinteger := TGlobal.GetInstance.EmpId;
  DMCotacao.fdqryLISTA_FORNECEDORES.ParamByName('cotp_cotacao').Asinteger := pAbertura.pInteger01;
  DMCotacao.fdqryLISTA_FORNECEDORES.Open;
end;

class procedure TCotacaoProposta.AbrirQueryListaPropostasForn(
  pAbertura: TParametro);
begin
  DMCotacao.fdqryLISTA_PROPOSTAS_FORN.Close;
  DMCotacao.fdqryLISTA_PROPOSTAS_FORN.ParamByName('prd_empresa').Asinteger := TGlobal.GetInstance.EmpId;
  DMCotacao.fdqryLISTA_PROPOSTAS_FORN.ParamByName('cotp_cotacao').Asinteger := pAbertura.pInteger01;
  DMCotacao.fdqryLISTA_PROPOSTAS_FORN.ParamByName('cotp_fornecedor').Asinteger := pAbertura.pInteger02;
  DMCotacao.fdqryLISTA_PROPOSTAS_FORN.Open;
end;

class procedure TCotacaoProposta.AbrirQueryLookups(pAcao: String);
begin
  UClassFornecedor.AbrirQueryPesquisa();
end;

class procedure TCotacaoProposta.CalcularValor(Acao: string);
begin
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    // Calcular Valor Produtos ou SubTotal (Qtde * Unitário)
    DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_VALOR_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar((DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_QUANTIDADE.AsFloat
                                                                                                   * DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_VALOR_UNITARIO.AsFloat), 2);

    if (DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_FATOR_CONVERSAO.AsString = 'M') then
      DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_QTDE_CONVERTIDO.AsFloat := (DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_QUANTIDADE.AsFloat
                                                                                  * DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_QTDE_CONVERSAO.AsFloat)
    else // Se for Dividir
    if (DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_FATOR_CONVERSAO.AsString = 'D') then
      DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_QTDE_CONVERTIDO.AsFloat := (DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_QUANTIDADE.AsFloat
                                                                                  / DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_QTDE_CONVERSAO.AsFloat)
    else
      DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_QTDE_CONVERTIDO.AsFloat := (DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_QUANTIDADE.AsFloat);

    DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_VALOR_UNIT_CONVERTIDO.AsCurrency := TGlobal.GetInstance.Arredondar((DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_VALOR_TOTAL.AsCurrency
                                                                                                   / DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_QTDE_CONVERTIDO.AsFloat), 2);
  end;
end;

class procedure TCotacaoProposta.DefinirFornecedorVencedor(pCotacao,
  pFornecedor: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCotacao.fdtrnsCotacao;
    Query.Close;
    Query.SQL.Clear;
    // Desmarcar todas propostas onde existe esse fornecedor
    Query.SQL.Add(' update tb_cotacao_proposta set                               ');
    Query.SQL.Add('     tb_cotacao_proposta.cotp_vencedor = ''N''                ');
    Query.SQL.Add(' where                                                        ');
    Query.SQL.Add('       (tb_cotacao_proposta.cotp_cotacao = :cotp_cotacao)     ');
    Query.SQL.Add('       and                                                    ');
    Query.SQL.Add('       (tb_cotacao_proposta.cotp_item in (select p.cotp_item  ');
    Query.SQL.Add('                  from tb_cotacao_proposta p                  ');
    Query.SQL.Add('                  where                                       ');
    Query.SQL.Add('                  p.cotp_cotacao = :cotp_cotacao              ');
    Query.SQL.Add('                  and                                         ');
    Query.SQL.Add('                  p.cotp_fornecedor = :cotp_fornecedor)       ');
    Query.SQL.Add('       )                                                      ');
    Query.ParamByName('cotp_cotacao').AsInteger  := pCotacao;
    Query.ParamByName('cotp_fornecedor').AsInteger   := pFornecedor;
    Query.ExecSQL;

    // Marcar propostas desse fornecedor
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_cotacao_proposta set                                 ');
    Query.SQL.Add('     tb_cotacao_proposta.cotp_vencedor = ''S''                  ');
    Query.SQL.Add(' where                                                          ');
    Query.SQL.Add('       (tb_cotacao_proposta.cotp_cotacao = :cotp_cotacao)       ');
    Query.SQL.Add('      and                                                       ');
    Query.SQL.Add('       (tb_cotacao_proposta.cotp_fornecedor = :cotp_fornecedor) ');
    Query.ParamByName('cotp_cotacao').AsInteger  := pCotacao;
    Query.ParamByName('cotp_fornecedor').AsInteger   := pFornecedor;
    Query.ExecSQL;

  finally
    FreeAndNil(Query);
  end;
end;

class function TCotacaoProposta.DesmarcarPropostas(pCotacao, pItem,
  pID: Integer): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCotacao.fdtrnsCotacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_cotacao_proposta set                           ');
    Query.SQL.Add('     tb_cotacao_proposta.cotp_vencedor = ''N''            ');
    Query.SQL.Add(' where                                                    ');
    Query.SQL.Add('       (tb_cotacao_proposta.cotp_cotacao = :cotp_cotacao) ');
    Query.SQL.Add('      and                                                 ');
    Query.SQL.Add('       (tb_cotacao_proposta.cotp_item = :cotp_item)       ');
    Query.SQL.Add('      and                                                 ');
    Query.SQL.Add('       (tb_cotacao_proposta.cotp_id <> :cotp_id)          ');

    Query.ParamByName('cotp_cotacao').AsInteger  := pCotacao;
    Query.ParamByName('cotp_item').AsInteger   := pItem;
    Query.ParamByName('cotp_id').AsInteger   := pId;
    Query.ExecSQL;

  finally
    FreeAndNil(Query);
  end;
end;

class procedure TCotacaoProposta.EscolherPropostasVencedoras(pCotacao,
  pTipo: Integer; pTodos: Boolean);
var
  QueryItens, Query: TFDQuery;
begin
  // 1 - Melhor Preço
  // 2 - Melhor Data Entrega
  // 3 - Melhor Prazo Pagamento
  // 4 - Fornecedor Selecionado
  // 5 - Melhor Pontuação

  QueryItens := TFDQuery.Create(nil);
  try
    QueryItens.Connection := DMBase.fdconBase;
    QueryItens.Transaction := DMCotacao.fdtrnsCotacao;

    QueryItens.Close;
    // Exclui todos os itens
    QueryItens.Close;
    QueryItens.SQL.Clear;
    QueryItens.SQL.Add(' select                                                          ');
    QueryItens.SQL.Add('     tb_cotacao_item.coti_cotacao,                               ');
    QueryItens.SQL.Add('     tb_cotacao_item.coti_id                                     ');
    QueryItens.SQL.Add(' from tb_cotacao_item                                            ');
    QueryItens.SQL.Add(' where (tb_cotacao_item.coti_cotacao = :coti_cotacao)            ');

    if not(pTodos) then
    begin
      QueryItens.SQL.Add(' and                                                             ');
      QueryItens.SQL.Add(' not exists(select                                               ');
      QueryItens.SQL.Add('      tb_cotacao_proposta.cotp_id                                ');
      QueryItens.SQL.Add(' from tb_cotacao_proposta                                        ');
      QueryItens.SQL.Add(' where                                                           ');
      QueryItens.SQL.Add('       (tb_cotacao_proposta.cotp_cotacao = :coti_cotacao)        ');
      QueryItens.SQL.Add('    and                                                          ');
      QueryItens.SQL.Add('       (tb_cotacao_proposta.cotp_item = tb_cotacao_item.coti_id) ');
      QueryItens.SQL.Add('    and                                                          ');
      QueryItens.SQL.Add('       (tb_cotacao_proposta.cotp_vencedor = ''S''))              ');
    end;

    QueryItens.ParamByName('coti_cotacao').AsInteger := pCotacao;
    QueryItens.Open;
    QueryItens.FetchAll;
    QueryItens.First;

    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMCotacao.fdtrnsCotacao;
      while not(QueryItens.Eof) do
      begin
        DesmarcarPropostas(pCotacao, QueryItens.FieldByName('coti_id').Asinteger, 0);

        Query.SQL.Clear;
        Query.SQL.Add(' update tb_cotacao_proposta set             ');
        Query.SQL.Add(' tb_cotacao_proposta.cotp_vencedor = ''S''  ');
        Query.SQL.Add(' where                                      ');
        Query.SQL.Add('   tb_cotacao_proposta.cotp_cotacao = :cotacao ');
        Query.SQL.Add(' and                                         ');
        Query.SQL.Add('   tb_cotacao_proposta.cotp_id in            ');
        Query.SQL.Add('   (select first 1 pp.cotp_id                ');
        Query.SQL.Add('    from tb_cotacao_proposta pp              ');
        Query.SQL.Add('    where pp.cotp_cotacao = :cotacao         ');
        Query.SQL.Add('    and pp.cotp_item = :item                 ');

        if (pTipo = 1) then
          Query.SQL.Add('    order by pp.cotp_valor_unit_convertido)  ')
        else
        if (pTipo = 2) then
          Query.SQL.Add('    order by pp.cotp_dias_entregar)  ')
        else
        if (pTipo = 3) then
          Query.SQL.Add('    order by pp.cotp_prazo_pagto desc)  ')
        else
        if (pTipo = 5) then
          Query.SQL.Add('    order by pp.cotp_total_pontos desc)  ');


        Query.ParamByName('cotacao').AsInteger  := pCotacao;
        Query.ParamByName('item').AsInteger   := QueryItens.FieldByName('coti_id').Asinteger;
        Query.ExecSQL;

        QueryItens.Next;
      end;
    finally
      FreeAndNil(Query);
    end;
  finally
    FreeAndNil(QueryItens);
  end;
end;

class procedure TCotacaoProposta.ExcluirCotacaoPropostas(pCotacao,
  pItem: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCotacao.fdtrnsCotacao;

    Query.Close;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_cotacao_proposta      ');
    Query.SQL.Add(' where                                ');
    Query.SQL.Add('      (cotp_cotacao = :cotp_cotacao)  ');
    if (pItem > 0) then
      Query.SQL.Add('  and (cotp_item = :cotp_item)  ');

    Query.ParamByName('cotp_cotacao').AsInteger := pCotacao;
    if (pItem > 0) then
      Query.ParamByName('cotp_item').AsInteger := pItem;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

class procedure TCotacaoProposta.FecharQueryLista;
begin
  DMCotacao.fdqryLISTA_COTACAO_PROPOSTA.Close;
end;

class procedure TCotacaoProposta.FecharQueryLookups;
begin
  UClassFornecedor.FecharQueryPesquisa;
end;

class procedure TCotacaoProposta.FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vPedidoID, vDescPedido: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vPedidoID   := DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_COTACAO.AsString;
    vDescPedido := Copy('Item: ' + DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_PRODUTO.AsString + ' - ' + UClassProduto.RetornarDadosProduto(DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_PRODUTO.AsInteger).PrdDescricao,01,100);
    if (Acao = 'I') or (Acao = 'V') or (Acao = 'A')then
    begin
      Self.CalcularValor(Acao);

      // Gravar Pedido
      if (DMCotacao.fdqryTB_COTACAO_PROPOSTA.State in [dsEdit, dsInsert]) then
        DMCotacao.fdqryTB_COTACAO_PROPOSTA.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir item pedido
      DMCotacao.fdqryTB_COTACAO_PROPOSTA.Delete;
    end;
    // Auditar se Estiver Alterando Pedido e Ação do Item for diferente de Visualizar
    if (vAcaoManutencao = 'A') and (Acao <> 'V') then
    begin
      QryNovoItem := DMCotacao.fdqryTB_COTACAO_PROPOSTA;
      UClassAuditoria.AuditarQuery('TB_COTACAO', 'COTACAO PROPOSTA', vPedidoID, vDescPedido, Acao, getNow, QryAnteriorItem, QryNovoItem, DMCotacao.fdtrnsCotacao, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMCotacao.fdqryTB_COTACAO_PROPOSTA.State in [dsEdit, dsInsert]) then
      DMCotacao.fdqryTB_COTACAO_PROPOSTA.Cancel;
  end;
  DMCotacao.fdqryTB_COTACAO_PROPOSTA.Close;
end;

class procedure TCotacaoProposta.IniciarCadastro(Acao: string;
  pAbertura: TParametro);
begin
  DMCotacao.fdqryTB_COTACAO_PROPOSTA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    Self.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMCotacao.fdqryTB_COTACAO_PROPOSTA.Insert;

    // 3 - Buscar o ultimo sequencial
//    DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_COTACAO.AsInteger := pAbertura.pInteger01;
    DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_COTACAO_PROPOSTA', False);
    DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_ITEM.AsInteger := pAbertura.pInteger03;
    DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_PRODUTO.AsInteger := pAbertura.pInteger04;
    DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_FATOR_CONVERSAO.AsString := 'M';
    DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_QTDE_CONVERSAO.AsFloat := 1;
    DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_QUANTIDADE.AsFloat := pAbertura.pCurrency01;
    DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_UN.AsString := pAbertura.pString01;
    DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_VENCEDOR.AsString := 'N';

    // 4 - Preecher os campos chave
//    DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_STATUS.AsString := 'A';
    DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_VALOR_UNITARIO.AsCurrency := 0;
    DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_VALOR_TOTAL.AsCurrency := 0;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    Self.AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMCotacao.fdqryTB_COTACAO_PROPOSTA.Edit;

    // Copiar Query para Auditar
    QryAnteriorItem := TFDQuery.Create(nil);
    QryAnteriorItem.Connection := DMBase.fdconBase;
    QryAnteriorItem.Transaction := DMCotacao.fdtrnsCotacao;
    QryAnteriorItem.Close;
    QryAnteriorItem.SQL.Clear;
    QryAnteriorItem.SQL.Text := DMCotacao.fdqryTB_COTACAO_PROPOSTA.SQL.Text;
    QryAnteriorItem.ParamByName('cotp_id').AsInteger := pAbertura.pInteger02;
    QryAnteriorItem.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    Self.AbrirQuery(pAbertura);
  end;
end;

class function TCotacaoProposta.VerificaExistenciaFornecedor(pCotacao,
  pFornecedor, pItem, pID: Integer): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCotacao.fdtrnsCotacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                ');
    Query.SQL.Add('     tb_cotacao_proposta.cotp_id                        ');
    Query.SQL.Add(' from tb_cotacao_proposta                                  ');
    Query.SQL.Add(' where                                                 ');
    Query.SQL.Add('       (tb_cotacao_proposta.cotp_cotacao = :cotp_cotacao)  ');
    Query.SQL.Add('      and                                              ');
    Query.SQL.Add('       (tb_cotacao_proposta.cotp_fornecedor = :cotp_fornecedor)  ');
    Query.SQL.Add('      and                                              ');
    Query.SQL.Add('       (tb_cotacao_proposta.cotp_item = :cotp_item)     ');
    Query.SQL.Add('      and                                              ');
    Query.SQL.Add('       (tb_cotacao_proposta.cotp_id <> :cotp_id)           ');

    Query.ParamByName('cotp_cotacao').AsInteger  := pCotacao;
    Query.ParamByName('cotp_fornecedor').AsInteger := pFornecedor;
    Query.ParamByName('cotp_item').AsInteger   := pItem;
    Query.ParamByName('cotp_id').AsInteger   := pId;
    Query.Open;

    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('cotp_id').AsInteger
    else
      Result := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

end.
