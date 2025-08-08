unit UClassParteDiaria;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TParteDiaria = Class
  Protected
    FPptd_empresa: Integer;
    FPptd_id: Integer;
    FPptd_nr_controle: Integer;
    FPptd_emissao: TDate;
    FPptd_cliente: Integer;
    FPptd_obra: Integer;
    FPptd_veiculo: Integer;
    FPptd_transportador: Integer;
    FPptd_tipo: string;
    FPptd_existe_diesel: string;
    FPptd_observacao: string;
    FPptd_usuario_baixa: string;
    FPptd_data_baixa: TDate;
    FPptd_hora_baixa: TTime;
    FPptd_status: string;
    FPptd_hora_manha_ini: TTime;
    FPptd_hora_manha_fim: TTime;
    FPptd_hora_tarde_ini: TTime;
    FPptd_hora_tarde_fim:TTime;
    FPptd_hora_odometro_ini: Integer;
    FPptd_hora_odometro_fim: Integer;
    FPptd_hora_odometro_dif: Integer;
    FPptd_hora_qtde_hora: Integer;
    FPptd_hora_valor_hora: Integer;
    FPptd_hora_valor_total: Integer;
    FPptd_diaria_qtde: Integer;
    FPptd_diaria_km_ini: Integer;
    FPptd_diaria_km_fim: Integer;
    FPptd_diaria_km_dif: Integer;
    FPptd_diaria_valor: Integer;
    FPptd_diaria_valor_total: Integer;
    FPptd_frete_qtde: Integer;
    FPptd_frete_km_ini: Integer;
    FPptd_frete_km_fim: Integer;
    FPptd_frete_km_dif: Integer;
    FPptd_frete_valor: Integer;
    FPptd_frete_valor_total: Integer;
    FPptd_m3_qtde: Integer;
    FPptd_m3_qtde_m3: Integer;
    FPptd_m3_total_m3: Integer;
    FPptd_m3_valor: Integer;
    FPptd_m3_valor_total: Integer;

  Published
    property ptd_empresa: Integer read FPptd_empresa write FPptd_empresa;
    property ptd_id: Integer read FPptd_id write FPptd_id;
    property ptd_nr_controle: Integer read FPptd_nr_controle write FPptd_nr_controle;
    property ptd_emissao: TDate read FPptd_emissao write FPptd_emissao;
    property ptd_cliente: Integer read FPptd_cliente write FPptd_cliente;
    property ptd_obra: Integer read FPptd_obra write FPptd_obra;
    property ptd_veiculo: Integer read FPptd_veiculo write FPptd_veiculo;
    property ptd_transportador: Integer read FPptd_transportador write FPptd_transportador;
    property ptd_tipo: string read FPptd_tipo write FPptd_tipo;
    property ptd_existe_diesel: string read FPptd_existe_diesel write FPptd_existe_diesel;
    property ptd_observacao: string read FPptd_observacao write FPptd_observacao;
    property ptd_usuario_baixa: string read FPptd_usuario_baixa write FPptd_usuario_baixa;
    property ptd_data_baixa: TDate read FPptd_data_baixa write FPptd_data_baixa;
    property ptd_hora_baixa: TTime read FPptd_hora_baixa write FPptd_hora_baixa;
    property ptd_status: string read FPptd_status write FPptd_status;
    property ptd_hora_manha_ini: TTime read FPptd_hora_manha_ini write FPptd_hora_manha_ini;
    property ptd_hora_manha_fim: TTime read FPptd_hora_manha_fim write FPptd_hora_manha_fim;
    property ptd_hora_tarde_ini: TTime read FPptd_hora_tarde_ini write FPptd_hora_tarde_ini;
    property ptd_hora_tarde_fim: TTime read FPptd_hora_tarde_fim write FPptd_hora_tarde_fim;
    property ptd_hora_odometro_ini: Integer read FPptd_hora_odometro_ini write FPptd_hora_odometro_ini;
    property ptd_hora_odometro_fim: Integer read FPptd_hora_odometro_fim write FPptd_hora_odometro_fim;
    property ptd_hora_odometro_dif: Integer read FPptd_hora_odometro_dif write FPptd_hora_odometro_dif;
    property ptd_hora_qtde_hora: Integer read FPptd_hora_qtde_hora write FPptd_hora_qtde_hora;
    property ptd_hora_valor_hora: Integer read FPptd_hora_valor_hora write FPptd_hora_valor_hora;
    property ptd_hora_valor_total: Integer read FPptd_hora_valor_total write FPptd_hora_valor_total;
    property ptd_diaria_qtde: Integer read FPptd_diaria_qtde write FPptd_diaria_qtde;
    property ptd_diaria_km_ini: Integer read FPptd_diaria_km_ini write FPptd_diaria_km_ini;
    property ptd_diaria_km_fim: Integer read FPptd_diaria_km_fim write FPptd_diaria_km_fim;
    property ptd_diaria_km_dif: Integer read FPptd_diaria_km_dif write FPptd_diaria_km_dif;
    property ptd_diaria_valor: Integer read FPptd_diaria_valor write FPptd_diaria_valor;
    property ptd_diaria_valor_total: Integer read FPptd_diaria_valor_total write FPptd_diaria_valor_total;
    property ptd_frete_qtde: Integer read FPptd_frete_qtde write FPptd_frete_qtde;
    property ptd_frete_km_ini: Integer read FPptd_frete_km_ini write FPptd_frete_km_ini;
    property ptd_frete_km_fim: Integer read FPptd_frete_km_fim write FPptd_frete_km_fim;
    property ptd_frete_km_dif: Integer read FPptd_frete_km_dif write FPptd_frete_km_dif;
    property ptd_frete_valor: Integer read FPptd_frete_valor write FPptd_frete_valor;
    property ptd_frete_valor_total: Integer read FPptd_frete_valor_total write FPptd_frete_valor_total;
    property ptd_m3_qtde: Integer read FPptd_m3_qtde write FPptd_m3_qtde;
    property ptd_m3_qtde_m3: Integer read FPptd_m3_qtde_m3 write FPptd_m3_qtde_m3;
    property ptd_m3_total_m3: Integer read FPptd_m3_total_m3 write FPptd_m3_total_m3;
    property ptd_m3_valor: Integer read FPptd_m3_valor write FPptd_m3_valor;
    property ptd_m3_valor_total: Integer read FPptd_m3_valor_total write FPptd_m3_valor_total;

  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosMarca(pParteDiaria: Integer): TParteDiaria;

  procedure ExportarMarcaEmpresasHeranca();
  procedure ExcluirMarcaEmpresaHeranca();
  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa, UClassExportarCadastro,
  UDMParteDiaria, UClassTransportador,
  UManParteDiaria;

