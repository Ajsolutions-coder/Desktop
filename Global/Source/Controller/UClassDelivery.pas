unit UClassDelivery;

interface

uses UClassGlobal, UDMDelivery, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);

  procedure AlterarSelecaoProdutos(pValor: string);
  procedure AbrirQueryPlataformaItem(pGrupo, pSubGrupo, pMarca :string);

  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;

implementation

uses
  UClassAuditoria;

procedure AbrirQueryLista;
begin
  DMDelivery.fdqryLISTA_DELIVERY.Close();
  DMDelivery.fdqryLISTA_DELIVERY.ParamByName('del_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDelivery.fdqryLISTA_DELIVERY.Open();
end;

procedure FecharQueryLista;
begin
  DMDelivery.fdqryLISTA_DELIVERY.Close;
  if (DMDelivery.fdtrnsDelivery.Active) then
    DMDelivery.fdtrnsDelivery.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMDelivery.fdqryLISTA_DELIVERY.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMDelivery.fdqryLISTA_DELIVERY);
  DMDelivery.fdqryLISTA_DELIVERY.SQL.Clear;
  DMDelivery.fdqryLISTA_DELIVERY.SQL.Add(SqlPadrao);

  DMDelivery.fdqryLISTA_DELIVERY.SQL.Add(' where (tb_delivery.del_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMDelivery.fdqryLISTA_DELIVERY.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMDelivery.fdqryLISTA_DELIVERY.SQL.Add(' order by tb_delivery.del_nome');
  DMDelivery.fdqryLISTA_DELIVERY.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMDelivery.fdqryTB_DELIVERY.Close;
  DMDelivery.fdqryTB_DELIVERY.ParamByName('del_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDelivery.fdqryTB_DELIVERY.ParamByName('del_id').AsInteger := pAbertura.pInteger01;
  DMDelivery.fdqryTB_DELIVERY.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vDelID, vDelNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vDelID := DMDelivery.fdqryTB_DELIVERYDEL_ID.AsString;
    vDelNome := DMDelivery.fdqryTB_DELIVERYDEL_NOME.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMDelivery.fdqryTB_DELIVERY.State in [dsEdit, dsInsert]) then
        DMDelivery.fdqryTB_DELIVERY.Post;
    end
    else
    if (Acao = 'E') then
      DMDelivery.fdqryTB_DELIVERY.Delete;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMDelivery.fdqryTB_DELIVERY;
      UClassAuditoria.AuditarQuery('TB_DELIVERY',
                                   'PLATAFORMA',
                                   vDelID,
                                   vDelNome,
                                   Acao,
                                   getNow,
                                   QryAnterior,
                                   QryNovo,
                                   DMDelivery.fdtrnsDelivery,
                                   TGlobal.GetInstance.UsuId);
    end;
    if (DMDelivery.fdtrnsDelivery.Active) then
      DMDelivery.fdtrnsDelivery.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMDelivery.fdqryTB_DELIVERY.State in [dsEdit, dsInsert]) then
      DMDelivery.fdqryTB_DELIVERY.Cancel;
    if (DMDelivery.fdtrnsDelivery.Active) then
      DMDelivery.fdtrnsDelivery.Rollback;
  end;
  DMDelivery.fdqryTB_DELIVERY.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMDelivery.fdtrnsDelivery.StartTransaction;
  DMDelivery.fdqryTB_DELIVERY.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMDelivery.fdqryTB_DELIVERY.Insert;

    // 3 - Buscar o ultimo sequencial
    DMDelivery.fdqryTB_DELIVERYDEL_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMDelivery.fdqryTB_DELIVERYDEL_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_DELIVERY');
    DMDelivery.fdqryTB_DELIVERYDEL_STATUS.AsString := 'A';

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMDelivery.fdqryTB_DELIVERY.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMDelivery.fdtrnsDelivery;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMDelivery.fdqryTB_DELIVERY.SQL.Text;
    QryAnterior.ParamByName('del_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('del_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AlterarSelecaoProdutos(pValor: string);
var
  registro: Integer;
begin
  if not(DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.Active) then
    Exit;
  registro := DMDelivery.fdqryLISTA_PRODUTO_ALTERARPRD_ID.AsInteger;
  DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.DisableControls;
  try
    DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.First;
    while not(DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.Eof) do
    begin
      if (DMDelivery.fdqryLISTA_PRODUTO_ALTERARPRD_SELECIONADO.AsString <> pValor) then
      begin
        DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.Edit;
        DMDelivery.fdqryLISTA_PRODUTO_ALTERARPRD_SELECIONADO.AsString := pValor;
      end;
      DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.Next;
    end;
  finally
    if (registro > 0) and (DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.RecordCount > 0) then
      DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.Locate('prd_id', registro);
    DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.Refresh;
    DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.EnableControls;
  end;
end;

procedure AbrirQueryPlataformaItem(pGrupo, pSubGrupo, pMarca :string);
var
  vSqlPadrao: string;
begin
  DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.Close;
  DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.SQL.Clear;
  DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add(' select                                                                                ');
  DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto.prd_empresa,                                                           ');
  DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto.prd_id,                                                                ');
  DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto.prd_selecionado,                                                       ');
  DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     (select first 1 tb_prod_codigo_barras.prdc_cod_barras from tb_prod_codigo_barras  ');
  DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('         where (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)                     ');
  DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('            and (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)               ');
  DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('            and (tb_prod_codigo_barras.prdc_principal =  ''S'')                        ');
  DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('      ) as prd_cod_barras,                                                             ');
  DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto.prd_descricao,                                                         ');
  DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto.prd_grupo,                                                             ');
  DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto.prd_subgrupo,                                                          ');
  DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto.prd_marca,                                                             ');
  DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto.prd_preco_venda,                                                       ');
  DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('     tb_produto.prd_preco_venda_varejo                                                 ');
  DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('  from tb_produto                                                                      ');
  DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('    left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_prod_grupo.pgru_id) and (tb_produto.prd_empresa = tb_prod_grupo.pgru_empresa) ');
  DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add('    left outer join tb_prod_marca on (tb_produto.prd_marca = tb_prod_marca.pmar_id) and (tb_produto.prd_empresa = tb_prod_marca.pmar_empresa) ');
  DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add(' where (tb_produto.prd_empresa = :prd_empresa)                                         ');
  DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add(' and (tb_produto.prd_tipo_produto = ''R'')                                             ');

  if (pGrupo <> EmptyStr) then
    DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add(' and (tb_produto.prd_grupo = ' + pGrupo + ')' );

  if (pSubGrupo <> EmptyStr) then
    DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add(' and (tb_produto.prd_subgrupo = ' + pSubGrupo + ')' );

  if (pMarca <> EmptyStr) then
    DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add(' and (tb_produto.prd_marca = ' + pMarca + ')' );

  DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.SQL.Add(' order by tb_produto.prd_descricao');
  DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMDelivery.fdqryLISTA_PRODUTO_ALTERAR.Open();
end;

end.
