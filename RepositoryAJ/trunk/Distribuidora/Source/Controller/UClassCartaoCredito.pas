unit UClassCartaoCredito;

interface

uses UClassGlobal, UDMBase, DB, FireDAC.Comp.Client, SysUtils, System.Classes, DateUtils, Controls, JvDBComboBox, StrUtils;

Type
  TCartaoCredito = Class
  Protected
    FCcId            : Integer;
    FCcStatus        : string;
    FCcDescricao     : string;
    FCcIntegracao    : Integer;
    FCcPlanoContas   : Integer;
    FCcContaDespesa   : Integer;
    FCcCNPJ          : string;
    FCcBandeira      : string;
  Published
    property CcId            : Integer read FCcId          write FCcId;
    property CcStatus        : string  read FCcStatus      write FCcStatus;
    property CcDescricao     : string  read FCcDescricao   write FCcDescricao;
    property CcIntegracao    : Integer read FCcIntegracao  write FCcIntegracao;
    property CcPlanoContas    : Integer read FCcPlanoContas  write FCcPlanoContas;
    property CcContaDespesa    : Integer read FCcContaDespesa write FCcContaDespesa;
    property CcCNPJ          : string  read FCcCNPJ        write FCcCNPJ;
    property CcBandeira      : string  read FCcBandeira    write FCcBandeira;
  End;

  procedure AbrirQueryLista;
  procedure FecharQueryLista;
  procedure AbrirQueryPesquisa;
  procedure FecharQueryPesquisa;
  procedure AbrirQuerysLookup(pAcao: string);
  procedure FecharQueryLookup();
  procedure FiltrarQuery(pFiltro: String = ''; pOrder: String = '');
  procedure AbrirQuery(pAbertura: TParametro);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  function RetornarDadosCartaoCredito(pCartaoCredito: integer; pCNPJ: String = ''): TCartaoCredito;
  procedure GerarParcelasCartao(pDoc: string; pParcelas, pDias, pDiaVecto: integer; pValor: Currency);

  // Taxas
  procedure AbrirListaTaxa(pAbertura: TParametro);
  procedure FecharListaTaxa;
  procedure AbrirQueryTaxa(pAbertura: TParametro);
  function SequencialTaxaCartao(pCartao: integer; pTransacao: TFDTransaction): Integer;
  function ProximaParcelaCartao(pCartao: integer; pTransacao: TFDTransaction): Integer;
  procedure IniciarCadastroTaxa(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastroTaxa(Botao, Acao: string);
  procedure ExcluirTaxasCartaoCredito(pCartao: Integer);
  function RetornarTxCartao(pCartao, pParcelas: integer; pTipo: string; pBandeira:String ; pTransacao: TFDTransaction): Currency;
  function RetornarCodigoBandeira(const pNomeBandeira: String): String;


  var
    QryAnterior, QryNovo: TFDQuery;
    QryAnteriorTx, QryNovoTx: TFDQuery;

implementation

uses UDMCartaoCredito, UClassPlanoContas, UClassAuditoria, UClassRecebimento,
  UClassPessoa, UClassCartaoCreditoPlanilha, UClassCartaoCreditoEstabelec,
  UClassBandeiraCartao;

procedure AbrirQueryLista;
begin
  DMCartaoCredito.fdqryLISTA_CARTAO_CREDITO.Close;
  DMCartaoCredito.fdqryLISTA_CARTAO_CREDITO.Open();
end;

procedure FecharQueryLista;
begin
  DMCartaoCredito.fdqryLISTA_CARTAO_CREDITO.Close;
end;

procedure AbrirQueryPesquisa;
begin
  DMCartaoCredito.fdqryPESQUISA_CARTAO_CREDITO.Close;
  DMCartaoCredito.fdqryPESQUISA_CARTAO_CREDITO.Open();
end;

procedure FecharQueryPesquisa;
begin
  DMCartaoCredito.fdqryPESQUISA_CARTAO_CREDITO.Close;
end;

procedure AbrirQuerysLookup(pAcao: string);
begin
  UClassPlanoContas.AbrirQueryPesquisa('', 'S');
  UClassPessoa.AbrirQueryPesquisa(pAcao);
  TBandeiraCartao.AbrirPesquisaBandeira;
end;

procedure FecharQueryLookup();
begin
  UClassPlanoContas.FecharQueryPesquisa;
  UClassPessoa.FecharQueryPesquisa;
  TBandeiraCartao.FecharPesquisaBandeira;
end;

procedure FiltrarQuery(pFiltro: String = ''; pOrder: String = '');
var
  SqlPadrao: String;
begin
  DMCartaoCredito.fdqryLISTA_CARTAO_CREDITO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMCartaoCredito.fdqryLISTA_CARTAO_CREDITO.SQL);
  DMCartaoCredito.fdqryLISTA_CARTAO_CREDITO.SQL.Clear;
  DMCartaoCredito.fdqryLISTA_CARTAO_CREDITO.SQL.Add(SqlPadrao);

  if (pFiltro <> EmptyStr) then
    DMCartaoCredito.fdqryLISTA_CARTAO_CREDITO.SQL.Add(' where (' + pFiltro + ')');

  if (pOrder <> EmptyStr) then
    DMCartaoCredito.fdqryLISTA_CARTAO_CREDITO.SQL.Add(pOrder)
  else
    DMCartaoCredito.fdqryLISTA_CARTAO_CREDITO.SQL.Add(' order by tb_cartao_credito.cc_descricao');

  DMCartaoCredito.fdqryLISTA_CARTAO_CREDITO.Open();
