unit UClassPlanoContas;

interface

uses UDMPlanoContas, UClassGlobal, SysUtils, UDMBase, FireDAC.Comp.Client, DB, UClassAuditoria, Vcl.Dialogs, Vcl.Forms;

type
  TPlanoConta = record
    pId:   Integer;
    pCodigo : string;
    pPai : string;
    pNivel_1 : Integer;
    pNivel_2 : Integer;
    pNivel_3 : Integer;
    pDescricao : string;
    pTipoConta : string;
    pTem_Filho : string;
  end;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure AbrirQueryPesquisa(pTipo, pFilho: string);
  procedure FecharQueryPesquisa();
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  function RetornaDadosPlanoConta(pId: Integer; pCodigo: string): TPlanoConta;
  function CriarCodigoPlanoContas(pPai: string): string;

  //Saldo Plano Contas
  procedure AbrirQuerySaldoPlanoContas(pDataInicio, pDataFim: TDate);
  procedure FecharQuerySaldoPlanoContas();

  procedure ImprimirSaldoPlanoContas(pDataInicial, pDataFinal: TDate);

  // Relatorio
  procedure AbrirQueryRelatorio(pCaixa, pPlano: Integer; pTipo, pValores, pStatus, pTipoData: string; pDataInicial, pDataFinal: TDate);
  procedure FecharQueryRelatorio();
  procedure AbrirQueryRelatorioMovCaixa(pPlanoContas, pCaixa: Integer; pStatus, pTipoData: string; pDataInicial, pDataFinal: TDate);
  procedure FecharQueryRelatorioMovCaixa();
  procedure AbrirQueryRelatorioRec(pPlanoContas, pCaixa: Integer; pStatus, pTipoData:string; pDataInicial, pDataFinal: TDate);
  procedure FecharQueryRelatorioRec();
  procedure AbrirQueryRelatorioPag(pPlanoContas, pCaixa: Integer; pStatus, pTipoData:string; pDataInicial, pDataFinal: TDate);
  procedure FecharQueryRelatorioPag();

  // Configuração
  procedure AbrirConfPlanoContas;
  procedure FecharConfPlanoContas;
  procedure IniciarConfPlanoConta();
  procedure FinalizarConfPlanoContas(pBotao: string);
  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses
  UDMMovContaRealizado;

procedure AbrirQueryLista;
begin
  DmPlanoContas.fdqryLISTA_PLANO_CONTAS.Close;
  DmPlanoContas.fdqryLISTA_PLANO_CONTAS.Open();
end;

procedure FecharQueryLista;
begin
  DmPlanoContas.fdqryLISTA_PLANO_CONTAS.Close;
  if (DmPlanoContas.fdtrnsPlanoContas.Active) then
    DmPlanoContas.fdtrnsPlanoContas.Commit;
end;

procedure AbrirQueryPesquisa(pTipo, pFilho: string);
var
  SqlPadrao: String;
begin
  DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS);
  DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS.SQL.Clear;
  DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS.SQL.Add(SqlPadrao);
  DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS.SQL.Add(' where (tb_plano_conta.plc_empresa > 0)                                ');
  if (pTipo <> EmptyStr) then
    DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS.SQL.Add('  and (tb_plano_conta.plc_tipo_conta = :plc_tipo_conta)                           ');

  if (pFilho = 'S') then
  begin
    DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS.SQL.Add('     and                                                                          ');
    DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS.SQL.Add('       (not exists ( select tb_plano_contas_pai.plc_codigo                        ');
    DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS.SQL.Add('                      from tb_plano_conta as tb_plano_contas_pai                  ');
    DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS.SQL.Add('                    where                                                         ');
    DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS.SQL.Add('                      (tb_plano_contas_pai.plc_empresa = :plc_empresa)            ');
    DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS.SQL.Add('                      and                                                         ');
    DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS.SQL.Add('                      (tb_plano_contas_pai.plc_pai = tb_plano_conta.plc_codigo)   ');
    DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS.SQL.Add('                    )                                                             ');
    DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS.SQL.Add('            )                                                                     ');
    DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS.SQL.Add('     order by tb_plano_conta.plc_codigo                                           ');
  end;
  if (pTipo <> EmptyStr) then
    DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS.ParamByName('plc_tipo_conta').AsString := pTipo;
  DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS.Open();
