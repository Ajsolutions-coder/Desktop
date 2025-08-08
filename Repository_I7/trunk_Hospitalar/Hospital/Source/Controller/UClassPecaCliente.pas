unit UClassPecaCliente;

interface

uses UClassGlobal, UDMPecaCliente, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TPecaCliente = Class
  Protected
    FPcaId: Integer;
    FPcaSequencia     : Integer;
    FPcaStatus        : string;
    FPcaProduto       : Integer;
    FPcaCliente       : Integer;
    FPcaDescricao     : string;
    FPcaNumeroSerie   : string;
    FPcaQteOcorrencias : Integer;
    FPcaNumeroMax      : Integer;
    FPcaDtPrimeiraOc   : TDate;
    FPcaDtUltOc        : TDate;


  Published
    property PcaId : Integer read FPcaId write FPcaId;
    property PcaSequencia : Integer read FPcaSequencia write FPcaSequencia;
    property PcaStatus : string read FPcaStatus write FPcaStatus;
    property PcaProduto : Integer read FPcaProduto write FPcaProduto;
    property PcaCliente : Integer read FPcaCliente write FPcaCliente;
    property PcaDescricao : string read FPcaDescricao write FPcaDescricao;
    property PcaNumeroSerie : string read FPcaNumeroSerie write FPcaNumeroSerie;
    property PcaQteOcorrencias : Integer read FPcaQteOcorrencias write FPcaQteOcorrencias;
    property PcaNumeroMax : Integer read FPcaNumeroMax write FPcaNumeroMax;
    property PcaDtPrimeiraOc : TDate read FPcaDtPrimeiraOc write FPcaDtPrimeiraOc;
    property PcaDtUltOc : TDate read FPcaDtUltOc write FPcaDtUltOc;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornarQueryPesquisa (pCliente, pProduto: integer): TFDQuery;
  procedure FecharQueryPesquisa;
  function ProximaSequencia(pCliente, pPeca: Integer): Integer;
  function RetornarDadosPeca(pPeca: Integer): TPecaCliente;
  procedure MontarNumeroSerie(pReferencia, pCliente, pPeca: string);
  procedure GravarOcorrencia(pPeca: Integer; pAcao: string; pData: TDate; pTransacao: TFDTransaction);

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria;

