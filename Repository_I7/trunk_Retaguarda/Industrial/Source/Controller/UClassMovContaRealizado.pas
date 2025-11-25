unit UClassMovContaRealizado;

interface
uses UClassGlobal, SysUtils, UDMBase, FireDAC.Comp.Client, DB, UClassAuditoria, Vcl.Controls,
  UDMMovContaRealizado;

type
  TMovContaRealizado = Class
  Protected
    FMovrMovimentoConta : Integer;
    FMovrDtEmissao      : TDate;
    FMovrValor          : Currency;
    FMovrSequencia   : Integer;
    FMovrPlanoContas    : Integer;
    FMovrUsuario        : Integer;
    FMovrDtLancamento   : TDateTime;
    FMovrOrigem         : string;
    FMovrIdOrigem       : Integer;
    FMovrDocOrigem      : string;
    FMovrDocIdOrigem    : Integer;
    FMovrHistorico      : string;
    FMovrTipo           : string;

  Published
    property MovrMovimentoConta : Integer   read FMovrMovimentoConta  write FMovrMovimentoConta ;
    property MovrDtEmissao      : TDate     read FMovrDtEmissao       write FMovrDtEmissao    ;
    property MovrValor          : Currency  read FMovrValor           write FMovrValor        ;
    property MovrSequencia      : Integer   read FMovrSequencia       write FMovrSequencia    ;
    property MovrPlanoContas    : Integer   read FMovrPlanoContas     write FMovrPlanoContas  ;
    property MovrUsuario        : Integer   read FMovrUsuario         write FMovrUsuario      ;
    property MovrDtLancamento   : TDateTime read FMovrDtLancamento    write FMovrDtLancamento ;
    property MovrOrigem         : string    read FMovrOrigem          write FMovrOrigem       ;
    property MovrIdOrigem       : Integer   read FMovrIdOrigem        write FMovrIdOrigem     ;
    property MovrDocOrigem      : string    read FMovrDocOrigem       write FMovrDocOrigem    ;
    property MovrDocIdOrigem    : Integer   read FMovrDocIdOrigem     write FMovrDocIdOrigem  ;
    property MovrHistorico      : string    read FMovrHistorico       write FMovrHistorico    ;
    property MovrTipo           : string    read FMovrTipo            write FMovrTipo         ;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FiltrarQuery(pTipo: string; pPlanoContas: Integer; pDtInicial, pDtFinal: TDate);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);

  procedure AbrirQuerySaldoPlanoContasRealizado(pDataInicio, pDataFim: TDate);
  procedure FecharQuerySaldoPlanoContasRealizado();
  procedure FiltrarSaldoPlanoContasRealizado(pZerados, pReceitas, pDespesas: Boolean; pTipo, pTexto: string);
  procedure ImprimirSaldoPlanoContasRealizado(pDataInicial, pDataFinal: TDate);

  function SequencialMovContaRealizado(pMovConta: integer; pTransacao: TFDTransaction): Integer;
  procedure IncluirMovimentacaoContaRealizado(pMovContaRealizado: TMovContaRealizado; pTransacao: TFDTransaction);
  procedure LancarMovContaRealizado(pOrigem, pDocOrigem: string; pIDOrigem, pDocIDOrigem: Integer; pValor: Currency; pTransacao: TFDTransaction);
  procedure ExcluirMovContaRealizado(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction);
  procedure FiltrarMovimentos(pReceitas, pDespesas, pMovBanc: Boolean);
  procedure AbrirListaMovContaRealizado(pDataInicial, pDataFinal: TDate);

  function VerificarExistenciaMovimento(pOrigem: string; pOrigemID: Integer): Boolean;

implementation

