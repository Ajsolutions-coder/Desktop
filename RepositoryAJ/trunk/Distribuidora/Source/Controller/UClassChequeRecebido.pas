unit UClassChequeRecebido;

interface
uses UClassGlobal, UDMChequeRecebido, DB, FireDAC.Comp.Client, UDMBase, SysUtils, Vcl.Dialogs, Vcl.Controls;

Type
  TChequeRecebido = Class
  Protected
   FChrEmpresa               : Integer;
   FChrId                    : Integer;
   FChrCliente               : Integer;
   FChrStatus                : String;
   FChrSituacao              : String;
   FChrNumeroCheque          : String;
   FChrBanco                 : String;
   FChrNumeroAgencia         : String;
   FChrNumeroConta           : String;
   FChrTitular               : String;
   FChrValorCheque           : Currency;
   FChrDtEmissao             : TDate;
   FChrDtVencimento          : TDate;
   FChrDtEmissaoIni          : TDate;
   FChrDtVenctoIni           : TDate;
   FChrDtEmissaoFinal        : TDate;
   FChrDtVenctoFinal         : TDate;
   FChrVencimentoOriginal    : TDate;
   FChrHistorico             : String;
   FChrUsuario               : Integer;
   FChrDtLancamento          : TDateTime;
   FChrTipoCheque            : String;
   FChrOrigem                : String;
   FChrIdOrigem              : Integer;
   FChrBorderoRecebimento    : Integer;
   FChrBorderoPagamento      : Integer;
   FChrCaixa                 : Integer;
   FChrSistema               : string;

  Published
    property ChrEmpresa               : Integer   read FChrEmpresa                write FChrEmpresa                ;
    property ChrId                    : Integer   read FChrId                     write FChrId                     ;
    property ChrCliente               : Integer   read FChrCliente                write FChrCliente                ;
    property ChrStatus                : String    read FChrStatus                 write FChrStatus                 ;
    property ChrSituacao              : String    read FChrSituacao               write FChrSituacao               ;
    property ChrNumeroCheque          : String    read FChrNumeroCheque           write FChrNumeroCheque           ;
    property ChrBanco                 : String    read FChrBanco                  write FChrBanco                  ;
    property ChrNumeroAgencia         : String    read FChrNumeroAgencia          write FChrNumeroAgencia          ;
    property ChrNumeroConta           : String    read FChrNumeroConta            write FChrNumeroConta            ;
    property ChrTitular               : String    read FChrTitular                write FChrTitular                ;
    property ChrValorCheque           : Currency  read FChrValorCheque            write FChrValorCheque            ;
    property ChrDtEmissao             : TDate     read FChrDtEmissao              write FChrDtEmissao              ;
    property ChrDtVencimento          : TDate     read FChrDtVencimento           write FChrDtVencimento           ;
    property ChrDtEmissaoIni          : TDate     read FChrDtEmissaoIni           write FChrDtEmissaoIni           ;
    property ChrDtVenctoIni           : TDate     read FChrDtVenctoIni            write FChrDtVenctoIni            ;
    property ChrDtEmissaoFinal        : TDate     read FChrDtEmissaoFinal         write FChrDtEmissaoFinal         ;
    property ChrDtVenctoFinal         : TDate     read FChrDtVenctoFinal          write FChrDtVenctoFinal          ;
    property ChrVencimentoOriginal    : TDate     read FChrVencimentoOriginal     write FChrVencimentoOriginal     ;
    property ChrHistorico             : String    read FChrHistorico              write FChrHistorico              ;
    property ChrUsuario               : Integer   read FChrUsuario                write FChrUsuario                ;
    property ChrDtLancamento          : TDateTime read FChrDtLancamento           write FChrDtLancamento           ;
    property ChrTipoCheque            : String    read FChrTipoCheque             write FChrTipoCheque             ;
    property ChrOrigem                : String    read FChrOrigem                 write FChrOrigem                 ;
    property ChrIdOrigem              : Integer   read FChrIdOrigem               write FChrIdOrigem               ;
    property ChrBorderoRecebimento    : Integer   read FChrBorderoRecebimento     write FChrBorderoRecebimento     ;
    property ChrBorderoPagamento      : Integer   read FChrBorderoPagamento       write FChrBorderoPagamento       ;
    property ChrCaixa                 : Integer   read FChrCaixa                  write FChrCaixa                  ;
    property ChrSistema               : string    read FChrSistema                write FChrSistema                ;
  End;

  TChequeRecebidoItem = Class
  Protected
    FChriEmpresa         :  Integer;
    FChriChequeRecebido  :  Integer;
    FChriSequencial      :  Integer;
    FChriAcao            :  String;
    FChriDtAcao          :  TDate;
    FChriHistorico       :  String;
    FChriDtLancamento    :  TDateTime;
    FChriOrigemMovimento :  String;
    FChriOrigemNumero    :  Integer;
    FChriUsuario         :  Integer;

  Published
    property ChriEmpresa         : Integer    read FChriEmpresa          write FChriEmpresa         ;
    property ChriChequeRecebido  : Integer    read FChriChequeRecebido   write FChriChequeRecebido  ;
    property ChriSequencial      : Integer    read FChriSequencial       write FChriSequencial      ;
    property ChriAcao            : String     read FChriAcao             write FChriAcao            ;
    property ChriDtAcao          : TDate      read FChriDtAcao           write FChriDtAcao ;
    property ChriHistorico       : String     read FChriHistorico        write FChriHistorico       ;
    property ChriDtLancamento    : TDateTime  read FChriDtLancamento     write FChriDtLancamento    ;
    property ChriOrigemMovimento : String     read FChriOrigemMovimento  write FChriOrigemMovimento ;
    property ChriOrigemNumero    : Integer    read FChriOrigemNumero     write FChriOrigemNumero    ;
    property ChriUsuario         : Integer    read FChriUsuario          write FChriUsuario         ;
  End;

  TChequeEmitente = Class
  Protected
    FEmtCNPJCPF          :  String;
    FEmtRSocialNome      :  String;
    FEmtBancoCodigo      :  String;
    FEmtAgencia          :  String;
    FEmtConta            :  String;

  Published
    property EmtCNPJCPF     : String    read FEmtCNPJCPF     write FEmtCNPJCPF     ;
    property EmtRSocialNome : String    read FEmtRSocialNome write FEmtRSocialNome ;
    property EmtBancoCodigo : String    read FEmtBancoCodigo write FEmtBancoCodigo ;
    property EmtAgencia     : String    read FEmtAgencia     write FEmtAgencia     ;
    property EmtConta       : String    read FEmtConta       write FEmtConta       ;

  End;

  procedure AbrirQueryLista;
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pObjChequeRecebido: TChequeRecebido);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  procedure AbrirQuerysLookups();
  procedure FecharQuerysLookups();
  procedure AlterarStatusSituacaoCheque(pChequeRecebido: Integer; pStatus, pSituacao: string; pTransacao: TFDTransaction);
  procedure LancarDevolucao(pUltDevolucao, pAlinea: String; pDataDevolucao: TDate);
  procedure LancarInadiplencia(pAlinea: String; pDataDevolucao: TDate; pGerarRecebimento: Boolean);
  procedure BaixarChequeRecebido(pObjChequeRecebidoItem: TChequeRecebidoItem; pTransacao: TFDTransaction);
  procedure CancelarBaixaChequeRecebido(pObjChequeRecebidoItem: TChequeRecebidoItem; pTransacao: TFDTransaction);
  procedure LancarMovimentacaoContaBancaria(pDataMov: TDate);
  function VerificarDevolucao(pChequeRecebido: Integer): string;
  procedure ExcluirChequesGerados(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction);

  //Feito para importação de dados Tecmar
  function IncluirChequeRecebido(pObjChequeRecebido: TChequeRecebido; pTransacao: TFDTransaction) : integer;

  // movimentação de Caixa
  procedure LancarMovimentacaoCaixa();
  procedure CancelarMovimentacaoCaixa();

  // Movimentar Plano de Contas
  procedure LancarMovimentacaoPlanoContas(pContaDebito, pContaCredito: Integer; pAcao, pHistorico: String; pData: TDate);
  procedure CancelarMovimentacaoPlanoContas(pContaDebito, pContaCredito: Integer);

  // Cheque Item
  procedure AbrirQueryItem(pRecebimento: Integer);
  procedure FecharQueryItem();
  procedure IncluirMovimentacaoChequeRecebidoItem(pChequeRecebidoItem: TChequeRecebidoItem; pTransacao: TFDTransaction);
  function SequencialChequeRecItem(pChequeRecebido: integer): Integer;
  procedure ExcluirChequeRecebidoItem(pChequeRecebido: Integer; pTransacao: TFDTransaction);

  // Emitente
  function RetornarDadosEmitente (pCodBanco, pAgencia, pConta : String): TChequeEmitente;
  procedure GravarEmitente(pObjChequeEmitente: TChequeEmitente);

  // Selecionar Cheques
  procedure AbrirQuerySelecionarCheque(pTransacao: TFDTransaction);
  procedure FecharQuerySelecionarCheque();
  procedure FiltrarQuerySelecionarCheques(pTransacao: TFDTransaction; pBorderoPagamento, pBorderoDeposito, pCliente: Integer; pDataVenctoInicial, pDataVenctoFinal: TDate; pNumeroCheque: string);
  procedure MarcarChequesRecebidos(str: string);
  function verificarVencimentoChequesSelecionados(): Boolean;

  // Relatório
  procedure AbrirQueryRelChequeRecebido(pStatus, pSituacao, pCliente, pTipoData: string; pDataInicial, pDataFinal: TDate; pPrazoInicial, pPrazoFinal: Integer);
  procedure FecharQueryRelChequeRecebido();

  //Pesquisa por cmc7
  procedure AbrirQueryPesquisaCMC7(pCMC7: string);
  procedure FecharQueryPesquisaCMC7();
  function VerificarExisteChequeBorderoDigitado(pCheque: Integer): Integer;


  function VerificarExistenciaCheque(pIdCheque: Integer; pBanco, pAgencia, pConta, pNumero: string): Integer;

implementation

uses UClassBanco, UClassRecebimento, UClassContaBancaria,
  UClassAuditoria, UClassCaixa, UClassMovimentoCaixa, UClassMovimentoConta;

procedure AbrirQueryLista;
begin
  DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDO.Close();
  DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('chr_dt_emissao').AsDate := getDate;
  DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDO.Open();
end;

procedure FecharQueryLista;
begin
  DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDO.Close;
  if (DMChequeRecebido.fdtrnsChequeRecebido.Active) then
    DMChequeRecebido.fdtrnsChequeRecebido.Commit;
end;

procedure FiltrarQuery(pObjChequeRecebido: TChequeRecebido);
var
  SqlPadrao: String;
