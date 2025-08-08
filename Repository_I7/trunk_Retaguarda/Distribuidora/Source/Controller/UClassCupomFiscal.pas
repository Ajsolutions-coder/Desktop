unit UClassCupomFiscal;

interface

  uses UClassGlobal, UDMCupomFiscal, System.SysUtils, FireDAC.Comp.Client, UDMBase, DB, Vcl.Forms;

  procedure AbrirQueryLista;
  procedure FecharQueryLista();
  procedure FiltrarQueryCupomFiscal(pStatus, pEspecie, pCOO, pECF, pCliente, pVendedor: string;  pDataInicial, pDataFinal: TDate);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);

  // Itens
  procedure AbrirQueryListaItens(pAberturaItem: TParametro);
  procedure AbrirQueryListaPgto(pAberturaItem: TParametro);
  procedure AtualizarQueryListaItens(pAberturaItem: TParametro);
  procedure FecharQueryListaItens();
  procedure FinalizarCadastroItem(Botao, Acao: string);
  procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
  procedure AbrirQueryItem(pAbertura: TParametro);
  procedure ExcluirCupomItens(pNotaFiscal: integer);

  procedure MostrarMenuFiscal(vAbertura: TParametro; pPodeMostrar: Boolean);

  //Relatório
  procedure AbrirQueryRelCupomFiscal(pTipo, pStatus, pCOO, pCliente, pECF, pProduto, pGrupo, pMostrar: string; pDataInicial, pDataFinal: TDate);
  procedure FecharQueryRelCupomFiscal();
  procedure AbrirQueryImpPromissoria(pId: integer);
  procedure FecharQueryImpPromissoria();
  procedure ImprimirPromissoriasRazao(pID: Integer);

  var
  // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;
    QryItemAnterior, QryItemNovo: TFDQuery;
    vAcaoManutencao: string; // Variavel que vai controlar a Ação do formulario de Manutenção
                             // Importante para verificar se Manutenção Abriu como Edição grava Auditoria dos Itens

implementation

uses UClassAuditoria, UClassCliente;