procedure AbrirQueryLista;
begin
  DMMovContaRealizado.fdqryLISTA_MOVIMENTO_CONTA_REALIZADO.Close;
  DMMovContaRealizado.fdqryLISTA_MOVIMENTO_CONTA_REALIZADO.ParamByName('movr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMMovContaRealizado.fdqryLISTA_MOVIMENTO_CONTA_REALIZADO.ParamByName('movr_dt_emissao').AsDate := getDate;
  DMMovContaRealizado.fdqryLISTA_MOVIMENTO_CONTA_REALIZADO.Open();
end;

procedure FecharQueryLista;
begin
  DMMovContaRealizado.fdqryLISTA_MOVIMENTO_CONTA_REALIZADO.Close;
  if (DMMovContaRealizado.fdtrnsMovContaRealizado.Active) then
    DMMovContaRealizado.fdtrnsMovContaRealizado.Commit;
end;

procedure FiltrarQuery(pTipo: string; pPlanoContas: Integer; pDtInicial, pDtFinal: TDate);
var
  SqlPadrao: String;
begin
  DMMovContaRealizado.fdqryLISTA_MOVIMENTO_CONTA_REALIZADO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMMovContaRealizado.fdqryLISTA_MOVIMENTO_CONTA_REALIZADO);
  DMMovContaRealizado.fdqryLISTA_MOVIMENTO_CONTA_REALIZADO.SQL.Clear;
  DMMovContaRealizado.fdqryLISTA_MOVIMENTO_CONTA_REALIZADO.SQL.Add(SqlPadrao);
  DMMovContaRealizado.fdqryLISTA_MOVIMENTO_CONTA_REALIZADO.SQL.Add(' where                                                                                                     ');
  DMMovContaRealizado.fdqryLISTA_MOVIMENTO_CONTA_REALIZADO.SQL.Add('    (                                                                                                      ');
  DMMovContaRealizado.fdqryLISTA_MOVIMENTO_CONTA_REALIZADO.SQL.Add('      (tb_mov_conta_realizado.movr_empresa = :movr_empresa) ');

 if (pTipo <> EmptyStr) then
   DMMovContaRealizado.fdqryLISTA_MOVIMENTO_CONTA_REALIZADO.SQL.Add(' and (tb_mov_conta_realizado.movr_tipo = ' + QuotedStr(pTipo) + ' )');

 if (pPlanoContas > 0) then
   DMMovContaRealizado.fdqryLISTA_MOVIMENTO_CONTA_REALIZADO.SQL.Add(' and (tb_mov_conta_realizado.movr_id = ' + IntToStr(pPlanoContas) + ' )');

 if ((pDtInicial  > 0) and (pDtFinal >= pDtInicial)) then
   DMMovContaRealizado.fdqryLISTA_MOVIMENTO_CONTA_REALIZADO.SQL.Add(' and (tb_mov_conta_realizado.movr_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDtInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDtFinal) + ')' );

  DMMovContaRealizado.fdqryLISTA_MOVIMENTO_CONTA_REALIZADO.SQL.Add('    )                                                                                                      ');
  DMMovContaRealizado.fdqryLISTA_MOVIMENTO_CONTA_REALIZADO.SQL.Add(' order by tb_mov_conta_realizado.movr_tipo, tb_mov_conta_realizado.movr_plano_contas, tb_mov_conta_realizado.movr_dt_emissao');

  DMMovContaRealizado.fdqryLISTA_MOVIMENTO_CONTA_REALIZADO.ParamByName('movr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMMovContaRealizado.fdqryLISTA_MOVIMENTO_CONTA_REALIZADO.Open();
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  if not(Assigned(pAbertura.pTransacao)) then
    DMMovContaRealizado.fdtrnsMovContaRealizado.StartTransaction;
  DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger02 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADOMOVR_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADOMOVR_MOVIMENTO_CONTA.AsInteger := pAbertura.pInteger01;
    DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADOMOVR_SEQUENCIA.AsInteger := SequencialMovContaRealizado(pAbertura.pInteger01, TFDTransaction(DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADO.Transaction));
    DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADOMOVR_ORIGEM.AsString := 'MANUAL';
    DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADOMOVR_DT_EMISSAO.AsDateTime := getDate;
    DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADOMOVR_DT_LANCAMENTO.AsDateTime := getNow;
    DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADOMOVR_TIPO.AsString := 'D';
    DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADOMOVR_VALOR.AsCurrency := 0;
    DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADOMOVR_USUARIO.AsInteger := TGlobal.GetInstance.UsuId;

    if (pAbertura.pString02 > EmptyStr) then
      DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADOMOVR_HISTORICO.AsString := pAbertura.pString02;

    if (pAbertura.pInteger03 > 0) then
      DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADOMOVR_PLANO_CONTAS.AsInteger := pAbertura.pInteger03;

    if (pAbertura.pCurrency01 > 0) then
      DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADOMOVR_VALOR.AsCurrency := pAbertura.pCurrency01;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADO.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  if Assigned(pAbertura.pTransacao) then
    DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADO.Transaction := pAbertura.pTransacao
  else
    DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADO.Transaction := DMMovContaRealizado.fdtrnsMovContaRealizado;

  DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADO.Close;
  DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADO.ParamByName('movr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADO.ParamByName('movr_movimento').AsInteger := pAbertura.pInteger01;
  DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADO.ParamByName('movr_sequencia').AsInteger := pAbertura.pInteger02;
  DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADO.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vAuditoriaID, vAuditoriaDesricao: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADO.State in [dsEdit, dsInsert]) then
        DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADO.Post;
    end
    else
    if (Acao = 'E') then
    begin
       // Excluir
      DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADO.Delete;
    end
    else
    if (Acao = 'C') then
    begin
    end;
    if (DMMovContaRealizado.fdtrnsMovContaRealizado.Active) then
      DMMovContaRealizado.fdtrnsMovContaRealizado.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADO.State in [dsEdit]) then
      DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADO.Cancel;
    if (DMMovContaRealizado.fdtrnsMovContaRealizado.Active) then
      DMMovContaRealizado.fdtrnsMovContaRealizado.Rollback;
  end;
  DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADO.Close;
