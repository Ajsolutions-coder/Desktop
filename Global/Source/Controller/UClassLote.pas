unit UClassLote;

interface

uses UClassGlobal, UDMLote, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TLote = Class
  Protected
    FLoteProduto: Integer;
    FLoteNumero: string;
    FLoteFabricacao: TDate;
    FLoteValidade: TDate;
    FLoteCodAgregado: Integer;
    FLoteQuantidade: Currency;

  Published
    property LoteProduto: Integer     read FLoteProduto write FLoteProduto;
    property LoteNumero: string       read FLoteNumero write FLoteNumero;
    property LoteFabricacao: TDate    read FLoteFabricacao write FLoteFabricacao;
    property LoteValidade: TDate      read FLoteValidade write FLoteValidade;
    property LoteCodAgregado: Integer read FLoteCodAgregado write FLoteCodAgregado;
    property LoteQuantidade: Currency read FLoteQuantidade write FLoteQuantidade;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);

  function RetornaDadosLote(pProduto: Integer; pLote: string): TLote;
  function RetornaQueryPesquisa(pProduto: Integer) : TFDQuery;

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa, UClassExportarCadastro, UManProduto;

procedure AbrirQueryLista;
begin
  DMLote.fdqryLISTA_LOTE.Close;
  DMLote.fdqryLISTA_LOTE.ParamByName('lot_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMLote.fdqryLISTA_LOTE.Open();
end;

procedure FecharQueryLista;
begin
  DMLote.fdqryLISTA_LOTE.Close;
  if (DMLote.fdtrnsLote.Active) then
    DMLote.fdtrnsLote.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMLote.fdqryLISTA_LOTE.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMLote.fdqryLISTA_LOTE);
  DMLote.fdqryLISTA_LOTE.SQL.Clear;
  DMLote.fdqryLISTA_LOTE.SQL.Add(SqlPadrao);
  DMLote.fdqryLISTA_LOTE.SQL.Add(' where ( tb_lote.lot_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMLote.fdqryLISTA_LOTE.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMLote.fdqryLISTA_LOTE.SQL.Add(' order by tb_lote.lot_dt_validade desc');
  DMLote.fdqryLISTA_LOTE.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMLote.fdqryTB_LOTE.Close;
  DMLote.fdqryTB_LOTE.ParamByName('lot_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMLote.fdqryTB_LOTE.ParamByName('lot_produto').AsInteger := pAbertura.pInteger01;
  DMLote.fdqryTB_LOTE.ParamByName('lot_numero').AsString := pAbertura.pString01;
  DMLote.fdqryTB_LOTE.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vLoteID, vLoteNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vLoteID := DMLote.fdqryTB_LOTELOT_NUMERO.AsString;
    vLoteNome := DMLote.fdqryTB_LOTELOT_DT_VALIDADE.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMLote.fdqryTB_LOTE.State in [dsEdit, dsInsert]) then
        DMLote.fdqryTB_LOTE.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMLote.fdqryTB_LOTE.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMLote.fdqryTB_LOTE;
      UClassAuditoria.AuditarQuery('TB_LOTE',
                                   'LOTE DE PRODUTOS',
                                   vLoteID,
                                   vLoteNome,
                                   Acao,
                                   getNow,
                                   QryAnterior,
                                   QryNovo,
                                   DMLote.fdtrnsLote,
                                   TGlobal.GetInstance.UsuId);
    end;
    if (DMLote.fdtrnsLote.Active) then
      DMLote.fdtrnsLote.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMLote.fdqryTB_LOTE.State in [dsEdit]) then
      DMLote.fdqryTB_LOTE.Cancel;
    if (DMLote.fdtrnsLote.Active) then
      DMLote.fdtrnsLote.Rollback;
  end;
  DMLote.fdqryTB_LOTE.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMLote.fdtrnsLote.StartTransaction;
  DMLote.fdqryTB_LOTE.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
//    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMLote.fdqryTB_LOTE.Insert;

    // 3 - Buscar o ultimo sequencial
    DMLote.fdqryTB_LOTELOT_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMLote.fdqryTB_LOTELOT_PRODUTO.AsInteger := pAbertura.pInteger01;

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMLote.fdtrnsLote;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMLote.fdqryTB_LOTE.SQL.Text;
    QryAnterior.ParamByName('lot_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('lot_produto').AsInteger := pAbertura.pInteger01;
    QryAnterior.ParamByName('lot_numero').AsString := pAbertura.pString01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMLote.fdqryTB_LOTE.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaDadosLote(pProduto: Integer; pLote: string): TLote;
var
  Query: TFDQuery;
  vLote: TLote;
begin
  vLote := TLote.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMLote.fdtrnsLote;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                     ');
    Query.SQL.Add('     tb_lote.lot_produto,                   ');
    Query.SQL.Add('     tb_lote.lot_numero,                    ');
    Query.SQL.Add('     tb_lote.lot_dt_fabricacao,             ');
    Query.SQL.Add('     tb_lote.lot_dt_validade,               ');
    Query.SQL.Add('     tb_lote.lot_cod_agregacao,             ');
    Query.SQL.Add('     tb_lote.lot_quantidade                 ');
    Query.SQL.Add(' from tb_lote                               ');
    Query.SQL.Add(' where                                      ');
    Query.SQL.Add('     (tb_lote.lot_empresa  = :lot_empresa)  ');
    Query.SQL.Add('  and                                       ');
    Query.SQL.Add('     (tb_lote.lot_produto = :lot_produto)   ');
    Query.SQL.Add('  and                                       ');
    Query.SQL.Add('     (tb_lote.lot_numero = :lot_numero)     ');

    Query.ParamByName('lot_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('lot_produto').AsInteger := pProduto;
    Query.ParamByName('lot_numero').AsString   := pLote;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vLote.LoteProduto     := Query.FieldByName('lot_produto').AsInteger;
      vLote.LoteNumero      := Query.FieldByName('lot_numero').AsString;
      vLote.LoteFabricacao  := Query.FieldByName('lot_dt_fabricacao').AsDateTime;
      vLote.LoteValidade    := Query.FieldByName('lot_dt_validade').AsDateTime;
      vLote.LoteCodAgregado := Query.FieldByName('lot_cod_agregacao').AsInteger;
      vLote.LoteQuantidade  := Query.FieldByName('lot_quantidade').AsCurrency;
    end
    else
      vLote.LoteProduto := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vLote;
end;

function RetornaQueryPesquisa(pProduto: Integer): TFDQuery;
begin
  DMLote.fdqryPESQUISA_LOTE.ParamByName('lot_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMLote.fdqryPESQUISA_LOTE.ParamByName('lot_produto').AsInteger := pProduto;
  Result := DMLote.fdqryPESQUISA_LOTE;
end;

end.
