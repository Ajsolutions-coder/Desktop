unit UClassNotaSerieD;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils, Vcl.Forms,
     Vcl.Controls, Vcl.Dialogs;

  procedure AbrirQueryLista;
  procedure FecharQueryLista();

  procedure FinalizarCadastro(Botao, Acao: string);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure FiltrarQuery(pStatus, pNumero: string;  pDataInicial, pDataFinal: TDate);

  // Itens
  procedure AbrirQueryItem(pAbertura: TParametro);
  procedure AbrirQueryListaItens(pAberturaItem: TParametro);
  procedure FecharQueryListaItens();
  procedure FinalizarCadastroItem(Botao, Acao: string);
  procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
  procedure ExcluirItens(pNotaFiscal: integer);

  procedure MudarStatusSerieD(pStatus: String);
  procedure AbrirQueryPesquisaSerieD(pID, pItem: Integer);
  procedure FecharQueryPesquisaSerieD();
  procedure CancelarSerieDItem(pID, pItem: integer; pAcao: string);
  procedure CalcularSerieD(Acao: string);
  function VerificaSeExisteNotaSerieD(pId: Integer): Boolean;
  procedure ExcluirNotaSerieD(pSerieD: Integer; pTransacao: TFDTransaction);
  procedure ExcluirSerieDItem(pSerieD: Integer; pTransacao: TFDTransaction);

  function SequencialSerieDItens(pCotacao: Integer): Integer;
  procedure CalcularValorSerieDItem(AcaoItem: string);

  procedure AbrirQueryRelItensVendidos(pStatus: string; pDataIncial, pDataFinal: TDate);
  procedure MovimentarEstoque(pAcao : string);

  var
  // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;
    QryItemAnterior, QryItemNovo: TFDQuery;
    vAcaoManutencao: string; // Variavel que vai controlar a Ação do formulario de Manutenção
                             // Importante para verificar se Manutenção Abriu como Edição grava Auditoria dos Itens

implementation

uses UDMNotaSerieD, UDMAuditoria, UClassAuditoria, UClassProduto;

