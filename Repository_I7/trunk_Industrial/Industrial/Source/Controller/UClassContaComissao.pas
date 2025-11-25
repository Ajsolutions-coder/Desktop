unit UClassContaComissao;

interface

uses UDMContaComissao, UClassGlobal, SysUtils, UDMBase, FireDAC.Comp.Client, DB, UClassAuditoria, Vcl.Controls,
  UClassMovContaRealizado, Vcl.Forms;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure AbrirQueryFiltro(pStatus, pTipo, pCodigo, pVendedor: string; pDtInicialEmissao, pDtFinalEmissao, pDtInicialAgendamento, pDtFinalAgendamento: TDate);

  // Relatório
  procedure AbrirQueryRelatorio(pStatus, pTipo, pVendedor, pStatusVend: string; pDtInicialEmissao, pDtFinalEmissao, pDtInicialAgendamento, pDtFinalAgendamento: TDate);

  var
    QryAnterior, QryNovo: TFDQuery;
    vHint: THintWindow;

implementation

procedure AbrirQueryLista;
begin
  DMContaComissao.fdqryLISTA_CONTA_COMISSAO.Close;
  DMContaComissao.fdqryLISTA_CONTA_COMISSAO.ParamByName('ctc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMContaComissao.fdqryLISTA_CONTA_COMISSAO.ParamByName('ctc_dt_emissao').AsDate := getDate;
  DMContaComissao.fdqryLISTA_CONTA_COMISSAO.Open();
end;

procedure FecharQueryLista;
begin
  DMContaComissao.fdqryLISTA_CONTA_COMISSAO.Close;
  if (DMContaComissao.fdtrnsContaComissao.Active) then
    DMContaComissao.fdtrnsContaComissao.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin

  DMContaComissao.fdqryLISTA_CONTA_COMISSAO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMContaComissao.fdqryLISTA_CONTA_COMISSAO);
  DMContaComissao.fdqryLISTA_CONTA_COMISSAO.SQL.Clear;
  DMContaComissao.fdqryLISTA_CONTA_COMISSAO.SQL.Add(SqlPadrao);
  DMContaComissao.fdqryLISTA_CONTA_COMISSAO.SQL.Add(' where ( tb_conta_comissao.ctc_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');

  if (pValor <> EmptyStr) then
    DMContaComissao.fdqryLISTA_CONTA_COMISSAO.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');

  DMContaComissao.fdqryLISTA_CONTA_COMISSAO.SQL.Add(' order by tb_conta_comissao.ctc_id desc');
  DMContaComissao.fdqryLISTA_CONTA_COMISSAO.Open();

end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMContaComissao.fdtrnsContaComissao.StartTransaction;
  DMContaComissao.fdqryTB_CONTA_COMISSAO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMContaComissao.fdqryTB_CONTA_COMISSAO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMContaComissao.fdqryTB_CONTA_COMISSAOCTC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMContaComissao.fdqryTB_CONTA_COMISSAOCTC_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_CONTA_COMISSAO');
    DMContaComissao.fdqryTB_CONTA_COMISSAOCTC_DT_EMISSAO.AsDateTime := getDate;
    DMContaComissao.fdqryTB_CONTA_COMISSAOCTC_DT_LANCAMENTO.AsDateTime := getNow;
    DMContaComissao.fdqryTB_CONTA_COMISSAOCTC_VALOR.AsCurrency := 0;
    DMContaComissao.fdqryTB_CONTA_COMISSAOCTC_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;
    DMContaComissao.fdqryTB_CONTA_COMISSAOCTC_STATUS.AsString := 'A';