end;

procedure AbrirQuerySaldoPlanoContasRealizado(pDataInicio, pDataFim: TDate);
begin
  DMMovContaRealizado.fdqrySALDO_PLANO_CONTAS_REALIZADO.Close;
  DMMovContaRealizado.fdqrySALDO_PLANO_CONTAS_REALIZADO.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMMovContaRealizado.fdqrySALDO_PLANO_CONTAS_REALIZADO.ParamByName('dt_inicial').AsDate := pDataInicio;
  DMMovContaRealizado.fdqrySALDO_PLANO_CONTAS_REALIZADO.ParamByName('dt_final').AsDate   := pDataFim;
  DMMovContaRealizado.fdqrySALDO_PLANO_CONTAS_REALIZADO.Open;
end;

procedure FecharQuerySaldoPlanoContasRealizado();
begin
  DMMovContaRealizado.fdqrySALDO_PLANO_CONTAS_REALIZADO.Close;
end;

procedure FiltrarSaldoPlanoContasRealizado(pZerados, pReceitas, pDespesas: Boolean; pTipo, pTexto: string);
var
  vFiltro: string;
begin
  if not(DMMovContaRealizado.fdqrySALDO_PLANO_CONTAS_REALIZADO.Active) then
    exit;

  DMMovContaRealizado.fdqrySALDO_PLANO_CONTAS_REALIZADO.Filtered := False;

  vFiltro := EmptyStr;
  if not(pReceitas) then
    vFiltro := ' conta_tipo <> ''R'' and conta_tipo <> ''P''';

  if not(pDespesas) then
  begin
    if (vFiltro <> EmptyStr) then
      vFiltro := vFiltro + ' and ';
    vFiltro := vFiltro + ' conta_tipo <> ''D'' and conta_tipo <> ''A''';
  end;

  if not(pZerados) then
  begin
    if (vFiltro <> EmptyStr) then
      vFiltro := vFiltro + ' and ';
    vFiltro := vFiltro + ' conta_valor <> 0';
  end;

  if (pTipo = 'FILTRAR') and (pTexto <> EmptyStr) then
  begin
    if (vFiltro <> EmptyStr) then
      vFiltro := vFiltro + ' and ';
    vFiltro := vFiltro + 'conta_desc like ' + QuotedStr('%' + pTexto + '%');
  end;

  if (vFiltro <> EmptyStr) then
  begin
    DMMovContaRealizado.fdqrySALDO_PLANO_CONTAS_REALIZADO.Filter := vFiltro;
    DMMovContaRealizado.fdqrySALDO_PLANO_CONTAS_REALIZADO.Filtered := True;
  end;

  if (pTipo = 'LOCALIZAR') then
    DMMovContaRealizado.fdqrySALDO_PLANO_CONTAS_REALIZADO.Locate('conta_desc', pTexto, [loPartialKey]);

end;

