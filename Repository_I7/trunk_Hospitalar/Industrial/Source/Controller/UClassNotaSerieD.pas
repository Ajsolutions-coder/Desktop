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
  procedure CancelarSerieDItem(pID, pItem: integer);
  procedure CalcularSerieD();
  function VerificaSeExisteNotaSerieD(pId: Integer): Boolean;
  procedure ExcluirNotaSerieD(pSerieD: Integer; pTransacao: TFDTransaction);
  procedure ExcluirSerieDItem(pSerieD: Integer; pTransacao: TFDTransaction);

  var
  // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;
    QryItemAnterior, QryItemNovo: TFDQuery;
    vAcaoManutencao: string; // Variavel que vai controlar a Ação do formulario de Manutenção
                             // Importante para verificar se Manutenção Abriu como Edição grava Auditoria dos Itens

implementation

uses UDMNotaSerieD, UDMAuditoria, UClassAuditoria;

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

  DMOrcamento.fdqryTB_NOTA_SERIE_D.Close;
  DMOrcamento.fdqryTB_NOTA_SERIE_D.ParamByName('nfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryTB_NOTA_SERIE_D.ParamByName('nfc_id').AsInteger := pAbertura.pInteger01;
  DMOrcamento.fdqryTB_NOTA_SERIE_D.ParamByName('nfc_data').AsDate := pAbertura.pData01;
  DMOrcamento.fdqryTB_NOTA_SERIE_D.Open;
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
//  DMOrcamento.fdtrnsOrcamento.StartTransaction;
  DMOrcamento.fdqryTB_NOTA_SERIE_D.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMOrcamento.fdqryTB_NOTA_SERIE_D.Insert;

    // 3 - Buscar o ultimo sequencial
    DMOrcamento.fdqryTB_NOTA_SERIE_DNFC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMOrcamento.fdqryTB_NOTA_SERIE_DNFC_ID.AsInteger := pAbertura.pInteger01;
    DMOrcamento.fdqryTB_NOTA_SERIE_DNFC_DT_VENDA.AsDateTime := pAbertura.pData01;

    // 4 - Preecher os campos chave
    DMOrcamento.fdqryTB_NOTA_SERIE_DNFC_SITUACAO.AsString         := 'A';
    DMOrcamento.fdqryTB_NOTA_SERIE_DNFC_VALOR_TOTAL.AsCurrency    := 0;
    DMOrcamento.fdqryTB_NOTA_SERIE_DNFC_SUB_TOTAL.AsCurrency      := 0;
    DMOrcamento.fdqryTB_NOTA_SERIE_DNFC_VALOR_DESCONTO.AsCurrency := 0;

    // 5 - Aplicar um commit não cíclico
    if (DMOrcamento.fdqryTB_NOTA_SERIE_D.State in [dsEdit, dsInsert]) then
      DMOrcamento.fdqryTB_NOTA_SERIE_D.Post;

    if (DMOrcamento.fdtrnsOrcamento.Active) then
      DMOrcamento.fdtrnsOrcamento.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    DMOrcamento.fdqryTB_NOTA_SERIE_D.Edit;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMOrcamento.fdqryTB_NOTA_SERIE_D.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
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
    DMNotaSerieD.fdqryLISTA_SERIE_D.SQL.Add(' and (tb_nota_fiscal_consumidor.nfc_id = ' + QuotedStr(pNumero) + ' )');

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
  // Abrir Query para manutenção de Nota Série D
  DMOrcamento.fdqryTB_NOTA_SERIE_D_ITEM.Close;
  DMOrcamento.fdqryTB_NOTA_SERIE_D_ITEM.ParamByName('nfci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryTB_NOTA_SERIE_D_ITEM.ParamByName('nfci_id').AsInteger := pAbertura.pInteger02;
  DMOrcamento.fdqryTB_NOTA_SERIE_D_ITEM.Open;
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
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir
      DMNotaSerieD.fdqryTB_SERIE_D_ITEM.Delete;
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
    if (DMNotaSerieD.fdtrnsNotaSerieD.Active) then
      DMNotaSerieD.fdtrnsNotaSerieD.Rollback;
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
    DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMNotaSerieD.fdqryTB_SERIE_D_ITEMNFCI_NUMERO_NOTA.AsInteger := pAbertura.pInteger01;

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
  if not(DMOrcamento.fdqryTB_NOTA_SERIE_D.State in [dsInsert, dsEdit]) then
    DMOrcamento.fdqryTB_NOTA_SERIE_D.Edit;

  DMOrcamento.fdqryTB_NOTA_SERIE_DNFC_SITUACAO.AsString := pStatus;
  DMOrcamento.fdqryTB_NOTA_SERIE_D.Post;

  // 5 - Aplicar um commit não cíclico
  if (DMOrcamento.fdtrnsOrcamento.Active) then
    DMOrcamento.fdtrnsOrcamento.CommitRetaining;

  // Voltar query para Edição
  DMOrcamento.fdqryTB_NOTA_SERIE_D.Edit;
end;

procedure CancelarSerieDItem(pID, pItem: integer);
begin
  // 1 - Abrir o dataset
  UClassNotaSerieD.AbrirQueryPesquisaSerieD(pID, pItem);

  DMOrcamento.fdqryPESQUISA_SERIE_D_ITEM.Locate('NFCI_SEQUENCIA', pItem);

  DMOrcamento.fdqryPESQUISA_SERIE_D_ITEM.Edit;
    DMOrcamento.fdqryPESQUISA_SERIE_D_ITEMNFCI_SITUACAO.AsString := 'C';
  DMOrcamento.fdqryPESQUISA_SERIE_D_ITEM.Post;

  // 5 - Aplicar um commit não cíclico
  if (DMOrcamento.fdtrnsOrcamento.Active) then
    DMOrcamento.fdtrnsOrcamento.CommitRetaining;

  UClassNotaSerieD.CalcularSerieD();

  // Fechar Query
  FecharQueryPesquisaSerieD();
end;

procedure AbrirQueryPesquisaSerieD(pID, pItem: Integer);
begin
  DMOrcamento.fdqryPESQUISA_SERIE_D_ITEM.Close;
  DMOrcamento.fdqryPESQUISA_SERIE_D_ITEM.ParamByName('ncfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrcamento.fdqryPESQUISA_SERIE_D_ITEM.ParamByName('nfci_id').AsInteger := pID;
  DMOrcamento.fdqryPESQUISA_SERIE_D_ITEM.ParamByName('nfci_sequencia').AsInteger := pItem;
  DMOrcamento.fdqryPESQUISA_SERIE_D_ITEM.Open;
end;

procedure FecharQueryPesquisaSerieD();
begin
  DMOrcamento.fdqryPESQUISA_SERIE_D_ITEM.Close;
end;

procedure CalcularSerieD();
begin
  DMOrcamento.fdqryTB_NOTA_SERIE_DCalcFields(DMOrcamento.fdqryTB_NOTA_SERIE_D);
  if (DMOrcamento.fdqryTB_NOTA_SERIE_D.State in [dsInsert, dsEdit]) then
  begin
    DMOrcamento.fdqryTB_NOTA_SERIE_DNFC_SUB_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar(DMOrcamento.fdqryTB_NOTA_SERIE_DFC_SUB_TOTAL.AsCurrency, 2);
    DMOrcamento.fdqryTB_NOTA_SERIE_DNFC_VALOR_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar(DMOrcamento.fdqryTB_NOTA_SERIE_DFC_VALOR_TOTAL.AsCurrency, 2);
  end;
  // 5 - Aplicar um commit não cíclico
  if (DMOrcamento.fdqryTB_NOTA_SERIE_D.State in [dsEdit, dsInsert]) then
    DMOrcamento.fdqryTB_NOTA_SERIE_D.Post;

  if (DMOrcamento.fdtrnsOrcamento.Active) then
    DMOrcamento.fdtrnsOrcamento.CommitRetaining;

  // 6 - Colocar o dataset em modo de edição
  DMOrcamento.fdqryTB_NOTA_SERIE_D.Edit;
end;

function VerificaSeExisteNotaSerieD(pId: Integer): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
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

end.
