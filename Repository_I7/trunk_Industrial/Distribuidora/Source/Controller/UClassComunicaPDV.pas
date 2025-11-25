unit UClassComunicaPDV;

interface

  uses UClassGlobal, UDMTerminalPDV, DB, UDMBase, SysUtils,
       FireDAC.Phys, FireDAC.Comp.UI, FireDAC.Phys.FB, FireDAC.Comp.Client, FireDAC.Stan.Intf,
       FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf,
       FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.VCLUI.Wait,
       FireDAC.Phys.IBBase, Vcl.Controls, System.UITypes;

Type
  TParametroConexao = record
    pRetorno   : Boolean;
  end;

  TTerminalPDV = Class
  Protected
    FTerId   : Integer;
    FTerNome : string;
    FTerIp   : string;

  Published
    property TerId   : Integer read FTerId   write FTerId;
    property TerNome : string  read FTerNome write FTerNome;
    property TerIp   : string  read FTerIp   write FTerIp;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosTerminal(pTerminal: Integer): TTerminalPDV;
  function ConectarTerminal(Ip, Caminho : string) : TParametroConexao;
  {Importação}
  procedure ImportarDados;
  procedure AtualizaStatusSincronizacao(Status : String);
  {Cupons}
  function ImportaCuponsFiscais() : Boolean; {Mestre}
  function ImportaCupomDetalhe(IdCupomLocal, IdCupom : Integer) : Boolean; {Detalhe}
  function AtualizaStatusCupom(pNumCupom : integer) : Boolean;
  {Redução Z}
  function ImportaReducaoZ() : Boolean; {Mestre}
  function ImportaReducaoZDetalhe(IdReducaoLocal, IdReducao : Integer) : Boolean; {Detalhe}
  function AtualizaStatusReducaoZ(pIdReducao : integer) : Boolean;
  {Parcelas}
  function ImportaParcela(pIdCupomLocal, pECF : integer) : Boolean;
  {Recebimentos}
  function ImportaRecebimento(pIdCupomLocal : integer) : Boolean;
  function ImportaRecebimentoItem(pIdRecebimentoLocal, pIdRecebimento : integer) : Boolean;

  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UManComunicaPDV, UDMConexaoTerminalPDV;

