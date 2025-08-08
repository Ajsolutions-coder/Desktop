unit UClassPerda;

interface

uses UDMPerda, UClassGlobal, SysUtils, UDMBase, FireDAC.Comp.Client, DB;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure CalcularPerda();
  procedure MovimentarEstoqueItem(pAcao : string; pPerda, pProduto: Integer; pQtde: Currency);
  //Query filtros
  procedure FiltrarQueryPerda(vStatus, vTipo, vProduto: string; vDataInicial, vDataFinal: TDate);
  //Query relatório
  procedure FiltrarQueryRelatorio(vStatus, vTipo, vProduto: string; vDataInicial, vDataFinal: TDate);
  procedure FecharQueryRelatorio();
  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassProduto;

procedure AbrirQueryLista;
begin
  DMPerda.fdqryLISTA_PERDA.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPerda.fdqryLISTA_PERDA.Open();
end;

procedure FecharQueryLista;
begin
  DMPerda.fdqryLISTA_PERDA.Close;
  if (DMPerda.fdtrnsPerda.Active) then
    DMPerda.fdtrnsPerda.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin

  DMPerda.fdqryLISTA_PERDA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPerda.fdqryLISTA_PERDA);
  DMPerda.fdqryLISTA_PERDA.SQL.Clear;
  DMPerda.fdqryLISTA_PERDA.SQL.Add(SqlPadrao);
  DMPerda.fdqryLISTA_PERDA.SQL.Add(' where ( tb_perda.prd_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');

  if (pValor <> EmptyStr) then
    DMPerda.fdqryLISTA_PERDA.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');

  DMPerda.fdqryLISTA_PERDA.SQL.Add(' order by tb_perda.prd_id desc');
  DMPerda.fdqryLISTA_PERDA.Open();

end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMPerda.fdtrnsPerda.StartTransaction;
  DMPerda.fdqryTB_PERDA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMPerda.fdqryTB_PERDA.Insert;

    // 3 - Buscar o ultimo sequencial
    DMPerda.fdqryTB_PERDAPRD_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMPerda.fdqryTB_PERDAPRD_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_PERCA');
    DMPerda.fdqryTB_PERDAPRD_DT_EMISSAO.AsDateTime := Date;
    DMPerda.fdqryTB_PERDAPRD_DT_LANCAMENTO.AsDateTime := Now;
    DMPerda.fdqryTB_PERDAPRD_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;
    DMPerda.fdqryTB_PERDAPRD_STATUS.AsString := 'A';

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMPerda.fdtrnsPerda;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMPerda.fdqryTB_PERDA.SQL.Text;
    QryAnterior.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('prd_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMPerda.fdqryTB_PERDA.Edit;
  end;
  if (Acao = 'C') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMPerda.fdqryTB_PERDA.Close;
  DMPerda.fdqryTB_PERDA.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPerda.fdqryTB_PERDA.ParamByName('prd_id').AsInteger := pAbertura.pInteger01;
  DMPerda.fdqryTB_PERDA.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vPerdaID, vPerdaTIPO: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vPerdaID := DMPerda.fdqryTB_PERDAPRD_ID.AsString;
    vPerdaTIPO := DMPerda.fdqryTB_PERDAPRD_TIPO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (Acao = 'I') or (Acao = 'A') then  //Aqui eu faço a movimentação do item no estoque
        MovimentarEstoqueItem(Acao, DMPerda.fdqryTB_PERDAPRD_ID.AsInteger, DMPerda.fdqryTB_PERDAPRD_PRODUTO.AsInteger, DMPerda.fdqryTB_PERDAPRD_QUANTIDADE.AsCurrency);

      if (DMPerda.fdqryTB_PERDA.State in [dsEdit, dsInsert]) then
        DMPerda.fdqryTB_PERDA.Post;
    end
    else
    if (Acao = 'C') then
    begin
      //Aqui eu faço a movimentação do item no estoque
      MovimentarEstoqueItem(Acao, DMPerda.fdqryTB_PERDAPRD_ID.AsInteger, DMPerda.fdqryTB_PERDAPRD_PRODUTO.AsInteger, DMPerda.fdqryTB_PERDAPRD_QUANTIDADE.AsCurrency);

      DMPerda.fdqryTB_PERDA.Edit;
      DMPerda.fdqryTB_PERDAPRD_STATUS.AsString := 'C';
      DMPerda.fdqryTB_PERDA.Post;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMPerda.fdqryTB_PERDA;
      UClassAuditoria.AuditarQuery('TB_PERDA', 'PERDA DE PRODUTOS', vPerdaID, vPerdaTIPO, Acao, Now, QryAnterior, QryNovo, DMPerda.fdtrnsPerda, TGlobal.GetInstance.UsuId);
    end;
    if (DMPerda.fdtrnsPerda.Active) then
      DMPerda.fdtrnsPerda.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMPerda.fdqryTB_PERDA.State in [dsEdit]) then
      DMPerda.fdqryTB_PERDA.Cancel;
    if (DMPerda.fdtrnsPerda.Active) then
      DMPerda.fdtrnsPerda.Rollback;
  end;
  DMPerda.fdqryTB_PERDA.Close;
end;