end;


procedure AbrirQuery(pAbertura: TParametro);
begin
  DMCartaoCredito.fdqryTB_CARTAO_CREDITO.Close;
  DMCartaoCredito.fdqryTB_CARTAO_CREDITO.ParamByName('cc_id').AsInteger := pAbertura.pInteger01;
  DMCartaoCredito.fdqryTB_CARTAO_CREDITO.Open;

  AbrirListaTaxa(pAbertura);

  TCartaoCreditoEstabelec.AbrirQueryLista(pAbertura);
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMCartaoCredito.fdtrnsCartaoCredito.StartTransaction;
  DMCartaoCredito.fdqryTB_CARTAO_CREDITO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMCartaoCredito.fdqryTB_CARTAO_CREDITO.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMCartaoCredito.fdqryTB_CARTAO_CREDITOCC_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_CARTAO_CREDITO', False);
    pAbertura.pInteger01 := DMCartaoCredito.fdqryTB_CARTAO_CREDITOCC_ID.AsInteger;
    DMCartaoCredito.fdqryTB_CARTAO_CREDITOCC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    // 4 - Preecher os campos chave
    DMCartaoCredito.fdqryTB_CARTAO_CREDITOCC_STATUS.AsString := 'A';

    DMCartaoCredito.fdqryTB_CARTAO_CREDITO.Post;
    AbrirQuery(pAbertura);
    DMCartaoCredito.fdqryTB_CARTAO_CREDITO.Edit;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMCartaoCredito.fdtrnsCartaoCredito;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMCartaoCredito.fdqryTB_CARTAO_CREDITO.SQL.Text;
    QryAnterior.ParamByName('cc_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

     // 2 - Colocar o dataset em modo de edição
    DMCartaoCredito.fdqryTB_CARTAO_CREDITO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;

  TCartaoCreditoPlanilha.IniciarCadastro(Acao, pAbertura);
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vID, vClienteNome: string; // Variavel para armazenar ID e Nome para Auditoria
  vEsp: Integer;
begin
  // Finalizar conf planilha
  TCartaoCreditoPlanilha.FinalizarCadastro(Botao, Acao);

  vEsp := DMCartaoCredito.fdqryTB_CARTAO_CREDITOCC_ID.AsInteger;
  if (Botao = 'CON') then
  begin
    vID := DMCartaoCredito.fdqryTB_CARTAO_CREDITOCC_ID.AsString;
    vClienteNome := DMCartaoCredito.fdqryTB_CARTAO_CREDITOCC_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMCartaoCredito.fdqryTB_CARTAO_CREDITO.State in [dsEdit, dsInsert]) then
        DMCartaoCredito.fdqryTB_CARTAO_CREDITO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      UclassCartaoCredito.ExcluirTaxasCartaoCredito(DMCartaoCredito.fdqryTB_CARTAO_CREDITOCC_ID.AsInteger);
      DMCartaoCredito.fdqryTB_CARTAO_CREDITO.Delete;
    end;

    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMCartaoCredito.fdqryTB_CARTAO_CREDITO;
      UClassAuditoria.AuditarQuery('TB_CARTAO_CREDITO', 'CARTAO CREDITO', vID, vClienteNome, Acao, getNow, QryAnterior, QryNovo, DMCartaoCredito.fdtrnsCartaoCredito, TGlobal.GetInstance.UsuId);
    end;

    // Comitar
    if (DMCartaoCredito.fdtrnsCartaoCredito.Active) then
      DMCartaoCredito.fdtrnsCartaoCredito.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMCartaoCredito.fdqryTB_CARTAO_CREDITO.State in [dsEdit]) then
      DMCartaoCredito.fdqryTB_CARTAO_CREDITO.Cancel;
    if (DMCartaoCredito.fdtrnsCartaoCredito.Active) then
      DMCartaoCredito.fdtrnsCartaoCredito.Rollback;
    if (Acao = 'I') then
      TGlobal.GetInstance.DeletarID('TB_CARTAO_CREDITO', vEsp, False);
  end;
  TCartaoCreditoEstabelec.FecharQueryLista;
  FecharListaTaxa;
  // Fechar Querys Financeiro
  DMCartaoCredito.fdqryTB_CARTAO_CREDITO.Close;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

