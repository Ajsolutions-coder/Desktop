unit UClassControleGeladeira;

interface

Uses UClassGlobal, DB, System.SysUtils, UDMControleGeladeira, FireDAC.Comp.Client, UDMBase;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure AbrirQuery(pAbertura: TParametro);

  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);

//Itens
  procedure AbrirQueryListaItens(pAberturaItem : TParametro);
  procedure FecharQueryListaItens();
  procedure AbrirQueryItem(pAbertura: TParametro);
  procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastroItem(Botao, Acao: string);
  function SequencialItem(pFichaProducao: Integer): Integer;
  procedure ExcluirGeladeiraItem(pFichaProducao: integer);

  procedure AbrirQueryListaMovimentacao(pDataMov: TDate);

var
  vAcaoManutencao: string;
  QryAnterior, QryNovo: TFDQuery;
  QryItemAnterior, QryItemNovo: TFDQuery;

implementation

uses
  UClassAuditoria, UClassProduto;

procedure AbrirQueryLista();
begin
  DMControleGeladeira.fdqryLISTA_CONT_GELADEIRA.Close;
  DMControleGeladeira.fdqryLISTA_CONT_GELADEIRA.ParamByName('vit_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMControleGeladeira.fdqryLISTA_CONT_GELADEIRA.Open();
end;

procedure FecharQueryLista();
begin
  DMControleGeladeira.fdqryLISTA_CONT_GELADEIRA.Close;
  if (DMControleGeladeira.fdtrnsControleGeladeira.Active) then
    DMControleGeladeira.fdtrnsControleGeladeira.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  //   Abrir Query Lista Itens por casa dos campos calculados
  UClassControleGeladeira.AbrirQueryListaItens(pAbertura);

  // Abrir Query para manutenção da Pedido
  DMControleGeladeira.fdqryTB_CONT_GELADEIRA.Close;
  DMControleGeladeira.fdqryTB_CONT_GELADEIRA.ParamByName('vit_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMControleGeladeira.fdqryTB_CONT_GELADEIRA.ParamByName('vit_id').AsInteger := pAbertura.pInteger01;
  DMControleGeladeira.fdqryTB_CONT_GELADEIRA.Open;

  //   Abrir Query Lista Itens e composição de produtos novamente para utilizar a data de produção da capa
  UClassControleGeladeira.AbrirQueryListaItens(pAbertura);
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMControleGeladeira.fdtrnsControleGeladeira.StartTransaction;
  DMControleGeladeira.fdqryTB_CONT_GELADEIRA.Close;
  vAcaoManutencao := Acao;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    pAbertura.pInteger02 := 0;
    UClassControleGeladeira.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMControleGeladeira.fdqryTB_CONT_GELADEIRA.Insert;

    // 3 - Buscar o ultimo sequencial
    DMControleGeladeira.fdqryTB_CONT_GELADEIRAVIT_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMControleGeladeira.fdqryTB_CONT_GELADEIRAVIT_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_VITRINE');

    // 4 - Preecher os campos chave
    DMControleGeladeira.fdqryTB_CONT_GELADEIRAVIT_USUARIO.asinteger := TGlobal.GetInstance.UsuId;
    DMControleGeladeira.fdqryTB_CONT_GELADEIRAVIT_STATUS.AsString := 'A';

    // 5 - Aplicar um commit não cíclico
    if (DMControleGeladeira.fdqryTB_CONT_GELADEIRA.State in [dsEdit, dsInsert]) then
      DMControleGeladeira.fdqryTB_CONT_GELADEIRA.Post;

    if (DMControleGeladeira.fdtrnsControleGeladeira.Active) then
      DMControleGeladeira.fdtrnsControleGeladeira.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    DMControleGeladeira.fdqryTB_CONT_GELADEIRA.Edit;
  end;

  if (Acao = 'A') or (Acao = 'F')then
  begin
    // 1 - Abrir o dataset
    UClassControleGeladeira.AbrirQuery(pAbertura);

    // 2 - Colocar o dataset em modo de edição
    DMControleGeladeira.fdqryTB_CONT_GELADEIRA.Edit;

    if (Acao = 'F') then
      DMControleGeladeira.fdqryTB_CONT_GELADEIRAVIT_STATUS.AsString := 'F';

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMControleGeladeira.fdtrnsControleGeladeira;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMControleGeladeira.fdqryTB_CONT_GELADEIRA.SQL.Text;
    QryAnterior.ParamByName('vit_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('vit_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassControleGeladeira.AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vStatusNF: string;
  vAudID, vAudDescricao: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vAudID   := DMControleGeladeira.fdqryTB_CONT_GELADEIRAVIT_ID.AsString;
    vAudDescricao := 'REPOSIÇÃO GELADEIRA/VITRINE : ' + DMControleGeladeira.fdqryTB_CONT_GELADEIRAVIT_DT_EMISSAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') or (Acao = 'F') then
    begin
      //UClassControleGeladeira.CalcularValorGeladeira(Acao);

      // Gravar Nota Fiscal
      if (DMControleGeladeira.fdqryTB_CONT_GELADEIRA.State in [dsEdit, dsInsert]) then
        DMControleGeladeira.fdqryTB_CONT_GELADEIRA.Post;
    end
    else
    if (Acao = 'C') then
    begin
      // Cancelando o pedido
      DMControleGeladeira.fdqryTB_CONT_GELADEIRA.Edit;
      DMControleGeladeira.fdqryTB_CONT_GELADEIRAVIT_STATUS.AsString := 'C';
      DMControleGeladeira.fdqryTB_CONT_GELADEIRA.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Pedido de venda
      UClassControleGeladeira.ExcluirGeladeiraItem(DMControleGeladeira.fdqryTB_CONT_GELADEIRAVIT_ID.AsInteger);
      DMControleGeladeira.fdqryTB_CONT_GELADEIRA.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if Acao = 'F' then Acao := 'A';
      QryNovo := DMControleGeladeira.fdqryTB_CONT_GELADEIRA;
      UClassAuditoria.AuditarQuery('TB_VITRINE',
                                   'REPOSIÇÃO GELADEIRA/VITRINE',
                                   vAudID,
                                   vAudDescricao,
                                   Acao,
                                   getNow,
                                   QryAnterior,
                                   QryNovo,
                                   DMControleGeladeira.fdtrnsControleGeladeira,
                                   TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMControleGeladeira.fdtrnsControleGeladeira.Active) then
      DMControleGeladeira.fdtrnsControleGeladeira.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      if (not(DMControleGeladeira.fdqryTB_CONT_GELADEIRA.Active)) then
        Exit;
      // Excluir Pedido de venda
      UClassControleGeladeira.ExcluirGeladeiraItem(DMControleGeladeira.fdqryTB_CONT_GELADEIRAVIT_ID.AsInteger);
      DMControleGeladeira.fdqryTB_CONT_GELADEIRA.Delete;
      if (DMControleGeladeira.fdtrnsControleGeladeira.Active) then
        DMControleGeladeira.fdtrnsControleGeladeira.Commit;
    end
    else
    begin
      if (DMControleGeladeira.fdqryTB_CONT_GELADEIRA.State in [dsEdit]) then
        DMControleGeladeira.fdqryTB_CONT_GELADEIRA.Cancel;
      if (DMControleGeladeira.fdtrnsControleGeladeira.Active) then
        DMControleGeladeira.fdtrnsControleGeladeira.Rollback;
    end;
  end;
  // Fechar Query Manutenção Nota Fiscal
  DMControleGeladeira.fdqryTB_CONT_GELADEIRA.Close;
  // Fechar Query Itens
  // Fechar Query Lista Itens
  UClassControleGeladeira.FecharQueryListaItens;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

//Itens
procedure AbrirQueryListaItens(pAberturaItem : TParametro);
begin
  // Abrir Query Pedido Itens
  DMControleGeladeira.fdqryLISTA_CONT_GELADEIRA_ITEM.Close;
  DMControleGeladeira.fdqryLISTA_CONT_GELADEIRA_ITEM.ParamByName('viti_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMControleGeladeira.fdqryLISTA_CONT_GELADEIRA_ITEM.ParamByName('viti_vitrine').AsInteger := pAberturaItem.pInteger01;
  DMControleGeladeira.fdqryLISTA_CONT_GELADEIRA_ITEM.Open();
end;

procedure FecharQueryListaItens();
begin
  // Fechar Query Itens
  DMControleGeladeira.fdqryLISTA_CONT_GELADEIRA_ITEM.Close;
  if (DMControleGeladeira.fdtrnsControleGeladeira.Active) then
    DMControleGeladeira.fdtrnsControleGeladeira.CommitRetaining;
end;

procedure AbrirQueryItem(pAbertura: TParametro);
begin
  // Abrir Query para manutenção do Item do Pedido
  DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEM.Close;
  DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEM.ParamByName('viti_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEM.ParamByName('viti_vitrine').AsInteger := pAbertura.pInteger01;
  DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEM.ParamByName('viti_sequencial').AsInteger := pAbertura.pInteger02;
  DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEM.Open;
end;

procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
begin
  DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEM.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryItem(pAbertura);

    // 2 - Incluir o novo registro
    DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEM.Insert;

    // 3 - Buscar o ultimo sequencial
    DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEMVITI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEMVITI_VITRINE.AsInteger := pAbertura.pInteger01;
    DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEMVITI_SEQUENCIAL.AsInteger := SequencialItem(pAbertura.pInteger01);

    DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEMVITI_ORIGEM.AsString := 'MANUAL';
    DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEMVITI_ID_ORIGEM.AsInteger := pAbertura.pInteger01;

    DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEMVITI_QTDE.AsCurrency := 0;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEM.Edit;

    // Copiar Query para Auditar
    QryItemAnterior := TFDQuery.Create(nil);
    QryItemAnterior.Connection := DMBase.fdconBase;
    QryItemAnterior.Transaction := DMControleGeladeira.fdtrnsControleGeladeira;
    QryItemAnterior.Close;
    QryItemAnterior.SQL.Clear;
    QryItemAnterior.SQL.Text := DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEM.SQL.Text;
    QryItemAnterior.ParamByName('viti_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryItemAnterior.ParamByName('viti_vitrine').AsInteger := pAbertura.pInteger01;
    QryItemAnterior.ParamByName('viti_sequencial').AsInteger := pAbertura.pInteger02;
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
  vPedidoID, vDescPedido: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vPedidoID   := DMControleGeladeira.fdqryTB_CONT_GELADEIRAVIT_ID.AsString;
    vDescPedido := Copy('Item: ' + DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEMVITI_PRODUTO.AsString + ' - ' +
                   UClassProduto.RetornarDadosProduto(DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEMVITI_PRODUTO.AsInteger).PrdDescricao,01,100);
    if (Acao = 'I') or (Acao = 'V') or (Acao = 'A')then
    begin
      // Gravar Pedido
      if (DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEM.State in [dsEdit, dsInsert]) then
        DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEM.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir item pedido
      DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEM.Delete;
    end;
    // Auditar se Estiver Alterando Pedido e Ação do Item for diferente de Visualizar
    if (vAcaoManutencao = 'A') and (Acao <> 'V') then
    begin
      QryItemNovo := DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEM;
      UClassAuditoria.AuditarQuery('TB_VITRINE',
                                   'REPOSIÇÃO GELADEIRA/VITRINE ITEM',
                                   vPedidoID,
                                   vDescPedido,
                                   Acao,
                                   getNow,
                                   QryItemAnterior,
                                   QryItemNovo,
                                   DMControleGeladeira.fdtrnsControleGeladeira,
                                   TGlobal.GetInstance.UsuId);
    end;
    if (DMControleGeladeira.fdtrnsControleGeladeira.Active) then
      DMControleGeladeira.fdtrnsControleGeladeira.CommitRetaining;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEM.State in [dsEdit, dsInsert]) then
      DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEM.Cancel;
    if (DMControleGeladeira.fdtrnsControleGeladeira.Active) then
      DMControleGeladeira.fdtrnsControleGeladeira.Rollback;
  end;
  DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEM.Close;
end;

function SequencialItem(pFichaProducao: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMControleGeladeira.fdtrnsControleGeladeira;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_vitrine_itens.viti_sequencial), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_vitrine_itens                                                    ');
    Query.SQL.Add('where                                                                    ');
    Query.SQL.Add('  (tb_vitrine_itens.viti_empresa = :viti_empresa) and                    ');
    Query.SQL.Add('  (tb_vitrine_itens.viti_vitrine = :viti_vitrine)                        ');
    Query.ParamByName('viti_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('viti_vitrine').AsInteger := pFichaProducao;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure ExcluirGeladeiraItem(pFichaProducao: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMControleGeladeira.fdtrnsControleGeladeira;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_vitrine_itens                 ');
    Query.SQL.Add(' where (viti_empresa = :viti_empresa) and     ');
    Query.SQL.Add('      (viti_vitrine = :viti_vitrine)          ');
    Query.ParamByName('viti_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('viti_vitrine').AsInteger := pFichaProducao;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryListaMovimentacao(pDataMov: TDate);
begin
  // Abrir Query para manutenção do Item do Pedido
  DMControleGeladeira.fdqryLISTA_MOV_GELADEIRA.Close;
  DMControleGeladeira.fdqryLISTA_MOV_GELADEIRA.ParamByName('vit_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMControleGeladeira.fdqryLISTA_MOV_GELADEIRA.ParamByName('vit_dt_emissao').AsDate := pDataMov;
  DMControleGeladeira.fdqryLISTA_MOV_GELADEIRA.Open;
end;

end.
