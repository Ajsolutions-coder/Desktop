unit UClassChequeEmitido;

interface
uses UClassGlobal, UDMChequeEmitido, DB, FireDAC.Comp.Client, UDMBase, SysUtils, System.StrUtils;

Type
  TChequeEmitido = Class
  Protected
   FCheEmpresa               : Integer;
   FCheId                    : Integer;
   FCheFornecedor            : Integer;
   FCheStatus                : String;
   FCheImpresso              : String;
   FCheNumeroCheque          : String;
   FCheContaBancaria         : String;
   FCheBanco                 : String;
   FCheBancoAgencia          : String;
   FCheNominal               : String;
   FCheValorCheque           : Currency;
   FCheDtEmissao             : TDate;
   FCheDtVencimento          : TDate;
   FCheDtEmissaoIni          : TDate;
   FCheDtVenctoIni           : TDate;
   FCheDtEmissaoFinal        : TDate;
   FCheDtVenctoFinal         : TDate;
   FCheDtCompensacao         : TDate;
   FCheDtCompInicial         : TDate;
   FCheDtCompFinal           : TDate;
   FCheHistorico             : String;
   FCheUsuario               : Integer;
   FCheDtLancamento          : TDateTime;
   FCheOrigem                : String;
   FCheIdOrigem              : Integer;

  Published
    property CheEmpresa           : Integer   read FCheEmpresa               write FCheEmpresa          ;
    property CheId                : Integer   read FCheId                    write FCheId               ;
    property CheFornecedor        : Integer   read FCheFornecedor            write FCheFornecedor       ;
    property CheStatus            : String    read FCheStatus                write FCheStatus           ;
    property CheImpresso          : String    read FCheImpresso              write FCheImpresso         ;
    property CheNumeroCheque      : String    read FCheNumeroCheque          write FCheNumeroCheque     ;
    property CheContaBancaria     : String    read FCheContaBancaria         write FCheContaBancaria    ;
    property CheBancoAgencia      : String    read FCheBancoAgencia          write FCheBancoAgencia     ;
    property CheBanco             : String    read FCheBanco                 write FCheBanco            ;
    property CheNominal           : String    read FCheNominal               write FCheNominal          ;
    property CheValorCheque       : Currency  read FCheValorCheque           write FCheValorCheque      ;
    property CheDtEmissao         : TDate     read FCheDtEmissao             write FCheDtEmissao        ;
    property CheDtVencimento      : TDate     read FCheDtVencimento          write FCheDtVencimento     ;
    property CheDtEmissaoIni      : TDate     read FCheDtEmissaoIni          write FCheDtEmissaoIni     ;
    property CheDtVenctoIni       : TDate     read FCheDtVenctoIni           write FCheDtVenctoIni      ;
    property CheDtEmissaoFinal    : TDate     read FCheDtEmissaoFinal        write FCheDtEmissaoFinal   ;
    property CheDtVenctoFinal     : TDate     read FCheDtVenctoFinal         write FCheDtVenctoFinal    ;
    property CheDtCompensacao     : TDate     read FCheDtCompensacao         write FCheDtCompensacao    ;
    property CheDtCompInicial     : TDate     read FCheDtCompInicial         write FCheDtCompInicial    ;
    property CheDtCompFinal       : TDate     read FCheDtCompFinal           write FCheDtCompFinal      ;
    property CheHistorico         : String    read FCheHistorico             write FCheHistorico        ;
    property CheUsuario           : Integer   read FCheUsuario               write FCheUsuario          ;
    property CheDtLancamento      : TDateTime read FCheDtLancamento          write FCheDtLancamento     ;
    property CheOrigem            : String    read FCheOrigem                write FCheOrigem           ;
    property CheIdOrigem          : Integer   read FCheIdOrigem              write FCheIdOrigem         ;
  End;

  TChequeEmitidoItem = Class
  Protected
    FCheiEmpresa         :  Integer;
    FCheiChequeEmitido  :  Integer;
    FCheiSequencial      :  Integer;
    FCheiAcao            :  String;
    FCheiDtProcessamento :  TDate;
    FCheiHistorico       :  String;
    FCheiDtLancamento    :  TDateTime;
    FCheiOrigemMovimento :  String;
    FCheiOrigemNumero    :  Integer;
    FCheiUsuario         :  Integer;

  Published
    property CheiEmpresa         : Integer    read FCheiEmpresa          write FCheiEmpresa         ;
    property CheiChequeEmitido  : Integer    read FCheiChequeEmitido   write FCheiChequeEmitido  ;
    property CheiSequencial      : Integer    read FCheiSequencial       write FCheiSequencial      ;
    property CheiAcao            : String     read FCheiAcao             write FCheiAcao            ;
    property CheiDtProcessamento : TDate      read FCheiDtProcessamento  write FCheiDtProcessamento ;
    property CheiHistorico       : String     read FCheiHistorico        write FCheiHistorico       ;
    property CheiDtLancamento    : TDateTime  read FCheiDtLancamento     write FCheiDtLancamento    ;
    property CheiOrigemMovimento : String     read FCheiOrigemMovimento  write FCheiOrigemMovimento ;
    property CheiOrigemNumero    : Integer    read FCheiOrigemNumero     write FCheiOrigemNumero    ;
    property CheiUsuario         : Integer    read FCheiUsuario          write FCheiUsuario         ;
  End;


  procedure AbrirQueryLista;
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pObjChequeEmitido: TChequeEmitido);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure AlterarStatusSituacaoCheque(pjChequeEmitido: Integer; pStatus, pSituacao: string; pTransacao: TFDTransaction);
  procedure LancarMovimentacaoContaBancaria(pAcao: string);

  procedure LancarMovimentacaoPlanoContas(pContaDebito, pContaCredito: Integer; pAcao, pHitorico: String; pData: TDate);

  //Feito para importação dos dados TECMAR
  function IncluirChequeEmitido(pObjChequeEmitido: TChequeEmitido; pTransacao: TFDTransaction) : integer;

  // Cheque Item
  procedure AbrirQueryItem(pRecebimento: Integer);
  procedure FecharQueryItem();
  procedure IncluirMovimentacaoChequeEmitido(pjChequeEmitidoItem: TChequeEmitidoItem; pTransacao: TFDTransaction);
  function SequencialChequeEmitidoItem(pjChequeEmitido: integer): Integer;
  procedure ExcluirChequeEmitidoItem(pjChequeEmitido: Integer; pTransacao: TFDTransaction);

  //Relatório
  procedure AbrirQueryRelChequeEmitido(pStatus, pFornecedor, pTipoData: string; pDataInicial, pDataFinal: TDate);
  procedure FecharQueryRelChequeEmitido();

  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassContaBancaria,
  UClassAuditoria, UClassCaixa, UClassMovimentoConta;