procedure AbrirQueryLista;
begin
  DMParteDiaria.fdqryLISTA_ParteDiaria.Close;
  DMParteDiaria.fdqryLISTA_ParteDiaria.ParamByName('ptd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMParteDiaria.fdqryLISTA_ParteDiaria.Open();
end;

procedure FecharQueryLista;
begin
  DMParteDiaria.fdqryLISTA_ParteDiaria.Close;
  if (DMParteDiaria.fdqryLISTA_ParteDiaria.Active) then
    DMParteDiaria.fdtrnsParteDiaria.Commit;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vPtdID, vPtdNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vPtdID := DMParteDiaria.fdqryTB_ParteDiariaPTD_ID.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMParteDiaria.fdqryTB_ParteDiaria.State in [dsEdit, dsInsert]) then
          DMParteDiaria.fdqryTB_ParteDiaria.Post;

      // Exportar grupo para empresas que herdam dessa
      if (Acao = 'I') or (Acao = 'A') then
        UClassParteDiaria.ExportarMarcaEmpresasHeranca();
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      UClassParteDiaria.ExcluirMarcaEmpresaHeranca();
      DMParteDiaria.fdqryTB_ParteDiaria.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMParteDiaria.fdqryTB_ParteDiaria;
      UClassAuditoria.AuditarQuery('TB_PARTE_DIARIA', 'PARTE DIARIA', vPtdID, vPtdNome, Acao, getNow, QryAnterior, QryNovo, DMParteDiaria.fdtrnsParteDiaria, TGlobal.GetInstance.UsuId);
    end;
    if (DMParteDiaria.fdtrnsParteDiaria.Active) then
      DMParteDiaria.fdtrnsParteDiaria.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMParteDiaria.fdqryTB_ParteDiaria.State in [dsEdit]) then
      DMParteDiaria.fdqryTB_ParteDiaria.Cancel;
    if (DMParteDiaria.fdtrnsParteDiaria.Active) then
      DMParteDiaria.fdtrnsParteDiaria.Rollback;
  end;
  //UClassParteDiaria.FecharQueryPesquisa;
  UClassTransportador.FecharQueryPesquisa;
  //DMParteDiaria.fdqryTB_ParteDiaria.Refresh;
  DMParteDiaria.fdqryTB_ParteDiaria.Close;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMParteDiaria.fdqryLISTA_ParteDiaria.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMParteDiaria.fdqryLISTA_ParteDiaria);
  DMParteDiaria.fdqryLISTA_ParteDiaria.SQL.Clear;
  DMParteDiaria.fdqryLISTA_ParteDiaria.SQL.Add(SqlPadrao);
  DMParteDiaria.fdqryLISTA_ParteDiaria.SQL.Add(' where ( tb_parte_diaria.ptd_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMParteDiaria.fdqryLISTA_ParteDiaria.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMParteDiaria.fdqryLISTA_ParteDiaria.SQL.Add(' order by tb_parte_diaria.ptd_id desc');
  DMParteDiaria.fdqryLISTA_ParteDiaria.Open();
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMParteDiaria.fdtrnsParteDiaria.StartTransaction;
  DMParteDiaria.fdqryTB_ParteDiaria.Close;
  //UClassParteDiaria.AbrirQueryPesquisa();
  UClassTransportador.AbrirQueryPesquisa();
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMParteDiaria.fdqryTB_ParteDiaria.Insert;

    // 3 - Buscar o ultimo sequencial
    DMParteDiaria.fdqryTB_ParteDiariaPtd_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMParteDiaria.fdqryTB_ParteDiariaPtd_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_PARTE_DIARIA');

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMParteDiaria.fdtrnsParteDiaria;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMParteDiaria.fdqryTB_ParteDiaria.SQL.Text;
    QryAnterior.ParamByName('ptd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('ptd_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMParteDiaria.fdqryTB_ParteDiaria.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMParteDiaria.fdqryTB_ParteDiaria.Close;
  DMParteDiaria.fdqryTB_ParteDiaria.ParamByName('ptd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMParteDiaria.fdqryTB_ParteDiaria.ParamByName('ptd_id').AsInteger := pAbertura.pInteger01;
  DMParteDiaria.fdqryTB_ParteDiaria.Open;
end;

function RetornaDadosMarca(pParteDiaria: Integer): TParteDiaria;
var
  Query: TFDQuery;
  vParteDiaria: TParteDiaria;
begin
  vParteDiaria := TParteDiaria.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMParteDiaria.fdtrnsParteDiaria;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                             ');
    Query.SQL.Add('    tb_parte_diaria.ptd_id,                         ');
    Query.SQL.Add('from tb_parte_diaria                                ');
    Query.SQL.Add('where                                               ');
    Query.SQL.Add('      (tb_parte_diaria.ptd_empresa  = :ptd_empresa) ');
    Query.SQL.Add('   and (tb_parte_diaria.ptd_id = :ptd_id)           ');
    Query.ParamByName('ptd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ptd_id').AsInteger      := pParteDiaria;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vParteDiaria.FPPtd_Id := Query.FieldByName('ptd_id').AsInteger;
    end
    else
      vParteDiaria.FPPtd_Id := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vParteDiaria;
end;

procedure ExportarMarcaEmpresasHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMParteDiaria.fdtrnsParteDiaria;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update or insert into TB_PARTE_DIARIA (PTD_EMPRESA, PTD_ID) ');
    Query.SQL.Add('  values (:PTD_EMPRESA, :PTD_ID)                             ');
    Query.SQL.Add('  matching (PTD_EMPRESA, PTD_ID)                             ');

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
        UClassExportarCadastro.ExportarCadastro(Query, DMParteDiaria.fdqryTB_ParteDiaria, 'PTD_EMPRESA', DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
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
    Query.Transaction := DMParteDiaria.fdtrnsParteDiaria;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_PARTE_DIARIA        ');
    Query.SQL.Add(' where (PTD_EMPRESA = :empresa) and ');
    Query.SQL.Add('       (PTD_ID = :codigo)           ');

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
        UClassExportarCadastro.ExcluirCadastro(Query, DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger, DMParteDiaria.fdqryTB_ParteDiariaPTD_ID.AsInteger);
        DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
    UClassEmpresa.FecharQueryEmpresaHeranca();
  finally
    FreeAndNil(Query);
  end;
end;



end.
