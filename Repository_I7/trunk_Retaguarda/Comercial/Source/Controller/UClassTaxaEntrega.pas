unit UClassTaxaEntrega;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils, Vcl.Forms;

Type
  TTaxaEntrega = Class
  Protected
    FTxeId       : Integer;
    FTxeStatus   : string;
    FTxeDescricao: string;
    FTxeValor    : Currency;

  Published
    property TxeId        : Integer  read FTxeId        write FTxeId;
    property TxeDescricao : string   read FTxeDescricao write FTxeDescricao;
    property TxeStatus    : string   read FTxeStatus    write FTxeStatus;
    property TxeValor     : Currency read FTxeValor     write FTxeValor;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure AbrirQueryRelatorioTaxaEntrega(pStatus, pOrdem, pEntregador: string; pDataInicial, pDataFinal: TDate);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosTaxaEntrega(pTaxaEntrega: Integer): TTaxaEntrega;
  function RetornarQueryPesquisa(): TFDQuery;

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa, UDMTaxaEntrega;

procedure AbrirQueryLista;
begin
  DMTaxaEntrega.fdqryLISTA_TAXA_ENTREGA.ParamByName('txe_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMTaxaEntrega.fdqryLISTA_TAXA_ENTREGA.Open();
end;

procedure FecharQueryLista;
begin
  DMTaxaEntrega.fdqryLISTA_TAXA_ENTREGA.Close;
  if (DMTaxaEntrega.fdtrnsTaxaEntrega.Active) then
    DMTaxaEntrega.fdtrnsTaxaEntrega.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMTaxaEntrega.fdqryLISTA_TAXA_ENTREGA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMTaxaEntrega.fdqryLISTA_TAXA_ENTREGA);
  DMTaxaEntrega.fdqryLISTA_TAXA_ENTREGA.SQL.Clear;
  DMTaxaEntrega.fdqryLISTA_TAXA_ENTREGA.SQL.Add(SqlPadrao);
  DMTaxaEntrega.fdqryLISTA_TAXA_ENTREGA.SQL.Add(' where ( tb_taxa_entrega.txe_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  if (pValor <> EmptyStr) then
    DMTaxaEntrega.fdqryLISTA_TAXA_ENTREGA.SQL.Add(' and (UPPER(' + pCampo + ') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%' + pValor, pValor))+ '%') + ')');
  DMTaxaEntrega.fdqryLISTA_TAXA_ENTREGA.SQL.Add(' order by tb_taxa_entrega.txe_id desc');
  DMTaxaEntrega.fdqryLISTA_TAXA_ENTREGA.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMTaxaEntrega.fdqryTB_TAXA_ENTREGA.Close;
  DMTaxaEntrega.fdqryTB_TAXA_ENTREGA.ParamByName('txe_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMTaxaEntrega.fdqryTB_TAXA_ENTREGA.ParamByName('txe_id').AsInteger := pAbertura.pInteger01;
  DMTaxaEntrega.fdqryTB_TAXA_ENTREGA.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vTxeID, vTxeDescricao: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vTxeID := DMTaxaEntrega.fdqryTB_TAXA_ENTREGATXE_ID.AsString;
    vTxeDescricao := DMTaxaEntrega.fdqryTB_TAXA_ENTREGATXE_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMTaxaEntrega.fdqryTB_TAXA_ENTREGA.State in [dsEdit, dsInsert]) then
        DMTaxaEntrega.fdqryTB_TAXA_ENTREGA.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMTaxaEntrega.fdqryTB_TAXA_ENTREGA.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMTaxaEntrega.fdqryTB_TAXA_ENTREGA;
      UClassAuditoria.AuditarQuery('TB_TAXA_ENTREGA', 'TAXA_ENTREGA', vTxeID, vTxeDescricao, Acao, getNow, QryAnterior, QryNovo, DMTaxaEntrega.fdtrnsTaxaEntrega, TGlobal.GetInstance.UsuId);
    end;
    if (DMTaxaEntrega.fdtrnsTaxaEntrega.Active) then
      DMTaxaEntrega.fdtrnsTaxaEntrega.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMTaxaEntrega.fdqryTB_TAXA_ENTREGA.State in [dsEdit]) then
      DMTaxaEntrega.fdqryTB_TAXA_ENTREGA.Cancel;
    if (DMTaxaEntrega.fdtrnsTaxaEntrega.Active) then
      DMTaxaEntrega.fdtrnsTaxaEntrega.Rollback;
  end;
  DMTaxaEntrega.fdqryTB_TAXA_ENTREGA.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMTaxaEntrega.fdtrnsTaxaEntrega.StartTransaction;
  DMTaxaEntrega.fdqryTB_TAXA_ENTREGA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMTaxaEntrega.fdqryTB_TAXA_ENTREGA.Insert;

    // 3 - Buscar o ultimo sequencial
    DMTaxaEntrega.fdqryTB_TAXA_ENTREGATXE_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMTaxaEntrega.fdqryTB_TAXA_ENTREGATXE_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_TAXA_ENTREGA');

    // 4 - Preecher os campos chave
    DMTaxaEntrega.fdqryTB_TAXA_ENTREGATXE_STATUS.AsString := 'A';

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMTaxaEntrega.fdtrnsTaxaEntrega;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMTaxaEntrega.fdqryTB_TAXA_ENTREGA.SQL.Text;
    QryAnterior.ParamByName('txe_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('txe_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMTaxaEntrega.fdqryTB_TAXA_ENTREGA.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaDadosTaxaEntrega(pTaxaEntrega: Integer): TTaxaEntrega;
var
  Query: TFDQuery;
  vTaxaEntrega: TTaxaEntrega;
begin
  vTaxaEntrega := TTaxaEntrega.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMTaxaEntrega.fdtrnsTaxaEntrega;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('    tb_taxa_entrega.txe_id,                               ');
    Query.SQL.Add('    tb_taxa_entrega.txe_status,                           ');
    Query.SQL.Add('    tb_taxa_entrega.txe_descricao,                        ');
    Query.SQL.Add('    tb_taxa_entrega.txe_valor                             ');
    Query.SQL.Add('from tb_taxa_entrega                                      ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('    (tb_taxa_entrega.txe_empresa  = :txe_empresa)         ');
    Query.SQL.Add('    and                                                   ');
    Query.SQL.Add('    (tb_taxa_entrega.txe_id = :txe_id)                    ');
    Query.ParamByName('txe_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('txe_id').AsInteger      := pTaxaEntrega;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vTaxaEntrega.TxeId        := Query.FieldByName('txe_id').AsInteger;
      vTaxaEntrega.TxeDescricao := Query.FieldByName('txe_descricao').AsString;
      vTaxaEntrega.TxeStatus    := Query.FieldByName('txe_status').AsString;
      vTaxaEntrega.TxeValor     := Query.FieldByName('txe_valor').AsCurrency;
    end
    else
      vTaxaEntrega.TxeId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vTaxaEntrega;
end;

function RetornarQueryPesquisa(): TFDQuery;
begin
  DMTaxaEntrega.fdqryPESQUISA_TAXA_ENTREGA.ParamByName('txe_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMTaxaEntrega.fdqryPESQUISA_TAXA_ENTREGA;
end;

procedure AbrirQueryRelatorioTaxaEntrega(pStatus, pOrdem, pEntregador: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMTaxaEntrega.fdqryREL_TAXA_ENTREGA);
  DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.SQL.Clear;
  DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.SQL.Add(SqlPadrao);

  DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.SQL.Add(' where                                                           ');
  DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.SQL.Add('    (                                                            ');
  DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.SQL.Add('       (tb_orcamento.orc_empresa = :orc_empresa)                 ');
  DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.SQL.Add('    and                                                          ');
  DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.SQL.Add('       (tb_orcamento.orc_dt_emissao between :DataInicial and :DataFinal) ');
  DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.SQL.Add('    and                                                          ');
  DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.SQL.Add('       (tb_orcamento.orc_tipo_venda = ''D'')                     ');

  DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.SQL.Add('    and                                                          ');
  DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.SQL.Add('       (tb_orcamento.orc_status <> ''C'')                        ');

  if (pStatus <> EmptyStr)  then
  begin
    DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.SQL.Add('  and                                                           ');
    DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.SQL.Add('    (tb_orcamento.orc_ordem_delivery = ' + QuotedStr(pStatus) + ') ');
  end;

  if (pEntregador <> EmptyStr)  then
  begin
    DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.SQL.Add('  and                                                            ');
    DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.SQL.Add('    (tb_orcamento.orc_entregador = ' + QuotedStr(pEntregador) +  ') ');
  end;

  DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.SQL.Add('    )                                                            ');
  DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.SQL.Add(' group by tb_orcamento.orc_cliente,                              ');
  DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.SQL.Add('          cli_rsocial_nome,                                      ');
  DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.SQL.Add('          tb_cliente.cli_bairro,                                 ');
  DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.SQL.Add('          cli_cidade,                                            ');
  DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.SQL.Add('          orc_entregador,                                        ');
  DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.SQL.Add('          orc_tipo_entrega,                                      ');
  DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.SQL.Add('          orc_tipo_venda,                                        ');
  DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.SQL.Add('          tb_orcamento.orc_taxa_entrega,                         ');
  DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.SQL.Add('          tb_taxa_entrega.txe_descricao,                         ');
  DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.SQL.Add('          orc_ordenar                                            ');
  DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.SQL.Add(' order by orc_ordenar, cli_rsocial_nome                          ');

//  DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlreltaxaentrega.txt');

  DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.ParamByName('orc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.ParamByName('pOrdenar').AsString := pOrdem;
  DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.ParamByName('DataInicial').AsDate := pDataInicial;
  DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.ParamByName('DataFinal').AsDate := pDataFinal;

  DMTaxaEntrega.fdqryREL_TAXA_ENTREGA.Open();
end;

end.
