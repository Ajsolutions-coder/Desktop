unit UClassECFFormaPgto;

interface

uses UClassGlobal, System.SysUtils, FireDAC.Comp.Client, db, Dialogs,
     Controls, StrUtils;

  procedure AbrirQuery(pAbertura: TParametro);
  procedure AbrirQueryLista(pECF: Integer);
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string; pTaIncluindo: Boolean = True);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  function VerificaExisteFormaPgto(pECF: Integer; pIndice: string): Boolean;
  function SequencialIndiceFormaPgto(pEcf: integer): string;
  procedure DeletaFormaPgto(pECF: Integer);

  var
  QryAnterior, QryNovo: TFDQuery;

implementation

uses UDMBase, UClassAuditoria, UDMECF;

procedure AbrirQueryLista(pECF: Integer);
begin
  DMECF.fdqryLISTA_ECF_FORMA_PGTO.Close;
  DMECF.fdqryLISTA_ECF_FORMA_PGTO.ParamByName('ecff_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMECF.fdqryLISTA_ECF_FORMA_PGTO.ParamByName('ecff_ecf').AsInteger := pECF;
  DMECF.fdqryLISTA_ECF_FORMA_PGTO.Open();
end;

procedure FecharQueryLista;
begin
  DMECF.fdqryLISTA_ECF_FORMA_PGTO.Close;
  if (DMECF.fdtrnsEcf.Active) then
    DMECF.fdtrnsEcf.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMECF.fdqryTB_ECF_FORMA_PGTO.Close;
  DMECF.fdqryTB_ECF_FORMA_PGTO.ParamByName('ecff_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMECF.fdqryTB_ECF_FORMA_PGTO.ParamByName('ecff_id').AsInteger := pAbertura.pInteger01;
  DMECF.fdqryTB_ECF_FORMA_PGTO.ParamByName('ecff_ecf').AsInteger := pAbertura.pInteger02;
  DMECF.fdqryTB_ECF_FORMA_PGTO.Open;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMECF.fdtrnsEcf.StartTransaction;
  DMECF.fdqryTB_ECF_FORMA_PGTO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMECF.fdqryTB_ECF_FORMA_PGTO.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMECF.fdqryTB_ECF_FORMA_PGTOECFF_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMECF.fdqryTB_ECF_FORMA_PGTOECFF_ID.AsInteger      := TGlobal.GetInstance.proximoID('TB_ECF_FORMA_PGTO');
    DMECF.fdqryTB_ECF_FORMA_PGTOECFF_ECF.AsInteger     := pAbertura.pInteger02;
    DMECF.fdqryTB_ECF_FORMA_PGTOECFF_INDICE.AsString   := SequencialIndiceFormaPgto(pAbertura.pInteger02);

    // 4 - Preecher os campos chave
    DMECF.fdqryTB_ECF_FORMA_PGTOECFF_STATUS.AsString        := 'A';
    DMECF.fdqryTB_ECF_FORMA_PGTOECFF_PADRAO.AsString        := 'N';
    DMECF.fdqryTB_ECF_FORMA_PGTOECFF_TEF.AsString           := 'N';
    DMECF.fdqryTB_ECF_FORMA_PGTOECFF_PARCELAR.AsString      := 'N';
    DMECF.fdqryTB_ECF_FORMA_PGTOECFF_MAX_PARCELAR.AsInteger := 1;
    DMECF.fdqryTB_ECF_FORMA_PGTOECFF_VINCULADO.AsString     := 'N';

    // Comitar Produto grade para gravar no banco
    if (DMECF.fdqryTB_ECF_FORMA_PGTO.State in [dsEdit, dsInsert]) then
      DMECF.fdqryTB_ECF_FORMA_PGTO.Post;

    if (DMECF.fdtrnsEcf.Active) then
      DMECF.fdtrnsEcf.Commit;
    // Colocar Query em edição
    DMECF.fdqryTB_ECF_FORMA_PGTO.Edit;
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
    QryAnterior.SQL.Text                              := DMECF.fdqryTB_ECF_FORMA_PGTO.SQL.Text;
    QryAnterior.ParamByName('ecff_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('ecff_id').AsInteger      := pAbertura.pInteger01;
    QryAnterior.ParamByName('ecff_ecf').AsInteger     := pAbertura.pInteger02;
    QryAnterior.Open;

     // 2 - Colocar o dataset em modo de edição
    DMECF.fdqryTB_ECF_FORMA_PGTO.Edit;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string; pTaIncluindo: Boolean = True);
var
  vPgtoID, vPgtoNome, vDescricao: string; // Variavel para armazenar ID e Nome para Auditoria
  vVinculado: Boolean;
begin
  if (Botao = 'CON') then
  begin
    vPgtoID := DMECF.fdqryTB_ECF_FORMA_PGTOECFF_ID.AsString;
    vPgtoNome := ('ECF: ' + DMECF.fdqryTB_ECF_FORMA_PGTOECFF_ECF.AsString + ' - ' + DMECF.fdqryTB_ECF_FORMA_PGTOECFF_DESCRICAO.AsString);
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMECF.fdqryTB_ECF_FORMA_PGTO.State in [dsEdit, dsInsert]) then
      begin
        if (Acao = 'I') then
        begin
          if (pTaIncluindo = True) then
          begin
            if MessageDlg('A Forma de Pagamento: [' + DMECF.fdqryTB_ECF_FORMA_PGTOECFF_DESCRICAO.AsString + '] '+
                          'será programada.' + sLineBreak +
                          'Cuidado !! A programação de Formas de Pagamento é irreversivel.' + sLineBreak +
                          'Confirma a operação ?',mtConfirmation,mbYesNoCancel,0) <> mrYes then
              exit ;
          end;
          try
            vDescricao := DMECF.fdqryTB_ECF_FORMA_PGTOECFF_DESCRICAO.AsString;
            if (DMECF.fdqryTB_ECF_FORMA_PGTOECFF_VINCULADO.AsString = 'S') then
              vVinculado := True
            else
              vVinculado := False;
            if (pTaIncluindo = True) then
              DMECF.ECFImpressora.ProgramaFormaPagamento(vDescricao, vVinculado);
            // Gravar
            DMECF.fdqryTB_ECF_FORMA_PGTO.Post;
          except
            on E : Exception do
            begin
              MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMECF.fdqryTB_ECF_FORMA_PGTO), mtWarning, [mbOK], 0);
            end;
          end;
        end
        else
          DMECF.fdqryTB_ECF_FORMA_PGTO.Post;
      end;
    end
    else
    if (Acao = 'E') then
    begin
      if (DMECF.fdqryTB_ECF_FORMA_PGTO.Active) then
        DMECF.fdqryTB_ECF_FORMA_PGTO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMECF.fdqryTB_ECF_FORMA_PGTO;
      UClassAuditoria.AuditarQuery('TB_ECF_FORMA_PGTO', 'ECF FORMA PGTO', vPgtoID, vPgtoNome, Acao, Now, QryAnterior, QryNovo, DMECF.fdtrnsEcf, TGlobal.GetInstance.UsuId);
    end;
    // Comitar
    if (DMECF.fdtrnsEcf.Active) then
      DMECF.fdtrnsEcf.CommitRetaining;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMECF.fdqryTB_ECF_FORMA_PGTO.State in [dsEdit]) then
      DMECF.fdqryTB_ECF_FORMA_PGTO.Cancel;
    if (DMECF.fdtrnsEcf.Active) then
      DMECF.fdtrnsEcf.Rollback;
  end;
  DMECF.fdqryTB_ECF_FORMA_PGTO.Close;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