procedure ImprimirSaldoPlanoContasRealizado(pDataInicial, pDataFinal: TDate);
begin
  DMMovContaRealizado.frxSALDO_PLANO_CONTAS_REALIZADO.variables['vDescFiltros'] := QuotedStr('Período: ' + DateToStr(pDataInicial) + ' até ' + DateToStr(pDataFinal));
  DMMovContaRealizado.frxSALDO_PLANO_CONTAS_REALIZADO.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
  DMMovContaRealizado.frxSALDO_PLANO_CONTAS_REALIZADO.ShowReport();
end;

procedure FiltrarMovimentos(pReceitas, pDespesas, pMovBanc: Boolean);
var
  vFiltro: string;
begin
  if not(DMMovContaRealizado.fdqryLISTA_MOV_CONTA_REALIZADO.Active) then
    exit;

  DMMovContaRealizado.fdqryLISTA_MOV_CONTA_REALIZADO.Filtered := False;
  DMMovContaRealizado.fdqrySALDO_PLANO_CONTAS_SINTETICO.Filtered := False;

  vFiltro := EmptyStr;

  if (pReceitas = False) then
    vFiltro := ' movr_tipo <> ''R''';

  if (pDespesas = False) then
  begin
    if (vFiltro <> EmptyStr) then
      vFiltro := vFiltro + ' and ';
    vFiltro := vFiltro + ' movr_tipo <> ''D''';
  end;

  if (pMovBanc = False) then
  begin
    if (vFiltro <> EmptyStr) then
      vFiltro := vFiltro + ' and ';
    vFiltro := vFiltro + ' movr_origem <> ''TRANS.BANC''';
  end;

  if (vFiltro <> EmptyStr) then
  begin
    DMMovContaRealizado.fdqryLISTA_MOV_CONTA_REALIZADO.Filter := vFiltro;
    DMMovContaRealizado.fdqryLISTA_MOV_CONTA_REALIZADO.Filtered := True;
    // Sintetico
    DMMovContaRealizado.fdqrySALDO_PLANO_CONTAS_SINTETICO.Filter := vFiltro;
    DMMovContaRealizado.fdqrySALDO_PLANO_CONTAS_SINTETICO.Filtered := True;
  end;
end;