function RetornarDadosCartaoCredito(pCartaoCredito: integer; pCNPJ: String = ''): TCartaoCredito;
var
  Query: TFDQuery;
  vCartaoCredito: TCartaoCredito;
begin
  vCartaoCredito := TCartaoCredito.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCartaoCredito.fdtrnsCartaoCredito;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                               ');
    Query.SQL.Add('     tb_cartao_credito.cc_id,         ');
    Query.SQL.Add('     tb_cartao_credito.cc_empresa,    ');
    Query.SQL.Add('     tb_cartao_credito.cc_integracao, ');
    Query.SQL.Add('     tb_cartao_credito.cc_plano_contas, ');
    Query.SQL.Add('     tb_cartao_credito.cc_conta_despesa, ');
    Query.SQL.Add('     tb_cartao_credito.cc_cnpj,       ');
    Query.SQL.Add('     tb_cartao_credito.cc_bandeira,   ');
    Query.SQL.Add('     tb_cartao_credito.cc_status,     ');
    Query.SQL.Add('     tb_cartao_credito.cc_descricao   ');
    Query.SQL.Add(' from tb_cartao_credito               ');
    Query.SQL.Add(' where                                ');
    if (pCartaoCredito > 0) then
      Query.SQL.Add('      (tb_cartao_credito.cc_id = :cc_id) ')
    else
    if (pCNPJ <> '') then
      Query.SQL.Add('      (tb_cartao_credito.cc_cnpj = :cc_cnpj) ');

    if (pCartaoCredito > 0) then
      Query.ParamByName('cc_id').AsInteger := pCartaoCredito
    else
    if (pCNPJ <> '') then
      Query.ParamByName('cc_cnpj').AsString := pCNPJ;

    Query.Open;
    vCartaoCredito.CcId         := Query.FieldByName('cc_id').AsInteger;
    vCartaoCredito.CcStatus     := Query.FieldByName('cc_status').AsString;
    vCartaoCredito.CcDescricao  := Query.FieldByName('cc_descricao').AsString;
    vCartaoCredito.CcPlanoContas := Query.FieldByName('cc_plano_contas').AsInteger;
    vCartaoCredito.CcContaDespesa := Query.FieldByName('cc_conta_despesa').AsInteger;
    vCartaoCredito.CcIntegracao := Query.FieldByName('cc_integracao').AsInteger;
    vCartaoCredito.CcCNPJ       := Query.FieldByName('cc_cnpj').AsString;
    vCartaoCredito.CcBandeira   := Query.FieldByName('cc_bandeira').AsString;
    Query.Close;

    Result := vCartaoCredito;
  finally
    FreeAndNil(Query);
  end;
