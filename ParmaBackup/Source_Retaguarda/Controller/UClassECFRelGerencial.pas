unit UClassECFRelGerencial;

interface

uses UClassGlobal, System.SysUtils, FireDAC.Comp.Client, db, Dialogs,
     Controls, StrUtils;

  procedure AbrirQuery(pAbertura: TParametro);
  procedure AbrirQueryLista(pECF: Integer);
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string; pTaIncluindo: Boolean = True);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  function VerificaExisteRelGerencial(pECF: Integer; pIndice: string): Boolean;
  function SequencialIndiceRelGerencial(pEcf: integer): Integer;

  var
  QryAnterior, QryNovo: TFDQuery;

implementation

uses UDMBase, UClassAuditoria, UDMECF;

procedure AbrirQueryLista(pECF: Integer);
begin
  DMECF.fdqryLISTA_ECF_REL_GERENCIAL.Close;
  DMECF.fdqryLISTA_ECF_REL_GERENCIAL.ParamByName('ecfr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMECF.fdqryLISTA_ECF_REL_GERENCIAL.ParamByName('ecfr_ecf').AsInteger := pECF;
  DMECF.fdqryLISTA_ECF_REL_GERENCIAL.Open();
end;

procedure FecharQueryLista;
begin
  DMECF.fdqryLISTA_ECF_REL_GERENCIAL.Close;
  if (DMECF.fdtrnsEcf.Active) then
    DMECF.fdtrnsEcf.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMECF.fdqryTB_ECF_REL_GERENCIAL.Close;
  DMECF.fdqryTB_ECF_REL_GERENCIAL.ParamByName('ecfr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMECF.fdqryTB_ECF_REL_GERENCIAL.ParamByName('ecfr_ecf').AsInteger := DMECF.fdqryTB_ECFECF_ID.AsInteger;
  DMECF.fdqryTB_ECF_REL_GERENCIAL.ParamByName('ecfr_indice').AsString := pAbertura.pString01;
  DMECF.fdqryTB_ECF_REL_GERENCIAL.Open;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMECF.fdtrnsEcf.StartTransaction;
  DMECF.fdqryTB_ECF_REL_GERENCIAL.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMECF.fdqryTB_ECF_REL_GERENCIAL.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMECF.fdqryTB_ECF_REL_GERENCIALECFR_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMECF.fdqryTB_ECF_REL_GERENCIALECFR_ECF.AsInteger     := DMECF.fdqryTB_ECFECF_ID.AsInteger;
    DMECF.fdqryTB_ECF_REL_GERENCIALECFR_INDICE.AsString   := FormatFloat('00', UClassECFRelGerencial.SequencialIndiceRelGerencial(DMECF.fdqryTB_ECFECF_ID.AsInteger));

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior                                       := TFDQuery.Create(nil);
    QryAnterior.Connection                            := DMBase.fdconBase;
    QryAnterior.Transaction                           := DMECF.fdtrnsEcf;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text                              := DMECF.fdqryTB_ECF_REL_GERENCIAL.SQL.Text;
    QryAnterior.ParamByName('ecfr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('ecfr_ecf').AsInteger     := DMECF.fdqryTB_ECFECF_ID.AsInteger;
    QryAnterior.ParamByName('ecfr_indice').AsString   := pAbertura.pString01;
    QryAnterior.Open;

     // 2 - Colocar o dataset em modo de edição
    DMECF.fdqryTB_ECF_REL_GERENCIAL.Edit;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string; pTaIncluindo: Boolean = True);
var
  vRelGerID, vRelGerNome, vDescricao: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vRelGerID := DMECF.fdqryTB_ECF_REL_GERENCIALECFR_INDICE.AsString;
    vRelGerNome := ('ECF: ' + DMECF.fdqryTB_ECF_REL_GERENCIALECFR_ECF.AsString + ' - ' + DMECF.fdqryTB_ECF_REL_GERENCIALECFR_DESCRICAO.AsString);
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMECF.fdqryTB_ECF_REL_GERENCIAL.State in [dsEdit, dsInsert]) then
      begin
        if (Acao = 'I') then
        begin
          if (pTaIncluindo = True) then
          begin
            if MessageDlg('O Relatório Gerencial: [' + DMECF.fdqryTB_ECF_REL_GERENCIALECFR_DESCRICAO.AsString + '] '+
                          'será programado.' + sLineBreak +
                          'Cuidado !! A programação de Relatório Gerencial é irreversível.' + sLineBreak +
                          'Confirma a operação ?',mtConfirmation,mbYesNoCancel,0) <> mrYes
            then
              exit ;
          end;
          try
            vDescricao := DMECF.fdqryTB_ECF_REL_GERENCIALECFR_DESCRICAO.AsString;
            DMECF.ECFImpressora.ProgramaRelatoriosGerenciais(vDescricao, EmptyStr);
            // Gravar
            DMECF.fdqryTB_ECF_REL_GERENCIAL.Post;
          except
            on E : Exception do
            begin
              MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMECF.fdqryTB_ECF_REL_GERENCIAL), mtWarning, [mbOK], 0);
            end;
          end;
        end
        else
          DMECF.fdqryTB_ECF_REL_GERENCIAL.Post;
      end;
    end
    else
    if (Acao = 'E') then
    begin
      if (DMECF.fdqryTB_ECF_REL_GERENCIAL.Active) then
        DMECF.fdqryTB_ECF_REL_GERENCIAL.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMECF.fdqryTB_ECF_REL_GERENCIAL;
      UClassAuditoria.AuditarQuery('TB_ECF_REL_GERENCIAL', 'ECF REL GERENCIAL', vRelGerID, vRelGerNome, Acao, Now, QryAnterior, QryNovo, DMECF.fdtrnsEcf, TGlobal.GetInstance.UsuId);
    end;
    // Comitar
    if (DMECF.fdtrnsEcf.Active) then
      DMECF.fdtrnsEcf.CommitRetaining;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMECF.fdqryTB_ECF_REL_GERENCIAL.State in [dsEdit]) then
      DMECF.fdqryTB_ECF_REL_GERENCIAL.Cancel;
    if (DMECF.fdtrnsEcf.Active) then
      DMECF.fdtrnsEcf.Rollback;
  end;
  DMECF.fdqryTB_ECF_REL_GERENCIAL.Close;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

