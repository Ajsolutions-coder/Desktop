unit UClassSpedPisCofinsPlanoContas;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TPlanoContasContabil = Class
  Protected
    FPCCId          : Integer;
    FPCCStatus      : string;
    FPCCFPCCDt_Alt  : TDate;
    FPCCCod_Nat_cc  : string;
    FPCCInd_Cta     : string;
    FPCCNivel       : string;
    FPCCNome_Cta    : string;
    FPCCCod_Cta     : string;
    FPCCCod_Cta_Ref : string;
    FPCCCnpj_Est    : string;

  Published
    property PCC_Id          : Integer  read FPCCId          write FPCCId;
    property PCC_Status      : string   read FPCCStatus      write FPCCStatus;
    property PCC_Dt_Alt      : TDate    read FPCCFPCCDt_Alt  write FPCCFPCCDt_Alt;
    property PCC_Cod_Nat_cc  : string   read FPCCCod_Nat_cc  write FPCCCod_Nat_cc;
    property PCC_Ind_Cta     : string   read FPCCInd_Cta     write FPCCInd_Cta;
    property PCC_Nivel       : string   read FPCCNivel       write FPCCNivel;
    property PCC_Nome_Cta    : string   read FPCCNome_Cta    write FPCCNome_Cta;
    property PCC_Cod_Cta     : string   read FPCCCod_Cta     write FPCCCod_Cta;
    property PCC_Cod_Cta_Ref : string   read FPCCCod_Cta_Ref write FPCCCod_Cta_Ref;
    property PCC_Cnpj_Est    : string   read FPCCCnpj_Est    write FPCCCnpj_Est;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  function RetornarQueryPesquisa(): TFDQuery;
  function RetornaDadosTabelaPlanoContas(pID: Integer): TPlanoContasContabil;
  procedure FecharQueryPesquisa();

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses
  UDMSpedPisCofinsPlanoContas, UClassAuditoria;

procedure AbrirQueryLista();
begin
  DMSpedPisCofinsPlanoContas.fdqryLISTA_PLANO_CONTAS.Close;
  DMSpedPisCofinsPlanoContas.fdqryLISTA_PLANO_CONTAS.ParamByName('spcp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedPisCofinsPlanoContas.fdqryLISTA_PLANO_CONTAS.Open();
end;

procedure FecharQueryLista;
begin
  DMSpedPisCofinsPlanoContas.fdqryLISTA_PLANO_CONTAS.Close;
  if (DMSpedPisCofinsPlanoContas.fdtrnsPlanoContas.Active) then
    DMSpedPisCofinsPlanoContas.fdtrnsPlanoContas.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMSpedPisCofinsPlanoContas.fdqryLISTA_PLANO_CONTAS.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMSpedPisCofinsPlanoContas.fdqryLISTA_PLANO_CONTAS);
  DMSpedPisCofinsPlanoContas.fdqryLISTA_PLANO_CONTAS.SQL.Clear;
  DMSpedPisCofinsPlanoContas.fdqryLISTA_PLANO_CONTAS.SQL.Add(SqlPadrao);
  if (pValor <> EmptyStr) then
    DMSpedPisCofinsPlanoContas.fdqryLISTA_PLANO_CONTAS.SQL.Add('WHERE (UPPER(' + pCampo + ') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%' + pValor, pValor))+ '%') + ')');
  DMSpedPisCofinsPlanoContas.fdqryLISTA_PLANO_CONTAS.SQL.Add(' order by tb_sped_pis_cofins_plano_contas.spcp_nome_cta');
  DMSpedPisCofinsPlanoContas.fdqryLISTA_PLANO_CONTAS.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMSpedPisCofinsPlanoContas.fdqryTB_PLANO_CONTAS.Close;
  DMSpedPisCofinsPlanoContas.fdqryTB_PLANO_CONTAS.ParamByName('spcp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSpedPisCofinsPlanoContas.fdqryTB_PLANO_CONTAS.ParamByName('spcp_id').AsInteger := pAbertura.pInteger01;
  DMSpedPisCofinsPlanoContas.fdqryTB_PLANO_CONTAS.Open;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMSpedPisCofinsPlanoContas.fdtrnsPlanoContas.StartTransaction;
  DMSpedPisCofinsPlanoContas.fdqryTB_PLANO_CONTAS.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMSpedPisCofinsPlanoContas.fdqryTB_PLANO_CONTAS.Insert;

    // 3 - Buscar o ultimo sequencial
    DMSpedPisCofinsPlanoContas.fdqryTB_PLANO_CONTASSPCP_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMSpedPisCofinsPlanoContas.fdqryTB_PLANO_CONTASSPCP_ID.AsInteger      := TGlobal.GetInstance.proximoID('TB_SPED_PIS_COFINS_PLANO_CONTAS');
    DMSpedPisCofinsPlanoContas.fdqryTB_PLANO_CONTASSPCP_STATUS.AsString   := 'A';

    // 4 - Preecher os campos chave
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMSpedPisCofinsPlanoContas.fdtrnsPlanoContas;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMSpedPisCofinsPlanoContas.fdqryTB_PLANO_CONTAS.SQL.Text;
    QryAnterior.ParamByName('spcp_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMSpedPisCofinsPlanoContas.fdqryTB_PLANO_CONTAS.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vSpedID, vSpedDescricao: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vSpedID := DMSpedPisCofinsPlanoContas.fdqryTB_PLANO_CONTASSPCP_ID.AsString;
    vSpedDescricao := DMSpedPisCofinsPlanoContas.fdqryTB_PLANO_CONTASSPCP_NOME_CTA.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMSpedPisCofinsPlanoContas.fdqryTB_PLANO_CONTAS.State in [dsEdit, dsInsert]) then
        DMSpedPisCofinsPlanoContas.fdqryTB_PLANO_CONTAS.Post;
    end
    else
    if (Acao = 'E') then
    begin

      DMSpedPisCofinsPlanoContas.fdqryTB_PLANO_CONTAS.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMSpedPisCofinsPlanoContas.fdqryTB_PLANO_CONTAS;
      UClassAuditoria.AuditarQuery('TB_SPED_PIS_COFINS_PLANO_CONTAS', 'PLANO CONTAS 0500', vSpedID, vSpedDescricao, Acao, getNow, QryAnterior, QryNovo, DMSpedPisCofinsPlanoContas.fdtrnsPlanoContas, TGlobal.GetInstance.UsuId);
    end;
    if (DMSpedPisCofinsPlanoContas.fdtrnsPlanoContas.Active) then
      DMSpedPisCofinsPlanoContas.fdtrnsPlanoContas.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMSpedPisCofinsPlanoContas.fdqryTB_PLANO_CONTAS.State in [dsEdit]) then
      DMSpedPisCofinsPlanoContas.fdqryTB_PLANO_CONTAS.Cancel;
    if (DMSpedPisCofinsPlanoContas.fdtrnsPlanoContas.Active) then
      DMSpedPisCofinsPlanoContas.fdtrnsPlanoContas.Rollback;
  end;
  DMSpedPisCofinsPlanoContas.fdqryTB_PLANO_CONTAS.Close;