end;

procedure GerarParcelasCartao(pDoc: string; pParcelas, pDias, pDiaVecto: integer; pValor: Currency);
var
  vValorParcelar, vValorParcelado: Currency;
  I, vDias: Integer;
begin
  DMCartaoCredito.fdmtbRECEBIMENTO.Open;
  DMCartaoCredito.fdmtbRECEBIMENTO.EmptyDataSet;
// Multiplica por -1 pois o restante é a diferença negativa, a diferença qdo positiva gera crédito
  vValorParcelar := pValor;

  vValorParcelado := 0;
  vDias := 0;
  for I := 1 to pParcelas do
  begin
    vDias := vDias + pDias;
    DMCartaoCredito.fdmtbRECEBIMENTO.Insert;
    DMCartaoCredito.fdmtbRECEBIMENTOREC_SEQ.AsInteger := I;
    DMCartaoCredito.fdmtbRECEBIMENTOREC_DOCUMENTO.AsString := pDoc;
    DMCartaoCredito.fdmtbRECEBIMENTOREC_DIAS.AsInteger := vDias;

    if (pParcelas > 1) and (pDias = 0) then
    begin
      DMCartaoCredito.fdmtbRECEBIMENTOREC_DT_VENCIMENTO.AsDateTime := IncMonth(getDate, I);
    end
    else
      DMCartaoCredito.fdmtbRECEBIMENTOREC_DT_VENCIMENTO.AsDateTime := getDate + vDias;

    if (pDiaVecto > 0) then
      begin
         if (pDiaVecto >= 30) and (MonthOf(getDate) = 2) then
           DMCartaoCredito.fdmtbRECEBIMENTOREC_DT_VENCIMENTO.AsDateTime := EncodeDate(YearOf(DMCartaoCredito.fdmtbRECEBIMENTOREC_DT_VENCIMENTO.AsDateTime), MonthOf(DMCartaoCredito.fdmtbRECEBIMENTOREC_DT_VENCIMENTO.AsDateTime), 28)
         else
           DMCartaoCredito.fdmtbRECEBIMENTOREC_DT_VENCIMENTO.AsDateTime := EncodeDate(YearOf(DMCartaoCredito.fdmtbRECEBIMENTOREC_DT_VENCIMENTO.AsDateTime), MonthOf(DMCartaoCredito.fdmtbRECEBIMENTOREC_DT_VENCIMENTO.AsDateTime), pDiaVecto);
      end;

    // Se for a ultima parcela recebe o restante
    if (I = pParcelas) then
      DMCartaoCredito.fdmtbRECEBIMENTOREC_VALOR.AsCurrency := vValorParcelar - vValorParcelado
    else
      DMCartaoCredito.fdmtbRECEBIMENTOREC_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((vValorParcelar / pParcelas), 2);

    vValorParcelado := vValorParcelado + DMCartaoCredito.fdmtbRECEBIMENTOREC_VALOR.AsCurrency;

    DMCartaoCredito.fdmtbRECEBIMENTO.Post;
  end;
end;

// Taxas
procedure AbrirListaTaxa(pAbertura: TParametro);
begin
  DMCartaoCredito.fdqryLISTA_CARTAO_CREDITO_TX.Close;
  DMCartaoCredito.fdqryLISTA_CARTAO_CREDITO_TX.ParamByName('ctx_cartao').AsInteger := pAbertura.pInteger01;
  DMCartaoCredito.fdqryLISTA_CARTAO_CREDITO_TX.Open();
end;

procedure FecharListaTaxa;
begin
  DMCartaoCredito.fdqryLISTA_CARTAO_CREDITO_TX.Close;
end;