procedure AbrirQueryLista;
begin
  DMPecaCliente.fdqryLISTA_PECA_CLIENTE.Close();
  DMPecaCliente.fdqryLISTA_PECA_CLIENTE.ParamByName('pca_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPecaCliente.fdqryLISTA_PECA_CLIENTE.Open();
end;

procedure FecharQueryLista;
begin
  DMPecaCliente.fdqryLISTA_PECA_CLIENTE.Close;
  if (DMPecaCliente.fdtrnsPecas.Active) then
    DMPecaCliente.fdtrnsPecas.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMPecaCliente.fdqryLISTA_PECA_CLIENTE.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPecaCliente.fdqryLISTA_PECA_CLIENTE);
  DMPecaCliente.fdqryLISTA_PECA_CLIENTE.SQL.Clear;
  DMPecaCliente.fdqryLISTA_PECA_CLIENTE.SQL.Add(SqlPadrao);
  DMPecaCliente.fdqryLISTA_PECA_CLIENTE.SQL.Add(' where ( tb_peca_cliente.pca_empresa = :pca_empresa )');
  if (pValor <> EmptyStr) then
    DMPecaCliente.fdqryLISTA_PECA_CLIENTE.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMPecaCliente.fdqryLISTA_PECA_CLIENTE.SQL.Add(' order by tb_cliente.cli_rsocial_nome, tb_peca_cliente.pca_sequencia ');
  DMPecaCliente.fdqryLISTA_PECA_CLIENTE.ParamByName('pca_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPecaCliente.fdqryLISTA_PECA_CLIENTE.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMPecaCliente.fdqryTB_PECA_CLIENTE.Close;
  DMPecaCliente.fdqryTB_PECA_CLIENTE.ParamByName('pca_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPecaCliente.fdqryTB_PECA_CLIENTE.ParamByName('pca_id').AsInteger := pAbertura.pInteger01;
  DMPecaCliente.fdqryTB_PECA_CLIENTE.Open;
end;

function RetornarQueryPesquisa (pCliente, pProduto: integer): TFDQuery;
begin
  DMPecaCliente.fdqryPESQUISAR_PECA_CLIENTE.Close;
  DMPecaCliente.fdqryPESQUISAR_PECA_CLIENTE.ParamByName('pca_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPecaCliente.fdqryPESQUISAR_PECA_CLIENTE.ParamByName('pca_cliente').AsInteger := pCliente;
  DMPecaCliente.fdqryPESQUISAR_PECA_CLIENTE.ParamByName('pca_produto').AsInteger := pProduto;
  result :=  DMPecaCliente.fdqryPESQUISAR_PECA_CLIENTE;
end;

procedure FecharQueryPesquisa;
begin
  DMPecaCliente.fdqryPESQUISAR_PECA_CLIENTE.Close;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vCorID, vCorDesc: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vCorID := DMPecaCliente.fdqryTB_PECA_CLIENTEPCA_ID.AsString;
    vCorDesc := DMPecaCliente.fdqryTB_PECA_CLIENTEPCA_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMPecaCliente.fdqryTB_PECA_CLIENTE.State in [dsEdit, dsInsert]) then
        DMPecaCliente.fdqryTB_PECA_CLIENTE.Post;

    end
    else
    if (Acao = 'E') then
    begin
      DMPecaCliente.fdqryTB_PECA_CLIENTE.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMPecaCliente.fdqryTB_PECA_CLIENTE;
      UClassAuditoria.AuditarQuery('TB_PECA_CLIENTE', 'PECA CLIENTE', vCorID, vCorDesc, Acao, getNow, QryAnterior, QryNovo, DMPecaCliente.fdtrnsPecas, TGlobal.GetInstance.UsuId);
    end;
    if (DMPecaCliente.fdtrnsPecas.Active) then
      DMPecaCliente.fdtrnsPecas.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMPecaCliente.fdqryTB_PECA_CLIENTE.State in [dsEdit]) then
      DMPecaCliente.fdqryTB_PECA_CLIENTE.Cancel;
    if (DMPecaCliente.fdtrnsPecas.Active) then
      DMPecaCliente.fdtrnsPecas.Rollback;
  end;
  DMPecaCliente.fdqryTB_PECA_CLIENTE.Close;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMPecaCliente.fdtrnsPecas.StartTransaction;
  DMPecaCliente.fdqryTB_PECA_CLIENTE.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMPecaCliente.fdqryTB_PECA_CLIENTE.Insert;

    // 3 - Buscar o ultimo sequencial
    DMPecaCliente.fdqryTB_PECA_CLIENTEPCA_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMPecaCliente.fdqryTB_PECA_CLIENTEPCA_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_PECA_CLIENTE');
    if (pAbertura.pInteger02 > 0) then
      DMPecaCliente.fdqryTB_PECA_CLIENTEPCA_PRODUTO.AsInteger := pAbertura.pInteger02;
    if (pAbertura.pInteger03 > 0) then
      DMPecaCliente.fdqryTB_PECA_CLIENTEPCA_CLIENTE.AsInteger := pAbertura.pInteger03;

    // 4 - Preecher os campos chave
    DMPecaCliente.fdqryTB_PECA_CLIENTEPCA_STATUS.AsString := 'A';

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMPecaCliente.fdtrnsPecas;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMPecaCliente.fdqryTB_PECA_CLIENTE.SQL.Text;
    QryAnterior.ParamByName('pca_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('pca_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMPecaCliente.fdqryTB_PECA_CLIENTE.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function ProximaSequencia(pCliente, pPeca: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPecaCliente.fdtrnsPecas;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_peca_cliente.pca_sequencia), 0) + 1 sequencial  ');
    Query.SQL.Add('from tb_peca_cliente                                                   ');
    Query.SQL.Add('where                                                                  ');
    Query.SQL.Add('  (tb_peca_cliente.pca_empresa = :pca_empresa) and                     ');
    Query.SQL.Add('  (tb_peca_cliente.pca_cliente = :pca_cliente) and                     ');
    Query.SQL.Add('  (tb_peca_cliente.pca_id <> :pca_id)                                   ');
    Query.ParamByName('pca_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pca_cliente').AsInteger := pCliente;
    Query.ParamByName('pca_id').AsInteger := pPeca;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

function RetornarDadosPeca(pPeca: Integer): TPecaCliente;
var
  Query: TFDQuery;
  vTipoServico: TPecaCliente;
begin
  vTipoServico := TPecaCliente.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPecaCliente.fdtrnsPecas;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('     tb_peca_cliente.pca_descricao,                      ');
    Query.SQL.Add('     tb_peca_cliente.pca_numero_serie,                   ');
    Query.SQL.Add('     tb_peca_cliente.pca_id,                             ');
    Query.SQL.Add('     tb_peca_cliente.pca_sequencia,                      ');
    Query.SQL.Add('     tb_peca_cliente.pca_status,                         ');
    Query.SQL.Add('     tb_peca_cliente.pca_produto,                        ');
    Query.SQL.Add('     tb_peca_cliente.pca_cliente,                        ');
    Query.SQL.Add('     tb_peca_cliente.pca_qte_ocorrencias,                ');
    Query.SQL.Add('     tb_peca_cliente.pca_numero_max,                     ');
    Query.SQL.Add('     tb_peca_cliente.pca_dt_primeira_oc,                 ');
    Query.SQL.Add('     tb_peca_cliente.pca_dt_ult_oc,                      ');
    Query.SQL.Add('     tb_peca_cliente.pca_observacao                      ');
    Query.SQL.Add(' from tb_peca_cliente                                    ');
    Query.SQL.Add(' where                                                   ');
    Query.SQL.Add('       (tb_peca_cliente.pca_empresa = :pca_empresa)      ');
    Query.SQL.Add('    and                                                  ');
    Query.SQL.Add('       (tb_peca_cliente.pca_id = :pca_id)                ');
    Query.ParamByName('pca_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pca_id').AsInteger      := pPeca;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vTipoServico.PcaId := Query.FieldByName('pca_id').AsInteger;
      vTipoServico.PcaDescricao := Query.FieldByName('pca_descricao').AsString;
      vTipoServico.PcaNumeroSerie := Query.FieldByName('pca_numero_serie').AsString;
      vTipoServico.PcaSequencia := Query.FieldByName('pca_sequencia').AsInteger;
      vTipoServico.PcaStatus := Query.FieldByName('pca_status').AsString;
      vTipoServico.PcaProduto := Query.FieldByName('pca_produto').AsInteger;
      vTipoServico.PcaCliente := Query.FieldByName('pca_cliente').AsInteger;
      vTipoServico.PcaQteOcorrencias := Query.FieldByName('pca_qte_ocorrencias').AsInteger;
      vTipoServico.PcaNumeroMax := Query.FieldByName('pca_numero_max').AsInteger;
      vTipoServico.PcaDtPrimeiraOc := Query.FieldByName('pca_dt_primeira_oc').AsDateTime;
      vTipoServico.PcaDtUltOc := Query.FieldByName('pca_dt_ult_oc').AsDateTime;
    end
    else
      vTipoServico.PcaId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vTipoServico;
end;

procedure MontarNumeroSerie(pReferencia, pCliente, pPeca: string);
begin
  DMPecaCliente.fdqryTB_PECA_CLIENTEPCA_NUMERO_SERIE.AsString := pReferencia + '/' + pCliente + '/' + pPeca;
end;

procedure GravarOcorrencia(pPeca: Integer; pAcao: string; pData: TDate; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
  vObjPeca: TPecaCliente;
begin
  // 1º - Busca dados da Peça
  // 2° - Altera dados da peça
  vObjPeca := UClassPecaCliente.RetornarDadosPeca(pPeca);
  Query := TFDQuery.Create(nil);
  try
    Query.Connection  := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_peca_cliente                               ');
    Query.SQL.Add('  set pca_qte_ocorrencias = :pca_qte_ocorrencias,     ');
    if not(vObjPeca.PcaDtPrimeiraOc > 0) or (vObjPeca.PcaDtPrimeiraOc > pData) then
      Query.SQL.Add('      pca_dt_primeira_oc = :pca_dt_primeira_oc,     ');
    Query.SQL.Add('      pca_dt_ult_oc = :pca_dt_ult_oc                  ');
    Query.SQL.Add('  where (pca_empresa = :pca_empresa) and              ');
    Query.SQL.Add('        (pca_id = :pca_id)                            ');

    if (pAcao = 'C') or (pAcao = 'E') then
      Query.ParamByName('pca_qte_ocorrencias').AsInteger := vObjPeca.PcaQteOcorrencias - 1
    else
      Query.ParamByName('pca_qte_ocorrencias').AsInteger := vObjPeca.PcaQteOcorrencias + 1;

    if not(vObjPeca.PcaDtPrimeiraOc > 0) or (vObjPeca.PcaDtPrimeiraOc > pData) then
      Query.ParamByName('pca_dt_primeira_oc').AsDate := pData;
    Query.ParamByName('pca_dt_ult_oc').AsDate := pData;

    Query.ParamByName('pca_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pca_id').AsInteger := pPeca;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
    FreeAndNil(vObjPeca);
  end;
end;

end.