//    DMContaComissao.fdqryTB_CONTA_COMISSAOCTC_DEBITO_CREDITO.AsString := 'D';
    DMContaComissao.fdqryTB_CONTA_COMISSAOCTC_COMPENSADO.AsString := 'N';
    DMContaComissao.fdqryTB_CONTA_COMISSAOCTC_DT_COMPENSADO.AsDateTime := getDate;
    DMContaComissao.fdqryTB_CONTA_COMISSAOCTC_ORIGEM.AsString := 'MANUAL';
    DMContaComissao.fdqryTB_CONTA_COMISSAOCTC_ESPECIE_MOEDA.AsString := 'DN';
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMContaComissao.fdtrnsContaComissao;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMContaComissao.fdqryTB_CONTA_COMISSAO.SQL.Text;
    QryAnterior.ParamByName('ctc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('ctc_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMContaComissao.fdqryTB_CONTA_COMISSAO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMContaComissao.fdqryTB_CONTA_COMISSAO.Close;
  DMContaComissao.fdqryTB_CONTA_COMISSAO.ParamByName('ctc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMContaComissao.fdqryTB_CONTA_COMISSAO.ParamByName('ctc_id').AsInteger := pAbertura.pInteger01;
  DMContaComissao.fdqryTB_CONTA_COMISSAO.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vAuditoriaID, vAuditoriaDesricao: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vAuditoriaID := DMContaComissao.fdqryTB_CONTA_COMISSAOCTC_ID.AsString;
    vAuditoriaDesricao := DMContaComissao.fdqryTB_CONTA_COMISSAOCTC_HISTORICO.AsString;
    if (Acao = 'V') then
    begin
      if (DMContaComissao.fdqryTB_CONTA_COMISSAO.State in [dsEdit, dsInsert]) then
        DMContaComissao.fdqryTB_CONTA_COMISSAO.Post;
    end
    else
    if (Acao = 'I') or (Acao = 'A') then
    begin

      if (Acao = 'I') and not(DMContaComissao.fdqryTB_CONTA_COMISSAOCTC_DT_AGENDADO.AsDateTime > 0) then
        DMContaComissao.fdqryTB_CONTA_COMISSAOCTC_DT_AGENDADO.AsDateTime := DMContaComissao.fdqryTB_CONTA_COMISSAOCTC_DT_COMPENSADO.AsDateTime;

      if (DMContaComissao.fdqryTB_CONTA_COMISSAO.State in [dsEdit, dsInsert]) then
        DMContaComissao.fdqryTB_CONTA_COMISSAO.Post;
    end
    else
    if (Acao = 'E') then
    begin
       // Excluir
      DMContaComissao.fdqryTB_CONTA_COMISSAO.Delete;
    end
    else
    if (Acao = 'C') then
    begin
      // Coloca Query em Edição e muda Status para CANCELADO
      // Cancelar
      DMContaComissao.fdqryTB_CONTA_COMISSAO.Edit;
      DMContaComissao.fdqryTB_CONTA_COMISSAOCTC_STATUS.AsString := 'C';
      if (DMContaComissao.fdqryTB_CONTA_COMISSAO.State in [dsEdit, dsInsert]) then
        DMContaComissao.fdqryTB_CONTA_COMISSAO.Post;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMContaComissao.fdqryTB_CONTA_COMISSAO;
      UClassAuditoria.AuditarQuery('TB_CONTA_COMISSAO', 'CONTA COMISSÃO', vAuditoriaID, vAuditoriaDesricao, Acao, getNow, QryAnterior, QryNovo, DMContaComissao.fdtrnsContaComissao, TGlobal.GetInstance.UsuId);
    end;
    if (DMContaComissao.fdtrnsContaComissao.Active) then
      DMContaComissao.fdtrnsContaComissao.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMContaComissao.fdqryTB_CONTA_COMISSAO.State in [dsEdit]) then
      DMContaComissao.fdqryTB_CONTA_COMISSAO.Cancel;
    if (DMContaComissao.fdtrnsContaComissao.Active) then
      DMContaComissao.fdtrnsContaComissao.Rollback;
  end;
  DMContaComissao.fdqryTB_CONTA_COMISSAO.Close;
end;

//Query do filtro
procedure AbrirQueryFiltro(pStatus, pTipo, pCodigo, pVendedor: string; pDtInicialEmissao, pDtFinalEmissao, pDtInicialAgendamento, pDtFinalAgendamento: TDate);
var
  SqlPadrao: String;
begin
  DMContaComissao.fdqryLISTA_CONTA_COMISSAO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMContaComissao.fdqryLISTA_CONTA_COMISSAO);
  DMContaComissao.fdqryLISTA_CONTA_COMISSAO.SQL.Clear;
  DMContaComissao.fdqryLISTA_CONTA_COMISSAO.SQL.Add(SqlPadrao);
  DMContaComissao.fdqryLISTA_CONTA_COMISSAO.SQL.Add(' where                                                                                                     ');
  DMContaComissao.fdqryLISTA_CONTA_COMISSAO.SQL.Add('    (                                                                                                      ');
  DMContaComissao.fdqryLISTA_CONTA_COMISSAO.SQL.Add('      (tb_conta_comissao.ctc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) +                       ') ');

 if (pStatus <> EmptyStr) then
   DMContaComissao.fdqryLISTA_CONTA_COMISSAO.SQL.Add(' and (tb_conta_comissao.ctc_status = ' + QuotedStr(pStatus) + ' )');

 if (pTipo <> EmptyStr) then
   DMContaComissao.fdqryLISTA_CONTA_COMISSAO.SQL.Add(' and (tb_conta_comissao.ctc_debito_credito = ' + QuotedStr(pTipo) + ' )');

 if (pCodigo <> EmptyStr) then
   DMContaComissao.fdqryLISTA_CONTA_COMISSAO.SQL.Add(' and (tb_conta_comissao.ctc_id = ' + pCodigo + ' )');

 if (pVendedor <> EmptyStr) then
   DMContaComissao.fdqryLISTA_CONTA_COMISSAO.SQL.Add(' and (tb_conta_comissao.ctc_vendedor = ' + pVendedor + ' )');

 if ((pDtInicialEmissao  > 0) and (pDtFinalEmissao >= pDtInicialEmissao)) then
   DMContaComissao.fdqryLISTA_CONTA_COMISSAO.SQL.Add(' and (tb_conta_comissao.ctc_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDtInicialEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFinalEmissao) + ')' );

 if ((pDtInicialAgendamento  > 0) and (pDtFinalAgendamento >= pDtInicialAgendamento)) then
   DMContaComissao.fdqryLISTA_CONTA_COMISSAO.SQL.Add(' and (tb_conta_comissao.ctc_dt_agendado between ' + TGlobal.GetInstance.DataSQL(pDtInicialAgendamento) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFinalAgendamento) + ')' );

  DMContaComissao.fdqryLISTA_CONTA_COMISSAO.SQL.Add('    )                                                                                                      ');
  DMContaComissao.fdqryLISTA_CONTA_COMISSAO.SQL.Add(' order by tb_conta_comissao.ctc_id desc');

