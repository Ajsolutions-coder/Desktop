unit UClassAdmCartao;

interface

uses UClassGlobal, UDMAdmCartao, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
//  function RetornaDadosMarca(pMarca: Integer): TProdMarca;

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses
  UClassAuditoria;

procedure AbrirQueryLista;
begin
  DMAdmCartao.fdqryLISTA_ADM_CARTAO.Close;
  DMAdmCartao.fdqryLISTA_ADM_CARTAO.Open();
end;

procedure FecharQueryLista;
begin
  DMAdmCartao.fdqryLISTA_ADM_CARTAO.Close;
  if (DMAdmCartao.fdtrnsAdmCartao.Active) then
    DMAdmCartao.fdtrnsAdmCartao.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMAdmCartao.fdqryLISTA_ADM_CARTAO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMAdmCartao.fdqryLISTA_ADM_CARTAO);
  DMAdmCartao.fdqryLISTA_ADM_CARTAO.SQL.Clear;
  DMAdmCartao.fdqryLISTA_ADM_CARTAO.SQL.Add(SqlPadrao);
  DMAdmCartao.fdqryLISTA_ADM_CARTAO.SQL.Add(' where  ');
  if (pValor <> EmptyStr) then
    DMAdmCartao.fdqryLISTA_ADM_CARTAO.SQL.Add(' (UPPER(' + pCampo + ') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%' + pValor, pValor)) + '%') + ')');
  DMAdmCartao.fdqryLISTA_ADM_CARTAO.SQL.Add(' order by tb_adm_cartao.admc_cnpj');
  DMAdmCartao.fdqryLISTA_ADM_CARTAO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMAdmCartao.fdqryTB_ADM_CARTAO.Close;
  DMAdmCartao.fdqryTB_ADM_CARTAO.ParamByName('padmc_cnpj').AsString := pAbertura.pString01;
  DMAdmCartao.fdqryTB_ADM_CARTAO.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vCNPJ, vNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vCNPJ := DMAdmCartao.fdqryTB_ADM_CARTAOADMC_CNPJ.AsString;
    vNome := DMAdmCartao.fdqryTB_ADM_CARTAOADMC_NOME_FANTASIA.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMAdmCartao.fdqryTB_ADM_CARTAO.State in [dsEdit, dsInsert]) then
        DMAdmCartao.fdqryTB_ADM_CARTAO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      DMAdmCartao.fdqryTB_ADM_CARTAO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMAdmCartao.fdqryTB_ADM_CARTAO;
      UClassAuditoria.AuditarQuery('TB_ADM_CARTAO',
                                   'ADM CARTAO',
                                   vCNPJ,
                                   vNome,
                                   Acao,
                                   getNow,
                                   QryAnterior,
                                   QryNovo,
                                   DMAdmCartao.fdtrnsAdmCartao,
                                   TGlobal.GetInstance.UsuId);
    end;
    if (DMAdmCartao.fdtrnsAdmCartao.Active) then
      DMAdmCartao.fdtrnsAdmCartao.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMAdmCartao.fdqryTB_ADM_CARTAO.State in [dsEdit]) then
      DMAdmCartao.fdqryTB_ADM_CARTAO.Cancel;
    if (DMAdmCartao.fdtrnsAdmCartao.Active) then
      DMAdmCartao.fdtrnsAdmCartao.Rollback;
  end;
  DMAdmCartao.fdqryTB_ADM_CARTAO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMAdmCartao.fdtrnsAdmCartao.StartTransaction;
  DMAdmCartao.fdqryTB_ADM_CARTAO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMAdmCartao.fdqryTB_ADM_CARTAO.Insert;
    DMAdmCartao.fdqryTB_ADM_CARTAOADMC_STATUS.AsString := 'A';

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMAdmCartao.fdtrnsAdmCartao;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMAdmCartao.fdqryTB_ADM_CARTAO.SQL.Text;
    QryAnterior.ParamByName('padmc_cnpj').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMAdmCartao.fdqryTB_ADM_CARTAO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

//function RetornaDadosMarca(pMarca: Integer): TProdMarca;
//var
//  Query: TFDQuery;
//  vMarca: TProdMarca;
//begin
//  vMarca := TProdMarca.Create;
//  Query := TFDQuery.Create(nil);
//  try
//    Query.Connection := DMBase.fdconBase;
//    Query.Transaction := DMProdMarca.fdtrnsProdMarca;
//    Query.Close;
//    Query.SQL.Clear;
//    Query.SQL.Add(' select                                                   ');
//    Query.SQL.Add('    tb_prod_marca.pmar_id,                                ');
//    Query.SQL.Add('    tb_prod_marca.pmar_descricao                          ');
//    Query.SQL.Add('from tb_prod_marca                                        ');
//    Query.SQL.Add('where                                                     ');
//    Query.SQL.Add('      (tb_prod_marca.pmar_empresa  = :pmar_empresa)       ');
//    Query.SQL.Add('   and (tb_prod_marca.pmar_id = :pmar_id)                 ');
//    Query.ParamByName('pmar_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//    Query.ParamByName('pmar_id').AsInteger      := pMarca;
//    Query.Open;
//    if (Query.RecordCount > 0) then
//    begin
//      vMarca.PMarId := Query.FieldByName('pmar_id').AsInteger;
//      vMarca.PMarNome := Query.FieldByName('pmar_descricao').AsString;
//    end
//    else
//      vMarca.PMarId := 0;
//    Query.Close;
//  finally
//    FreeAndNil(Query);
//  end;
//  Result := vMarca;
//end;

end.
