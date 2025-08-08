unit UClassFormaPagto;

interface

uses UClassGlobal, UDMFormaPagto, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TFormaPagto = Class
  Protected
    FFpgId:                 Integer;
    FFpgStatus:             string;
    FFpgDescricao:          string;
    FFpgDescricaoResumida:  string;
    FFpgEntrada:            string;
    FFpgTaxaCartao:         Currency;
    FFpgNrParcelas:         integer;
    FFpgAcrecDesc:          string;
    FFpgValorAcresDesc:     Currency;
    FFpgAjustar:            string;
    FFpgAjuste:             Currency;
    FFpgNotaFiscal:         string;
    FFpgExportar:           string;
    FFpgAplicarAcresDesc:   string;
    FFpgValorMinimo:        Currency;
    FFpgAplicarDespesa:     String;
    FFpgValorDespesa:       Currency;
    FFpgValorPedidoDespesa: Currency;
    FFpgEspecieMoeda:        string;

  Published
    property FpgId                 : Integer     read FFpgId                   write FFpgId;
    property FpgStatus             : string      read FFpgStatus               write FFpgStatus;
    property FpgDescricao          : string      read FFpgDescricao            write FFpgDescricao;
    property FpgDescricaoResumida  : string      read FFpgDescricaoResumida    write FFpgDescricaoResumida;
    property FpgNrParcelas         : integer     read FFpgNrParcelas           write FFpgNrParcelas;
    property FpgTaxaCartao         : Currency    read FFpgTaxaCartao           write FFpgTaxaCartao;
    property FpgEntrada            : string      read FFpgEntrada              write FFpgEntrada;
    property FpgExportar           : string      read FFpgExportar             write FFpgExportar;
    property FpgAcrecDesc          : string      read FFpgAcrecDesc            write FFpgAcrecDesc;
    property FpgValorAcresDesc     : Currency    read FFpgValorAcresDesc       write FFpgValorAcresDesc;
    property FpgAjustar            : string      read FFpgAjustar              write FFpgAjustar;
    property FpgAjuste             : Currency    read FFpgAjuste               write FFpgAjuste;
    property FpgNotaFiscal         : string      read FFpgNotaFiscal           write FFpgNotaFiscal;
    property FpgAplicarAcresDesc   : string      read FFpgAplicarAcresDesc     write FFpgAplicarAcresDesc;
    property FpgValorMinimo        : Currency    read FFpgValorMinimo          write FFpgValorMinimo;
    property FpgAplicarDespesa     : string      read FFpgAplicarDespesa       write FFpgAplicarDespesa;
    property FpgValorDespesa       : Currency    read FFpgValorDespesa         write FFpgValorDespesa;
    property FpgValorPedidoDespesa : Currency    read FFpgValorPedidoDespesa   write FFpgValorPedidoDespesa;
    property FpgEspecieMoeda       : string      read FFpgEspecieMoeda         write FFpgEspecieMoeda;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornarDadosFormaPagto(pFormaPagto: Integer): TFormaPagto;
  function RetornarQueryPesquisa(pTipo: string = 'NFE'): TFDQuery;
  procedure AbrirQueryPesquisa();
  procedure FecharQueryPesquisa();

  // Parcelas
  procedure AbrirQueryListaParcelas(pFormaPagto: integer);
  procedure FecharQueryListaParcelas();
  procedure IncluirParcela(pFormaPagto, pPrazoDias: integer; pEspecieMoeda: string);
  procedure ExcluirParcelas(pFormaPagto: integer);
  function SequencialFormaPagtoParcelas(pRecebimento: integer): Integer;
  procedure GerarParcelas(pFormaPagto, pNrParcelas, pIntervaloDias: integer; pEntrada, pEspecieMoeda: String);
  function MontarDescricaoResumida(): String;

  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa;

procedure AbrirQueryPesquisa;
//begin
//  DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.Close;
//  DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.ParamByName('fpg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//  DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.Open();
var
  SqlPadrao: String;