procedure CalcularPerda();
begin
  DMPerda.fdqryTB_PERDAPRD_VALOR_TOTAL.AsCurrency := DMPerda.fdqryTB_PERDAPRD_QUANTIDADE.AsCurrency * DMPerda.fdqryTB_PERDAPRD_VALOR_UNITARIO.AsCurrency;
end;

procedure MovimentarEstoqueItem(pAcao : string; pPerda, pProduto: Integer; pQtde: Currency);
var
  objProdutoMov: TProdutoItem;
begin
  // Alimentar Objeto ProdutoItem para inclusão do registro de Movimentação
  objProdutoMov := TProdutoItem.Create;
  try
    objProdutoMov.PrdmProduto          := pProduto;
    objProdutoMov.PrdmOrigemMovimento  := 'PERDA';
    objProdutoMov.PrdmOrigemNumero     := pPerda;
    objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
    objProdutoMov.PrdmQuantidade       := pQtde;
    objProdutoMov.PrdmDtLancamento     := getNow();
    if (pAcao = 'I') or (pAcao = 'A') then
    begin
      objProdutoMov.PrdmDtMovimento      := getNow;
      objProdutoMov.PrdmTipo             := 'SAI';
      objProdutoMov.PrdmHistorico        := 'SAÍDA REFERENTE A PERDA: '+ IntToStr(pPerda);
    end
    else
    // Se for Cancelamento
    if (pAcao = 'C') then
    begin
      objProdutoMov.PrdmDtMovimento      := Date;
      // Se for Cancelamento de uma nota de Saída lança movimentação de Entrada
      objProdutoMov.PrdmTipo           := 'ENT';
      objProdutoMov.PrdmHistorico      := 'ENTRADA REFERENTE AO CANCELAMENTO DA PERDA: '+ IntToStr(pPerda);
    end;
    // Incluir Movimentação para o Produto
    UClassProduto.IncluirMovimentacaoProduto(objProdutoMov, DMPerda.fdtrnsPerda);
  finally
    FreeAndNil(objProdutoMov);
  end;
end;

procedure FiltrarQueryPerda(vStatus, vTipo, vProduto: string; vDataInicial, vDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMPerda.fdqryLISTA_PERDA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPerda.fdqryLISTA_PERDA);
  DMPerda.fdqryLISTA_PERDA.SQL.Clear;
  DMPerda.fdqryLISTA_PERDA.SQL.Add(SqlPadrao);
  DMPerda.fdqryLISTA_PERDA.SQL.Add(' where (tb_perda.prd_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (vStatus <> EmptyStr) then
    DMPerda.fdqryLISTA_PERDA.SQL.Add(' and (tb_perda.prd_status = ' + QuotedStr(vStatus) + ')' );

  if (vTipo <> EmptyStr) then
    DMPerda.fdqryLISTA_PERDA.SQL.Add(' and (tb_perda.prd_tipo = ' + QuotedStr(vTipo) + ')' );

  if (vProduto <> EmptyStr) then
    DMPerda.fdqryLISTA_PERDA.SQL.Add(' and (tb_perda.prd_produto = ' + vProduto + ')' );

  if ((vDataInicial  > 0) and (vDataFinal >= vDataInicial)) then
    DMPerda.fdqryLISTA_PERDA.SQL.Add(' and (tb_perda.prd_dt_emissao between ' + TGlobal.GetInstance.DataSQL(vDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(vDataFinal) + ')' );

  DMPerda.fdqryLISTA_PERDA.SQL.Add(' order by tb_perda.prd_id desc');
  DMPerda.fdqryLISTA_PERDA.Open();
end;

procedure FiltrarQueryRelatorio(vStatus, vTipo, vProduto: string; vDataInicial, vDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMPerda.fdqryRELATORIO_PERDA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPerda.fdqryRELATORIO_PERDA);
  DMPerda.fdqryRELATORIO_PERDA.SQL.Clear;
  DMPerda.fdqryRELATORIO_PERDA.SQL.Add(SqlPadrao);
  DMPerda.fdqryRELATORIO_PERDA.SQL.Add(' where (tb_perda.prd_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (vStatus <> EmptyStr) then
    DMPerda.fdqryRELATORIO_PERDA.SQL.Add(' and (tb_perda.prd_status = ' + QuotedStr(vStatus) + ')' );

  if (vTipo <> EmptyStr) then
    DMPerda.fdqryRELATORIO_PERDA.SQL.Add(' and (tb_perda.prd_tipo = ' + QuotedStr(vTipo) + ')' );

  if (vProduto <> EmptyStr) then
    DMPerda.fdqryRELATORIO_PERDA.SQL.Add(' and (tb_perda.prd_produto = ' + vProduto + ')' );

  if ((vDataInicial  > 0) and (vDataFinal >= vDataInicial)) then
    DMPerda.fdqryRELATORIO_PERDA.SQL.Add(' and (tb_perda.prd_dt_emissao between ' + TGlobal.GetInstance.DataSQL(vDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(vDataFinal) + ')' );

  DMPerda.fdqryRELATORIO_PERDA.SQL.Add(' order by tb_perda.prd_id desc');
  DMPerda.fdqryRELATORIO_PERDA.Open();
end;

procedure FecharQueryRelatorio();
begin
  DMPerda.fdqryRELATORIO_PERDA.Close;
  if (DMPerda.fdtrnsPerda.Active) then
    DMPerda.fdtrnsPerda.Commit;
end;

end.