end;

procedure FecharQueryPesquisa();
begin
  DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS.Close;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DmPlanoContas.fdqryLISTA_PLANO_CONTAS.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DmPlanoContas.fdqryLISTA_PLANO_CONTAS);
  DmPlanoContas.fdqryLISTA_PLANO_CONTAS.SQL.Clear;
  DmPlanoContas.fdqryLISTA_PLANO_CONTAS.SQL.Add(SqlPadrao);
  DmPlanoContas.fdqryLISTA_PLANO_CONTAS.SQL.Add(' where ( tb_plano_conta.plc_empresa > 0 )');

  if (pValor <> EmptyStr) then
    DmPlanoContas.fdqryLISTA_PLANO_CONTAS.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');

  DmPlanoContas.fdqryLISTA_PLANO_CONTAS.SQL.Add(' order by tb_plano_conta.plc_codigo, tb_plano_conta.plc_id');
  DmPlanoContas.fdqryLISTA_PLANO_CONTAS.Open();
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DmPlanoContas.fdtrnsPlanoContas.StartTransaction;
  DmPlanoContas.fdqryTB_PLANO_CONTAS.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DmPlanoContas.fdqryTB_PLANO_CONTAS.Insert;

    // 3 - Buscar o ultimo sequencial
    DmPlanoContas.fdqryTB_PLANO_CONTASPLC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DmPlanoContas.fdqryTB_PLANO_CONTASPLC_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_PLANO_CONTAS', false);;
    DmPlanoContas.fdqryTB_PLANO_CONTASPLC_DT_CADASTRO.AsDateTime := getNow;
    DmPlanoContas.fdqryTB_PLANO_CONTASPLC_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;
    DmPlanoContas.fdqryTB_PLANO_CONTASPLC_STATUS.AsString := 'A';

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DmPlanoContas.fdtrnsPlanoContas;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DmPlanoContas.fdqryTB_PLANO_CONTAS.SQL.Text;
    QryAnterior.ParamByName('plc_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DmPlanoContas.fdqryTB_PLANO_CONTAS.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DmPlanoContas.fdqryTB_PLANO_CONTAS.Close;
  DmPlanoContas.fdqryTB_PLANO_CONTAS.ParamByName('plc_id').AsInteger := pAbertura.pInteger01;
  DmPlanoContas.fdqryTB_PLANO_CONTAS.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vAuditoriaID, vAuditoriaDesricao: string; // Variavel para armazenar ID e Nome para Auditoria
  vId: Integer;
begin
  vId := DmPlanoContas.fdqryTB_PLANO_CONTASPLC_ID.AsInteger;
  if (Botao = 'CON') then
  begin
    vAuditoriaID := DmPlanoContas.fdqryTB_PLANO_CONTASPLC_ID.AsString;
    vAuditoriaDesricao := DmPlanoContas.fdqryTB_PLANO_CONTASPLC_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DmPlanoContas.fdqryTB_PLANO_CONTAS.State in [dsEdit, dsInsert]) then
        DmPlanoContas.fdqryTB_PLANO_CONTAS.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DmPlanoContas.fdqryTB_PLANO_CONTAS.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DmPlanoContas.fdqryTB_PLANO_CONTAS;
      UClassAuditoria.AuditarQuery('TB_PLANO_CONTAS', 'PLANO DE CONTAS', vAuditoriaID, vAuditoriaDesricao, Acao, getNow, QryAnterior, QryNovo, DmPlanoContas.fdtrnsPlanoContas, TGlobal.GetInstance.UsuId);
    end;
    if (DmPlanoContas.fdtrnsPlanoContas.Active) then
      DmPlanoContas.fdtrnsPlanoContas.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DmPlanoContas.fdqryTB_PLANO_CONTAS.State in [dsEdit]) then
      DmPlanoContas.fdqryTB_PLANO_CONTAS.Cancel;
    if (DmPlanoContas.fdtrnsPlanoContas.Active) then
      DmPlanoContas.fdtrnsPlanoContas.Rollback;
    if (Acao = 'I') then
      TGlobal.GetInstance.DeletarID('TB_PLANO_CONTAS', vId, False);
  end;
  DmPlanoContas.fdqryTB_PLANO_CONTAS.Close;