begin
  DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDO);
  DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDO.SQL.Clear;
  DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDO.SQL.Add(SqlPadrao);
  DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDO.SQL.Add(' where ( tb_cheque_recebido.chr_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pObjChequeRecebido.ChrNumeroCheque <> EmptyStr) then
    DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDO.SQL.Add(' and ( tb_cheque_recebido.chr_numero_cheque = ''' + pObjChequeRecebido.ChrNumeroCheque + ''')' );

  if (pObjChequeRecebido.ChrCliente > 0) then
    DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDO.SQL.Add(' and ( tb_cheque_recebido.chr_cliente = ' + IntToStr(pObjChequeRecebido.ChrCliente) + ')' );

   if (pObjChequeRecebido.ChrBanco <> EmptyStr) then
    DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDO.SQL.Add(' and ( tb_cheque_recebido.chr_banco = ''' + pObjChequeRecebido.ChrBanco + ''')' );

  if (pObjChequeRecebido.ChrStatus <> 'TODOS') then
    DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDO.SQL.Add(' and ( tb_cheque_recebido.chr_status = ''' + pObjChequeRecebido.ChrStatus + ''')' );

  if (pObjChequeRecebido.ChrSituacao <> 'TODOS') then
    DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDO.SQL.Add(' and ( tb_cheque_recebido.chr_situacao = ''' + pObjChequeRecebido.ChrSituacao + ''')' );

  if (pObjChequeRecebido.ChrTipoCheque <> 'TODOS') then
    DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDO.SQL.Add(' and ( tb_cheque_recebido.chr_tipo_cheque = ''' + pObjChequeRecebido.ChrTipoCheque + ''')' );

  if (pObjChequeRecebido.ChrOrigem <> 'TODOS') then
    DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDO.SQL.Add(' and ( tb_cheque_recebido.chr_origem = ''' + pObjChequeRecebido.ChrOrigem + ''')' );

  if (pObjChequeRecebido.ChrIdOrigem  > 0) then
    DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDO.SQL.Add(' and ( tb_cheque_recebido.chr_id_origem = ' + IntToStr(pObjChequeRecebido.ChrIdOrigem) + ')' );

  if (pObjChequeRecebido.ChrDtEmissaoFinal  > 0) then
    DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDO.SQL.Add(' and ( tb_cheque_recebido.chr_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pObjChequeRecebido.ChrDtEmissaoIni) + ' and ' + TGlobal.GetInstance.DataSQL(pObjChequeRecebido.ChrDtEmissaoFinal) + ')' );

  if (pObjChequeRecebido.ChrDtVenctoFinal  > 0) then
    DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDO.SQL.Add(' and ( tb_cheque_recebido.chr_dt_vencimento between ' + TGlobal.GetInstance.DataSQL(pObjChequeRecebido.ChrDtVenctoIni) + ' and ' + TGlobal.GetInstance.DataSQL(pObjChequeRecebido.ChrDtVenctoFinal) + ')' );

  if (pObjChequeRecebido.ChrCaixa > 0) then
    DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDO.SQL.Add(' and ( tb_cheque_recebido.chr_caixa = ' + IntToStr(pObjChequeRecebido.ChrCaixa) + ')' );

  DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDO.SQL.Add(' order by tb_cheque_recebido.chr_id desc');
  DMChequeRecebido.fdqryLISTA_CHEQUE_RECEBIDO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir Querys Lookup
  UClassChequeRecebido.AbrirQuerysLookups;
  // Abrir Query para manutenção do Recebimento
  DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO.Close;
  DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO.ParamByName('chr_id').AsInteger := pAbertura.pInteger01;
  DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO.Open;
  // Abrir Query Movimentação Recebimentos
  UClassChequeRecebido.AbrirQueryItem(pAbertura.pInteger01);
end;

procedure AbrirQuerysLookups();
begin
// Abrir Query para Lookup com Cliente
  UClassBanco.AbrirQueryLista;
  // Abrir Query para Lookup com Cliente
  //UClassCliente.AbrirQueryPesquisa;
end;

procedure FecharQuerysLookups();
begin
  // Fechar Query Lookup Banco
  UClassBanco.FecharQueryLista;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  objChequeRecebidoItem: TChequeRecebidoItem;
  vChequeID, vChequeNumero: string; // Variavel para armazenar ID e Nome para Auditoria
   objRecebimento: TRecebimento;
begin
  if (Botao = 'CON') then
  begin
    vChequeID   := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID.AsString;
    vChequeNumero := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') or (Acao = 'D') then
    begin
      if (Acao = 'I') and (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CAIXA.AsInteger > 0) then
        UClassChequeRecebido.LancarMovimentacaoCaixa();

      if (Acao = 'I') or (Acao = 'A') and (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CONTA_DEBITO.AsInteger > 0) and (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CONTA_CREDITO.AsInteger > 0) then
      begin
        // Lançar Movimentação do Plano Contas
        UClassChequeRecebido.LancarMovimentacaoPlanoContas(DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CONTA_DEBITO.AsInteger,
                                                           DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CONTA_CREDITO.AsInteger,
                                                           Acao,
                                                           'CHQ.REC',
                                                           DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_DT_EMISSAO.AsDateTime);
      end;

      // Gravar Cheque Recebido
      if (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO.State in [dsEdit, dsInsert]) then
        DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO.Post;

      if (DMChequeRecebido.fdtrnsChequeRecebido.Active) then
        DMChequeRecebido.fdtrnsChequeRecebido.CommitRetaining;

      if (Acao = 'I') then
      begin
        // Alimentar Objeto RecebimentoItem para inclusão do registro de Movimentação
        objChequeRecebidoItem := TChequeRecebidoItem.Create;
        try
          objChequeRecebidoItem.ChriChequeRecebido     := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID.AsInteger;
          objChequeRecebidoItem.ChriAcao               := 'IN';
          objChequeRecebidoItem.ChriDtAcao             := getDate;
          objChequeRecebidoItem.ChriHistorico          := TGlobal.GetInstance.iif(DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ORIGEM.AsString = 'MANUAL',
                                                                                  'INCLUSAO MANUAL DO CHEQUE RECEBIDO',
                                                                                  'INCLUSAO PELO ' + DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ORIGEM.AsString +
                                                                                  ' DE CÓDIGO ' + DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID_ORIGEM.AsString);
          objChequeRecebidoItem.ChriDtLancamento    := getNow();
          objChequeRecebidoItem.ChriOrigemMovimento := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ORIGEM.AsString;
          objChequeRecebidoItem.ChriOrigemNumero    := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID_ORIGEM.AsInteger;
          objChequeRecebidoItem.ChriUsuario         := TGlobal.GetInstance.UsuId;
          // Incluir Movimentação para o Recebimento
          UClassChequeRecebido.IncluirMovimentacaoChequeRecebidoItem(objChequeRecebidoItem, DMChequeRecebido.fdtrnsChequeRecebido);
        finally
          FreeAndNil(objChequeRecebidoItem);
        end;
      end;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir Movimentações Recebimento
      UClassChequeRecebido.ExcluirChequeRecebidoItem(DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID.AsInteger, DMChequeRecebido.fdtrnsChequeRecebido);
      // Excluir Movimentação Caixa
      UClassMovimentoCaixa.ExcluirMovimentacaoCaixa('CHQ.REC', DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID.AsInteger, DMChequeRecebido.fdtrnsChequeRecebido);

      // Excluir Movimentação Plano Contas
      UClassMovimentoConta.ExcluirMovimentacaoConta('CHQ.REC', DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID.AsInteger, DMChequeRecebido.fdtrnsChequeRecebido);

      // Excluir Recebimento
      DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO.Delete;
    end
    else
    if (Acao = 'C') then
    begin
       // Alimentar Objeto RecebimentoItem para inclusão do registro de Movimentação
      objChequeRecebidoItem := TChequeRecebidoItem.Create;
      try
        objChequeRecebidoItem.ChriChequeRecebido     := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID.AsInteger;
        objChequeRecebidoItem.ChriAcao               := 'CN';
        objChequeRecebidoItem.ChriDtAcao             := getDate;
        objChequeRecebidoItem.ChriHistorico          := 'CANCELAMENTO MANUAL DO CHEQUE RECEBIDO';
        objChequeRecebidoItem.ChriDtLancamento       := getNow();
        objChequeRecebidoItem.ChriOrigemMovimento    := 'MANUAL';
        objChequeRecebidoItem.ChriOrigemNumero       := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID.AsInteger;
        objChequeRecebidoItem.ChriUsuario            := TGlobal.GetInstance.UsuId;
        // Incluir Movimentação para o Recebimento
        UClassChequeREcebido.IncluirMovimentacaoChequeRecebidoItem(objChequeRecebidoItem, DMChequeRecebido.fdtrnsChequeRecebido);
      finally
        FreeAndNil(objChequeRecebidoItem);
      end;
      // Coloca Query em Edição e muda Status para CANCELADO
      DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO.Edit;
      DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_STATUS.AsString := 'CN';
      DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_SITUACAO.AsString := 'CC';

      // Incluir Recebimento
      if (MessageDlg('Deseja gerar recebimento no valor do Cheque CANCELADO?', mtConfirmation, mbYesNo, 0) = mrYes) then
      begin
        objRecebimento := TRecebimento.Create;
        try
          objRecebimento.RecTipo         := 'DP';
          objRecebimento.RecStatus       := 'AB';
          objRecebimento.RecCliente      := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CLIENTE.AsInteger;
          objRecebimento.RecDtEmissao    := getDate;
          objRecebimento.RecDtVencimento := getDate; // Verificar Vencimento
          objRecebimento.RecDtLancamento := getNow();
          objRecebimento.RecDocumento    := 'CH-' + DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE.AsString;
          objRecebimento.RecValor        :=  DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE.AsFloat;
          objRecebimento.RecAberto       := 'S';
          objRecebimento.RecUsuario      :=  TGlobal.GetInstance.UsuId;
          objRecebimento.RecOrigem       := 'CHQ.REC';
          objRecebimento.RecIdOrigem     := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID.AsInteger;
          objRecebimento.RecObservacao   := 'INCLUSÃO DO RECEBIMENTO PELO CHEQUE CANCELADO DE NUMERO: '+ DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE.AsString;
          UClassRecebimento.IncluirRecebimento(objRecebimento, DMChequeRecebido.fdtrnsChequeRecebido);
        finally
          FreeAndNil(objRecebimento);
        end;
        // Incluir movimentação Debitando em contas a receber e Créditando em Cheques a receber
        if (TGlobal.GetInstance.EmpcContaChequeRec  > 0) and (TGlobal.GetInstance.EmpcRecPlanoContas > 0) then
          UClassChequeRecebido.CancelarMovimentacaoPlanoContas(TGlobal.GetInstance.EmpcRecPlanoContas, TGlobal.GetInstance.EmpcContaChequeRec);
      end
      else
      begin
        // Incluir movimentação Debitando na conta que Créditou ao incluir o cheque e Créditando em Cheques a receber
        if (TGlobal.GetInstance.EmpcContaChequeRec  > 0) and (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CONTA_CREDITO.AsInteger > 0) then
          UClassChequeRecebido.CancelarMovimentacaoPlanoContas(DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CONTA_CREDITO.AsInteger, TGlobal.GetInstance.EmpcContaChequeRec)
        else
        // Se não tiver a Conta que Creditou ao lançar o cheque Gravar em descontos concedidos
        if (TGlobal.GetInstance.EmpcContaChequeRec  > 0) and (TGlobal.GetInstance.EmpcContaDescConcedido > 0) then
          UClassChequeRecebido.CancelarMovimentacaoPlanoContas(TGlobal.GetInstance.EmpcContaDescConcedido, TGlobal.GetInstance.EmpcContaChequeRec);
      end;
      // Cancelar Movimentação Caixa (SUBSTITUIDO)
      //UClassMovimentoCaixa.CancelarMovimentacaoCaixa('CHQ.REC', DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID.AsInteger, DMChequeRecebido.fdtrnsChequeRecebido);

      // Incluir movimentação de debito referente ao Cancelamento do cheque no caixa em que ele se encontra
      UClassChequeRecebido.CancelarMovimentacaoCaixa();

      if (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO.State in [dsEdit, dsInsert]) then
        DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO.Post;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if Acao = 'D' then Acao := 'A';
      QryNovo := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO;
      UClassAuditoria.AuditarQuery('TB_CHEQUE_RECEBIDO', 'CHEQUES RECEBIDOS', vChequeID, vChequeNumero, Acao, getNow, QryAnterior, QryNovo, DMChequeRecebido.fdtrnsChequeRecebido, TGlobal.GetInstance.UsuId);
    end;
    // Comitar e fechar Transação
    if (DMChequeRecebido.fdtrnsChequeRecebido.Active) then
      DMChequeRecebido.fdtrnsChequeRecebido.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO.State in [dsEdit]) then
      DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO.Cancel;
    if (DMChequeRecebido.fdtrnsChequeRecebido.Active) then
      DMChequeRecebido.fdtrnsChequeRecebido.Rollback;
  end;
  // Fechar Query Manutenção Recebimento
  DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO.Close;
  // Fechar Query Movimentação Cheque Recebido
  UClassChequeRecebido.FecharQueryItem;
  // Fechar Querys Lookup
  UClassChequeRecebido.FecharQuerysLookups;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
var
  vobjCaixa: TCaixa;
begin
  DMChequeRecebido.fdtrnsChequeRecebido.StartTransaction;
  DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_CHEQUE_RECEBIDO');

    // 4 - Preecher os campos chave
    if (pAbertura.pInteger02 > 0) then        DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CLIENTE.AsInteger   := pAbertura.pInteger02; // Cliente se não for Zero
    if (pAbertura.pString01 <> EmptyStr) then DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ORIGEM.AsString     := pAbertura.pString01;  // Origem se não for Vazio
    if (pAbertura.pInteger03 > 0) then        DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID_ORIGEM.AsInteger := pAbertura.pInteger03; // Id Origem se não for Zero
    if (pAbertura.pInteger05 > 0) then        DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CONTA_CREDITO.AsInteger := pAbertura.pInteger05; // Conta para Creditar no Plano de Contas
    if (pAbertura.pInteger06 > 0) then        DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_PLANO_CONTAS.AsInteger := pAbertura.pInteger06; // Plano Contas Receite/Despesa

    if (TGlobal.GetInstance.EmpcContaChequeRec > 0) then DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CONTA_DEBITO.AsInteger := TGlobal.GetInstance.EmpcContaChequeRec; // Conta padrão para Debitar Cheque no Plano de Contas

    DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_STATUS.AsString          := 'AB';
    DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_SITUACAO.AsString        := 'CR';
    DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_DT_LANCAMENTO.AsDateTime := getNow;
    DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_DT_EMISSAO.AsDateTime    := getDate;
    DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_DT_VENCIMENTO.AsDateTime := getDate;
    DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE.AsFloat     := 0;
    DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_USUARIO.AsInteger        := TGlobal.GetInstance.UsuId;

    // Buscar Caxa Padrão
    if (TGlobal.GetInstance.EmpcCaixaPadrao > 0) then
      DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CAIXA.AsInteger := TGlobal.GetInstance.EmpcCaixaPadrao;

    if (pAbertura.pInteger04 > 0) then
      DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CAIXA.AsInteger := pAbertura.pInteger04 // Caixa se não for Zero
    else
    if (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ORIGEM.AsString = 'MANUAL') then
    begin
      // Buscar Caixa vinculado a Usuario
      vobjCaixa := UClassCaixa.RetornaDadosCaixa(0, DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_USUARIO.AsInteger);
      try
        if (vobjCaixa.PCaxId > 0) then
          DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CAIXA.AsInteger := vobjCaixa.PCaxId;
      finally
        FreeAndNil(vobjCaixa);
      end;
    end;


  end;
  if (Acao = 'A') or (Acao = 'D') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMChequeRecebido.fdtrnsChequeRecebido;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO.SQL.Text;
    QryAnterior.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('chr_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C')  then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure LancarDevolucao(pUltDevolucao, pAlinea: String; pDataDevolucao: TDate);
var
  objChequeRecebidoItem: TChequeRecebidoItem;
  vSituacaoAnt: string;
begin
  // guarda situação antes de atualizar para testar se lança movimentação na conta bancária
  vSituacaoAnt := DmChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_SITUACAO.AsString;
  // Ajustar a Situação atual do cheque

  if (pUltDevolucao = 'C1') then
  begin
    DmChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_SITUACAO.AsString := 'C2';
  end
  else
  begin
    DmChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_SITUACAO.AsString := 'C1';
  end;
  // Mudar o status do cheque para "ABERTO"
  DmChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_STATUS.AsString := 'AB';

  // Lançar histórico de movimentação de cheque
  objChequeRecebidoItem := TChequeRecebidoItem.Create;
  try
    objChequeRecebidoItem.ChriChequeRecebido := DmChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID.AsInteger;
    objChequeRecebidoItem.ChriAcao := DmChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_SITUACAO.AsString;
    objChequeRecebidoItem.ChriDtAcao := pDataDevolucao;
    objChequeRecebidoItem.ChriHistorico := 'ALINEA: ' + pAlinea;
    objChequeRecebidoItem.ChriDtLancamento := getNow();
    objChequeRecebidoItem.ChriOrigemMovimento := 'MANUAL';
    objChequeRecebidoItem.ChriOrigemNumero := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID.AsInteger;
    objChequeRecebidoItem.ChriUsuario := TGlobal.GetInstance.UsuId;

    UClassChequeRecebido.IncluirMovimentacaoChequeRecebidoItem(objChequeRecebidoItem, DMChequeRecebido.fdtrnsChequeRecebido);

    // se Cheque tinha sido Depositado antes da Devolução lança movimentação na conta bancaria
    if (vSituacaoAnt = 'CD') then
    begin
      UClassChequeRecebido.LancarMovimentacaoContaBancaria(pDataDevolucao);
    end;

    if (vSituacaoAnt = 'CD') or (vSituacaoAnt = 'CP') then
      UClassChequeRecebido.LancarMovimentacaoCaixa();

  finally
    FreeAndNil(objChequeRecebidoItem);
  end;
end;

procedure LancarInadiplencia(pAlinea: String; pDataDevolucao: TDate; pGerarRecebimento: Boolean);
var
  objChequeRecebidoItem: TChequeRecebidoItem;
  objRecebimento: TRecebimento;
  vSituacaoAnt: string;
begin
  // guarda situação antes de atualizar para testar se lança movimentação na conta bancária
  vSituacaoAnt := DmChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_SITUACAO.AsString;
  // Ajusar a Situação atual do cheque
  DmChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_SITUACAO.AsString := 'CI';

  // Mudar Status do cheque para "BAIXADO"
  DmChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_STATUS.AsString := 'BX';

  // Lançar histórico de movimentação de cheque
  objChequeRecebidoItem := TChequeRecebidoItem.Create;
  try
    objChequeRecebidoItem.ChriChequeRecebido := DmChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID.AsInteger;
    objChequeRecebidoItem.ChriAcao := DmChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_SITUACAO.AsString;
    objChequeRecebidoItem.ChriDtAcao := pDataDevolucao;
    objChequeRecebidoItem.ChriHistorico := 'ALINEA: ' + pAlinea;
    objChequeRecebidoItem.ChriDtLancamento := getNow();
    objChequeRecebidoItem.ChriOrigemMovimento := 'MANUAL';
    objChequeRecebidoItem.ChriOrigemNumero := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID.AsInteger;
    objChequeRecebidoItem.ChriUsuario := TGlobal.GetInstance.UsuId;

    UClassChequeRecebido.IncluirMovimentacaoChequeRecebidoItem(objChequeRecebidoItem, DMChequeRecebido.fdtrnsChequeRecebido);

    // se Cheque tinha sido Depositado antes da Devolução lança movimentação na conta bancaria
//    if (vSituacaoAnt = 'CD') or (vSituacaoAnt = 'CP') then
//      UClassChequeRecebido.LancarMovimentacaoCaixa();

    // Gerar Recebimento
    // Incluir Recebimento
    objRecebimento := TRecebimento.Create;
    try
      objRecebimento.RecTipo         := 'DP';
      objRecebimento.RecStatus       := 'AB';
      objRecebimento.RecCliente      := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CLIENTE.AsInteger;
      objRecebimento.RecDtEmissao    := pDataDevolucao;
      objRecebimento.RecDtVencimento := getDate; // Verificar Vencimento
      objRecebimento.RecDtLancamento := getNow();
      objRecebimento.RecDocumento    := 'CI-' + DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE.AsString;
      objRecebimento.RecValor        :=  DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE.AsFloat;
      objRecebimento.RecAberto       := 'S';
      objRecebimento.RecUsuario      :=  TGlobal.GetInstance.UsuId;
      objRecebimento.RecOrigem       := 'CHQ.REC';
      objRecebimento.RecIdOrigem     := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID.AsInteger;
      objRecebimento.RecObservacao   := 'INCLUSÃO DO RECEBIMENTO PELO CHEQUE INADIPLENTE DE NUMERO: '+ DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE.AsString;
      objRecebimento.RecContaDebito  := TGlobal.GetInstance.EmpcRecPlanoContas;
      objRecebimento.RecContaCredito := TGlobal.GetInstance.EmpcContaChequeRec;
      UClassRecebimento.IncluirRecebimento(objRecebimento, DMChequeRecebido.fdtrnsChequeRecebido);
    finally
      FreeAndNil(objRecebimento);
    end;
  finally
    FreeAndNil(objChequeRecebidoItem);
  end;

  // se Cheque tinha sido Depositado antes da Devolução lança movimentação na conta bancaria
  if (vSituacaoAnt = 'CD') then
  begin
    UClassChequeRecebido.LancarMovimentacaoContaBancaria(pDataDevolucao);
  end;
end;

procedure AlterarStatusSituacaoCheque(pChequeRecebido: Integer; pStatus, pSituacao: string; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update tb_cheque_recebido ');
    Query.SQL.Add('set tb_cheque_recebido.chr_status = ''' + pStatus + ''', ');
    Query.SQL.Add('    tb_cheque_recebido.chr_situacao = ''' + pSituacao + ''' ');
    Query.SQL.Add('where (tb_cheque_recebido.chr_empresa = :chr_empresa) and ');
    Query.SQL.Add('      (tb_cheque_recebido.chr_id = :chr_id) ');
    Query.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('chr_id').AsInteger := pChequeRecebido;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure BaixarChequeRecebido(pObjChequeRecebidoItem: TChequeRecebidoItem; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  // Inserir Cheque Ítem
  UClassChequeRecebido.IncluirMovimentacaoChequeRecebidoItem(pObjChequeRecebidoItem, pTransacao);
  // Alterar Status Situacao Cheque
  UClassChequeRecebido.AlterarStatusSituacaoCheque(pObjChequeRecebidoItem.FChriChequeRecebido,'BX', pObjChequeRecebidoItem.ChriAcao, pTransacao);
  // Gravar se foi Baixado pelo Bordero de Depodito ou Pagamento
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update tb_cheque_recebido set                    ');
    if (pObjChequeRecebidoItem.ChriAcao = 'CD') then
      Query.SQL.Add('    tb_cheque_recebido.chr_bordero_deposito = ' + IntToStr(pObjChequeRecebidoItem.ChriOrigemNumero))
    else
    if (pObjChequeRecebidoItem.ChriAcao = 'CP') then
      Query.SQL.Add('    tb_cheque_recebido.chr_bordero_pagamento = ' + IntToStr(pObjChequeRecebidoItem.ChriOrigemNumero));
    Query.SQL.Add('where                                                  ');
    Query.SQL.Add('  (tb_cheque_recebido.chr_empresa = :chr_empresa)    ');
    Query.SQL.Add('  and (tb_cheque_recebido.chr_id = :chr_id)          ');
    Query.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('chr_id').AsInteger := pObjChequeRecebidoItem.ChriChequeRecebido;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CancelarBaixaChequeRecebido(pObjChequeRecebidoItem: TChequeRecebidoItem; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  // Inserir Cheque Ítem
  UClassChequeRecebido.IncluirMovimentacaoChequeRecebidoItem(pObjChequeRecebidoItem, pTransacao);
  // Alterar Status Situacao Cheque
  UClassChequeRecebido.AlterarStatusSituacaoCheque(pObjChequeRecebidoItem.FChriChequeRecebido,'AB', 'CR', pTransacao);
  // Gravar se foi Baixado pelo Bordero de Depodito ou Pagamento
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update tb_cheque_recebido set                        ');
    Query.SQL.Add('    tb_cheque_recebido.chr_bordero_deposito = null, ');
    Query.SQL.Add('    tb_cheque_recebido.chr_bordero_pagamento = null ');
    Query.SQL.Add('where                                                ');
    Query.SQL.Add('  (tb_cheque_recebido.chr_empresa = :chr_empresa)    ');
    Query.SQL.Add('  and (tb_cheque_recebido.chr_id = :chr_id)          ');
    Query.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('chr_id').AsInteger := pObjChequeRecebidoItem.ChriChequeRecebido;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure LancarMovimentacaoContaBancaria(pDataMov: TDate);
var
  ObjContaBancariaMov : TContaBancariaMov;
  ObjContaBancaria: TContaBancaria;
  Query: TFDQuery;
  vBanco, vAgencia, vConta: string;
  vPlanoContas: Integer;
begin
  // Localizar Conta bancaria em que Cheque foi Depositado
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMChequeRecebido.fdtrnsChequeRecebido;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select first 1                                                            ');
    Query.SQL.Add('    tb_conta_bancaria_mov.cbcm_banco,                                      ');
    Query.SQL.Add('    tb_conta_bancaria_mov.cbcm_banco_agencia,                              ');
    Query.SQL.Add('    tb_conta_bancaria_mov.cbcm_numero_conta,                               ');
    Query.SQL.Add('    tb_conta_bancaria_mov.cbcm_dt_lancamento                               ');
    Query.SQL.Add(' from tb_conta_bancaria_mov                                                ');
    Query.SQL.Add(' where                                                                     ');
    Query.SQL.Add('      (tb_conta_bancaria_mov.cbcm_empresa = :cbcm_empresa)                 ');
    Query.SQL.Add('  and (tb_conta_bancaria_mov.cbcm_debito_credito = :cbcm_debito_credito)   ');
    Query.SQL.Add('  and (tb_conta_bancaria_mov.cbcm_oRIGEM = :cbcm_origem)                   ');
    Query.SQL.Add('  and (tb_conta_bancaria_mov.cbcm_id_origem = :cbcm_id_origem)             ');
    Query.SQL.Add(' order by tb_conta_bancaria_mov.cbcm_dt_lancamento desc                    ');

    Query.ParamByName('cbcm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cbcm_debito_credito').AsString := 'C';
    Query.ParamByName('cbcm_origem').AsString := 'CHQ.REC';
    Query.ParamByName('cbcm_id_origem').AsInteger := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID.AsInteger;

    Query.Open;
    Query.FetchAll;
    if (Query.RecordCount > 0) then
    begin
      vBanco := Query.FieldByName('cbcm_banco').AsString;
      vAgencia := Query.FieldByName('cbcm_banco_agencia').AsString;
      vConta := Query.FieldByName('cbcm_numero_conta').AsString;
    end
    else
      Exit;
  finally
    FreeAndNil(Query);
  end;

  ObjContaBancariaMov := TContaBancariaMov.Create;
  try
    // Alimentar Objeto para passar por parametro
    ObjContaBancariaMov.CbcmBanco         := vBanco;
    ObjContaBancariaMov.CbcmBancoAgencia  := vAgencia;
    ObjContaBancariaMov.CbcmNumeroConta   := vConta;
    ObjContaBancariaMov.CbcmDebitoCredito := 'D';
    ObjContaBancariaMov.CbcmDtEmissao     := pDataMov;
    ObjContaBancariaMov.CbcmValor         := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE.AsCurrency;
    ObjContaBancariaMov.CbcmCompensado    := 'S';
    ObjContaBancariaMov.CbcmStatus        := 'P';
    ObjContaBancariaMov.CbcmDtCompensado  := getDate;
    ObjContaBancariaMov.CbcmDtAgendado    := 0;
    ObjContaBancariaMov.CbcmUsuario       := TGlobal.GetInstance.UsuId;
    ObjContaBancariaMov.CbcmDtLancamento  := getNow;
    if (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_SITUACAO.AsString = 'CI') then
      ObjContaBancariaMov.CbcmHistorico     := 'DEBITO REF INADIP CHQ.REC: ' + DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE.AsString
    else
      ObjContaBancariaMov.CbcmHistorico     := 'DEBITO REF DEV. CHQ.REC: ' + DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE.AsString;
    ObjContaBancariaMov.CbcmObservacao    := EmptyStr;
    ObjContaBancariaMov.CbcmOrigem        := 'CHQ.REC';
    ObjContaBancariaMov.CbcmIdOrigem      := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID.AsInteger;

    // Lançar movimentação conta bancária
    UClassContaBancaria.IncluirMovimentacaoContaBancaria('I', ObjContaBancariaMov, DMChequeRecebido.fdtrnsChequeRecebido);

    // Movimentar Plano Contas
    ObjContaBancaria := UClassContaBancaria.RetornarDadosContaBancaria(vConta, vBanco, vAgencia);
    try
      if (ObjContaBancaria.CbcContaAtivo > 0) then
      begin
        // Se for Inadiplencia Debita em contas a receber e Credita Conta Bancaria
        if (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_SITUACAO.AsString = 'CI') then
        begin
          UClassChequeRecebido.LancarMovimentacaoPlanoContas(TGlobal.GetInstance.EmpcRecPlanoContas,
                                                           ObjContaBancaria.CbcContaAtivo,
                                                           DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_SITUACAO.AsString, 'CHQ.INADIPLENTE', pDataMov);
        end
        // Se for devolução Debita em Cheques a Receber e Credita Conta Bancaria
        else
        begin
          if (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CONTA_DEBITO.AsInteger > 0) then
          UClassChequeRecebido.LancarMovimentacaoPlanoContas(DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CONTA_DEBITO.AsInteger,
                                                           ObjContaBancaria.CbcContaAtivo,
                                                           DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_SITUACAO.AsString, 'DEVOLUCAO DE CHQ.REC', pDataMov)
          else
          if (TGlobal.GetInstance.EmpcContaChequeRec > 0) then
            UClassChequeRecebido.LancarMovimentacaoPlanoContas(TGlobal.GetInstance.EmpcContaChequeRec,
                                                               ObjContaBancaria.CbcContaAtivo,
                                                               DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_SITUACAO.AsString, 'DEVOLUCAO DE CHQ.REC', pDataMov);
        end;
      end;
    finally
      FreeAndnil(ObjContaBancaria);
    end;

  finally
    FreeAndnil(ObjContaBancariaMov);
  end;
end;

function VerificarDevolucao(pChequeRecebido: Integer): string;
var
  Query: TFDQuery;
  vRetorno: string;
begin
  vRetorno := EmptyStr;
  // Localizar Conta bancaria em que Cheque foi Depositado
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMChequeRecebido.fdtrnsChequeRecebido;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select first 1                                                                                       ');
    Query.SQL.Add('     tb_cheque_recebido_item.chri_acao                                                                ');
    Query.SQL.Add(' from tb_cheque_recebido_item                                                                         ');
    Query.SQL.Add(' where                                                                                                ');
    Query.SQL.Add('    (                                                                                                 ');
    Query.SQL.Add('       (tb_cheque_recebido_item.chri_empresa = :chri_empresa)                                         ');
    Query.SQL.Add('    and                                                                                               ');
    Query.SQL.Add('       (tb_cheque_recebido_item.chri_cheque_recebido = :chri_cheque_recebido)                         ');
    Query.SQL.Add('    and                                                                                               ');
    Query.SQL.Add('       ((tb_cheque_recebido_item.chri_acao = ''C1'') or (tb_cheque_recebido_item.chri_acao = ''C2'')) ');
    Query.SQL.Add('    )                                                                                                 ');
    Query.SQL.Add('    order by     tb_cheque_recebido_item.chri_sequencial descending                                   ');
    Query.ParamByName('chri_empresa').AsInteger          := TGlobal.GetInstance.EmpId;
    Query.ParamByName('chri_cheque_recebido').AsInteger  := pChequeRecebido;
    Query.Open();
    Query.First;
    if (Query.RecordCount > 0) then
    begin
      vRetorno := Query.FieldByName('chri_acao').AsString;
    end;
    Result := vRetorno;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

// movimentação de Caixa
procedure LancarMovimentacaoCaixa();
var
  ObjMovCaixa : TMovimentoCaixa;
begin
  ObjMovCaixa := TMovimentoCaixa.Create;
  try
    // Alimentar Objeto para passar por parametro
    ObjMovCaixa.MovCaixa         := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CAIXA.AsInteger;;
    ObjMovCaixa.MovDebitoCredito := 'C';
    ObjMovCaixa.MovDtEmissao     := getDate;
    ObjMovCaixa.MovValor         := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE.AsCurrency;
    ObjMovCaixa.MovCompensado    := 'S';
    ObjMovCaixa.MovStatus        := 'P';

    ObjMovCaixa.MovUsuario       := TGlobal.GetInstance.UsuId;
    ObjMovCaixa.MovDtLancamento  := getNow;
    if (DmChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_SITUACAO.AsString = 'CR') then
    begin
      ObjMovCaixa.MovHistorico     := 'CREDITO REF CHQ.REC ' + DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE.AsString;
      if (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ORIGEM.AsString <> 'MANUAL') then
        ObjMovCaixa.MovHistorico     := ObjMovCaixa.MovHistorico + ' ' + DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ORIGEM.AsString + ': ' + DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID_ORIGEM.AsString;
      ObjMovCaixa.MovDtCompensado  := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_DT_EMISSAO.AsDateTime;
      ObjMovCaixa.MovDtAgendado    := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_DT_EMISSAO.AsDateTime;
    end
    else
    begin
      ObjMovCaixa.MovHistorico     := 'CREDITO REF ' + DmChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_SITUACAO.AsString + ' CHQ.REC ' + DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE.AsString;
      ObjMovCaixa.MovDtCompensado  := getDate;
      ObjMovCaixa.MovDtAgendado    := getDate;
    end;

    ObjMovCaixa.MovObservacao    := EmptyStr;
    ObjMovCaixa.MovOrigem        := 'CHQ.REC';
    ObjMovCaixa.MovEspecieMoeda  := 'CH';
    ObjMovCaixa.MovIdOrigem      := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID.AsInteger;
    ObjMovCaixa.MovCliente       := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CLIENTE.AsInteger;

    //Plano contas Receita/Despesa
    if (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_PLANO_CONTAS.AsInteger > 0) then
      ObjMovCaixa.MovPlanoConta    := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_PLANO_CONTAS.AsInteger;

    // Lançar movimentação conta bancária
    UClassMovimentoCaixa.IncluirMovimentacaoCaixa(ObjMovCaixa, DMChequeRecebido.fdtrnsChequeRecebido);
  finally
    FreeAndnil(ObjMovCaixa);
  end;
end;

procedure CancelarMovimentacaoCaixa();
var
  ObjMovCaixa : TMovimentoCaixa;
begin
  ObjMovCaixa := TMovimentoCaixa.Create;
  try
    // Alimentar Objeto para passar por parametro
    ObjMovCaixa.MovCaixa         := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CAIXA.AsInteger;;
    ObjMovCaixa.MovDebitoCredito := 'D';
    ObjMovCaixa.MovDtEmissao     := getDate;
    ObjMovCaixa.MovValor         := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE.AsCurrency;
    ObjMovCaixa.MovCompensado    := 'S';
    ObjMovCaixa.MovStatus        := 'P';
    ObjMovCaixa.MovUsuario       := TGlobal.GetInstance.UsuId;
    ObjMovCaixa.MovDtLancamento  := getNow;
    ObjMovCaixa.MovHistorico     := 'DEBITO REF CANC CHQ.REC ' + DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE.AsString;
    ObjMovCaixa.MovDtCompensado  := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_DT_EMISSAO.AsDateTime;
    ObjMovCaixa.MovDtAgendado    := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_DT_EMISSAO.AsDateTime;
    ObjMovCaixa.MovObservacao    := EmptyStr;
    ObjMovCaixa.MovOrigem        := 'CHQ.REC';
    ObjMovCaixa.MovEspecieMoeda  := 'CH';
    ObjMovCaixa.MovIdOrigem      := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID.AsInteger;
    ObjMovCaixa.MovCliente       := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CLIENTE.AsInteger;
    // Lançar movimentação conta bancária
    UClassMovimentoCaixa.IncluirMovimentacaoCaixa(ObjMovCaixa, DMChequeRecebido.fdtrnsChequeRecebido);
  finally
    FreeAndnil(ObjMovCaixa);
  end;
end;

// Movimentar Plano de Contas
procedure LancarMovimentacaoPlanoContas(pContaDebito, pContaCredito: Integer; pAcao, pHistorico: String; pData: TDate);
var
  ObjMovConta : TMovimentoConta;
  vDescMoeda: string;
begin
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
    ObjMovConta.MovValor         := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE.AsCurrency;
    ObjMovConta.MovCompensado    := 'S';
    ObjMovConta.MovUsuario       := TGlobal.GetInstance.UsuId;
    ObjMovConta.MovHistorico     := 'MOVIMENTO REF ' + pHistorico + ': ' + DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE.AsString;
    if ((pAcao = 'I') or (pAcao = 'A')) and (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ORIGEM.AsString <> 'MANUAL') then
      ObjMovConta.MovHistorico     := ObjMovConta.MovHistorico + ' ' + DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ORIGEM.AsString + ': ' + DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID_ORIGEM.AsString;
    ObjMovConta.MovObservacao    := EmptyStr;
    ObjMovConta.MovOrigem        := 'CHQ.REC';
    ObjMovConta.MovIdOrigem      := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID.AsInteger;

    ObjMovConta.MovId := UClassMovimentoConta.RetornarIdMovimentoConta('CHQ.REC', DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID.AsInteger, DMChequeRecebido.fdtrnsChequeRecebido);

    if (pAcao = 'A') and (ObjMovConta.MovId > 0) then
      UClassMovimentoConta.AtualizarMovimentacaoConta(ObjMovConta, DMChequeRecebido.fdtrnsChequeRecebido)
    else
      UClassMovimentoConta.IncluirMovimentacaoConta(ObjMovConta, DMChequeRecebido.fdtrnsChequeRecebido);
  finally
    FreeAndnil(ObjMovConta);
  end;
end;

procedure CancelarMovimentacaoPlanoContas(pContaDebito, pContaCredito: Integer);
var
  ObjMovCaixa : TMovimentoConta;
begin
  ObjMovCaixa := TMovimentoConta.Create;
  try
    // Alimentar Objeto para passar por parametro
    // Inverte conta credito e debito para voltar valores
    ObjMovCaixa.MovContaDebito   := pContaDebito;
    ObjMovCaixa.MovContaCredito  := pContaCredito;
    ObjMovCaixa.MovDtEmissao     := getDate;
    ObjMovCaixa.MovValor         := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE.AsCurrency;
    ObjMovCaixa.MovCompensado    := 'S';
    ObjMovCaixa.MovStatus        := 'P';
    ObjMovCaixa.MovUsuario       := TGlobal.GetInstance.UsuId;
    ObjMovCaixa.MovDtLancamento  := getNow;
    ObjMovCaixa.MovHistorico     := 'MOVIMENTO REF CANC CHQ.REC ' + DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE.AsString;
    ObjMovCaixa.MovDtCompensado  := getDate;
    ObjMovCaixa.MovDtAgendado    := getDate;
    ObjMovCaixa.MovObservacao    := EmptyStr;
    ObjMovCaixa.MovOrigem        := 'CHQ.REC';
    ObjMovCaixa.MovIdOrigem      := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID.AsInteger;
    // Lançar movimentação conta bancária
    UClassMovimentoConta.IncluirMovimentacaoConta(ObjMovCaixa, DMChequeRecebido.fdtrnsChequeRecebido);
  finally
    FreeAndnil(ObjMovCaixa);
  end;
end;

procedure ExcluirChequesGerados(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    // Excluir Movimentações dos Recebimentos
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select tb_cheque_recebido.chr_id from tb_cheque_recebido ');
    Query.SQL.Add(' where                                                    ');
    Query.SQL.Add('      (tb_cheque_recebido.chr_empresa = :chr_empresa)     ');
    Query.SQL.Add('   and                                                    ');
    Query.SQL.Add('      (tb_cheque_recebido.chr_origem = :chr_origem)       ');
    Query.SQL.Add('   and                                                    ');
    Query.SQL.Add('      (tb_cheque_recebido.chr_id_origem = :chr_id_origem)  ');
    Query.SQL.Add(' order by tb_cheque_recebido.chr_id                       ');
    Query.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('chr_Origem').AsString := pOrigem;
    Query.ParamByName('chr_id_origem').AsInteger := pIdOrigem;
    Query.Open();
    Query.First;
    while not(Query.Eof) do
    begin
      UClassChequeRecebido.ExcluirChequeRecebidoItem(Query.FieldByName('chr_id').AsInteger, pTransacao);
      Query.Next;
    end;

    // Excluir Recebimentos
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_cheque_recebido                           ');
    Query.SQL.Add(' where                                                    ');
    Query.SQL.Add('       (tb_cheque_recebido.chr_empresa = :chr_empresa)    ');
    Query.SQL.Add('    and                                                   ');
    Query.SQL.Add('       (tb_cheque_recebido.chr_origem = :chr_origem)      ');
    Query.SQL.Add('    and                                                   ');
    Query.SQL.Add('       (tb_cheque_recebido.chr_id_origem = :chr_id_origem)');
    Query.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('chr_origem').AsString := pOrigem;
    Query.ParamByName('chr_id_origem').AsInteger := pIdOrigem;
    Query.ExecSQL;
    Query.Close;
    if (DMChequeRecebido.fdtrnsChequeRecebido.Active) then
      DMChequeRecebido.fdtrnsChequeRecebido.Commit;
  finally
    FreeAndNil(Query);
  end;
end;

// Recebimento Item
procedure AbrirQueryItem(pRecebimento: Integer);
begin
  DMChequeRecebido.fdqryLISTA_CHEQUE_REC_ITEM.ParamByName('chri_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMChequeRecebido.fdqryLISTA_CHEQUE_REC_ITEM.ParamByName('chri_cheque_recebido').AsInteger := pRecebimento;
  DMChequeRecebido.fdqryLISTA_CHEQUE_REC_ITEM.Open();
end;

procedure FecharQueryItem();
begin
  DMChequeRecebido.fdqryLISTA_CHEQUE_REC_ITEM.Close;
  if (DMChequeRecebido.fdtrnsChequeRecebido.Active) then
    DMChequeRecebido.fdtrnsChequeRecebido.Commit;
end;

function IncluirChequeRecebido(pObjChequeRecebido: TChequeRecebido; pTransacao: TFDTransaction) : integer;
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
    Query.SQL.Add(' insert into TB_CHEQUE_RECEBIDO (CHR_ID,                ');
    Query.SQL.Add('                             CHR_EMPRESA,               ');
    Query.SQL.Add('                             CHR_CLIENTE,               ');
    Query.SQL.Add('                             CHR_STATUS,                ');
    Query.SQL.Add('                             CHR_SITUACAO,              ');
    Query.SQL.Add('                             CHR_NUMERO_CHEQUE,         ');
    Query.SQL.Add('                             CHR_BANCO,                 ');
    Query.SQL.Add('                             CHR_NUMERO_AGENCIA,        ');
    Query.SQL.Add('                             CHR_NUMERO_CONTA,          ');
    Query.SQL.Add('                             CHR_TITULAR,               ');
    Query.SQL.Add('                             CHR_VALOR_CHEQUE,          ');
    Query.SQL.Add('                             CHR_DT_EMISSAO,            ');
    Query.SQL.Add('                             CHR_DT_VENCIMENTO,         ');
    Query.SQL.Add('                             CHR_VENCIMENTO_ORIGINAL,   ');
    Query.SQL.Add('                             CHR_USUARIO,               ');
    Query.SQL.Add('                             CHR_DT_LANCAMENTO,         ');
    Query.SQL.Add('                             CHR_TIPO_CHEQUE,           ');
    Query.SQL.Add('                             CHR_OBSERVACAO,            ');
    Query.SQL.Add('                             CHR_ORIGEM,                ');
    Query.SQL.Add('                             CHR_ID_ORIGEM)             ');
//    Query.SQL.Add('                             CHR_BORDERO_DEPOSITO,      ');
//    Query.SQL.Add('                             CHR_BORDERO_PAGAMENTO,     ');
//    Query.SQL.Add('                             CHR_SELECIONADO,           ');
//    Query.SQL.Add('                             CHR_OBSERVACAO,            ');
//    Query.SQL.Add('                             CHR_CMC7,                  ');
//    Query.SQL.Add('                             CHR_CAIXA,                 ');
//    Query.SQL.Add('                             CHR_FECHAMENTO,            ');
//    Query.SQL.Add('                             CHR_CONTA_DEBITO,          ');
//    Query.SQL.Add('                             CHR_CONTA_CREDITO,         ');
//    Query.SQL.Add('                             CHR_DESTINATARIO,          ');
//    Query.SQL.Add('                             CHR_CONTA_DEPOSITO)        ');
    Query.SQL.Add('                    values (:CHR_ID,                    ');
    Query.SQL.Add('                            :CHR_EMPRESA,               ');
    Query.SQL.Add('                            :CHR_CLIENTE,               ');
    Query.SQL.Add('                            :CHR_STATUS,                ');
    Query.SQL.Add('                            :CHR_SITUACAO,              ');
    Query.SQL.Add('                            :CHR_NUMERO_CHEQUE,         ');
    Query.SQL.Add('                            :CHR_BANCO,                 ');
    Query.SQL.Add('                            :CHR_NUMERO_AGENCIA,        ');
    Query.SQL.Add('                            :CHR_NUMERO_CONTA,          ');
    Query.SQL.Add('                            :CHR_TITULAR,               ');
    Query.SQL.Add('                            :CHR_VALOR_CHEQUE,          ');
    Query.SQL.Add('                            :CHR_DT_EMISSAO,            ');
    Query.SQL.Add('                            :CHR_DT_VENCIMENTO,         ');
    Query.SQL.Add('                            :CHR_VENCIMENTO_ORIGINAL,   ');
    Query.SQL.Add('                            :CHR_USUARIO,               ');
    Query.SQL.Add('                            :CHR_DT_LANCAMENTO,         ');
    Query.SQL.Add('                            :CHR_TIPO_CHEQUE,           ');
    Query.SQL.Add('                            :CHR_OBSERVACAO,            ');
    Query.SQL.Add('                            :CHR_ORIGEM,                ');
    Query.SQL.Add('                            :CHR_ID_ORIGEM)             ');
//    Query.SQL.Add('                            :CHR_BORDERO_DEPOSITO,      ');
//    Query.SQL.Add('                            :CHR_BORDERO_PAGAMENTO,     ');
//    Query.SQL.Add('                            :CHR_SELECIONADO,           ');
//    Query.SQL.Add('                            :CHR_OBSERVACAO,            ');
//    Query.SQL.Add('                            :CHR_CMC7,                  ');
//    Query.SQL.Add('                            :CHR_CAIXA,                 ');
//    Query.SQL.Add('                            :CHR_FECHAMENTO,            ');
//    Query.SQL.Add('                            :CHR_CONTA_DEBITO,          ');
//    Query.SQL.Add('                            :CHR_CONTA_CREDITO,         ');
//    Query.SQL.Add('                            :CHR_DESTINATARIO,          ');
//    Query.SQL.Add('                            :CHR_CONTA_DEPOSITO)        ');
    // Prencher Parametros
    vChequeId := TGlobal.GetInstance.proximoID('TB_CHEQUE_RECEBIDO');
    Query.ParamByName('CHR_EMPRESA').AsInteger              := TGlobal.GetInstance.EmpId;
    Query.ParamByName('CHR_ID').AsInteger                   := vChequeId;
    Query.ParamByName('CHR_CLIENTE').AsInteger              := pObjChequeRecebido.ChrCliente;
    Query.ParamByName('CHR_STATUS').AsString                := pObjChequeRecebido.ChrStatus;
    Query.ParamByName('CHR_SITUACAO').AsString              := pObjChequeRecebido.ChrSituacao;
    Query.ParamByName('CHR_NUMERO_CHEQUE').AsString         := pObjChequeRecebido.ChrNumeroCheque;
    Query.ParamByName('CHR_BANCO').AsString                 := pObjChequeRecebido.ChrBanco;
    Query.ParamByName('CHR_NUMERO_AGENCIA').AsString        := pObjChequeRecebido.ChrNumeroAgencia;
    Query.ParamByName('CHR_NUMERO_CONTA').AsString          := pObjChequeRecebido.ChrNumeroConta;
    Query.ParamByName('CHR_TITULAR').AsString               := pObjChequeRecebido.ChrTitular;
    Query.ParamByName('CHR_VALOR_CHEQUE').AsFloat           := pObjChequeRecebido.ChrValorCheque;
    Query.ParamByName('CHR_DT_EMISSAO').AsDate              := pObjChequeRecebido.ChrDtEmissao;
    Query.ParamByName('CHR_DT_VENCIMENTO').AsDate           := pObjChequeRecebido.ChrDtVencimento;
    Query.ParamByName('CHR_VENCIMENTO_ORIGINAL').AsDate     := pObjChequeRecebido.ChrVencimentoOriginal;
    Query.ParamByName('CHR_USUARIO').AsInteger              := 1;
    Query.ParamByName('CHR_DT_LANCAMENTO').AsDate           := pObjChequeRecebido.ChrDtLancamento;
    Query.ParamByName('CHR_TIPO_CHEQUE').AsString           := pObjChequeRecebido.ChrTipoCheque;
    Query.ParamByName('CHR_OBSERVACAO').AsString            := pObjChequeRecebido.ChrHistorico;
    Query.ParamByName('CHR_ORIGEM').AsString                := pObjChequeRecebido.ChrOrigem;
    Query.ParamByName('CHR_ID_ORIGEM').AsInteger            := pObjChequeRecebido.ChrIdOrigem;
//    Query.ParamByName('CHR_BORDERO_DEPOSITO').AsInteger     := pObjChequeRecebido.chr;
//    Query.ParamByName('CHR_BORDERO_PAGAMENTO').AsInteger    := pObjChequeRecebido.PagSistema;
//    Query.ParamByName('CHR_SELECIONADO').AsString           := pObjChequeRecebido.PagSistema;
//    Query.ParamByName('CHR_OBSERVACAO').AsString            := pObjChequeRecebido.chr;
//    Query.ParamByName('CHR_CMC7').AsString                  := pObjChequeRecebido.chr;
//    Query.ParamByName('CHR_CAIXA').AsString                 := pObjChequeRecebido.PagSistema;

//    if (pObjChequeRecebido. > 0) then
//      Query.ParamByName('CHR_FECHAMENTO').AsInteger  := pObjChequeRecebido.PagParcela;
//
//    if (pObjChequeRecebido.PagNrParcela > 0) then
//      Query.ParamByName('CHR_CONTA_DEBITO').AsInteger  := pObjChequeRecebido.PagNrParcela;
//
//    if (pObjChequeRecebido.PagPlanoContas > 0) then
//      Query.ParamByName('CHR_CONTA_CREDITO').AsInteger  := pObjChequeRecebido.PagPlanoContas;
//
//    if (pObjChequeRecebido.PagContaDebito > 0) then
//      Query.ParamByName('CHR_DESTINATARIO').AsInteger  := pObjChequeRecebido.PagContaDebito;
//
//    if (pObjChequeRecebido.PagContaCredito > 0) then
//      Query.ParamByName('CHR_CONTA_DEPOSITO').AsInteger  := pObjChequeRecebido.PagContaCredito;

    //raise Exception.Create(Query.SQL.Text);
    Query.ExecSQL;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
   Result := vChequeId;
end;

procedure IncluirMovimentacaoChequeRecebidoItem(pChequeRecebidoItem: TChequeRecebidoItem; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('insert into TB_CHEQUE_RECEBIDO_ITEM   (CHRI_EMPRESA,            ');
    Query.SQL.Add('                                       CHRI_CHEQUE_RECEBIDO,    ');
    Query.SQL.Add('                                       CHRI_SEQUENCIAL,         ');
    Query.SQL.Add('                                       CHRI_ACAO,               ');
    Query.SQL.Add('                                       CHRI_DT_ACAO,            ');
    Query.SQL.Add('                                       CHRI_HISTORICO,          ');
    Query.SQL.Add('                                       CHRI_DT_LANCAMENTO,      ');
    Query.SQL.Add('                                       CHRI_ORIGEM_MOVIMENTO,   ');
    Query.SQL.Add('                                       CHRI_ORIGEM_NUMERO,      ');
    Query.SQL.Add('                                       CHRI_USUARIO)            ');
    Query.SQL.Add('                               values (:CHRI_EMPRESA,            ');
    Query.SQL.Add('                                       :CHRI_CHEQUE_RECEBIDO,    ');
    Query.SQL.Add('                                       :CHRI_SEQUENCIAL,         ');
    Query.SQL.Add('                                       :CHRI_ACAO,               ');
    Query.SQL.Add('                                       :CHRI_DT_ACAO,            ');
    Query.SQL.Add('                                       :CHRI_HISTORICO,          ');
    Query.SQL.Add('                                       :CHRI_DT_LANCAMENTO,      ');
    Query.SQL.Add('                                       :CHRI_ORIGEM_MOVIMENTO,   ');
    Query.SQL.Add('                                       :CHRI_ORIGEM_NUMERO,      ');
    Query.SQL.Add('                                       :CHRI_USUARIO)            ');
    // Prencher Parametros
    Query.ParamByName('CHRI_EMPRESA').AsInteger         := TGlobal.GetInstance.EmpId;
    Query.ParamByName('CHRI_CHEQUE_RECEBIDO').AsInteger := pChequeRecebidoItem.ChriChequeRecebido;
    Query.ParamByName('CHRI_SEQUENCIAL').AsInteger      := UClassChequeRecebido.SequencialChequeRecItem(pChequeRecebidoItem.ChriChequeRecebido);
    Query.ParamByName('CHRI_ACAO').AsString             := pChequeRecebidoItem.ChriAcao;
    Query.ParamByName('CHRI_DT_ACAO').AsDate            := pChequeRecebidoItem.ChriDtAcao;
    Query.ParamByName('CHRI_HISTORICO').AsString        := pChequeRecebidoItem.ChriHistorico;
    Query.ParamByName('CHRI_DT_LANCAMENTO').AsDateTime  := pChequeRecebidoItem.ChriDtLancamento;
    Query.ParamByName('CHRI_ORIGEM_MOVIMENTO').AsString := pChequeRecebidoItem.ChriOrigemMovimento;
    Query.ParamByName('CHRI_ORIGEM_NUMERO').AsInteger   := pChequeRecebidoItem.ChriOrigemNumero;
    Query.ParamByName('CHRI_USUARIO').AsInteger         := pChequeRecebidoItem.ChriUsuario;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function SequencialChequeRecItem(pChequeRecebido: integer): Integer;
var
  Query: TFDQuery;
  proximo_id: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMChequeRecebido.fdtrnsChequeRecebido;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_cheque_recebido_item.chri_sequencial), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_cheque_recebido_item                                                   ');
    Query.SQL.Add('where                                                                      ');
    Query.SQL.Add('  (tb_cheque_recebido_item.chri_empresa = :chri_empresa) and                     ');
    Query.SQL.Add('  (tb_cheque_recebido_item.chri_cheque_recebido = :chri_cheque_recebido)                 ');
    Query.ParamByName('chri_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('chri_cheque_recebido').AsInteger := pChequeRecebido;
    Query.Open;
    proximo_id := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

procedure ExcluirChequeRecebidoItem(pChequeRecebido: Integer; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_CHEQUE_RECEBIDO_ITEM        ');
    Query.SQL.Add(' where (CHRI_EMPRESA = :CHRI_EMPRESA) and     ');
    Query.SQL.Add('      (CHRI_CHEQUE_RECEBIDO= :CHRI_CHEQUE_RECEBIDO)  ');

    Query.ParamByName('CHRI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('CHRI_CHEQUE_RECEBIDO').AsInteger := pChequeRecebido;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

// Emitente
function RetornarDadosEmitente (pCodBanco, pAgencia, pConta : String): TChequeEmitente;
var
  objChequeEmitente: TChequeEmitente;
  Query: TFDQuery;
begin
  objChequeEmitente := TChequeEmitente.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMChequeRecebido.fdtrnsChequeRecebido;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add('select                                                          ');
    Query.SQL.Add('    tb_cheque_emitente.emt_cnpj_cpf,                            ');
    Query.SQL.Add('    tb_cheque_emitente.emt_rsocial_nome,                        ');
    Query.SQL.Add('    tb_cheque_emitente.emt_banco_codigo,                        ');
    Query.SQL.Add('    tb_cheque_emitente.emt_agencia,                             ');
    Query.SQL.Add('    tb_cheque_emitente.emt_conta                                ');
    Query.SQL.Add('from tb_cheque_emitente                                         ');
    Query.SQL.Add('where                                                           ');
    Query.SQL.Add('   (                                                            ');
    Query.SQL.Add('      (tb_cheque_emitente.emt_banco_codigo = :emt_banco_codigo) ');
    Query.SQL.Add('   and                                                          ');
    Query.SQL.Add('      (tb_cheque_emitente.emt_agencia = :emt_agencia)           ');
    Query.SQL.Add('   and                                                          ');
    Query.SQL.Add('      (tb_cheque_emitente.emt_conta = :emt_conta)               ');
    Query.SQL.Add('   )                                                            ');
    Query.ParamByName('emt_banco_codigo').AsString := pCodBanco;
    Query.ParamByName('emt_agencia').AsString := pAgencia;
    Query.ParamByName('emt_conta').AsString := pConta;
    Query.Open;
    Query.FetchAll;
    if (Query.RecordCount > 0) then
    begin
      objChequeEmitente.EmtBancoCodigo :=  Query.FieldByName('emt_banco_codigo').AsString;
      objChequeEmitente.EmtAgencia     :=  Query.FieldByName('emt_agencia').AsString;
      objChequeEmitente.EmtConta       :=  Query.FieldByName('emt_conta').AsString;
      objChequeEmitente.EmtRSocialNome :=  Query.FieldByName('emt_rsocial_nome').AsString;
      objChequeEmitente.EmtCNPJCPF     :=  Query.FieldByName('emt_cnpj_cpf').AsString;
    end
    else
    begin
      objChequeEmitente.EmtBancoCodigo := EmptyStr;
      objChequeEmitente.EmtAgencia     := EmptyStr;
      objChequeEmitente.EmtConta       := EmptyStr;
      objChequeEmitente.EmtRSocialNome := EmptyStr;
      objChequeEmitente.EmtCNPJCPF     := EmptyStr;
    end;
    if (DMChequeRecebido.fdtrnsChequeRecebido.Active) then
      DMChequeRecebido.fdtrnsChequeRecebido.CommitRetaining;
    Query.Close;
    Result := objChequeEmitente;
  finally
    FreeAndNil(Query);
  end;
end;

procedure GravarEmitente(pobjChequeEmitente: TChequeEmitente);
var
  Query: TFDQuery;
begin
   Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMChequeRecebido.fdtrnsChequeRecebido;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update or insert into TB_CHEQUE_EMITENTE (EMT_CNPJ_CPF,     ');
    Query.SQL.Add('                                          EMT_RSOCIAL_NOME,  ');
    Query.SQL.Add('                                          EMT_BANCO_CODIGO,  ');
    Query.SQL.Add('                                          EMT_AGENCIA,       ');
    Query.SQL.Add('                                          EMT_CONTA)         ');
    Query.SQL.Add('                                 values (:EMT_CNPJ_CPF,      ');
    Query.SQL.Add('                                         :EMT_RSOCIAL_NOME,  ');
    Query.SQL.Add('                                         :EMT_BANCO_CODIGO,  ');
    Query.SQL.Add('                                         :EMT_AGENCIA,       ');
    Query.SQL.Add('                                         :EMT_CONTA)         ');
    Query.SQL.Add(' matching (EMT_BANCO_CODIGO, EMT_AGENCIA, EMT_CONTA)         ');

    Query.ParamByName('emt_cnpj_cpf').AsString     := pObjChequeEmitente.EmtCNPJCPF;
    Query.ParamByName('emt_rsocial_nome').AsString := pObjChequeEmitente.EmtRSocialNome;
    Query.ParamByName('emt_banco_codigo').AsString := pObjChequeEmitente.EmtBancoCodigo;
    Query.ParamByName('emt_agencia').AsString      := pObjChequeEmitente.EmtAgencia;
    Query.ParamByName('emt_conta').AsString        := pObjChequeEmitente.EmtConta;

    Query.ExecSQL;
    if (DMChequeRecebido.fdtrnsChequeRecebido.Active) then
      DMChequeRecebido.fdtrnsChequeRecebido.CommitRetaining;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

// Selecionar Cheques
procedure AbrirQuerySelecionarCheque(pTransacao: TFDTransaction);
begin
  // Coloca Query de Seleção de Cheques Recebidos na transação necessária (Borderô Pagamento ou Borderô Deposito)
  DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.Transaction :=  pTransacao;
  DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.Open();
end;

procedure FecharQuerySelecionarCheque();
begin
  DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.Close;
  if (DMChequeRecebido.fdtrnsChequeRecebido.Active) then
    DMChequeRecebido.fdtrnsChequeRecebido.Commit;
end;

procedure FiltrarQuerySelecionarCheques(pTransacao: TFDTransaction; pBorderoPagamento, pBorderoDeposito, pCliente: Integer; pDataVenctoInicial, pDataVenctoFinal: TDate; pNumeroCheque: string);
var
  SqlPadrao: String;
begin
  // Coloca Query de Seleção de Cheques Recebidos na transação necessária (Borderô Pagamento ou Borderô Deposito)
  DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.Transaction :=  pTransacao;
  DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO);
  DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Clear;
  DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Add(SqlPadrao);
  DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Add(' where  (tb_cheque_recebido.chr_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') ');
  DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Add('    and (tb_cheque_recebido.chr_status = ''AB'')                     ');

  if (pNumeroCheque <> EmptyStr) then
    DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Add('    and (tb_cheque_recebido.chr_numero_cheque = ' + QuotedStr(pNumeroCheque) + ') ');

  if (pCliente > 0) then
    DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Add('    and (tb_cheque_recebido.chr_cliente = ' + IntToStr(pCliente) + ') ');
  if (pDataVenctoFinal  >= pDataVenctoInicial) and (pDataVenctoFinal > 0) then
    DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Add(' and ( tb_cheque_recebido.chr_dt_vencimento between ' + TGlobal.GetInstance.DataSQL(pDataVenctoInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataVenctoFinal) + ')' );

  if (pBorderoPagamento > 0) then
  begin
    DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Add('    and(                                                                           ');
    DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Add('         not exists                                                                ');
    DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Add('            (select '''' from tb_bordero_pagamento_cheque                           ');
    DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Add('             where (tb_bordero_pagamento_cheque.bpic_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') and      ');
    DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Add('                   (tb_bordero_pagamento_cheque.bpic_bordero_pagamento = ' + IntToStr(pBorderoPagamento) + ') and    ');
    DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Add('                   (tb_bordero_pagamento_cheque.bpic_cheque_recebido = tb_cheque_recebido.chr_id))                   ');
    DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Add('         )                                                                                                           ');
  end;

  if (pBorderoDeposito > 0) then
  begin
    DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Add('    and(                                                                           ');
    DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Add('         not exists                                                                ');
    DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Add('            (select '''' from tb_bordero_deposito_cheque                           ');
    DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Add('             where (tb_bordero_deposito_cheque.bddc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') and      ');
    DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Add('                   (tb_bordero_deposito_cheque.bddc_bordero_deposito = ' + IntToStr(pBorderoDeposito) + ') and    ');
    DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Add('                   (tb_bordero_deposito_cheque.bddc_cheque_recebido = tb_cheque_recebido.chr_id))                   ');
    DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Add('         )                                                                                                           ');
    DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Add('    and(                                                                           ');
    DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Add('         not exists                                                                ');
    DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Add('            (select '''' from tb_bordero_deposito_cheque                           ');
    DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Add('  left outer join tb_bordero_deposito on (tb_bordero_deposito_cheque.bddc_empresa = tb_bordero_deposito.bdd_empresa) and (tb_bordero_deposito_cheque.bddc_bordero_deposito = tb_bordero_deposito.bdd_id) ');
    DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Add('             where (tb_bordero_deposito_cheque.bddc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') and      ');
    DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Add('                   (tb_bordero_deposito.bdd_status = ''D'') and    ');
    DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Add('                   (tb_bordero_deposito_cheque.bddc_cheque_recebido = tb_cheque_recebido.chr_id))                   ');
    DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Add('         )                                                                                                           ');

  end;

  DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.SQL.Add('   order by tb_cheque_recebido.chr_dt_vencimento  ');
  DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.Open();
end;

procedure MarcarChequesRecebidos(str: string);
var
  registro: TBookmark;
begin
  if not(DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.Active) then
    Exit;
  registro := DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.GetBookmark;
  DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.DisableControls;
  try
    DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.First;
    while not(DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.Eof) do
    begin
      DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.Edit;
      DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDOCHR_SELECIONADO.AsString := str;
      DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.Post;
      DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.Next
    end;
  finally
    if (Registro <> nil) and (DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.RecordCount > 0) then
    begin
      DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.GotoBookmark(Registro);
      DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.FreeBookmark(Registro);
    end;
    DMChequeRecebido.fdqrySEL_CHEQUE_RECEBIDO.EnableControls;
  end;
end;

function verificarVencimentoChequesSelecionados(): Boolean;
begin

end;

// Relatório
procedure AbrirQueryRelChequeRecebido(pStatus, pSituacao, pCliente, pTipoData: string; pDataInicial, pDataFinal: TDate; pPrazoInicial, pPrazoFinal: Integer);
var
  SqlPadrao: String;
begin
    DMChequeRecebido.fdqryRel_Cheque_Recebido.Close;
  // Não é possivel usar esse metodo pois a Sql possui um SubSelect, por isso tive que informar a Query toda
  // SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMChequeRecebido.fdqryRel_Cheque_Recebido);
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Clear;

  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('   select                                                                                                                                                ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('   tb_cheque_recebido.chr_id,                                                                                                                            ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('   tb_cheque_recebido.chr_cliente,                                                                                                                       ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('   case tb_cheque_recebido.chr_status when ''AB'' then ''ABERTO''                                                                                        ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('                                      when ''BX'' then ''BAIXADO''                                                                                       ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('                                      when ''CN'' then ''CANCELADO''                                                                                     ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('                                      end as chr_status ,                                                                                                ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('   case tb_cheque_recebido.chr_situacao when ''CR'' then ''RECEBIDO''                                                                                    ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('                                        when ''CD'' then ''DEPOSITADO''                                                                                  ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('                                        when ''CP'' then ''PASSADO''                                                                                     ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('                                        when ''C1'' then ''DEVOLVIDO''                                                                                   ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('                                        when ''C2'' then ''2 DEVOLUCAO''                                                                                 ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('                                        when ''CI'' then ''INADIPLENTE''                                                                                 ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('                                        when ''CN'' then ''CANCELADO''                                                                                   ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('                                        end as chr_situacao,                                                                                             ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('   tb_cheque_recebido.chr_numero_cheque,                                                                                                                 ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('   tb_cheque_recebido.chr_numero_agencia,                                                                                                                ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('   tb_cheque_recebido.chr_numero_conta,                                                                                                                  ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('   tb_cheque_recebido.chr_banco,                                                                                                                         ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('   tb_cheque_recebido.chr_valor_cheque,                                                                                                                  ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('   tb_cheque_recebido.chr_dt_emissao,                                                                                                                    ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('   tb_cheque_recebido.chr_dt_vencimento,                                                                                                                 ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('   (tb_cheque_recebido.chr_dt_vencimento - tb_cheque_recebido.chr_dt_emissao) AS PrazoCheque,                                                            ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('   (select  first 1 tb_cheque_recebido_item.chri_dt_acao from tb_cheque_recebido_item                                                                    ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('      where (tb_cheque_recebido_item.chri_empresa = :chr_empresa) and                                                                                    ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('            (tb_cheque_recebido_item.chri_cheque_recebido = tb_cheque_recebido.chr_id) and                                                               ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('            (tb_cheque_recebido_item.chri_acao = :chri_acao)                                                                                             ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('            and                                                                                                                                          ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('            (tb_cheque_recebido_item.chri_dt_acao between :data_inicial and :data_final)                                                                 ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('      order by tb_cheque_recebido_item.chri_dt_acao desc) as Data_Ultimo_Processamento,                                                                  ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('   tb_cliente.cli_rsocial_nome,                                                                                                                          ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('   case :Tipo_Data when ''E'' then tb_cheque_recebido.chr_dt_emissao                                                                                     ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('                   when ''V'' then tb_cheque_recebido.chr_dt_vencimento                                                                                  ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('                   else Cast((select  first 1 tb_cheque_recebido_item.chri_dt_acao from tb_cheque_recebido_item                                               ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('                          where (tb_cheque_recebido_item.chri_empresa = :chr_empresa) and                                                                ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('                                (tb_cheque_recebido_item.chri_cheque_recebido = tb_cheque_recebido.chr_id) and                                           ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('                                (tb_cheque_recebido_item.chri_acao = :chri_acao)                                                                         ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('                                and                                                                                                                      ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('                                (tb_cheque_recebido_item.chri_dt_acao between :data_inicial and :data_final)                                             ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('                          order by tb_cheque_recebido_item.chri_dt_acao desc) as date)                                                                           ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('                   end as chr_data_quebra                                                                                                                ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add(' from tb_cheque_recebido                                                                                                                                 ');
  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('    left outer join tb_cliente on (tb_cheque_recebido.chr_empresa = tb_cliente.cli_empresa) and (tb_cheque_recebido.chr_cliente = tb_cliente.cli_id)     ');

  DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add(' where (tb_cheque_recebido.chr_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pStatus <> EmptyStr) then
    DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add(' and (tb_cheque_recebido.chr_status = ' + QuotedStr(pStatus) + ')')
  else
    DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add(' and (tb_cheque_recebido.chr_status <> ''CN'') ');

  if (pSituacao <> EmptyStr) then
    DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add(' and (tb_cheque_recebido.chr_situacao = ' + QuotedStr(pSituacao) + ')')
  else
    DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add(' and (tb_cheque_recebido.chr_situacao <> ''CC'') ');

  if (pCliente <> EmptyStr) then
    DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add(' and (tb_cheque_recebido.chr_cliente = ' + pCliente + ')' );

  if (pPrazoInicial > 0) And (pPrazoFinal > 0) then
  begin
    DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add(' and ((tb_cheque_recebido.chr_dt_vencimento - tb_cheque_recebido.chr_dt_emissao) >= ' + IntToStr(pPrazoInicial) + ')' );
    DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add(' and ((tb_cheque_recebido.chr_dt_vencimento - tb_cheque_recebido.chr_dt_emissao) <= ' + IntToStr(pPrazoFinal) + ')' );
  end;

  if (pTipoData = 'E') then
  begin
    DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add(' and (tb_cheque_recebido.chr_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );
    DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add(' order by tb_cheque_recebido.chr_dt_emissao');
  end
  else
  if (pTipoData = 'V') then
  begin
    DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add(' and (tb_cheque_recebido.chr_dt_vencimento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );
    DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add(' order by tb_cheque_recebido.chr_dt_vencimento');
  end
  else
  begin
    DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('and  (tb_cheque_recebido.chr_id in (select  first 1                                                                     ');
    DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('                                        tb_cheque_recebido_item.chri_cheque_recebido                                    ');
    DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('                                    from tb_cheque_recebido_item                                                        ');
    DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('                                    where                                                                               ');
    DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('                                       (                                                                                ');
    DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('                                          (tb_cheque_recebido_item.chri_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')');
    DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('                                       and                                                                              ');
    DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('                                          (tb_cheque_recebido_item.chri_cheque_recebido = tb_cheque_recebido.chr_id)    ');
    DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('                                       and (tb_cheque_recebido_item.chri_acao = ' + QuotedStr(pTipoData) + ')                             ');
    DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('                                       and (tb_cheque_recebido_item.chri_dt_acao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ') ');
    DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('                                                                                                                        ');
    DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('                                     )                                                                                  ');
    DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('                                    order by tb_cheque_recebido_item.chri_dt_acao desc )                                ');
    DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add('      )                                                                                                                 ');
    DMChequeRecebido.fdqryRel_Cheque_Recebido.SQL.Add(' order by data_ultimo_processamento');
  end;

  DMChequeRecebido.fdqryRel_Cheque_Recebido.ParamByName('data_inicial').AsDate := pDataInicial;
  DMChequeRecebido.fdqryRel_Cheque_Recebido.ParamByName('data_final').AsDate := pDataFinal;
  DMChequeRecebido.fdqryRel_Cheque_Recebido.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMChequeRecebido.fdqryRel_Cheque_Recebido.ParamByName('chri_acao').AsString := pTipoData;

  if (pTipoData = 'E') then
    DMChequeRecebido.fdqryRel_Cheque_Recebido.ParamByName('Tipo_Data').AsString := 'E'
  else
  if (pTipoData = 'V') then
    DMChequeRecebido.fdqryRel_Cheque_Recebido.ParamByName('Tipo_Data').AsString := 'V'
  else
    DMChequeRecebido.fdqryRel_Cheque_Recebido.ParamByName('Tipo_Data').AsString := '';

  DMChequeRecebido.fdqryRel_Cheque_Recebido.Open();
end;

procedure FecharQueryRelChequeRecebido();
begin
  DMChequeRecebido.fdqryRel_Cheque_Recebido.Close;
  if (DMChequeRecebido.fdtrnsChequeRecebido.Active) then
    DMChequeRecebido.fdtrnsChequeRecebido.Commit;
end;

function VerificarExistenciaCheque(pIdCheque: Integer; pBanco, pAgencia, pConta, pNumero: string): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMChequeRecebido.fdtrnsChequeRecebido;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                ');
    Query.SQL.Add('    tb_cheque_recebido.chr_id                                         ');
    Query.SQL.Add('from tb_cheque_recebido                                               ');
    Query.SQL.Add('where                                                                 ');
    Query.SQL.Add('      (tb_cheque_recebido.chr_empresa = :chr_empresa)                 ');
    Query.SQL.Add('   and                                                                ');
    Query.SQL.Add('      (tb_cheque_recebido.chr_banco = :chr_banco)                     ');
    Query.SQL.Add('   and                                                                ');
    Query.SQL.Add('      (tb_cheque_recebido.chr_numero_agencia = :chr_agencia)          ');
    Query.SQL.Add('   and                                                                ');
    Query.SQL.Add('      (tb_cheque_recebido.chr_numero_conta = :chr_conta)              ');
    Query.SQL.Add('   and                                                                ');
    Query.SQL.Add('      (tb_cheque_recebido.chr_numero_cheque = :chr_numero_cheque)     ');
    Query.SQL.Add('   and                                                                ');
    Query.SQL.Add('      (tb_cheque_recebido.chr_id <> :chr_id)                          ');
    Query.SQL.Add('   and                                                                ');
    Query.SQL.Add('      (tb_cheque_recebido.chr_status <> ''CN'')                     ');

    Query.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('chr_banco').AsString := pBanco;
    Query.ParamByName('chr_agencia').AsString := pAgencia;
    Query.ParamByName('chr_conta').AsString := pConta;
    Query.ParamByName('chr_numero_cheque').AsString := pNumero;
    Query.ParamByName('chr_id').AsInteger := pIdCheque;
    Query.Open();
    // Se query possui registro retorna ID do cheque encontrado
    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('chr_id').AsInteger
    else
      Result := 0;
  finally
    FreeAndNil(Query);
  end;
end;

// Pesquisa por cmc7
procedure AbrirQueryPesquisaCMC7(pCMC7: string);
begin
  DMChequeRecebido.fdqryPESQUISA_CMC7.Close;
  DMChequeRecebido.fdqryPESQUISA_CMC7.ParamByName('chr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMChequeRecebido.fdqryPESQUISA_CMC7.ParamByName('chr_cmc7').AsString := pCMC7;
  DMChequeRecebido.fdqryPESQUISA_CMC7.Open();
end;

procedure FecharQueryPesquisaCMC7();
begin
  DMChequeRecebido.fdqryPESQUISA_CMC7.Close;
  if (DMChequeRecebido.fdtrnsChequeRecebido.Active) then
    DMChequeRecebido.fdtrnsChequeRecebido.Commit;
end;

function VerificarExisteChequeBorderoDigitado(pCheque: Integer): Integer;
var
  Query: TFDQuery;
  vNumeroBordero: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMChequeRecebido.fdtrnsChequeRecebido;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select first 1 coalesce(tb_bordero_deposito_cheque.bddc_bordero_deposito, 0) as Bordero ');
    Query.SQL.Add(' from tb_bordero_deposito_cheque                                                 ');
    Query.SQL.Add('   left outer join tb_bordero_deposito on (tb_bordero_deposito_cheque.bddc_empresa = tb_bordero_deposito.bdd_empresa) and (tb_bordero_deposito_cheque.bddc_bordero_deposito = tb_bordero_deposito.bdd_id) ');
    Query.SQL.Add(' where                                                                       ');
    Query.SQL.Add('       (tb_bordero_deposito_cheque.bddc_empresa = :bddc_empresa)             ');
    Query.SQL.Add('    and                                                                      ');
    Query.SQL.Add('       (tb_bordero_deposito.bdd_status = ''D'')   ');
    Query.SQL.Add('    and                                                                      ');
    Query.SQL.Add('       (tb_bordero_deposito_cheque.bddc_cheque_recebido = :bddc_cheque)      ');
    Query.ParamByName('bddc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('bddc_cheque').AsInteger := pCheque;
    Query.Open();
    if (Query.RecordCount > 0) then
      vNumeroBordero := Query.FieldByName('Bordero').AsInteger
    else
      vNumeroBordero := 0;
    Result := vNumeroBordero;
  finally
    FreeAndNil(Query);
  end;
end;

end.
