unit UClassProdModoPreparo;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

  procedure AbrirQueryLista(pAbertura: TParametro);
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses
  UDMProdModoPreparo, UClassAuditoria;

procedure AbrirQueryLista(pAbertura: TParametro);
begin
  DMProdModoPreparo.fdqryLISTA_MODO_PREPARO.Close;
  DMProdModoPreparo.fdqryLISTA_MODO_PREPARO.ParamByName('prmp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProdModoPreparo.fdqryLISTA_MODO_PREPARO.ParamByName('prmp_produto').AsInteger := pAbertura.pInteger01;
  DMProdModoPreparo.fdqryLISTA_MODO_PREPARO.Open();
end;

procedure FecharQueryLista;
begin
  DMProdModoPreparo.fdqryLISTA_MODO_PREPARO.Close;
  if (DMProdModoPreparo.fdtrnsProdModoPreparo.Active) then
    DMProdModoPreparo.fdtrnsProdModoPreparo.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMProdModoPreparo.fdqryTB_MODO_PREPARO.Close;
  DMProdModoPreparo.fdqryTB_MODO_PREPARO.ParamByName('prmp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMProdModoPreparo.fdqryTB_MODO_PREPARO.ParamByName('prmp_produto').AsInteger := pAbertura.pInteger01;
  DMProdModoPreparo.fdqryTB_MODO_PREPARO.ParamByName('prmp_modo_preparo').AsInteger := pAbertura.pInteger02;
  DMProdModoPreparo.fdqryTB_MODO_PREPARO.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vModoID, vModoDesc: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vModoID := DMProdModoPreparo.fdqryTB_MODO_PREPAROPRMP_PRODUTO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMProdModoPreparo.fdqryTB_MODO_PREPARO.State in [dsEdit, dsInsert]) then
        DMProdModoPreparo.fdqryTB_MODO_PREPARO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMProdModoPreparo.fdqryTB_MODO_PREPARO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMProdModoPreparo.fdqryTB_MODO_PREPARO;
      UClassAuditoria.AuditarQuery('TB_PROD_MODO_PREPARO', 'MODO PREPARO PRODUTO', vModoID, vModoDesc, Acao, getNow, QryAnterior, QryNovo, DMProdModoPreparo.fdtrnsProdModoPreparo, TGlobal.GetInstance.UsuId);
    end;
    if (DMProdModoPreparo.fdtrnsProdModoPreparo.Active) then
      DMProdModoPreparo.fdtrnsProdModoPreparo.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMProdModoPreparo.fdqryTB_MODO_PREPARO.State in [dsEdit]) then
      DMProdModoPreparo.fdqryTB_MODO_PREPARO.Cancel;
    if (DMProdModoPreparo.fdtrnsProdModoPreparo.Active) then
      DMProdModoPreparo.fdtrnsProdModoPreparo.Rollback;
  end;
  DMProdModoPreparo.fdqryTB_MODO_PREPARO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMProdModoPreparo.fdtrnsProdModoPreparo.StartTransaction;
  DMProdModoPreparo.fdqryTB_MODO_PREPARO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMProdModoPreparo.fdqryTB_MODO_PREPARO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMProdModoPreparo.fdqryTB_MODO_PREPAROPRMP_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMProdModoPreparo.fdqryTB_MODO_PREPAROPRMP_PRODUTO.AsInteger := pAbertura.pInteger01;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMProdModoPreparo.fdtrnsProdModoPreparo;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMProdModoPreparo.fdqryLISTA_MODO_PREPARO.SQL.Text;
    QryAnterior.ParamByName('prmp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('prmp_produto').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMProdModoPreparo.fdqryTB_MODO_PREPARO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

end.