procedure AbrirQueryLista;
begin
  DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.ParamByName('cfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.ParamByName('cfi_dt_emissao').AsDate := getDate;
  DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.Open();
end;

procedure FecharQueryLista;
begin
  DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.Close;
  if (DMCupomFiscal.fdtrnsCupomFiscal.Active) then
    DMCupomFiscal.fdtrnsCupomFiscal.Commit;
end;

procedure FiltrarQueryCupomFiscal(pStatus, pEspecie, pCOO, pECF, pCliente, pVendedor: string;  pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL);
  DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.SQL.Clear;
  DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.SQL.Add(SqlPadrao);
  DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.SQL.Add(' where (tb_cupom_fiscal.cfi_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pStatus <> EmptyStr) then
    DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.SQL.Add(' and (tb_cupom_fiscal.cfi_situacao = ' + QuotedStr(pStatus) + ' )');

  if (pEspecie <> EmptyStr) then
  begin
    DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.SQL.Add(' and (tb_cupom_fiscal.cfi_id in (                                                       ');
    DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.SQL.Add('                                 select                                                 ');
    DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.SQL.Add('                                    tb_cupom_fiscal_parcela.cfip_cupom_fiscal           ');
    DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.SQL.Add('                                 from tb_cupom_fiscal_parcela                           ');
    DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.SQL.Add('                                 where                                                  ');
    DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.SQL.Add('                                      (tb_cupom_fiscal_parcela.cfip_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') ');
    DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.SQL.Add('                                   and                                                       ');
    DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.SQL.Add('                                      (tb_cupom_fiscal_parcela.cfip_ecf = tb_cupom_fiscal.cfi_ecf)         ');
    DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.SQL.Add('                                   and                                                       ');
    DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.SQL.Add('                                      (tb_cupom_fiscal_parcela.cfip_cupom_fiscal = tb_cupom_fiscal.cfi_id) ');
    DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.SQL.Add('                                   and                                                                 ');
    DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.SQL.Add('                                      (tb_cupom_fiscal_parcela.cfip_especie_moeda = ' + QuotedStr(pEspecie)+ ')    ');
    DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.SQL.Add('                                   )                                                                   ');
    DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.SQL.Add('      )                                                                   ');
  end;

  if (pCOO <> EmptyStr) then
    DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.SQL.Add(' and (tb_cupom_fiscal.cfi_coo = ' + QuotedStr(pCOO) + ' )');

  if (pECF <> EmptyStr) then
    DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.SQL.Add(' and (tb_cupom_fiscal.cfi_ecf = ' + pECF + ' )');

  if (pCliente <> EmptyStr) then
    DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.SQL.Add(' and (tb_cupom_fiscal.cfi_cliente = ' + pCliente + ' )');

  if (pVendedor <> EmptyStr) then
    DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.SQL.Add(' and (tb_cupom_fiscal.cfi_vendedor = ' + pVendedor + ' )');

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.SQL.Add(' and (tb_cupom_fiscal.cfi_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.SQL.Add(' order by tb_cupom_fiscal.cfi_ecf, tb_cupom_fiscal.cfi_id desc');
  DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir Query Lista
  UClassCupomFiscal.AbrirQueryListaItens(pAbertura);
  // Abrir Query Lista
  UClassCupomFiscal.AbrirQueryListaPgto(pAbertura);
  // Abrir Query para manutenção
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL.Close;
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL.ParamByName('cfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL.ParamByName('cfi_id').AsInteger := pAbertura.pInteger01;
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  mensagem: string;
  vCupomID, vCupomNumero: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vCupomID   := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsString;
    vCupomNumero := 'NR: ' + DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_NRCUPOM.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      // Gravar Nota Fiscal
      if (DMCupomFiscal.fdqryTB_CUPOM_FISCAL.State in [dsEdit, dsInsert]) then
        DMCupomFiscal.fdqryTB_CUPOM_FISCAL.Post;
    end
    else
    if (Acao = 'E') then
    begin
       // Excluir Itens
      UClassCupomFiscal.ExcluirCupomItens(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger);

      // Excluir
      DMCupomFiscal.fdqryTB_CUPOM_FISCAL.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMCupomFiscal.fdqryTB_CUPOM_FISCAL;
      UClassAuditoria.AuditarQuery('TB_CUPOM_FISCAL', 'CUPOM FISCAL', vCupomID, vCupomNumero, Acao, getNow, QryAnterior, QryNovo, DMCupomFiscal.fdtrnsCupomFiscal, TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMCupomFiscal.fdtrnsCupomFiscal.Active) then
      DMCupomFiscal.fdtrnsCupomFiscal.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      if (not(DMCupomFiscal.fdqryTB_CUPOM_FISCAL.Active)) then
        Exit;
      // Excluir Itens
      UClassCupomFiscal.ExcluirCupomItens(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger);
      // Excluir
      DMCupomFiscal.fdqryTB_CUPOM_FISCAL.Delete;
      if (DMCupomFiscal.fdtrnsCupomFiscal.Active) then
        DMCupomFiscal.fdtrnsCupomFiscal.Commit;
    end
    else
    begin
      if (DMCupomFiscal.fdqryTB_CUPOM_FISCAL.State in [dsEdit]) then
        DMCupomFiscal.fdqryTB_CUPOM_FISCAL.Cancel;
      if (DMCupomFiscal.fdtrnsCupomFiscal.Active) then
        DMCupomFiscal.fdtrnsCupomFiscal.Rollback;
    end;
  end;
  // Fechar Query Lista Itens
  UClassCupomFiscal.FecharQueryListaItens;
  // Fechar Query Manutenção
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMCupomFiscal.fdtrnsCupomFiscal.StartTransaction;
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL.Close;
  vAcaoManutencao := Acao;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    UClassCupomFiscal.AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMCupomFiscal.fdqryTB_CUPOM_FISCAL.Insert;

    // 3 - Buscar o ultimo sequencial
    DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;

    // 5 - Aplicar um commit não cíclico
    if (DMCupomFiscal.fdqryTB_CUPOM_FISCAL.State in [dsEdit, dsInsert]) then
      DMCupomFiscal.fdqryTB_CUPOM_FISCAL.Post;
    if (DMCupomFiscal.fdtrnsCupomFiscal.Active) then
      DMCupomFiscal.fdtrnsCupomFiscal.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    DMCupomFiscal.fdqryTB_CUPOM_FISCAL.Edit;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    UClassCupomFiscal.AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMCupomFiscal.fdqryTB_CUPOM_FISCAL.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMCupomFiscal.fdqryTB_CUPOM_FISCAL.SQL.Text;
    QryAnterior.ParamByName('cfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('cfi_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassCupomFiscal.AbrirQuery(pAbertura);
  end;
end;

procedure AbrirQueryListaItens(pAberturaItem: TParametro);
begin
  DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL_ITEM.ParamByName('cfii_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL_ITEM.ParamByName('cfii_cupom_fiscal').AsInteger := pAberturaItem.pInteger01;
  DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL_ITEM.Open();
end;

procedure AbrirQueryListaPgto(pAberturaItem: TParametro);
begin
  DMCupomFiscal.fdqryLISTA_CUPOM_PGTO.Close;
  DMCupomFiscal.fdqryLISTA_CUPOM_PGTO.ParamByName('cfip_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomFiscal.fdqryLISTA_CUPOM_PGTO.ParamByName('cfip_cupom_fiscal').AsInteger := pAberturaItem.pInteger01;
  DMCupomFiscal.fdqryLISTA_CUPOM_PGTO.Open();
end;

procedure AtualizarQueryListaItens(pAberturaItem: TParametro);
begin
  DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL_ITEM.ParamByName('cfii_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL_ITEM.ParamByName('cfii_cupom_fiscal').AsInteger := pAberturaItem.pInteger01;
  DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL_ITEM.Refresh();
end;

procedure FecharQueryListaItens();
begin
   DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL_ITEM.Close;
   DMCupomFiscal.fdqryLISTA_CUPOM_PGTO.Close;
  if (DMCupomFiscal.fdtrnsCupomFiscal.Active) then
    DMCupomFiscal.fdtrnsCupomFiscal.CommitRetaining;
end;

procedure FinalizarCadastroItem(Botao, Acao: string);
var
  mensagem: string;
  vCupomID, vCupomItem: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vCupomID   := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsString;
    vCupomItem := 'Item: ' + DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_CUPOM_FISCAL.AsString;
    if (Acao = 'I') or (Acao = 'V') or (Acao = 'A') then
    begin
      // Gravar
      if (DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM.State in [dsEdit, dsInsert]) then
        DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir
      DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM.Delete;
    end;
    // Auditar se Estiver Alterando OS e Ação do Item for diferente de Visualizar
    if (vAcaoManutencao = 'A') and (Acao <> 'V') then
    begin
      QryItemNovo := DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM;
      UClassAuditoria.AuditarQuery('TB_CUPOM_FISCAL', 'CUPOM FISCAL ITEM', vCupomID, vCupomItem, Acao, getNow, QryItemAnterior, QryItemNovo, DMCupomFiscal.fdtrnsCupomFiscal, TGlobal.GetInstance.UsuId);
    end;
    if (DMCupomFiscal.fdtrnsCupomFiscal.Active) then
      DMCupomFiscal.fdtrnsCupomFiscal.CommitRetaining;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM.State in [dsEdit, dsInsert]) then
      DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM.Cancel;
    if (DMCupomFiscal.fdtrnsCupomFiscal.Active) then
      DMCupomFiscal.fdtrnsCupomFiscal.Rollback;
  end;
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM.Close;
end;

procedure IniciarCadastroItem(Acao: string; pAbertura: TParametro);
begin
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryItem(pAbertura);

    // 2 - Incluir o novo registro
    DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM.Insert;

    // 3 - Buscar o ultimo sequencial
    DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_CUPOM_FISCAL.AsInteger := pAbertura.pInteger01;

    // 4 - Preecher os campos chave
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryItem(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM.Edit;

    // Copiar Query para Auditar
    QryItemAnterior := TFDQuery.Create(nil);
    QryItemAnterior.Connection := DMBase.fdconBase;
    QryItemAnterior.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    QryItemAnterior.Close;
    QryItemAnterior.SQL.Clear;
    QryItemAnterior.SQL.Text := DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM.SQL.Text;
    QryItemAnterior.ParamByName('cfii_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryItemAnterior.ParamByName('cfii_cupom_fiscal').AsInteger := pAbertura.pInteger01;
    QryItemAnterior.ParamByName('cfii_sequencial').AsInteger := pAbertura.pInteger02;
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
  // Abrir Query para manutenção do Item
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM.Close;
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM.ParamByName('cfii_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM.ParamByName('cfii_cupom_fiscal').AsInteger := pAbertura.pInteger01;
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM.ParamByName('cfii_sequencial').AsInteger := pAbertura.pInteger02;
  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM.Open;
end;

procedure ExcluirCupomItens(pNotaFiscal: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_cupom_fiscal_ITEM        ');
    Query.SQL.Add(' where (cfid_empresa = :cfid_empresa) and     ');
    Query.SQL.Add('      (cfid_pdm = :cfid_cupom_fiscal)  ');
    Query.ParamByName('cfid_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cfid_cupom_fiscal').AsInteger := pNotaFiscal;
    Query.ExecSQL;
    if (DMCupomFiscal.fdtrnsCupomFiscal.Active) then
      DMCupomFiscal.fdtrnsCupomFiscal.CommitRetaining;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure MostrarMenuFiscal(vAbertura: TParametro; pPodeMostrar: Boolean);
begin
  if not(pPodeMostrar) then
    exit;
end;

procedure AbrirQueryRelCupomFiscal(pTipo, pStatus, pCOO, pCliente, pECF, pProduto, pGrupo, pMostrar: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao, SqlPadraoItem: String;
begin
  DMCupomFiscal.fdqryREL_CUPOM.Close;
  DMCupomFiscal.fdqryREL_CUPOM.SQL.Clear;

  DMCupomFiscal.fdqryREL_CUPOM_ITEM.Close;
  DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Clear;

  DMCupomFiscal.fdqryREL_CUPOM.SQL.Add(' select distinct                                                                  ');
  DMCupomFiscal.fdqryREL_CUPOM.SQL.Add('     tb_cupom_fiscal.cfi_empresa,                                                 ');
  DMCupomFiscal.fdqryREL_CUPOM.SQL.Add('     tb_cupom_fiscal.cfi_id,                                                      ');
  DMCupomFiscal.fdqryREL_CUPOM.SQL.Add('     tb_cupom_fiscal.cfi_nrcupom,                                                 ');
  DMCupomFiscal.fdqryREL_CUPOM.SQL.Add('     case tb_cupom_fiscal.cfi_situacao when ''F'' then ''FINALIZADO''             ');
  DMCupomFiscal.fdqryREL_CUPOM.SQL.Add('                                       when ''C'' then ''CANCELADO''              ');
  DMCupomFiscal.fdqryREL_CUPOM.SQL.Add('                                       when ''D'' then ''DIGITADO''               ');
  DMCupomFiscal.fdqryREL_CUPOM.SQL.Add('     end as cfi_situacao,                                                         ');
  DMCupomFiscal.fdqryREL_CUPOM.SQL.Add('     tb_cupom_fiscal.cfi_ccf,                                                     ');
  DMCupomFiscal.fdqryREL_CUPOM.SQL.Add('     tb_cupom_fiscal.cfi_coo,                                                     ');
  DMCupomFiscal.fdqryREL_CUPOM.SQL.Add('     tb_cupom_fiscal.cfi_dt_emissao,                                              ');
  DMCupomFiscal.fdqryREL_CUPOM.SQL.Add('     tb_cupom_fiscal.cfi_dt_lancamento,                                           ');
  DMCupomFiscal.fdqryREL_CUPOM.SQL.Add('     tb_cupom_fiscal.cfi_valor_total,                                             ');
  DMCupomFiscal.fdqryREL_CUPOM.SQL.Add('     tb_cupom_fiscal.cfi_valor_troco,                                             ');
  DMCupomFiscal.fdqryREL_CUPOM.SQL.Add('     tb_cupom_fiscal.cfi_valor_pago,                                              ');
  DMCupomFiscal.fdqryREL_CUPOM.SQL.Add('     tb_cupom_fiscal.cfi_nr_orcamento,                                            ');
  DMCupomFiscal.fdqryREL_CUPOM.SQL.Add('     tb_cupom_fiscal.cfi_nr_comanda,                                              ');
  DMCupomFiscal.fdqryREL_CUPOM.SQL.Add('     tb_cupom_fiscal.cfi_cliente,                                                 ');
  DMCupomFiscal.fdqryREL_CUPOM.SQL.Add('     tb_cliente.cli_rsocial_nome,                                                 ');
  DMCupomFiscal.fdqryREL_CUPOM.SQL.Add('     tb_cupom_fiscal.cfi_vendedor,                                                ');
  DMCupomFiscal.fdqryREL_CUPOM.SQL.Add('     tb_vendedor.vdr_fantasia_apelido,                                            ');
  DMCupomFiscal.fdqryREL_CUPOM.SQL.Add('     tb_cupom_fiscal.cfi_ecf,                                                     ');
  DMCupomFiscal.fdqryREL_CUPOM.SQL.Add('     tb_ecf.ecf_numero_cx,                                                        ');
  DMCupomFiscal.fdqryREL_CUPOM.SQL.Add('     tb_ecf.ecf_numero_serie,                                                     ');
  DMCupomFiscal.fdqryREL_CUPOM.SQL.Add('     tb_ecf.ecf_descricao                                                         ');
  DMCupomFiscal.fdqryREL_CUPOM.SQL.Add(' from tb_cupom_fiscal                                                             ');

  if ((pProduto <> EmptyStr) or (pGrupo <> EmptyStr)) then
  begin
    DMCupomFiscal.fdqryREL_CUPOM.SQL.Add('    left outer join tb_cupom_fiscal_item on (tb_cupom_fiscal_item.cfii_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_cupom_fiscal_item.cfii_cupom_fiscal = tb_cupom_fiscal.cfi_id) ');
    DMCupomFiscal.fdqryREL_CUPOM.SQL.Add('    left outer join tb_produto on (tb_cupom_fiscal_item.cfii_empresa = tb_produto.prd_empresa) and (tb_cupom_fiscal_item.cfii_produto = tb_produto.prd_id)                         ');
  end;

  DMCupomFiscal.fdqryREL_CUPOM.SQL.Add('    left outer join tb_cliente on (tb_cupom_fiscal.cfi_empresa = tb_cliente.cli_empresa) and (tb_cupom_fiscal.cfi_cliente = tb_cliente.cli_id)                                      ');
  DMCupomFiscal.fdqryREL_CUPOM.SQL.Add('    left outer join tb_vendedor on (tb_cupom_fiscal.cfi_empresa = tb_vendedor.vdr_empresa) and (tb_cupom_fiscal.cfi_vendedor = tb_vendedor.vdr_id)                                  ');
  DMCupomFiscal.fdqryREL_CUPOM.SQL.Add('    left outer join tb_ecf on (tb_cupom_fiscal.cfi_empresa = tb_ecf.ecf_empresa) and (tb_cupom_fiscal.cfi_ecf = tb_ecf.ecf_id)                                                      ');
  DMCupomFiscal.fdqryREL_CUPOM.SQL.Add(' where (tb_cupom_fiscal.cfi_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pStatus <> EmptyStr) then
    DMCupomFiscal.fdqryREL_CUPOM.SQL.Add(' and (tb_cupom_fiscal.cfi_situacao = ' + QuotedStr(pStatus) + ' )');

  if (pCOO <> EmptyStr) then
    DMCupomFiscal.fdqryREL_CUPOM.SQL.Add(' and (tb_cupom_fiscal.cfi_coo = ' + QuotedStr(pCOO) + ' )');

  if (pCliente <> EmptyStr) then
    DMCupomFiscal.fdqryREL_CUPOM.SQL.Add(' and (tb_cupom_fiscal.cfi_cliente = ' + QuotedStr(pCliente) + ' )');

  if (pECF <> EmptyStr) then
    DMCupomFiscal.fdqryREL_CUPOM.SQL.Add(' and (tb_cupom_fiscal.cfi_ecf = ' + QuotedStr(pECF) + ' )');

  if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
    DMCupomFiscal.fdqryREL_CUPOM.SQL.Add(' and (tb_cupom_fiscal.cfi_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  if (pProduto <> EmptyStr) then
    DMCupomFiscal.fdqryREL_CUPOM.SQL.Add(pProduto);

  if (pGrupo <> EmptyStr) then
    DMCupomFiscal.fdqryREL_CUPOM.SQL.Add(pGrupo);

  DMCupomFiscal.fdqryREL_CUPOM.SQL.Add(' order by tb_ecf.ecf_numero_serie, tb_cupom_fiscal.cfi_dt_emissao, tb_cupom_fiscal.cfi_coo');

//  DMCupomFiscal.fdqryREL_CUPOM.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlcupsin.txt');

  DMCupomFiscal.fdqryREL_CUPOM.Open();

  if (pTipo = 'A') then
  begin
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.Close;
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Clear;
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add(' select distinct                                                                                                                                                                   ');
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_empresa,                                                                                                                                            ');
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_cupom_fiscal,                                                                                                                                       ');
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_sequencial,                                                                                                                                         ');
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_produto,                                                                                                                                            ');
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_produto_digitado,                                                                                                                                   ');
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add('     tb_produto.prd_descricao,                                                                                                                                                     ');
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_unidade,                                                                                                                                            ');
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_quantidade,                                                                                                                                         ');
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_volumes,                                                                                                                                            ');
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_valor_unitario,                                                                                                                                     ');
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_valor_total,                                                                                                                                        ');
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_tributacao,                                                                                                                                         ');
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_situacao,                                                                                                                                           ');
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_sub_total,                                                                                                                                          ');
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_aliquota,                                                                                                                                           ');
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_valor_desconto,                                                                                                                                     ');
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_valor_acrescimo,                                                                                                                                    ');
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_desconto_rateado,                                                                                                                                   ');
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_acrescimo_rateado,                                                                                                                                  ');
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_indicador_desconto,                                                                                                                                 ');
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add('     tb_cupom_fiscal_item.cfii_indicador_acrescimo,                                                                                                                                ');
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add('     (coalesce(tb_cupom_fiscal_item.cfii_sub_total, 0) - coalesce(tb_cupom_fiscal_item.cfii_valor_total, 0)) as cfii_desc_acre,                                                    ');
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add('     case when (coalesce(tb_cupom_fiscal_item.cfii_sub_total, 0) - coalesce(tb_cupom_fiscal_item.cfii_valor_total, 0)) >= 0 then ''D''                                             ');
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add('                                                                                                                            else ''A''                                             ');
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add('     end as cfii_tipo                                                                                                                                                              ');
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add(' from tb_cupom_fiscal_item                                                                                                                                                         ');
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add('    left outer join tb_cupom_fiscal on (tb_cupom_fiscal_item.cfii_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_cupom_fiscal_item.cfii_cupom_fiscal = tb_cupom_fiscal.cfi_id)     ');
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add('    left outer join tb_ecf on (tb_cupom_fiscal.cfi_empresa = tb_ecf.ecf_empresa) and (tb_cupom_fiscal.cfi_ecf = tb_ecf.ecf_id)                                                     ');
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add('    left outer join tb_produto on (tb_cupom_fiscal_item.cfii_empresa = tb_produto.prd_empresa) and (tb_cupom_fiscal_item.cfii_produto = tb_produto.prd_id)                         ');
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add(' where (tb_cupom_fiscal_item.cfii_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add('   and (tb_cupom_fiscal_item.cfii_situacao <> ''C'')');

    if (pStatus <> EmptyStr) then
      DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add(' and (tb_cupom_fiscal.cfi_situacao = ' + QuotedStr(pStatus) + ' )');

    if (pCOO <> EmptyStr) then
      DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add(' and (tb_cupom_fiscal.cfi_coo = ' + QuotedStr(pCOO) + ' )');

    if (pCliente <> EmptyStr) then
      DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add(' and (tb_cupom_fiscal.cfi_cliente = ' + QuotedStr(pCliente) + ' )');

    if (pECF <> EmptyStr) then
      DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add(' and (tb_cupom_fiscal.cfi_ecf = ' + QuotedStr(pECF) + ' )');

    if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
      DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add(' and (tb_cupom_fiscal.cfi_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

    if (pMostrar = 'N') then
    begin
      if (pProduto <> EmptyStr) then
        DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add(pProduto);

      if (pGrupo <> EmptyStr) then
        DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add(pGrupo);
    end;

    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.Add(' order by tb_ecf.ecf_numero_serie, tb_cupom_fiscal.cfi_dt_emissao, tb_cupom_fiscal.cfi_coo, tb_cupom_fiscal_item.cfii_sequencial');
//    DMCupomFiscal.fdqryREL_CUPOM_ITEM.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlcupsin.txt');
    DMCupomFiscal.fdqryREL_CUPOM_ITEM.Open();

    //Pagamentos
    DMCupomFiscal.fdqryREL_CUPOM_PGTO.Close;
    DMCupomFiscal.fdqryREL_CUPOM_PGTO.SQL.Clear;
    DMCupomFiscal.fdqryREL_CUPOM_PGTO.SQL.Add(' Select                                                                                                                                                                              ');
    DMCupomFiscal.fdqryREL_CUPOM_PGTO.SQL.Add('     tb_cupom_fiscal_parcela.cfip_empresa,                                                                                                                                           ');
    DMCupomFiscal.fdqryREL_CUPOM_PGTO.SQL.Add('     tb_cupom_fiscal_parcela.cfip_ecf,                                                                                                                                               ');
    DMCupomFiscal.fdqryREL_CUPOM_PGTO.SQL.Add('     tb_cupom_fiscal_parcela.cfip_cupom_fiscal,                                                                                                                                      ');
    DMCupomFiscal.fdqryREL_CUPOM_PGTO.SQL.Add('     tb_cupom_fiscal_parcela.cfip_parcela,                                                                                                                                           ');
    DMCupomFiscal.fdqryREL_CUPOM_PGTO.SQL.Add('     tb_cupom_fiscal_parcela.cfip_forma_pagto,                                                                                                                                       ');
    DMCupomFiscal.fdqryREL_CUPOM_PGTO.SQL.Add('     tb_cupom_fiscal_parcela.cfip_valor,                                                                                                                                             ');
    DMCupomFiscal.fdqryREL_CUPOM_PGTO.SQL.Add('     tb_cupom_fiscal_parcela.cfip_status,                                                                                                                                            ');
    DMCupomFiscal.fdqryREL_CUPOM_PGTO.SQL.Add('     tb_cupom_fiscal_parcela.cfip_especie_moeda,                                                                                                                                     ');
    DMCupomFiscal.fdqryREL_CUPOM_PGTO.SQL.Add('     upper(tb_ecf_forma_pgto.ecff_descricao) as ecff_descricao                                                                                                                       ');
    DMCupomFiscal.fdqryREL_CUPOM_PGTO.SQL.Add(' from tb_cupom_fiscal_parcela                                                                                                                                                        ');
    DMCupomFiscal.fdqryREL_CUPOM_PGTO.SQL.Add('    left outer join tb_ecf_forma_pgto on (tb_cupom_fiscal_parcela.cfip_empresa = tb_ecf_forma_pgto.ecff_empresa) and (tb_cupom_fiscal_parcela.cfip_forma_pagto = tb_ecf_forma_pgto.ecff_indice) ');
    DMCupomFiscal.fdqryREL_CUPOM_PGTO.SQL.Add('    left outer join tb_cupom_fiscal on (tb_cupom_fiscal_parcela.cfip_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_cupom_fiscal_parcela.cfip_cupom_fiscal = tb_cupom_fiscal.cfi_id)        ');
    DMCupomFiscal.fdqryREL_CUPOM_PGTO.SQL.Add(' where (tb_cupom_fiscal_parcela.cfip_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

    if (pStatus <> EmptyStr) then
      DMCupomFiscal.fdqryREL_CUPOM_PGTO.SQL.Add(' and (tb_cupom_fiscal.cfi_situacao = ' + QuotedStr(pStatus) + ' )');

    if (pCOO <> EmptyStr) then
      DMCupomFiscal.fdqryREL_CUPOM_PGTO.SQL.Add(' and (tb_cupom_fiscal.cfi_coo = ' + QuotedStr(pCOO) + ' )');

    if (pCliente <> EmptyStr) then
      DMCupomFiscal.fdqryREL_CUPOM_PGTO.SQL.Add(' and (tb_cupom_fiscal.cfi_cliente = ' + QuotedStr(pCliente) + ' )');

    if (pECF <> EmptyStr) then
      DMCupomFiscal.fdqryREL_CUPOM_PGTO.SQL.Add(' and (tb_cupom_fiscal.cfi_ecf = ' + QuotedStr(pECF) + ' )');

    if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
      DMCupomFiscal.fdqryREL_CUPOM_PGTO.SQL.Add(' and (tb_cupom_fiscal.cfi_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

    DMCupomFiscal.fdqryREL_CUPOM_PGTO.Open();

    //Resumo
    DMCupomFiscal.fdqryREL_CUPOM_RESUMO.Close;
    DMCupomFiscal.fdqryREL_CUPOM_RESUMO.SQL.Clear;
    DMCupomFiscal.fdqryREL_CUPOM_RESUMO.SQL.Add(' Select                                                                                                                                                                           ');
    DMCupomFiscal.fdqryREL_CUPOM_RESUMO.SQL.Add('     tb_cupom_fiscal_item.cfii_tributacao,                                                                                                                                        ');
    DMCupomFiscal.fdqryREL_CUPOM_RESUMO.SQL.Add('     tb_cupom_fiscal_item.cfii_situacao,                                                                                                                                          ');
    DMCupomFiscal.fdqryREL_CUPOM_RESUMO.SQL.Add('     sum(coalesce(tb_cupom_fiscal_item.cfii_sub_total, 0)) as cfii_sub_total,                                                                                                     ');
    DMCupomFiscal.fdqryREL_CUPOM_RESUMO.SQL.Add('     sum(coalesce(tb_cupom_fiscal_item.cfii_valor_total, 0)) as cfii_valor_total                                                                                                  ');
    DMCupomFiscal.fdqryREL_CUPOM_RESUMO.SQL.Add(' from tb_cupom_fiscal_item                                                                                                                                                        ');
    DMCupomFiscal.fdqryREL_CUPOM_RESUMO.SQL.Add('    left outer join tb_cupom_fiscal on (tb_cupom_fiscal_item.cfii_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_cupom_fiscal_item.cfii_cupom_fiscal = tb_cupom_fiscal.cfi_id)    ');
    DMCupomFiscal.fdqryREL_CUPOM_RESUMO.SQL.Add(' where (tb_cupom_fiscal_item.cfii_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
    DMCupomFiscal.fdqryREL_CUPOM_RESUMO.SQL.Add('   and (tb_cupom_fiscal_item.cfii_situacao <> ''C'')');

    if (pStatus <> EmptyStr) then
      DMCupomFiscal.fdqryREL_CUPOM_RESUMO.SQL.Add(' and (tb_cupom_fiscal.cfi_situacao = ' + QuotedStr(pStatus) + ' )');

    if (pCOO <> EmptyStr) then
      DMCupomFiscal.fdqryREL_CUPOM_RESUMO.SQL.Add(' and (tb_cupom_fiscal.cfi_coo = ' + QuotedStr(pCOO) + ' )');

    if (pCliente <> EmptyStr) then
      DMCupomFiscal.fdqryREL_CUPOM_RESUMO.SQL.Add(' and (tb_cupom_fiscal.cfi_cliente = ' + QuotedStr(pCliente) + ' )');

    if (pECF <> EmptyStr) then
      DMCupomFiscal.fdqryREL_CUPOM_RESUMO.SQL.Add(' and (tb_cupom_fiscal.cfi_ecf = ' + QuotedStr(pECF) + ' )');

    if ((pDataInicial  > 0) and (pDataFinal >= pDataInicial)) then
      DMCupomFiscal.fdqryREL_CUPOM_RESUMO.SQL.Add(' and (tb_cupom_fiscal.cfi_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

    DMCupomFiscal.fdqryREL_CUPOM_RESUMO.SQL.Add(' Group by tb_cupom_fiscal_item.cfii_tributacao, ');
    DMCupomFiscal.fdqryREL_CUPOM_RESUMO.SQL.Add('          tb_cupom_fiscal_item.cfii_situacao    ');

    DMCupomFiscal.fdqryREL_CUPOM_RESUMO.Open();

  end;
end;

procedure FecharQueryRelCupomFiscal();
begin
  DMCupomFiscal.fdqryREL_CUPOM.Close;
  DMCupomFiscal.fdqryREL_CUPOM_ITEM.Close;
end;

procedure AbrirQueryImpPromissoria(pId: integer);
begin
  DMCupomFiscal.fdqryIMP_PROMISSORIAS.Close;
  DMCupomFiscal.fdqryIMP_PROMISSORIAS.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomFiscal.fdqryIMP_PROMISSORIAS.ParamByName('rec_id_origem').AsInteger := pId;
  DMCupomFiscal.fdqryIMP_PROMISSORIAS.Open;
end;

procedure ImprimirPromissoriasRazao(pID: Integer);
var
  vOrdem: Integer;
  vCliente: TCliente;
begin
  // Memory Table Capa
  DMCupomFiscal.fdmPromissorias.Close;
  DMCupomFiscal.fdmPromissorias.Open;
  DMCupomFiscal.fdmPromissorias.EmptyDataSet;
  UClassCupomFiscal.AbrirQueryImpPromissoria(pID);
  try
    if (DMCupomFiscal.fdqryIMP_PROMISSORIAS.RecordCount > 0) then
    begin
      DMCupomFiscal.fdqryIMP_PROMISSORIAS.First;
      while not(DMCupomFiscal.fdqryIMP_PROMISSORIAS.Eof) do
      begin
        vOrdem := vOrdem + 1;

        vCliente := UClassCliente.RetornarDadosCliente(DMCupomFiscal.fdqryLISTA_CUPOM_FISCALCFI_CLIENTE.AsInteger);

        DMCupomFiscal.fdmPromissorias.Insert;
          DMCupomFiscal.fdqryPromissoriasPRO_EMPRESA.AsString         := TGlobal.GetInstance.EmpFantasia;
          DMCupomFiscal.fdqryPromissoriasPRO_EMPRESA_DADOS.AsString   := TGlobal.GetInstance.EmpEndereco + ', ' +
                                                                         TGlobal.GetInstance.EmpNumero   + sLineBreak +
                                                                         TGlobal.GetInstance.CidNome     + ' - ' +
                                                                         TGlobal.GetInstance.EstSigla    + ' - ' +
                                                                         TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) + sLineBreak +
                                                                         TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone);
          DMCupomFiscal.fdqryPromissoriasPRO_EMPRESA_CNPJ.AsString    := TGlobal.GetInstance.EmpCnpj;
          DMCupomFiscal.fdqryPromissoriasPRO_EMPRESA_RAZAO.AsString   := TGlobal.GetInstance.EmpRazao_social;
          DMCupomFiscal.fdqryPromissoriasPRO_ORDEM.AsInteger          := vOrdem;
          DMCupomFiscal.fdqryPromissoriasPRO_DOCUMENTO.AsString       := DMCupomFiscal.fdqryIMP_PROMISSORIASREC_DOCUMENTO.AsString;
          DMCupomFiscal.fdqryPromissoriasPRO_NUMERO_VENDA.AsString    := DMCupomFiscal.fdqryIMP_PROMISSORIASREC_ID_ORIGEM.AsString;
          DMCupomFiscal.fdqryPromissoriasPRO_DT_EMISSAO.AsDateTime    := DMCupomFiscal.fdqryIMP_PROMISSORIASREC_DT_EMISSAO.AsDateTime;
          DMCupomFiscal.fdqryPromissoriasPRO_DT_VENCIMENTO.AsDateTime := DMCupomFiscal.fdqryIMP_PROMISSORIASREC_DT_VENCIMENTO.AsDateTime;
          DMCupomFiscal.fdqryPromissoriasPRO_VALOR.AsCurrency         := DMCupomFiscal.fdqryIMP_PROMISSORIASVALOR_DOCUMENTO.AsCurrency;
          DMCupomFiscal.fdqryPromissoriasPRO_EXTENSO.AsString         := TGlobal.GetInstance.valorPorExtenso(DMCupomFiscal.fdqryIMP_PROMISSORIASVALOR_DOCUMENTO.AsCurrency);
          DMCupomFiscal.fdqryPromissoriasPRO_CNPJ_CPF_SACADO.AsString := vCliente.CliCnpjCpf;
          DMCupomFiscal.fdqryPromissoriasPRO_SACADO.AsString          := IntToStr(vCliente.CliId) + ' - ' +
                                                                         vCliente.CliRSocialNome;
          DMCupomFiscal.fdqryPromissoriasPRO_END_SACADO.AsString      := vCliente.CliEndereco + ', ' +
                                                                         vCliente.CliNumero;
          DMCupomFiscal.fdqryPromissoriasPRO_BAI_SACADO.AsString      := vCliente.CliBairro;
          DMCupomFiscal.fdqryPromissoriasPRO_CID_SACADO.AsString      := vCliente.CliCidade.CidNome;
          DMCupomFiscal.fdqryPromissoriasPRO_EST_SACADO.AsString      := vCliente.CliCidade.CidUF;
          DMCupomFiscal.fdqryPromissoriasPRO_CEP_SACADO.AsString      := vCliente.CliCidade.CidCep;
          DMCupomFiscal.fdqryPromissoriasPRO_TEL_SACADO.AsString      := vCliente.CliTelefone;
          DMCupomFiscal.fdqryPromissoriasPRO_VENDEDOR.AsString        := DMCupomFiscal.fdqryIMP_PROMISSORIASREC_VENDEDOR.AsString + ' - ' +
                                                                         DMCupomFiscal.fdqryIMP_PROMISSORIASVDR_FANTASIA_APELIDO.AsString;
        DMCupomFiscal.fdmPromissorias.Post;
        DMCupomFiscal.fdqryIMP_PROMISSORIAS.Next;
      end;

      DMCupomFiscal.fdmPromissorias.Refresh;
      DMCupomFiscal.frxImprimir_Promissoria.ShowReport();
    end;
  finally
    UClassCupomFiscal.FecharQueryImpPromissoria();
    FreeAndNil(vCliente);
  end;
end;

procedure FecharQueryImpPromissoria();
begin
  DMCupomFiscal.fdqryIMP_PROMISSORIAS.Close;
end;

end.