procedure AbrirQueryTaxa(pAbertura: TParametro);
begin
  DMCartaoCredito.fdqryTB_CARTAO_CREDITO_TX.Close;
  DMCartaoCredito.fdqryTB_CARTAO_CREDITO_TX.ParamByName('ctx_cartao').AsInteger := pAbertura.pInteger01;
  DMCartaoCredito.fdqryTB_CARTAO_CREDITO_TX.ParamByName('ctx_seq').AsInteger    := pAbertura.pInteger02;
  DMCartaoCredito.fdqryTB_CARTAO_CREDITO_TX.Open();
end;

function SequencialTaxaCartao(pCartao: integer; pTransacao: TFDTransaction): Integer;
var
  Query: TFDQuery;
  proximo_id: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_cartao_credito_tx.ctx_seq), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_cartao_credito_tx                                            ');
    Query.SQL.Add('where                                                                ');
    Query.SQL.Add('  (tb_cartao_credito_tx.ctx_cartao = :ctx_cartao)                    ');
    Query.ParamByName('ctx_cartao').AsInteger := pCartao;
    Query.Open;
    proximo_id := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

function ProximaParcelaCartao(pCartao: integer; pTransacao: TFDTransaction): Integer;
var
  Query: TFDQuery;
  proximo_id: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_cartao_credito_tx.ctx_parcela_fim), 0) + 1 parcela ');
    Query.SQL.Add('from tb_cartao_credito_tx                                            ');
    Query.SQL.Add('where                                                                ');
    Query.SQL.Add('  (tb_cartao_credito_tx.ctx_cartao = :ctx_cartao)                    ');
    Query.ParamByName('ctx_cartao').AsInteger := pCartao;
    Query.Open;
    proximo_id := Query.FieldByName('parcela').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

procedure IniciarCadastroTaxa(Acao: string; pAbertura: TParametro);
begin
  DMCartaoCredito.fdqryTB_CARTAO_CREDITO_TX.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQueryTaxa(pAbertura);

    // 2 - Incluir o novo registro
    DMCartaoCredito.fdqryTB_CARTAO_CREDITO_TX.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMCartaoCredito.fdqryTB_CARTAO_CREDITO_TXCTX_CARTAO.AsInteger := pAbertura.pInteger01;
    DMCartaoCredito.fdqryTB_CARTAO_CREDITO_TXCTX_SEQ.AsInteger := SequencialTaxaCartao(DMCartaoCredito.fdqryTB_CARTAO_CREDITO_TXCTX_CARTAO.AsInteger, DMCartaoCredito.fdtrnsCartaoCredito);
    DMCartaoCredito.fdqryTB_CARTAO_CREDITO_TXCTX_BANDEIRA.AsString := pAbertura.pString01;
    DMCartaoCredito.fdqryTB_CARTAO_CREDITO_TXCTX_TX_DEBITO.AsCurrency := 0;
    DMCartaoCredito.fdqryTB_CARTAO_CREDITO_TXCTX_TX_CREDITO.AsCurrency := 0;
    DMCartaoCredito.fdqryTB_CARTAO_CREDITO_TXCTX_PARCELA_INI.AsInteger := ProximaParcelaCartao(DMCartaoCredito.fdqryTB_CARTAO_CREDITO_TXCTX_CARTAO.AsInteger, DMCartaoCredito.fdtrnsCartaoCredito);
    DMCartaoCredito.fdqryTB_CARTAO_CREDITO_TXCTX_PARCELA_FIM.AsInteger := DMCartaoCredito.fdqryTB_CARTAO_CREDITO_TXCTX_PARCELA_INI.AsInteger;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryTaxa(pAbertura);

    // Copiar Query para Auditar
    QryAnteriorTx := TFDQuery.Create(nil);
    QryAnteriorTx.Connection := DMBase.fdconBase;
    QryAnteriorTx.Transaction := DMCartaoCredito.fdtrnsCartaoCredito;
    QryAnteriorTx.Close;
    QryAnteriorTx.SQL.Clear;
    QryAnteriorTx.SQL.Text := DMCartaoCredito.fdqryTB_CARTAO_CREDITO_TX.SQL.Text;
    QryAnteriorTx.ParamByName('ctx_cartao').AsInteger := pAbertura.pInteger01;
    QryAnteriorTx.Open;

     // 2 - Colocar o dataset em modo de edição
    DMCartaoCredito.fdqryTB_CARTAO_CREDITO_TX.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryTaxa(pAbertura);
  end;
