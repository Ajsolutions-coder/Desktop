unit UClassVeiculo;

interface

uses UClassGlobal, UDMVeiculo, DB, FireDAC.Comp.Client, UDMBase, SysUtils, UClassCidade;

Type
  TVeiculo = Class
  Protected
    FVeiId          : Integer;
    FVeiDescricao   : string;
    FVeiMarca          : string;
    FVeiModelo         : string;
    FVeiAnoFab         : Integer;
    FVeiAnoModelo      : Integer;
    FVeiChassi         : string;
    FVeiCor            : string;
    FVeiPlaca          : string;
    FVeiPlacaUf        : string;
    FVeiRenavam        : string;
    FVeiPesoBruto      : Currency;
    FVeiPesoCarga      : Currency;
    FVeiMetragemCubica : Currency;
    FVeiTipo           : string;
    FVeiStatus         : string;
    FVeiObservacao     : string;
    FVeiKmLitro        : Currency;
    FVeiTara           : Integer;
    FVeiTipoVeiculo    : Integer;
    FVeiTipoCarroceria : Integer;
    FVeiRNTRC          : string;

  Published
    property VeiId             : Integer  read FVeiId             write FVeiId;
    property VeiDescricao      : string   read FVeiDescricao      write FVeiDescricao;
    property VeiMarca          : string   read FVeiMarca          write FVeiMarca         ;
    property VeiModelo         : string   read FVeiModelo         write FVeiModelo        ;
    property VeiAnoFab         : Integer  read FVeiAnoFab         write FVeiAnoFab        ;
    property VeiAnoModelo      : Integer  read FVeiAnoModelo      write FVeiAnoModelo     ;
    property VeiChassi         : string   read FVeiChassi         write FVeiChassi        ;
    property VeiCor            : string   read FVeiCor            write FVeiCor           ;
    property VeiPlaca          : string   read FVeiPlaca          write FVeiPlaca         ;
    property VeiPlacaUf        : string   read FVeiPlacaUf        write FVeiPlacaUf       ;
    property VeiRenavam        : string   read FVeiRenavam        write FVeiRenavam       ;
    property VeiPesoBruto      : Currency read FVeiPesoBruto      write FVeiPesoBruto     ;
    property VeiPesoCarga      : Currency read FVeiPesoCarga      write FVeiPesoCarga     ;
    property VeiKmLitro        : Currency read FVeiKmLitro      write FVeiKmLitro     ;
    property VeiMetragemCubica : Currency read FVeiMetragemCubica write FVeiMetragemCubica;
    property VeiTipo           : string   read FVeiTipo           write FVeiTipo          ;
    property VeiStatus         : string   read FVeiStatus         write FVeiStatus        ;
    property VeiObservacao     : string   read FVeiObservacao     write FVeiObservacao    ;
    property VeiTara           : Integer  read FVeiTara           write FVeiTara          ;
    property VeiTipoVeiculo    : Integer  read FVeiTipoVeiculo    write FVeiTipoVeiculo   ;
    property VeiTipoCarroceria : integer  read FVeiTipoCarroceria write FVeiTipoCarroceria;
    property VeiRNTRC          : string  read FVeiRNTRC          write FVeiRNTRC         ;
  End;
  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  function RetornarQueryPesquisa(): TFDQuery;
  procedure FecharQueryPesquisa();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornarDadosVeiculo(pVeiculo: Integer): TVeiculo;

  // manutenções de veiculos
  procedure AbrirQueryListaManutencao(pVeiculo: Integer);
  procedure FecharQueryListaManutencao;
  procedure AbrirQueryManutencao(pAbertura: TParametro);
  procedure IniciarCadastroManutencao(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastroManutencao(Botao, Acao: string);
  function SequenciaManutencaoVeiculo(pVeiculo: Integer): Integer;

  // Cargas
  procedure AbrirQueryListaCarga(pVeiculo: Integer);
  procedure FecharQueryListaCarga;

  // Relatorios
  procedure AbrirQueryRelFrotaVeiculosSintetico(pVeiculo: string; pDatainicial, pDataFinal: TDate);
  procedure FecharQueryRelFrotaVeiculosSintetico();

  var
    QryAnterior, QryNovo, QryManAnterior, QryManNovo: TFDQuery;

implementation

uses UClassAuditoria;

procedure AbrirQueryLista;
begin
  DMVeiculo.fdqryLISTA_VEICULO.Close;
  DMVeiculo.fdqryLISTA_VEICULO.ParamByName('vei_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMVeiculo.fdqryLISTA_VEICULO.Open();
end;

procedure FecharQueryLista;
begin
  DMVeiculo.fdqryLISTA_VEICULO.Close;
  if (DMVeiculo.fdtrnsVeiculo.Active) then
    DMVeiculo.fdtrnsVeiculo.Commit;
end;

function RetornarQueryPesquisa(): TFDQuery;
begin
  DMVeiculo.fdqryPESQUISA_VEICULO.ParamByName('vei_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result :=  DMVeiculo.fdqryPESQUISA_VEICULO;
end;

procedure FecharQueryPesquisa;
begin
  DMVeiculo.fdqryPESQUISA_VEICULO.Close;
  if (DMVeiculo.fdtrnsVeiculo.Active) then
    DMVeiculo.fdtrnsVeiculo.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMVeiculo.fdqryLISTA_VEICULO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMVeiculo.fdqryLISTA_VEICULO);
  DMVeiculo.fdqryLISTA_VEICULO.SQL.Clear;
  DMVeiculo.fdqryLISTA_VEICULO.SQL.Add(SqlPadrao);
  DMVeiculo.fdqryLISTA_VEICULO.SQL.Add(' where (tb_veiculo.vei_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMVeiculo.fdqryLISTA_VEICULO.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMVeiculo.fdqryLISTA_VEICULO.SQL.Add(' order by tb_veiculo.vei_descricao');
  DMVeiculo.fdqryLISTA_VEICULO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMVeiculo.fdqryTB_VEICULO.Close;
  DMVeiculo.fdqryTB_VEICULO.ParamByName('vei_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMVeiculo.fdqryTB_VEICULO.ParamByName('vei_id').AsInteger := pAbertura.pInteger01;
  DMVeiculo.fdqryTB_VEICULO.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vVeiculoID, vVeiculoNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  vVeiculoID   := DMVeiculo.fdqryTB_VEICULOVEI_ID.AsString;
  vVeiculoNome := DMVeiculo.fdqryTB_VEICULOVEI_DESCRICAO.AsString;
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMVeiculo.fdqryTB_VEICULO.State in [dsEdit, dsInsert]) then
        DMVeiculo.fdqryTB_VEICULO.Post;
      if (DMVeiculo.fdtrnsVeiculo.Active) then
        DMVeiculo.fdtrnsVeiculo.Commit;
    end
    else
    if (Acao = 'E') then
    begin
      DMVeiculo.fdqryTB_VEICULO.Delete;
      if (DMVeiculo.fdtrnsVeiculo.Active) then
        DMVeiculo.fdtrnsVeiculo.Commit;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMVeiculo.fdqryTB_VEICULO;
      UClassAuditoria.AuditarQuery('TB_VEICULO', 'VEICULOS', vVeiculoID, vVeiculoNome, Acao, getNow, QryAnterior, QryNovo, DMVeiculo.fdtrnsVeiculo, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMVeiculo.fdqryTB_VEICULO.State in [dsEdit]) then
      DMVeiculo.fdqryTB_VEICULO.Cancel;
    if (DMVeiculo.fdtrnsVeiculo.Active) then
      DMVeiculo.fdtrnsVeiculo.Rollback;
  end;
  DMVeiculo.fdqryTB_VEICULO.Close;
  uClassVeiculo.FecharQueryListaManutencao;
  uClassVeiculo.FecharQueryListaCarga;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
//  DMVeiculo.fdtrnsVeiculo.StartTransaction;
  DMVeiculo.fdqryTB_VEICULO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMVeiculo.fdqryTB_VEICULO.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMVeiculo.fdqryTB_VEICULOVEI_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMVeiculo.fdqryTB_VEICULOVEI_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_VEICULO');
    pAbertura.pInteger01 := DMVeiculo.fdqryTB_VEICULOVEI_ID.AsInteger;

    // 4 - Preecher os campos chave
    DMVeiculo.fdqryTB_VEICULOVEI_STATUS.AsString := 'A';
    DMVeiculo.fdqryTB_VEICULOVEI_TIPO.AsString := 'P';
    DMVeiculo.fdqryTB_VEICULOVEI_PESO_BRUTO.AsCurrency := 0;
    DMVeiculo.fdqryTB_VEICULOVEI_PESO_CARGA.AsCurrency := 0;
    DMVeiculo.fdqryTB_VEICULOVEI_METRAGEM_CUBICA.AsCurrency := 0;
    DMVeiculo.fdqryTB_VEICULOVEI_KM_LITRO.AsCurrency := 0;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMVeiculo.fdtrnsVeiculo;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMVeiculo.fdqryTB_VEICULO.SQL.Text;
    QryAnterior.ParamByName('vei_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('vei_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
    // 2 - Colocar o dataset em modo de edição
    DMVeiculo.fdqryTB_VEICULO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornarDadosVeiculo(pVeiculo: Integer): TVeiculo;
var
  Query: TFDQuery;
  vObjVeiculo: TVeiculo;
begin
  vObjVeiculo := TVeiculo.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMVeiculo.fdtrnsVeiculo;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                         ');
    Query.SQL.Add('    tb_veiculo.vei_empresa,                    ');
    Query.SQL.Add('    tb_veiculo.vei_id,                         ');
    Query.SQL.Add('    tb_veiculo.vei_descricao,                  ');
    Query.SQL.Add('    tb_veiculo.vei_marca,                      ');
    Query.SQL.Add('    tb_veiculo.vei_modelo,                     ');
    Query.SQL.Add('    tb_veiculo.vei_ano_fab,                    ');
    Query.SQL.Add('    tb_veiculo.vei_ano_modelo,                 ');
    Query.SQL.Add('    tb_veiculo.vei_chassi,                     ');
    Query.SQL.Add('    tb_veiculo.vei_cor,                        ');
    Query.SQL.Add('    tb_veiculo.vei_placa,                      ');
    Query.SQL.Add('    tb_veiculo.vei_placa_uf,                   ');
    Query.SQL.Add('    tb_veiculo.vei_renavam,                    ');
    Query.SQL.Add('    tb_veiculo.vei_peso_bruto,                 ');
    Query.SQL.Add('    tb_veiculo.vei_peso_carga,                 ');
    Query.SQL.Add('    tb_veiculo.vei_km_litro,                   ');
    Query.SQL.Add('    tb_veiculo.vei_metragem_cubica,            ');
    Query.SQL.Add('    tb_veiculo.vei_tipo,                       ');
    Query.SQL.Add('    tb_veiculo.vei_status,                     ');
    Query.SQL.Add('    tb_veiculo.vei_observacao,                 ');
    Query.SQL.Add('    tb_veiculo.vei_tara,                       ');
    Query.SQL.Add('    tb_veiculo.vei_tipo_veiculo,               ');
    Query.SQL.Add('    tb_veiculo.vei_tipo_carroceria,            ');
    Query.SQL.Add('    tb_veiculo.vei_RNTRC                       ');
    Query.SQL.Add('from tb_veiculo                                ');
    Query.SQL.Add('where                                          ');
    Query.SQL.Add('   (                                           ');
    Query.SQL.Add('      (tb_veiculo.vei_empresa = :vei_empresa)  ');
    Query.SQL.Add('   and                                         ');
    Query.SQL.Add('      (tb_veiculo.vei_id = :vei_id)            ');
    Query.SQL.Add('   )                                           ');
    Query.ParamByName('vei_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('vei_id').AsInteger := pVeiculo;
    Query.Open;

    if (Query.RecordCount > 0) then
    begin
      vObjVeiculo.VeiId             :=   Query.FieldByName('vei_id').AsInteger;
      vObjVeiculo.VeiDescricao      :=   Query.FieldByName('vei_descricao').AsString;
      vObjVeiculo.VeiMarca          :=   Query.FieldByName('vei_marca').AsString;
      vObjVeiculo.VeiModelo         :=   Query.FieldByName('vei_modelo').AsString;
      vObjVeiculo.VeiAnoFab         :=   Query.FieldByName('vei_ano_fab').AsInteger;
      vObjVeiculo.VeiAnoModelo      :=   Query.FieldByName('vei_ano_modelo').AsInteger;
      vObjVeiculo.VeiChassi         :=   Query.FieldByName('vei_chassi').AsString;
      vObjVeiculo.VeiCor            :=   Query.FieldByName('vei_cor').AsString;
      vObjVeiculo.VeiPlaca          :=   Query.FieldByName('vei_placa').AsString;
      vObjVeiculo.VeiPlacaUf        :=   Query.FieldByName('vei_placa_uf').AsString;
      vObjVeiculo.VeiRenavam        :=   Query.FieldByName('vei_renavam').AsString;
      vObjVeiculo.VeiPesoBruto      :=   Query.FieldByName('vei_peso_bruto').AsCurrency;
      vObjVeiculo.VeiPesoCarga      :=   Query.FieldByName('vei_peso_carga').AsCurrency;
      vObjVeiculo.VeiKmLitro        :=   Query.FieldByName('vei_km_litro').AsCurrency;
      vObjVeiculo.VeiMetragemCubica :=   Query.FieldByName('vei_metragem_cubica').AsCurrency;
      vObjVeiculo.VeiTipo           :=   Query.FieldByName('vei_tipo').AsString;
      vObjVeiculo.VeiStatus         :=   Query.FieldByName('vei_status').AsString;
      vObjVeiculo.VeiObservacao     :=   Query.FieldByName('vei_observacao').AsString;
      vObjVeiculo.VeiTara           :=   Query.FieldByName('vei_tara').AsInteger;
      vObjVeiculo.VeiTipoVeiculo    :=   Query.FieldByName('vei_tipo_veiculo').AsInteger;
      vObjVeiculo.VeiTipoCarroceria :=   Query.FieldByName('vei_tipo_carroceria').AsInteger;
      vObjVeiculo.VeiRNTRC          :=   Query.FieldByName('vei_RNTRC').AsString;
    end
    else
      vObjVeiculo.VeiId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vObjVeiculo;
end;

// manutenções de veiculos
procedure AbrirQueryListaManutencao(pVeiculo: Integer);
begin
  DMVeiculo.fdqryLISTA_VEICULO_MANUTENCAO.Close;
  DMVeiculo.fdqryLISTA_VEICULO_MANUTENCAO.ParamByName('veim_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMVeiculo.fdqryLISTA_VEICULO_MANUTENCAO.ParamByName('veim_veiculo').AsInteger := pVeiculo;
  DMVeiculo.fdqryLISTA_VEICULO_MANUTENCAO.Open();
end;

procedure FecharQueryListaManutencao;
begin
  DMVeiculo.fdqryLISTA_VEICULO_MANUTENCAO.Close;
end;

procedure AbrirQueryManutencao(pAbertura: TParametro);
begin
  DMVeiculo.fdqryTB_VEICULO_MANUTENCAO.Close;
  DMVeiculo.fdqryTB_VEICULO_MANUTENCAO.ParamByName('veim_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMVeiculo.fdqryTB_VEICULO_MANUTENCAO.ParamByName('veim_veiculo').AsInteger := pAbertura.pInteger01;
  DMVeiculo.fdqryTB_VEICULO_MANUTENCAO.ParamByName('veim_sequencia').AsInteger := pAbertura.pInteger02;
  DMVeiculo.fdqryTB_VEICULO_MANUTENCAO.Open;
end;

procedure IniciarCadastroManutencao(Acao: string; pAbertura: TParametro);
begin
  DMVeiculo.fdqryTB_VEICULO_MANUTENCAO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryManutencao(pAbertura);

    // 2 - Incluir o novo registro
    DMVeiculo.fdqryTB_VEICULO_MANUTENCAO.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMVeiculo.fdqryTB_VEICULO_MANUTENCAOVEIM_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMVeiculo.fdqryTB_VEICULO_MANUTENCAOVEIM_VEICULO.AsInteger := pAbertura.pInteger01;
    DMVeiculo.fdqryTB_VEICULO_MANUTENCAOVEIM_SEQUENCIA.AsInteger := UClassVeiculo.SequenciaManutencaoVeiculo(pAbertura.pInteger01);

    DMVeiculo.fdqryTB_VEICULO_MANUTENCAOVEIM_DT_MANUTENCAO.AsDateTime := getDate;
    DMVeiculo.fdqryTB_VEICULO_MANUTENCAOVEIM_DT_LANCAMENTO.AsDateTime := getNow;
    DMVeiculo.fdqryTB_VEICULO_MANUTENCAOVEIM_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;
    DMVeiculo.fdqryTB_VEICULO_MANUTENCAOVEIM_VALOR.AsCurrency := 0;
    DMVeiculo.fdqryTB_VEICULO_MANUTENCAOVEIM_KM_VEICULO.AsCurrency := 0;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryManutencao(pAbertura);
    // Copiar Query para Auditar
    QryManAnterior := TFDQuery.Create(nil);
    QryManAnterior.Connection := DMBase.fdconBase;
    QryManAnterior.Transaction := DMVeiculo.fdtrnsVeiculo;
    QryManAnterior.Close;
    QryManAnterior.SQL.Clear;
    QryManAnterior.SQL.Text := DMVeiculo.fdqryTB_VEICULO_MANUTENCAO.SQL.Text;
    QryManAnterior.ParamByName('veim_empresa').AsInteger   := TGlobal.GetInstance.EmpId;
    QryManAnterior.ParamByName('veim_veiculo').AsInteger   := pAbertura.pInteger01;
    QryManAnterior.ParamByName('veim_sequencia').AsInteger := pAbertura.pInteger02;
    QryManAnterior.Open;
    // 2 - Colocar o dataset em modo de edição
    DMVeiculo.fdqryTB_VEICULO_MANUTENCAO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryManutencao(pAbertura);
  end;
end;

procedure FinalizarCadastroManutencao(Botao, Acao: string);
var
  vVeiculoID, vVeiculoNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  vVeiculoID   := DMVeiculo.fdqryTB_VEICULO_MANUTENCAOVEIM_VEICULO.AsString;
  vVeiculoNome := 'SEQUENCIA: ' + DMVeiculo.fdqryTB_VEICULO_MANUTENCAOVEIM_SEQUENCIA.AsString;
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMVeiculo.fdqryTB_VEICULO_MANUTENCAO.State in [dsEdit, dsInsert]) then
        DMVeiculo.fdqryTB_VEICULO_MANUTENCAO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMVeiculo.fdqryTB_VEICULO_MANUTENCAO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryManNovo := DMVeiculo.fdqryTB_VEICULO_MANUTENCAO;
      UClassAuditoria.AuditarQuery('TB_VEICULO', 'VEICULO MANUTENCAO', vVeiculoID, vVeiculoNome, Acao, getNow, QryManAnterior, QryManNovo, DMVeiculo.fdtrnsVeiculo, TGlobal.GetInstance.UsuId);
    end;
    if (DMVeiculo.fdtrnsVeiculo.Active) then
      DMVeiculo.fdtrnsVeiculo.CommitRetaining;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMVeiculo.fdqryTB_VEICULO_MANUTENCAO.State in [dsEdit]) then
      DMVeiculo.fdqryTB_VEICULO_MANUTENCAO.Cancel;
  end;
  DMVeiculo.fdqryTB_VEICULO_MANUTENCAO.Close;
end;

function SequenciaManutencaoVeiculo(pVeiculo: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMVeiculo.fdtrnsVeiculo;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_veiculo_manutencao.veim_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_veiculo_manutencao                                                   ');
    Query.SQL.Add('where                                                                       ');
    Query.SQL.Add('  (tb_veiculo_manutencao.veim_empresa = :veim_empresa) and                   ');
    Query.SQL.Add('  (tb_veiculo_manutencao.veim_veiculo = :veim_veiculo)             ');
    Query.ParamByName('veim_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('veim_veiculo').AsInteger := pVeiculo;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

// Veiculo
procedure AbrirQueryListaCarga(pVeiculo: Integer);
begin
  DMVeiculo.fdqryLISTA_CARGA.Close;
  DMVeiculo.fdqryLISTA_CARGA.ParamByName('carg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMVeiculo.fdqryLISTA_CARGA.ParamByName('carg_veiculo').AsInteger := pVeiculo;
  DMVeiculo.fdqryLISTA_CARGA.Open();
end;

procedure FecharQueryListaCarga;
begin
  DMVeiculo.fdqryLISTA_CARGA.Close;
end;

  // Relatorios
procedure AbrirQueryRelFrotaVeiculosSintetico(pVeiculo: string; pDatainicial, pDataFinal: TDate);
begin
  DMVeiculo.fdqryRel_Frota_Veiculo_Sintetico.Filtered := False;
  DMVeiculo.fdqryRel_Frota_Veiculo_Sintetico.Close;
  DMVeiculo.fdqryRel_Frota_Veiculo_Sintetico.ParamByName('vei_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMVeiculo.fdqryRel_Frota_Veiculo_Sintetico.ParamByName('data_inicial').AsDate := pDatainicial;
  DMVeiculo.fdqryRel_Frota_Veiculo_Sintetico.ParamByName('data_final').AsDate := pDataFinal;
  DMVeiculo.fdqryRel_Frota_Veiculo_Sintetico.Open();
  if (pVeiculo <> EmptyStr) then
  begin
    DMVeiculo.fdqryRel_Frota_Veiculo_Sintetico.Filter := 'vei_id = ' + pVeiculo;
    DMVeiculo.fdqryRel_Frota_Veiculo_Sintetico.Filtered := True;
  end;
end;

procedure FecharQueryRelFrotaVeiculosSintetico();
begin
  DMVeiculo.fdqryRel_Frota_Veiculo_Sintetico.Close;
end;

end.