procedure AbrirQueryLista;
begin
  DMNotaSerieD.fdqryLISTA_SERIE_D.Close;
  DMNotaSerieD.fdqryLISTA_SERIE_D.ParamByName('nfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaSerieD.fdqryLISTA_SERIE_D.Open();
end;

procedure FecharQueryLista;
begin
  DMNotaSerieD.fdqryLISTA_SERIE_D.Close;
  if (DMNotaSerieD.fdtrnsNotaSerieD.Active) then
    DMNotaSerieD.fdtrnsNotaSerieD.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // AbrirQuery Itens
  UClassNotaSerieD.AbrirQueryItem(pAbertura);

  DMNotaSerieD.fdqryTB_SERIE_D.Close;
  DMNotaSerieD.fdqryTB_SERIE_D.ParamByName('nfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaSerieD.fdqryTB_SERIE_D.ParamByName('nfc_id').AsInteger := pAbertura.pInteger01;
  DMNotaSerieD.fdqryTB_SERIE_D.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vNotaID, vNotaData: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vNotaID   := DMNotaSerieD.fdqryTB_SERIE_DNFC_ID.AsString;
    vNotaData := 'Data Venda: ' + DMNotaSerieD.fdqryTB_SERIE_DNFC_DT_VENDA.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      DMNotaSerieD.fdqryLISTA_SERIE_D_ITENS.Refresh;
      UClassNotaSerieD.CalcularSerieD(Acao);

      if ((Acao = 'I') or (Acao = 'A')) then
        UClassNotaSerieD.MovimentarEstoque(Acao);

      // Gravar Nota Fiscal
      if (DMNotaSerieD.fdqryTB_SERIE_D.State in [dsEdit, dsInsert]) then
        DMNotaSerieD.fdqryTB_SERIE_D.Post;
    end
    else
    if (Acao = 'E') then
    begin
       // Excluir Itens
      UClassNotaSerieD.ExcluirItens(DMNotaSerieD.fdqryTB_SERIE_DNFC_ID.AsInteger);

      // Excluir
      DMNotaSerieD.fdqryTB_SERIE_D.Delete;
    end
    else
    if (Acao = 'C') then
    begin
      // Cancelando a cotação
      DMNotaSerieD.fdqryTB_SERIE_D.Edit;
      DMNotaSerieD.fdqryTB_SERIE_DNFC_SITUACAO.AsString := 'C';
      DMNotaSerieD.fdqryTB_SERIE_D.Post;

      UClassNotaSerieD.MovimentarEstoque(Acao);
    end;

    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMNotaSerieD.fdqryTB_SERIE_D;
      UClassAuditoria.AuditarQuery('TB_NOTA_FISCAL_CONSUMIDOR', 'NOTA SERIA D', vNotaID, vNotaData, Acao, getNow, QryAnterior, QryNovo, DMNotaSerieD.fdtrnsNotaSerieD, TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMNotaSerieD.fdtrnsNotaSerieD.Active) then
      DMNotaSerieD.fdtrnsNotaSerieD.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      if (not(DMNotaSerieD.fdqryTB_SERIE_D.Active)) then
        Exit;
      // Excluir Itens
      UClassNotaSerieD.ExcluirItens(DMNotaSerieD.fdqryTB_SERIE_DNFC_ID.AsInteger);
      // Excluir
      DMNotaSerieD.fdqryTB_SERIE_D.Delete;
      if (DMNotaSerieD.fdtrnsNotaSerieD.Active) then
        DMNotaSerieD.fdtrnsNotaSerieD.Commit;
    end
    else
    begin
      if (DMNotaSerieD.fdqryTB_SERIE_D.State in [dsEdit]) then
        DMNotaSerieD.fdqryTB_SERIE_D.Cancel;
      if (DMNotaSerieD.fdtrnsNotaSerieD.Active) then
        DMNotaSerieD.fdtrnsNotaSerieD.Rollback;
    end;
  end;
  // Fechar Query Lista Itens
  UClassNotaSerieD.FecharQueryListaItens;
  // Fechar Query Manutenção
  DMNotaSerieD.fdqryTB_SERIE_D.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMNotaSerieD.fdtrnsNotaSerieD.StartTransaction;
  DMNotaSerieD.fdqryTB_SERIE_D.Close;
  if (Acao = 'I') then
  begin
    pAbertura.pInteger01 := 0;
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMNotaSerieD.fdqryTB_SERIE_D.Insert;

    // 3 - Buscar o ultimo sequencial
    DMNotaSerieD.fdqryTB_SERIE_DNFC_EMPRESA.AsInteger   := TGlobal.GetInstance.EmpId;
    DMNotaSerieD.fdqryTB_SERIE_DNFC_ID.AsInteger        := TGlobal.GetInstance.proximoID('TB_NOTA_FISCAL_CONSUMIDOR');
    DMNotaSerieD.fdqryTB_SERIE_DNFC_DT_VENDA.AsDateTime := getNow;

    // 4 - Preecher os campos chave
    DMNotaSerieD.fdqryTB_SERIE_DNFC_SITUACAO.AsString         := 'A';
    DMNotaSerieD.fdqryTB_SERIE_DNFC_VALOR_TOTAL.AsCurrency    := 0;
    DMNotaSerieD.fdqryTB_SERIE_DNFC_SUB_TOTAL.AsCurrency      := 0;
    DMNotaSerieD.fdqryTB_SERIE_DNFC_VALOR_DESCONTO.AsCurrency := 0;
    DMNotaSerieD.fdqryTB_SERIE_DNFC_USUARIO.AsInteger         := TGlobal.GetInstance.UsuId;

    // 5 - Aplicar um commit não cíclico
    if (DMNotaSerieD.fdqryTB_SERIE_D.State in [dsEdit, dsInsert]) then
      DMNotaSerieD.fdqryTB_SERIE_D.Post;

    if (DMNotaSerieD.fdtrnsNotaSerieD.Active) then
      DMNotaSerieD.fdtrnsNotaSerieD.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    DMNotaSerieD.fdqryTB_SERIE_D.Edit;
  end
  else
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMNotaSerieD.fdqryTB_SERIE_D.Edit;
  end
  else
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end
  else
  if (Acao = 'C') then
    AbrirQuery(pAbertura);
end;

procedure FiltrarQuery(pStatus, pNumero: string;  pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMNotaSerieD.fdqryLISTA_SERIE_D.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaSerieD.fdqryLISTA_SERIE_D);
  DMNotaSerieD.fdqryLISTA_SERIE_D.SQL.Clear;
  DMNotaSerieD.fdqryLISTA_SERIE_D.SQL.Add(SqlPadrao);
  DMNotaSerieD.fdqryLISTA_SERIE_D.SQL.Add(' where (tb_nota_fiscal_consumidor.nfc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pStatus <> EmptyStr) then
    DMNotaSerieD.fdqryLISTA_SERIE_D.SQL.Add(' and (tb_nota_fiscal_consumidor.nfc_situacao = ' + QuotedStr(pStatus) + ' )');

  if (pNumero <> EmptyStr) then
    DMNotaSerieD.fdqryLISTA_SERIE_D.SQL.Add(' and (tb_nota_fiscal_consumidor.nfc_numero = ' + QuotedStr(pNumero) + ' )');

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMNotaSerieD.fdqryLISTA_SERIE_D.SQL.Add(' and (tb_nota_fiscal_consumidor.nfc_dt_venda between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  DMNotaSerieD.fdqryLISTA_SERIE_D.SQL.Add(' order by tb_nota_fiscal_consumidor.nfc_id desc');
  DMNotaSerieD.fdqryLISTA_SERIE_D.Open();
end;

// Item
procedure AbrirQueryListaItens(pAberturaItem: TParametro);
begin
  DMNotaSerieD.fdqryLISTA_SERIE_D_ITENS.ParamByName('nfci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaSerieD.fdqryLISTA_SERIE_D_ITENS.ParamByName('nfci_numero_nota').AsInteger := pAberturaItem.pInteger01;
  DMNotaSerieD.fdqryLISTA_SERIE_D_ITENS.Open();
end;

procedure AbrirQueryItem(pAbertura: TParametro);
begin
  AbrirQueryListaItens(pAbertura);

  // Abrir Query para manutenção de Nota Série D
  DMNotaSerieD.fdqryTB_SERIE_D_ITEM.Close;
  DMNotaSerieD.fdqryTB_SERIE_D_ITEM.ParamByName('nfci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaSerieD.fdqryTB_SERIE_D_ITEM.ParamByName('nfci_numero_nota').AsInteger := pAbertura.pInteger01;
  DMNotaSerieD.fdqryTB_SERIE_D_ITEM.ParamByName('nfci_sequencia').AsInteger := pAbertura.pInteger02;
  DMNotaSerieD.fdqryTB_SERIE_D_ITEM.Open;
end;

procedure FecharQueryListaItens();
begin
   DMNotaSerieD.fdqryLISTA_SERIE_D_ITENS.Close;
  if (DMNotaSerieD.fdtrnsNotaSerieD.Active) then
    DMNotaSerieD.fdtrnsNotaSerieD.CommitRetaining;
end;

procedure FinalizarCadastroItem(Botao, Acao: string);
var
  mensagem: string;
  vSerieDID, vSerieDItem: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vSerieDID   := DMNotaSerieD.fdqryTB_SERIE_DNFC_ID.AsString;
    vSerieDItem := 'Item: ' + DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_PRODUTO.AsString;
    if (Acao = 'I') or (Acao = 'V') or (Acao = 'A') then
    begin
      // Gravar
      if (DMNotaSerieD.fdqryTB_SERIE_D_ITEM.State in [dsEdit, dsInsert]) then
        DMNotaSerieD.fdqryTB_SERIE_D_ITEM.Post;

      DMNotaSerieD.fdqryLISTA_SERIE_D_ITENS.Refresh;
      UClassNotaSerieD.CalcularSerieD(Acao);
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir
      DMNotaSerieD.fdqryTB_SERIE_D_ITEM.Delete;

      DMNotaSerieD.fdqryLISTA_SERIE_D_ITENS.Refresh;
      UClassNotaSerieD.CalcularSerieD(Acao);
    end;
    // Auditar se Estiver Alterando OS e Ação do Item for diferente de Visualizar
    if (vAcaoManutencao = 'A') and (Acao <> 'V') then
    begin
      QryItemNovo := DMNotaSerieD.fdqryTB_SERIE_D_ITEM;
      UClassAuditoria.AuditarQuery('TB_NOTA_FISCAL_CONSUMIDOR_ITEM', 'NOTA SERIE D ITEM', vSerieDID, vSerieDItem, Acao, getNow, QryItemAnterior, QryItemNovo, DMNotaSerieD.fdtrnsNotaSerieD, TGlobal.GetInstance.UsuId);
    end;
    if (DMNotaSerieD.fdtrnsNotaSerieD.Active) then
      DMNotaSerieD.fdtrnsNotaSerieD.CommitRetaining;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMNotaSerieD.fdqryTB_SERIE_D_ITEM.State in [dsEdit, dsInsert]) then
      DMNotaSerieD.fdqryTB_SERIE_D_ITEM.Cancel;
  end;
  DMNotaSerieD.fdqryTB_SERIE_D_ITEM.Close;
end;

procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
begin
  DMNotaSerieD.fdqryTB_SERIE_D_ITEM.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryItem(pAbertura);

    // 2 - Incluir o novo registro
    DMNotaSerieD.fdqryTB_SERIE_D_ITEM.Insert;

    // 3 - Buscar o ultimo sequencial
    DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_EMPRESA.AsInteger     := TGlobal.GetInstance.EmpId;
    DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_NUMERO_NOTA.AsInteger := pAbertura.pInteger01;
    DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_SEQUENCIA.AsInteger   := SequencialSerieDItens(pAbertura.pInteger01);
    DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_SITUACAO.AsString     := 'A';

    // 4 - Preecher os campos chave
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMNotaSerieD.fdqryTB_SERIE_D_ITEM.Edit;

    // Copiar Query para Auditar
    QryItemAnterior := TFDQuery.Create(nil);
    QryItemAnterior.Connection := DMBase.fdconBase;
    QryItemAnterior.Transaction := DMNotaSerieD.fdtrnsNotaSerieD;
    QryItemAnterior.Close;
    QryItemAnterior.SQL.Clear;
    QryItemAnterior.SQL.Text := DMNotaSerieD.fdqryTB_SERIE_D_ITEM.SQL.Text;
    QryItemAnterior.ParamByName('nfci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryItemAnterior.ParamByName('nfci_numero_nota').AsInteger := pAbertura.pInteger01;
    QryItemAnterior.ParamByName('nfci_sequencia').AsInteger := pAbertura.pInteger02;
    QryItemAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
  end;
end;

procedure ExcluirItens(pNotaFiscal: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaSerieD.fdtrnsNotaSerieD;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_nota_fiscal_consumidor_item   ');
    Query.SQL.Add(' where (nfci_empresa = :nfci_empresa) and     ');
    Query.SQL.Add('      (nfci_numero_nota = :nfci_numero_nota)  ');
    Query.ParamByName('nfci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfci_numero_nota').AsInteger := pNotaFiscal;
    Query.ExecSQL;
    if (DMNotaSerieD.fdtrnsNotaSerieD.Active) then
      DMNotaSerieD.fdtrnsNotaSerieD.CommitRetaining;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure MudarStatusSerieD(pStatus: String);
begin
  if not(DMNotaSerieD.fdqryTB_SERIE_D.State in [dsInsert, dsEdit]) then
    DMNotaSerieD.fdqryTB_SERIE_D.Edit;

  DMNotaSerieD.fdqryTB_SERIE_DNFC_SITUACAO.AsString := pStatus;
  DMNotaSerieD.fdqryTB_SERIE_D.Post;

  // 5 - Aplicar um commit não cíclico
  if (DMNotaSerieD.fdtrnsNotaSerieD.Active) then
    DMNotaSerieD.fdtrnsNotaSerieD.CommitRetaining;

  // Voltar query para Edição
  DMNotaSerieD.fdqryTB_SERIE_D.Edit;
end;

procedure CancelarSerieDItem(pID, pItem: integer; pAcao: string);
begin
  // 1 - Abrir o dataset
  UClassNotaSerieD.AbrirQueryPesquisaSerieD(pID, pItem);

  DMNotaSerieD.fdqryPESQUISA_SERIE_D_ITEM.Locate('NFCI_SEQUENCIA', pItem);

  DMNotaSerieD.fdqryPESQUISA_SERIE_D_ITEM.Edit;
    DMNotaSerieD.fdqryPESQUISA_SERIE_D_ITEMNFCI_SITUACAO.AsString := 'C';
  DMNotaSerieD.fdqryPESQUISA_SERIE_D_ITEM.Post;

  // 5 - Aplicar um commit não cíclico
  if (DMNotaSerieD.fdtrnsNotaSerieD.Active) then
    DMNotaSerieD.fdtrnsNotaSerieD.CommitRetaining;

  UClassNotaSerieD.CalcularSerieD(pAcao);

  // Fechar Query
  FecharQueryPesquisaSerieD();
end;

procedure AbrirQueryPesquisaSerieD(pID, pItem: Integer);
begin
  DMNotaSerieD.fdqryPESQUISA_SERIE_D_ITEM.Close;
  DMNotaSerieD.fdqryPESQUISA_SERIE_D_ITEM.ParamByName('ncfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaSerieD.fdqryPESQUISA_SERIE_D_ITEM.ParamByName('nfci_id').AsInteger := pID;
  DMNotaSerieD.fdqryPESQUISA_SERIE_D_ITEM.ParamByName('nfci_sequencia').AsInteger := pItem;
  DMNotaSerieD.fdqryPESQUISA_SERIE_D_ITEM.Open;
end;

procedure FecharQueryPesquisaSerieD();
begin
  DMNotaSerieD.fdqryPESQUISA_SERIE_D_ITEM.Close;
end;

procedure CalcularSerieD(Acao: string);
begin
  if ((Acao = 'A') or (Acao = 'I')) then
  begin
    DMNotaSerieD.fdqryTB_SERIE_DCalcFields(DMNotaSerieD.fdqryTB_SERIE_D);

    //Atualizo o total do cupom
    DMNotaSerieD.fdqryTB_SERIE_DNFC_SUB_TOTAL.AsCurrency       := DMNotaSerieD.fdqryTB_SERIE_DFC_SUB_TOTAL.AsCurrency;
    DMNotaSerieD.fdqryTB_SERIE_DNFC_VALOR_DESCONTO.AsCurrency  := DMNotaSerieD.fdqryTB_SERIE_DFC_DESCONTO.AsCurrency;
    DMNotaSerieD.fdqryTB_SERIE_DNFC_VALOR_ACRESCIMO.AsCurrency := DMNotaSerieD.fdqryTB_SERIE_DFC_ACRESCIMO.AsCurrency;
    DMNotaSerieD.fdqryTB_SERIE_DNFC_VALOR_TOTAL.AsCurrency     := DMNotaSerieD.fdqryTB_SERIE_DFC_VALOR_TOTAL.AsCurrency;
  end;
end;

function VerificaSeExisteNotaSerieD(pId: Integer): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaSerieD.fdtrnsNotaSerieD;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                    ');
    Query.SQL.Add('     tb_nota_fiscal_consumidor.nfc_id                      ');
    Query.SQL.Add(' from tb_nota_fiscal_consumidor                            ');
    Query.SQL.Add(' where                                                     ');
    Query.SQL.Add('  (tb_nota_fiscal_consumidor.nfc_empresa = :nfc_empresa)   ');
    Query.SQL.Add(' and                                                       ');
    Query.SQL.Add('  (tb_nota_fiscal_consumidor.nfc_id = :nfc_id)             ');
    Query.ParamByName('nfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfc_id').AsInteger := pId;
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

procedure ExcluirNotaSerieD(pSerieD: Integer; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;

    // Excluir Itens Série D
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select tb_nota_fiscal_consumidor.nfc_id from tb_nota_fiscal_consumidor    ');
    Query.SQL.Add(' where                                                                     ');
    Query.SQL.Add('       (tb_nota_fiscal_consumidor.nfc_empresa = :nfc_empresa)              ');
    Query.SQL.Add('    and                                                                    ');
    Query.SQL.Add('       (tb_nota_fiscal_consumidor.nfc_id = :nfc_id)                        ');
    Query.SQL.Add(' order by tb_nota_fiscal_consumidor.nfc_id                                 ');
    Query.ParamByName('nfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfc_id').AsInteger := pSerieD;
    Query.Open();
    Query.First;
    while not(Query.Eof) do
    begin
      UClassNotaSerieD.ExcluirSerieDItem(Query.FieldByName('nfc_id').AsInteger, pTransacao);
      Query.Next;
    end;

    // Excluir Recebimentos
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_nota_fiscal_consumidor                          ');
    Query.SQL.Add(' where                                                          ');
    Query.SQL.Add('       (tb_nota_fiscal_consumidor.nfc_empresa = :nfc_empresa)   ');
    Query.SQL.Add('    and                                                         ');
    Query.SQL.Add('       (tb_nota_fiscal_consumidor.nfc_id = :nfc_id)             ');
    Query.ParamByName('nfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfc_id').AsInteger := pSerieD;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirSerieDItem(pSerieD: integer; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_NOTA_FISCAL_CONSUMIDOR_ITEM     ');
    Query.SQL.Add(' where (NFCI_EMPRESA = :NFCI_EMPRESA)           ');
    Query.SQL.Add('  and (NFCI_NUMERO_NOTA = :NFCI_NUMERO)         ');
    Query.ParamByName('NFCI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('NFCI_NUMERO').AsInteger := pSerieD;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function SequencialSerieDItens(pCotacao: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaSerieD.fdtrnsNotaSerieD;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_nota_fiscal_consumidor_item.nfci_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_nota_fiscal_consumidor_item                                                   ');
    Query.SQL.Add('where                                                                                 ');
    Query.SQL.Add('  (tb_nota_fiscal_consumidor_item.nfci_empresa = :nfci_empresa) and                   ');
    Query.SQL.Add('  (tb_nota_fiscal_consumidor_item.nfci_numero_nota = :nfci_numero_nota)               ');
    Query.ParamByName('nfci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfci_numero_nota').AsInteger := pCotacao;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure CalcularValorSerieDItem(AcaoItem: string);
var
  vBaseICMS: Currency;
begin
  if ((AcaoItem = 'I') or (AcaoItem = 'A')) then
  begin
    // Calcular Valor Produtos ou SubTotal (Qtde * Unitário)
    DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_SUB_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_QUANTIDADE.AsFloat * DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_VALOR_UNITARIO.AsFloat), 2);

    DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_VALOR_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_SUB_TOTAL.AsCurrency
                                                                                                    - DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_VALOR_DESCONTO.AsCurrency
                                                                                                    + DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_VALOR_ACRESCIMO.AsCurrency), 2);
    // Calcular Redução da BC se existir
    if (DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_ALIQUOTA.AsCurrency > 0) then
    begin
     DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_ICMS_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_VALOR_TOTAL.AsCurrency
                                                                                                    * (DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_ALIQUOTA.AsCurrency / 100)), 2);
    end
    else
    begin
      DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_ICMS_VALOR.AsCurrency := 0;
    end;
  end;
end;

procedure AbrirQueryRelItensVendidos(pStatus: string; pDataIncial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMNotaSerieD.fdqryREL_ITENS_VENDIDOS.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNotaSerieD.fdqryREL_ITENS_VENDIDOS);
  DMNotaSerieD.fdqryREL_ITENS_VENDIDOS.SQL.Clear;
  DMNotaSerieD.fdqryREL_ITENS_VENDIDOS.SQL.Add(SqlPadrao);
  DMNotaSerieD.fdqryREL_ITENS_VENDIDOS.SQL.Add(' where (tb_nota_fiscal_consumidor_item.nfci_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  DMNotaSerieD.fdqryREL_ITENS_VENDIDOS.SQL.Add(' and (tb_nota_fiscal_consumidor_item.nfci_valor_total > 0) ');
  DMNotaSerieD.fdqryREL_ITENS_VENDIDOS.SQL.Add(' and (tb_nota_fiscal_consumidor_item.nfci_quantidade > 0)  ');

  if (pStatus <> EmptyStr) then
    DMNotaSerieD.fdqryREL_ITENS_VENDIDOS.SQL.Add(' and (tb_nota_fiscal_consumidor.nfc_situacao = ' + QuotedStr(pStatus) + ')' );

  DMNotaSerieD.fdqryREL_ITENS_VENDIDOS.SQL.Add(' and (tb_nota_fiscal_consumidor.nfc_dt_venda between :DataInicial and :DataFinal) ');

  DMNotaSerieD.fdqryREL_ITENS_VENDIDOS.SQL.Add(' group by                                                ');
  DMNotaSerieD.fdqryREL_ITENS_VENDIDOS.SQL.Add('    tb_nota_fiscal_consumidor.nfc_dt_venda,              ');
  DMNotaSerieD.fdqryREL_ITENS_VENDIDOS.SQL.Add('    tb_nota_fiscal_consumidor.nfc_numero,                ');
  DMNotaSerieD.fdqryREL_ITENS_VENDIDOS.SQL.Add('    tb_nota_fiscal_consumidor_item.nfci_produto,         ');
  DMNotaSerieD.fdqryREL_ITENS_VENDIDOS.SQL.Add('    tb_nota_fiscal_consumidor_item.nfci_unidade,         ');
  DMNotaSerieD.fdqryREL_ITENS_VENDIDOS.SQL.Add('    tb_nota_fiscal_consumidor_item.nfci_tributacao,      ');
  DMNotaSerieD.fdqryREL_ITENS_VENDIDOS.SQL.Add('    tb_nota_fiscal_consumidor_item.nfci_aliquota,        ');
  DMNotaSerieD.fdqryREL_ITENS_VENDIDOS.SQL.Add('    tb_nota_fiscal_consumidor_item.nfci_situacao,        ');
  DMNotaSerieD.fdqryREL_ITENS_VENDIDOS.SQL.Add('    tb_produto.prd_descricao                             ');
  DMNotaSerieD.fdqryREL_ITENS_VENDIDOS.SQL.Add(' order by tb_nota_fiscal_consumidor.nfc_numero,          ');
  DMNotaSerieD.fdqryREL_ITENS_VENDIDOS.SQL.Add('          tb_nota_fiscal_consumidor.nfc_dt_venda,        ');
  DMNotaSerieD.fdqryREL_ITENS_VENDIDOS.SQL.Add('          tb_produto.prd_descricao                       ');
  DMNotaSerieD.fdqryREL_ITENS_VENDIDOS.ParamByName('DataInicial').AsDate := pDataIncial;
  DMNotaSerieD.fdqryREL_ITENS_VENDIDOS.ParamByName('DataFinal').AsDate := pDataFinal;
  DMNotaSerieD.fdqryREL_ITENS_VENDIDOS.Open();
end;

procedure MovimentarEstoque(pAcao : string);
var
  objProdutoMov: TProdutoItem;
  objProdutoChassi: TProdutoVeicChassi;
  pAberturaVeiculo: TParametro;
  vStatus, vSaida: string;
  vSaidaNumero: Integer;
  vPrecoCusto: Currency;
begin
  vPrecoCusto := 0;
  // Se acao for INCLUIR ou ALTERAR ou EXCLUIR exclui toda movimentação existente para essa Nota Fiscal
  if (pAcao = 'I') or (pAcao = 'A') then
    UClassProduto.ExcluirMovimentacaoEstoqueNF('SERIE D',
                  DMNotaSerieD.fdqryTB_SERIE_DNFC_NUMERO.AsInteger,
                  0,
                  DMNotaSerieD.fdtrnsNotaSerieD);

  // Se for igual a EXCLUI não processa
  if (pAcao <> 'E') then
  begin
    DMNotaSerieD.fdqryLISTA_SERIE_D_ITENS.DisableControls;
    try
      DMNotaSerieD.fdqryLISTA_SERIE_D_ITENS.First;
      while not(DMNotaSerieD.fdqryLISTA_SERIE_D_ITENS.Eof) do
      begin
        // Alimentar Objeto ProdutoItem para inclusão do registro de Movimentação
        objProdutoMov := TProdutoItem.Create;
        try
          objProdutoMov.PrdmProduto          := DMNotaSerieD.fdqryLISTA_SERIE_D_ITENSNFCI_PRODUTO.AsInteger;
          objProdutoMov.PrdmOrigemMovimento  := 'SERIE D';
          objProdutoMov.PrdmOrigemNumero     := DMNotaSerieD.fdqryTB_SERIE_DNFC_NUMERO.AsInteger;
          objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
          objProdutoMov.PrdmQuantidade       := DMNotaSerieD.fdqryLISTA_SERIE_D_ITENSNFCI_QUANTIDADE.AsFloat;
          objProdutoMov.PrdmCusto            := DMNotaSerieD.fdqryLISTA_SERIE_D_ITENSNFCI_VALOR_UNITARIO.AsFloat;
          objProdutoMov.PrdmDtLancamento     := DMNotaSerieD.fdqryLISTA_SERIE_DNFC_DT_VENDA.AsDateTime;
          if (pAcao = 'I') or (pAcao = 'A') or (pAcao = 'F') then
          begin
            objProdutoMov.PrdmDtMovimento      := DMNotaSerieD.fdqryLISTA_SERIE_DNFC_DT_VENDA.AsDateTime;
            objProdutoMov.PrdmTipo             := 'SAI';
            objProdutoMov.PrdmHistorico        := 'SAÍDA REFERENTE O SERIE D: '+ DMNotaSerieD.fdqryTB_SERIE_DNFC_NUMERO.AsString;
          end;
          // Se for Cancelamento
          if (pAcao = 'C') then
          begin
            objProdutoMov.PrdmDtMovimento    := DMNotaSerieD.fdqryLISTA_SERIE_DNFC_DT_VENDA.AsDateTime;
            objProdutoMov.PrdmTipo           := 'ENT';
            objProdutoMov.PrdmHistorico      := 'ENTRADA REFERENTE AO CANCELAMENTO DO SERIE D: '+ DMNotaSerieD.fdqryTB_SERIE_DNFC_NUMERO.AsString;
          end;
          // Incluir Movimentação para o Produto
          UClassProduto.IncluirMovimentacaoProdutoNF(objProdutoMov, DMNotaSerieD.fdtrnsNotaSerieD);
          // Lançar Movimento Plano de Contas
          if (pAcao = 'I') or (pAcao = 'A') then
            vPrecoCusto := vPrecoCusto + objProdutoMov.PrdmCusto;
        finally
          FreeAndNil(objProdutoMov);
        end;
        DMNotaSerieD.fdqryLISTA_SERIE_D_ITENS.Next;
      end;
    finally
      DMNotaSerieD.fdqryLISTA_SERIE_D_ITENS.EnableControls;
    end;
  end;
end;

end.