//  DMContaComissao.fdqryLISTA_CONTA_COMISSAO.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMContaComissao.fdqryLISTA_CONTA_COMISSAO.Open();
end;

procedure ExcluirMovimentacaoCaixa(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_MOVIMENTO_CAIXA         ');
    Query.SQL.Add(' where (MOV_EMPRESA = :MOV_EMPRESA) and ');
    Query.SQL.Add('      (MOV_ORIGEM = :MOV_ORIGEM) and    ');
    Query.SQL.Add('      (MOV_ID_ORIGEM = :MOV_ID_ORIGEM)  ');
    // Prencher Parametros
    Query.ParamByName('MOV_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('MOV_ORIGEM').AsString     := pOrigem;
    Query.ParamByName('MOV_ID_ORIGEM').AsInteger := pIdOrigem;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarIdMovimento(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                    ');
    Query.SQL.Add('     tb_movimento_caixa.mov_id                             ');
    Query.SQL.Add(' from tb_movimento_caixa                                   ');
    Query.SQL.Add(' where                                                     ');
    Query.SQL.Add('    (                                                      ');
    Query.SQL.Add('       (tb_movimento_caixa.mov_empresa = :mov_empresa)     ');
    Query.SQL.Add('    and                                                    ');
    Query.SQL.Add('       (tb_movimento_caixa.mov_origem = :mov_origem)       ');
    Query.SQL.Add('    and                                                    ');
    Query.SQL.Add('       (tb_movimento_caixa.mov_id_origem = :mov_id_origem) ');
    Query.SQL.Add('    )                                                      ');

    Query.ParamByName('mov_empresa').AsInteger       := TGlobal.GetInstance.EmpId;
    Query.ParamByName('mov_origem').AsString         := pOrigem;
    Query.ParamByName('mov_id_origem').AsInteger     := pIdOrigem;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Result := Query.FieldByName('mov_id').AsInteger
    end
    else
      Result := 0;
  finally
    FreeAndNil(Query);
  end;
end;

//Query do filtro Relatorio
procedure AbrirQueryRelatorio(pStatus, pTipo, pVendedor, pStatusVend: string; pDtInicialEmissao, pDtFinalEmissao, pDtInicialAgendamento, pDtFinalAgendamento: TDate);
var
  SqlPadrao: String;
begin
  DMContaComissao.fdqryREL_HISTORICO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMContaComissao.fdqryREL_HISTORICO);
  DMContaComissao.fdqryREL_HISTORICO.SQL.Clear;
  DMContaComissao.fdqryREL_HISTORICO.SQL.Add(SqlPadrao);
  DMContaComissao.fdqryREL_HISTORICO.SQL.Add(' where                                                                                                     ');
  DMContaComissao.fdqryREL_HISTORICO.SQL.Add('    (                                                                                                      ');
  DMContaComissao.fdqryREL_HISTORICO.SQL.Add('      (tb_conta_comissao.ctc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) +                       ') ');
  DMContaComissao.fdqryREL_HISTORICO.SQL.Add(' and (tb_conta_comissao.ctc_status <> ''C'' )');

  if pStatusVend = 'A' then
    DMContaComissao.fdqryREL_HISTORICO.SQL.Add(' and (tb_vendedor.vdr_status <> ''I'' )');

  if pStatusVend = 'I' then
    DMContaComissao.fdqryREL_HISTORICO.SQL.Add(' and (tb_vendedor.vdr_status = ''I'' )');

 if (pStatus <> EmptyStr) then
   DMContaComissao.fdqryREL_HISTORICO.SQL.Add(' and (tb_conta_comissao.ctc_status = ' + QuotedStr(pStatus) + ' )');

 if (pTipo <> EmptyStr) then
   DMContaComissao.fdqryREL_HISTORICO.SQL.Add(' and (tb_conta_comissao.ctc_debito_credito = ' + QuotedStr(pTipo) + ' )');

 if (pVendedor <> EmptyStr) then
   DMContaComissao.fdqryREL_HISTORICO.SQL.Add(pVendedor);

 if ((pDtInicialEmissao  > 0) and (pDtFinalEmissao >= pDtInicialEmissao)) then
   DMContaComissao.fdqryREL_HISTORICO.SQL.Add(' and (tb_conta_comissao.ctc_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDtInicialEmissao) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFinalEmissao) + ')' );

 if ((pDtInicialAgendamento  > 0) and (pDtFinalAgendamento >= pDtInicialAgendamento)) then
   DMContaComissao.fdqryREL_HISTORICO.SQL.Add(' and (tb_conta_comissao.ctc_dt_agendado between ' + TGlobal.GetInstance.DataSQL(pDtInicialAgendamento) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFinalAgendamento) + ')' );

  DMContaComissao.fdqryREL_HISTORICO.SQL.Add('    )                                                                                                      ');
  DMContaComissao.fdqryREL_HISTORICO.SQL.Add(' order by tb_conta_comissao.ctc_vendedor, tb_conta_comissao.ctc_dt_emissao');
  DMContaComissao.fdqryREL_HISTORICO.Open();
end;

end.
