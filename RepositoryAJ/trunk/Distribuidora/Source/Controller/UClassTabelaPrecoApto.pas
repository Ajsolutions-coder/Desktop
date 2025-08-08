unit UClassTabelaPrecoApto;

interface

uses UClassGlobal, DB, UDMTabelaPrecoApto, FireDAC.Comp.Client, UDMBase, SysUtils, Vcl.Forms;

Type
  TTabelaPrecoApto = Class
  Protected
    PTabelaApto: Integer;
    PTabelaSeq: Integer;
    PTabelaQtde: Integer;
    PTabelaValor: Currency;

  Published
    property TabelaApto : Integer read PTabelaApto write PTabelaApto;
    property TabelaSeq : Integer read PTabelaSeq write PTabelaSeq;
    property TabelaQtde : Integer read PTabelaQtde write PTabelaQtde;
    property TabelaValor : Currency read PTabelaValor write PTabelaValor;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosTabelaPrecoApto(pTipoAp, pLotacao: Integer): TTabelaPrecoApto;

  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  function RetornaQueryPesquisa(pTipo, pLotacao: integer): TFDQuery;

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UDMApto;

procedure AbrirQueryLista;
begin
  DMTabelaPrecoApto.fdqryLISTA_TABELA_APTO.Close;
  DMTabelaPrecoApto.fdqryLISTA_TABELA_APTO.ParamByName('tpa_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMTabelaPrecoApto.fdqryLISTA_TABELA_APTO.Open();
end;

procedure FecharQueryLista;
begin
  DMTabelaPrecoApto.fdqryLISTA_TABELA_APTO.Close;
  if (DMTabelaPrecoApto.fdtrnsTabPrecoApto.Active) then
    DMTabelaPrecoApto.fdtrnsTabPrecoApto.Commit;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMTabelaPrecoApto.fdqryTB_TABELA_APTO.Close;
  DMTabelaPrecoApto.fdqryTB_TABELA_APTO.ParamByName('tpa_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMTabelaPrecoApto.fdqryTB_TABELA_APTO.ParamByName('tpa_id').AsInteger := pAbertura.pInteger01;
  DMTabelaPrecoApto.fdqryTB_TABELA_APTO.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vMarcaID, vMarcaNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vMarcaID := DMTabelaPrecoApto.fdqryTB_TABELA_APTOTPA_ID.AsString;
    vMarcaNome := DMTabelaPrecoApto.fdqryTB_TABELA_APTOTPA_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMTabelaPrecoApto.fdqryTB_TABELA_APTO.State in [dsEdit, dsInsert]) then
        DMTabelaPrecoApto.fdqryTB_TABELA_APTO.Post;
    end
    else
    if (Acao = 'E') then
      DMTabelaPrecoApto.fdqryTB_TABELA_APTO.Delete;

    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMTabelaPrecoApto.fdqryTB_TABELA_APTO;
      UClassAuditoria.AuditarQuery('TB_TABELA_APTO',
                                   'TAB PRECO APTO',
                                   vMarcaID,
                                   vMarcaNome,
                                   Acao,
                                   getNow,
                                   QryAnterior,
                                   QryNovo,
                                   DMTabelaPrecoApto.fdtrnsTabPrecoApto,
                                   TGlobal.GetInstance.UsuId);
    end;
    if (DMTabelaPrecoApto.fdtrnsTabPrecoApto.Active) then
      DMTabelaPrecoApto.fdtrnsTabPrecoApto.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMTabelaPrecoApto.fdqryTB_TABELA_APTO.State in [dsEdit]) then
      DMTabelaPrecoApto.fdqryTB_TABELA_APTO.Cancel;
    if (DMTabelaPrecoApto.fdtrnsTabPrecoApto.Active) then
      DMTabelaPrecoApto.fdtrnsTabPrecoApto.Rollback;
  end;
  DMTabelaPrecoApto.fdqryTB_TABELA_APTO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMTabelaPrecoApto.fdtrnsTabPrecoApto.StartTransaction;
  DMTabelaPrecoApto.fdqryTB_TABELA_APTO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMTabelaPrecoApto.fdqryTB_TABELA_APTO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMTabelaPrecoApto.fdqryTB_TABELA_APTOTPA_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMTabelaPrecoApto.fdqryTB_TABELA_APTOTPA_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_TABELA_PRECO_APTO');

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMTabelaPrecoApto.fdtrnsTabPrecoApto;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMTabelaPrecoApto.fdqryTB_TABELA_APTO.SQL.Text;
    QryAnterior.ParamByName('tpa_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('tpa_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMTabelaPrecoApto.fdqryTB_TABELA_APTO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaDadosTabelaPrecoApto(pTipoAp, pLotacao: Integer): TTabelaPrecoApto;
var
  Query: TFDQuery;
  vTabelaApto: TTabelaPrecoApto;
begin
  vTabelaApto := TTabelaPrecoApto.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMTabelaPrecoApto.fdtrnsTabPrecoApto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                    ');
    Query.SQL.Add('    tb_tabela_preco_apto.tpa_empresa,                      ');
    Query.SQL.Add('    tb_tabela_preco_apto.tpa_qtde_hospedes,                ');
    Query.SQL.Add('    tb_tabela_preco_apto.tpa_valor                         ');
    Query.SQL.Add('from tb_tabela_preco_apto                                  ');
    Query.SQL.Add('where                                                      ');
    Query.SQL.Add('      (tb_tabela_preco_apto.tpa_empresa = :tpa_empresa)    ');
    Query.SQL.Add('   and                                                     ');
    Query.SQL.Add('      (tb_tabela_preco_apto.tpa_apto = :tpa_id)            ');
    Query.SQL.Add('   and                                                     ');
    Query.SQL.Add('      (tb_tabela_preco_apto.tpa_qtde_hospedes = :tpa_qtde) ');

    Query.ParamByName('tpa_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('tpa_apto').AsInteger      := pTipoAp;
    Query.ParamByName('tpa_qtde').AsInteger      := pLotacao;
    Query.Open;
    if (Query.RecordCount > 0) then
      vTabelaApto.TabelaValor := Query.FieldByName('tpa_valor').AsCurrency
    else
      vTabelaApto.TabelaApto := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vTabelaApto;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMTabelaPrecoApto.fdqryLISTA_TABELA_APTO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMTabelaPrecoApto.fdqryLISTA_TABELA_APTO);
  DMTabelaPrecoApto.fdqryLISTA_TABELA_APTO.SQL.Clear;
  DMTabelaPrecoApto.fdqryLISTA_TABELA_APTO.SQL.Add(SqlPadrao);
  DMTabelaPrecoApto.fdqryLISTA_TABELA_APTO.SQL.Add(' where (tb_tabela_preco_apto.tpa_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  if (pValor <> EmptyStr) then
    DMTabelaPrecoApto.fdqryLISTA_TABELA_APTO.SQL.Add(' and (UPPER(' + pCampo + ') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%' + pValor, pValor))+ '%') + ')');
  DMTabelaPrecoApto.fdqryLISTA_TABELA_APTO.SQL.Add(' order by tb_tabela_preco_apto.tpa_descricao');
//  DMTabelaPrecoApto.fdqryLISTA_TABELA_APTO.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');
  DMTabelaPrecoApto.fdqryLISTA_TABELA_APTO.Open();
end;

function RetornaQueryPesquisa(pTipo, pLotacao: integer): TFDQuery;
begin
  if (pLotacao = 0) then
    pLotacao := 1;

  DMTabelaPrecoApto.fdqryPESQUISA_TAB_PRECO.Close;
  DMTabelaPrecoApto.fdqryPESQUISA_TAB_PRECO.ParamByName('tpa_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMTabelaPrecoApto.fdqryPESQUISA_TAB_PRECO.ParamByName('tpa_tipo_ap').AsInteger := pTipo;
  DMTabelaPrecoApto.fdqryPESQUISA_TAB_PRECO.ParamByName('tpa_qtde').AsInteger := pLotacao;
  Result := DMTabelaPrecoApto.fdqryPESQUISA_TAB_PRECO;
end;
end.