procedure AbrirQueryLista;
begin
  DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDO.ParamByName('che_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDO.ParamByName('che_dt_emissao').AsDate := getDate;
  DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDO.Open();
end;

procedure FecharQueryLista;
begin
  DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDO.Close;
  if (DMChequeEmitido.fdtrnsChequeEmitido.Active) then
    DMChequeEmitido.fdtrnsChequeEmitido.Commit;
end;

procedure FiltrarQuery(pObjChequeEmitido: TChequeEmitido);
var
  SqlPadrao: String;
begin
  DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDO);
  DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDO.SQL.Clear;
  DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDO.SQL.Add(SqlPadrao);
  DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDO.SQL.Add(' where ( tb_cheque_emitido.che_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pObjChequeEmitido.CheNumeroCheque <> EmptyStr) then
    DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDO.SQL.Add(' and ( tb_cheque_emitido.che_numero_cheque = ' + QuotedStr(pObjChequeEmitido.CheNumeroCheque) + ')' );

  if (pObjChequeEmitido.CheContaBancaria <> EmptyStr) then
  begin
    DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDO.SQL.Add(' and ( tb_cheque_emitido.che_conta_bancaria = ' + QuotedStr(pObjChequeEmitido.CheContaBancaria) + ')' );
    DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDO.SQL.Add(' and ( tb_cheque_emitido.che_banco = ' + QuotedStr(pObjChequeEmitido.CheBanco) + ')' );
    DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDO.SQL.Add(' and ( tb_cheque_emitido.che_banco_agencia = ' + QuotedStr(pObjChequeEmitido.CheBancoAgencia) + ')' );
  end;

   if (pObjChequeEmitido.CheFornecedor > 0) then
    DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDO.SQL.Add(' and ( tb_cheque_emitido.che_fornecedor = ' + IntToStr(pObjChequeEmitido.CheFornecedor) + ')' );

  if (pObjChequeEmitido.CheStatus <> 'TODOS') then
    DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDO.SQL.Add(' and ( tb_cheque_emitido.che_status = ' + QuotedStr(pObjChequeEmitido.CheStatus) + ')' );

  if (pObjChequeEmitido.CheImpresso <> 'TODOS') then
    DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDO.SQL.Add(' and ( tb_cheque_emitido.che_situacao = ' + QuotedStr(pObjChequeEmitido.CheImpresso) + ')' );

  if (pObjChequeEmitido.CheOrigem <> 'TODOS') then
    DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDO.SQL.Add(' and ( tb_cheque_emitido.che_origem = ' + QuotedStr(pObjChequeEmitido.CheOrigem) + ')' );

  if (pObjChequeEmitido.CheidOrigem  > 0) then
    DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDO.SQL.Add(' and ( tb_cheque_emitido.che_id_origem = ' + IntToStr(pObjChequeEmitido.CheIdOrigem) + ')' );

  if (pObjChequeEmitido.CheDtEmissaoIni  > 0) then
    DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDO.SQL.Add(' and ( tb_cheque_emitido.che_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pObjChequeEmitido.CheDtEmissaoIni) + ' and ' + TGlobal.GetInstance.DataSQL(pObjChequeEmitido.CheDtEmissaoFinal) + ')' );

  if (pObjChequeEmitido.CheDtVenctoIni  > 0) then
    DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDO.SQL.Add(' and ( tb_cheque_emitido.che_dt_vencimento between ' + TGlobal.GetInstance.DataSQL(pObjChequeEmitido.CheDtVenctoIni) + ' and ' + TGlobal.GetInstance.DataSQL(pObjChequeEmitido.CheDtVenctoFinal) + ')' );

   if (pObjChequeEmitido.CheDtCompInicial  > 0) then
    DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDO.SQL.Add(' and ( tb_cheque_emitido.che_dt_compesacao between ' + TGlobal.GetInstance.DataSQL(pObjChequeEmitido.CheDtCompInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pObjChequeEmitido.CheDtCompFinal) + ')' );

  DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDO.SQL.Add(' order by tb_cheque_emitido.che_id desc');
  DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir Query para manutenção do Cheque
  DMChequeEmitido.fdqryTB_CHEQUE_EMITIDO.Close;
  DMChequeEmitido.fdqryTB_CHEQUE_EMITIDO.ParamByName('che_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMChequeEmitido.fdqryTB_CHEQUE_EMITIDO.ParamByName('che_id').AsInteger := pAbertura.pInteger01;
  DMChequeEmitido.fdqryTB_CHEQUE_EMITIDO.Open;
  // Abrir Query Movimentação Cheque
  UClassChequeEmitido.AbrirQueryItem(pAbertura.pInteger01);
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  ObjChequeEmitidoItem: TChequeEmitidoItem;
  vChequeID, vChequeNumero: string; // Variavel para armazenar ID e Nome para Auditoria
  vObjContaBancaria: TContaBancaria;
begin
  if (Botao = 'CON') then
  begin
    vChequeID   := DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_ID.AsString;
    vChequeNumero := DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_NUMERO_CHEQUE.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      // Gravar Cheque
      if (DMChequeEmitido.fdqryTB_CHEQUE_EMITIDO.State in [dsEdit, dsInsert]) then
        DMChequeEmitido.fdqryTB_CHEQUE_EMITIDO.Post;

      if (DMChequeEmitido.fdtrnsChequeEmitido.Active) then
        DMChequeEmitido.fdtrnsChequeEmitido.CommitRetaining;

      if (Acao = 'I') then
      begin
        // Alimentar Objeto ChequeItem para inclusão do registro de Movimentação
        ObjChequeEmitidoItem := TChequeEmitidoItem.Create;
        try
          ObjChequeEmitidoItem.CheiChequeEmitido     := DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_ID.AsInteger;
          ObjChequeEmitidoItem.CheiAcao               := 'CE';
          ObjChequeEmitidoItem.CheiDtProcessamento    := getDate;
          ObjChequeEmitidoItem.CheiHistorico          := TGlobal.GetInstance.iif(DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_ORIGEM.AsString = 'MANUAL',
                                                                                  'INCLUSAO MANUAL DO CHEQUE EMITIDO',
                                                                                  'INCLUSAO PELO ' + DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_ORIGEM.AsString +
                                                                                  ' DE CÓDIGO ' + DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_ID_ORIGEM.AsString);
          ObjChequeEmitidoItem.CheiDtLancamento    := getNow();
          ObjChequeEmitidoItem.CheiOrigemMovimento := DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_ORIGEM.AsString;
          ObjChequeEmitidoItem.CheiOrigemNumero    := DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_ID_ORIGEM.AsInteger;
          ObjChequeEmitidoItem.CheiUsuario         := TGlobal.GetInstance.UsuId;
          // Incluir Movimentação para o Cheque
          UClassChequeEmitido.IncluirMovimentacaoChequeEmitido(ObjChequeEmitidoItem, DMChequeEmitido.fdtrnsChequeEmitido);
        finally
          FreeAndNil(ObjChequeEmitidoItem);
        end;
      end;

      // Lançar Movimentação na conta bancária
      if (Acao <> 'V') then
      begin
        UClassChequeEmitido.LancarMovimentacaoContaBancaria(Acao);
        // Lançar Movimentação do Plano Contas se cheque estiver em aberto
        if (DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_STATUS.AsString = 'AB') then
          UClassChequeEmitido.LancarMovimentacaoPlanoContas(DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_CONTA_DEBITO.AsInteger,
                                                            DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_CONTA_CREDITO.AsInteger,
                                                            Acao, 'CHQ. EMIT', DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_DT_EMISSAO.AsDateTime);
      end;

      // Comitar e fechar Transação
      if (DMChequeEmitido.fdtrnsChequeEmitido.Active) then
        DMChequeEmitido.fdtrnsChequeEmitido.Commit;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Movimentações Cheque
      UClassChequeEmitido.ExcluirChequeEmitidoItem(DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_ID.AsInteger, DMChequeEmitido.fdtrnsChequeEmitido);
       // Excluir
      UClassContaBancaria.ExcluirMovimentacaoContaBancaria('CHQ.EMIT', DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_ID.AsInteger, DMChequeEmitido.fdtrnsChequeEmitido);
      UClassMovimentoConta.ExcluirMovimentacaoConta('CHQ.EMIT', DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_ID.AsInteger, DMChequeEmitido.fdtrnsChequeEmitido);
      // Excluir Cheque
      DMChequeEmitido.fdqryTB_CHEQUE_EMITIDO.Delete;
      if (DMChequeEmitido.fdtrnsChequeEmitido.Active) then
        DMChequeEmitido.fdtrnsChequeEmitido.Commit;
    end
    else
    if (Acao = 'CP') then
    begin
      // Lançar Movimentação do Plano Contas
      vObjContaBancaria := UClassContaBancaria.RetornarDadosContaBancaria(DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_CONTA_BANCARIA.AsString, DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_BANCO.AsString, DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_BANCO_AGENCIA.AsString);
      try
        if (DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_CONTA_DEBITO.AsInteger > 0) and (vObjContaBancaria.CbcContaAtivo > 0) then
        begin

          UClassChequeEmitido.LancarMovimentacaoPlanoContas(DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_CONTA_CREDITO.AsInteger,
                                                            vObjContaBancaria.CbcContaAtivo,
                                                            Acao, 'COMP. CHQ.EMIT', DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_DT_EMISSAO.AsDateTime);
        end;
      finally
        FreeAndNil(vObjContaBancaria);
      end;

       // Alimentar Objeto RecebimentoItem para inclusão do registro de Movimentação
      ObjChequeEmitidoItem := TChequeEmitidoItem.Create;
      try
        ObjChequeEmitidoItem.CheiChequeEmitido     := DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_ID.AsInteger;
        ObjChequeEmitidoItem.CheiAcao               := 'CP';
        ObjChequeEmitidoItem.CheiDtProcessamento    := getDate;
        ObjChequeEmitidoItem.CheiHistorico          := 'COMPENSAÇÃO DO CHEQUE EMITIDO';
        ObjChequeEmitidoItem.CheiDtLancamento       := getNow();
        ObjChequeEmitidoItem.CheiOrigemMovimento    := 'MANUAL';
        ObjChequeEmitidoItem.CheiOrigemNumero       := DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_ID.AsInteger;
        ObjChequeEmitidoItem.CheiUsuario             := TGlobal.GetInstance.UsuId;
        // Incluir Movimentação para o Recebimento
        UClassChequeEMitido.IncluirMovimentacaoChequeEmitido(ObjChequeEmitidoItem, DMChequeEmitido.fdtrnsChequeEmitido);
      finally
        FreeAndNil(ObjChequeEmitidoItem);
      end;
      // Coloca Query em Edição e muda Status para CANCELADO
      DMChequeEmitido.fdqryTB_CHEQUE_EMITIDO.Edit;
      DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_STATUS.AsString := 'CP';
      if (DMChequeEmitido.fdqryTB_CHEQUE_EMITIDO.State in [dsEdit, dsInsert]) then
        DMChequeEmitido.fdqryTB_CHEQUE_EMITIDO.Post;
      // Lançar Movimentação na conta bancária
      UClassChequeEmitido.LancarMovimentacaoContaBancaria(Acao);
      // Comitar e fechar Transação
      if (DMChequeEmitido.fdtrnsChequeEmitido.Active) then
        DMChequeEmitido.fdtrnsChequeEmitido.Commit;
    end
    else
    if (Acao = 'C') then
    begin
      // Alimentar Objeto RecebimentoItem para inclusão do registro de Movimentação
      ObjChequeEmitidoItem := TChequeEmitidoItem.Create;
      try
        ObjChequeEmitidoItem.CheiChequeEmitido     := DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_ID.AsInteger;
        ObjChequeEmitidoItem.CheiAcao               := 'CN';
        ObjChequeEmitidoItem.CheiDtProcessamento    := getDate;
        ObjChequeEmitidoItem.CheiHistorico          := 'CANCELAMENTO MANUAL DO CHEQUE EMITIDO';
        ObjChequeEmitidoItem.CheiDtLancamento       := getNow();
        ObjChequeEmitidoItem.CheiOrigemMovimento    := 'MANUAL';
        ObjChequeEmitidoItem.CheiOrigemNumero       := DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_ID.AsInteger;
        ObjChequeEmitidoItem.CheiUsuario             := TGlobal.GetInstance.UsuId;
        // Incluir Movimentação para o Recebimento
        UClassChequeEMitido.IncluirMovimentacaoChequeEmitido(ObjChequeEmitidoItem, DMChequeEmitido.fdtrnsChequeEmitido);
      finally
        FreeAndNil(ObjChequeEmitidoItem);
      end;
      // Coloca Query em Edição e muda Status para CANCELADO
      DMChequeEmitido.fdqryTB_CHEQUE_EMITIDO.Edit;
      DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_STATUS.AsString := 'CN';
      if (DMChequeEmitido.fdqryTB_CHEQUE_EMITIDO.State in [dsEdit, dsInsert]) then
        DMChequeEmitido.fdqryTB_CHEQUE_EMITIDO.Post;
      // Excluir
      UClassContaBancaria.ExcluirMovimentacaoContaBancaria('CHQ.EMIT', DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_ID.AsInteger, DMChequeEmitido.fdtrnsChequeEmitido);
      // Cancelar Movimentações Plano de Contas
      UClassMovimentoConta.CancelarMovimentacaoConta('CHQ.EMIT', DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_ID.AsInteger, DMChequeEmitido.fdtrnsChequeEmitido);
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if Acao = 'CP' then Acao := 'A';
      QryNovo := DMChequeEmitido.fdqryTB_CHEQUE_EMITIDO;
      UClassAuditoria.AuditarQuery('TB_CHEQUE_EMITIDO', 'CHEQUES EMITIDOS', vChequeID, vChequeNumero, Acao, getNow, QryAnterior, QryNovo, DMChequeEmitido.fdtrnsChequeEmitido, TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMChequeEmitido.fdtrnsChequeEmitido.Active) then
      DMChequeEmitido.fdtrnsChequeEmitido.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMChequeEmitido.fdqryTB_CHEQUE_EMITIDO.State in [dsEdit]) then
      DMChequeEmitido.fdqryTB_CHEQUE_EMITIDO.Cancel;
    if (DMChequeEmitido.fdtrnsChequeEmitido.Active) then
      DMChequeEmitido.fdtrnsChequeEmitido.Rollback;
  end;
  // Fechar Query Manutenção Cheque
  DMChequeEmitido.fdqryTB_CHEQUE_EMITIDO.Close;
  // Fechar Query Movimentação Cheque Emitido
  UClassChequeEmitido.FecharQueryItem;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
var
  vobjCaixa: TCaixa;
begin
  DMChequeEmitido.fdtrnsChequeEmitido.StartTransaction;
  DMChequeEmitido.fdqryTB_CHEQUE_EMITIDO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMChequeEmitido.fdqryTB_CHEQUE_EMITIDO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_CHEQUE_EMITIDO');

    // 4 - Preecher os campos chave
    if (pAbertura.pInteger02 > 0) then        DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_FORNECEDOR.AsInteger   := pAbertura.pInteger02; // Fornecedor se não for Zero
    if (pAbertura.pString01 <> EmptyStr) then DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_ORIGEM.AsString     := pAbertura.pString01;  // Origem se não for Vazio
    if (pAbertura.pInteger03 > 0) then        DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_ID_ORIGEM.AsInteger := pAbertura.pInteger03; // Id Origem se não for Zero
    if (pAbertura.pInteger04 > 0) then        DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_CONTA_DEBITO.AsInteger := pAbertura.pInteger04; // Conta para Debitar no Plano de Contas
    if (pAbertura.pInteger06 > 0) then        DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_PLANO_CONTAS.AsInteger := pAbertura.pInteger06; // Plano Contas Receite/Despesa

    if (TGlobal.GetInstance.EmpcContaChequeEmit > 0) then DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_CONTA_CREDITO.AsInteger := TGlobal.GetInstance.EmpcContaChequeEmit; // Conta padrão para Creditar Cheque Emitidos no Plano de Contas

    DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_STATUS.AsString          := 'AB';
    DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_IMPRESSO.AsString        := 'N';
    DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_DT_LANCAMENTO.AsDateTime := getNow;
    DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_DT_EMISSAO.AsDateTime    := getDate;
    DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_DT_VENCIMENTO.AsDateTime := getDate;
    DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_VALOR_CHEQUE.AsFloat     := 0;
    DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_USUARIO.AsInteger        := TGlobal.GetInstance.UsuId;

    // Buscar Caixa vinculado a Usuario
    vobjCaixa := UClassCaixa.RetornaDadosCaixa(0, DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_USUARIO.AsInteger);
    try
      if (vobjCaixa.PCaxId > 0) then
        DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_CAIXA.AsInteger := vobjCaixa.PCaxId;
    finally
      FreeAndNil(vobjCaixa);
    end;

  end;
  if (Acao = 'A') or (Acao = 'CP') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMChequeEmitido.fdqryTB_CHEQUE_EMITIDO.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMChequeEmitido.fdtrnsChequeEmitido;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMChequeEmitido.fdqryTB_CHEQUE_EMITIDO.SQL.Text;
    QryAnterior.ParamByName('che_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('che_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;


procedure AlterarStatusSituacaoCheque(pjChequeEmitido: Integer; pStatus, pSituacao: string; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update tb_cheque_emitido ');
    Query.SQL.Add('set tb_cheque_emitido.che_status = ''' + pStatus + ''' ');
    Query.SQL.Add('where (tb_cheque_emitido.che_empresa = :che_empresa) and ');
    Query.SQL.Add('      (tb_cheque_emitido.che_id = :che_id) ');
    Query.ParamByName('che_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('che_id').AsInteger := pjChequeEmitido;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure LancarMovimentacaoContaBancaria(pAcao: string);
var
  ObjContaBancariaMov : TContaBancariaMov;
begin
  ObjContaBancariaMov := TContaBancariaMov.Create;
  try
    // Alimentar Objeto para passar por parametro
    ObjContaBancariaMov.CbcmBanco         := DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_BANCO.AsString;
    ObjContaBancariaMov.CbcmBancoAgencia  := DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_BANCO_AGENCIA.AsString;
    ObjContaBancariaMov.CbcmNumeroConta   := DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_CONTA_BANCARIA.AsString;
    ObjContaBancariaMov.CbcmDebitoCredito := 'D';
    ObjContaBancariaMov.CbcmDtEmissao     := getDate;
    ObjContaBancariaMov.CbcmValor         := DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_VALOR_CHEQUE.AsCurrency;
    ObjContaBancariaMov.CbcmCompensado    := IfThen(DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_STATUS.AsString = 'CP', 'S', 'N');
    ObjContaBancariaMov.CbcmStatus        := IfThen(DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_STATUS.AsString = 'CP', 'P', 'A');
    ObjContaBancariaMov.CbcmDtCompensado  := DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_DT_COMPESACAO.AsDateTime;
    ObjContaBancariaMov.CbcmDtAgendado    := DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_DT_VENCIMENTO.AsDateTime;
    ObjContaBancariaMov.CbcmUsuario       := TGlobal.GetInstance.UsuId;
    ObjContaBancariaMov.CbcmDtLancamento  := getNow;
    ObjContaBancariaMov.CbcmHistorico     :=  'DEBITO REF CHQ.EMIT: ' + DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_NUMERO_CHEQUE.AsString;
    ObjContaBancariaMov.CbcmObservacao    := EmptyStr;
    ObjContaBancariaMov.CbcmOrigem        := 'CHQ.EMIT';
    ObjContaBancariaMov.CbcmIdOrigem      := DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_ID.AsInteger;

    // Lançar movimentação conta bancária
    UClassContaBancaria.IncluirMovimentacaoContaBancaria(pAcao, ObjContaBancariaMov, DMChequeEmitido.fdtrnsChequeEmitido);
  finally
    FreeAndnil(ObjContaBancariaMov);
  end;
end;

// Movimentar Plano de Contas
procedure LancarMovimentacaoPlanoContas(pContaDebito, pContaCredito: Integer; pAcao, pHitorico: String; pData: TDate);
var
  ObjMovConta : TMovimentoConta;
  vDescMoeda: string;
begin
  if not(DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_CONTA_DEBITO.AsInteger > 0) or not(DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_CONTA_CREDITO.AsInteger > 0) then
    exit;
  ObjMovConta := TMovimentoConta.Create;
  try
    // Alimentar Objeto para passar por parametro
    ObjMovConta.MovContaDebito   := pContaDebito;
    ObjMovConta.MovContaCredito  := pContaCredito;
    ObjMovConta.MovStatus        := 'P';
    ObjMovConta.MovDtEmissao     := pData;
    ObjMovConta.MovDtCompensado  := pData;
    ObjMovConta.MovDtAgendado    := pData;
    ObjMovConta.MovDtLancamento  := getNow;
    ObjMovConta.MovValor         := DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_VALOR_CHEQUE.AsCurrency;
    ObjMovConta.MovCompensado    := 'S';
    ObjMovConta.MovUsuario       := TGlobal.GetInstance.UsuId;
    ObjMovConta.MovHistorico     := 'MOVIMENTO REF ' + pHitorico + ': ' + DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_NUMERO_CHEQUE.AsString;
    if (DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_ORIGEM.AsString <> 'MANUAL') then
      ObjMovConta.MovHistorico   := ObjMovConta.MovHistorico + ' ' + DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_ORIGEM.AsString + ': ' + DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_ID_ORIGEM.AsString;
    ObjMovConta.MovObservacao    := EmptyStr;
    ObjMovConta.MovOrigem        := 'CHQ.EMIT';
    ObjMovConta.MovIdOrigem      := DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_ID.AsInteger;

    ObjMovConta.MovId := UClassMovimentoConta.RetornarIdMovimentoConta('CHQ.EMIT', DMChequeEmitido.fdqryTB_CHEQUE_EMITIDOCHE_ID.AsInteger, DMChequeEmitido.fdtrnsChequeEmitido);

    if (pAcao = 'I') or (pAcao = 'A') then
    begin
      if (ObjMovConta.MovId > 0) then
        UClassMovimentoConta.AtualizarMovimentacaoConta(ObjMovConta, DMChequeEmitido.fdtrnsChequeEmitido)
      else
        UClassMovimentoConta.IncluirMovimentacaoConta(ObjMovConta, DMChequeEmitido.fdtrnsChequeEmitido);
    end
    else
    if (pAcao = 'CP') then
      UClassMovimentoConta.IncluirMovimentacaoConta(ObjMovConta, DMChequeEmitido.fdtrnsChequeEmitido);
  finally
    FreeAndnil(ObjMovConta);
  end;
end;

// Recebimento Item
procedure AbrirQueryItem(pRecebimento: Integer);
begin
  DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDO_ITEM.ParamByName('chei_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDO_ITEM.ParamByName('chei_cheque_emitido').AsInteger := pRecebimento;
  DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDO_ITEM.Open();
end;
procedure FecharQueryItem();
begin
  DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDO_ITEM.Close;
  if (DMChequeEmitido.fdtrnsChequeEmitido.Active) then
    DMChequeEmitido.fdtrnsChequeEmitido.Commit;
end;

function IncluirChequeEmitido(pObjChequeEmitido: TChequeEmitido; pTransacao: TFDTransaction) : integer;
var
  Query: TFDQuery;
  vChequeId: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_CHEQUE_EMITIDO (CHE_EMPRESA,           ');
    Query.SQL.Add('                             CHE_ID,                   ');
    Query.SQL.Add('                             CHE_FORNECEDOR,           ');
    Query.SQL.Add('                             CHE_STATUS,               ');
    Query.SQL.Add('                             CHE_SITUACAO,             ');
    Query.SQL.Add('                             CHE_NUMERO_CHEQUE,        ');
    Query.SQL.Add('                             CHE_BANCO,                ');
    Query.SQL.Add('                             CHE_BANCO_AGENCIA,        ');
    Query.SQL.Add('                             CHE_CONTA_BANCARIA,       ');
    Query.SQL.Add('                             CHE_VALOR_CHEQUE,         ');
    Query.SQL.Add('                             CHE_DT_LANCAMENTO,        ');
    Query.SQL.Add('                             CHE_DT_EMISSAO,           ');
    Query.SQL.Add('                             CHE_DT_VENCIMENTO,        ');
    Query.SQL.Add('                             CHE_DT_COMPESACAO,        ');
    Query.SQL.Add('                             CHE_OBSERVACAO,           ');
    Query.SQL.Add('                             CHE_NOMINAL,              ');
    Query.SQL.Add('                             CHE_IMPRESSO,             ');
    Query.SQL.Add('                             CHE_ORIGEM,               ');
    Query.SQL.Add('                             CHE_ID_ORIGEM,            ');
//    Query.SQL.Add('                             CHE_BORDERO_PAGAMENTO,    ');
    Query.SQL.Add('                             CHE_USUARIO,              ');
    Query.SQL.Add('                             CHE_CMC7,                 ');
//    Query.SQL.Add('                             CHE_CAIXA,                ');
//    Query.SQL.Add('                             CHE_CONTA_DEBITO,         ');
//    Query.SQL.Add('                             CHE_CONTA_CREDITO,        ');
    Query.SQL.Add('                             CHE_SISTEMA)              ');
    Query.SQL.Add('                    values (:CHE_EMPRESA,              ');
    Query.SQL.Add('                            :CHE_ID,                   ');
    Query.SQL.Add('                            :CHE_FORNECEDOR,           ');
    Query.SQL.Add('                            :CHE_STATUS,               ');
    Query.SQL.Add('                            :CHE_SITUACAO,             ');
    Query.SQL.Add('                            :CHE_NUMERO_CHEQUE,        ');
    Query.SQL.Add('                            :CHE_BANCO,                ');
    Query.SQL.Add('                            :CHE_BANCO_AGENCIA,        ');
    Query.SQL.Add('                            :CHE_CONTA_BANCARIA,       ');
    Query.SQL.Add('                            :CHE_VALOR_CHEQUE,         ');
    Query.SQL.Add('                            :CHE_DT_LANCAMENTO,        ');
    Query.SQL.Add('                            :CHE_DT_EMISSAO,           ');
    Query.SQL.Add('                            :CHE_DT_VENCIMENTO,        ');
    Query.SQL.Add('                            :CHE_DT_COMPESACAO,        ');
    Query.SQL.Add('                            :CHE_OBSERVACAO,           ');
    Query.SQL.Add('                            :CHE_NOMINAL,              ');
    Query.SQL.Add('                            :CHE_IMPRESSO,             ');
    Query.SQL.Add('                            :CHE_ORIGEM,               ');
    Query.SQL.Add('                            :CHE_ID_ORIGEM,            ');
//    Query.SQL.Add('                            :CHE_BORDERO_PAGAMENTO,    ');
    Query.SQL.Add('                            :CHE_USUARIO,              ');
    Query.SQL.Add('                            :CHE_CMC7,                 ');
//    Query.SQL.Add('                            :CHE_CAIXA,                ');
//    Query.SQL.Add('                            :CHE_CONTA_DEBITO,         ');
//    Query.SQL.Add('                            :CHE_CONTA_CREDITO,        ');
    Query.SQL.Add('                            :CHE_SISTEMA)              ');
    // Prencher Parametros
    vChequeId := TGlobal.GetInstance.proximoID('TB_CHEQUE_EMITIDO');
    Query.ParamByName('CHE_EMPRESA').AsInteger           := TGlobal.GetInstance.EmpId;
    Query.ParamByName('CHE_ID').AsInteger                := vChequeId;
    Query.ParamByName('CHE_FORNECEDOR').AsInteger        := pObjChequeEmitido.CheFornecedor;
    Query.ParamByName('CHE_STATUS').AsString             := pObjChequeEmitido.CheStatus;
    Query.ParamByName('CHE_SITUACAO').AsString           := 'EM';
    Query.ParamByName('CHE_NUMERO_CHEQUE').AsString      := pObjChequeEmitido.CheNumeroCheque;
    Query.ParamByName('CHE_BANCO').AsString              := pObjChequeEmitido.CheBanco;
    Query.ParamByName('CHE_BANCO_AGENCIA').AsString      := pObjChequeEmitido.CheBancoAgencia;
    Query.ParamByName('CHE_CONTA_BANCARIA').AsString     := pObjChequeEmitido.CheContaBancaria;
    Query.ParamByName('CHE_VALOR_CHEQUE').AsFloat        := pObjChequeEmitido.CheValorCheque;
    Query.ParamByName('CHE_DT_LANCAMENTO').AsDate        := pObjChequeEmitido.CheDtLancamento;
    Query.ParamByName('CHE_DT_EMISSAO').AsDate           := pObjChequeEmitido.CheDtEmissao;
    Query.ParamByName('CHE_DT_VENCIMENTO').AsDate        := pObjChequeEmitido.CheDtVencimento;
    Query.ParamByName('CHE_DT_COMPESACAO').AsDateTime    := 1;
    Query.ParamByName('CHE_OBSERVACAO').AsString         := pObjChequeEmitido.CheHistorico;
    Query.ParamByName('CHE_NOMINAL').AsString            := EmptyStr;
    Query.ParamByName('CHE_IMPRESSO').AsString           := 'N';
    Query.ParamByName('CHE_ORIGEM').AsInteger            := pObjChequeEmitido.CheIdOrigem;
    Query.ParamByName('CHE_ID_ORIGEM').AsInteger         := pObjChequeEmitido.CheIdOrigem;
    //Query.ParamByName('CHE_BORDERO_PAGAMENTO').AsInteger := 0;
    Query.ParamByName('CHE_USUARIO').AsInteger           := 1;
    Query.ParamByName('CHE_CMC7').AsString               := EmptyStr;
//    Query.ParamByName('CHE_CAIXA').AsInteger             := pObjChequeEmitido.ChrIdOrigem;
//    Query.ParamByName('CHE_CONTA_DEBITO').AsInteger      := pObjChequeEmitido.ChrIdOrigem;
//    Query.ParamByName('CHE_CONTA_CREDITO').AsInteger     := pObjChequeEmitido.Ch;
    Query.ParamByName('CHE_SISTEMA').AsString            := 'N';

    Query.ExecSQL;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
   Result := vChequeId;
end;

procedure IncluirMovimentacaoChequeEmitido(pjChequeEmitidoItem: TChequeEmitidoItem; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('insert into TB_CHEQUE_EMITIDO_ITEM    (CHEI_EMPRESA,            ');
    Query.SQL.Add('                                       CHEI_CHEQUE_EMITIDO,    ');
    Query.SQL.Add('                                       CHEI_SEQUENCIAL,         ');
    Query.SQL.Add('                                       CHEI_ACAO,               ');
    Query.SQL.Add('                                       CHEI_DT_ACAO,            ');
    Query.SQL.Add('                                       CHEI_HISTORICO,          ');
    Query.SQL.Add('                                       CHEI_DT_LANCAMENTO,      ');
    Query.SQL.Add('                                       CHEI_ORIGEM_MOVIMENTO,   ');
    Query.SQL.Add('                                       CHEI_ORIGEM_NUMERO,      ');
    Query.SQL.Add('                                       CHEI_USUARIO)            ');
    Query.SQL.Add('                               values (:CHEI_EMPRESA,            ');
    Query.SQL.Add('                                       :CHEI_CHEQUE_EMITIDO,    ');
    Query.SQL.Add('                                       :CHEI_SEQUENCIAL,         ');
    Query.SQL.Add('                                       :CHEI_ACAO,               ');
    Query.SQL.Add('                                       :CHEI_DT_ACAO,            ');
    Query.SQL.Add('                                       :CHEI_HISTORICO,          ');
    Query.SQL.Add('                                       :CHEI_DT_LANCAMENTO,      ');
    Query.SQL.Add('                                       :CHEI_ORIGEM_MOVIMENTO,   ');
    Query.SQL.Add('                                       :CHEI_ORIGEM_NUMERO,      ');
    Query.SQL.Add('                                       :CHEI_USUARIO)            ');
    // Prencher Parametros
    Query.ParamByName('CHEI_EMPRESA').AsInteger         := TGlobal.GetInstance.EmpId;
    Query.ParamByName('CHEI_CHEQUE_EMITIDO').AsInteger := pjChequeEmitidoItem.CheiChequeEmitido;
    Query.ParamByName('CHEI_SEQUENCIAL').AsInteger      := UClassChequeEmitido.SequencialChequeEmitidoItem(pjChequeEmitidoItem.CheiChequeEmitido);
    Query.ParamByName('CHEI_ACAO').AsString             := pjChequeEmitidoItem.CheiAcao;
    Query.ParamByName('CHEI_DT_ACAO').AsDate            := pjChequeEmitidoItem.CheiDtProcessamento;
    Query.ParamByName('CHEI_HISTORICO').AsString        := pjChequeEmitidoItem.CheiHistorico;
    Query.ParamByName('CHEI_DT_LANCAMENTO').AsDateTime  := pjChequeEmitidoItem.CheiDtLancamento;
    Query.ParamByName('CHEI_ORIGEM_MOVIMENTO').AsString := pjChequeEmitidoItem.CheiOrigemMovimento;
    Query.ParamByName('CHEI_ORIGEM_NUMERO').AsInteger   := pjChequeEmitidoItem.CheiOrigemNumero;
    Query.ParamByName('CHEI_USUARIO').AsInteger         := pjChequeEmitidoItem.CheiUsuario;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function SequencialChequeEmitidoItem(pjChequeEmitido: integer): Integer;
var
  Query: TFDQuery;
  proximo_id: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMChequeEmitido.fdtrnsChequeEmitido;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_cheque_emitido_item.chei_sequencial), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_cheque_emitido_item                                                    ');
    Query.SQL.Add('where                                                                          ');
    Query.SQL.Add('  (tb_cheque_emitido_item.chei_empresa = :Chei_empresa) and                    ');
    Query.SQL.Add('  (tb_cheque_emitido_item.chei_cheque_emitido = :chei_cheque_emitido)          ');
    Query.ParamByName('chei_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('chei_cheque_emitido').AsInteger := pjChequeEmitido;
    Query.Open;
    proximo_id := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

procedure ExcluirChequeEmitidoItem(pjChequeEmitido: Integer; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_CHEQUE_EMITIDO_ITEM        ');
    Query.SQL.Add(' where (CHEI_EMPRESA = :CHEI_EMPRESA) and     ');
    Query.SQL.Add('      (CHEI_CHEQUE_EMITIDO = :CHEI_CHEQUE_EMITIDO)  ');

    Query.ParamByName('CHEI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('CHEI_CHEQUE_EMITIDO').AsInteger := pjChequeEmitido;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

// Relatório
procedure AbrirQueryRelChequeEmitido(pStatus, pFornecedor, pTipoData: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMChequeEmitido.fdqryRel_Cheque_Emitido.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMChequeEmitido.fdqryRel_Cheque_Emitido);
  DMChequeEmitido.fdqryRel_Cheque_Emitido.SQL.Clear;
  DMChequeEmitido.fdqryRel_Cheque_Emitido.SQL.Add(SqlPadrao);

  DMChequeEmitido.fdqryRel_Cheque_Emitido.SQL.Add(' where (tb_cheque_emitido.che_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pStatus <> EmptyStr) then
    DMChequeEmitido.fdqryRel_Cheque_Emitido.SQL.Add(' and (tb_cheque_emitido.che_status = ' + QuotedStr(pStatus) + ')')
  else
    DMChequeEmitido.fdqryRel_Cheque_Emitido.SQL.Add(' and (tb_cheque_emitido.che_status <> ''CN'') ');

  if (pFornecedor <> EmptyStr) then
    DMChequeEmitido.fdqryRel_Cheque_Emitido.SQL.Add(' and (tb_cheque_emitido.che_fornecedor = ' + pFornecedor + ')' );

  if (pTipoData = 'E') then
  begin
    DMChequeEmitido.fdqryRel_Cheque_Emitido.SQL.Add(' and (tb_cheque_emitido.che_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );
    DMChequeEmitido.fdqryRel_Cheque_Emitido.SQL.Add(' order by tb_cheque_emitido.che_dt_emissao');
  end
  else
  if (pTipoData = 'V') then
  begin
    DMChequeEmitido.fdqryRel_Cheque_Emitido.SQL.Add(' and (tb_cheque_emitido.che_dt_vencimento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );
    DMChequeEmitido.fdqryRel_Cheque_Emitido.SQL.Add(' order by tb_cheque_emitido.che_dt_vencimento');
  end
  else
  if (pTipoData = 'C') then
  begin
    DMChequeEmitido.fdqryRel_Cheque_Emitido.SQL.Add(' and (tb_cheque_emitido.che_dt_compesacao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );
    DMChequeEmitido.fdqryRel_Cheque_Emitido.SQL.Add(' order by tb_cheque_emitido.che_dt_compesacao');
  end;

  if (pTipoData = 'E') then
    DMChequeEmitido.fdqryRel_Cheque_Emitido.ParamByName('Tipo_Data').AsString := 'E'
  else
  if (pTipoData = 'V') then
    DMChequeEmitido.fdqryRel_Cheque_Emitido.ParamByName('Tipo_Data').AsString := 'V'
  else
  if (pTipoData = 'C') then
    DMChequeEmitido.fdqryRel_Cheque_Emitido.ParamByName('Tipo_Data').AsString := 'C';

  DMChequeEmitido.fdqryRel_Cheque_Emitido.Open();

//  raise Exception.Create(DMChequeEmitido.fdqryRel_Cheque_Emitido.SQL.Text);

end;

procedure FecharQueryRelChequeEmitido();
begin
  DMChequeEmitido.fdqryRel_Cheque_Emitido.Close;
  if (DMChequeEmitido.fdqryRel_Cheque_Emitido.Active) then
    DMChequeEmitido.fdtrnsChequeEmitido.Commit;
end;

end.