procedure AbrirListaMovContaRealizado(pDataInicial, pDataFinal: TDate);
begin
  DMMovContaRealizado.fdqryLISTA_MOV_CONTA_REALIZADO.Close;
  DMMovContaRealizado.fdqryLISTA_MOV_CONTA_REALIZADO.ParamByName('movr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMMovContaRealizado.fdqryLISTA_MOV_CONTA_REALIZADO.ParamByName('data_inicial').AsDate    := pDataInicial;
  DMMovContaRealizado.fdqryLISTA_MOV_CONTA_REALIZADO.ParamByName('data_final').AsDate      := pDataFinal;
  DMMovContaRealizado.fdqryLISTA_MOV_CONTA_REALIZADO.Open();

  //Sintetico
  DMMovContaRealizado.fdqrySALDO_PLANO_CONTAS_SINTETICO.Close;
  DMMovContaRealizado.fdqrySALDO_PLANO_CONTAS_SINTETICO.ParamByName('movr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMMovContaRealizado.fdqrySALDO_PLANO_CONTAS_SINTETICO.ParamByName('data_inicial').AsDate    := pDataInicial;
  DMMovContaRealizado.fdqrySALDO_PLANO_CONTAS_SINTETICO.ParamByName('data_final').AsDate      := pDataFinal;
  DMMovContaRealizado.fdqrySALDO_PLANO_CONTAS_SINTETICO.Open();
end;

function SequencialMovContaRealizado(pMovConta: integer; pTransacao: TFDTransaction): Integer;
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
    Query.SQL.Add('select coalesce(max(tb_mov_conta_realizado.movr_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_mov_conta_realizado                                                    ');
    Query.SQL.Add('where                                                                          ');
    Query.SQL.Add('  (tb_mov_conta_realizado.movr_empresa = :movr_empresa) and                    ');
    Query.SQL.Add('  (tb_mov_conta_realizado.movr_movimento_conta = :movr_movimento_conta)        ');

    Query.ParamByName('movr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('movr_movimento_conta').AsInteger := pMovConta;
    Query.Open;

    proximo_id := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

procedure IncluirMovimentacaoContaRealizado(pMovContaRealizado: TMovContaRealizado; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_MOV_CONTA_REALIZADO (MOVR_EMPRESA,          ');
    Query.SQL.Add('                                     MOVR_MOVIMENTO_CONTA,  ');
    Query.SQL.Add('                                     MOVR_SEQUENCIA,        ');
    Query.SQL.Add('                                     MOVR_PLANO_CONTAS,     ');
    Query.SQL.Add('                                     MOVR_DT_EMISSAO,       ');
    Query.SQL.Add('                                     MOVR_VALOR,            ');
    Query.SQL.Add('                                     MOVR_USUARIO,          ');
    Query.SQL.Add('                                     MOVR_DT_LANCAMENTO,    ');
    Query.SQL.Add('                                     MOVR_ORIGEM,           ');
    Query.SQL.Add('                                     MOVR_ID_ORIGEM,        ');
    Query.SQL.Add('                                     MOVR_DOC_ORIGEM,       ');
    Query.SQL.Add('                                     MOVR_DOC_ID_ORIGEM,    ');
    Query.SQL.Add('                                     MOVR_TIPO,             ');
    Query.SQL.Add('                                     MOVR_HISTORICO)        ');
    Query.SQL.Add('                            values (:MOVR_EMPRESA,          ');
    Query.SQL.Add('                                    :MOVR_MOVIMENTO_CONTA,  ');
    Query.SQL.Add('                                    :MOVR_SEQUENCIA,        ');
    Query.SQL.Add('                                    :MOVR_PLANO_CONTAS,     ');
    Query.SQL.Add('                                    :MOVR_DT_EMISSAO,       ');
    Query.SQL.Add('                                    :MOVR_VALOR,            ');
    Query.SQL.Add('                                    :MOVR_USUARIO,          ');
    Query.SQL.Add('                                    :MOVR_DT_LANCAMENTO,    ');
    Query.SQL.Add('                                    :MOVR_ORIGEM,           ');
    Query.SQL.Add('                                    :MOVR_ID_ORIGEM,        ');
    Query.SQL.Add('                                    :MOVR_DOC_ORIGEM,       ');
    Query.SQL.Add('                                    :MOVR_DOC_ID_ORIGEM,    ');
    Query.SQL.Add('                                    :MOVR_TIPO,             ');
    Query.SQL.Add('                                    :MOVR_HISTORICO)        ');

    // Prencher Parametros
    Query.ParamByName('MOVR_EMPRESA').AsInteger         := TGlobal.GetInstance.EmpId;
    Query.ParamByName('MOVR_MOVIMENTO_CONTA').AsInteger := pMovContaRealizado.MovrMovimentoConta;
    Query.ParamByName('MOVR_SEQUENCIA').AsInteger       := SequencialMovContaRealizado(pMovContaRealizado.MovrMovimentoConta, pTransacao);
    Query.ParamByName('MOVR_PLANO_CONTAS').AsInteger    := pMovContaRealizado.MovrPlanoContas;
    Query.ParamByName('MOVR_DT_EMISSAO').AsDate         := pMovContaRealizado.MovrDtEmissao;
    Query.ParamByName('MOVR_VALOR').AsCurrency          := pMovContaRealizado.MovrValor;
    Query.ParamByName('MOVR_USUARIO').AsInteger         := pMovContaRealizado.MovrUsuario;
    Query.ParamByName('MOVR_DT_LANCAMENTO').AsDateTime  := pMovContaRealizado.MovrDtLancamento;
    Query.ParamByName('MOVR_ORIGEM').AsString           := pMovContaRealizado.MovrOrigem;

    if (pMovContaRealizado.MovrIdOrigem > 0 ) then
      Query.ParamByName('MOVR_ID_ORIGEM').AsInteger     := pMovContaRealizado.MovrIdOrigem
    else
      Query.ParamByName('MOVR_ID_ORIGEM').IsNull;

    Query.ParamByName('MOVR_DOC_ORIGEM').AsString           := pMovContaRealizado.MovrDocOrigem;

    if (pMovContaRealizado.MovrDocIdOrigem > 0 ) then
      Query.ParamByName('MOVR_DOC_ID_ORIGEM').AsInteger     := pMovContaRealizado.MovrDocIdOrigem
    else
      Query.ParamByName('MOVR_DOC_ID_ORIGEM').IsNull;

    Query.ParamByName('MOVR_TIPO').AsString                := pMovContaRealizado.MovrTipo;
    Query.ParamByName('MOVR_HISTORICO').AsString           := pMovContaRealizado.MovrHistorico;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure LancarMovContaRealizado(pOrigem, pDocOrigem: string; pIDOrigem, pDocIDOrigem: Integer; pValor: Currency; pTransacao: TFDTransaction);
var
  vOrigemMov, vTipoDoc, vTipoConta: string;
  vOrigemIDMov: Integer;
  vValorAberto, vValorMov, vValorRestante: Currency;
  Query: TFDQuery;
  vMovContaRealizado: TMovContaRealizado;
begin
  vValorAberto := 0;
  vValorMov := 0;
  vValorRestante := 0;
  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := pTransacao;
  try
    Query.Close;
    Query.SQL.Clear;
    if (pDocOrigem = 'PAG') then
    begin
      Query.SQL.Text := ' select                                     ' +
                        '    tb_pagamento.pag_tipo as tipo,          ' +
                        '    tb_pagamento.pag_origem as origem,      ' +
                        '    tb_pagamento.pag_id_origem as id_origem ' +
                        ' from tb_pagamento                          ' +
                        ' where                                      ' +
                        '      (tb_pagamento.pag_empresa = :empresa) ' +
                        '   and                                      ' +
                        '      (tb_pagamento.pag_id = :id)           ' ;


    end
    else
    if (pDocOrigem = 'REC') then
    begin
      Query.SQL.Text := ' select                                     ' +
                        '    tb_recebimento.rec_tipo as tipo,          ' +
                        '    tb_recebimento.rec_origem as origem,      ' +
                        '    tb_recebimento.rec_id_origem as id_origem ' +
                        ' from tb_recebimento                          ' +
                        ' where                                      ' +
                        '      (tb_recebimento.rec_empresa = :empresa) ' +
                        '   and                                      ' +
                        '      (tb_recebimento.rec_id = :id)           ' ;


    end;

    Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('id').AsInteger := pDocIDOrigem;
    Query.Open();
    if (Query.RecordCount > 0) then
    begin
      if (Query.FieldByName('origem').AsString = 'MANUAL') or (Query.FieldByName('origem').AsString = 'IMPORTACAO') or (Query.FieldByName('origem').AsString = 'JUROS.BOL')
        or (Query.FieldByName('origem').AsString = 'COMPRA') or (Query.FieldByName('origem').AsString = 'REC.COMPRA')  then
      begin
        vOrigemMov   := pDocOrigem;
        vOrigemIDMov := pDocIDOrigem;
      end
      else // Se origem for bordero de recebimento ou de pagamento não lança plano de contas realizado
      if (Query.FieldByName('origem').AsString = 'BD.REC') or
         (Query.FieldByName('origem').AsString = 'BD.PAG') then
        Exit
      else
      begin
        vOrigemMov := Query.FieldByName('origem').AsString;
        vOrigemIDMov := Query.FieldByName('id_origem').AsInteger;
      end;
      vTipoDoc := Query.FieldByName('tipo').AsString;
    end;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Text := ' select                                                '+
                      '     tb_movimento_conta.mov_conta_debito,              '+
                      '     tb_movimento_conta.mov_conta_credito,             '+
                      '    (tb_movimento_conta.mov_valor - (select valor from sp_mov_conta_realizado(:empresa, tb_movimento_conta.mov_id, :dt_inicial, :dt_final))) as valor_aberto, '+
                      '     tb_movimento_conta.mov_id,                        '+
                      '     tb_movimento_conta.mov_dt_emissao                 '+
                      ' from tb_movimento_conta                               '+
                      ' where                                                 '+
                      '       (tb_movimento_conta.mov_empresa = :empresa)     '+
                      '    and                                                '+
                      '       (tb_movimento_conta.mov_origem = :origem)       '+
                      '    and                                                '+
                      '       (tb_movimento_conta.mov_id_origem = :id_origem) ';

    Query.ParamByName('empresa').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('origem').AsString     := vOrigemMov;
    Query.ParamByName('id_origem').AsInteger := vOrigemIDMov;
    Query.ParamByName('dt_inicial').AsDate   := 0;
    Query.ParamByName('dt_final').AsDate     := getDate;
    Query.Open();
    vValorRestante := pValor;

    while not(Query.Eof) and (vValorRestante > 0) do
    begin
      if (Query.FieldByName('valor_aberto').AsCurrency > 0) then
      begin
        vValorAberto := Query.FieldByName('valor_aberto').AsCurrency;

        vMovContaRealizado := TMovContaRealizado.Create;
        try
          if (vValorRestante > vValorAberto) then
            vValorMov := vValorAberto
          else
            vValorMov := vValorRestante;

          vMovContaRealizado.MovrMovimentoConta := Query.FieldByName('mov_id').AsInteger;
          vMovContaRealizado.MovrDtEmissao      := getDate;

          if (pDocOrigem = 'PAG') then
          begin
            if (vTipoDoc = 'CR') then
            begin
              vMovContaRealizado.MovrPlanoContas := Query.FieldByName('mov_conta_credito').AsInteger;
              vMovContaRealizado.MovrTipo        := 'R';
            end
            else
            begin
              vMovContaRealizado.MovrPlanoContas := Query.FieldByName('mov_conta_debito').AsInteger;
              vMovContaRealizado.MovrTipo        := 'D';
            end;
          end
          else
          if (pDocOrigem = 'REC') then
          begin
            if (vTipoDoc = 'CR') then
            begin
              vMovContaRealizado.MovrPlanoContas := Query.FieldByName('mov_conta_debito').AsInteger;
              vMovContaRealizado.MovrTipo        := 'D';
            end
            else
            begin
              vMovContaRealizado.MovrPlanoContas := Query.FieldByName('mov_conta_credito').AsInteger;
              vMovContaRealizado.MovrTipo        := 'R';
            end;
          end;

          vMovContaRealizado.MovrValor         := vValorMov;

          vMovContaRealizado.MovrUsuario       := TGlobal.GetInstance.UsuId;
          vMovContaRealizado.MovrDtLancamento  := getNow;
          vMovContaRealizado.MovrOrigem        := pOrigem;
          vMovContaRealizado.MovrIdOrigem      := pIDOrigem;
          vMovContaRealizado.MovrDocOrigem     := pDocOrigem;
          vMovContaRealizado.MovrDocIdOrigem   := pDocIDOrigem;

          UClassMovContaRealizado.IncluirMovimentacaoContaRealizado(vMovContaRealizado, pTransacao);

          vValorRestante := vValorRestante - vValorAberto;
        finally
          FreeAndNil(vMovContaRealizado);
        end;
      end;
      Query.Next;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirMovContaRealizado(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_MOV_CONTA_REALIZADO        ');
    Query.SQL.Add(' where (MOVR_EMPRESA = :MOVR_EMPRESA) and  ');
    Query.SQL.Add('       (MOVR_ORIGEM = :MOVR_ORIGEM) and    ');
    Query.SQL.Add('       (MOVR_ID_ORIGEM = :MOVR_ID_ORIGEM)  ');

    // Prencher Parametros
    Query.ParamByName('MOVR_EMPRESA').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('MOVR_ORIGEM').AsString     := pOrigem;
    Query.ParamByName('MOVR_ID_ORIGEM').AsInteger := pIdOrigem;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

function VerificarExistenciaMovimento(pOrigem: string; pOrigemID: Integer): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMMovContaRealizado.fdtrnsMovContaRealizado;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('     coalesce(count(tb_mov_conta_realizado.movr_sequencia), 0) as qtde ');
    Query.SQL.Add(' from tb_mov_conta_realizado                              ');
    Query.SQL.Add('    left outer join tb_movimento_conta on (tb_mov_conta_realizado.movr_empresa = tb_movimento_conta.mov_empresa) and (tb_mov_conta_realizado.movr_movimento_conta = tb_movimento_conta.mov_id) ');
    Query.SQL.Add(' where                                                      ');
    Query.SQL.Add('       (tb_mov_conta_realizado.movr_empresa = :mov_empresa) ');
    Query.SQL.Add('    and                                                     ');
    Query.SQL.Add('       (tb_movimento_conta.mov_origem = :mov_origem)        ');
    Query.SQL.Add('    and                                                     ');
    Query.SQL.Add('       (tb_movimento_conta.mov_id_origem = :mov_id_origem)  ');

    // Prencher Parametros
    Query.ParamByName('mov_empresa').AsInteger   := TGlobal.GetInstance.EmpId;
    Query.ParamByName('mov_origem').AsString     := pOrigem;
    Query.ParamByName('mov_id_origem').AsInteger := pOrigemID;
    Query.Open;

    Result := (Query.FieldByName('qtde').AsInteger > 0);

  finally
    FreeAndNil(Query);
  end;

end;

end.
