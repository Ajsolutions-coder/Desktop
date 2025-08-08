unit UClassCascalhoMovimento;

interface

uses UClassGlobal, UDMCascalho, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TCascalhoMovimento = Class
  Protected
    FPCasmov_empresa: Integer;
    FPCasmov_id: Integer;
    FPCasmov_numero_controle: Integer;
    FPCasmov_emissao: TDate;
    FPCasmov_hora_entrega: TTime;
    FPCasmov_cliente: Integer;
    FPCasmov_obra: Integer;
    FPCasmov_observacao: string;
    FPCasmov_veiculo: Integer;
    FPCasmov_transportador: Integer;
    FPCasmov_duplicata: string;
    FPCasmov_origem: Integer;
    FPCasmov_destino: Integer;
    FPCasmov_status: string;
    FPCasmov_usuario_baixa: string;
    FPCasmov_data_baixa: TDate;

  Published
    property Casmov_empresa : Integer read FPCasmov_empresa write FPCasmov_empresa;
    property Casmov_id : Integer read FPCasmov_id write FPCasmov_id;
    property Casmov_numero_controle : Integer read FPCasmov_numero_controle write FPCasmov_numero_controle;
    property Casmov_emissao : TDate read FPCasmov_emissao write FPCasmov_emissao;
    property Casmov_hora_entrega : TTime read FPCasmov_hora_entrega write FPCasmov_hora_entrega;
    property Casmov_cliente : Integer read FPCasmov_cliente write FPCasmov_cliente;
    property Casmov_obra : Integer read FPCasmov_obra write FPCasmov_obra;
    property Casmov_observacao : string read FPCasmov_observacao write FPCasmov_observacao;
    property Casmov_veiculo : Integer read FPCasmov_veiculo write FPCasmov_veiculo;
    property Casmov_transportador : Integer read FPCasmov_transportador write FPCasmov_transportador;
    property Casmov_duplicata : string read FPCasmov_duplicata write FPCasmov_duplicata;
    property Casmov_origem : Integer read FPCasmov_origem write FPCasmov_origem;
    property Casmov_destino : Integer read FPCasmov_destino write FPCasmov_destino;
    property Casmov_status : string read FPCasmov_status write FPCasmov_status;
    property Casmov_usuario_baixa : string read FPCasmov_usuario_baixa write FPCasmov_usuario_baixa;
    property Casmov_data_baixa : TDate read FPCasmov_data_baixa write FPCasmov_data_baixa;

  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosMarca(pCascalhoMovimento: Integer): TCascalhoMovimento;

  procedure ExportarMarcaEmpresasHeranca();
  procedure ExcluirMarcaEmpresaHeranca();

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa, UClassExportarCadastro,
  UDMCascalhoMovimento, UClassCascalho, UClassTransportador,
  UManCascalhoMovimento;