end;

function RetornarQueryPesquisa(): TFDQuery;
begin
  DMSpedPisCofinsPlanoContas.fdqryPESQUISA_PLANO_CONTAS.ParamByName('spcp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMSpedPisCofinsPlanoContas.fdqryPESQUISA_PLANO_CONTAS;
end;

function RetornaDadosTabelaPlanoContas(pID: Integer): TPlanoContasContabil;
var
  Query: TFDQuery;
  vTabelaPlano: TPlanoContasContabil;
begin
  vTabelaPlano := TPlanoContasContabil.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMSpedPisCofinsPlanoContas.fdtrnsPlanoContas;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                    ');
    Query.SQL.Add('      tb_sped_pis_cofins_plano_contas.spcp_id,                             ');
    Query.SQL.Add('      tb_sped_pis_cofins_plano_contas.spcp_status,                         ');
    Query.SQL.Add('      tb_sped_pis_cofins_plano_contas.spcp_dt_alt,                         ');
    Query.SQL.Add('      tb_sped_pis_cofins_plano_contas.spcp_cod_nat_cc,                     ');
    Query.SQL.Add('      tb_sped_pis_cofins_plano_contas.spcp_ind_cta,                        ');
    Query.SQL.Add('      tb_sped_pis_cofins_plano_contas.spcp_nivel,                          ');
    Query.SQL.Add('      tb_sped_pis_cofins_plano_contas.spcp_cod_cta,                        ');
    Query.SQL.Add('      tb_sped_pis_cofins_plano_contas.spcp_nome_cta,                       ');
    Query.SQL.Add('      tb_sped_pis_cofins_plano_contas.spcp_cod_cta_ref,                    ');
    Query.SQL.Add('      tb_sped_pis_cofins_plano_contas.spcp_cnpj_est                        ');
    Query.SQL.Add('from tb_sped_pis_cofins_plano_contas                                       ');
    Query.SQL.Add('where                                                                      ');
    Query.SQL.Add('    (tb_sped_pis_cofins_plano_contas.spcp_empresa = :spcp_empresa)         ');
    Query.SQL.Add('  and                                                                      ');
    Query.SQL.Add('    (tb_sped_pis_cofins_plano_contas.spcp_id = :spcp_id)                    ');
    Query.ParamByName('spcp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('spcp_id').AsInteger      := pID;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vTabelaPlano.PCC_Id          := Query.FieldByName('spcp_id').AsInteger;
      vTabelaPlano.PCC_Status      := Query.FieldByName('spcp_status').AsString;
      vTabelaPlano.PCC_Dt_Alt      := Query.FieldByName('spcp_dt_alt').AsDateTime;
      vTabelaPlano.PCC_Cod_Nat_cc  := Query.FieldByName('spcp_cod_nat_cc').AsString;
      vTabelaPlano.PCC_Ind_Cta     := Query.FieldByName('spcp_ind_cta').AsString;
      vTabelaPlano.PCC_Nivel       := Query.FieldByName('spcp_nivel').AsString;
      vTabelaPlano.PCC_Nome_Cta    := Query.FieldByName('spcp_nome_cta').AsString;
      vTabelaPlano.PCC_Cod_Cta     := Query.FieldByName('spcp_cod_cta').AsString;
      vTabelaPlano.PCC_Cod_Cta_Ref := Query.FieldByName('spcp_cod_cta_ref').AsString;
      vTabelaPlano.PCC_Cnpj_Est    := Query.FieldByName('spcp_cnpj_est').AsString;
    end
    else
      vTabelaPlano.PCC_Id := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vTabelaPlano;
end;

procedure FecharQueryPesquisa();
begin
  DMSpedPisCofinsPlanoContas.fdqryPESQUISA_PLANO_CONTAS.Close;
end;

end.