function VerificaExisteRelGerencial(pECF: Integer; pIndice: string): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMECF.fdtrnsEcf;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                       ');
    Query.SQL.Add('     tb_ecf_rel_gerencial.ecfr_indice                        ');
    Query.SQL.Add('from tb_ecf_rel_gerencial                                    ');
    Query.SQL.Add('where                                                        ');
    Query.SQL.Add('   (                                                         ');
    Query.SQL.Add('      (tb_ecf_rel_gerencial.ecfr_empresa = :ecfr_empresa)    ');
    Query.SQL.Add('    and                                                      ');
    Query.SQL.Add('       (tb_ecf_rel_gerencial.ecfr_ecf = :ecfr_ecf)           ');
    Query.SQL.Add('    and                                                      ');
    Query.SQL.Add('       (tb_ecf_rel_gerencial.ecfr_indice = :ecfr_indice)     ');
    Query.SQL.Add('   )                                                         ');
    Query.ParamByName('ecfr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ecfr_ecf').AsInteger     := pECF;
    Query.ParamByName('ecfr_indice').AsString   := pIndice;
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

function SequencialIndiceRelGerencial(pEcf: integer): Integer;
var
  Query: TFDQuery;
  proximo_id: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMECF.fdtrnsEcf;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(cast(tb_ecf_rel_gerencial.ecfr_indice as numeric(2))), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_ecf_rel_gerencial                                                                    ');
    Query.SQL.Add('where                                                                                        ');
    Query.SQL.Add('  (tb_ecf_rel_gerencial.ecfr_empresa = :ecfr_empresa) and                                    ');
    Query.SQL.Add('  (tb_ecf_rel_gerencial.ecfr_ecf = :ecfr_ecf)                                                ');
    Query.ParamByName('ecfr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ecfr_ecf').AsInteger := pEcf;
    Query.Open;
    proximo_id := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

end.