procedure AbrirQueryLista;
begin
  DMCascalhoMovimento.fdqryLISTA_CASCALHOMovimento.Close;
  DMCascalhoMovimento.fdqryLISTA_CASCALHOMovimento.ParamByName('casmov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCascalhoMovimento.fdqryLISTA_CASCALHOMovimento.Open();
end;

procedure FecharQueryLista;
begin
  DMCascalhoMovimento.fdqryLISTA_CASCALHOMovimento.Close;
  if (DMCascalhoMovimento.fdqryLISTA_CASCALHOMovimento.Active) then
    DMCascalhoMovimento.fdtrnsCascalhoMovimento.Commit;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vCasID, vCasNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vCasID := DMCascalhoMovimento.fdqryTB_CASCALHOMovimentoCASMOV_ID.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMCascalhoMovimento.fdqryTB_CASCALHOMovimento.State in [dsEdit, dsInsert]) then
          DMCascalhoMovimento.fdqryTB_CASCALHOMovimento.Post;

      // Exportar grupo para empresas que herdam dessa
      if (Acao = 'I') or (Acao = 'A') then
        UClassCascalhoMovimento.ExportarMarcaEmpresasHeranca();
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      UClassCascalhoMovimento.ExcluirMarcaEmpresaHeranca();
      DMCascalhoMovimento.fdqryTB_CASCALHOMovimento.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMCascalhoMovimento.fdqryTB_CASCALHOMovimento;
      UClassAuditoria.AuditarQuery('TB_CASCALHO_MOVIMENTO', 'CASCALHO MOVIMENTO', vCasID, vCasNome, Acao, getNow, QryAnterior, QryNovo, DMCascalhoMovimento.fdtrnsCascalhoMovimento, TGlobal.GetInstance.UsuId);
    end;
    if (DMCascalhoMovimento.fdtrnsCascalhoMovimento.Active) then
      DMCascalhoMovimento.fdtrnsCascalhoMovimento.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMCascalhoMovimento.fdqryTB_CASCALHOMovimento.State in [dsEdit]) then
      DMCascalhoMovimento.fdqryTB_CASCALHOMovimento.Cancel;
    if (DMCascalhoMovimento.fdtrnsCascalhoMovimento.Active) then
      DMCascalhoMovimento.fdtrnsCascalhoMovimento.Rollback;
  end;
  UClassCascalho.FecharQueryPesquisa;
  UClassTransportador.FecharQueryPesquisa;
  //DMCascalhoMovimento.fdqryTB_CASCALHOMovimento.Refresh;
  DMCascalhoMovimento.fdqryTB_CASCALHOMovimento.Close;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMCascalhoMovimento.fdqryLISTA_CASCALHOMovimento.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMCascalhoMovimento.fdqryLISTA_CASCALHOMovimento);
  DMCascalhoMovimento.fdqryLISTA_CASCALHOMovimento.SQL.Clear;
  DMCascalhoMovimento.fdqryLISTA_CASCALHOMovimento.SQL.Add(SqlPadrao);
  DMCascalhoMovimento.fdqryLISTA_CASCALHOMovimento.SQL.Add(' where ( tb_cascalho_Movimento.casmov_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMCascalhoMovimento.fdqryLISTA_CASCALHOMovimento.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMCascalhoMovimento.fdqryLISTA_CASCALHOMovimento.SQL.Add(' order by tb_cascalho_Movimento.casmov_id desc');
  DMCascalhoMovimento.fdqryLISTA_CASCALHOMovimento.Open();
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMCascalhoMovimento.fdtrnsCascalhoMovimento.StartTransaction;
  DMCascalhoMovimento.fdqryTB_CASCALHOMovimento.Close;
  UClassCascalho.AbrirQueryPesquisa();
  UClassTransportador.AbrirQueryPesquisa();
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMCascalhoMovimento.fdqryTB_CASCALHOMovimento.Insert;

    // 3 - Buscar o ultimo sequencial
    DMCascalhoMovimento.fdqryTB_CASCALHOMovimentoCasmov_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMCascalhoMovimento.fdqryTB_CASCALHOMovimentoCasmov_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_CASCALHO_MOVIMENTO');

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMCascalhoMovimento.fdtrnsCascalhoMovimento;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMCascalhoMovimento.fdqryTB_CASCALHOMovimento.SQL.Text;
    QryAnterior.ParamByName('casmov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('casmov_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMCascalhoMovimento.fdqryTB_CASCALHOMovimento.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMCascalhoMovimento.fdqryTB_CASCALHOMovimento.Close;
  DMCascalhoMovimento.fdqryTB_CASCALHOMovimento.ParamByName('casmov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCascalhoMovimento.fdqryTB_CASCALHOMovimento.ParamByName('casmov_id').AsInteger := pAbertura.pInteger01;
  DMCascalhoMovimento.fdqryTB_CASCALHOMovimento.Open;
end;

function RetornaDadosMarca(pCascalhoMovimento: Integer): TCascalhoMovimento;
var
  Query: TFDQuery;
  vCascalhoMovimento: TCascalhoMovimento;
begin
  vCascalhoMovimento := TCascalhoMovimento.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCascalhoMovimento.fdtrnsCascalhoMovimento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('    tb_cascalho_Movimento.casmov_id,                      ');
    Query.SQL.Add('from tb_cascalho_movimento                                ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('      (tb_cascalho_movimento.casmov_empresa  = :casmov_empresa)           ');
    Query.SQL.Add('   and (tb_cascalho_movimento.casmov_id = :casmov_id)   ');
    Query.ParamByName('casmov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('casmov_id').AsInteger      := pCascalhoMovimento;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vCascalhoMovimento.FPCasmov_Id := Query.FieldByName('casmov_id').AsInteger;
    end
    else
      vCascalhoMovimento.FPCasmov_Id := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vCascalhoMovimento;
end;

procedure ExportarMarcaEmpresasHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCascalhoMovimento.fdtrnsCascalhoMovimento;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update or insert into TB_CASCALHO_MOVIMENTO (CASMOV_EMPRESA, CASMOV_ID) ');
    Query.SQL.Add('  values (:CASMOV_EMPRESA, :CASMOV_ID)                          ');
    Query.SQL.Add('  matching (CASMOV_EMPRESA, CASMOV_ID)                                           ');

    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_PRODUTO.AsString = 'S') then
        UClassExportarCadastro.ExportarCadastro(Query, DMCascalhoMovimento.fdqryTB_CASCALHOMovimento, 'CASMOV_EMPRESA', DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirMarcaEmpresaHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCascalhoMovimento.fdtrnsCascalhoMovimento;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_CASCALHO_MOVIMENTO         ');
    Query.SQL.Add(' where (CASMOV_EMPRESA = :empresa) and   ');
    Query.SQL.Add('       (CASMOV_ID = :codigo)             ');

    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_PRODUTO.AsString = 'S') then
        UClassExportarCadastro.ExcluirCadastro(Query, DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger, DMCascalhoMovimento.fdqryTB_CASCALHOMovimentoCASMOV_ID.AsInteger);
        DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
    UClassEmpresa.FecharQueryEmpresaHeranca();
  finally
    FreeAndNil(Query);
  end;
end;



end.