end;

function RetornaDadosPlanoConta(pId: Integer; pCodigo: string): TPlanoConta;
var
  Query: TFDQuery;
  PlanoConta: TPlanoConta;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DmPlanoContas.fdtrnsPlanoContas;
    Query.Close;
    Query.SQL.Clear;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                           ');
    Query.SQL.Add('  tb_plano_conta.plc_id,                                                         ');
    Query.SQL.Add('  tb_plano_conta.plc_codigo,                                                     ');
    Query.SQL.Add('  tb_plano_conta.plc_pai,                                                        ');
    Query.SQL.Add('  tb_plano_conta.plc_nivel_1,                                                    ');
    Query.SQL.Add('  tb_plano_conta.plc_nivel_2,                                                    ');
    Query.SQL.Add('  tb_plano_conta.plc_nivel_3,                                                    ');
    Query.SQL.Add('  tb_plano_conta.plc_descricao,                                                  ');
    Query.SQL.Add('  tb_plano_conta.plc_tipo_conta,                                                 ');
    Query.SQL.Add('  case when ((exists ( select tb_plano_contas_pai.plc_codigo                     ');
    Query.SQL.Add('                       from tb_plano_conta as tb_plano_contas_pai                ');
    Query.SQL.Add('                     where                                                       ');
    Query.SQL.Add('                       (tb_plano_contas_pai.plc_empresa > 0)                     ');
    Query.SQL.Add('                       and                                                       ');
    Query.SQL.Add('                       (tb_plano_contas_pai.plc_pai = tb_plano_conta.plc_codigo) ');
    Query.SQL.Add('                     )                                                           ');
    Query.SQL.Add('             )) then ''S''                                                       ');
    Query.SQL.Add('             else ''N''                                                          ');
    Query.SQL.Add('      end as Tem_Filhos                                                          ');
    Query.SQL.Add('from tb_plano_conta                                                              ');
    Query.SQL.Add('where                                                                            ');
    Query.SQL.Add('  (tb_plano_conta.plc_empresa > 0) ');
    if (pId > 0) then
    begin
      Query.SQL.Add(' and (tb_plano_conta.plc_id = :plc_id)       ');
      Query.ParamByName('plc_id').AsInteger := pId;
    end;
    if (pCodigo <> EmptyStr) then
    begin
      Query.SQL.Add(' and (tb_plano_conta.plc_codigo = :plc_codigo)       ');
      Query.ParamByName('plc_codigo').AsString := pCodigo;
    end;

    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      PlanoConta.pId         := Query.FieldByName('plc_id').AsInteger;
      PlanoConta.pCodigo     := Query.FieldByName('plc_codigo').AsString;
      PlanoConta.pPai        := Query.FieldByName('plc_pai').AsString;
      PlanoConta.pNivel_1    := Query.FieldByName('plc_nivel_1').AsInteger;
      PlanoConta.pNivel_2    := Query.FieldByName('plc_nivel_2').AsInteger;
      PlanoConta.pNivel_3    := Query.FieldByName('plc_nivel_3').AsInteger;
      PlanoConta.pDescricao  := Query.FieldByName('plc_descricao').AsString;
      PlanoConta.pTipoConta  := Query.FieldByName('plc_tipo_conta').AsString;
      PlanoConta.pTem_Filho  := Query.FieldByName('Tem_Filhos').AsString;
    end
    else
    begin
      PlanoConta.pId         := 0;
      PlanoConta.pCodigo     := '0';
      PlanoConta.pPai        := '0';
      PlanoConta.pNivel_1    := 0;
      PlanoConta.pNivel_2    := 0;
      PlanoConta.pNivel_3    := 0;
      PlanoConta.pDescricao  := 'RAIZ';
      PlanoConta.pTipoConta := 'T';
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := PlanoConta;
end;

function CriarCodigoPlanoContas(pPai: string): string;
var
  Query: TFDQuery;
  vCodigo: string;