begin
  DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO);
  DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.SQL.Clear;
  DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.SQL.Add(SqlPadrao);
  DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.SQL.Add(' where ( tb_forma_pagto.fpg_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.SQL.Add(' and (tb_forma_pagto.fpg_status = ''A'')   ');
//
//  if (pTipo = 'NFE') then
//    DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.SQL.Add(' and (coalesce(tb_forma_pagto.fpg_usar_nfce, ''N'') = ''N'')   ');
//
//  if (pTipo = 'NFCE') then
//    DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.SQL.Add(' and (coalesce(tb_forma_pagto.fpg_usar_nfce, ''N'') = ''S'')   ');
//
//  DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.SQL.Add(' order by tb_forma_pagto.fpg_descricao ');
  DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.Open
//  Result := DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO;

end;

procedure FecharQueryPesquisa;
begin
  DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.Close;
  if (DMFormaPagto.fdtrnsFormaPagto.Active) then
    DMFormaPagto.fdtrnsFormaPagto.Commit;
end;

procedure AbrirQueryLista;
begin
  DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.Close;
  DMFormaPagto.fdqryLISTA_FORMA_PAGTO.ParamByName('fpg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFormaPagto.fdqryLISTA_FORMA_PAGTO.Open();
end;

procedure FecharQueryLista;
begin
  DMFormaPagto.fdqryLISTA_FORMA_PAGTO.Close;
  if (DMFormaPagto.fdtrnsFormaPagto.Active) then
    DMFormaPagto.fdtrnsFormaPagto.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMFormaPagto.fdqryLISTA_FORMA_PAGTO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMFormaPagto.fdqryLISTA_FORMA_PAGTO);
  DMFormaPagto.fdqryLISTA_FORMA_PAGTO.SQL.Clear;
  DMFormaPagto.fdqryLISTA_FORMA_PAGTO.SQL.Add(SqlPadrao);
  DMFormaPagto.fdqryLISTA_FORMA_PAGTO.SQL.Add(' where ( tb_forma_pagto.fpg_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMFormaPagto.fdqryLISTA_FORMA_PAGTO.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMFormaPagto.fdqryLISTA_FORMA_PAGTO.SQL.Add(' order by tb_forma_pagto.fpg_id desc');
  DMFormaPagto.fdqryLISTA_FORMA_PAGTO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir Query Forma Pagto
  DMFormaPagto.fdqryTB_FORMA_PAGTO.Close;
  DMFormaPagto.fdqryTB_FORMA_PAGTO.ParamByName('fpg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFormaPagto.fdqryTB_FORMA_PAGTO.ParamByName('fpg_id').AsInteger := pAbertura.pInteger01;
  DMFormaPagto.fdqryTB_FORMA_PAGTO.Open;

end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vFpgID, vFpgDesc: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vFpgID := DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_ID.AsString;
    vFpgDesc := DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.State in [dsEdit, dsInsert]) then
        DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.Post;
      if (DMFormaPagto.fdqryTB_FORMA_PAGTO.State in [dsEdit, dsInsert]) then
        DMFormaPagto.fdqryTB_FORMA_PAGTO.Post;

    end
    else
    if (Acao = 'E') then
    begin
      // Excluir parcelas
      UClassFormaPagto.ExcluirParcelas(DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_ID.AsInteger);
      // Excluir Forma Pagto
      DMFormaPagto.fdqryTB_FORMA_PAGTO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMFormaPagto.fdqryTB_FORMA_PAGTO;
      UClassAuditoria.AuditarQuery('TB_FORMA_PAGTO', 'FORMAS DE PAGAMENTO', vFpgID, vFpgDesc, Acao, getNow, QryAnterior, QryNovo, DMFormaPagto.fdtrnsFormaPagto, TGlobal.GetInstance.UsuId);
    end;
    if (DMFormaPagto.fdtrnsFormaPagto.Active) then
      DMFormaPagto.fdtrnsFormaPagto.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      UClassFormaPagto.ExcluirParcelas(DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_ID.AsInteger);
      DMFormaPagto.fdqryTB_FORMA_PAGTO.Delete;
      if (DMFormaPagto.fdtrnsFormaPagto.Active) then
        DMFormaPagto.fdtrnsFormaPagto.Commit;                 
    end
    else
    begin
      if (DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.State in [dsEdit, dsInsert]) then
          DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.Cancel;
      if (DMFormaPagto.fdqryTB_FORMA_PAGTO.State in [dsEdit]) then
        DMFormaPagto.fdqryTB_FORMA_PAGTO.Cancel;
      if (DMFormaPagto.fdtrnsFormaPagto.Active) then
        DMFormaPagto.fdtrnsFormaPagto.Rollback;
    end;
  end;
  FecharQueryListaParcelas;
  DMFormaPagto.fdqryTB_FORMA_PAGTO.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMFormaPagto.fdtrnsFormaPagto.StartTransaction;
  DMFormaPagto.fdqryTB_FORMA_PAGTO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMFormaPagto.fdqryTB_FORMA_PAGTO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_FORMA_PAGTO');

    // 4 - Preecher os campos chave
    DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_STATUS.AsString             := 'A';
    DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_PERMITIR_TROCO.AsString     := 'N';
    DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_ACRES_DESC.AsString         := 'D';
    DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_VALOR_ACRES_DESC.AsCurrency := 0;
    DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_APLICAR_ACRES_DESC.AsString := 'S';
    DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_AJUSTAR.AsString            := 'S';
    DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_NR_PARCELAS.AsInteger       := 0;
    DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_VALOR_MINIMO.AsCurrency     := 0;

    // Gravar Cabeçalho
    if (DMFormaPagto.fdqryTB_FORMA_PAGTO.State in [dsEdit, dsInsert]) then
      DMFormaPagto.fdqryTB_FORMA_PAGTO.Post;

    if (DMFormaPagto.fdtrnsFormaPagto.Active) then
      DMFormaPagto.fdtrnsFormaPagto.CommitRetaining;
    // Colocar Query Cabeçaljo em edição
    DMFormaPagto.fdqryTB_FORMA_PAGTO.Edit;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMFormaPagto.fdqryTB_FORMA_PAGTO.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMFormaPagto.fdtrnsFormaPagto;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMFormaPagto.fdqryTB_FORMA_PAGTO.SQL.Text;
    QryAnterior.ParamByName('fpg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('fpg_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornarDadosFormaPagto(pFormaPagto: Integer): TFormaPagto;
var
  Query: TFDQuery;
  vFormaPagto: TFormaPagto;
begin
  vFormaPagto := TFormaPagto.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFormaPagto.fdtrnsFormaPagto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                    ');
    Query.SQL.Add('    tb_forma_pagto.fpg_empresa,                           ');
    Query.SQL.Add('    tb_forma_pagto.fpg_id,                                ');
    Query.SQL.Add('    tb_forma_pagto.fpg_descricao,                         ');
    Query.SQL.Add('    tb_forma_pagto.fpg_descricao_resumida,                ');
    Query.SQL.Add('    tb_forma_pagto.fpg_nr_parcelas,                       ');
    Query.SQL.Add('    tb_forma_pagto.fpg_entrada,                           ');
    Query.SQL.Add('    tb_forma_pagto.fpg_taxa_cartao,                       ');
    Query.SQL.Add('    tb_forma_pagto.fpg_status,                            ');
    Query.SQL.Add('    tb_forma_pagto.fpg_acres_desc,                        ');
    Query.SQL.Add('    tb_forma_pagto.fpg_valor_acres_desc,                  ');
    Query.SQL.Add('    tb_forma_pagto.fpg_ajustar,                           ');
    Query.SQL.Add('    coalesce(tb_forma_pagto.fpg_ajuste, -1) as fpg_ajuste, ');
    Query.SQL.Add('    tb_forma_pagto.fpg_nota_fiscal,                        ');
    Query.SQL.Add('    tb_forma_pagto.fpg_exportar,                           ');
    Query.SQL.Add('    tb_forma_pagto.fpg_aplicar_acres_desc,                 ');
    Query.SQL.Add('    tb_forma_pagto.fpg_aplicar_despesa,                    ');
    Query.SQL.Add('    tb_forma_pagto.fpg_valor_despesa,                      ');
    Query.SQL.Add('    tb_forma_pagto.fpg_especie_moeda,                      ');
    Query.SQL.Add('    tb_forma_pagto.fpg_valor_pedido_despesa                ');
    Query.SQL.Add('from tb_forma_pagto                                        ');
    Query.SQL.Add('where                                                      ');
    Query.SQL.Add('   (                                                       ');
    Query.SQL.Add('      (tb_forma_pagto.fpg_empresa = :fpg_empresa)          ');
    Query.SQL.Add('    and (tb_forma_pagto.fpg_id = :fpg_id)                  ');
    Query.SQL.Add('   )                                                       ');
    Query.ParamByName('fpg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('fpg_id').AsInteger := pFormaPagto;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vFormaPagto.FpgId                  := Query.FieldByName('fpg_id').AsInteger;
      vFormaPagto.FpgStatus              := Query.FieldByName('fpg_status').AsString;
      vFormaPagto.FpgDescricao           := Query.FieldByName('fpg_descricao').AsString;
      vFormaPagto.FpgDescricaoResumida   := Query.FieldByName('fpg_descricao_resumida').AsString;
      vFormaPagto.FpgNrParcelas          := Query.FieldByName('fpg_nr_parcelas').AsInteger;
      vFormaPagto.FpgEntrada             := Query.FieldByName('fpg_entrada').AsString;
      vFormaPagto.FpgTaxaCartao          := Query.FieldByName('fpg_taxa_cartao').AsCurrency;
      vFormaPagto.FpgAcrecDesc           := Query.FieldByName('fpg_acres_desc').AsString;
      vFormaPagto.FpgValorAcresDesc      := Query.FieldByName('fpg_valor_acres_desc').AsCurrency;
      vFormaPagto.FpgAjustar             := Query.FieldByName('fpg_ajustar').AsString;
      vFormaPagto.FpgAjuste              := Query.FieldByName('fpg_ajuste').AsCurrency;
      vFormaPagto.FpgNotaFiscal          := Query.FieldByName('fpg_nota_fiscal').AsString;
      vFormaPagto.FpgExportar            := Query.FieldByName('fpg_exportar').AsString;
      vFormaPagto.FpgAplicarAcresDesc    := Query.FieldByName('fpg_aplicar_acres_desc').AsString;
      vFormaPagto.FpgAplicarDespesa      := Query.FieldByName('fpg_aplicar_despesa').AsString;
      vFormaPagto.FpgValorDespesa        := Query.FieldByName('fpg_valor_despesa').AsCurrency;
      vFormaPagto.FpgValorPedidoDespesa  := Query.FieldByName('fpg_valor_pedido_despesa').AsCurrency;
      vFormaPagto.FpgEspecieMoeda        := Query.FieldByName('fpg_especie_moeda').AsString;
    end
    else
      vFormaPagto.FFpgId := 0;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vFormaPagto;
end;

function RetornarQueryPesquisa(pTipo: string = 'NFE'): TFDQuery;
var
  SqlPadrao: String;
begin
  DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO);
  DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.SQL.Clear;
  DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.SQL.Add(SqlPadrao);
  DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.SQL.Add(' where ( tb_forma_pagto.fpg_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.SQL.Add(' and (tb_forma_pagto.fpg_status = ''A'')   ');

  if (pTipo = 'NFE') then
    DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.SQL.Add(' and (coalesce(tb_forma_pagto.fpg_usar_nfce, ''N'') = ''N'')   ');

  if (pTipo = 'NFCE') then
    DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.SQL.Add(' and (coalesce(tb_forma_pagto.fpg_usar_nfce, ''N'') = ''S'')   ');

  DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.SQL.Add(' order by tb_forma_pagto.fpg_descricao ');

  Result := DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO;
end;

// Parcelas
procedure AbrirQueryListaParcelas(pFormaPagto: integer);
begin
  DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.ParamByName('fpgp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.ParamByName('fpgp_forma_pagto').AsInteger := pFormaPagto;
  DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.Open();
end;

procedure FecharQueryListaParcelas();
begin
  DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.Close;
end;

procedure IncluirParcela(pFormaPagto, pPrazoDias: integer; pEspecieMoeda: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFormaPagto.fdtrnsFormaPagto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into tb_forma_pagto_parcelas (fpgp_empresa,       ');
    Query.SQL.Add('                                      fpgp_forma_pagto,   ');
    Query.SQL.Add('                                      fpgp_sequencia,     ');
    Query.SQL.Add('                                      fpgp_especie_moeda, ');
    Query.SQL.Add('                                      fpgp_prazo_dias)    ');
    Query.SQL.Add('                              values (:fpgp_empresa,      ');
    Query.SQL.Add('                                      :fpgp_forma_pagto,  ');
    Query.SQL.Add('                                      :fpgp_sequencia,    ');
    Query.SQL.Add('                                      :fpgp_especie_moeda,');
    Query.SQL.Add('                                      :fpgp_prazo_dias)   ');
    Query.ParamByName('fpgp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('fpgp_forma_pagto').AsInteger := pFormaPagto;
    Query.ParamByName('fpgp_sequencia').AsInteger := UClassFormaPagto.SequencialFormaPagtoParcelas(pFormaPagto);
    Query.ParamByName('fpgp_especie_moeda').AsString := pEspecieMoeda;
    Query.ParamByName('fpgp_prazo_dias').AsInteger := pPrazoDias;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirParcelas(pFormaPagto: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFormaPagto.fdtrnsFormaPagto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_forma_pagto_parcelas       ');
    Query.SQL.Add(' where (fpgp_empresa = :fpgp_empresa) and  ');
    Query.SQL.Add('   (fpgp_forma_pagto = :fpgp_forma_pagto)  ');
    Query.ParamByName('fpgp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('fpgp_forma_pagto').AsInteger := pFormaPagto;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function SequencialFormaPagtoParcelas(pRecebimento: integer): Integer;
var
  Query: TFDQuery;
  proximo_id: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFormaPagto.fdtrnsFormaPagto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_forma_pagto_parcelas.fpgp_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_forma_pagto_parcelas                                                   ');
    Query.SQL.Add('where                                                                      ');
    Query.SQL.Add('  (tb_forma_pagto_parcelas.fpgp_empresa = :fpgp_empresa) and                     ');
    Query.SQL.Add('  (tb_forma_pagto_parcelas.fpgp_forma_pagto = :fpgp_forma_pagto)                 ');
    Query.ParamByName('fpgp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('fpgp_forma_pagto').AsInteger := pRecebimento;
    Query.Open;
    proximo_id := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

procedure GerarParcelas(pFormaPagto, pNrParcelas, pIntervaloDias: integer; pEntrada, pEspecieMoeda: String);
var
  I, vPrazoDias: Integer;
begin
  // Excluir Parcelas
  UClassFormaPagto.ExcluirParcelas(pFormaPagto);
  // Incluir Parcelas
  if (pEntrada = 'S') then vPrazoDias := 0 else
  if (pEntrada = 'N') then vPrazoDias := pIntervaloDias;
  for I := 0 to Pred(pNrParcelas) do
  begin
    UClassFormaPagto.IncluirParcela(pFormaPagto, vPrazoDias, pEspecieMoeda);
    vPrazoDias := vPrazoDias + pIntervaloDias;
  end;
       
end;

function MontarDescricaoResumida(): String;
var
  registro: TBookmark;
  vDescResumida: string;
begin
  registro := DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.GetBookmark;
  DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.DisableControls;
  DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.First;
  
  if (DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_ENTRADA.AsString = 'S') then 
  begin
    vDescResumida :='À VISTA';
    DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.Next;
  end
  else 
    vDescResumida := EmptyStr;
    
  while not(DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.Eof) do
  begin
    vDescResumida := vDescResumida + TGlobal.GetInstance.iif(vDescResumida = EmptyStr, '', '/') + DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELASFPGP_PRAZO_DIAS.AsString;
    DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.Next;
  end;
  DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.EnableControls;
  if (Registro <> nil) and (DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.RecordCount > 0) then
  begin
    DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.GotoBookmark(Registro);
    DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.FreeBookmark(Registro);
  end;
  Result := vDescResumida;
end;


end.