end;

procedure FinalizarCadastroTaxa(Botao, Acao: string);
var
  vComposicao: string;
begin
  vComposicao := 'Parcela Inicial: ' + DMCartaoCredito.fdqryTB_CARTAO_CREDITO_TXCTX_PARCELA_INI.AsString + ' Final: ' + DMCartaoCredito.fdqryTB_CARTAO_CREDITO_TXCTX_PARCELA_FIM.AsString;
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMCartaoCredito.fdqryTB_CARTAO_CREDITO_TX.State in [dsInsert, dsEdit]) then
        DMCartaoCredito.fdqryTB_CARTAO_CREDITO_TX.Post;
    end
    else
    if (Acao = 'E') then
    begin
     // Deletar  Unidade
      if (DMCartaoCredito.fdqryTB_CARTAO_CREDITO_TX.Active) then
        DMCartaoCredito.fdqryTB_CARTAO_CREDITO_TX.Delete;
    end;
     if (Acao <> 'V') then
    begin
      QryNovoTx := DMCartaoCredito.fdqryTB_CARTAO_CREDITO_TX;
      UClassAuditoria.AuditarQuery('TB_CARTAO_CREDITO', 'TAXA CARTAO', DMCartaoCredito.fdqryTB_CARTAO_CREDITO_TXCTX_CARTAO.AsString, vComposicao, Acao, getNow, QryAnteriorTx, QryNovoTx, DMCartaoCredito.fdtrnsCartaoCredito, TGlobal.GetInstance.UsuId);
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMCartaoCredito.fdqryTB_CARTAO_CREDITO_TX.State in [dsEdit, dsInsert]) then
      DMCartaoCredito.fdqryTB_CARTAO_CREDITO_TX.Cancel;
  end;
  DMCartaoCredito.fdqryTB_CARTAO_CREDITO_TX.Close;
end;