begin
  vCodigo := EmptyStr;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DmPlanoContas.fdtrnsPlanoContas;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                            ');
    Query.SQL.Add('    tb_plano_conta.plc_codigo                     ');
    Query.SQL.Add('from tb_plano_conta                               ');
    Query.SQL.Add('where                                             ');
    Query.SQL.Add('      (tb_plano_conta.plc_codigo = :plc_codigo)   ');
    Query.ParamByName('plc_codigo').AsString := pPai;
    Query.Open();
    if (Query.FieldByName('plc_codigo').AsString <> '0') then
      vCodigo := Query.FieldByName('plc_codigo').AsString;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                            ');
    Query.SQL.Add('    count(coalesce(tb_plano_conta.plc_id,0)) + 1 as Codigo    ');
    Query.SQL.Add('from tb_plano_conta                               ');
    Query.SQL.Add('where                                             ');
    Query.SQL.Add('      (tb_plano_conta.plc_pai = :plc_codigo)         ');
    Query.ParamByName('plc_codigo').AsString := pPai;
    Query.Open();
    if (vCodigo <> EmptyStr) then
      vCodigo := vCodigo + '.';

    if Length(vCodigo) >= 9 then
      vCodigo := vCodigo + FormatCurr('0000', Query.FieldByName('Codigo').AsInteger)
    else
      vCodigo := vCodigo + FormatCurr('00', Query.FieldByName('Codigo').AsInteger);

    Result := vCodigo;
  finally
    FreeAndNil(Query);
  end;
end;

//Saldo Plano Contas
procedure AbrirQuerySaldoPlanoContas(pDataInicio, pDataFim: TDate);
begin
  DmPlanoContas.fdqrySALDO_PLANO_CONTAS.Close;
  DmPlanoContas.fdqrySALDO_PLANO_CONTAS.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DmPlanoContas.fdqrySALDO_PLANO_CONTAS.ParamByName('dt_inicial').AsDate := pDataInicio;
  DmPlanoContas.fdqrySALDO_PLANO_CONTAS.ParamByName('dt_final').AsDate   := pDataFim;
  DmPlanoContas.fdqrySALDO_PLANO_CONTAS.Open;
end;

procedure FecharQuerySaldoPlanoContas();
begin
  DmPlanoContas.fdqrySALDO_PLANO_CONTAS.Close;
end;


procedure ImprimirSaldoPlanoContas(pDataInicial, pDataFinal: TDate);
begin
  DmPlanoContas.frxSALDO_PLANO_CONTAS.variables['vDescFiltros'] := QuotedStr('Período: ' + DateToStr(pDataInicial) + ' até ' + DateToStr(pDataFinal));

  DmPlanoContas.frxSALDO_PLANO_CONTAS.variables['vNomeEmpresa'] := TGlobal.GetInstance.EmpFantasia   + sLineBreak +
                                                                TGlobal.GetInstance.EmpEndereco + ', ' +
                                                                TGlobal.GetInstance.EmpNumero   + sLineBreak +
                                                                TGlobal.GetInstance.CidNome     + ' - ' +
                                                                TGlobal.GetInstance.EstSigla    + ' - ' +
                                                                TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) + sLineBreak +
                                                                TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone);
  DmPlanoContas.frxSALDO_PLANO_CONTAS.ShowReport();
end;


// Relatorio
procedure AbrirQueryRelatorio(pCaixa, pPlano: Integer; pTipo, pValores, pStatus, pTipoData: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DmPlanoContas.fdqryRel_Plano_Contas.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DmPlanoContas.fdqryRel_Plano_Contas);
  DmPlanoContas.fdqryRel_Plano_Contas.SQL.Clear;
  DmPlanoContas.fdqryRel_Plano_Contas.SQL.Add(SqlPadrao);
  DmPlanoContas.fdqryRel_Plano_Contas.SQL.Add(' where(tb_plano_conta.plc_empresa = :plc_empresa)         ');
  if (pValores = 'S') then
    DmPlanoContas.fdqryRel_Plano_Contas.SQL.Add(' and  ((select valor from sp_plano_contas_valor(:plc_empresa, :pstatus, :ptipo_data, :pData_Inicial, :pData_Final, tb_plano_conta.plc_codigo, :pCaixa)) > 0) ');

  if (pPlano > 0) then
    DmPlanoContas.fdqryRel_Plano_Contas.SQL.Add('  and (tb_plano_conta.plc_id = ' + IntToStr(pPlano) + ')  ');

  if (pTipo <> EmptyStr) then
    DmPlanoContas.fdqryRel_Plano_Contas.SQL.Add('  and (tb_plano_conta.plc_tipo_conta = ' + QuotedStr(pTipo) + ')  ');

  DmPlanoContas.fdqryRel_Plano_Contas.SQL.Add('  order by tb_plano_conta.plc_codigo');