function VerificaExisteFormaPgto(pECF: Integer; pIndice: string): Boolean;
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
    Query.SQL.Add('     tb_ecf_forma_pgto.ecff_id                               ');
    Query.SQL.Add('from tb_ecf_forma_pgto                                       ');
    Query.SQL.Add('where                                                        ');
    Query.SQL.Add('   (                                                         ');
    Query.SQL.Add('      (tb_ecf_forma_pgto.ecff_empresa = :ecff_empresa)       ');
    Query.SQL.Add('    and                                                      ');
    Query.SQL.Add('       (tb_ecf_forma_pgto.ecff_ecf = :ecff_ecf)              ');
    Query.SQL.Add('    and                                                      ');
    Query.SQL.Add('       (tb_ecf_forma_pgto.ecff_indice = :ecff_indice)        ');
    Query.SQL.Add('   )                                                         ');
    Query.ParamByName('ecff_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ecff_ecf').AsInteger     := pECF;
    Query.ParamByName('ecff_indice').AsString   := pIndice;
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

function SequencialIndiceFormaPgto(pEcf: integer): string;
var
  i: Integer;
begin
  Result := '00';
  {Lê formas de Pagamento do ECF}
  DMECF.ECFImpressora.CarregaFormasPagamento;
  i := (DMECF.ECFImpressora.FormasPagamento.Count + 1);
  Result := formatfloat('00', i);
end;

procedure DeletaFormaPgto(pECF: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMECF.fdtrnsEcf;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' Delete from TB_ECF_FORMA_PGTO                               ');
    Query.SQL.Add(' where (ECFF_EMPRESA = :ECFF_EMPRESA) and                    ');
    Query.SQL.Add('       (ECFF_ECF = :ECFF_ECF)                                ');
    Query.ParamByName('ECFF_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ECFF_ECF').AsInteger     := pECF;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;


end.