procedure ExcluirTaxasCartaoCredito(pCartao: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCartaoCredito.fdtrnsCartaoCredito;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_CARTAO_CREDITO_TX ');
    Query.SQL.Add(' where                            ');
    Query.SQL.Add('      (CTX_CARTAO = :CTX_CARTAO)  ');

    Query.ParamByName('CTX_CARTAO').AsInteger := pCartao;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornarTxCartao(pCartao, pParcelas: integer; pTipo: string; pBandeira: String;  pTransacao: TFDTransaction): Currency;
var
  Query: TFDQuery;
  vTaxa: Currency;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;


    Query.SQL.Add('  select first 1                                                                                       ');
    if (pTipo = 'CD') then
      Query.SQL.Add('      coalesce(tb_cartao_credito_tx.ctx_tx_debito, 0) as tx                                          ')
    else
    if (pTipo = 'CC') then
      Query.SQL.Add('      coalesce(tb_cartao_credito_tx.ctx_tx_credito, 0) as tx                                         ');
    Query.SQL.Add('  from tb_cartao_credito_tx                                                                            ');
    Query.SQL.Add('  where                                                                                                ');
    Query.SQL.Add('     (                                                                                                 ');
    Query.SQL.Add('        (tb_cartao_credito_tx.ctx_cartao = :cartao)                                                    ');
    Query.SQL.Add('     and                                                                                               ');
    Query.SQL.Add('        (:parcelas between tb_cartao_credito_tx.ctx_parcela_ini and tb_cartao_credito_tx.ctx_parcela_fim) ');
    if pBandeira <> '' then
    begin
      Query.SQL.Add('     and                                                                                               ');
      Query.SQL.Add('        ((tb_cartao_credito_tx.ctx_bandeira = :bandeira) or ');
      Query.SQL.Add('        (tb_cartao_credito_tx.ctx_bandeira is null)) ');
    end;

    Query.SQL.Add('     )                                                                                                  ');

    Query.SQL.Add('  order by tb_cartao_credito_tx.ctx_parcela_ini, tb_cartao_credito_tx.ctx_seq, tb_cartao_credito_tx.ctx_bandeira desc  ');

    Query.ParamByName('cartao').AsInteger := pCartao;
    Query.ParamByName('parcelas').AsInteger := pParcelas;

    if pBandeira <> '' then
      Query.ParamByName('bandeira').AsString := pBandeira;

    Query.open;
    vTaxa := Query.FieldByName('tx').AsCurrency;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vTaxa;
end;

function RetornarCodigoBandeira(const pNomeBandeira: String): String;
//01=Visa
//02=Mastercard
//03=American Express
//04=Sorocred
//05=Diners Club
//06=Elo
//07=Hipercard
//08=Aura

begin
  if Pos('VISA', UpperCase(pNomeBandeira)) > 0 then
    Result := '01'
  else
  if Pos('MASTERCARD', UpperCase(pNomeBandeira)) > 0 then
    Result := '02'
  else
  if Pos('MAESTRO', UpperCase(pNomeBandeira)) > 0 then
    Result := '02'
  else
  if Pos('AMEX', UpperCase(pNomeBandeira)) > 0 then
    Result := '03'
  else
  if Pos('AMERICAN', UpperCase(pNomeBandeira)) > 0 then
    Result := '03'
  else
  if Pos('DINERS', UpperCase(pNomeBandeira)) > 0 then
    Result := '05'
  else
  if Pos('ELO', UpperCase(pNomeBandeira)) > 0 then
    Result := '06'
  else
  if Pos('HIPER', UpperCase(pNomeBandeira)) > 0 then
    Result := '07'
  else
  if Pos('AURA', UpperCase(pNomeBandeira)) > 0 then
    Result := '08'
  else
  if Pos('CABAL', UpperCase(pNomeBandeira)) > 0 then
    Result := '09'
  else
  if Pos('ALELO', UpperCase(pNomeBandeira)) > 0 then
    Result := '10'
  else
  if Pos('BANES CARD', UpperCase(pNomeBandeira)) > 0 then
    Result := '11'
  else
  if Pos('CALCARD', UpperCase(pNomeBandeira)) > 0 then
    Result := '12'
  else
  if Pos('CREDZ', UpperCase(pNomeBandeira)) > 0 then
    Result := '13'
  else
  if Pos('DISCOVER', UpperCase(pNomeBandeira)) > 0 then
    Result := '14'
  else
  if Pos('GOOCARD', UpperCase(pNomeBandeira)) > 0 then
    Result := '15'
  else
  if Pos('GREENCARD', UpperCase(pNomeBandeira)) > 0 then
    Result := '16'
  else
  if Pos('HIPER', UpperCase(pNomeBandeira)) > 0 then
    Result := '17'
  else
  if Pos('JCB', UpperCase(pNomeBandeira)) > 0 then
    Result := '18'
  else
  if Pos('MAIS', UpperCase(pNomeBandeira)) > 0 then
    Result := '19'
  else
  if Pos('MAXVAN', UpperCase(pNomeBandeira)) > 0 then
    Result := '20'
  else
  if Pos('POLICARD', UpperCase(pNomeBandeira)) > 0 then
    Result := '21'
  else
  if Pos('REDECOMPRAS', UpperCase(pNomeBandeira)) > 0 then
    Result := '22'
  else
  if Pos('SODEXO', UpperCase(pNomeBandeira)) > 0 then
    Result := '23'
  else
  if Pos('VALECARD', UpperCase(pNomeBandeira)) > 0 then
    Result := '24'
  else
  if Pos('VEROCHEQUE', UpperCase(pNomeBandeira)) > 0 then
    Result := '25'
  else
  if Pos('VR', UpperCase(pNomeBandeira)) > 0 then
    Result := '26'
  else
  if Pos('TICKET', UpperCase(pNomeBandeira)) > 0 then
    Result := '27'
  else
    Result := '99';
end;

end.