//  DmPlanoContas.fdqryRel_Plano_Contas.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlplanocontas.txt');

  DmPlanoContas.fdqryRel_Plano_Contas.ParamByName('plc_empresa').AsInteger     := TGlobal.GetInstance.EmpId;
  DmPlanoContas.fdqryRel_Plano_Contas.ParamByName('pstatus').AsString      := pStatus;
  DmPlanoContas.fdqryRel_Plano_Contas.ParamByName('pcaixa').AsInteger      := pCaixa;
  DmPlanoContas.fdqryRel_Plano_Contas.ParamByName('ptipo_data').AsString   := pTipoData;
  DmPlanoContas.fdqryRel_Plano_Contas.ParamByName('pdata_inicial').AsDate  := pDataInicial;
  DmPlanoContas.fdqryRel_Plano_Contas.ParamByName('pdata_final').AsDate    := pDataFinal;
  DmPlanoContas.fdqryRel_Plano_Contas.Open();
end;

procedure FecharQueryRelatorio();
begin
  DmPlanoContas.fdqryRel_Plano_Contas.Close;
end;

procedure AbrirQueryRelatorioMovCaixa(pPlanoContas, pCaixa: Integer; pStatus, pTipoData: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DmPlanoContas.fdqryRel_Plano_Contas_Mov.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DmPlanoContas.fdqryRel_Plano_Contas_Mov);
  DmPlanoContas.fdqryRel_Plano_Contas_Mov.SQL.Clear;
  DmPlanoContas.fdqryRel_Plano_Contas_Mov.SQL.Add(SqlPadrao);
  DmPlanoContas.fdqryRel_Plano_Contas_Mov.SQL.Add(' where (tb_movimento_caixa.mov_empresa = :mov_empresa)         ');
  DmPlanoContas.fdqryRel_Plano_Contas_Mov.SQL.Add('   and                                                         ');
  DmPlanoContas.fdqryRel_Plano_Contas_Mov.SQL.Add('      (tb_movimento_caixa.mov_plano_conta = :mov_plano_conta)  ');
  if (pStatus = 'A') then
    DmPlanoContas.fdqryRel_Plano_Contas_Mov.SQL.Add('  and  (tb_movimento_caixa.mov_status = ''A'')')
  else
  if (pStatus = 'R') then
    DmPlanoContas.fdqryRel_Plano_Contas_Mov.SQL.Add('  and  (tb_movimento_caixa.mov_status = ''P'')')
  else
    DmPlanoContas.fdqryRel_Plano_Contas_Mov.SQL.Add('  and  (tb_movimento_caixa.mov_status <> ''C'')');

  if (pCaixa > 0) then
    DmPlanoContas.fdqryRel_Plano_Contas_Mov.SQL.Add('  and (tb_movimento_caixa.mov_caixa = :mov_caixa)  ');

  DmPlanoContas.fdqryRel_Plano_Contas_Mov.SQL.Add('   and                                                         ');
  if (pTipoData = 'R') then
    DmPlanoContas.fdqryRel_Plano_Contas_Mov.SQL.Add('      (tb_movimento_caixa.mov_dt_compensado between :pdata_inicial and :pdata_final) ')
  else
  if (pTipoData = 'E') then
    DmPlanoContas.fdqryRel_Plano_Contas_Mov.SQL.Add('      (tb_movimento_caixa.mov_dt_emissao between :pdata_inicial and :pdata_final) ')
  else
  if (pTipoData = 'V') then
    DmPlanoContas.fdqryRel_Plano_Contas_Mov.SQL.Add('      (tb_movimento_caixa.mov_dt_agendado between :pdata_inicial and :pdata_final) ');

  DmPlanoContas.fdqryRel_Plano_Contas_Mov.SQL.Add(' order by tb_movimento_caixa.mov_dt_compensado');
  DmPlanoContas.fdqryRel_Plano_Contas_Mov.ParamByName('mov_empresa').AsInteger     := TGlobal.GetInstance.EmpId;
  DmPlanoContas.fdqryRel_Plano_Contas_Mov.ParamByName('mov_plano_conta').AsInteger := pPlanoContas;
  DmPlanoContas.fdqryRel_Plano_Contas_Mov.ParamByName('pdata_inicial').AsDate      := pDataInicial;
  DmPlanoContas.fdqryRel_Plano_Contas_Mov.ParamByName('pdata_final').AsDate        := pDataFinal;
  if (pCaixa > 0) then
    DmPlanoContas.fdqryRel_Plano_Contas_Mov.ParamByName('mov_caixa').AsInteger     := pCaixa;
  DmPlanoContas.fdqryRel_Plano_Contas_Mov.Open();