procedure AbrirQueryLista;
begin
  DMTerminalPDV.fdqryLISTA_TERMINA_PDV.Close();
  DMTerminalPDV.fdqryLISTA_TERMINA_PDV.ParamByName('tpdv_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMTerminalPDV.fdqryLISTA_TERMINA_PDV.Open();
end;

procedure FecharQueryLista;
begin
  DMTerminalPDV.fdqryLISTA_TERMINA_PDV.Close;
  if (DMTerminalPDV.fdtrnsTerminalPDV.Active) then
    DMTerminalPDV.fdtrnsTerminalPDV.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMTerminalPDV.fdqryLISTA_TERMINA_PDV.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMTerminalPDV.fdqryLISTA_TERMINA_PDV);
  DMTerminalPDV.fdqryLISTA_TERMINA_PDV.SQL.Clear;
  DMTerminalPDV.fdqryLISTA_TERMINA_PDV.SQL.Add(SqlPadrao);

  DMTerminalPDV.fdqryLISTA_TERMINA_PDV.SQL.Add(' where (tb_terminal_pdv.tpdv_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMTerminalPDV.fdqryLISTA_TERMINA_PDV.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMTerminalPDV.fdqryLISTA_TERMINA_PDV.SQL.Add(' order by tb_terminal_pdv.tpdv_id');
  DMTerminalPDV.fdqryLISTA_TERMINA_PDV.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMTerminalPDV.fdqryTB_TERMINAL_PDV.Close;
  DMTerminalPDV.fdqryTB_TERMINAL_PDV.ParamByName('tpdv_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMTerminalPDV.fdqryTB_TERMINAL_PDV.ParamByName('tpdv_id').AsInteger := pAbertura.pInteger01;
  DMTerminalPDV.fdqryTB_TERMINAL_PDV.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vGrupoID, vGrupoNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vGrupoID := DMTerminalPDV.fdqryTB_TERMINAL_PDVTPDV_ID.AsString;
    vGrupoNome := DMTerminalPDV.fdqryTB_TERMINAL_PDVTPDV_NOME.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMTerminalPDV.fdqryTB_TERMINAL_PDV.State in [dsEdit, dsInsert]) then
        DMTerminalPDV.fdqryTB_TERMINAL_PDV.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMTerminalPDV.fdqryTB_TERMINAL_PDV.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMTerminalPDV.fdqryTB_TERMINAL_PDV;
      UClassAuditoria.AuditarQuery('TB_TERMINAL_PDV', 'TERMINAL DE VENDA', vGrupoID, vGrupoNome, Acao, getNow, QryAnterior, QryNovo, DMTerminalPDV.fdtrnsTerminalPDV, TGlobal.GetInstance.UsuId);
    end;
    if (DMTerminalPDV.fdtrnsTerminalPDV.Active) then
      DMTerminalPDV.fdtrnsTerminalPDV.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMTerminalPDV.fdqryTB_TERMINAL_PDV.State in [dsEdit, dsInsert]) then
      DMTerminalPDV.fdqryTB_TERMINAL_PDV.Cancel;
    if (DMTerminalPDV.fdtrnsTerminalPDV.Active) then
      DMTerminalPDV.fdtrnsTerminalPDV.Rollback;
  end;
  DMTerminalPDV.fdqryTB_TERMINAL_PDV.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMTerminalPDV.fdtrnsTerminalPDV.StartTransaction;
  DMTerminalPDV.fdqryTB_TERMINAL_PDV.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMTerminalPDV.fdqryTB_TERMINAL_PDV.Insert;

    // 3 - Buscar o ultimo sequencial
    DMTerminalPDV.fdqryTB_TERMINAL_PDVTPDV_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMTerminalPDV.fdqryTB_TERMINAL_PDVTPDV_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_TERMINAL_PDV');

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMTerminalPDV.fdqryTB_TERMINAL_PDV.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMTerminalPDV.fdtrnsTerminalPDV;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMTerminalPDV.fdqryTB_TERMINAL_PDV.SQL.Text;
    QryAnterior.ParamByName('tpdv_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('tpdv_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaDadosTerminal(pTerminal: Integer): TTerminalPDV;
var
  Query: TFDQuery;
  vTerminal: TTerminalPDV;
begin
  vTerminal := TTerminalPDV.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMTerminalPDV.fdtrnsTerminalPDV;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                     ');
    Query.SQL.Add('    tb_terminal_pdv.tpdv_empresa,                           ');
    Query.SQL.Add('    tb_terminal_pdv.tpdv_id,                                ');
    Query.SQL.Add('    tb_terminal_pdv.tpdv_nome,                              ');
    Query.SQL.Add('    tb_terminal_pdv.tpdv_ip                                 ');
    Query.SQL.Add('from tb_terminal_pdv                                        ');
    Query.SQL.Add('where                                                       ');
    Query.SQL.Add('   (tb_terminal_pdv.tpdv_empresa = :tpdv_empresa)           ');
    Query.SQL.Add('   and (tb_terminal_pdv.tpdv_id = :tpdv_id)                 ');
    Query.ParamByName('tpdv_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('tpdv_id').AsInteger      := pTerminal;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vTerminal.FTerId := Query.FieldByName('tpdv_id').AsInteger;
      vTerminal.FTerNome := Query.FieldByName('tpdv_descricao').AsString;
    end
    else
      vTerminal.FTerId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vTerminal;
end;

procedure ImportarDados;
var
  PropriedadesConexao : TParametroConexao;
begin
  try
    DMTerminalPDV.fdqryLISTA_TERMINA_PDV.First;
    while not (DMTerminalPDV.fdqryLISTA_TERMINA_PDV.Eof) do
    begin
      PropriedadesConexao := ConectarTerminal(DMTerminalPDV.fdqryLISTA_TERMINA_PDVTPDV_IP.AsString, DMTerminalPDV.fdqryLISTA_TERMINA_PDVTPDV_CAMINHO.AsString);
      if (PropriedadesConexao.pRetorno) then
      begin
        AtualizaStatusSincronizacao('A');
        try
          ImportaCuponsFiscais();
          ImportaReducaoZ();
        except
          AtualizaStatusSincronizacao('P');
        end;
        AtualizaStatusSincronizacao('S');
      end;
      DMTerminalPDV.fdqryLISTA_TERMINA_PDV.Next;
    end;
  finally
    //FecharQueryLista;
  end;
end;

procedure AtualizaStatusSincronizacao(Status : string);
begin
  DMTerminalPDV.fdqryLISTA_TERMINA_PDV.Edit;
  DMTerminalPDV.fdqryLISTA_TERMINA_PDVTPDV_STATUS_SINCRONIZACAO.AsString := Status;
  DMTerminalPDV.fdqryLISTA_TERMINA_PDV.Post;
end;

function ConectarTerminal(Ip, Caminho : string) : TParametroConexao;
var
  Propriedades : TParametroConexao;
begin
  Propriedades.pRetorno := False;
  try
    DMConexaoTerminalPDV.fdconTerminal.Params.Values['Server'] := Ip;
    DMConexaoTerminalPDV.fdconTerminal.Params.Values['Database'] := Caminho;

    DMConexaoTerminalPDV.fdconTerminal.Connected := false;
    DMConexaoTerminalPDV.fdconTerminal.Connected := true;

    if (DMConexaoTerminalPDV.fdconTerminal.Connected = True) then
    begin
      Propriedades.pRetorno := True;
    end
  except
    on E:Exception do
    begin
      Propriedades.pRetorno := False;
      raise Exception.Create('ERRO DE CONEXÃO COM O TERMINAL ' + Ip);
    end;
  end;
end;

function ImportaCuponsFiscais() : Boolean;
var
  qryServidorMestre, qryEstacaoMestre : TFDQuery;
  iNumCupom, iNumCupomLocal : Integer;
begin
  qryServidorMestre := TFDQuery.Create(nil);
  qryServidorMestre.Connection := DMBase.fdconBase;
  qryServidorMestre.Transaction := dmbase.fdtrnsBase;

  qryEstacaoMestre := TFDQuery.Create(nil);
  qryEstacaoMestre.Connection := DMConexaoTerminalPDV.fdconTerminal;
  qryEstacaoMestre.Transaction := DMConexaoTerminalPDV.fdtrnsTerminal;

  iNumCupomLocal := 0;
  iNumCupom := 0;

  frmManComunicaPDV.mmoInf.Lines.Add('Aguarde : Iniciando importação.');
  frmManComunicaPDV.mmoInf.Lines.Add('');
  frmManComunicaPDV.mmoInf.Lines.Add('');

  {Seleção dos campos dos dados da Capa dos Cupons.}
  with qryEstacaoMestre do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                                 ');
    SQL.Add('    tb_cupom_fiscal.cfi_empresa,                       ');
    SQL.Add('    tb_cupom_fiscal.cfi_id,                            ');
    SQL.Add('    tb_cupom_fiscal.cfi_ecf,                           ');
    SQL.Add('    tb_cupom_fiscal.cfi_nrcupom,                       ');
    SQL.Add('    tb_cupom_fiscal.cfi_nr_itens,                      ');
    SQL.Add('    tb_cupom_fiscal.cfi_situacao,                      ');
    SQL.Add('    tb_cupom_fiscal.cfi_desconto_valor,                ');
    SQL.Add('    tb_cupom_fiscal.cfi_indicador_desconto,            ');
    SQL.Add('    tb_cupom_fiscal.cfi_acrescimo_valor,               ');
    SQL.Add('    tb_cupom_fiscal.cfi_indicador_acrescimo,           ');
    SQL.Add('    tb_cupom_fiscal.cfi_valor_parcelado,               ');
    SQL.Add('    tb_cupom_fiscal.cfi_nr_parcelas,                   ');
    SQL.Add('    tb_cupom_fiscal.cfi_valor_parcela,                 ');
    SQL.Add('    tb_cupom_fiscal.cfi_observacao,                    ');
    SQL.Add('    tb_cupom_fiscal.cfi_ccf,                           ');
    SQL.Add('    tb_cupom_fiscal.cfi_coo,                           ');
    SQL.Add('    tb_cupom_fiscal.cfi_md5,                           ');
    SQL.Add('    tb_cupom_fiscal.cfi_sub_total,                     ');
    SQL.Add('    tb_cupom_fiscal.cfi_vendedor,                      ');
    SQL.Add('    tb_cupom_fiscal.cfi_dt_emissao,                    ');
    SQL.Add('    tb_cupom_fiscal.cfi_dt_lancamento,                 ');
    SQL.Add('    tb_cupom_fiscal.cfi_valor_total,                   ');
    SQL.Add('    tb_cupom_fiscal.cfi_valor_troco,                   ');
    SQL.Add('    tb_cupom_fiscal.cfi_valor_pago,                    ');
    SQL.Add('    tb_cupom_fiscal.cfi_data,                          ');
    SQL.Add('    tb_cupom_fiscal.cfi_hora,                          ');
    SQL.Add('    tb_cupom_fiscal.cfi_nr_orcamento,                  ');
    SQL.Add('    tb_cupom_fiscal.cfi_valor_liquido,                 ');
    SQL.Add('    tb_cupom_fiscal.cfi_nr_comanda,                    ');
    SQL.Add('    tb_cupom_fiscal.cfi_usuario,                       ');
    SQL.Add('    tb_cupom_fiscal.cfi_cliente,                       ');
    SQL.Add('    tb_cupom_fiscal.cfi_imposto_total,                 ');
    SQL.Add('    tb_cupom_fiscal.cfi_fechamento_caixa,              ');
    SQL.Add('    tb_cupom_fiscal.cfi_status_importacao              ');
    SQL.Add('from tb_cupom_fiscal                                                     ');
    SQL.Add('where                                                                    ');
    SQL.Add('   (                                                                     ');
    SQL.Add('       (tb_cupom_fiscal.cfi_empresa = :cfi_empresa)                      ');
    SQL.Add('and                                                                      ');
    SQL.Add('       (tb_cupom_fiscal.cfi_status_importacao = ''N'') or                ');
    SQL.Add('       (tb_cupom_fiscal.cfi_status_importacao = '''')                    ');
    SQL.Add('    )                                                                    ');
    ParamByName('cfi_empresa').AsInteger := TGLOBAL.GetInstance.EmpId;
    Open();
  end;

//  if (qryEstacaoMestre.RecordCount > 0) then
//  begin
    qryEstacaoMestre.First;

    while not qryEstacaoMestre.Eof do
    begin
      with qryServidorMestre do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update or insert into TB_CUPOM_FISCAL (CFI_EMPRESA, CFI_ID, CFI_ECF, CFI_NRCUPOM, CFI_NR_ITENS, CFI_SITUACAO,             ');
        SQL.Add('                                       CFI_DESCONTO_VALOR, CFI_INDICADOR_DESCONTO, CFI_ACRESCIMO_VALOR,                   ');
        SQL.Add('                                       CFI_INDICADOR_ACRESCIMO, CFI_VALOR_PARCELADO, CFI_NR_PARCELAS, CFI_VALOR_PARCELA,  ');
        SQL.Add('                                       CFI_OBSERVACAO, CFI_CCF, CFI_COO, CFI_MD5, CFI_SUB_TOTAL, CFI_VENDEDOR,            ');
        SQL.Add('                                       CFI_DT_EMISSAO, CFI_DT_LANCAMENTO, CFI_VALOR_TOTAL, CFI_VALOR_TROCO,               ');
        SQL.Add('                                       CFI_VALOR_PAGO, CFI_DATA, CFI_HORA, CFI_NR_ORCAMENTO, CFI_VALOR_LIQUIDO,           ');
        SQL.Add('                                       CFI_NR_COMANDA, CFI_USUARIO, CFI_CLIENTE, CFI_IMPOSTO_TOTAL,                       ');
        SQL.Add('                                       CFI_FECHAMENTO_CAIXA, CFI_STATUS_IMPORTACAO)                                       ');
        SQL.Add('values (:CFI_EMPRESA, :CFI_ID, :CFI_ECF, :CFI_NRCUPOM, :CFI_NR_ITENS, :CFI_SITUACAO, :CFI_DESCONTO_VALOR,                 ');
        SQL.Add('        :CFI_INDICADOR_DESCONTO, :CFI_ACRESCIMO_VALOR, :CFI_INDICADOR_ACRESCIMO, :CFI_VALOR_PARCELADO, :CFI_NR_PARCELAS,  ');
        SQL.Add('        :CFI_VALOR_PARCELA, :CFI_OBSERVACAO, :CFI_CCF, :CFI_COO, :CFI_MD5, :CFI_SUB_TOTAL, :CFI_VENDEDOR,                 ');
        SQL.Add('        :CFI_DT_EMISSAO, :CFI_DT_LANCAMENTO, :CFI_VALOR_TOTAL, :CFI_VALOR_TROCO, :CFI_VALOR_PAGO, :CFI_DATA, :CFI_HORA,   ');
        SQL.Add('        :CFI_NR_ORCAMENTO, :CFI_VALOR_LIQUIDO, :CFI_NR_COMANDA, :CFI_USUARIO, :CFI_CLIENTE, :CFI_IMPOSTO_TOTAL,           ');
        SQL.Add('        :CFI_FECHAMENTO_CAIXA, :CFI_STATUS_IMPORTACAO)                                                                    ');
        SQL.Add('matching (CFI_EMPRESA, CFI_ID)                                                                                            ');

        ParamByName('CFI_EMPRESA').AsInteger            := TGlobal.GetInstance.EmpId;
        iNumCupomLocal                                  := qryEstacaoMestre.FieldByName('CFI_ID').AsInteger;
        iNumCupom                                       := TGlobal.GetInstance.proximoID('TB_CUPOM_FISCAL');
        ParamByName('CFI_ID').AsInteger                 := iNumCupom;
        ParamByName('CFI_ECF').AsInteger                := qryEstacaoMestre.FieldByName('CFI_ECF').AsInteger;
        ParamByName('CFI_NRCUPOM').AsString             := qryEstacaoMestre.FieldByName('CFI_NRCUPOM').AsString;
        ParamByName('CFI_NR_ITENS').AsCurrency          := qryEstacaoMestre.FieldByName('CFI_NR_ITENS').AsCurrency;
        ParamByName('CFI_SITUACAO').AsString            := qryEstacaoMestre.FieldByName('CFI_SITUACAO').AsString;
        ParamByName('CFI_DESCONTO_VALOR').AsCurrency    := qryEstacaoMestre.FieldByName('CFI_DESCONTO_VALOR').AsCurrency;
        ParamByName('CFI_INDICADOR_DESCONTO').AsString  := qryEstacaoMestre.FieldByName('CFI_INDICADOR_DESCONTO').AsString;
        ParamByName('CFI_ACRESCIMO_VALOR').AsCurrency   := qryEstacaoMestre.FieldByName('CFI_ACRESCIMO_VALOR').AsCurrency;
        ParamByName('CFI_INDICADOR_ACRESCIMO').AsString := qryEstacaoMestre.FieldByName('CFI_INDICADOR_ACRESCIMO').AsString;
        ParamByName('CFI_VALOR_PARCELADO').AsCurrency   := qryEstacaoMestre.FieldByName('CFI_VALOR_PARCELADO').AsCurrency;
        ParamByName('CFI_NR_PARCELAS').AsInteger        := qryEstacaoMestre.FieldByName('CFI_NR_PARCELAS').Asinteger;
        ParamByName('CFI_VALOR_PARCELA').AsCurrency     := qryEstacaoMestre.FieldByName('CFI_VALOR_PARCELA').AsCurrency;
        ParamByName('CFI_OBSERVACAO').AsString          := qryEstacaoMestre.FieldByName('CFI_OBSERVACAO').AsString;
        ParamByName('CFI_CCF').AsString                 := qryEstacaoMestre.FieldByName('CFI_CCF').AsString;
        ParamByName('CFI_COO').AsString                 := qryEstacaoMestre.FieldByName('CFI_COO').AsString;
        ParamByName('CFI_MD5').AsString                 := qryEstacaoMestre.FieldByName('CFI_MD5').AsString;
        ParamByName('CFI_SUB_TOTAL').AsCurrency         := qryEstacaoMestre.FieldByName('CFI_SUB_TOTAL').AsCurrency;

        if (qryEstacaoMestre.FieldByName('CFI_VENDEDOR').AsInteger < 1) then
          ParamByName('CFI_VENDEDOR').IsNull
        else
          ParamByName('CFI_VENDEDOR').AsInteger         := qryEstacaoMestre.FieldByName('CFI_VENDEDOR').AsInteger;

        ParamByName('CFI_DT_EMISSAO').AsDate            := qryEstacaoMestre.FieldByName('CFI_DT_EMISSAO').AsDateTime;
        ParamByName('CFI_DT_LANCAMENTO').AsDate         := qryEstacaoMestre.FieldByName('CFI_DT_LANCAMENTO').AsDateTime;
        ParamByName('CFI_VALOR_TOTAL').AsCurrency       := qryEstacaoMestre.FieldByName('CFI_VALOR_TOTAL').AsCurrency;
        ParamByName('CFI_VALOR_TROCO').AsCurrency       := qryEstacaoMestre.FieldByName('CFI_VALOR_TROCO').AsCurrency;
        ParamByName('CFI_VALOR_PAGO').AsCurrency        := qryEstacaoMestre.FieldByName('CFI_VALOR_PAGO').AsCurrency;
        ParamByName('CFI_DATA').AsDate                  := qryEstacaoMestre.FieldByName('CFI_DATA').AsDateTime;
        ParamByName('CFI_HORA').AsTime                  := qryEstacaoMestre.FieldByName('CFI_HORA').AsDateTime;
        ParamByName('CFI_NR_ORCAMENTO').AsInteger       := qryEstacaoMestre.FieldByName('CFI_NR_ORCAMENTO').AsInteger;
        ParamByName('CFI_VALOR_LIQUIDO').AsCurrency     := qryEstacaoMestre.FieldByName('CFI_VALOR_LIQUIDO').AsCurrency;
        ParamByName('CFI_NR_COMANDA').AsInteger         := qryEstacaoMestre.FieldByName('CFI_NR_COMANDA').AsInteger;
        ParamByName('CFI_USUARIO').AsInteger            := qryEstacaoMestre.FieldByName('CFI_USUARIO').AsInteger;
        ParamByName('CFI_CLIENTE').AsInteger            := qryEstacaoMestre.FieldByName('CFI_CLIENTE').AsInteger;
        ParamByName('CFI_IMPOSTO_TOTAL').AsCurrency     := qryEstacaoMestre.FieldByName('CFI_IMPOSTO_TOTAL').AsCurrency;

        if (qryEstacaoMestre.FieldByName('CFI_FECHAMENTO_CAIXA').AsInteger < 1) then
          ParamByName('CFI_FECHAMENTO_CAIXA').IsNull
        else
          ParamByName('CFI_FECHAMENTO_CAIXA').AsInteger := qryEstacaoMestre.FieldByName('CFI_FECHAMENTO_CAIXA').AsInteger;

        ParamByName('CFI_STATUS_IMPORTACAO').AsString   := qryEstacaoMestre.FieldByName('CFI_STATUS_IMPORTACAO').AsString;
        ExecSQL;
      end;

      //Importar os itens do cupom.
      ImportaCupomDetalhe(iNumCupomLocal, iNumCupom);

      if (qryEstacaoMestre.FieldByName('CFI_NR_PARCELAS').AsInteger) > 0 then
        ImportaParcela(iNumCupomLocal, qryEstacaoMestre.FieldByName('CFI_ECF').AsInteger);

      frmManComunicaPDV.mmoInf.Lines.Add('Atualizando registro: ' + IntToStr(qryEstacaoMestre.RecNo) + ' - Importando Totalizadores.');

      {Atualiza status dos cupons para importados.}
      if AtualizaStatusCupom(qryEstacaoMestre.FieldByName('CFI_ID').AsInteger) = True then
        frmManComunicaPDV.mmoInf.Lines.Add('Atualizando registro: ' + IntToStr(qryEstacaoMestre.RecNo) + ' - Atualizando Status do Cupom.')
      else
        raise Exception.Create('Não foi possível atualizar status do Cupom nº ' + qryEstacaoMestre.FieldByName('CFI_ID').AsString);

      qryEstacaoMestre.Next;
    end;

    if (DMConexaoTerminalPDV.fdtrnsTerminal.Active) then
    DMConexaoTerminalPDV.fdtrnsTerminal.Commit;

    frmManComunicaPDV.mmoInf.Lines.Add('Cupons Fiscais importados com sucesso.');
    frmManComunicaPDV.mmoInf.Lines.Add('');
    frmManComunicaPDV.mmoInf.Lines.Add('Terminal sincronizado com sucesso.');
    frmManComunicaPDV.mmoInf.Lines.Add('');
//  end;
end;

function ImportaCupomDetalhe(IdCupomLocal, idCupom : Integer) : Boolean;
var
  qryServidorDetalhe, qryEstacaoDetalhe : TFDQuery;
begin
  qryServidorDetalhe := TFDQuery.Create(nil);
  qryServidorDetalhe.Connection := DMBase.fdconBase;
  qryServidorDetalhe.Transaction := DMBase.fdtrnsBase;

  qryEstacaoDetalhe := TFDQuery.Create(nil);
  qryEstacaoDetalhe.Connection := DMConexaoTerminalPDV.fdconTerminal;
  qryEstacaoDetalhe.Transaction := DMConexaoTerminalPDV.fdtrnsTerminal;

  frmManComunicaPDV.mmoInf.Lines.Add('');
  frmManComunicaPDV.mmoInf.Lines.Add('Importando itens...');
  frmManComunicaPDV.mmoInf.Lines.Add('');

  try
    with qryEstacaoDetalhe do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select                                                              ');
      SQL.Add('    tb_cupom_fiscal_item.cfii_empresa,                              ');
      SQL.Add('    tb_cupom_fiscal_item.cfii_cupom_fiscal,                         ');
      SQL.Add('    tb_cupom_fiscal_item.cfii_sequencial,                           ');
      SQL.Add('    tb_cupom_fiscal_item.cfii_produto,                              ');
      SQL.Add('    tb_cupom_fiscal_item.cfii_unidade,                              ');
      SQL.Add('    tb_cupom_fiscal_item.cfii_quantidade,                           ');
      SQL.Add('    tb_cupom_fiscal_item.cfii_volumes,                              ');
      SQL.Add('    tb_cupom_fiscal_item.cfii_valor_unitario,                       ');
      SQL.Add('    tb_cupom_fiscal_item.cfii_situacao,                             ');
      SQL.Add('    tb_cupom_fiscal_item.cfii_sub_total,                            ');
      SQL.Add('    tb_cupom_fiscal_item.cfii_valor_total,                          ');
      SQL.Add('    tb_cupom_fiscal_item.cfii_indicador_desconto,                   ');
      SQL.Add('    tb_cupom_fiscal_item.cfii_indicador_acrescimo,                  ');
      SQL.Add('    tb_cupom_fiscal_item.cfii_valor_desconto,                       ');
      SQL.Add('    tb_cupom_fiscal_item.cfii_valor_acrescimo,                      ');
      SQL.Add('    tb_cupom_fiscal_item.cfii_tributacao,                           ');
      SQL.Add('    tb_cupom_fiscal_item.cfii_aliquota,                             ');
      SQL.Add('    tb_cupom_fiscal_item.cfii_produto_digitado,                     ');
      SQL.Add('    tb_cupom_fiscal_item.cfii_grade,                                ');
      SQL.Add('    tb_cupom_fiscal_item.cfii_imposto_valor,                        ');
      SQL.Add('    tb_cupom_fiscal_item.cfii_icms_valor                            ');
      SQL.Add('from tb_cupom_fiscal_item                                           ');
      SQL.Add('where                                                               ');
      SQL.Add('   (                                                                ');
      SQL.Add('      (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_cupom_fiscal) ');
      SQL.Add('   )                                                                ');
      ParamByName('cfii_cupom_fiscal').AsInteger := IdCupomLocal;
      Open();
    end;

    qryEstacaoDetalhe.First;

    while not qryEstacaoDetalhe.Eof do
    begin
      with qryServidorDetalhe do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update or insert into TB_CUPOM_FISCAL_ITEM (CFII_EMPRESA, CFII_CUPOM_FISCAL, CFII_SEQUENCIAL, CFII_PRODUTO,              ');
        SQL.Add('                                            CFII_UNIDADE, CFII_QUANTIDADE, CFII_VOLUMES, CFII_VALOR_UNITARIO,            ');
        SQL.Add('                                            CFII_SITUACAO, CFII_SUB_TOTAL, CFII_VALOR_TOTAL, CFII_INDICADOR_DESCONTO,    ');
        SQL.Add('                                            CFII_INDICADOR_ACRESCIMO, CFII_VALOR_DESCONTO, CFII_VALOR_ACRESCIMO,         ');
        SQL.Add('                                            CFII_TRIBUTACAO, CFII_ALIQUOTA, CFII_PRODUTO_DIGITADO, CFII_GRADE,           ');
        SQL.Add('                                            CFII_IMPOSTO_VALOR, CFII_ICMS_VALOR)                                         ');
        SQL.Add('values (:CFII_EMPRESA, :CFII_CUPOM_FISCAL, :CFII_SEQUENCIAL, :CFII_PRODUTO, :CFII_UNIDADE, :CFII_QUANTIDADE,             ');
        SQL.Add('        :CFII_VOLUMES, :CFII_VALOR_UNITARIO, :CFII_SITUACAO, :CFII_SUB_TOTAL, :CFII_VALOR_TOTAL,                         ');
        SQL.Add('        :CFII_INDICADOR_DESCONTO, :CFII_INDICADOR_ACRESCIMO, :CFII_VALOR_DESCONTO, :CFII_VALOR_ACRESCIMO,                ');
        SQL.Add('        :CFII_TRIBUTACAO, :CFII_ALIQUOTA, :CFII_PRODUTO_DIGITADO, :CFII_GRADE, :CFII_IMPOSTO_VALOR, :CFII_ICMS_VALOR)    ');
        SQL.Add('matching (CFII_EMPRESA, CFII_CUPOM_FISCAL, CFII_SEQUENCIAL)                                                              ');

        ParamByName('CFII_EMPRESA').AsInteger            := TGlobal.GetInstance.EmpId;
        ParamByName('CFII_CUPOM_FISCAL').AsInteger       := idCupom;
        ParamByName('CFII_SEQUENCIAL').AsInteger         := qryEstacaoDetalhe.FieldByName('CFII_SEQUENCIAL').AsInteger;
        ParamByName('CFII_PRODUTO').AsInteger            := qryEstacaoDetalhe.FieldByName('CFII_PRODUTO').AsInteger;
        ParamByName('CFII_UNIDADE').AsString             := qryEstacaoDetalhe.FieldByName('CFII_UNIDADE').AsString;
        ParamByName('CFII_QUANTIDADE').AsCurrency        := qryEstacaoDetalhe.FieldByName('CFII_QUANTIDADE').AsCurrency;
        ParamByName('CFII_VOLUMES').AsInteger            := qryEstacaoDetalhe.FieldByName('CFII_VOLUMES').AsInteger;
        ParamByName('CFII_VALOR_UNITARIO').AsCurrency    := qryEstacaoDetalhe.FieldByName('CFII_VALOR_UNITARIO').AsCurrency;
        ParamByName('CFII_SITUACAO').AsString            := qryEstacaoDetalhe.FieldByName('CFII_SITUACAO').AsString;
        ParamByName('CFII_SUB_TOTAL').AsCurrency         := qryEstacaoDetalhe.FieldByName('CFII_SUB_TOTAL').AsCurrency;
        ParamByName('CFII_VALOR_TOTAL').AsCurrency       := qryEstacaoDetalhe.FieldByName('CFII_VALOR_TOTAL').AsCurrency;
        ParamByName('CFII_INDICADOR_DESCONTO').AsString  := qryEstacaoDetalhe.FieldByName('CFII_INDICADOR_DESCONTO').AsString;
        ParamByName('CFII_INDICADOR_ACRESCIMO').AsString := qryEstacaoDetalhe.FieldByName('CFII_INDICADOR_ACRESCIMO').AsString;
        ParamByName('CFII_VALOR_DESCONTO').AsCurrency    := qryEstacaoDetalhe.FieldByName('CFII_VALOR_DESCONTO').AsCurrency;
        ParamByName('CFII_VALOR_ACRESCIMO').AsCurrency   := qryEstacaoDetalhe.FieldByName('CFII_VALOR_ACRESCIMO').AsCurrency;
        ParamByName('CFII_TRIBUTACAO').AsString          := qryEstacaoDetalhe.FieldByName('CFII_TRIBUTACAO').AsString;
        ParamByName('CFII_ALIQUOTA').AsCurrency          := qryEstacaoDetalhe.FieldByName('CFII_ALIQUOTA').AsCurrency;
        ParamByName('CFII_PRODUTO_DIGITADO').AsString    := qryEstacaoDetalhe.FieldByName('CFII_PRODUTO_DIGITADO').AsString;
        ParamByName('CFII_GRADE').Asinteger              := qryEstacaoDetalhe.FieldByName('CFII_GRADE').Asinteger;
        ParamByName('CFII_IMPOSTO_VALOR').AsCurrency     := qryEstacaoDetalhe.FieldByName('CFII_IMPOSTO_VALOR').AsCurrency;
        ParamByName('CFII_ICMS_VALOR').AsCurrency        := qryEstacaoDetalhe.FieldByName('CFII_ICMS_VALOR').AsCurrency;
        ExecSQL;
      end;
      qryEstacaoDetalhe.Next;
    end;
    {Importação dos recebimentos atrelados ao Cupom.}
    ImportaRecebimento(IdCupomLocal);

  finally
    if (DMConexaoTerminalPDV.fdtrnsTerminal.Active) then
      DMConexaoTerminalPDV.fdtrnsTerminal.CommitRetaining;

    FreeAndNil(qryServidorDetalhe);
    FreeAndNil(qryEstacaoDetalhe);
  end;
  frmManComunicaPDV.mmoInf.Lines.Add('Itens do cupom importados com sucesso.');
  frmManComunicaPDV.mmoInf.Lines.Add('');
end;

function AtualizaStatusCupom(pNumCupom : integer) : Boolean;
var
  qryAtualiza : TFDQuery;
begin
  qryAtualiza := TFDQuery.Create(nil);
  qryAtualiza.Connection := DMConexaoTerminalPDV.fdconTerminal;
  qryAtualiza.Transaction := DMConexaoTerminalPDV.fdtrnsTerminal;
  Result := False;
  try
    try
      with qryAtualiza do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update TB_CUPOM_FISCAL set CFI_STATUS_IMPORTACAO = :CFI_STATUS_IMPORTACAO where (CFI_ID = :CFI_ID) and (CFI_EMPRESA = :CFI_EMPRESA)');
        ParamByName('CFI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
        ParamByName('CFI_ID').AsInteger  := pNumCupom;
        ParamByName('CFI_STATUS_IMPORTACAO').AsString := 'S';
        ExecSQL;
      end;
      Result := True;
    except
      Result := False;
    end;
    if (DMConexaoTerminalPDV.fdtrnsTerminal.Active) then
      DMConexaoTerminalPDV.fdtrnsTerminal.CommitRetaining;
  finally
    qryAtualiza.Destroy;
  end;
end;

function ImportaParcela(pIdCupomLocal, pECF : integer) : Boolean;
var
  qryServidor, qryEstacao : TFDQuery;
  iNumPagamento, iNumPagamentoLocal : Integer;
begin
  qryServidor := TFDQuery.Create(nil);
  qryServidor.Connection := DMBase.fdconBase;
  qryServidor.Transaction := dmbase.fdtrnsBase;

  qryEstacao := TFDQuery.Create(nil);
  qryEstacao.Connection := DMConexaoTerminalPDV.fdconTerminal;
  qryEstacao.Transaction := DMConexaoTerminalPDV.fdtrnsTerminal;

  frmManComunicaPDV.mmoInf.Lines.Add('Aguarde : Iniciando importação.');
  frmManComunicaPDV.mmoInf.Lines.Add('');
  frmManComunicaPDV.mmoInf.Lines.Add('');

  {Seleção dos campos dos dados de Parcelas}
  with qryEstacao do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                                                  ');
    SQL.Add('    tb_cupom_fiscal_parcela.cfip_empresa,                               ');
    SQL.Add('    tb_cupom_fiscal_parcela.cfip_ecf,                                   ');
    SQL.Add('    tb_cupom_fiscal_parcela.cfip_cupom_fiscal,                          ');
    SQL.Add('    tb_cupom_fiscal_parcela.cfip_parcela,                               ');
    SQL.Add('    tb_cupom_fiscal_parcela.cfip_forma_pagto,                           ');
    SQL.Add('    tb_cupom_fiscal_parcela.cfip_valor,                                 ');
    SQL.Add('    tb_cupom_fiscal_parcela.cfip_status,                                ');
    SQL.Add('    tb_cupom_fiscal_parcela.cfip_especie_moeda                          ');
    SQL.Add('from tb_cupom_fiscal_parcela                                            ');
    SQL.Add('where                                                                   ');
    SQL.Add('   (                                                                    ');
    SQL.Add('       (tb_cupom_fiscal_parcela.cfip_empresa = :cfip_empresa)           ');
    SQL.Add('and                                                                     ');
    SQL.Add('       (tb_cupom_fiscal_parcela.cfip_cupom_fiscal = :cfip_cupom_fiscal) ');
    SQL.Add('and                                                                     ');
    SQL.Add('       (tb_cupom_fiscal_parcela.cfip_ecf = :cfip_ecf)                   ');
    SQL.Add('    )                                                                   ');
    ParamByName('cfip_empresa').AsInteger := TGLOBAL.GetInstance.EmpId;
    ParamByName('cfip_cupom_fiscal').AsInteger := pIdCupomLocal;
    ParamByName('cfip_ecf').AsInteger := pECF;
    Open();
  end;

  if (qryEstacao.RecordCount > 0) then
  begin
    qryEstacao.First;
    while not qryEstacao.Eof do
    begin
      with qryServidor do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update or insert into TB_CUPOM_FISCAL_PARCELA (CFIP_EMPRESA, CFIP_ECF, CFIP_CUPOM_FISCAL, CFIP_PARCELA,            ');
        SQL.Add('                                               CFIP_FORMA_PAGTO, CFIP_VALOR, CFIP_STATUS, CFIP_ESPECIE_MOEDA)      ');
        SQL.Add('values (:CFIP_EMPRESA, :CFIP_ECF, :CFIP_CUPOM_FISCAL, :CFIP_PARCELA, :CFIP_FORMA_PAGTO, :CFIP_VALOR, :CFIP_STATUS, ');
        SQL.Add('        :CFIP_ESPECIE_MOEDA)                                                                                       ');
        SQL.Add('matching (CFIP_EMPRESA, CFIP_ECF, CFIP_CUPOM_FISCAL, CFIP_PARCELA)                                                 ');
        ParamByName('CFIP_EMPRESA').AsInteger      := TGlobal.GetInstance.EmpId;
        ParamByName('CFIP_ECF').AsInteger          := qryEstacao.FieldByName('CFIP_ECF').AsInteger;
        ParamByName('CFIP_CUPOM_FISCAL').AsInteger := qryEstacao.FieldByName('CFIP_CUPOM_FISCAL').AsInteger;
        ParamByName('CFIP_PARCELA').AsInteger      := qryEstacao.FieldByName('CFIP_PARCELA').AsInteger;
        ParamByName('CFIP_FORMA_PAGTO').AsInteger  := qryEstacao.FieldByName('CFIP_FORMA_PAGTO').AsInteger;
        ParamByName('CFIP_VALOR').AsCurrency       := qryEstacao.FieldByName('CFIP_VALOR').AsCurrency;
        ParamByName('CFIP_STATUS').AsString        := qryEstacao.FieldByName('CFIP_STATUS').AsString;
        ParamByName('CFIP_ESPECIE_MOEDA').AsString := qryEstacao.FieldByName('CFIP_ESPECIE_MOEDA').AsString;
        ExecSQL;
      end;
      frmManComunicaPDV.mmoInf.Lines.Add('Atualizando registro: ' + IntToStr(qryEstacao.RecNo) + ' - Importando Totalizadores.');
      qryEstacao.Next;
    end;

    if (DMConexaoTerminalPDV.fdtrnsTerminal.Active) then
    DMConexaoTerminalPDV.fdtrnsTerminal.Commit;

    frmManComunicaPDV.mmoInf.Lines.Add('Parcelas importadas com sucesso.');
    frmManComunicaPDV.mmoInf.Lines.Add('');
    frmManComunicaPDV.mmoInf.Lines.Add('Terminal sincronizado com sucesso.');
    frmManComunicaPDV.mmoInf.Lines.Add('');
  end;
end;

function ImportaRecebimento(pIdCupomLocal : integer) : Boolean;
var
  qryServidorMestre, qryEstacaoMestre : TFDQuery;
  iNumRecebimento, iNumRecebimentoLocal : Integer;
begin
  qryServidorMestre := TFDQuery.Create(nil);
  qryServidorMestre.Connection := DMBase.fdconBase;
  qryServidorMestre.Transaction := dmbase.fdtrnsBase;

  qryEstacaoMestre := TFDQuery.Create(nil);
  qryEstacaoMestre.Connection := DMConexaoTerminalPDV.fdconTerminal;
  qryEstacaoMestre.Transaction := DMConexaoTerminalPDV.fdtrnsTerminal;

  iNumRecebimentoLocal := 0;
  iNumRecebimento := 0;

  frmManComunicaPDV.mmoInf.Lines.Add('Aguarde : Iniciando importação.');
  frmManComunicaPDV.mmoInf.Lines.Add('');
  frmManComunicaPDV.mmoInf.Lines.Add('');

  {Seleção dos campos dos dados dos Recebimentos.}
  with qryEstacaoMestre do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                                 ');
    SQL.Add('    tb_recebimento.rec_id,                             ');
    SQL.Add('    tb_recebimento.rec_empresa,                        ');
    SQL.Add('    tb_recebimento.rec_tipo,                           ');
    SQL.Add('    tb_recebimento.rec_status,                         ');
    SQL.Add('    tb_recebimento.rec_cliente,                        ');
    SQL.Add('    tb_recebimento.rec_dt_emissao,                     ');
    SQL.Add('    tb_recebimento.rec_dt_vencimento,                  ');
    SQL.Add('    tb_recebimento.rec_dt_lancamento,                  ');
    SQL.Add('    tb_recebimento.rec_documento,                      ');
    SQL.Add('    tb_recebimento.rec_valor,                          ');
    SQL.Add('    tb_recebimento.rec_valor_desconto,                 ');
    SQL.Add('    tb_recebimento.rec_valor_acrescimo,                ');
    SQL.Add('    tb_recebimento.rec_usuario,                        ');
    SQL.Add('    tb_recebimento.rec_aberto,                         ');
    SQL.Add('    tb_recebimento.rec_selecionado,                    ');
    SQL.Add('    tb_recebimento.rec_observacao,                     ');
    SQL.Add('    tb_recebimento.rec_origem,                         ');
    SQL.Add('    tb_recebimento.rec_id_origem,                      ');
    SQL.Add('    tb_recebimento.rec_serie,                          ');
    SQL.Add('    tb_recebimento.rec_valor_desc_cartao,              ');
    SQL.Add('    tb_recebimento.rec_pago_cartao,                    ');
    SQL.Add('    tb_recebimento.rec_sistema,                        ');
    SQL.Add('    tb_recebimento.rec_boleto,                         ');
    SQL.Add('    tb_recebimento.rec_venda,                          ');
    SQL.Add('    tb_recebimento.rec_plano_contas                    ');
    SQL.Add('from tb_recebimento                                    ');
    SQL.Add('where                                                  ');
    SQL.Add('   (                                                   ');
    SQL.Add('       (tb_recebimento.rec_empresa = :rec_empresa)     ');
    SQL.Add('and                                                    ');
    SQL.Add('       (tb_recebimento.rec_id_origem = :rec_id_origem) ');
    SQL.Add('and                                                    ');
    SQL.Add('       (tb_recebimento.rec_origem = ''CP.FISCAL'')     ');
    SQL.Add('    )                                                  ');
    ParamByName('rec_empresa').AsInteger := TGLOBAL.GetInstance.EmpId;
    ParamByName('rec_id_origem').AsInteger := pIdCupomLocal;
    Open();
  end;

  if (qryEstacaoMestre.RecordCount > 0) then
  begin
    qryEstacaoMestre.First;

    while not qryEstacaoMestre.Eof do
    begin
      with qryServidorMestre do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update or insert into TB_RECEBIMENTO (REC_ID, REC_EMPRESA, REC_TIPO, REC_STATUS, REC_CLIENTE, REC_DT_EMISSAO,            ');
        SQL.Add('                                      REC_DT_VENCIMENTO, REC_DT_LANCAMENTO, REC_DOCUMENTO, REC_VALOR,                    ');
        SQL.Add('                                      REC_VALOR_DESCONTO, REC_VALOR_ACRESCIMO, REC_USUARIO, REC_ABERTO, REC_SELECIONADO, ');
        SQL.Add('                                      REC_OBSERVACAO, REC_ORIGEM, REC_ID_ORIGEM, REC_SERIE, REC_VALOR_DESC_CARTAO,       ');
        SQL.Add('                                      REC_PAGO_CARTAO, REC_SISTEMA, REC_BOLETO, REC_VENDA, REC_PLANO_CONTAS)             ');
        SQL.Add('values (:REC_ID, :REC_EMPRESA, :REC_TIPO, :REC_STATUS, :REC_CLIENTE, :REC_DT_EMISSAO, :REC_DT_VENCIMENTO,                ');
        SQL.Add('        :REC_DT_LANCAMENTO, :REC_DOCUMENTO, :REC_VALOR, :REC_VALOR_DESCONTO, :REC_VALOR_ACRESCIMO, :REC_USUARIO,         ');
        SQL.Add('        :REC_ABERTO, :REC_SELECIONADO, :REC_OBSERVACAO, :REC_ORIGEM, :REC_ID_ORIGEM, :REC_SERIE, :REC_VALOR_DESC_CARTAO, ');
        SQL.Add('        :REC_PAGO_CARTAO, :REC_SISTEMA, :REC_BOLETO, :REC_VENDA, :REC_PLANO_CONTAS)                                      ');
        SQL.Add('matching (REC_ID, REC_EMPRESA)                                                                                           ');

        ParamByName('REC_EMPRESA').AsInteger            := TGlobal.GetInstance.EmpId;
        iNumRecebimentoLocal                            := qryEstacaoMestre.FieldByName('REC_ID').AsInteger;
        iNumRecebimento                                 := TGlobal.GetInstance.proximoID('TB_RECEBIMENTO');
        ParamByName('REC_ID').AsInteger                 := iNumRecebimento;
        ParamByName('REC_TIPO').AsString                := qryEstacaoMestre.FieldByName('REC_TIPO').AsString;
        ParamByName('REC_STATUS').AsString              := qryEstacaoMestre.FieldByName('REC_STATUS').AsString;
        ParamByName('REC_CLIENTE').AsInteger            := qryEstacaoMestre.FieldByName('REC_CLIENTE').AsInteger;
        ParamByName('REC_DT_EMISSAO').AsDate            := qryEstacaoMestre.FieldByName('REC_DT_EMISSAO').AsDateTime;
        ParamByName('REC_DT_VENCIMENTO').AsDate         := qryEstacaoMestre.FieldByName('REC_DT_VENCIMENTO').AsDateTime;
        ParamByName('REC_DT_LANCAMENTO').AsDate         := qryEstacaoMestre.FieldByName('REC_DT_LANCAMENTO').AsDateTime;
        ParamByName('REC_DOCUMENTO').AsString           := qryEstacaoMestre.FieldByName('REC_DOCUMENTO').AsString;
        ParamByName('REC_VALOR').AsCurrency             := qryEstacaoMestre.FieldByName('REC_VALOR').AsCurrency;
        ParamByName('REC_VALOR_DESCONTO').AsCurrency    := qryEstacaoMestre.FieldByName('REC_VALOR_DESCONTO').AsCurrency;
        ParamByName('REC_VALOR_ACRESCIMO').AsCurrency   := qryEstacaoMestre.FieldByName('REC_VALOR_ACRESCIMO').AsCurrency;
        ParamByName('REC_USUARIO').AsInteger            := qryEstacaoMestre.FieldByName('REC_USUARIO').AsInteger;
        ParamByName('REC_ABERTO').AsString              := qryEstacaoMestre.FieldByName('REC_ABERTO').AsString;
        ParamByName('REC_SELECIONADO').AsString         := qryEstacaoMestre.FieldByName('REC_SELECIONADO').AsString;
        ParamByName('REC_OBSERVACAO').AsBlob            := qryEstacaoMestre.FieldByName('REC_OBSERVACAO').AsString;
        ParamByName('REC_ORIGEM').AsString              := qryEstacaoMestre.FieldByName('REC_ORIGEM').AsString;
        ParamByName('REC_ID_ORIGEM').AsInteger          := qryEstacaoMestre.FieldByName('REC_ID_ORIGEM').AsInteger;
        ParamByName('REC_SERIE').AsString               := qryEstacaoMestre.FieldByName('REC_SERIE').AsString;
        ParamByName('REC_VALOR_DESC_CARTAO').AsCurrency := qryEstacaoMestre.FieldByName('REC_VALOR_DESC_CARTAO').AsCurrency;
        ParamByName('REC_PAGO_CARTAO').AsString         := qryEstacaoMestre.FieldByName('REC_PAGO_CARTAO').AsString;
        ParamByName('REC_SISTEMA').AsString             := qryEstacaoMestre.FieldByName('REC_SISTEMA').AsString;
        ParamByName('REC_BOLETO').AsString              := qryEstacaoMestre.FieldByName('REC_BOLETO').AsString;
        ParamByName('REC_VENDA').AsInteger              := qryEstacaoMestre.FieldByName('REC_VENDA').AsInteger;
        //ParamByName('REC_PLANO_CONTAS').AsInteger       := qryEstacaoMestre.FieldByName('REC_PLANO_CONTAS').AsInteger;

        ExecSQL;
      end;
      //Importar os itens do recebimento.
      ImportaRecebimentoItem(iNumRecebimentoLocal, iNumRecebimento);

      frmManComunicaPDV.mmoInf.Lines.Add('Atualizando registro: ' + IntToStr(qryEstacaoMestre.RecNo) + ' - Importando Totalizadores.');

      qryEstacaoMestre.Next;
    end;

    if (DMConexaoTerminalPDV.fdtrnsTerminal.Active) then
    DMConexaoTerminalPDV.fdtrnsTerminal.Commit;

    frmManComunicaPDV.mmoInf.Lines.Add('Recebimentos importados com sucesso.');
    frmManComunicaPDV.mmoInf.Lines.Add('');
    frmManComunicaPDV.mmoInf.Lines.Add('Terminal sincronizado com sucesso.');
    frmManComunicaPDV.mmoInf.Lines.Add('');
  end;
end;

function ImportaRecebimentoItem(pIdRecebimentoLocal, pIdRecebimento : integer) : Boolean;
var
  qryServidorDetalhe, qryEstacaoDetalhe : TFDQuery;
begin
  qryServidorDetalhe := TFDQuery.Create(nil);
  qryServidorDetalhe.Connection := DMBase.fdconBase;
  qryServidorDetalhe.Transaction := DMBase.fdtrnsBase;

  qryEstacaoDetalhe := TFDQuery.Create(nil);
  qryEstacaoDetalhe.Connection := DMConexaoTerminalPDV.fdconTerminal;
  qryEstacaoDetalhe.Transaction := DMConexaoTerminalPDV.fdtrnsTerminal;

  frmManComunicaPDV.mmoInf.Lines.Add('');
  frmManComunicaPDV.mmoInf.Lines.Add('Importando itens de Recebimentos...');
  frmManComunicaPDV.mmoInf.Lines.Add('');

  try
    with qryEstacaoDetalhe do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select                                                         ');
      SQL.Add('    tb_recebimento_item.rit_empresa,                           ');
      SQL.Add('    tb_recebimento_item.rit_recebimento,                       ');
      SQL.Add('    tb_recebimento_item.rit_sequencial,                        ');
      SQL.Add('    tb_recebimento_item.rit_acao,                              ');
      SQL.Add('    tb_recebimento_item.rit_dt_acao,                           ');
      SQL.Add('    tb_recebimento_item.rit_valor,                             ');
      SQL.Add('    tb_recebimento_item.rit_historico,                         ');
      SQL.Add('    tb_recebimento_item.rit_dt_lancamento,                     ');
      SQL.Add('    tb_recebimento_item.rit_origem_movimento,                  ');
      SQL.Add('    tb_recebimento_item.rit_origem_numero,                     ');
      SQL.Add('    tb_recebimento_item.rit_usuario,                           ');
      SQL.Add('    tb_recebimento_item.rit_especie_moeda                      ');
      SQL.Add('from tb_recebimento_item                                       ');
      SQL.Add('where                                                          ');
      SQL.Add('   (                                                           ');
      SQL.Add('      (tb_recebimento_item.rit_empresa = :rit_empresa)         ');
      SQL.Add('and                                                            ');
      SQL.Add('      (tb_recebimento_item.rit_recebimento = :rit_recebimento) ');
      SQL.Add('   )                                                           ');
      ParamByName('rit_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      ParamByName('rit_recebimento').AsInteger := pIdRecebimentoLocal;
      Open();
    end;

    qryEstacaoDetalhe.First;

    while not qryEstacaoDetalhe.Eof do
    begin
      with qryServidorDetalhe do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update or insert into TB_RECEBIMENTO_ITEM (RIT_EMPRESA, RIT_RECEBIMENTO, RIT_SEQUENCIAL, RIT_ACAO, RIT_DT_ACAO, ');
        SQL.Add('                                           RIT_VALOR, RIT_HISTORICO, RIT_DT_LANCAMENTO, RIT_ORIGEM_MOVIMENTO,   ');
        SQL.Add('                                           RIT_ORIGEM_NUMERO, RIT_USUARIO, RIT_ESPECIE_MOEDA)                   ');
        SQL.Add('values (:RIT_EMPRESA, :RIT_RECEBIMENTO, :RIT_SEQUENCIAL, :RIT_ACAO, :RIT_DT_ACAO, :RIT_VALOR, :RIT_HISTORICO,   ');
        SQL.Add('        :RIT_DT_LANCAMENTO, :RIT_ORIGEM_MOVIMENTO, :RIT_ORIGEM_NUMERO, :RIT_USUARIO, :RIT_ESPECIE_MOEDA)        ');
        SQL.Add('matching (RIT_EMPRESA, RIT_RECEBIMENTO, RIT_SEQUENCIAL)                                                         ');
        ParamByName('RIT_EMPRESA').AsInteger         := TGlobal.GetInstance.EmpId;
        ParamByName('RIT_RECEBIMENTO').AsInteger     := pIdRecebimento;
        ParamByName('RIT_SEQUENCIAL').AsInteger      := qryEstacaoDetalhe.FieldByName('RIT_SEQUENCIAL').AsInteger;
        ParamByName('RIT_ACAO').AsString             := qryEstacaoDetalhe.FieldByName('RIT_ACAO').AsString;
        ParamByName('RIT_DT_ACAO').AsDate            := qryEstacaoDetalhe.FieldByName('RIT_DT_ACAO').AsDateTime;
        ParamByName('RIT_VALOR').AsCurrency          := qryEstacaoDetalhe.FieldByName('RIT_VALOR').AsCurrency;
        ParamByName('RIT_HISTORICO').AsString        := qryEstacaoDetalhe.FieldByName('RIT_HISTORICO').AsString;
        ParamByName('RIT_DT_LANCAMENTO').AsDate      := qryEstacaoDetalhe.FieldByName('RIT_DT_LANCAMENTO').AsDateTime;
        ParamByName('RIT_ORIGEM_MOVIMENTO').AsString := qryEstacaoDetalhe.FieldByName('RIT_ORIGEM_MOVIMENTO').AsString;
        ParamByName('RIT_ORIGEM_NUMERO').AsInteger   := qryEstacaoDetalhe.FieldByName('RIT_ORIGEM_NUMERO').AsInteger;
        ParamByName('RIT_USUARIO').AsInteger         := qryEstacaoDetalhe.FieldByName('RIT_USUARIO').AsInteger;
        ParamByName('RIT_ESPECIE_MOEDA').AsString    := qryEstacaoDetalhe.FieldByName('RIT_ESPECIE_MOEDA').AsString;
        ExecSQL;
      end;
      qryEstacaoDetalhe.Next;
    end;
  finally
    if (DMConexaoTerminalPDV.fdtrnsTerminal.Active) then
      DMConexaoTerminalPDV.fdtrnsTerminal.CommitRetaining;

    FreeAndNil(qryServidorDetalhe);
    FreeAndNil(qryEstacaoDetalhe);
  end;
  frmManComunicaPDV.mmoInf.Lines.Add('Itens de Recebimentos importados com sucesso.');
  frmManComunicaPDV.mmoInf.Lines.Add('');
end;

function ImportaReducaoZ() : Boolean;
var
  qryReducaoMestre, qryEstacaoMestre : TFDQuery;
  iNumReducao, iNumReducaoLocal : Integer;
begin
  qryReducaoMestre := TFDQuery.Create(nil);
  qryReducaoMestre.Connection := DMBase.fdconBase;
  qryReducaoMestre.Transaction := dmbase.fdtrnsBase;

  qryEstacaoMestre := TFDQuery.Create(nil);
  qryEstacaoMestre.Connection := DMConexaoTerminalPDV.fdconTerminal;
  qryEstacaoMestre.Transaction := DMConexaoTerminalPDV.fdtrnsTerminal;

  iNumReducaoLocal := 0;
  iNumReducao := 0;

  frmManComunicaPDV.mmoInf.Lines.Add('Aguarde : Iniciando importação.');
  frmManComunicaPDV.mmoInf.Lines.Add('');
  frmManComunicaPDV.mmoInf.Lines.Add('');

  {Seleção dos campos dos dados da Capa da Redução Z.}
  with qryEstacaoMestre do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                                                         ');
    SQL.Add('    tb_ecf_reducao_z.rdz_empresa,                              ');
    SQL.Add('    tb_ecf_reducao_z.rdz_id,                                   ');
    SQL.Add('    tb_ecf_reducao_z.rdz_ecf,                                  ');
    SQL.Add('    tb_ecf_reducao_z.rdz_data_emissao,                         ');
    SQL.Add('    tb_ecf_reducao_z.rdz_hora_emissao,                         ');
    SQL.Add('    tb_ecf_reducao_z.rdz_coo,                                  ');
    SQL.Add('    tb_ecf_reducao_z.rdz_crz,                                  ');
    SQL.Add('    tb_ecf_reducao_z.rdz_gnf,                                  ');
    SQL.Add('    tb_ecf_reducao_z.rdz_cro,                                  ');
    SQL.Add('    tb_ecf_reducao_z.rdz_ccf,                                  ');
    SQL.Add('    tb_ecf_reducao_z.rdz_cfd,                                  ');
    SQL.Add('    tb_ecf_reducao_z.rdz_cdc,                                  ');
    SQL.Add('    tb_ecf_reducao_z.rdz_grg,                                  ');
    SQL.Add('    tb_ecf_reducao_z.rdz_gnfc,                                 ');
    SQL.Add('    tb_ecf_reducao_z.rdz_cfc,                                  ');
    SQL.Add('    tb_ecf_reducao_z.rdz_ncn,                                  ');
    SQL.Add('    tb_ecf_reducao_z.rdz_ccdc,                                 ');
    SQL.Add('    tb_ecf_reducao_z.rdz_data_movimento,                       ');
    SQL.Add('    tb_ecf_reducao_z.rdz_grande_total,                         ');
    SQL.Add('    tb_ecf_reducao_z.rdz_venda_bruta,                          ');
    SQL.Add('    tb_ecf_reducao_z.rdz_icms_total,                           ');
    SQL.Add('    tb_ecf_reducao_z.rdz_icms_cancelamento,                    ');
    SQL.Add('    tb_ecf_reducao_z.rdz_icms_desconto,                        ');
    SQL.Add('    tb_ecf_reducao_z.rdz_icms_acrescimo,                       ');
    SQL.Add('    tb_ecf_reducao_z.rdz_issqn_total,                          ');
    SQL.Add('    tb_ecf_reducao_z.rdz_issqn_cancelamento,                   ');
    SQL.Add('    tb_ecf_reducao_z.rdz_issqn_desconto,                       ');
    SQL.Add('    tb_ecf_reducao_z.rdz_issqn_acrescimo,                      ');
    SQL.Add('    tb_ecf_reducao_z.rdz_opfn_total,                           ');
    SQL.Add('    tb_ecf_reducao_z.rdz_opfn_cancelamento,                    ');
    SQL.Add('    tb_ecf_reducao_z.rdz_opfn_desconto,                        ');
    SQL.Add('    tb_ecf_reducao_z.rdz_opfn_acrescimo,                       ');
    SQL.Add('    tb_ecf_reducao_z.rdz_troco_total,                          ');
    SQL.Add('    tb_ecf_reducao_z.rdz_venda_liquida,                        ');
    SQL.Add('    tb_ecf_reducao_z.rdz_ccfc,                                 ');
    SQL.Add('    tb_ecf_reducao_z.rdz_coo_inicial,                          ');
    SQL.Add('    tb_ecf_reducao_z.rdz_coo_final,                            ');
    SQL.Add('    tb_ecf_reducao_z.rdz_status_importacao                     ');
    SQL.Add('from tb_ecf_reducao_z                                          ');
    SQL.Add('where                                                          ');
    SQL.Add('   (                                                           ');
    SQL.Add('       (tb_ecf_reducao_z.rdz_empresa = :rdz_empresa)           ');
    SQL.Add('and                                                            ');
    SQL.Add('       (tb_ecf_reducao_z.rdz_status_importacao = ''N'') or     ');
    SQL.Add('       (tb_ecf_reducao_z.rdz_status_importacao = '''')         ');
    SQL.Add('    )                                                          ');
    ParamByName('rdz_empresa').AsInteger := TGLOBAL.GetInstance.EmpId;
    Open();
  end;

  if (qryEstacaoMestre.RecordCount > 0) then
  begin
    qryEstacaoMestre.First;

    while not qryEstacaoMestre.Eof do
    begin
      with qryReducaoMestre do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update or insert into TB_ECF_REDUCAO_Z (RDZ_EMPRESA, RDZ_ID, RDZ_ECF, RDZ_DATA_EMISSAO, RDZ_HORA_EMISSAO, RDZ_COO,        ');
        SQL.Add('                                        RDZ_CRZ, RDZ_GNF, RDZ_CRO, RDZ_CCF, RDZ_CFD, RDZ_CDC, RDZ_GRG, RDZ_GNFC,          ');
        SQL.Add('                                        RDZ_CFC, RDZ_NCN, RDZ_CCDC, RDZ_DATA_MOVIMENTO, RDZ_GRANDE_TOTAL,                 ');
        SQL.Add('                                        RDZ_VENDA_BRUTA, RDZ_ICMS_TOTAL, RDZ_ICMS_CANCELAMENTO, RDZ_ICMS_DESCONTO,        ');
        SQL.Add('                                        RDZ_ICMS_ACRESCIMO, RDZ_ISSQN_TOTAL, RDZ_ISSQN_CANCELAMENTO, RDZ_ISSQN_DESCONTO,  ');
        SQL.Add('                                        RDZ_ISSQN_ACRESCIMO, RDZ_OPFN_TOTAL, RDZ_OPFN_CANCELAMENTO, RDZ_OPFN_DESCONTO,    ');
        SQL.Add('                                        RDZ_OPFN_ACRESCIMO, RDZ_TROCO_TOTAL, RDZ_VENDA_LIQUIDA, RDZ_CCFC,                 ');
        SQL.Add('                                        RDZ_COO_INICIAL, RDZ_COO_FINAL, RDZ_STATUS_IMPORTACAO)                            ');
        SQL.Add('values (:RDZ_EMPRESA, :RDZ_ID, :RDZ_ECF, :RDZ_DATA_EMISSAO, :RDZ_HORA_EMISSAO, :RDZ_COO, :RDZ_CRZ, :RDZ_GNF, :RDZ_CRO,    ');
        SQL.Add('        :RDZ_CCF, :RDZ_CFD, :RDZ_CDC, :RDZ_GRG, :RDZ_GNFC, :RDZ_CFC, :RDZ_NCN, :RDZ_CCDC, :RDZ_DATA_MOVIMENTO,            ');
        SQL.Add('        :RDZ_GRANDE_TOTAL, :RDZ_VENDA_BRUTA, :RDZ_ICMS_TOTAL, :RDZ_ICMS_CANCELAMENTO, :RDZ_ICMS_DESCONTO,                 ');
        SQL.Add('        :RDZ_ICMS_ACRESCIMO, :RDZ_ISSQN_TOTAL, :RDZ_ISSQN_CANCELAMENTO, :RDZ_ISSQN_DESCONTO, :RDZ_ISSQN_ACRESCIMO,        ');
        SQL.Add('        :RDZ_OPFN_TOTAL, :RDZ_OPFN_CANCELAMENTO, :RDZ_OPFN_DESCONTO, :RDZ_OPFN_ACRESCIMO, :RDZ_TROCO_TOTAL,               ');
        SQL.Add('        :RDZ_VENDA_LIQUIDA, :RDZ_CCFC, :RDZ_COO_INICIAL, :RDZ_COO_FINAL, :RDZ_STATUS_IMPORTACAO)                          ');
        SQL.Add('matching (RDZ_EMPRESA, RDZ_ID)                                                                                            ');

        ParamByName('RDZ_EMPRESA').AsInteger             := TGlobal.GetInstance.EmpId;
        iNumReducaoLocal                                 := qryEstacaoMestre.FieldByName('RDZ_ID').AsInteger;
        iNumReducao                                      := TGlobal.GetInstance.proximoID('TB_ECF_REDUCAO_Z');
        ParamByName('RDZ_ID').AsInteger                  := iNumReducao;
        ParamByName('RDZ_ECF').AsInteger                 := qryEstacaoMestre.FieldByName('RDZ_ECF').AsInteger;
        ParamByName('RDZ_DATA_EMISSAO').AsDate           := qryEstacaoMestre.FieldByName('RDZ_DATA_EMISSAO').AsDateTime;
        ParamByName('RDZ_HORA_EMISSAO').AsTime           := qryEstacaoMestre.FieldByName('RDZ_HORA_EMISSAO').AsDateTime;
        ParamByName('RDZ_COO').AsString                  := qryEstacaoMestre.FieldByName('RDZ_COO').AsString;
        ParamByName('RDZ_CRZ').AsString                  := qryEstacaoMestre.FieldByName('RDZ_CRZ').AsString;
        ParamByName('RDZ_GNF').AsString                  := qryEstacaoMestre.FieldByName('RDZ_GNF').AsString;
        ParamByName('RDZ_CRO').AsString                  := qryEstacaoMestre.FieldByName('RDZ_CRO').AsString;
        ParamByName('RDZ_CCF').AsString                  := qryEstacaoMestre.FieldByName('RDZ_CCF').AsString;
        ParamByName('RDZ_CFD').AsString                  := qryEstacaoMestre.FieldByName('RDZ_CFD').AsString;
        ParamByName('RDZ_CDC').AsString                  := qryEstacaoMestre.FieldByName('RDZ_CDC').AsString;
        ParamByName('RDZ_GRG').AsString                  := qryEstacaoMestre.FieldByName('RDZ_GRG').AsString;
        ParamByName('RDZ_GNFC').AsString                 := qryEstacaoMestre.FieldByName('RDZ_GNFC').AsString;
        ParamByName('RDZ_CFC').AsString                  := qryEstacaoMestre.FieldByName('RDZ_CFC').AsString;
        ParamByName('RDZ_NCN').AsString                  := qryEstacaoMestre.FieldByName('RDZ_NCN').AsString;
        ParamByName('RDZ_CCDC').AsString                 := qryEstacaoMestre.FieldByName('RDZ_CCDC').AsString;
        ParamByName('RDZ_DATA_MOVIMENTO').AsDate         := qryEstacaoMestre.FieldByName('RDZ_DATA_MOVIMENTO').AsDateTime;
        ParamByName('RDZ_GRANDE_TOTAL').AsCurrency       := qryEstacaoMestre.FieldByName('RDZ_GRANDE_TOTAL').AsCurrency;
        ParamByName('RDZ_VENDA_BRUTA').AsCurrency        := qryEstacaoMestre.FieldByName('RDZ_VENDA_BRUTA').AsCurrency;
        ParamByName('RDZ_ICMS_TOTAL').AsCurrency         := qryEstacaoMestre.FieldByName('RDZ_ICMS_TOTAL').AsCurrency;
        ParamByName('RDZ_ICMS_CANCELAMENTO').AsCurrency  := qryEstacaoMestre.FieldByName('RDZ_ICMS_CANCELAMENTO').AsCurrency;
        ParamByName('RDZ_ICMS_DESCONTO').AsCurrency      := qryEstacaoMestre.FieldByName('RDZ_ICMS_DESCONTO').AsCurrency;
        ParamByName('RDZ_ICMS_ACRESCIMO').AsCurrency     := qryEstacaoMestre.FieldByName('RDZ_ICMS_ACRESCIMO').AsCurrency;
        ParamByName('RDZ_ISSQN_TOTAL').AsCurrency        := qryEstacaoMestre.FieldByName('RDZ_ISSQN_TOTAL').AsCurrency;
        ParamByName('RDZ_ISSQN_CANCELAMENTO').AsCurrency := qryEstacaoMestre.FieldByName('RDZ_ISSQN_CANCELAMENTO').AsCurrency;
        ParamByName('RDZ_ISSQN_DESCONTO').AsCurrency     := qryEstacaoMestre.FieldByName('RDZ_ISSQN_DESCONTO').AsCurrency;
        ParamByName('RDZ_ISSQN_ACRESCIMO').AsCurrency    := qryEstacaoMestre.FieldByName('RDZ_ISSQN_ACRESCIMO').AsCurrency;
        ParamByName('RDZ_OPFN_TOTAL').AsCurrency         := qryEstacaoMestre.FieldByName('RDZ_OPFN_TOTAL').AsCurrency;
        ParamByName('RDZ_OPFN_CANCELAMENTO').AsCurrency  := qryEstacaoMestre.FieldByName('RDZ_OPFN_CANCELAMENTO').AsCurrency;
        ParamByName('RDZ_OPFN_DESCONTO').AsCurrency      := qryEstacaoMestre.FieldByName('RDZ_OPFN_DESCONTO').AsCurrency;
        ParamByName('RDZ_OPFN_ACRESCIMO').AsCurrency     := qryEstacaoMestre.FieldByName('RDZ_OPFN_ACRESCIMO').AsCurrency;
        ParamByName('RDZ_TROCO_TOTAL').AsCurrency        := qryEstacaoMestre.FieldByName('RDZ_TROCO_TOTAL').AsCurrency;
        ParamByName('RDZ_VENDA_LIQUIDA').AsCurrency      := qryEstacaoMestre.FieldByName('RDZ_VENDA_LIQUIDA').AsCurrency;
        ParamByName('RDZ_CCFC').AsString                 := qryEstacaoMestre.FieldByName('RDZ_CCFC').AsString;
        ParamByName('RDZ_COO_INICIAL').AsString          := qryEstacaoMestre.FieldByName('RDZ_COO_INICIAL').AsString;
        ParamByName('RDZ_COO_FINAL').AsString            := qryEstacaoMestre.FieldByName('RDZ_COO_FINAL').AsString;
        ParamByName('RDZ_STATUS_IMPORTACAO').AsString    := qryEstacaoMestre.FieldByName('RDZ_STATUS_IMPORTACAO').AsString;

        ExecSQL;
      end;

      //Importar os itens da redução Z.
      ImportaReducaoZDetalhe(iNumReducaoLocal, iNumReducao);

      frmManComunicaPDV.mmoInf.Lines.Add('Atualizando registro: ' + IntToStr(qryEstacaoMestre.RecNo) + ' - Importando Totalizadores.');

      {Atualiza status dos itens da redução Z}
      if AtualizaStatusReducaoZ(qryEstacaoMestre.FieldByName('RDZ_ID').AsInteger) = True then
        frmManComunicaPDV.mmoInf.Lines.Add('Atualizando registro: ' + IntToStr(qryEstacaoMestre.RecNo) + ' - Atualizando Status da Redução.')
      else
        raise Exception.Create('Não foi possível atualizar status da Redução nº ' + qryEstacaoMestre.FieldByName('RDZ_ID').AsString);

      qryEstacaoMestre.Next;
    end;

    if (DMConexaoTerminalPDV.fdtrnsTerminal.Active) then
    DMConexaoTerminalPDV.fdtrnsTerminal.Commit;

    frmManComunicaPDV.mmoInf.Lines.Add('Reduções Z importadas com sucesso.');
    frmManComunicaPDV.mmoInf.Lines.Add('');
    frmManComunicaPDV.mmoInf.Lines.Add('Terminal sincronizado com sucesso.');
    frmManComunicaPDV.mmoInf.Lines.Add('');
  end;
end;

function ImportaReducaoZDetalhe(IdReducaoLocal, IdReducao : Integer) : Boolean;
var
  qryServidorDetalhe, qryEstacaoDetalhe : TFDQuery;
begin
  qryServidorDetalhe := TFDQuery.Create(nil);
  qryServidorDetalhe.Connection := DMBase.fdconBase;
  qryServidorDetalhe.Transaction := DMBase.fdtrnsBase;

  qryEstacaoDetalhe := TFDQuery.Create(nil);
  qryEstacaoDetalhe.Connection := DMConexaoTerminalPDV.fdconTerminal;
  qryEstacaoDetalhe.Transaction := DMConexaoTerminalPDV.fdtrnsTerminal;

  frmManComunicaPDV.mmoInf.Lines.Add('');
  frmManComunicaPDV.mmoInf.Lines.Add('Importando itens da Redução Z...');
  frmManComunicaPDV.mmoInf.Lines.Add('');

  try
    with qryEstacaoDetalhe do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select                                             ');
      SQL.Add('    tb_ecf_reducao_z_item.rdzi_empresa,            ');
      SQL.Add('    tb_ecf_reducao_z_item.rdzi_red,                ');
      SQL.Add('    tb_ecf_reducao_z_item.rdzi_id,                 ');
      SQL.Add('    tb_ecf_reducao_z_item.rdzi_indice,             ');
      SQL.Add('    tb_ecf_reducao_z_item.rdzi_tipo,               ');
      SQL.Add('    tb_ecf_reducao_z_item.rdzi_descricao,          ');
      SQL.Add('    tb_ecf_reducao_z_item.rdzi_aliquota,           ');
      SQL.Add('    tb_ecf_reducao_z_item.rdzi_total               ');
      SQL.Add('from tb_ecf_reducao_z_item                         ');
      SQL.Add('where                                              ');
      SQL.Add('   (                                               ');
      SQL.Add('      (tb_ecf_reducao_z_item.rdzi_red = :rdzi_red) ');
      SQL.Add('   )                                               ');
      ParamByName('rdzi_red').AsInteger := IdReducaoLocal;
      Open();
    end;

    qryEstacaoDetalhe.First;

    while not qryEstacaoDetalhe.Eof do
    begin
      with qryServidorDetalhe do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update or insert into TB_ECF_REDUCAO_Z_ITEM (RDZI_EMPRESA, RDZI_RED, RDZI_ID, RDZI_INDICE, RDZI_TIPO, RDZI_DESCRICAO,  ');
        SQL.Add('                                             RDZI_ALIQUOTA, RDZI_TOTAL)                                                ');
        SQL.Add('values (:RDZI_EMPRESA, :RDZI_RED, :RDZI_ID, :RDZI_INDICE, :RDZI_TIPO, :RDZI_DESCRICAO, :RDZI_ALIQUOTA, :RDZI_TOTAL)    ');
        SQL.Add('matching (RDZI_EMPRESA, RDZI_RED, RDZI_ID)                                                                             ');

        ParamByName('RDZI_EMPRESA').AsInteger    := TGlobal.GetInstance.EmpId;
        ParamByName('RDZI_RED').AsInteger        := IdReducao;
        ParamByName('RDZI_ID').AsInteger         := qryEstacaoDetalhe.FieldByName('RDZI_ID').AsInteger;
        ParamByName('RDZI_INDICE').AsString      := qryEstacaoDetalhe.FieldByName('RDZI_INDICE').AsString;
        ParamByName('RDZI_TIPO').AsString        := qryEstacaoDetalhe.FieldByName('RDZI_TIPO').AsString;
        ParamByName('RDZI_DESCRICAO').AsString   := qryEstacaoDetalhe.FieldByName('RDZI_DESCRICAO').AsString;
        ParamByName('RDZI_ALIQUOTA').AsCurrency  := qryEstacaoDetalhe.FieldByName('RDZI_ALIQUOTA').AsCurrency;
        ParamByName('RDZI_TOTAL').AsCurrency     := qryEstacaoDetalhe.FieldByName('RDZI_TOTAL').AsCurrency;
        ExecSQL;
      end;
      qryEstacaoDetalhe.Next;
    end;
  finally
    if (DMConexaoTerminalPDV.fdtrnsTerminal.Active) then
      DMConexaoTerminalPDV.fdtrnsTerminal.CommitRetaining;

    FreeAndNil(qryServidorDetalhe);
    FreeAndNil(qryEstacaoDetalhe);
  end;
  frmManComunicaPDV.mmoInf.Lines.Add('Itens da Redução Z importados com sucesso.');
  frmManComunicaPDV.mmoInf.Lines.Add('');
end;

function AtualizaStatusReducaoZ(pIdReducao : integer) : Boolean;
var
  qryAtualiza : TFDQuery;
begin
  qryAtualiza := TFDQuery.Create(nil);
  qryAtualiza.Connection := DMConexaoTerminalPDV.fdconTerminal;
  qryAtualiza.Transaction := DMConexaoTerminalPDV.fdtrnsTerminal;
  Result := False;
  try
    try
      with qryAtualiza do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update TB_ECF_REDUCAO_Z set RDZ_STATUS_IMPORTACAO = :RDZ_STATUS_IMPORTACAO where (RDZ_ID = :RDZ_ID) and (RDZ_EMPRESA = :RDZ_EMPRESA)');        ParamByName('RDZ_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
        ParamByName('RDZ_ID').AsInteger  := pIdReducao;
        ParamByName('RDZ_STATUS_IMPORTACAO').AsString := 'S';
        ExecSQL;
      end;
      Result := True;
    except
      Result := False;
    end;
    if (DMConexaoTerminalPDV.fdtrnsTerminal.Active) then
      DMConexaoTerminalPDV.fdtrnsTerminal.CommitRetaining;
  finally
    qryAtualiza.Destroy;
  end;
end;

end.
