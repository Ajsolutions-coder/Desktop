unit UClassContaBancaria;

interface

uses UClassGlobal, UDMContaBancaria, DB, FireDAC.Comp.Client, UDMBase, SysUtils, UClassAgencia,
  UClassMovContaRealizado, UClassMovimentoCaixa;

Type
  TContaBancaria = Class
  Protected
    FCbcEmpresa        : Integer;
    FCbcBanco          : string;
    FCbcBancoAgencia   : TAgencia;
    FCbcNumeroConta   : string;
    FCbcDtLancamento   : TDateTime;
    FCbcDtAbertura     : TDate;
    FCbcTitular        : string;
    FCbcLimite         : Currency;
    FCbcStatus         : string;
    FCbcContaAtivo     : Integer;
    FCbcContaBoletos   : Integer;
    FCbcContaDespesas  : Integer;
    FCbcContaDesconto  : Integer;
    FCbcUltimoCheque   : Integer;
    FCbcValorCheque    : Currency;
  Published
    property CbcEmpresa        : Integer read FCbcEmpresa        write FCbcEmpresa        ;
    property CbcBanco          : string read FCbcBanco           write FCbcBanco          ;
    property CbcBancoAgencia   : TAgencia read FCbcBancoAgencia  write FCbcBancoAgencia   ;
    property CbcNumeroConta    : string read FCbcNumeroConta     write FCbcNumeroConta    ;
    property CbcDtLancamento   : TDateTime read FCbcDtLancamento write FCbcDtLancamento   ;
    property CbcDtAbertura     : TDate read FCbcDtAbertura       write FCbcDtAbertura     ;
    property CbcTitular        : string read FCbcTitular         write FCbcTitular        ;
    property CbcLimite         : Currency read FCbcLimite        write FCbcLimite         ;
    property CbcStatus         : string read FCbcStatus          write FCbcStatus         ;
    property CbcContaAtivo     : Integer read FCbcContaAtivo     write FCbcContaAtivo     ;
    property CbcContaBoletos   : Integer read FCbcContaBoletos     write FCbcContaBoletos     ;
    property CbcContaDespesas  : Integer read FCbcContaDespesas  write FCbcContaDespesas  ;
    property CbcContaDesconto  : Integer read FCbcContaDesconto  write FCbcContaDesconto  ;
    property CbcUltimoCheque   : Integer read FCbcUltimoCheque     write FCbcUltimoCheque     ;
    property CbcValorCheque    : Currency read FCbcValorCheque        write FCbcValorCheque         ;
  End;

  TContaBancariaMov = Class
  Protected
    FCbcmId               : Integer;
    FCbcmBanco            : string;
    FCbcmBancoAgencia     : string;
    FCbcmNumeroConta      : string;
    FCbcmDebitoCredito    : string;
    FCbcmDtEmissao        : TDate;
    FCbcmValor            : Currency;
    FCbcmCompensado       : string;
    FCbcmDtCompensado     : TDate;
    FCbcmDtAgendado       : TDate;
    FCbcmUsuario          : Integer;
    FCbcmDtLancamento     : TDateTime;
    FCbcmHistorico        : string;
    FCbcmObservacao       : string;
    FCbcmOrigem           : string;
    FCbcmIdOrigem         : Integer;
    FCbcmStatus           : string;

    FCbcmSacCedNome        : string;
    FCbcmSacCedCNPJCPF     : string;
    FCbcmSacCedConta       : string;
    FCbcmSacCedAgencia     : string;
    FCbcmSacCedBanco       : string;
    FCbcmCliente           : Integer;
    FCbcmFornecedor        : Integer;

  Published
    property CbcmId                  : Integer read FCbcmId                 write FCbcmId                  ;
    property CbcmBanco               : string read FCbcmBanco               write FCbcmBanco               ;
    property CbcmBancoAgencia        : string read FCbcmBancoAgencia        write FCbcmBancoAgencia        ;
    property CbcmNumeroConta         : string read FCbcmNumeroConta         write FCbcmNumeroConta         ;
    property CbcmDebitoCredito       : string read FCbcmDebitoCredito       write FCbcmDebitoCredito       ;
    property CbcmDtEmissao           : TDate read FCbcmDtEmissao            write FCbcmDtEmissao           ;
    property CbcmValor               : Currency read FCbcmValor             write FCbcmValor               ;
    property CbcmCompensado          : string read FCbcmCompensado          write FCbcmCompensado          ;
    property CbcmDtCompensado        : TDate read FCbcmDtCompensado         write FCbcmDtCompensado        ;
    property CbcmDtAgendado          : TDate read FCbcmDtAgendado           write FCbcmDtAgendado          ;
    property CbcmUsuario             : Integer read FCbcmUsuario            write FCbcmUsuario             ;
    property CbcmDtLancamento        : TDateTime read FCbcmDtLancamento     write FCbcmDtLancamento        ;
    property CbcmHistorico           : string read FCbcmHistorico           write FCbcmHistorico           ;
    property CbcmObservacao          : string    read FCbcmObservacao       write FCbcmObservacao          ;
    property CbcmOrigem              : string    read FCbcmOrigem           write FCbcmOrigem              ;
    property CbcmIdOrigem            : integer   read FCbcmIdOrigem         write FCbcmIdOrigem            ;
    property CbcmStatus              : string    read FCbcmStatus           write FCbcmStatus              ;

    property CbcmSacCedNome          : string    read FCbcmSacCedNome       write FCbcmSacCedNome          ;
    property CbcmSacCedCNPJCPF       : string    read FCbcmSacCedCNPJCPF    write FCbcmSacCedCNPJCPF       ;
    property CbcmSacCedConta         : string    read FCbcmSacCedConta      write FCbcmSacCedConta         ;
    property CbcmSacCedAgencia       : string    read FCbcmSacCedAgencia    write FCbcmSacCedAgencia       ;
    property CbcmSacCedBanco         : string    read FCbcmSacCedBanco      write FCbcmSacCedBanco         ;
    property CbcmCliente             : Integer   read FCbcmCliente            write FCbcmCliente             ;
    property CbcmFornecedor          : Integer   read FCbcmFornecedor         write FCbcmFornecedor          ;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  function RetornarQueryPesquisa(): TFDQuery;
  procedure FecharQueryPesquisa();
  function RetornarDadosContaBancaria(pConta, pCodBanco, pCodAgencia: string): TContaBancaria;
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure AtualizarUltimoCheque(pConta, pCodBanco, pCodAgencia, pNumero: string);

  // Movimentações Conta Bancária
  procedure AbrirQueryListaMov(pAbertura: TParametro);
  procedure FecharQueryListaMov();
  procedure FiltrarQueryMov(pAbertura: TParametro; pStatus, pTipoData: string; pDtInicial, pDtFinal: TDate);
  procedure IncluirMovimentacaoContaBancaria(pIncluirAtualizar: string; pContaBancariaMov: TContaBancariaMov; pTransacao: TFDTransaction);
  procedure ExcluirMovimentacaoContaBancaria(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction; pDeletarUtima: Boolean = True);
  procedure AbrirQueryMov(pAbertura: TParametro);
  procedure FecharQueryMov();
  procedure IniciarCadastroMov(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastroMov(Botao, Acao: string);
  function RetornarIdMovimento(pContaBancariaMov: TContaBancariaMov; pTransacao: TFDTransaction): Integer;

  // Movimentar Plano de Contas
  procedure LancarMovimentacaoPlanoContas();
  procedure LancarMovContaRealizado();
  procedure LancarMovTransferencia(pAcao: string);
  procedure LancarMovCaixa(Acao: string);
  function RetornarSaldoConta(pConta, pAgencia, pBanco: String; pDate: TDate): Currency;

  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;

  implementation

{ TCidade }

uses UClassAuditoria, UClassCliente, UClassFornecedor, UClassMovimentoConta;


procedure AbrirQueryLista;
begin
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA.Close;
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA.ParamByName('cbc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA.Open();
end;

procedure FecharQueryLista;
begin
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA.Close;
  if (DMContaBancaria.fdtrnsContaBancaria.Active) then
    DMContaBancaria.fdtrnsContaBancaria.Commit;
end;

function RetornarQueryPesquisa(): TFDQuery;
begin
  DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIA.Close;
  DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIA.ParamByName('cbc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIA;
end;

procedure FecharQueryPesquisa();
begin
  DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIA.Close;
  if (DMContaBancaria.fdtrnsContaBancaria.Active) then
    DMContaBancaria.fdtrnsContaBancaria.Commit;
end;

function RetornarDadosContaBancaria(pConta, pCodBanco, pCodAgencia: string): TContaBancaria;
var
  Query: TFDQuery;
  ContaBancaria: TContaBancaria;
begin
  ContaBancaria := TContaBancaria.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMContaBancaria.fdtrnsContaBancaria;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select first 1                         ');
    Query.SQL.Add('  tb_conta_bancaria.cbc_empresa,       ');
    Query.SQL.Add('  tb_conta_bancaria.cbc_banco,         ');
    Query.SQL.Add('  tb_conta_bancaria.cbc_banco_agencia, ');
    Query.SQL.Add('  tb_conta_bancaria.cbc_numero_conta,  ');
    Query.SQL.Add('  tb_conta_bancaria.cbc_dt_lancamento, ');
    Query.SQL.Add('  tb_conta_bancaria.cbc_dt_abertura,   ');
    Query.SQL.Add('  tb_conta_bancaria.cbc_titular,       ');
    Query.SQL.Add('  tb_conta_bancaria.cbc_limite,        ');
    Query.SQL.Add('  coalesce(tb_conta_bancaria.cbc_valor_cheque, 0) as cbc_valor_cheque, ');
    Query.SQL.Add('  tb_conta_bancaria.cbc_status,        ');
    Query.SQL.Add('  coalesce(tb_conta_bancaria.cbc_ultimo_cheque, 0) as cbc_ultimo_cheque,        ');
    Query.SQL.Add('  coalesce(tb_conta_bancaria.cbc_conta_ativo, 0) as cbc_conta_ativo,   ');
    Query.SQL.Add('  coalesce(tb_conta_bancaria.cbc_conta_boletos, 0) as cbc_conta_boletos, ');
    Query.SQL.Add('  coalesce(tb_conta_bancaria.cbc_conta_despesas, 0) as cbc_conta_despesas, ');
    Query.SQL.Add('  coalesce(tb_conta_bancaria.cbc_conta_desconto, 0) as cbc_conta_desconto ');
    Query.SQL.Add('from tb_conta_bancaria ');
    Query.SQL.Add('where ');

    Query.SQL.Add('   (tb_conta_bancaria.cbc_empresa = :cbc_empresa) ');
    Query.SQL.Add('  and (tb_conta_bancaria.cbc_numero_conta = :cbc_numero_conta) ');

    if (pCodBanco <> EmptyStr) then
      Query.SQL.Add('   and (tb_conta_bancaria.cbc_banco = ' + QuotedStr(pCodBanco) + ') ');
    if (pCodAgencia <> EmptyStr) then
      Query.SQL.Add('   and (tb_conta_bancaria.cbc_banco_agencia = ' + QuotedStr(pCodAgencia) + ') ');

    Query.ParamByName('cbc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cbc_numero_conta').AsString := pConta;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      ContaBancaria.CbcEmpresa       := Query.FieldByName('cbc_empresa').AsInteger;
      ContaBancaria.CbcBanco         := Query.FieldByName('cbc_banco').AsString;
      ContaBancaria.CbcBancoAgencia  := UClassAgencia.RetornarDadosAgencia(Query.FieldByName('cbc_banco').AsString, Query.FieldByName('cbc_banco_agencia').AsString);
      ContaBancaria.CbcNumeroConta   := Query.FieldByName('cbc_numero_conta').AsString;
      ContaBancaria.CbcDtLancamento  := Query.FieldByName('cbc_dt_lancamento').AsDateTime;
      ContaBancaria.CbcDtAbertura    := Query.FieldByName('cbc_dt_abertura').AsDateTime;
      ContaBancaria.CbcTitular       := Query.FieldByName('cbc_titular').AsString;
      ContaBancaria.CbcLimite        := Query.FieldByName('cbc_limite').AsCurrency;
      ContaBancaria.CbcValorCheque   := Query.FieldByName('cbc_valor_cheque').AsCurrency;
      ContaBancaria.CbcStatus        := Query.FieldByName('cbc_status').AsString;
      ContaBancaria.CbcContaAtivo    := Query.FieldByName('cbc_conta_ativo').AsInteger;
      ContaBancaria.CbcContaBoletos  := Query.FieldByName('cbc_conta_boletos').AsInteger;
      ContaBancaria.CbcContaDespesas := Query.FieldByName('cbc_conta_despesas').AsInteger;
      ContaBancaria.CbcContaDesconto := Query.FieldByName('cbc_conta_desconto').AsInteger;
      ContaBancaria.CbcUltimoCheque  := Query.FieldByName('cbc_ultimo_cheque').AsInteger;
    end
    else
      ContaBancaria.CbcNumeroConta := EmptyStr;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := ContaBancaria;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMContaBancaria.fdqryLISTA_CONTA_BANCARIA);
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA.SQL.Clear;
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA.SQL.Add(SqlPadrao);
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA.SQL.Add(' where ( tb_conta_bancaria.cbc_empresa = :cbc_empresa )');
  if (pValor <> EmptyStr) then
    DMContaBancaria.fdqryLISTA_CONTA_BANCARIA.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA.SQL.Add(' order by tb_conta_bancaria.cbc_banco, tb_conta_bancaria.cbc_banco_agencia, tb_conta_bancaria.cbc_numero_conta');
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA.ParamByName('cbc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir Query Agencia
  DMContaBancaria.fdqryTB_CONTA_BANCARIA.Close;
  DMContaBancaria.fdqryTB_CONTA_BANCARIA.ParamByName('cbc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMContaBancaria.fdqryTB_CONTA_BANCARIA.ParamByName('cbc_banco').AsString := pAbertura.pString01;
  DMContaBancaria.fdqryTB_CONTA_BANCARIA.ParamByName('cbc_banco_agencia').AsString := pAbertura.pString02;
  DMContaBancaria.fdqryTB_CONTA_BANCARIA.ParamByName('cbc_numero_conta').AsString := pAbertura.pString03;
  DMContaBancaria.fdqryTB_CONTA_BANCARIA.Open;

  UClassContaBancaria.AbrirQueryListaMov(pAbertura);
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vGrupoID, vGrupoNome: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vGrupoID := DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_NUMERO_CONTA.AsString;
    vGrupoNome := DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_NUMERO_CONTA.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMContaBancaria.fdqryTB_CONTA_BANCARIA.State in [dsEdit, dsInsert]) then
        DMContaBancaria.fdqryTB_CONTA_BANCARIA.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMContaBancaria.fdqryTB_CONTA_BANCARIA.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMContaBancaria.fdqryTB_CONTA_BANCARIA;
      UClassAuditoria.AuditarQuery('TB_CONTA_BANCARIA', 'CONTA BANCARIA', vGrupoID, vGrupoNome, Acao, getNow, QryAnterior, QryNovo, DMContaBancaria.fdtrnsContaBancaria, TGlobal.GetInstance.UsuId);
    end;
    if (DMContaBancaria.fdtrnsContaBancaria.Active) then
      DMContaBancaria.fdtrnsContaBancaria.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') then
    begin
      DMContaBancaria.fdqryTB_CONTA_BANCARIA.Delete;
      if (DMContaBancaria.fdtrnsContaBancaria.Active) then
        DMContaBancaria.fdtrnsContaBancaria.Commit;
    end
    else
    begin
      if (DMContaBancaria.fdqryTB_CONTA_BANCARIA.State in [dsEdit]) then
        DMContaBancaria.fdqryTB_CONTA_BANCARIA.Cancel;
      if (DMContaBancaria.fdtrnsContaBancaria.Active) then
        DMContaBancaria.fdtrnsContaBancaria.Rollback;
    end;
  end;
  DMContaBancaria.fdqryTB_CONTA_BANCARIA.Close;
  UClassContaBancaria.FecharQueryListaMov;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMContaBancaria.fdtrnsContaBancaria.StartTransaction;
  DMContaBancaria.fdqryTB_CONTA_BANCARIA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pString01 := EmptyStr;
    pAbertura.pString02 := EmptyStr;
    pAbertura.pString03 := EmptyStr;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMContaBancaria.fdqryTB_CONTA_BANCARIA.Insert;

    // 3 - Preencher campos chave
    DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_STATUS.AsString := 'A';
    DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_DT_ABERTURA.AsDateTime := getDate;
    DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_LIMITE.AsCurrency := 0;
    DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_DT_LANCAMENTO.AsDateTime := getNow;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMContaBancaria.fdqryTB_CONTA_BANCARIA.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMContaBancaria.fdtrnsContaBancaria;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMContaBancaria.fdqryTB_CONTA_BANCARIA.SQL.Text;
    QryAnterior.ParamByName('cbc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('cbc_banco').AsString := pAbertura.pString01;
    QryAnterior.ParamByName('cbc_banco_agencia').AsString := pAbertura.pString02;
    QryAnterior.ParamByName('cbc_numero_conta').AsString := pAbertura.pString03;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AtualizarUltimoCheque(pConta, pCodBanco, pCodAgencia, pNumero: string);
var
  Query: TFDQuery;
  vContaBanc: TContaBancaria;
begin
  if (StrToIntDef(pNumero, 0) = 0) then
    Exit;

  vContaBanc := UClassContaBancaria.RetornarDadosContaBancaria(pConta, pCodBanco, pCodAgencia);
  try
    if not(StrToIntDef(pNumero, 0) > vContaBanc.CbcUltimoCheque) then
      Exit;
  finally
    FreeAndNil(vContaBanc);
  end;

  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    // Deletar apenas a ultima Movimentação da função que originou o movimento
    Query.SQL.Add(' update TB_CONTA_BANCARIA                              ');
    Query.SQL.Add(' set                                                   ');
    Query.SQL.Add('     CBC_ULTIMO_CHEQUE = :CBC_ULTIMO_CHEQUE            ');
    Query.SQL.Add(' where (CBC_BANCO = :CBC_BANCO) and                    ');
    Query.SQL.Add('       (CBC_BANCO_AGENCIA = :CBC_BANCO_AGENCIA) and    ');
    Query.SQL.Add('       (CBC_NUMERO_CONTA = :CBC_NUMERO_CONTA)          ');

    Query.ParamByName('cbc_ultimo_cheque').AsString := pNumero;
    Query.ParamByName('cbc_banco').AsString         := pCodBanco;
    Query.ParamByName('cbc_banco_agencia').AsString := pCodAgencia;
    Query.ParamByName('cbc_numero_conta').AsString  := pConta;
    Query.ExecSQL;
    Query.Close;

    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.Commit;

  finally
    FreeAndNil(Query);
  end;
end;

// Movimentações Conta Bancária
procedure AbrirQueryListaMov(pAbertura: TParametro);
begin
  // Abrir Query Agencia
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.Close;
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.ParamByName('cbcm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.ParamByName('cbcm_banco').AsString := pAbertura.pString01;
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.ParamByName('cbcm_banco_agencia').AsString := pAbertura.pString02;
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.ParamByName('cbcm_numero_conta').AsString := pAbertura.pString03;
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.Open;
end;

procedure FecharQueryListaMov();
begin
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.Close;
end;

//Query do filtro
procedure FiltrarQueryMov(pAbertura: TParametro; pStatus, pTipoData: string; pDtInicial, pDtFinal: TDate);
var
  SqlPadrao: String;
begin

  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV);
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.SQL.Clear;
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.SQL.Add(SqlPadrao);
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.SQL.Add(' where                                                                                                     ');
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.SQL.Add('    (                                                                                                      ');
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.SQL.Add('      (tb_conta_bancaria_mov.cbcm_empresa = :cbcm_empresa)                                                 ');
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.SQL.Add('       and                                                                                                 ');
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.SQL.Add('          (tb_conta_bancaria_mov.cbcm_banco = :cbcm_banco)                                                 ');
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.SQL.Add('       and                                                                                                 ');
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.SQL.Add('          (tb_conta_bancaria_mov.cbcm_banco_agencia = :cbcm_banco_agencia)                                 ');
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.SQL.Add('       and                                                                                                 ');
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.SQL.Add('          (tb_conta_bancaria_mov.cbcm_numero_conta = :cbcm_numero_conta)                                   ');
  if (pStatus <> EmptyStr) then
   DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.SQL.Add(' and (tb_conta_bancaria_mov.cbcm_status = ' + QuotedStr(pStatus) + ' )')
  else
   DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.SQL.Add(' and (tb_conta_bancaria_mov.cbcm_status <> ''C'')');

  if ((pDtInicial  > 0) and (pDtFinal >= pDtInicial)) then
  begin
    if (pTipoData = 'E') then
      DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.SQL.Add(' and (tb_conta_bancaria_mov.cbcm_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDtInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFinal) + ')' )
    else
    if (pTipoData = 'P') then
      DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.SQL.Add(' and (tb_conta_bancaria_mov.cbcm_dt_compensado between ' + TGlobal.GetInstance.DataSQL(pDtInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFinal) + ')' )
    else
    if (pTipoData = 'A') then
      DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.SQL.Add(' and (tb_conta_bancaria_mov.cbcm_dt_agendado between ' + TGlobal.GetInstance.DataSQL(pDtInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFinal) + ')' )
  end;
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.SQL.Add('    )                                                                                                      ');
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.SQL.Add(' order by tb_conta_bancaria_mov.cbcm_id desc');
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.ParamByName('cbcm_empresa').AsInteger       := TGlobal.GetInstance.EmpId;
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.ParamByName('cbcm_banco').AsString         := pAbertura.pString01;
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.ParamByName('cbcm_banco_agencia').AsString := pAbertura.pString02;
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.ParamByName('cbcm_numero_conta').AsString  := pAbertura.pString03;
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.Open();
end;

procedure IncluirMovimentacaoContaBancaria(pIncluirAtualizar: string; pContaBancariaMov: TContaBancariaMov; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
  vIdMov: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    // Se for compensação de Cheque Emitido
    if (pIncluirAtualizar = 'CP') then
      pIncluirAtualizar := 'A';
    if (pIncluirAtualizar = 'A') then
      Query.SQL.Add('update or                                                          ');

    Query.SQL.Add(' insert into TB_CONTA_BANCARIA_MOV                          ');
    Query.SQL.Add('                                   (CBCM_EMPRESA,           ');
    Query.SQL.Add('                                    CBCM_ID,                ');
    if (pIncluirAtualizar <> 'A') then
      Query.SQL.Add('                                    CBCM_DT_LANCAMENTO,   ');
    Query.SQL.Add('                                    CBCM_BANCO,             ');
    Query.SQL.Add('                                    CBCM_BANCO_AGENCIA,     ');
    Query.SQL.Add('                                    CBCM_NUMERO_CONTA,      ');
    Query.SQL.Add('                                    CBCM_DEBITO_CREDITO,    ');
    Query.SQL.Add('                                    CBCM_DT_EMISSAO,        ');
    Query.SQL.Add('                                    CBCM_VALOR,             ');
    Query.SQL.Add('                                    CBCM_COMPENSADO,        ');
    Query.SQL.Add('                                    CBCM_DT_COMPENSADO,     ');
    Query.SQL.Add('                                    CBCM_DT_AGENDADO,       ');
    Query.SQL.Add('                                    CBCM_USUARIO,           ');
    Query.SQL.Add('                                    CBCM_HISTORICO,         ');
    Query.SQL.Add('                                    CBCM_OBSERVACAO,        ');
    Query.SQL.Add('                                    CBCM_SAC_CED_NOME,      ');
    Query.SQL.Add('                                    CBCM_SAC_CED_CNPJ_CPF,  ');
    Query.SQL.Add('                                    CBCM_SAC_CED_CONTA,     ');
    Query.SQL.Add('                                    CBCM_SAC_CED_AGENCIA,   ');
    Query.SQL.Add('                                    CBCM_SAC_CED_BANCO,     ');
    Query.SQL.Add('                                    CBCM_CLIENTE,           ');
    Query.SQL.Add('                                    CBCM_FORNECEDOR,        ');
    Query.SQL.Add('                                    CBCM_ORIGEM,            ');
    Query.SQL.Add('                                    CBCM_STATUS,            ');
    Query.SQL.Add('                                    CBCM_ID_ORIGEM)         ');
    Query.SQL.Add('                           values (:CBCM_EMPRESA,           ');
    Query.SQL.Add('                                   :CBCM_ID,                ');
    if (pIncluirAtualizar <> 'A') then
      Query.SQL.Add('                                   :CBCM_DT_LANCAMENTO,     ');
    Query.SQL.Add('                                   :CBCM_BANCO,             ');
    Query.SQL.Add('                                   :CBCM_BANCO_AGENCIA,     ');
    Query.SQL.Add('                                   :CBCM_NUMERO_CONTA,      ');
    Query.SQL.Add('                                   :CBCM_DEBITO_CREDITO,    ');
    Query.SQL.Add('                                   :CBCM_DT_EMISSAO,        ');
    Query.SQL.Add('                                   :CBCM_VALOR,             ');
    Query.SQL.Add('                                   :CBCM_COMPENSADO,        ');
    Query.SQL.Add('                                   :CBCM_DT_COMPENSADO,     ');
    Query.SQL.Add('                                   :CBCM_DT_AGENDADO,       ');
    Query.SQL.Add('                                   :CBCM_USUARIO,           ');
    Query.SQL.Add('                                   :CBCM_HISTORICO,         ');
    Query.SQL.Add('                                   :CBCM_OBSERVACAO,        ');
    Query.SQL.Add('                                   :CBCM_SAC_CED_NOME,      ');
    Query.SQL.Add('                                   :CBCM_SAC_CED_CNPJ_CPF,  ');
    Query.SQL.Add('                                   :CBCM_SAC_CED_CONTA,     ');
    Query.SQL.Add('                                   :CBCM_SAC_CED_AGENCIA,   ');
    Query.SQL.Add('                                   :CBCM_SAC_CED_BANCO,     ');
    Query.SQL.Add('                                   :CBCM_CLIENTE,           ');
    Query.SQL.Add('                                   :CBCM_FORNECEDOR,        ');
    Query.SQL.Add('                                   :CBCM_ORIGEM,            ');
    Query.SQL.Add('                                   :CBCM_STATUS,            ');
    Query.SQL.Add('                                   :CBCM_ID_ORIGEM)         ');

    if (pIncluirAtualizar = 'A') then
      Query.SQL.Add('   matching(CBCM_ORIGEM, CBCM_ID_ORIGEM)                  ');

    // Prencher Parametros
    Query.ParamByName('CBCM_EMPRESA').AsInteger         := TGlobal.GetInstance.EmpId;
    if (pIncluirAtualizar <> 'A') then
    begin
      Query.ParamByName('CBCM_ID').AsInteger              := TGlobal.GetInstance.proximoID('TB_CONTA_BANCARIA_MOV', false);
      Query.ParamByName('CBCM_DT_LANCAMENTO').AsDateTime  := pContaBancariaMov.CbcmDtLancamento;
    end
    else
    begin
      vIdMov := UClassContaBancaria.RetornarIdMovimento(pContaBancariaMov, pTransacao);
      if (vIdMov > 0) then
        Query.ParamByName('CBCM_ID').AsInteger              := vIdMov
      else
        Query.ParamByName('CBCM_ID').AsInteger              := TGlobal.GetInstance.proximoID('TB_CONTA_BANCARIA_MOV', false);
    end;
    Query.ParamByName('CBCM_BANCO').AsString            := pContaBancariaMov.CbcmBanco;
    Query.ParamByName('CBCM_BANCO_AGENCIA').AsString    := pContaBancariaMov.CbcmBancoAgencia;
    Query.ParamByName('CBCM_NUMERO_CONTA').AsString     := pContaBancariaMov.CbcmNumeroConta;
    Query.ParamByName('CBCM_DEBITO_CREDITO').AsString   := pContaBancariaMov.CbcmDebitoCredito;
    Query.ParamByName('CBCM_DT_EMISSAO').AsDate         := pContaBancariaMov.CbcmDtEmissao;
    Query.ParamByName('CBCM_VALOR').AsCurrency          := pContaBancariaMov.CbcmValor;
    Query.ParamByName('CBCM_COMPENSADO').AsString       := pContaBancariaMov.CbcmCompensado;
    Query.ParamByName('CBCM_USUARIO').AsInteger         := pContaBancariaMov.CbcmUsuario;

    Query.ParamByName('CBCM_HISTORICO').AsString        := pContaBancariaMov.CbcmHistorico;
    Query.ParamByName('CBCM_ORIGEM').AsString           := pContaBancariaMov.CbcmOrigem;
    Query.ParamByName('CBCM_STATUS').AsString           := pContaBancariaMov.CbcmStatus;

    Query.ParamByName('CBCM_SAC_CED_NOME').AsString     := pContaBancariaMov.CbcmSacCedNome;
    Query.ParamByName('CBCM_SAC_CED_CNPJ_CPF').AsString := pContaBancariaMov.CbcmSacCedCNPJCPF;
    Query.ParamByName('CBCM_SAC_CED_CONTA').AsString    := pContaBancariaMov.CbcmSacCedConta;
    Query.ParamByName('CBCM_SAC_CED_AGENCIA').AsString  := pContaBancariaMov.CbcmSacCedAgencia;
    Query.ParamByName('CBCM_SAC_CED_BANCO').AsString    := pContaBancariaMov.CbcmSacCedBanco;
    Query.ParamByName('CBCM_CLIENTE').AsInteger         := pContaBancariaMov.CbcmCliente;
    Query.ParamByName('CBCM_FORNECEDOR').AsInteger      := pContaBancariaMov.CbcmFornecedor;

    if (pContaBancariaMov.CbcmIdOrigem > 0 ) then
      Query.ParamByName('CBCM_ID_ORIGEM').AsInteger       := pContaBancariaMov.CbcmIdOrigem
    else
      Query.ParamByName('CBCM_ID_ORIGEM').IsNull;

    if (pContaBancariaMov.CbcmDtCompensado > 0 ) then
      Query.ParamByName('CBCM_DT_COMPENSADO').AsDate      := pContaBancariaMov.CbcmDtCompensado
    else
      Query.ParamByName('CBCM_DT_COMPENSADO').IsNull;

    if (pContaBancariaMov.CbcmDtAgendado > 0) then
      Query.ParamByName('CBCM_DT_AGENDADO').AsDate        := pContaBancariaMov.CbcmDtAgendado
    else
      Query.ParamByName('CBCM_DT_AGENDADO').IsNull;

    if (pContaBancariaMov.FCbcmObservacao <> EmptyStr) then
      Query.ParamByName('CBCM_OBSERVACAO').AsString       := pContaBancariaMov.CbcmObservacao
    else
      Query.ParamByName('CBCM_OBSERVACAO').IsNull;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirMovimentacaoContaBancaria(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction; pDeletarUtima: Boolean = True);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    // Deletar apenas a ultima Movimentação da função que originou o movimento
    Query.SQL.Add(' delete from TB_CONTA_BANCARIA_MOV                                                                  ');
    Query.SQL.Add(' where  (CBCM_EMPRESA = :CBCM_EMPRESA)                                                              ');
    Query.SQL.Add('       and (CBCM_ORIGEM  = :CBCM_ORIGEM)                                                            ');
    Query.SQL.Add('       and (CBCM_ID_ORIGEM = :CBCM_ID_ORIGEM)                                                       ');
    if (pDeletarUtima) then
    begin
      Query.SQL.Add('       and (CBCM_ID in (select first 1 CONTA_MOV.CBCM_ID from tb_conta_bancaria_mov as CONTA_MOV    ');
      Query.SQL.Add('                    where (CONTA_MOV.CBCM_EMPRESA = :CBCM_EMPRESA) and                              ');
      Query.SQL.Add('                          (CONTA_MOV.CBCM_ORIGEM  = :CBCM_ORIGEM) and                               ');
      Query.SQL.Add('                          (CONTA_MOV.CBCM_ID_ORIGEM = :CBCM_ID_ORIGEM)                              ');
      Query.SQL.Add('                     order by CONTA_MOV.CBCM_ID desc                                                ');
      Query.SQL.Add('                    )                                                                               ');
      Query.SQL.Add('            )                                                                                       ');
    end;
    if (pDeletarUtima) then
      Query.ParamByName('cbcm_empresa').AsInteger     := TGLobal.GetInstance.EmpId;
    Query.ParamByName('cbcm_origem').AsString     := pOrigem;
    Query.ParamByName('cbcm_id_origem').AsInteger := pIdOrigem;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirQueryMov(pAbertura: TParametro);
begin
  // Abrir Query Agencia
  DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV.Close;
  DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV.ParamByName('cbcm_empresa').AsInteger       := TGlobal.GetInstance.EmpId;
  DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV.ParamByName('cbcm_id').AsInteger := pAbertura.pInteger01;
  DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV.Open;
end;

procedure FecharQueryMov();
begin
  DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV.Close;
end;

procedure IniciarCadastroMov(Acao: string; pAbertura: TParametro);
var
  vObjCliente: TCliente;
  vObjFornecedor: TFornecedor;
begin
  DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    UClassContaBancaria.AbrirQueryMov(pAbertura);

    // 2 - Incluir o novo registro
    DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV.Insert;

    // 3 - Buscar o ultimo sequencial
    DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_EMPRESA.AsInteger        := TGlobal.GetInstance.EmpId;
    DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ID.AsInteger             := TGlobal.GetInstance.proximoID('TB_CONTA_BANCARIA_MOV', false);

    DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DT_EMISSAO.AsDateTime    := getDate;
    DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DT_LANCAMENTO.AsDateTime := getNow;
    DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_VALOR.AsCurrency         := 0;
    DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_USUARIO.AsInteger        := TGlobal.GetInstance.UsuId;

    DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_COMPENSADO.AsString      := 'S';
    DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_STATUS.AsString          := 'P';
    DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DT_COMPENSADO.AsDateTime := getDate;
    DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ORIGEM.AsString          := pAbertura.pString01;
    if (pAbertura.pString01 = 'MANUAL') then
    begin
      DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_BANCO.AsString           := pAbertura.pString02;
      DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_BANCO_AGENCIA.AsString   := pAbertura.pString03;
      DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_NUMERO_CONTA.AsString    := pAbertura.pString04;
      DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DEBITO_CREDITO.AsString  := 'D';
    end
    else
    begin
      DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ID_ORIGEM.AsInteger      := pAbertura.pInteger02;
      DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DEBITO_CREDITO.AsString  := pAbertura.pString02;
      DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_HISTORICO.AsString       := pAbertura.pString03;
      // Cliente
      if (pAbertura.pInteger03 > 0) then
      begin
        DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_CLIENTE.AsInteger := pAbertura.pInteger03;
        vObjCliente := UClassCliente.RetornarDadosCliente(DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_CLIENTE.AsInteger);
        try
          DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_SAC_CED_NOME.AsString     := vObjCliente.CliRSocialNome;
          DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_SAC_CED_CNPJ_CPF.AsString := vObjCliente.CliCnpjCpf;
        finally
          FreeAndNil(vObjCliente);
        end;
      end;
      // Fornecedor
      if (pAbertura.pInteger04 > 0) then
      begin
        DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_FORNECEDOR.AsInteger := pAbertura.pInteger04;
        vObjFornecedor := UClassFornecedor.RetornarDadosFornecedor(DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_FORNECEDOR.AsInteger);
        try
          DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_SAC_CED_NOME.AsString     := vObjFornecedor.ForRSocialNome;
          DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_SAC_CED_CNPJ_CPF.AsString := vObjFornecedor.ForCnpjCpf;
        finally
          FreeAndNil(vObjFornecedor);
        end;
      end;
    end;
    // Plano de contas
    if (pAbertura.pInteger05 > 0) then
      DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_PLANO_CONTA.AsInteger := pAbertura.pInteger05; // Conta para Creditar no Plano de Contas
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    UClassContaBancaria.AbrirQueryMov(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMContaBancaria.fdtrnsContaBancaria;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV.SQL.Text;
    QryAnterior.ParamByName('cbcm_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    UClassContaBancaria.AbrirQueryMov(pAbertura);
  end;
end;

procedure FinalizarCadastroMov(Botao, Acao: string);
var
  vAuditoriaID, vAuditoriaDesricao: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vAuditoriaID       := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_NUMERO_CONTA.AsString;
    vAuditoriaDesricao := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ID.AsString + ' - ' + DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_HISTORICO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (Acao = 'I') and not(DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DT_AGENDADO.AsDateTime > 0) then
        DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DT_AGENDADO.AsDateTime := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DT_COMPENSADO.AsDateTime;

      if (Acao <> 'V') and (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_STATUS.AsString = 'P') then
      begin
        // Lançar Movimentação do Plano Contas
        UClassContaBancaria.LancarMovimentacaoPlanoContas();
      end;

      if (Acao <> 'V') then
      begin
        // Movimentar Conta Bancaria que recebeu Transferencia
        if (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_CONTA_DEST.AsString <> EmptyStr) then
          UClassContaBancaria.LancarMovTransferencia(Acao)
        else
        if (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_CAIXA_DEST.AsInteger > 0) then
          UClassContaBancaria.LancarMovCaixa(Acao);
      end;

      if (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV.State in [dsEdit, dsInsert]) then
        DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir
      UClassMovContaRealizado.ExcluirMovContaRealizado('TRANS.BANC', DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ID.AsInteger, DMContaBancaria.fdtrnsContaBancaria);
      UClassMovimentoConta.ExcluirMovimentacaoConta('TRANS.BANC', DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ID.AsInteger, DMContaBancaria.fdtrnsContaBancaria);
      UClassContaBancaria.ExcluirMovimentacaoContaBancaria('TRANS.BANC', DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ID.AsInteger, DMContaBancaria.fdtrnsContaBancaria);
      UClassMovimentoCaixa.ExcluirMovimentacaoCaixa('TRANS.BANC', DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ID.AsInteger, DMContaBancaria.fdtrnsContaBancaria);
      DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV.Delete;
    end
    else
    if (Acao = 'C') then
    begin
       // Cancelar
      UClassMovContaRealizado.ExcluirMovContaRealizado('TRANS.BANC', DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ID.AsInteger, DMContaBancaria.fdtrnsContaBancaria);
      UClassMovimentoConta.CancelarMovimentacaoConta('TRANS.BANC', DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ID.AsInteger, DMContaBancaria.fdtrnsContaBancaria);
      DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV.Edit;
      DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_STATUS.AsString := 'C';
      DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV.Post;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV;
      UClassAuditoria.AuditarQuery('TB_CONTA_BANCARIA', 'MOV CONTA BANCARIA', vAuditoriaID, vAuditoriaDesricao, Acao, getNow, QryAnterior, QryNovo, DMContaBancaria.fdtrnsContaBancaria, TGlobal.GetInstance.UsuId);
    end;
    if (DMContaBancaria.fdtrnsContaBancaria.Active) then
      DMContaBancaria.fdtrnsContaBancaria.CommitRetaining;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV.State in [dsEdit]) then
      DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV.Cancel;
    if (DMContaBancaria.fdtrnsContaBancaria.Active) then
      DMContaBancaria.fdtrnsContaBancaria.RollbackRetaining;
  end;
  DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV.Close;
end;

// Movimentar Plano de Contas
procedure LancarMovimentacaoPlanoContas();
var
  ObjMovConta : TMovimentoConta;
  vDescMoeda: string;
begin
  if not(DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_CONTA_BANCO.AsInteger > 0)
     or not(DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_PLANO_CONTA.AsInteger > 0) then
    Exit;
  ObjMovConta := TMovimentoConta.Create;
  try
    // Alimentar Objeto para passar por parametro
    if (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DEBITO_CREDITO.AsString = 'C') then
    begin
      ObjMovConta.MovContaDebito   := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_CONTA_BANCO.AsInteger;
      ObjMovConta.MovContaCredito  := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_PLANO_CONTA.AsInteger;
    end
    else
    if (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DEBITO_CREDITO.AsString = 'D') then
    begin
      ObjMovConta.MovContaDebito   := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_PLANO_CONTA.AsInteger;
      ObjMovConta.MovContaCredito  := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_CONTA_BANCO.AsInteger;
    end;

    ObjMovConta.MovStatus        := 'P';
    ObjMovConta.MovDtEmissao     := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DT_COMPENSADO.AsDateTime;
    ObjMovConta.MovDtCompensado  := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DT_COMPENSADO.AsDateTime;
    ObjMovConta.MovDtAgendado    := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DT_COMPENSADO.AsDateTime;
    ObjMovConta.MovDtLancamento  := getNow;
    ObjMovConta.MovValor         := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_VALOR.AsCurrency;
    ObjMovConta.MovCompensado    := 'S';
    ObjMovConta.MovUsuario       := TGlobal.GetInstance.UsuId;
    ObjMovConta.MovHistorico     := 'MOVIMENTO REF TRANS.BANC.: ' + DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ID.AsString + ' CONTA: ' + DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_NUMERO_CONTA.AsString;
    if (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ORIGEM.AsString <> 'MANUAL') then
      ObjMovConta.MovHistorico     := ObjMovConta.MovHistorico + ' ' + DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ORIGEM.AsString + ': ' + DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ID_ORIGEM.AsString;
    ObjMovConta.MovObservacao    := EmptyStr;
    ObjMovConta.MovOrigem        := 'TRANS.BANC';
    ObjMovConta.MovIdOrigem      := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ID.AsInteger;

    ObjMovConta.MovId := UClassMovimentoConta.RetornarIdMovimentoConta('TRANS.BANC', DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ID.AsInteger, DMContaBancaria.fdtrnsContaBancaria);

    if (ObjMovConta.MovId > 0) then
      UClassMovimentoConta.AtualizarMovimentacaoConta(ObjMovConta, DMContaBancaria.fdtrnsContaBancaria)
    else
      UClassMovimentoConta.IncluirMovimentacaoConta(ObjMovConta, DMContaBancaria.fdtrnsContaBancaria);

    UClassContaBancaria.LancarMovContaRealizado();
  finally
    FreeAndnil(ObjMovConta);
  end;
end;

procedure LancarMovContaRealizado();
var
  vMovContaRealizado: TMovContaRealizado;
begin
  UClassMovContaRealizado.ExcluirMovContaRealizado('TRANS.BANC', DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ID.AsInteger, DMContaBancaria.fdtrnsContaBancaria);

  vMovContaRealizado := TMovContaRealizado.Create;
  try
    vMovContaRealizado.MovrMovimentoConta := UClassMovimentoConta.RetornarIdMovimentoConta('TRANS.BANC', DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ID.AsInteger, DMContaBancaria.fdtrnsContaBancaria);;
    vMovContaRealizado.MovrDtEmissao      := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DT_COMPENSADO.AsDateTime;
    vMovContaRealizado.MovrPlanoContas    := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_PLANO_CONTA.AsInteger;
    vMovContaRealizado.MovrValor          := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_VALOR.AsCurrency;
    vMovContaRealizado.MovrUsuario        := TGlobal.GetInstance.UsuId;
    vMovContaRealizado.MovrDtLancamento   := getNow;
    vMovContaRealizado.MovrOrigem         := 'TRANS.BANC';
    vMovContaRealizado.MovrIdOrigem       := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ID.AsInteger;
    vMovContaRealizado.MovrDocOrigem      := 'TRANS.BANC';
    vMovContaRealizado.MovrDocIdOrigem    := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ID.AsInteger;

    if (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DEBITO_CREDITO.AsString = 'D') then
      vMovContaRealizado.MovrTipo := 'D'
    else
    if (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DEBITO_CREDITO.AsString = 'C') then
      vMovContaRealizado.MovrTipo := 'R';

    UClassMovContaRealizado.IncluirMovimentacaoContaRealizado(vMovContaRealizado, DMContaBancaria.fdtrnsContaBancaria);
  finally
    FreeAndNil(vMovContaRealizado);
  end;
end;

function RetornarIdMovimento(pContaBancariaMov: TContaBancariaMov; pTransacao: TFDTransaction): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    // Deletar apenas a ultima Movimentação da função que originou o movimento

    Query.SQL.Add(' select                                                                 ');
    Query.SQL.Add('     tb_conta_bancaria_mov.cbcm_id                                      ');
    Query.SQL.Add(' from tb_conta_bancaria_mov                                             ');
    Query.SQL.Add(' where                                                                  ');
    Query.SQL.Add('    (                                                                   ');
    Query.SQL.Add('         (tb_conta_bancaria_mov.cbcm_empresa = :cbcm_empresa)           ');
    Query.SQL.Add('       and                                                              ');
    Query.SQL.Add('          (tb_conta_bancaria_mov.cbcm_origem = :cbcm_origem)            ');
    Query.SQL.Add('       and                                                              ');
    Query.SQL.Add('          (tb_conta_bancaria_mov.cbcm_id_origem = :cbcm_id_origem)      ');
    Query.SQL.Add('    )                                                                   ');

    Query.ParamByName('cbcm_empresa').AsInteger       := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cbcm_origem').AsString        := pContaBancariaMov.CbcmOrigem;
    Query.ParamByName('cbcm_id_origem').AsInteger     := pContaBancariaMov.CbcmIdOrigem;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Result := Query.FieldByName('cbcm_id').AsInteger
    end
    else
      Result := 0;
  finally
    FreeAndNil(Query);
  end;
end;

procedure LancarMovTransferencia(pAcao: string);
var
  ObjContaBancariaMov : TContaBancariaMov;
begin
  ObjContaBancariaMov := TContaBancariaMov.Create;
  try
    // Alimentar Objeto para passar por parametro
    ObjContaBancariaMov.CbcmBanco         := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_BANCO_DEST.AsString;
    ObjContaBancariaMov.CbcmBancoAgencia  := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_AGENCIA_DEST.AsString;
    ObjContaBancariaMov.CbcmNumeroConta   := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_CONTA_DEST.AsString;
    ObjContaBancariaMov.CbcmDebitoCredito := 'C';
    ObjContaBancariaMov.CbcmDtEmissao     := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DT_EMISSAO.AsDateTime;
    ObjContaBancariaMov.CbcmValor         := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_VALOR.AsCurrency;
    ObjContaBancariaMov.CbcmCompensado    := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_COMPENSADO.AsString;
    ObjContaBancariaMov.CbcmStatus        := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_STATUS.AsString;
    ObjContaBancariaMov.CbcmDtCompensado  := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DT_COMPENSADO.AsDateTime;;
    ObjContaBancariaMov.CbcmDtAgendado    := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DT_AGENDADO.AsDateTime;
    ObjContaBancariaMov.CbcmUsuario       := TGlobal.GetInstance.UsuId;
    ObjContaBancariaMov.CbcmDtLancamento  := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DT_LANCAMENTO.AsDateTime;
    ObjContaBancariaMov.CbcmHistorico     :=  'CREDITO REF TRANF. BANCARIA DA CONTA: ' + DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_NUMERO_CONTA.AsString +
                                              ' MOVIMENTO: ' + DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ID.AsString;
    ObjContaBancariaMov.CbcmObservacao    := EmptyStr;
    ObjContaBancariaMov.CbcmOrigem        := 'TRANS.BANC';
    ObjContaBancariaMov.CbcmIdOrigem      := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ID.AsInteger;

    // Lançar movimentação conta bancária
    UClassContaBancaria.IncluirMovimentacaoContaBancaria(pAcao, ObjContaBancariaMov, DMContaBancaria.fdtrnsContaBancaria);
  finally
    FreeAndnil(ObjContaBancariaMov);
  end;
end;

procedure LancarMovCaixa(Acao: string);
var
  ObjMovCaixa : TMovimentoCaixa;
  vDescMoeda: string;
begin
  ObjMovCaixa := TMovimentoCaixa.Create;
  try
    // Alimentar Objeto para passar por parametro
    ObjMovCaixa.MovCaixa         := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_CAIXA_DEST.AsInteger;
    if (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DEBITO_CREDITO.AsString = 'C') then
      ObjMovCaixa.MovDebitoCredito := 'D'
    else
    if (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DEBITO_CREDITO.AsString = 'D') then
      ObjMovCaixa.MovDebitoCredito := 'C';

    ObjMovCaixa.MovDtEmissao     := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DT_EMISSAO.AsDateTime;
    ObjMovCaixa.MovValor         := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_VALOR.AsCurrency;
    ObjMovCaixa.MovCompensado    := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_COMPENSADO.AsString;
    ObjMovCaixa.MovStatus        := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_STATUS.AsString;
    ObjMovCaixa.MovDtCompensado  := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DT_COMPENSADO.AsDateTime;
    ObjMovCaixa.MovDtAgendado    := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DT_AGENDADO.AsDateTime;
    ObjMovCaixa.MovUsuario       := TGlobal.GetInstance.UsuId;
    ObjMovCaixa.MovDtLancamento  := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DT_LANCAMENTO.AsDateTime;

    if (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DEBITO_CREDITO.AsString = 'C') then
      ObjMovCaixa.MovHistorico     := 'DEPOSITO NA CONTA BANCARIA: ' + DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_NUMERO_CONTA.AsString + ' MOVIMENTO: ' + DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ID.AsString
    else
    if (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DEBITO_CREDITO.AsString = 'D') then
      ObjMovCaixa.MovHistorico     := 'SAQUE DA CONTA BANCARIA: ' + DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_NUMERO_CONTA.AsString + ' MOVIMENTO: ' + DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ID.AsString;

    ObjMovCaixa.MovObservacao    := EmptyStr;
    ObjMovCaixa.MovOrigem        := 'TRANS.BANC';
    ObjMovCaixa.MovEspecieMoeda  := 'DN';
    ObjMovCaixa.MovIdOrigem      := DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ID.AsInteger;

    ObjMovCaixa.MovId := UClassMovimentoCaixa.RetornarIdMovimento('TRANS.BANC', DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ID.AsInteger, DMContaBancaria.fdtrnsContaBancaria);
    // Lançar movimentação conta bancária
    if (ObjMovCaixa.MovId > 0) then
      UClassMovimentoCaixa.AtualizarMovimentacaoCaixa(ObjMovCaixa, DMContaBancaria.fdtrnsContaBancaria)
    else
      UClassMovimentoCaixa.IncluirMovimentacaoCaixa(ObjMovCaixa, DMContaBancaria.fdtrnsContaBancaria);

  finally
    FreeAndnil(ObjMovCaixa);
  end;
end;

function RetornarSaldoConta(pConta, pAgencia, pBanco: String; pDate: TDate): Currency;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' select                                                                                               ');
    Query.SQL.Add('     (select coalesce(valor_saldo, 0) from sp_saldo_conta_bancaria(tb_conta_bancaria.cbc_empresa,     ');
    Query.SQL.Add('                                                                 tb_conta_bancaria.cbc_banco,         ');
    Query.SQL.Add('                                                                 tb_conta_bancaria.cbc_banco_agencia, ');
    Query.SQL.Add('                                                                 tb_conta_bancaria.cbc_numero_conta,  ');
    Query.SQL.Add('                                                                 :data)) as VALOR_SALDO        ');
    Query.SQL.Add(' from tb_conta_bancaria                                                                               ');
    Query.SQL.Add(' where                                                                                                ');
    Query.SQL.Add('    (                                                                                                 ');
    Query.SQL.Add('       (tb_conta_bancaria.cbc_empresa = :cbc_empresa)                                                 ');
    Query.SQL.Add('    and                                                                                               ');
    Query.SQL.Add('       (tb_conta_bancaria.cbc_banco = :cbc_banco)                                                     ');
    Query.SQL.Add('    and                                                                                               ');
    Query.SQL.Add('       (tb_conta_bancaria.cbc_banco_agencia = :cbc_banco_agencia)                                     ');
    Query.SQL.Add('    and                                                                                               ');
    Query.SQL.Add('       (tb_conta_bancaria.cbc_numero_conta = :cbc_numero_conta)                                       ');
    Query.SQL.Add('    )                                                                                                 ');

    Query.ParamByName('cbc_empresa').AsInteger       := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cbc_banco').AsString           := pBanco;
    Query.ParamByName('cbc_banco_agencia').AsString   := pAgencia;
    Query.ParamByName('cbc_numero_conta').AsString    := pConta;
    Query.ParamByName('data').AsDate    := pDate;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Result := Query.FieldByName('VALOR_SALDO').AsCurrency;
    end
    else
      Result := 0;
  finally
    FreeAndNil(Query);
  end;
end;

end.