end;

procedure FecharQueryRelatorioMovCaixa();
begin
  DmPlanoContas.fdqryRel_Plano_Contas_Mov.Close;
end;

procedure AbrirQueryRelatorioRec(pPlanoContas, pCaixa: Integer; pStatus, pTipoData:string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DmPlanoContas.fdqryRel_Plano_Contas_Rec.Close;
  DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Clear;
  if (pStatus = 'R') then
  begin
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add(' select                                                                         ');
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('     tb_recebimento_item.rit_recebimento,                                       ');
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('     coalesce(sum(tb_recebimento_item.rit_valor) ,0) as rit_valor,              ');
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('     tb_recebimento_item.rit_dt_acao,                                           ');
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('     tb_recebimento.rec_dt_emissao,                                             ');
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('     tb_recebimento.rec_documento,                                              ');
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('     tb_recebimento.rec_cliente,                                                ');
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('     tb_cliente.cli_rsocial_nome                                                ');
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add(' from tb_recebimento_item                                                                        ');
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('    left outer join tb_recebimento on (tb_recebimento_item.rit_recebimento = tb_recebimento.rec_id) and (tb_recebimento_item.rit_empresa = tb_recebimento.rec_empresa) ');
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('    left outer join tb_cliente on (tb_recebimento.rec_empresa = tb_cliente.cli_empresa) and (tb_recebimento.rec_cliente = tb_cliente.cli_id)                           ');
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add(' where (tb_recebimento_item.rit_empresa = :pempresa)         ');
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('   and                                                         ');
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('      (tb_recebimento.rec_plano_contas = :pplano_contas)  ');
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('   and                                                         ');
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('      (tb_recebimento_item.rit_acao = ''RC'')                   ');
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('   and  (tb_recebimento_item.rit_dt_acao between :pdata_inicial and :pdata_final) ')
  end
  else
  begin
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add(' select                                                              ');
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('     tb_recebimento.rec_id as rit_recebimento,                       ');
    if (pstatus = 'A') then
      DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('   (select coalesce(valor_aberto, 0) from sp_recebimento_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)) as rit_valor, ')
    else
      DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('     tb_recebimento.rec_valor as rit_valor,                          ');
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('     tb_recebimento.rec_dt_vencimento as rit_dt_acao,                ');
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('     tb_recebimento.rec_dt_emissao,                                  ');
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('     tb_recebimento.rec_documento,                                   ');
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('     tb_recebimento.rec_cliente,                                     ');
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('     tb_cliente.cli_rsocial_nome                                      ');
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add(' from tb_recebimento                                                                            ');
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('    left outer join tb_cliente on (tb_recebimento.rec_empresa = tb_cliente.cli_empresa) and (tb_recebimento.rec_cliente = tb_cliente.cli_id) ');
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add(' where                                                                          ');
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('       (tb_recebimento.rec_empresa = :pempresa)                                 ');
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('    and                                                                         ');
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('       (tb_recebimento.rec_plano_contas = :pplano_contas)                       ');
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('    and                                                                         ');
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('       (tb_recebimento.rec_status <> ''CN'')                                    ');
    if (pstatus = 'A') then
      DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('    and (tb_recebimento.rec_aberto = ''S'') ');

    if (pTipoData = 'E') then
      DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('    and (tb_recebimento.rec_dt_emissao between :pdata_inicial and :pdata_final)  ')
    else
    if (pTipoData = 'V') then
      DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('    and (tb_recebimento.rec_dt_vencimento between :pdata_inicial and :pdata_final)  ');

  end;

  if (pCaixa > 0) then
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('  and (tb_recebimento.rec_caixa = :rec_caixa)  ');

  if (pStatus = 'R') then
  begin
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add('  group by rit_recebimento, rit_dt_acao, rec_dt_emissao, rec_documento, rec_cliente, cli_rsocial_nome ');
  end;

  DmPlanoContas.fdqryRel_Plano_Contas_Rec.SQL.Add(' order by rit_dt_acao');

  DmPlanoContas.fdqryRel_Plano_Contas_Rec.ParamByName('pempresa').AsInteger     := TGlobal.GetInstance.EmpId;
  DmPlanoContas.fdqryRel_Plano_Contas_Rec.ParamByName('pplano_contas').AsInteger := pPlanoContas;
  DmPlanoContas.fdqryRel_Plano_Contas_Rec.ParamByName('pdata_inicial').AsDate      := pDataInicial;
  DmPlanoContas.fdqryRel_Plano_Contas_Rec.ParamByName('pdata_final').AsDate        := pDataFinal;
  if (pCaixa > 0) then
    DmPlanoContas.fdqryRel_Plano_Contas_Rec.ParamByName('rec_caixa').AsInteger     := pCaixa;
  DmPlanoContas.fdqryRel_Plano_Contas_Rec.Open();
end;

procedure FecharQueryRelatorioRec();
begin
  DmPlanoContas.fdqryRel_Plano_Contas_Rec.Close;
end;

procedure AbrirQueryRelatorioPag(pPlanoContas, pCaixa: Integer; pStatus, pTipoData:string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DmPlanoContas.fdqryRel_Plano_Contas_Pag.Close;
  DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Clear;
  if (pStatus = 'R') then
  begin
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add(' select                                                                         ');
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('     tb_pagamento_item.pit_pagamento,                                           ');
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('     coalesce(sum(tb_pagamento_item.pit_valor), 0) as pit_valor,                ');
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('     tb_pagamento_item.pit_dt_acao,                                             ');
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('     tb_pagamento.pag_dt_emissao,                                               ');
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('     tb_pagamento.pag_documento,                                                ');
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('     tb_pagamento.pag_fornecedor,                                               ');
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('     tb_fornecedor.for_rsocial_nome ');
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add(' from tb_pagamento_item                                                                               ');
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('    left outer join tb_pagamento on (tb_pagamento_item.pit_pagamento = tb_pagamento.pag_id) and (tb_pagamento_item.pit_empresa = tb_pagamento.pag_empresa) ');
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('    left outer join tb_fornecedor on (tb_pagamento.pag_empresa = tb_fornecedor.for_empresa) and (tb_pagamento.pag_fornecedor = tb_fornecedor.for_id)       ');
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add(' where (tb_pagamento_item.pit_empresa = :pempresa)         ');
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('   and                                                         ');
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('      (tb_pagamento.pag_plano_contas = :pplano_contas)  ');
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('   and                                                         ');
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('      (tb_pagamento_item.pit_acao = ''PG'')                   ');
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('   and                                                         ');
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('      (tb_pagamento_item.pit_dt_acao between :pdata_inicial and :pdata_final) ');
  end
  else
  begin
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add(' select                                                        ');
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('     tb_pagamento.pag_id as pit_pagamento,                     ');
    if (pstatus = 'A') then
      DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('   (select coalesce(valor_aberto, 0) from sp_pagamento_aberto(tb_pagamento.pag_empresa, tb_pagamento.pag_id, current_date)) as pit_valor, ')
    else
      DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('     tb_pagamento.pag_valor as pit_valor,                      ');
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('     tb_pagamento.pag_dt_vencimento as pit_dt_acao,            ');
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('     tb_pagamento.pag_dt_emissao,                              ');
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('     tb_pagamento.pag_documento,                               ');
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('     tb_pagamento.pag_fornecedor,                              ');
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('     tb_fornecedor.for_rsocial_nome                            ');
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add(' from tb_pagamento                                             ');
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('    left outer join tb_fornecedor on (tb_pagamento.pag_empresa = tb_fornecedor.for_empresa) and (tb_pagamento.pag_fornecedor = tb_fornecedor.for_id) ');
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add(' where                                                                         ');
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('       (tb_pagamento.pag_empresa = :pempresa)                                  ');
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('    and                                                                        ');
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('       (tb_pagamento.pag_plano_contas = :pplano_contas)                        ');
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('    and                                                                        ');
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('       (tb_pagamento.pag_status <> ''CN'')                                     ');
    if (pstatus = 'A') then
      DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('    and (tb_pagamento.pag_aberto = ''S'') ');

    if (pTipoData = 'E') then
      DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('    and (tb_pagamento.pag_dt_emissao between :pdata_inicial and :pdata_final)  ')
    else
    if (pTipoData = 'V') then
      DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('    and (tb_pagamento.pag_dt_vencimento between :pdata_inicial and :pdata_final)  ');
  end;

  if (pCaixa > 0) then
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('  and (tb_pagamento.pag_caixa = :pag_caixa)  ');

  if (pStatus = 'R') then
  begin
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add('  group by pit_pagamento, pit_dt_acao, pag_dt_emissao, pag_documento, pag_fornecedor, for_rsocial_nome ');
  end;

  DmPlanoContas.fdqryRel_Plano_Contas_Pag.SQL.Add(' order by pit_dt_acao');

  DmPlanoContas.fdqryRel_Plano_Contas_Pag.ParamByName('pempresa').AsInteger     := TGlobal.GetInstance.EmpId;
  DmPlanoContas.fdqryRel_Plano_Contas_Pag.ParamByName('pplano_contas').AsInteger := pPlanoContas;
  DmPlanoContas.fdqryRel_Plano_Contas_Pag.ParamByName('pdata_inicial').AsDate      := pDataInicial;
  DmPlanoContas.fdqryRel_Plano_Contas_Pag.ParamByName('pdata_final').AsDate        := pDataFinal;
  if (pCaixa > 0) then
    DmPlanoContas.fdqryRel_Plano_Contas_Pag.ParamByName('pag_caixa').AsInteger     := pCaixa;
  DmPlanoContas.fdqryRel_Plano_Contas_Pag.Open();
end;

procedure FecharQueryRelatorioPag();
begin
  DmPlanoContas.fdqryRel_Plano_Contas_Pag.Close;
end;

// Configuração
procedure AbrirConfPlanoContas;
begin
  DmPlanoContas.fdqryTB_PLANO_CONTA_CONF.Close;
  DmPlanoContas.fdqryTB_PLANO_CONTA_CONF.Open;
end;

procedure FecharConfPlanoContas;
begin
  DmPlanoContas.fdqryTB_PLANO_CONTA_CONF.Close;
end;

procedure IniciarConfPlanoConta();
begin
  DmPlanoContas.fdtrnsPlanoContas.StartTransaction;
  UClassPlanoContas.AbrirConfPlanoContas;
  if not(DmPlanoContas.fdqryTB_PLANO_CONTA_CONF.RecordCount > 0) then
    DmPlanoContas.fdqryTB_PLANO_CONTA_CONF.Insert
  else
    DmPlanoContas.fdqryTB_PLANO_CONTA_CONF.Edit;
end;

procedure FinalizarConfPlanoContas(pBotao: string);
begin
  if (pBotao = 'CON') then
  begin
    if (DmPlanoContas.fdqryTB_PLANO_CONTA_CONF.State in [dsEdit, dsInsert]) then
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONF.Post;
    if (DmPlanoContas.fdtrnsPlanoContas.active) then
      DmPlanoContas.fdtrnsPlanoContas.Commit;
  end
  else
  if (pBotao = 'CAN') then
  begin
    if (DmPlanoContas.fdqryTB_PLANO_CONTA_CONF.State in [dsEdit, dsInsert]) then
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONF.Cancel;
    if (DmPlanoContas.fdtrnsPlanoContas.active) then
      DmPlanoContas.fdtrnsPlanoContas.Rollback;
  end;
end;


end.
