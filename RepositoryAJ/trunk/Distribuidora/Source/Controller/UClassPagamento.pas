unit UClassPagamento;

interface

uses UClassGlobal, UDMPagamento, DB, FireDAC.Comp.Client, UDMBase, SysUtils, System.StrUtils, Vcl.Forms,
     cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
     cxGrid;


Type
  TPagamento = Class
  Protected
    FPagId              : Integer;
    FPagEmpresa         : Integer;
    FPagTipo            : String;
    FPagStatus          : String;
    FPagFornecedor      : Integer;
    FPagDtEmissao       : TDate;
    FPagDtVencimento    : TDate;
    FPagDtEmissaoIni    : TDate;
    FPagDtVenctoIni     : TDate;
    FPagDtEmissaoFinal  : TDate;
    FPagDtVenctoFinal   : TDate;
    FPagDtLancamento    : TDate;
    FPagDocumento       : String;
    FPagValor           : Currency;
    FPagValorDesconto   : Currency;
    FPagValorAcrescimo  : Currency;
    FPagUsuario         : Integer;
    FPagSistema         : String;
    FPagAberto          : String;
    FPagObservacao      : String;
    FPagOrigem          : String;
    FPagIdOrigem        : Integer;
    FPagPlanoContas     : Integer;
    FPagContaDebito     : Integer;
    FPagContaCredito    : Integer;
    FPagParcela         : Integer;
    FPagNrParcelas      : Integer;
    FPagEspecieMoeda    : String;

  Published
    property PagId             : Integer read FPagId             write FPagId             ;
    property PagEmpresa        : Integer read FPagEmpresa        write FPagEmpresa        ;
    property PagTipo           : string  read FPagTipo           write FPagTipo           ;
    property PagStatus         : string  read FPagStatus         write FPagStatus         ;
    property PagFornecedor     : Integer read FPagFornecedor     write FPagFornecedor     ;
    property PagDtEmissao      : TDate   read FPagDtEmissao      write FPagDtEmissao      ;
    property PagDtVencimento   : TDate   read FPagDtVencimento   write FPagDtVencimento   ;
    property PagDtEmissaoIni   : TDate   read FPagDtEmissaoIni   write FPagDtEmissaoIni   ;
    property PagDtEmissaoFinal : TDate   read FPagDtEmissaoFinal write FPagDtEmissaoFinal ;
    property PagDtVenctoIni    : TDate   read FPagDtVenctoIni    write FPagDtVenctoIni    ;
    property PagDtVenctoFinal  : TDate   read FPagDtVenctoFinal  write FPagDtVenctoFinal  ;
    property PagDtLancamento   : TDate   read FPagDtLancamento   write FPagDtLancamento   ;
    property PagDocumento      : string  read FPagDocumento      write FPagDocumento      ;
    property PagValor          : Currency    read FPagValor          write FPagValor          ;
    property PagValorDesconto  : Currency    read FPagValorDesconto  write FPagValorDesconto  ;
    property PagValorAcrescimo : Currency    read FPagValorAcrescimo write FPagValorAcrescimo ;
    property PagUsuario        : Integer read FPagUsuario        write FPagUsuario        ;
    property PagAberto         : string  read FPagAberto         write FPagAberto         ;
    property PagObservacao     : string  read FPagObservacao     write FPagObservacao     ;
    property PagOrigem         : string  read FPagOrigem         write FPagOrigem         ;
    property PagSistema        : string  read FPagSistema        write FPagSistema         ;
    property PagIdOrigem       : Integer read FPagIdOrigem       write FPagIdOrigem       ;
    property PagPlanoContas    : Integer read FPagPlanoContas    write FPagPlanoContas    ;
    property PagContaDebito    : Integer read FPagContaDebito    write FPagContaDebito    ;
    property PagContaCredito   : Integer read FPagContaCredito   write FPagContaCredito   ;
    property PagParcela        : Integer read FPagParcela        write FPagParcela   ;
    property PagNrParcela      : Integer read FPagNrParcelas     write FPagNrParcelas  ;
    property PagEspecieMoeda   : string  read FPagEspecieMoeda   write FPagEspecieMoeda   ;
  End;

  TPagamentoItem = Class
  Protected
    FPitPagamento       : Integer;
    FPitSequencial      : Integer;
    FPitAcao            : String;
    FPitDtAcao          : TDate;
    FPitValor           : Currency;
    FPitHistorico       : String;
    FPitDtLancamento    : TDateTime;
    FPitOrigemMovimento : String;
    FPitOrigemNumero    : Integer;
    FPitUsuario         : Integer;
    FPitDtAcaoInicial   : TDate;
    FPitDtAcaoFinal     : TDate;
    FPitEspecieMoeda    : String;
  Published
    property PitPagamento     : Integer      read FPitPagamento       write FPitPagamento    ;
    property PitSequencial      : Integer    read FPitSequencial      write FPitSequencial     ;
    property PitAcao            : String     read FPitAcao            write FPitAcao           ;
    property PitDtAcao          : TDate      read FPitDtAcao          write FPitDtAcao         ;
    property PitValor           : Currency   read FPitValor           write FPitValor          ;
    property PitHistorico       : String     read FPitHistorico       write FPitHistorico      ;
    property PitDtLancamento    : TDateTime  read FPitDtLancamento    write FPitDtLancamento   ;
    property PitOrigemMovimento : String     read FPitOrigemMovimento write FPitOrigemMovimento;
    property PitOrigemNumero    : Integer    read FPitOrigemNumero    write FPitOrigemNumero   ;
    property PitUsuario         : Integer    read FPitUsuario         write FPitUsuario        ;
    property PitDtAcaoInicial   : TDate      read FPitDtAcaoInicial   write FPitDtAcaoInicial  ;
    property PitDtAcaoFinal     : TDate      read FPitDtAcaoFinal     write FPitDtAcaoFinal    ;
    property PitEspecieMoeda    : String     read FPitEspecieMoeda    write FPitEspecieMoeda      ;
  End;

  procedure AbrirQueryLista;
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pObjPagamento: TPagamento; pObjPagamentoItem: TPagamentoItem);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function IncluirPagamento(pObjPagamento: TPagamento; pTransacao: TFDTransaction) : integer;
  procedure CalcularValorPagamento(pAcao: string);
  // Movimentar Plano de Contas
  procedure LancarMovimentacaoPlanoContas();

  //Pagamento Item
  procedure AbrirQueryItem(pPagamento: Integer);
  procedure FecharQueryItem();
  procedure IncluirMovimentacaoPagamento(pPagamentoItem: TPagamentoItem; pTransacao: TFDTransaction);
  function SequencialPagItem(pPagamento: integer; pTransacao: TFDTransaction): Integer;
  procedure ExcluirPagamentoItem(pPagamento: integer; pTransacao: TFDTransaction);

  //Baixar Pagamentos
  procedure LancarBaixaPagamento(pObjPagamentoItem: TPagamentoItem; pTransacao: TFDTransaction);
  function RetornaStatusPagamento(pPagamento: Integer; pTransacao: TFDTransaction): string;
  procedure CancelarPagamentoCriado(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction);

  //Gerar Recebimentos
  procedure GerarPagamentos(pFormaPagto, pIdOrigem, pFornecedor: integer; pOrigem, pDocumento, pObservacao, pSistema, pEspecieMoedaEntrada: string; pValorTotal, pValorEntrada: Currency; pTransacao: TFDTransaction);
  procedure ExcluirPagamentosGerados(pOrigem: string; pIdOrigem: Integer;
                                     pTransacao: TFDTransaction;
                                     pDocumento: string = '';
                                     pFornecedor: Integer = 0);

  //Relatórios
  procedure AbrirQueryRelPgtoSintetico(pStatus, pSistema, pFornecedor, pTipoData: string; pDataInicial, pDataFinal: TDate);
  procedure FecharQueryRelPgtoSintetico;
  procedure AbrirQueryRelPgtoAnalitico(pStatus, psistema, pFornecedor, pTipoData, pQuebra: string; pDataInicial, pDataFinal: TDate);
  procedure FecharQueryRelPgtoAnalitico;
  procedure AbrirQueryComprovante(IdPagamento : Integer);
  procedure FecharQueryComprovante;

  procedure AbrirQueryRelPgtoSinteticoME(pStatus, pSistema, pFornecedor, pTipoData, pEmpresa, pStatusEmpresa: string; pDataInicial, pDataFinal: TDate);
  procedure AbrirQueryRelPgtoAnaliticoME(pStatus, psistema, pFornecedor, pTipoData, pQuebra, pEmpresa, pStatusEmpresa: string; pDataInicial, pDataFinal: TDate);

  // Replicar Pagamentos
  procedure ReplicarPagamentos(pTransacao: TFDTransaction);
  procedure LancarPlanoContasReplicas(pTransacao: TFDTransaction);

  //Pagamento Item
  procedure AbrirQueryReplicados();
  procedure FecharQueryReplicados();

  function VerificarDuplicidadePagamento(pAcao, pDocumento, pParcela: string; pFornecedor: Integer): Integer;

  procedure IncluirBorderoPagamento(pRegistros: TCxGridDBTableView);
  function StatusAtualPagamento(pPagamento: Integer; pTransacao: TFDTransaction): String;

  // Configuração da impressão dos itens de borderô
  procedure AbrirQueryConf();
  procedure IniciarCadastroConf();
  procedure FinalizarCadastroConf(Botao: string);

  procedure GerarVariosPagamentos(pTransacao: TFDTransaction);
  function VerificarExisteFinanceiroPagoPedido(pPedido: Integer; pTransacao: TFDTransaction; pStatus: string = ''): Boolean;

  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;
    QryAnteriorConf, QryNovoConf: TFDQuery;
    vAcaoConf, vDescRecebimento: string;
    SqlPadrao: String;
    vTransacaoPagamentoAtual: TFDTransaction = nil;
    vUsaTransacaoExternaPagamento: Boolean = False;

implementation

uses UClassFornecedor, UClassAuditoria, UClassFormaPagto, UClassMovimentoConta, UDMBorderoPagamento, UClassBorderoPagamento, UManBorderoPagamento;

procedure AbrirQueryLista;
begin
  DMPagamento.fdqryLISTA_PAGAMENTO.ParamByName('pag_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPagamento.fdqryLISTA_PAGAMENTO.ParamByName('pag_dt_emissao').AsDate := getDate;
  DMPagamento.fdqryLISTA_PAGAMENTO.Open();
end;

procedure FecharQueryLista;
begin
  DMPagamento.fdqryLISTA_PAGAMENTO.Close;
  if (DMPagamento.fdtrnsPagamento.Active) then
    DMPagamento.fdtrnsPagamento.Commit;
end;

procedure FiltrarQuery(pObjPagamento: TPagamento; pObjPagamentoItem: TPagamentoItem);
begin
  if (SqlPadrao = EmptyStr) then
    SqlPadrao := TGlobal.GetInstance.RetornarCorpoSqlNovo(DMPagamento.fdqryLISTA_PAGAMENTO);

  DMPagamento.fdqryLISTA_PAGAMENTO.SQL.Clear;
  DMPagamento.fdqryLISTA_PAGAMENTO.SQL.Add(SqlPadrao);


  DMPagamento.fdqryLISTA_PAGAMENTO.SQL.Add(' where ( tb_pagamento.pag_empresa = :pag_empresa) ');

  if (pObjPagamento.PagDocumento <> EmptyStr) then
    DMPagamento.fdqryLISTA_PAGAMENTO.SQL.Add(' and ( tb_pagamento.pag_documento = ''' + pObjPagamento.PagDocumento + ''')' );

  if (pObjPagamento.PagFornecedor > 0) then
    DMPagamento.fdqryLISTA_PAGAMENTO.SQL.Add(' and ( tb_pagamento.pag_fornecedor = ' + IntToStr(pObjPagamento.PagFornecedor) + ')' );

  if (pObjPagamento.PagStatus = 'AB') then
    DMPagamento.fdqryLISTA_PAGAMENTO.SQL.Add(' and ( tb_pagamento.pag_aberto = ''S'')' )
  else
  if (pObjPagamento.PagStatus <> 'TODOS') then
    DMPagamento.fdqryLISTA_PAGAMENTO.SQL.Add(' and ( tb_pagamento.pag_status = ''' + pObjPagamento.PagStatus + ''')' );

  if (pObjPagamento.PagTipo <> 'TODOS') then
    DMPagamento.fdqryLISTA_PAGAMENTO.SQL.Add(' and ( tb_pagamento.pag_tipo = ''' + pObjPagamento.PagTipo + ''')' );

  if (pObjPagamento.PagOrigem <> 'TODOS') then
    DMPagamento.fdqryLISTA_PAGAMENTO.SQL.Add(' and ( tb_pagamento.pag_origem = ''' + pObjPagamento.PagOrigem + ''')' );

  if (pObjPagamento.PagIdOrigem  > 0) then
    DMPagamento.fdqryLISTA_PAGAMENTO.SQL.Add(' and ( tb_pagamento.pag_id_origem = ' + IntToStr(pObjPagamento.PagIdOrigem) + ')' );

  if (pObjPagamento.PagDtEmissaoIni  > 0) then
    DMPagamento.fdqryLISTA_PAGAMENTO.SQL.Add(' and ( tb_pagamento.pag_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pObjPagamento.PagDtEmissaoIni) + ' and ' + TGlobal.GetInstance.DataSQL(pObjPagamento.PagDtEmissaoFinal) + ')' );

  if (pObjPagamento.PagDtVenctoIni  > 0) then
    DMPagamento.fdqryLISTA_PAGAMENTO.SQL.Add(' and ( tb_pagamento.pag_dt_vencimento between ' + TGlobal.GetInstance.DataSQL(pObjPagamento.PagDtVenctoIni) + ' and ' + TGlobal.GetInstance.DataSQL(pObjPagamento.PagDtVenctoFinal) + ')' );

  if (pObjPagamentoItem.PitDtAcaoInicial  > 0) then
  begin
    DMPagamento.fdqryLISTA_PAGAMENTO.SQL.Add(' and ( tb_pagamento.pag_id in (select                                                                                                                                                                                       ' );
    DMPagamento.fdqryLISTA_PAGAMENTO.SQL.Add('                                   tb_pagamento_item.pit_pagamento                                                                                                                                                          ' );
    DMPagamento.fdqryLISTA_PAGAMENTO.SQL.Add('                               from tb_pagamento_item                                                                                                                                                                       ' );
    DMPagamento.fdqryLISTA_PAGAMENTO.SQL.Add('                               where                                                                                                                                                                                        ' );
    DMPagamento.fdqryLISTA_PAGAMENTO.SQL.Add('                                   (tb_pagamento_item.pit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
    DMPagamento.fdqryLISTA_PAGAMENTO.SQL.Add('                                   and                                                                                                                                                                                      ' );
    DMPagamento.fdqryLISTA_PAGAMENTO.SQL.Add('                                   (tb_pagamento_item.pit_dt_acao between ' + TGlobal.GetInstance.DataSQL(pObjPagamentoItem.PitDtAcaoInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pObjPagamentoItem.PitDtAcaoFinal) + ')' );
    DMPagamento.fdqryLISTA_PAGAMENTO.SQL.Add('                                   and                                                                                                                                                                                      ' );
    DMPagamento.fdqryLISTA_PAGAMENTO.SQL.Add('                                   (tb_pagamento_item.pit_acao = ''PG'')                                                                                                                                                    ' );
    DMPagamento.fdqryLISTA_PAGAMENTO.SQL.Add('                                   and                                                                                                                                                                                      ' );
    DMPagamento.fdqryLISTA_PAGAMENTO.SQL.Add('                                   (tb_pagamento_item.pit_pagamento = tb_pagamento.pag_id)))                                                                                                                                ' );
  end;

  DMPagamento.fdqryLISTA_PAGAMENTO.SQL.Add(' order by tb_pagamento.pag_id desc');

  DMPagamento.fdqryLISTA_PAGAMENTO.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');
  DMPagamento.fdqryLISTA_PAGAMENTO.ParamByName('pag_empresa').AsInteger := TGlobal.GetInstance.EmpId;

  DMPagamento.fdqryLISTA_PAGAMENTO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
var
  vTransacao: TFDTransaction;
begin
  if Assigned(vTransacaoPagamentoAtual) then
    vTransacao := vTransacaoPagamentoAtual
  else
    vTransacao := DMPagamento.fdtrnsPagamento;

  DMPagamento.fdqryTB_PAGAMENTO.Transaction := vTransacao;
  DMPagamento.fdqryLISTA_PAG_ITEM.Transaction := vTransacao;
  DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOS.Transaction := vTransacao;

  DMPagamento.fdqryTB_PAGAMENTO.Close;
  DMPagamento.fdqryTB_PAGAMENTO.ParamByName('pag_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPagamento.fdqryTB_PAGAMENTO.ParamByName('pag_id').AsInteger := pAbertura.pInteger01;
  DMPagamento.fdqryTB_PAGAMENTO.Open;

  UClassPagamento.AbrirQueryItem(DMPagamento.fdqryTB_PAGAMENTOPAG_ID.AsInteger);
  UClassPagamento.AbrirQueryReplicados();
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  ObjPagamentoItem: TPagamentoItem;
  vPagID, vPagDoc: string;
  vTransacao: TFDTransaction;
begin
  if Assigned(vTransacaoPagamentoAtual) then
    vTransacao := vTransacaoPagamentoAtual
  else
    vTransacao := DMPagamento.fdtrnsPagamento;

  if (Botao = 'CON') then
  begin
    vPagID   := DMPagamento.fdqryTB_PAGAMENTOPAG_ID.AsString;
    vPagDoc := 'DOC: ' + DMPagamento.fdqryTB_PAGAMENTOPAG_DOCUMENTO.AsString;

    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMPagamento.fdqryTB_PAGAMENTO.State in [dsEdit, dsInsert]) then
        DMPagamento.fdqryTB_PAGAMENTO.Post;

      if (DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOS.State in [dsEdit, dsInsert]) then
        DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOS.Post;

      // Se NÃO veio de outra tela, pode confirmar aqui.
      // Se veio do Pedido de Compra, não comita aqui.
      if (not vUsaTransacaoExternaPagamento) and vTransacao.Active then
        vTransacao.CommitRetaining;

      if (Acao = 'I') then
      begin
        ObjPagamentoItem := TPagamentoItem.Create;
        try
          ObjPagamentoItem.PitPagamento       := DMPagamento.fdqryTB_PAGAMENTOPAG_ID.AsInteger;
          ObjPagamentoItem.PitAcao            := 'IN';
          ObjPagamentoItem.PitDtAcao          := getDate;
          ObjPagamentoItem.PitValor           := DMPagamento.fdqryTB_PAGAMENTOPAG_VALOR.AsFloat;
          ObjPagamentoItem.PitHistorico       := 'INCLUSAO MANUAL DO PAGAMENTO';
          ObjPagamentoItem.PitDtLancamento    := getNow();
          ObjPagamentoItem.PitOrigemMovimento := DMPagamento.fdqryTB_PAGAMENTOPAG_ORIGEM.AsString;

          if DMPagamento.fdqryTB_PAGAMENTOPAG_ID_ORIGEM.AsInteger > 0 then
            ObjPagamentoItem.PitOrigemNumero := DMPagamento.fdqryTB_PAGAMENTOPAG_ID_ORIGEM.AsInteger
          else
            ObjPagamentoItem.PitOrigemNumero := DMPagamento.fdqryTB_PAGAMENTOPAG_ID.AsInteger;

          ObjPagamentoItem.PitUsuario := TGlobal.GetInstance.UsuId;
          ObjPagamentoItem.PitEspecieMoeda := '';

          // Usa a MESMA transação do pagamento
          UClassPagamento.IncluirMovimentacaoPagamento(ObjPagamentoItem, vTransacao);
        finally
          FreeAndNil(ObjPagamentoItem);
        end;
      end;

      if (Acao <> 'V') and (DMPagamento.fdqryTB_PAGAMENTOPAG_ORIGEM.AsString = 'MANUAL') then
      begin
        UClassPagamento.LancarMovimentacaoPlanoContas();
        UClassPagamento.LancarPlanoContasReplicas(vTransacao);
      end;
    end
    else if (Acao = 'E') then
    begin
      UClassPagamento.ExcluirPagamentoItem(DMPagamento.fdqryTB_PAGAMENTOPAG_ID.AsInteger, vTransacao);
      UClassMovimentoConta.ExcluirMovimentacaoConta('PAG', DMPagamento.fdqryTB_PAGAMENTOPAG_ID.AsInteger, vTransacao);
      DMPagamento.fdqryTB_PAGAMENTO.Delete;
    end
    else if (Acao = 'C') then
    begin
      ObjPagamentoItem := TPagamentoItem.Create;
      try
        ObjPagamentoItem.PitPagamento       := DMPagamento.fdqryTB_PAGAMENTOPAG_ID.AsInteger;
        ObjPagamentoItem.PitAcao            := 'CN';
        ObjPagamentoItem.PitDtAcao          := getDate;
        ObjPagamentoItem.PitValor           := 0;
        ObjPagamentoItem.PitHistorico       := 'CANCELAMENTO MANUAL DO PAGAMENTO';
        ObjPagamentoItem.PitDtLancamento    := getNow();
        ObjPagamentoItem.PitOrigemMovimento := 'MANUAL';
        ObjPagamentoItem.PitOrigemNumero    := DMPagamento.fdqryTB_PAGAMENTOPAG_ID.AsInteger;
        ObjPagamentoItem.PitUsuario         := TGlobal.GetInstance.UsuId;
        ObjPagamentoItem.PitEspecieMoeda    := '';

        UClassPagamento.IncluirMovimentacaoPagamento(ObjPagamentoItem, vTransacao);
      finally
        FreeAndNil(ObjPagamentoItem);
      end;

      DMPagamento.fdqryTB_PAGAMENTO.Edit;
      DMPagamento.fdqryTB_PAGAMENTOPAG_STATUS.AsString := 'CN';
      DMPagamento.fdqryTB_PAGAMENTOPAG_ABERTO.AsString := 'N';

      if (DMPagamento.fdqryTB_PAGAMENTO.State in [dsEdit, dsInsert]) then
        DMPagamento.fdqryTB_PAGAMENTO.Post;
    end;

    if (Acao <> 'V') then
    begin
      QryNovo := DMPagamento.fdqryTB_PAGAMENTO;

      UClassAuditoria.AuditarQuery(
        'TB_PAGAMENTO',
        'PAGAMENTOS',
        vPagID,
        vPagDoc,
        Acao,
        getNow,
        QryAnterior,
        QryNovo,
        vTransacao,
        TGlobal.GetInstance.UsuId
      );
    end;

    if (not vUsaTransacaoExternaPagamento) and vTransacao.Active then
      vTransacao.Commit;
  end;

  if (Botao = 'CAN') then
  begin
    if (DMPagamento.fdqryTB_PAGAMENTO.State in [dsEdit, dsInsert]) then
      DMPagamento.fdqryTB_PAGAMENTO.Cancel;

    if (DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOS.State in [dsEdit, dsInsert]) then
      DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOS.Cancel;

    if (not vUsaTransacaoExternaPagamento) and vTransacao.Active then
      vTransacao.Rollback;
  end;

  DMPagamento.fdqryTB_PAGAMENTO.Close;
  UClassPagamento.FecharQueryItem;
  UClassPagamento.FecharQueryReplicados;
  UClassAuditoria.FecharQueryAuditoriaRegistro;
  DMPagamento.fdqryPAGAMENTO_CONFIG.Close;

  vTransacaoPagamentoAtual := nil;
  vUsaTransacaoExternaPagamento := False;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
var
  vTransacao: TFDTransaction;
begin
  if Assigned(pAbertura.pTransacao) then
  begin
    vTransacao := pAbertura.pTransacao;
    vUsaTransacaoExternaPagamento := True;
  end
  else
  begin
    vTransacao := DMPagamento.fdtrnsPagamento;
    vUsaTransacaoExternaPagamento := False;
  end;

  vTransacaoPagamentoAtual := vTransacao;

  DMPagamento.fdqryTB_PAGAMENTO.Transaction := vTransacao;
  DMPagamento.fdqryLISTA_PAG_ITEM.Transaction := vTransacao;
  DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOS.Transaction := vTransacao;

  if not vTransacao.Active then
    vTransacao.StartTransaction;

  DMPagamento.fdqryTB_PAGAMENTO.Close;

  if (Acao = 'I') then
  begin
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    DMPagamento.fdqryTB_PAGAMENTO.Transaction := vTransacao;
    DMPagamento.fdqryLISTA_PAG_ITEM.Transaction := vTransacao;
    DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOS.Transaction := vTransacao;

    DMPagamento.fdqryTB_PAGAMENTO.Insert;

    DMPagamento.fdqryTB_PAGAMENTOPAG_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMPagamento.fdqryTB_PAGAMENTOPAG_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_PAGAMENTO');

    DMPagamento.fdqryTB_PAGAMENTOPAG_TIPO.AsString := 'DP';

    if (pAbertura.pInteger02 > 0) then
      DMPagamento.fdqryTB_PAGAMENTOPAG_FORNECEDOR.AsInteger := pAbertura.pInteger02;

    if (pAbertura.pString01 <> EmptyStr) then
    begin
      if (pAbertura.pString01 = 'NF.REC') then
        DMPagamento.fdqryTB_PAGAMENTOPAG_SISTEMA.AsString := 'S';

      DMPagamento.fdqryTB_PAGAMENTOPAG_ORIGEM.AsString := pAbertura.pString01;
      DMPagamento.fdqryTB_PAGAMENTOPAG_ID_ORIGEM.AsInteger := pAbertura.pInteger03;
    end
    else
    begin
      DMPagamento.fdqryTB_PAGAMENTOPAG_ORIGEM.AsString := 'MANUAL';
      DMPagamento.fdqryTB_PAGAMENTOPAG_NR_PARCELAS.AsInteger := 1;
      DMPagamento.fdqryTB_PAGAMENTOPAG_PARCELA.AsInteger := 1;
    end;

    DMPagamento.fdqryTB_PAGAMENTOPAG_STATUS.AsString := 'AB';
    DMPagamento.fdqryTB_PAGAMENTOPAG_ABERTO.AsString := 'S';
    DMPagamento.fdqryTB_PAGAMENTOPAG_DT_LANCAMENTO.AsDateTime := getNow;
    DMPagamento.fdqryTB_PAGAMENTOPAG_DT_EMISSAO.AsDateTime := getDate;
    DMPagamento.fdqryTB_PAGAMENTOPAG_DT_VENCIMENTO.AsDateTime := getDate;
    DMPagamento.fdqryTB_PAGAMENTOPAG_VALOR.AsFloat := 0;
    DMPagamento.fdqryTB_PAGAMENTOPAG_VALOR_DESCONTO.AsFloat := 0;
    DMPagamento.fdqryTB_PAGAMENTOPAG_VALOR_ACRESCIMO.AsFloat := 0;

    if (TGlobal.GetInstance.EmpcPagCaixa > 0) then
      DMPagamento.fdqryTB_PAGAMENTOPAG_CAIXA.AsInteger := TGlobal.GetInstance.EmpcPagCaixa;

    if (pAbertura.pInteger04 > 0) then
      DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_DEBITO.AsInteger := pAbertura.pInteger04;

    if (pAbertura.pInteger05 > 0) then
      DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_CREDITO.AsInteger := pAbertura.pInteger05;

    if (pAbertura.pCurrency01 > 0) then
      DMPagamento.fdqryTB_PAGAMENTOPAG_VALOR.AsFloat := pAbertura.pCurrency01;

  end;

  if (Acao = 'A') then
  begin
    AbrirQuery(pAbertura);

    DMPagamento.fdqryTB_PAGAMENTO.Transaction := vTransacao;
    DMPagamento.fdqryTB_PAGAMENTO.Edit;

    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := vTransacao;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMPagamento.fdqryTB_PAGAMENTO.SQL.Text;
    QryAnterior.ParamByName('pag_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('pag_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;

  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    AbrirQuery(pAbertura);

    DMPagamento.fdqryTB_PAGAMENTO.Transaction := vTransacao;
    DMPagamento.fdqryLISTA_PAG_ITEM.Transaction := vTransacao;
    DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOS.Transaction := vTransacao;
  end;
end;

function IncluirPagamento(pObjPagamento: TPagamento; pTransacao: TFDTransaction) : integer;
var
  Query: TFDQuery;
  objPagamentoItem: TPagamentoItem;
  vPagamentoId: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_PAGAMENTO (PAG_ID,                ');
    Query.SQL.Add('                             PAG_EMPRESA,           ');
    Query.SQL.Add('                             PAG_TIPO,              ');
    Query.SQL.Add('                             PAG_STATUS,            ');
    Query.SQL.Add('                             PAG_FORNECEDOR,        ');
    Query.SQL.Add('                             PAG_DT_EMISSAO,        ');
    Query.SQL.Add('                             PAG_DT_VENCIMENTO,     ');
    Query.SQL.Add('                             PAG_DT_LANCAMENTO,     ');
    Query.SQL.Add('                             PAG_DOCUMENTO,         ');
    Query.SQL.Add('                             PAG_VALOR,             ');
    Query.SQL.Add('                             PAG_VALOR_DESCONTO,    ');
    Query.SQL.Add('                             PAG_VALOR_ACRESCIMO,   ');
    Query.SQL.Add('                             PAG_USUARIO,           ');
    Query.SQL.Add('                             PAG_ABERTO,            ');
    Query.SQL.Add('                             PAG_SELECIONADO,       ');
    Query.SQL.Add('                             PAG_OBSERVACAO,        ');
    Query.SQL.Add('                             PAG_SISTEMA,           ');
    Query.SQL.Add('                             PAG_PLANO_CONTAS,      ');
    Query.SQL.Add('                             PAG_CONTA_DEBITO,      ');
    Query.SQL.Add('                             PAG_CONTA_CREDITO,     ');
    Query.SQL.Add('                             PAG_PARCELA,           ');
    Query.SQL.Add('                             PAG_NR_PARCELAS,       ');
    Query.SQL.Add('                             PAG_ORIGEM,            ');
    Query.SQL.Add('                             PAG_ID_ORIGEM)         ');
    Query.SQL.Add('                    values (:PAG_ID,                ');
    Query.SQL.Add('                            :PAG_EMPRESA,           ');
    Query.SQL.Add('                            :PAG_TIPO,              ');
    Query.SQL.Add('                            :PAG_STATUS,            ');
    Query.SQL.Add('                            :PAG_FORNECEDOR,        ');
    Query.SQL.Add('                            :PAG_DT_EMISSAO,        ');
    Query.SQL.Add('                            :PAG_DT_VENCIMENTO,     ');
    Query.SQL.Add('                            :PAG_DT_LANCAMENTO,     ');
    Query.SQL.Add('                            :PAG_DOCUMENTO,         ');
    Query.SQL.Add('                            :PAG_VALOR,             ');
    Query.SQL.Add('                            :PAG_VALOR_DESCONTO,    ');
    Query.SQL.Add('                            :PAG_VALOR_ACRESCIMO,   ');
    Query.SQL.Add('                            :PAG_USUARIO,           ');
    Query.SQL.Add('                            :PAG_ABERTO,            ');
    Query.SQL.Add('                            :PAG_SELECIONADO,       ');
    Query.SQL.Add('                            :PAG_OBSERVACAO,        ');
    Query.SQL.Add('                            :PAG_SISTEMA,           ');
    Query.SQL.Add('                            :PAG_PLANO_CONTAS,      ');
    Query.SQL.Add('                            :PAG_CONTA_DEBITO,      ');
    Query.SQL.Add('                            :PAG_CONTA_CREDITO,     ');
    Query.SQL.Add('                            :PAG_PARCELA,           ');
    Query.SQL.Add('                            :PAG_NR_PARCELAS,       ');
    Query.SQL.Add('                            :PAG_ORIGEM,            ');
    Query.SQL.Add('                            :PAG_ID_ORIGEM)         ');

    // Prencher Parametros
    vPagamentoId := TGlobal.GetInstance.proximoID('TB_PAGAMENTO');
    Query.ParamByName('PAG_EMPRESA').AsInteger        := TGlobal.GetInstance.EmpId;
    Query.ParamByName('PAG_ID').AsInteger             := vPagamentoId;
    Query.ParamByName('PAG_TIPO').AsString            := pObjPagamento.PagTipo;
    Query.ParamByName('PAG_STATUS').AsString          := pObjPagamento.PagStatus;
    Query.ParamByName('PAG_FORNECEDOR').AsInteger        := pObjPagamento.PagFornecedor;
    Query.ParamByName('PAG_DT_EMISSAO').AsDate        := pObjPagamento.PagDtEmissao;
    Query.ParamByName('PAG_DT_VENCIMENTO').AsDate     := pObjPagamento.PagDtVencimento;
    Query.ParamByName('PAG_DT_LANCAMENTO').AsDateTime := pObjPagamento.PagDtLancamento;
    Query.ParamByName('PAG_DOCUMENTO').AsString       := pObjPagamento.PagDocumento;
    Query.ParamByName('PAG_VALOR').AsFloat            := pObjPagamento.PagValor;
    Query.ParamByName('PAG_VALOR_DESCONTO').AsFloat   := pObjPagamento.PagValorDesconto;
    Query.ParamByName('PAG_VALOR_ACRESCIMO').AsFloat  := pObjPagamento.PagValorAcrescimo;
    Query.ParamByName('PAG_USUARIO').AsInteger        := pObjPagamento.PagUsuario;
    Query.ParamByName('PAG_ABERTO').AsString          := pObjPagamento.PagAberto;
    Query.ParamByName('PAG_SELECIONADO').AsString     := 'N';
    Query.ParamByName('PAG_OBSERVACAO').AsString      := pObjPagamento.PagObservacao;
    Query.ParamByName('PAG_ORIGEM').AsString          := pObjPagamento.PagOrigem;
    Query.ParamByName('PAG_ID_ORIGEM').AsInteger      := pObjPagamento.PagIdOrigem;
    Query.ParamByName('PAG_SISTEMA').AsString         := pObjPagamento.PagSistema;

    if (pObjPagamento.PagParcela > 0) then
      Query.ParamByName('PAG_PARCELA').AsInteger  := pObjPagamento.PagParcela;

    if (pObjPagamento.PagNrParcela > 0) then
      Query.ParamByName('PAG_NR_PARCELAS').AsInteger  := pObjPagamento.PagNrParcela;

    if (pObjPagamento.PagPlanoContas > 0) then
      Query.ParamByName('PAG_PLANO_CONTAS').AsInteger  := pObjPagamento.PagPlanoContas;

    if (pObjPagamento.PagContaDebito > 0) then
      Query.ParamByName('PAG_CONTA_DEBITO').AsInteger  := pObjPagamento.PagContaDebito;

    if (pObjPagamento.PagContaCredito > 0) then
      Query.ParamByName('PAG_CONTA_CREDITO').AsInteger  := pObjPagamento.PagContaCredito;

    Query.ExecSQL;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  // Incluir Movimentação Pagamento
  objPagamentoItem := TPagamentoItem.Create;
  try
    objPagamentoItem.PitPagamento       := vPagamentoId;
    objPagamentoItem.PitAcao            := 'IN';
    objPagamentoItem.PitDtAcao          := pObjPagamento.PagDtEmissao;
    objPagamentoItem.PitValor           := pObjPagamento.PagValor;
    objPagamentoItem.PitHistorico       := pObjPagamento.PagObservacao;
    objPagamentoItem.PitDtLancamento    := pObjPagamento.PagDtLancamento;
    objPagamentoItem.PitOrigemMovimento := pObjPagamento.PagOrigem;
    objPagamentoItem.PitOrigemNumero    := pObjPagamento.PagIdOrigem;
    objPagamentoItem.PitUsuario         := pObjPagamento.PagUsuario;
    objPagamentoItem.PitEspecieMoeda    := pObjPagamento.PagEspecieMoeda;
    //UClassPagamento.IncluirMovimentacaoPagamento(objPagamentoItem, pTransacao);
  finally
    FreeAndNil(objPagamentoItem);
  end;
  Result := vPagamentoId;
end;

procedure CalcularValorPagamento(pAcao: string);
begin
  DMPagamento.fdqryTB_PAGAMENTOCalcFields(DMPagamento.fdqryTB_PAGAMENTO);

  if (pAcao = 'A') or (pAcao = 'I') then
  begin
    DMPagamento.fdqryTB_PAGAMENTOPAG_VALOR_MULTA.AsCurrency := DMPagamento.fdqryTB_PAGAMENTOFC_VALOR_MULTA.AsCurrency;
    if (pAcao = 'A') then
    DMPagamento.fdqryTB_PAGAMENTO.Refresh;
  end;

  DMPagamento.fdqryTB_PAGAMENTO.Edit;

//  DMPagamento.fdqryTB_PAGAMENTOFC_VALOR_TOTAL_CONTAS.AsCurrency :=
//    UClassPagamento.RetornarTotalPlanoContas(DMPagamento.fdqryTB_PAGAMENTOPAG_EMPRESA.AsInteger,
//                                             DMPagamento.fdqryTB_PAGAMENTOPAG_ID.AsInteger);
end;

// Pagamento Item
procedure AbrirQueryItem(pPagamento: Integer);
begin
  DMPagamento.fdqryLISTA_PAG_ITEM.Close;
  DMPagamento.fdqryLISTA_PAG_ITEM.ParamByName('pit_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPagamento.fdqryLISTA_PAG_ITEM.ParamByName('pit_pagamento').AsInteger := pPagamento;
  DMPagamento.fdqryLISTA_PAG_ITEM.Open();
end;

procedure FecharQueryItem();
begin
  DMPagamento.fdqryLISTA_PAG_ITEM.Close;

  // Não comitar aqui.
  // Quem controla a transação é o FinalizarCadastro ou a tela de origem.
end;

procedure IncluirMovimentacaoPagamento(pPagamentoItem: TPagamentoItem; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('insert into TB_PAGAMENTO_ITEM (PIT_EMPRESA,            ');
    Query.SQL.Add('                                 PIT_PAGAMENTO,        ');
    Query.SQL.Add('                                 PIT_SEQUENCIAL,         ');
    Query.SQL.Add('                                 PIT_ACAO,               ');
    Query.SQL.Add('                                 PIT_DT_ACAO,            ');
    Query.SQL.Add('                                 PIT_VALOR,              ');
    Query.SQL.Add('                                 PIT_HISTORICO,          ');
    Query.SQL.Add('                                 PIT_DT_LANCAMENTO,      ');
    Query.SQL.Add('                                 PIT_ORIGEM_MOVIMENTO,   ');
    Query.SQL.Add('                                 PIT_ORIGEM_NUMERO,      ');
    Query.SQL.Add('                                 PIT_ESPECIE_MOEDA,      ');
    Query.SQL.Add('                                 PIT_USUARIO)            ');
    Query.SQL.Add('                        values (:PIT_EMPRESA,            ');
    Query.SQL.Add('                                :PIT_PAGAMENTO,        ');
    Query.SQL.Add('                                :PIT_SEQUENCIAL,         ');
    Query.SQL.Add('                                :PIT_ACAO,               ');
    Query.SQL.Add('                                :PIT_DT_ACAO,            ');
    Query.SQL.Add('                                :PIT_VALOR,              ');
    Query.SQL.Add('                                :PIT_HISTORICO,          ');
    Query.SQL.Add('                                :PIT_DT_LANCAMENTO,      ');
    Query.SQL.Add('                                :PIT_ORIGEM_MOVIMENTO,   ');
    Query.SQL.Add('                                :PIT_ORIGEM_NUMERO,      ');
    Query.SQL.Add('                                :PIT_ESPECIE_MOEDA,      ');
    Query.SQL.Add('                                :PIT_USUARIO)            ');
    // Prencher Parametros
    Query.ParamByName('PIT_EMPRESA').AsInteger         := TGlobal.GetInstance.EmpId;
    Query.ParamByName('PIT_PAGAMENTO').AsInteger       := pPagamentoItem.PitPagamento;
    Query.ParamByName('PIT_SEQUENCIAL').AsInteger      := UClassPagamento.SequencialPagItem(pPagamentoItem.PitPagamento, pTransacao);
    Query.ParamByName('PIT_ACAO').AsString             := pPagamentoItem.PitAcao;
    Query.ParamByName('PIT_DT_ACAO').AsDate            := pPagamentoItem.PitDtAcao;
    Query.ParamByName('PIT_VALOR').AsFloat             := pPagamentoItem.PitValor;
    Query.ParamByName('PIT_HISTORICO').AsString        := pPagamentoItem.PitHistorico;
    Query.ParamByName('PIT_DT_LANCAMENTO').AsDateTime  := pPagamentoItem.PitDtLancamento;
    Query.ParamByName('PIT_ORIGEM_MOVIMENTO').AsString := pPagamentoItem.PitOrigemMovimento;
    Query.ParamByName('PIT_ORIGEM_NUMERO').AsInteger   := pPagamentoItem.PitOrigemNumero;
    Query.ParamByName('PIT_ESPECIE_MOEDA').AsString    := pPagamentoItem.PitEspecieMoeda;
    Query.ParamByName('PIT_USUARIO').AsInteger         := pPagamentoItem.PitUsuario;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function SequencialPagItem(pPagamento: integer; pTransacao: TFDTransaction): Integer;
var
  Query: TFDQuery;
  proximo_id: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection  := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_pagamento_item.pit_sequencial), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_pagamento_item                                                   ');
    Query.SQL.Add('where                                                                      ');
    Query.SQL.Add('  (tb_pagamento_item.pit_empresa = :pit_empresa) and                     ');
    Query.SQL.Add('  (tb_pagamento_item.pit_pagamento = :pit_pagamento)                 ');
    Query.ParamByName('pit_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pit_pagamento').AsInteger := pPagamento;
    Query.Open;
    proximo_id := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := proximo_id;
end;

procedure ExcluirPagamentoItem(pPagamento: integer; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from tb_pagamento_item            ');
    Query.SQL.Add(' where (pit_empresa = :pit_empresa) and     ');
    Query.SQL.Add('      (pit_pagamento = :pit_pagamento)  ');

    Query.ParamByName('pit_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pit_pagamento').AsInteger := pPagamento;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

// Baixar pagamentos
procedure LancarBaixaPagamento(pObjPagamentoItem: TPagamentoItem; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
  situacao: string;
begin
  // Inserir Pagamento Ítem
  UClassPagamento.IncluirMovimentacaoPagamento(pObjPagamentoItem, pTransacao);
  // Buscar situação atual do documento após lancada a baixa
  situacao := UClassPagamento.RetornaStatusPagamento(pObjPagamentoItem.PitPagamento, pTransacao);
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update tb_pagamento                           ');
    Query.SQL.Add('set tb_pagamento.pag_status = :pag_status, ');
    Query.SQL.Add('    tb_pagamento.pag_aberto = :pag_aberto      ');
    Query.SQL.Add('where                                            ');
    Query.SQL.Add('  (tb_pagamento.pag_empresa = :pag_empresa)    ');
    Query.SQL.Add('  and (tb_pagamento.pag_id = :pag_id)          ');
    Query.ParamByName('pag_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pag_id').AsInteger := pObjPagamentoItem.PitPagamento;
    Query.ParamByName('pag_status').AsString := situacao;
    if (situacao = 'BX') then
      Query.ParamByName('pag_aberto').AsString := 'N'
    else
      Query.ParamByName('pag_aberto').AsString := 'S';
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function RetornaStatusPagamento(pPagamento: Integer; pTransacao: TFDTransaction): string;
var
  Query: TFDQuery;
  situacao: string;
begin
  situacao := 'AB';
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select ');
    Query.SQL.Add('  (select coalesce(valor_aberto, 0) from sp_pagamento_aberto(tb_pagamento.pag_empresa, tb_pagamento.pag_id, current_date)) as valor_aberto, ');
    Query.SQL.Add('  (coalesce(tb_pagamento.pag_valor, 0) - coalesce(tb_pagamento.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acrescimo, 0)) as valor_documento ');
    Query.SQL.Add('from tb_pagamento ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  (tb_pagamento.pag_empresa = :pag_empresa) and ');
    Query.SQL.Add('  (tb_pagamento.pag_id = :pag_id) ');
    Query.ParamByName('pag_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pag_id').AsInteger := pPagamento;
    Query.Open;
    Query.FetchAll;
    if (Query.RecordCount > 0) then
    begin
      if (Query.FieldByName('valor_aberto').AsFloat = Query.FieldByName('valor_documento').AsFloat) then
      begin
        situacao := 'AB';
      end
      else
      if (Query.FieldByName('valor_aberto').AsFloat <= 0) then
      begin
        situacao := 'BX';
      end
      else
      if ((Query.FieldByName('valor_aberto').AsFloat > 0) and (Query.FieldByName('valor_aberto').AsFloat < Query.FieldByName('valor_documento').AsFloat)) then
      begin
        situacao := 'PB';
      end;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := situacao;
end;

procedure CancelarPagamentoCriado(pOrigem: string; pIdOrigem: Integer; pTransacao: TFDTransaction);
var
  QueryDocumentos, Query: TFDQuery;
  objPagamentoItem: TPagamentoItem;
begin
  // PRIMEIRO - SELECIONAR OS DOCUMENTOS QUE FORAM GERADOS
  try
  QueryDocumentos := TFDQuery.Create(nil);
  try
    QueryDocumentos.Connection := DMBase.fdconBase;
    QueryDocumentos.Transaction := pTransacao;
    QueryDocumentos.Close;
    QueryDocumentos.SQL.Clear;
    QueryDocumentos.SQL.Add('select ');
    QueryDocumentos.SQL.Add('  tb_pagamento.pag_id, ');
    QueryDocumentos.SQL.Add('  ( coalesce(tb_pagamento.pag_valor, 0) - coalesce(tb_pagamento.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acrescimo, 0) ) as pag_valor_documento, ');
    QueryDocumentos.SQL.Add('  tb_pagamento.pag_tipo ');
    QueryDocumentos.SQL.Add('from tb_pagamento ');
    QueryDocumentos.SQL.Add('where ');
    QueryDocumentos.SQL.Add('  (tb_pagamento.pag_empresa = :pag_empresa) and ');
    QueryDocumentos.SQL.Add('  (tb_pagamento.pag_origem = :pag_origem ) and ');
    QueryDocumentos.SQL.Add('  (tb_pagamento.pag_id_origem = :pag_id_origem) ');
    QueryDocumentos.ParamByName('pag_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QueryDocumentos.ParamByName('pag_origem').AsString := pOrigem;
    QueryDocumentos.ParamByName('pag_id_origem').AsInteger := pIdOrigem;
    QueryDocumentos.Open;
    if (QueryDocumentos.RecordCount > 0) then
    begin
      Query := TFDQuery.Create(nil);
      try
        Query.Connection := DMBase.fdconBase;
        Query.Transaction := pTransacao;
        while not(QueryDocumentos.Eof) do
        begin
          // Alimentar Objeto PagamentoItem para inclusão do registro de Movimentação
          objPagamentoItem := TPagamentoItem.Create;
          try
            objPagamentoItem.PitPagamento     := QueryDocumentos.FieldByName('pag_id').AsInteger;
            objPagamentoItem.PitAcao            := 'CN';
            objPagamentoItem.PitDtAcao          := getDate;
            objPagamentoItem.PitValor           := QueryDocumentos.FieldByName('pag_valor_documento').AsFloat;;
            objPagamentoItem.PitHistorico       := 'CANCELAMENTO DO PAGAMENTO PELO ' + pOrigem + ' NÚMERO: ' + IntToStr(pIdOrigem);
            objPagamentoItem.PitDtLancamento    := getNow();
            objPagamentoItem.PitOrigemMovimento := pOrigem;
            objPagamentoItem.PitOrigemNumero    := pIdOrigem;
            objPagamentoItem.PitUsuario         := TGlobal.GetInstance.UsuId;
            // Incluir Movimentação para o Pagamento
            UClassPagamento.IncluirMovimentacaoPagamento(objPagamentoItem, pTransacao);
          finally
            FreeAndNil(objPagamentoItem);
          end;

          // (Atualizar pagamento para status de cancelado
          Query.Close;
          Query.SQL.Clear;
          Query.SQL.Add('update tb_pagamento                            ');
          Query.SQL.Add('set tb_pagamento.pag_status = :pag_status,  ');
          Query.SQL.Add('    tb_pagamento.pag_aberto = ''N''            ');
          Query.SQL.Add('where (tb_pagamento.pag_id = :pag_id) and      ');
          Query.SQL.Add('      (tb_pagamento.pag_empresa = :pag_empresa)');
          Query.ParamByName('pag_id').AsInteger := QueryDocumentos.FieldByName('pag_id').AsInteger;
          Query.ParamByName('pag_empresa').AsInteger := TGlobal.GetInstance.EmpId;
          Query.ParamByName('pag_status').AsString := 'CN';
          Query.ExecSQL;
          QueryDocumentos.Next;
        end;
        Query.Close;
      finally
        FreeAndNil(Query);
      end;
    end;
    QueryDocumentos.Close;
  finally
    FreeAndNil(QueryDocumentos);
  end;
  except
    on E : Exception do
    begin
      if (pTransacao.Active) then
        pTransacao.RollbackRetaining;
      raise Exception.Create('Erro ao Cancelar Pagamento Gerado: '+E.Message);
    end;
  end;
end;

// Para Gerar Financeiro passar como Parametro
// pFormaPagto   = Id Forma Pagamento
// pIdOrigem     = Id da Movimentação que está Gerando Financeiro
// pFonecedor    = Fornecedor pra quem vai gerar Pagamentos
// pOrigem       = Movimentação que está gerando financeiro (Nota Fiscal, Pedido, Cupom)
// pDocumento    = Base para Documento do Recebimento (Numero da Nota, Numero Cupom)
// pObservação   = Observação do Recebimento
// pValorTotal   = Valor Total do Financeiro que será gerado
// pValorEntrada = Valor da Entrada (Valor à Vista)
// pTransacao    = Transação da Movimentação que está Gerando Financeiro

procedure GerarPagamentos(pFormaPagto, pIdOrigem, pFornecedor: integer; pOrigem, pDocumento, pObservacao, pSistema, pEspecieMoedaEntrada: string; pValorTotal, pValorEntrada: Currency; pTransacao: TFDTransaction);
var
  QueryParcelas, Query: TFDQuery;
  objRecebimentoItem: TPagamentoItem;
  objPagamento: TPagamento;
  vFormaPagto: TFormaPagto;
  vNrParcelas, vIndiceParcelas: Integer;
  vValorParcela, vValorTotalParcelado, vValorDescCartao: Currency;
begin
  // 1º - ABRIR FORMA PAGAMENTO
  vFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(pFormaPagto);
  try
    // 2º - LANÇAR ENTRADA
    if (vFormaPagto.FpgEntrada = 'S') then
    begin
      if (pValorEntrada <= 0) then
        raise Exception.Create('Erro Forma de Pagamento com Entrada e Valor da Entrada não informado. VERIFIQUE!');

      objPagamento := TPagamento.Create;
      try
        objPagamento.PagTipo         := 'DP';
        objPagamento.PagStatus       := 'AB';
        objPagamento.PagFornecedor   := pFornecedor;
        objPagamento.PagDtEmissao    := getDate;
        objPagamento.PagDtVencimento := getDate; // Verificar Vencimento
        objPagamento.PagDtLancamento := getNow();
        objPagamento.PagDocumento    := pDocumento+'-1E';
        objPagamento.PagValor        :=  pValorEntrada;
        objPagamento.PagAberto       := 'S';
        objPagamento.PagUsuario      :=  TGlobal.GetInstance.UsuId;
        objPagamento.PagOrigem       := pOrigem;
        objPagamento.PagIdOrigem     := pIdOrigem;
        objPagamento.PagObservacao   := pObservacao;
//        objRecebimento.PagSistema      := pSistema;
//        objRecebimento.PagPagoCartao   := 'N';
        UClassPagamento.IncluirPagamento(objPagamento, pTransacao);
        if (pTransacao.Active) then
          pTransacao.CommitRetaining;
      finally
        FreeAndNil(objPagamento);
      end;
      // Incluir Baixar Recebimento com Entrada
      objRecebimentoItem := TPagamentoItem.Create;
      Query := TFDQuery.Create(nil);
      try
        // Buscar ID do Recebimento que será baixado
        Query.Connection := DMBase.fdconBase;
        Query.Transaction := pTransacao;
        Query.SQL.Add(' select first 1 tb_pagamento.pag_id from tb_pagamento     ');
        Query.SQL.Add(' where                                                    ');
        Query.SQL.Add('       (tb_pagamento.pag_empresa = :pag_empresa)        ');
        Query.SQL.Add('    and                                                   ');
        Query.SQL.Add('       (tb_pagamento.pag_origem = :pag_origem)          ');
        Query.SQL.Add('    and                                                   ');
        Query.SQL.Add('       (tb_pagamento.pag_id_origem = :pag_id_origem)    ');
        Query.SQL.Add(' order by tb_pagamento.pag_id                           ');
        Query.ParamByName('pag_empresa').AsInteger := TGlobal.GetInstance.EmpId;
        Query.ParamByName('pag_origem').AsString := pOrigem;
        Query.ParamByName('pag_id_origem').AsInteger := pIdOrigem;
        Query.Open();
        if (Query.RecordCount > 0) then
        begin
          objRecebimentoItem.PitPagamento       := Query.FieldByName('pag_id').AsInteger;
          objRecebimentoItem.PitAcao            := 'PG';
          objRecebimentoItem.PitDtAcao          := getDate;
          objRecebimentoItem.PitValor           := pValorEntrada;
          objRecebimentoItem.PitHistorico       := 'BAIXA REFERENTE A PAGAMENTO À VISTA';
          objRecebimentoItem.PitDtLancamento    := getNow;
          objRecebimentoItem.PitOrigemMovimento := pOrigem;
          objRecebimentoItem.PitOrigemNumero    := pIdOrigem;
          objRecebimentoItem.PitUsuario         := TGlobal.GetInstance.UsuId;
//          objRecebimentoItem.PitEspecieMoeda    := pEspecieMoedaEntrada;
          UClassPagamento.LancarBaixaPagamento(objRecebimentoItem, pTransacao);
        end
        else
          raise Exception.Create('Erro ao lançar Entrada do Pagamento.');
      finally
        FreeAndNil(Query);
        FreeAndNil(objRecebimentoItem);
      end;
      // Diminui Valor de Entrada do Valor Total
      pValorTotal := pValorTotal - pValorEntrada;
    end;

    // 3º - BUSCAR PARCELAS DA FORMA DE PAGAMENTO
    try
      QueryParcelas := TFDQuery.Create(nil);
      try
        QueryParcelas.Connection := DMBase.fdconBase;
        QueryParcelas.Transaction := pTransacao;
        QueryParcelas.Close;
        QueryParcelas.SQL.Clear;
        QueryParcelas.SQL.Add('select                                                                 ');
        QueryParcelas.SQL.Add('    tb_forma_pagto_parcelas.fpgp_empresa,                              ');
        QueryParcelas.SQL.Add('    tb_forma_pagto_parcelas.fpgp_forma_pagto,                          ');
        QueryParcelas.SQL.Add('    tb_forma_pagto_parcelas.fpgp_sequencia,                            ');
        QueryParcelas.SQL.Add('    tb_forma_pagto_parcelas.fpgp_prazo_dias,                           ');
        QueryParcelas.SQL.Add('    tb_forma_pagto_parcelas.fpgp_especie_moeda                         ');
        QueryParcelas.SQL.Add('from tb_forma_pagto_parcelas                                           ');
        QueryParcelas.SQL.Add('where                                                                  ');
        QueryParcelas.SQL.Add('   (                                                                   ');
        QueryParcelas.SQL.Add('      (tb_forma_pagto_parcelas.fpgp_empresa = :fpgp_empresa)           ');
        QueryParcelas.SQL.Add('   and                                                                 ');
        QueryParcelas.SQL.Add('      (tb_forma_pagto_parcelas.fpgp_forma_pagto = :fpgp_forma_pagto)   ');
        QueryParcelas.SQL.Add('   )                                                                   ');
        QueryParcelas.SQL.Add('order by tb_forma_pagto_parcelas.fpgp_sequencia                        ');
        QueryParcelas.ParamByName('fpgp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
        QueryParcelas.ParamByName('fpgp_forma_pagto').AsInteger := pFormaPagto;
        QueryParcelas.Open();
        QueryParcelas.FetchAll;
        if (QueryParcelas.RecordCount <= 0) then
          raise Exception.Create('Forma de Pagamento sem Parcelas.');
        QueryParcelas.First;
        // Se Forma de Pagamento com Entrada Numero de Parcelas recebe menos 1 pois a entrada já foi lançada
        if (vFormaPagto.FpgEntrada = 'N') then
          vNrParcelas := QueryParcelas.RecordCount
        else
        if (vFormaPagto.FpgEntrada = 'S') then
        begin
          vNrParcelas := QueryParcelas.RecordCount - 1;
          QueryParcelas.Next;
        end;
        // Se Numero de Parcelas = 0 e Valor a ser Parcelado > 0 disparo erro
        if (vNrParcelas = 0 ) and (pValorTotal > 0) then
          raise Exception.Create('Forma de Pagamento não pode parcelar o Valor à Prazo. VERIFIQUE!');

        //4º -  SE EXISTIREM PARCELAS LANÇAR RECEBIMENTOS PARCELADOS
        if ((vNrParcelas > 0) and (pValorTotal > 0)) then
        begin
          vValorTotalParcelado := 0;
          vValorDescCartao := 0;
          vIndiceParcelas := 1;
          // Calcular   valor da parcela
          vValorParcela := TGlobal.GetInstance.Arredondar((pValorTotal / vNrParcelas),2);

          // Calcular Valor descontado pela operadora do cartão, se pagamento no Cartão
          if (QueryParcelas.FieldByName('fpgp_especie_moeda').AsString = 'CC') then
            vValorDescCartao := (vValorParcela * vFormaPagto.FpgTaxaCartao) / 100;

          while not(QueryParcelas.Eof) do
          begin
            // Se for a ultima parcela Valor da Parcela será Valor total - Total Parcelado
            if (vIndiceParcelas = vNrParcelas) then
              vValorParcela := pValorTotal - vValorTotalParcelado;
            // Alimenta Total Parcelado
            vValorTotalParcelado := vValorTotalParcelado + vValorParcela;
            Inc(vIndiceParcelas);
            objPagamento := TPagamento.Create;
            try
              objPagamento.PagTipo         := 'DP';
              objPagamento.PagStatus       := 'AB';//TGlobal.GetInstance.iif(QueryParcelas.FieldByName('fpgp_especie_moeda').AsString = 'CC', 'PC', 'AB');;
              objPagamento.PagFornecedor   := pFornecedor;
              objPagamento.PagDtEmissao    := getDate;
              objPagamento.PagDtVencimento := getDate + QueryParcelas.FieldByName('fpgp_prazo_dias').AsInteger;
              objPagamento.PagDtLancamento := getNow();
              objPagamento.PagDocumento    := pDocumento+'-'+QueryParcelas.FieldByName('fpgp_sequencia').AsString;
              objPagamento.PagValor        :=  vValorParcela;
//              objPagamento.PagValorDescCartao :=  vValorDescCartao;
              objPagamento.PagAberto       := 'S';
              objPagamento.PagUsuario      :=  TGlobal.GetInstance.UsuId;
              objPagamento.PagOrigem       := pOrigem;
              objPagamento.PagIdOrigem     := pIdOrigem;
              objPagamento.PagObservacao   := pObservacao;
//              objPagamento.PagSistema      := pSistema;
//              objPagamento.PagPagoCartao   := TGlobal.GetInstance.iif(QueryParcelas.FieldByName('fpgp_especie_moeda').AsString = 'CC', 'S', 'N');
              UClassPagamento.IncluirPagamento(objPagamento, pTransacao);
            finally
              FreeAndNil(objPagamento);
            end;
            QueryParcelas.Next;
          end;
        end;
      finally
        FreeAndNil(QueryParcelas);
      end;
    finally
      FreeAndNil(vFormaPagto);
    end;
    if (pTransacao.Active) then
      pTransacao.CommitRetaining;
  except
    on E : Exception do
    begin
      UClassPagamento.ExcluirPagamentosGerados(pOrigem, pIdOrigem, pTransacao);
      raise Exception.Create('Erro ao Gerar Pagamentos: '+E.Message);
    end;
  end;
end;

procedure ExcluirPagamentosGerados(pOrigem: string; pIdOrigem: Integer;
                                   pTransacao: TFDTransaction;
                                   pDocumento: string = '';
                                   pFornecedor: Integer = 0);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;

    // Excluir Movimentações dos Pagamentos
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select tb_pagamento.pag_id from tb_pagamento   ');
    Query.SQL.Add(' where                                               ');
    Query.SQL.Add('       (tb_pagamento.pag_empresa = :pag_empresa)   ');

    if ((pDocumento = EmptyStr) and (pFornecedor = 0)) then
    begin
      Query.SQL.Add('    and                                              ');
      Query.SQL.Add('       (tb_pagamento.pag_origem = :pag_origem)       ');
      Query.SQL.Add('    and                                              ');
      Query.SQL.Add('       (tb_pagamento.pag_id_origem = :pag_id_origem) ');

      Query.ParamByName('pag_origem').AsString := pOrigem;
      Query.ParamByName('pag_id_origem').AsInteger := pIdOrigem;
    end
    else
    begin
      Query.SQL.Add('    and                                                ');
      Query.SQL.Add('       (tb_pagamento.pag_fornecedor = :pag_fornecedor) ');
      Query.SQL.Add('    and                                                ');
      Query.SQL.Add('       (tb_pagamento.pag_documento = :pag_documento)   ');

      Query.ParamByName('pag_fornecedor').AsInteger := pFornecedor;
      Query.ParamByName('pag_documento').AsString := pDocumento;
    end;

    Query.SQL.Add(' order by tb_pagamento.pag_id                      ');

    Query.ParamByName('pag_empresa').AsInteger := TGlobal.GetInstance.EmpId;

    Query.Open();
    Query.First;
    while not(Query.Eof) do
    begin
      UClassPagamento.ExcluirPagamentoItem(Query.FieldByName('pag_id').AsInteger, pTransacao);
      Query.Next;
    end;

    // Excluir Recebimentos
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_pagamento    ');
    Query.SQL.Add(' where                                               ');
    Query.SQL.Add('       (tb_pagamento.pag_empresa = :pag_empresa)   ');

    if ((pDocumento = EmptyStr) and (pFornecedor = 0)) then
    begin
      Query.SQL.Add('    and                                              ');
      Query.SQL.Add('       (tb_pagamento.pag_origem = :pag_origem)       ');
      Query.SQL.Add('    and                                              ');
      Query.SQL.Add('       (tb_pagamento.pag_id_origem = :pag_id_origem) ');

      Query.ParamByName('pag_origem').AsString := pOrigem;
      Query.ParamByName('pag_id_origem').AsInteger := pIdOrigem;
    end
    else
    begin
      Query.SQL.Add('    and                                                ');
      Query.SQL.Add('       (tb_pagamento.pag_fornecedor = :pag_fornecedor) ');
      Query.SQL.Add('    and                                                ');
      Query.SQL.Add('       (tb_pagamento.pag_documento = :pag_documento)   ');

      Query.ParamByName('pag_fornecedor').AsInteger := pFornecedor;
      Query.ParamByName('pag_documento').AsString := pDocumento;
    end;

    Query.ParamByName('pag_empresa').AsInteger := TGlobal.GetInstance.EmpId;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

// Relatorios
procedure AbrirQueryRelPgtoSintetico(pStatus, pSistema, pFornecedor, pTipoData: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPagamento.fdqryRELATORIO_PGTO_SINTETICO);
  DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Clear;
  DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add(SqlPadrao);
  DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add(' where (tb_pagamento.pag_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pStatus <> EmptyStr) and (pStatus = 'A')then  // Abertos
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add(' and (tb_pagamento.pag_status in (''AB'', ''PB'', ''PC'')) ')
  else
  if (pStatus <> EmptyStr) and (pStatus = 'B')then  // Baixados
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add(' and (tb_pagamento.pag_status in (''BX'', ''PB'')) ')
  else
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add(' and (tb_pagamento.pag_status <> ''CN'') ');

  DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add(' and (tb_pagamento.pag_tipo <> ''CR'') ');

  if (pSistema <> EmptyStr) then
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add(' and (tb_pagamento.pag_sistema = ' + QuotedStr(pSistema) + ')' );

  if (pFornecedor <> EmptyStr) then
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add(' and (tb_pagamento.pag_fornecedor = ' + pFornecedor + ')' );

  if (pTipoData = 'E') then
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add(' and (tb_pagamento.pag_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  if (pTipoData = 'V') then
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add(' and (tb_pagamento.pag_dt_vencimento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  if (pTipoData = 'P') then
  begin
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add('   and                                                                                                                                                                      ' );
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add('   (tb_pagamento.pag_id in (select                                                                                                                                          ' );
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add('                                tb_pagamento_item.pit_pagamento                                                                                                             ' );
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add('                            from tb_pagamento_item                                                                                                                          ' );
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add('                            where                                                                                                                                           ' );
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add('                               (tb_pagamento_item.pit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) +                                                                 ' )');
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add('                               and                                                                                                                                          ' );
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add('                               (tb_pagamento_item.pit_dt_acao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add('                               and                                                                                                                                          ' );
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add('                               (tb_pagamento_item.pit_acao = ''PG'')                                                                                                        ' );
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add('                               and                                                                                                                                          ' );
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add('                               (tb_pagamento_item.pit_pagamento = tb_pagamento.pag_id)                                                                                      ' );
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add('                           )                                                                                                                                                ' );
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add('   )                                                                                                                                                                        ' );
  end;

  DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add(' group by tb_empresa.emp_fantasia, tb_fornecedor.for_id, tb_fornecedor.for_rsocial_nome');

  if (pStatus = 'A') then
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add(' order by tb_empresa.emp_fantasia, VALOR_ABERTO desc')
  else
  if (pStatus = 'B') then
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add(' order by tb_empresa.emp_fantasia, VALOR_PAGO desc')
  else
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add(' order by tb_empresa.emp_fantasia, VALOR_DOCUMENTO desc');

  //raise Exception.Create(DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Text);
//  DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlcontapagsint.txt');

  DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.Open();
end;

procedure FecharQueryRelPgtoSintetico;
begin
  DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.Close;
  if (DMPagamento.fdtrnsPagamento.Active) then
    DMPagamento.fdtrnsPagamento.Commit;
end;

procedure AbrirQueryRelPgtoAnalitico(pStatus, psistema, pFornecedor, pTipoData, pQuebra: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.Close;
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Clear;
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('select                                                                                                                                                            ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    tb_empresa.emp_fantasia,                                                                                                                                      ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    tb_fornecedor.for_id,                                                                                                                                         ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    tb_fornecedor.for_rsocial_nome,                                                                                                                               ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    tb_fornecedor.for_cnpj_cpf,                                                                                                                                   ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    tb_pagamento.pag_id,                                                                                                                                          ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    case tb_pagamento.pag_tipo when ''DP'' then ''DÉBITO''                                                                                                        ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               when ''CR'' then ''CRÉDITO''                                                                                                       ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               when ''JR'' then ''JUROS''                                                                                                         ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               end as pag_tipo,                                                                                                                   ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    case tb_pagamento.pag_status when ''AB'' then ''ABERTO''                                                                                                      ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                 when ''BX'' then ''BAIXADO''                                                                                                     ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                 when ''PB'' then ''PARC.BX''                                                                                                     ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                 when ''PC'' then ''PG.CC''                                                                                                       ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                 when ''BL'' then ''BOLETO''                                                                                                      ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                 end as pag_status,                                                                                                               ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    tb_pagamento.pag_documento,                                                                                                                                   ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    tb_pagamento.pag_dt_emissao,                                                                                                                                  ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    tb_pagamento.pag_status_duplicata,                                                                                                                            ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    coalesce(tb_pagamento.pag_valor, 0) as pag_vlr_original,                                                                                                      ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    coalesce(tb_pagamento.pag_valor_desconto, 0) as pag_valor_desconto,                                                                                           ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    coalesce(tb_pagamento.pag_valor_acrescimo, 0) as pag_valor_acrescimo,                                                                                         ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    (coalesce(tb_pagamento.pag_valor, 0) - coalesce(tb_pagamento.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acrescimo, 0)) as VALOR_DOCUMENTO,      ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    ((select coalesce(valor_aberto, 0) from sp_pagamento_aberto(tb_pagamento.pag_empresa, tb_pagamento.pag_id, current_date))) as VALOR_ABERTO,                   ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    (coalesce(tb_pagamento.pag_valor, 0) - coalesce(tb_pagamento.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acrescimo, 0)                           ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('      - (select coalesce(valor_aberto, 0) from sp_pagamento_aberto(tb_pagamento.pag_empresa, tb_pagamento.pag_id, current_date))) as VALOR_PAGO,                  ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    tb_pagamento.pag_dt_vencimento,                                                                                                                               ' );

  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('  (select first 1                                                                                                                                                 ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('      tb_pagamento_item.pit_dt_acao                                                                                                                               ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                            from tb_pagamento_item                                                                                                                ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                            where                                                                                                                                 ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               (tb_pagamento_item.pit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) +                                                       ' )');
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               and                                                                                                                                ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               (tb_pagamento_item.pit_dt_acao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               and                                                                                                                                ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               (tb_pagamento_item.pit_acao = ''PG'')                                                                                              ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               and                                                                                                                                ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               (tb_pagamento_item.pit_pagamento = tb_pagamento.pag_id)                                                                            ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    order by tb_pagamento_item.pit_pagamento desc) as pit_dt_acao,                                                                                                ' );

  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    case :pQuebra when ''F'' then ''Fornecedor''                                                                                                                   ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                  when ''E'' then ''Data Emissão''                                                                                                                 ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                  when ''V'' then ''Data Vencimento''                                                                                                              ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                  when ''P'' then ''Data Pagamento''                                                                                                               ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    end as pag_tit_quebra,                                                                                                                                         ' );

  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    case :pQuebra when ''F'' then Trim(tb_fornecedor.for_rsocial_nome)                                                                                              ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                  when ''E'' then tb_pagamento.pag_dt_emissao                                                                                                       ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                  when ''V'' then tb_pagamento.pag_dt_vencimento                                                                                                    ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                  when ''P'' then (select first 1                                                                                                                   ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                       tb_pagamento_item.pit_dt_acao                                                                                                ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                   from tb_pagamento_item                                                                                                           ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                   where                                                                                                                            ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                      (tb_pagamento_item.pit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                      and                                                                                                                           ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                      (tb_pagamento_item.pit_dt_acao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                      and                                                                                                                           ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                      (tb_pagamento_item.pit_acao = ''PG'')                                                                                         ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                      and                                                                                                                           ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                      (tb_pagamento_item.pit_pagamento = tb_pagamento.pag_id)                                                                       ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                   order by tb_pagamento_item.pit_pagamento desc)                                                                                   ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    end as pag_quebra                                                                                                                                               ' );

  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('from tb_pagamento                                                                                                                                                   ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('   left outer join tb_empresa on (tb_pagamento.pag_empresa = tb_empresa.emp_id)                                                                                     ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('   left outer join tb_fornecedor on (tb_pagamento.pag_empresa = tb_fornecedor.for_empresa) and (tb_pagamento.pag_fornecedor = tb_fornecedor.for_id)                 ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add(' where (tb_pagamento.pag_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  if (pStatus <> EmptyStr) and (pStatus = 'A')then  // Abertos
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add(' and (tb_pagamento.pag_status in (''AB'', ''PB'', ''PC'')) ')
  else
  if (pStatus <> EmptyStr) and (pStatus = 'B')then  // Baixados
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add(' and (tb_pagamento.pag_status in (''BX'', ''PB'')) ')
  else
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add(' and (tb_pagamento.pag_status <> ''CN'') ');

  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add(' and (tb_pagamento.pag_tipo <> ''CR'') ');

  if (pSistema <> EmptyStr) then
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add(' and (tb_pagamento.pag_sistema = ' + QuotedStr(pSistema) + ')' );

  if (pFornecedor <> EmptyStr) then
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add(' and (tb_pagamento.pag_fornecedor = ' + pFornecedor + ')' );

  if (pTipoData = 'E') then
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add(' and (tb_pagamento.pag_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  if (pTipoData = 'V') then
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add(' and (tb_pagamento.pag_dt_vencimento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  if (pTipoData = 'P') then
  begin
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('   and                                                                                                                                                                      ' );
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('   (tb_pagamento.pag_id in (select                                                                                                                                          ' );
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                tb_pagamento_item.pit_pagamento                                                                                                             ' );
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                            from tb_pagamento_item                                                                                                                          ' );
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                            where                                                                                                                                           ' );
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               (tb_pagamento_item.pit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) +                                                                 ' )');
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               and                                                                                                                                          ' );
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               (tb_pagamento_item.pit_dt_acao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               and                                                                                                                                          ' );
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               (tb_pagamento_item.pit_acao = ''PG'')                                                                                                        ' );
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               and                                                                                                                                          ' );
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               (tb_pagamento_item.pit_pagamento = tb_pagamento.pag_id)                                                                                      ' );
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                           )                                                                                                                                                ' );
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('   )                                                                                                                                                                        ' );
  end;

  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add(' order by tb_empresa.emp_fantasia, pag_quebra, tb_pagamento.pag_dt_vencimento, tb_pagamento.pag_id');

  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.ParamByName('pQuebra').AsString := pQuebra;

//  raise Exception.Create(DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Text);
//  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlcontapaganal.txt');

  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.Open();
end;

procedure FecharQueryRelPgtoAnalitico;
begin
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.Close;
  if (DMPagamento.fdtrnsPagamento.Active) then
    DMPagamento.fdtrnsPagamento.Commit;
end;

procedure AbrirQueryComprovante(IdPagamento : Integer);
begin
  DMPagamento.fdqryReciboLancamento.Close;
  DMPagamento.fdqryReciboLancamento.ParamByName('pag_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPagamento.fdqryReciboLancamento.ParamByName('pag_id').AsInteger := IdPagamento;
  DMPagamento.fdqryReciboLancamento.Open();
end;

procedure FecharQueryComprovante;
begin
  DMPagamento.fdqryReciboLancamento.Close;
end;

// Movimentar Plano de Contas
procedure LancarMovimentacaoPlanoContas();
var
  ObjMovConta : TMovimentoConta;
  vDescMoeda: string;
begin
  if not(DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_DEBITO.AsInteger > 0) or not(DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_CREDITO.AsInteger > 0) then
    Exit;
  ObjMovConta := TMovimentoConta.Create;
  try
    // Alimentar Objeto para passar por parametro
    ObjMovConta.MovContaDebito   := DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_DEBITO.AsInteger;
    ObjMovConta.MovContaCredito  := DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_CREDITO.AsInteger;
    ObjMovConta.MovStatus        := 'P';
    ObjMovConta.MovDtEmissao     := DMPagamento.fdqryTB_PAGAMENTOPAG_DT_EMISSAO.AsDateTime;
    ObjMovConta.MovDtCompensado  := DMPagamento.fdqryTB_PAGAMENTOPAG_DT_EMISSAO.AsDateTime;
    ObjMovConta.MovDtAgendado    := DMPagamento.fdqryTB_PAGAMENTOPAG_DT_EMISSAO.AsDateTime;
    ObjMovConta.MovDtLancamento  := getNow;
    ObjMovConta.MovValor         := DMPagamento.fdqryTB_PAGAMENTOPAG_VALOR.AsCurrency;
    ObjMovConta.MovCompensado    := 'S';
    ObjMovConta.MovUsuario       := TGlobal.GetInstance.UsuId;
    ObjMovConta.MovHistorico     := 'MOVIMENTO REF PAGAMENTO MANUAL: ' + DMPagamento.fdqryTB_PAGAMENTOPAG_DOCUMENTO.AsString;
    ObjMovConta.MovObservacao    := EmptyStr;
    ObjMovConta.MovOrigem        := 'PAG';
    ObjMovConta.MovIdOrigem      := DMPagamento.fdqryTB_PAGAMENTOPAG_ID.AsInteger;

    ObjMovConta.MovId := UClassMovimentoConta.RetornarIdMovimentoConta('PAG', DMPagamento.fdqryTB_PAGAMENTOPAG_ID.AsInteger, DMPagamento.fdtrnsPagamento);

    if (ObjMovConta.MovId > 0) then
      UClassMovimentoConta.AtualizarMovimentacaoConta(ObjMovConta, DMPagamento.fdtrnsPagamento)
    else
      UClassMovimentoConta.IncluirMovimentacaoConta(ObjMovConta, DMPagamento.fdtrnsPagamento);

  finally
    FreeAndnil(ObjMovConta);
  end;
end;

// Replicar Pagamentos
procedure ReplicarPagamentos(pTransacao: TFDTransaction);
var
  vObjPag: TPagamento;
  I: Integer;
begin
  // Excluir os Pagamentos em aberto que foram Replicados
  UClassPagamento.ExcluirPagamentosGerados('MANUAL', DMPagamento.fdqryTB_PAGAMENTOPAG_ID.AsInteger, DMPagamento.fdtrnsPagamento);

  for I := 0 to (DMPagamento.fdqryTB_PAGAMENTOPAG_QTDE_REPLICAR.AsInteger - 1) do
  begin
    vObjPag := TPagamento.Create;
    try
      vObjPag.PagTipo           := DMPagamento.fdqryTB_PAGAMENTOPAG_TIPO.AsString;
      vObjPag.PagStatus         := 'AB';
      vObjPag.PagSistema        := DMPagamento.fdqryTB_PAGAMENTOPAG_SISTEMA.AsString;
      vObjPag.PagFornecedor     := DMPagamento.fdqryTB_PAGAMENTOPAG_FORNECEDOR.AsInteger;
      vObjPag.PagDtEmissao      := DMPagamento.fdqryTB_PAGAMENTOPAG_DT_EMISSAO.AsDateTime;
      vObjPag.PagDtVencimento   := DMPagamento.fdqryTB_PAGAMENTOPAG_DT_VENCIMENTO.AsDateTime + ((I + 1) * DMPagamento.fdqryTB_PAGAMENTOPAG_INTERVALO_DIAS.AsInteger);
      vObjPag.PagDtLancamento   := getNow;
      vObjPag.PagDocumento      := DMPagamento.fdqryTB_PAGAMENTOPAG_DOCUMENTO.AsString;

      if (DMPagamento.fdqryTB_PAGAMENTOPAG_PARCELA.AsInteger > 0) then
        vObjPag.PagParcela      := ((I + 1) + DMPagamento.fdqryTB_PAGAMENTOPAG_PARCELA.AsInteger)
      else
        vObjPag.PagParcela      := (I + 2);

      if (DMPagamento.fdqryTB_PAGAMENTOPAG_NR_PARCELAS.AsInteger > 0) then
        vObjPag.PagNrParcela    := DMPagamento.fdqryTB_PAGAMENTOPAG_NR_PARCELAS.AsInteger
      else
        vObjPag.PagNrParcela    := DMPagamento.fdqryTB_PAGAMENTOPAG_QTDE_REPLICAR.AsInteger;

      vObjPag.PagDtLancamento   := getNow;
      vObjPag.PagValor          := DMPagamento.fdqryTB_PAGAMENTOPAG_VALOR.AsCurrency;
      vObjPag.PagValorDesconto  := DMPagamento.fdqryTB_PAGAMENTOPAG_VALOR_DESCONTO.AsCurrency;
      vObjPag.PagValorAcrescimo := DMPagamento.fdqryTB_PAGAMENTOPAG_VALOR_ACRESCIMO.AsCurrency;
      vObjPag.PagUsuario        := TGlobal.GetInstance.UsuId;
      vObjPag.PagAberto         := 'S';
      // Recebe mesma Origem do pagamento que está sendo lançado
      vObjPag.PagOrigem         := DMPagamento.fdqryTB_PAGAMENTOPAG_ORIGEM.AsString;
      // Recebe mesmo IR_ORIGEM do pagamento que está sendo lançado se for manual recebe ID do Pagamento
      vObjPag.PagIdOrigem       := TGlobal.GetInstance.iif(DMPagamento.fdqryTB_PAGAMENTOPAG_ORIGEM.AsString = 'MANUAL',
                                                           DMPagamento.fdqryTB_PAGAMENTOPAG_ID.AsInteger,
                                                           DMPagamento.fdqryTB_PAGAMENTOPAG_ID_ORIGEM.AsInteger);
      vObjPag.PagPlanoContas    := DMPagamento.fdqryTB_PAGAMENTOPAG_PLANO_CONTAS.AsInteger;
      vObjPag.PagContaDebito    := DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_DEBITO.AsInteger;
      vObjPag.PagContaCredito   := DMPagamento.fdqryTB_PAGAMENTOPAG_CONTA_CREDITO.AsInteger;

      UClassPagamento.IncluirPagamento(vObjPag, pTransacao);
    finally
      FreeAndNil(vObjPag);
    end;
  end;
end;

procedure LancarPlanoContasReplicas(pTransacao: TFDTransaction);
var
  ObjMovConta : TMovimentoConta;
begin
  DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOS.First;
  while not(DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOS.Eof) do
  begin
    if not(DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOSPAG_CONTA_DEBITO.AsInteger > 0) or not(DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOSPAG_CONTA_CREDITO.AsInteger > 0) then
      Exit;
    ObjMovConta := TMovimentoConta.Create;
    try
      // Alimentar Objeto para passar por parametro
      ObjMovConta.MovContaDebito   := DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOSPAG_CONTA_DEBITO.AsInteger;
      ObjMovConta.MovContaCredito  := DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOSPAG_CONTA_CREDITO.AsInteger;
      ObjMovConta.MovStatus        := 'P';
      ObjMovConta.MovDtEmissao     := DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOSPAG_DT_EMISSAO.AsDateTime;
      ObjMovConta.MovDtCompensado  := DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOSPAG_DT_EMISSAO.AsDateTime;
      ObjMovConta.MovDtAgendado    := DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOSPAG_DT_EMISSAO.AsDateTime;
      ObjMovConta.MovDtLancamento  := getNow;
      ObjMovConta.MovValor         := DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOSPAG_VALOR.AsCurrency;
      ObjMovConta.MovCompensado    := 'S';
      ObjMovConta.MovUsuario       := TGlobal.GetInstance.UsuId;
      ObjMovConta.MovHistorico     := 'MOVIMENTO REF PAGAMENTO MANUAL: ' + DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOSPAG_DOCUMENTO.AsString;
      ObjMovConta.MovObservacao    := EmptyStr;
      ObjMovConta.MovOrigem        := 'PAG';
      ObjMovConta.MovIdOrigem      := DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOSPAG_ID.AsInteger;

      ObjMovConta.MovId := UClassMovimentoConta.RetornarIdMovimentoConta('PAG', DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOSPAG_ID.AsInteger, pTransacao);

      if (ObjMovConta.MovId > 0) then
        UClassMovimentoConta.AtualizarMovimentacaoConta(ObjMovConta, pTransacao)
      else
        UClassMovimentoConta.IncluirMovimentacaoConta(ObjMovConta, pTransacao);

    finally
      FreeAndnil(ObjMovConta);
    end;
    DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOS.Next;
  end;
end;

// Pagamento Item
procedure AbrirQueryReplicados();
begin
  DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOS.Close;
  DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOS.ParamByName('pag_empresa').AsInteger   := TGlobal.GetInstance.EmpId;
  DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOS.ParamByName('pag_origem').AsString     := DMPagamento.fdqryTB_PAGAMENTOPAG_ORIGEM.AsString;
  DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOS.ParamByName('pag_id_origem').AsInteger := TGlobal.GetInstance.iif(DMPagamento.fdqryTB_PAGAMENTOPAG_ORIGEM.AsString = 'MANUAL',
                                                                                                                DMPagamento.fdqryTB_PAGAMENTOPAG_ID.AsInteger,
                                                                                                                DMPagamento.fdqryTB_PAGAMENTOPAG_ID_ORIGEM.AsInteger);
  DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOS.Open();
end;
procedure FecharQueryReplicados();
begin
  DMPagamento.fdqryLISTA_PAGAMENTO_REPLICADOS.Close;
end;

function VerificarDuplicidadePagamento(pAcao, pDocumento, pParcela: string; pFornecedor: Integer): Integer;
var
  Query: TFDQuery;
begin
  Result := 0;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPagamento.fdtrnsPagamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                     ');
    Query.SQL.Add('    coalesce(tb_pagamento.pag_id, 0) as pag_id             ');
    Query.SQL.Add('from tb_pagamento                                          ');
    Query.SQL.Add('   where                                                   ');
    Query.SQL.Add('      (tb_pagamento.pag_empresa = :pag_empresa)            ');
    Query.SQL.Add('   and                                                     ');
    Query.SQL.Add('      (tb_pagamento.pag_fornecedor = :pag_fornecedor)      ');
    Query.SQL.Add('   and                                                     ');
    Query.SQL.Add('      (tb_pagamento.pag_documento = :pag_documento)        ');
    Query.SQL.Add('   and                                                     ');
    Query.SQL.Add('      (tb_pagamento.pag_parcela = :pag_parcela)            ');
    Query.SQL.Add('   and                                                     ');
    Query.SQL.Add('      (tb_pagamento.pag_status <> ''CN'')                  ');

    Query.ParamByName('pag_empresa').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pag_fornecedor').AsInteger := pFornecedor;
    Query.ParamByName('pag_documento').AsString   := pDocumento;
    Query.ParamByName('pag_parcela').AsInteger    := StrToIntDef(pParcela, 0);
    Query.Open;

    if (pAcao = 'I') then
    begin
      if (Query.RecordCount = 1) then
        Result := 1
    end;

    if (pAcao = 'A') then
    begin
      if (Query.RecordCount > 1) then
        Result := 1
    end;
  finally
    FreeAndNil(Query);
  end;
end;

//Relatório ME
procedure AbrirQueryRelPgtoSinteticoME(pStatus, pSistema, pFornecedor, pTipoData, pEmpresa, pStatusEmpresa: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMPagamento.fdqryRELATORIO_PGTO_SINTETICO);
  DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Clear;
  DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add(SqlPadrao);

  if not(pEmpresa = EmptyStr) then
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add(' where (tb_pagamento.pag_empresa = ' + pEmpresa + ' )')
  else
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add(' where (tb_pagamento.pag_empresa > 0)  ');

  if (pStatusEmpresa = 'A') then
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add('  and (coalesce(tb_empresa.emp_status, ''A'') = ''A'')  ')
  else
  if (pStatusEmpresa = 'I') then
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add('  and (coalesce(tb_empresa.emp_status, ''A'') <> ''A'') ');

  if (pStatus <> EmptyStr) and (pStatus = 'A')then  // Abertos
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add(' and (tb_pagamento.pag_status in (''AB'', ''PB'', ''PC'')) ')
  else
  if (pStatus <> EmptyStr) and (pStatus = 'B')then  // Baixados
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add(' and (tb_pagamento.pag_status in (''BX'', ''PB'')) ')
  else
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add(' and (tb_pagamento.pag_status <> ''CN'') ');

  DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add(' and (tb_pagamento.pag_tipo <> ''CR'') ');

  if (pSistema <> EmptyStr) then
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add(' and (tb_pagamento.pag_sistema = ' + QuotedStr(pSistema) + ')' );

  if (pFornecedor <> EmptyStr) then
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add(' and (tb_pagamento.pag_fornecedor = ' + pFornecedor + ')' );

  if (pTipoData = 'E') then
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add(' and (tb_pagamento.pag_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  if (pTipoData = 'V') then
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add(' and (tb_pagamento.pag_dt_vencimento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  if (pTipoData = 'P') then
  begin
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add('   and                                                                                                                                                                      ' );
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add('   (tb_pagamento.pag_id in (select                                                                                                                                          ' );
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add('                                tb_pagamento_item.pit_pagamento                                                                                                             ' );
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add('                            from tb_pagamento_item                                                                                                                          ' );
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add('                            where                                                                                                                                           ' );
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add('                               (tb_pagamento_item.pit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) +                                                                 ' )');
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add('                               and                                                                                                                                          ' );
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add('                               (tb_pagamento_item.pit_dt_acao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add('                               and                                                                                                                                          ' );
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add('                               (tb_pagamento_item.pit_acao = ''PG'')                                                                                                        ' );
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add('                               and                                                                                                                                          ' );
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add('                               (tb_pagamento_item.pit_pagamento = tb_pagamento.pag_id)                                                                                      ' );
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add('                           )                                                                                                                                                ' );
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add('   )                                                                                                                                                                        ' );
  end;

  DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add(' group by tb_empresa.emp_fantasia, tb_fornecedor.for_id, tb_fornecedor.for_rsocial_nome');

  if (pStatus = 'A') then
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add(' order by tb_empresa.emp_fantasia, VALOR_ABERTO desc')
  else
  if (pStatus = 'B') then
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add(' order by tb_empresa.emp_fantasia, VALOR_PAGO desc')
  else
    DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Add(' order by tb_empresa.emp_fantasia, VALOR_DOCUMENTO desc');

//  DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlcontapag.txt');

  //raise Exception.Create(DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.SQL.Text);

  DMPagamento.fdqryRELATORIO_PGTO_SINTETICO.Open();
end;

procedure AbrirQueryRelPgtoAnaliticoME(pStatus, psistema, pFornecedor, pTipoData, pQuebra, pEmpresa, pStatusEmpresa: string; pDataInicial, pDataFinal: TDate);
var
  SqlPadrao: String;
begin
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.Close;
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Clear;
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('select                                                                                                                                                            ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    tb_empresa.emp_fantasia, tb_fornecedor.for_id,                                                                                                                ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    tb_fornecedor.for_rsocial_nome,                                                                                                                               ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    tb_fornecedor.for_cnpj_cpf,                                                                                                                                   ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    tb_pagamento.pag_id,                                                                                                                                          ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    case tb_pagamento.pag_tipo when ''DP'' then ''DÉBITO''                                                                                                        ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               when ''CR'' then ''CRÉDITO''                                                                                                       ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               when ''JR'' then ''JUROS''                                                                                                         ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               end as pag_tipo,                                                                                                                   ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    case tb_pagamento.pag_status when ''AB'' then ''ABERTO''                                                                                                      ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                 when ''BX'' then ''BAIXADO''                                                                                                     ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                 when ''PB'' then ''PARC.BX''                                                                                                     ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                 when ''PC'' then ''PG.CC''                                                                                                       ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                 when ''BL'' then ''BOLETO''                                                                                                      ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                 end as pag_status,                                                                                                               ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    tb_pagamento.pag_documento,                                                                                                                                   ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    tb_pagamento.pag_dt_emissao,                                                                                                                                  ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    tb_pagamento.pag_status_duplicata,                                                                                                                            ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    coalesce(tb_pagamento.pag_valor, 0) as pag_vlr_original,                                                                                                      ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    coalesce(tb_pagamento.pag_valor_desconto, 0) as pag_valor_desconto,                                                                                           ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    coalesce(tb_pagamento.pag_valor_acrescimo, 0) as pag_valor_acrescimo,                                                                                         ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    (coalesce(tb_pagamento.pag_valor, 0) - coalesce(tb_pagamento.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acrescimo, 0)) as VALOR_DOCUMENTO,      ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    ((select coalesce(valor_aberto, 0) from sp_pagamento_aberto(tb_pagamento.pag_empresa, tb_pagamento.pag_id, current_date))) as VALOR_ABERTO,                   ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    (coalesce(tb_pagamento.pag_valor, 0) - coalesce(tb_pagamento.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acrescimo, 0)                           ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('      - (select coalesce(valor_aberto, 0) from sp_pagamento_aberto(tb_pagamento.pag_empresa, tb_pagamento.pag_id, current_date))) as VALOR_PAGO,                  ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    tb_pagamento.pag_dt_vencimento,                                                                                                                               ' );

  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('  (select first 1                                                                                                                                                 ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('      tb_pagamento_item.pit_dt_acao                                                                                                                               ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                            from tb_pagamento_item                                                                                                                ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                            where                                                                                                                                 ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               (tb_pagamento_item.pit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) +                                                       ' )');
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               and                                                                                                                                ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               (tb_pagamento_item.pit_dt_acao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               and                                                                                                                                ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               (tb_pagamento_item.pit_acao = ''PG'')                                                                                              ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               and                                                                                                                                ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               (tb_pagamento_item.pit_pagamento = tb_pagamento.pag_id)                                                                            ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    order by tb_pagamento_item.pit_pagamento desc) as pit_dt_acao,                                                                                                ' );

  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    case :pQuebra when ''F'' then ''Fornecedor''                                                                                                                   ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                  when ''E'' then ''Data Emissão''                                                                                                                 ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                  when ''V'' then ''Data Vencimento''                                                                                                              ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                  when ''P'' then ''Data Pagamento''                                                                                                               ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    end as pag_tit_quebra,                                                                                                                                         ' );

  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    case :pQuebra when ''F'' then Trim(tb_fornecedor.for_rsocial_nome)                                                                                              ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                  when ''E'' then tb_pagamento.pag_dt_emissao                                                                                                       ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                  when ''V'' then tb_pagamento.pag_dt_vencimento                                                                                                    ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                  when ''P'' then (select first 1                                                                                                                   ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                       tb_pagamento_item.pit_dt_acao                                                                                                ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                   from tb_pagamento_item                                                                                                           ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                   where                                                                                                                            ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                      (tb_pagamento_item.pit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                      and                                                                                                                           ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                      (tb_pagamento_item.pit_dt_acao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                      and                                                                                                                           ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                      (tb_pagamento_item.pit_acao = ''PG'')                                                                                         ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                      and                                                                                                                           ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                      (tb_pagamento_item.pit_pagamento = tb_pagamento.pag_id)                                                                       ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                   order by tb_pagamento_item.pit_pagamento desc)                                                                                   ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('    end as pag_quebra                                                                                                                                               ' );

  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('from tb_pagamento                                                                                                                                                   ' );
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('   left outer join tb_empresa on (tb_pagamento.pag_empresa = tb_empresa.emp_id)                                                                     ');
  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('   left outer join tb_fornecedor on (tb_pagamento.pag_empresa = tb_fornecedor.for_empresa) and (tb_pagamento.pag_fornecedor = tb_fornecedor.for_id)                 ' );

  if not(pEmpresa = EmptyStr) then
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add(' where (tb_pagamento.pag_empresa = ' + pEmpresa + ' )')
  else
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add(' where (tb_pagamento.pag_empresa > 0) ');

  if (pStatusEmpresa = 'A') then
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('  and (coalesce(tb_empresa.emp_status, ''A'') = ''A'')  ')
  else
  if (pStatusEmpresa = 'I') then
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('  and (coalesce(tb_empresa.emp_status, ''A'') <> ''A'') ');

  if (pStatus <> EmptyStr) and (pStatus = 'A')then  // Abertos
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add(' and (tb_pagamento.pag_status in (''AB'', ''PB'', ''PC'')) ')
  else
  if (pStatus <> EmptyStr) and (pStatus = 'B')then  // Baixados
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add(' and (tb_pagamento.pag_status in (''BX'', ''PB'')) ')
  else
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add(' and (tb_pagamento.pag_status <> ''CN'') ');

  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add(' and (tb_pagamento.pag_tipo <> ''CR'') ');

  if (pSistema <> EmptyStr) then
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add(' and (tb_pagamento.pag_sistema = ' + QuotedStr(pSistema) + ')' );

  if (pFornecedor <> EmptyStr) then
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add(' and (tb_pagamento.pag_fornecedor = ' + pFornecedor + ')' );

  if (pTipoData = 'E') then
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add(' and (tb_pagamento.pag_dt_emissao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  if (pTipoData = 'V') then
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add(' and (tb_pagamento.pag_dt_vencimento between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );

  if (pTipoData = 'P') then
  begin
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('   and                                                                                                                                                                      ' );
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('   (tb_pagamento.pag_id in (select                                                                                                                                          ' );
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                                tb_pagamento_item.pit_pagamento                                                                                                             ' );
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                            from tb_pagamento_item                                                                                                                          ' );
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                            where                                                                                                                                           ' );
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               (tb_pagamento_item.pit_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) +                                                                 ' )');
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               and                                                                                                                                          ' );
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               (tb_pagamento_item.pit_dt_acao between ' + TGlobal.GetInstance.DataSQL(pDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(pDataFinal) + ')' );
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               and                                                                                                                                          ' );
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               (tb_pagamento_item.pit_acao = ''PG'')                                                                                                        ' );
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               and                                                                                                                                          ' );
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                               (tb_pagamento_item.pit_pagamento = tb_pagamento.pag_id)                                                                                      ' );
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('                           )                                                                                                                                                ' );
    DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add('   )                                                                                                                                                                        ' );
  end;

  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.Add(' order by tb_empresa.emp_fantasia, pag_quebra, tb_pagamento.pag_dt_vencimento, tb_pagamento.pag_id');

  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.ParamByName('pQuebra').AsString := pQuebra;

//  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlcontapag.txt');

  DMPagamento.fdqryRELATORIO_PGTO_ANALITICO.Open();
end;


// Incluir Bordero Recebimento e add recebimentos selecionados
procedure IncluirBorderoPagamento(pRegistros: TCxGridDBTableView);
var
  AberturaBordero: TParametro;
  registro, I, vDias: Integer;
  vValue: Variant;
  vCobrarJuros: Boolean;
begin
  if not(pRegistros.Controller.SelectedRecordCount > 0) then
    raise Exception.Create('Nenhum recebimento foi selecionado');

  registro := DMPagamento.fdqryLISTA_PAGAMENTOPAG_ID.AsInteger;
  DMPagamento.fdqryLISTA_PAGAMENTO.DisableControls;
  try
    AberturaBordero.pInteger01 := 0;
    UClassBorderoPagamento.IniciarCadastro('I', AberturaBordero);
    try
      AberturaBordero.pInteger01 := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_ID.AsInteger;

      for I := 0 to pRegistros.Controller.SelectedRecordCount - 1 do
      begin
        vValue    := pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex,
                                                      pRegistros.GetColumnByFieldName('PAG_ID').Index];
                                                      DMPagamento.fdqryLISTA_PAGAMENTO.Locate('pag_id', vValue);
        if (I = 0) then
          DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_FORNECEDOR.AsInteger := DMPagamento.fdqryLISTA_PAGAMENTOPAG_FORNECEDOR.AsInteger;

        vCobrarJuros := DMPagamento.fdqryLISTA_PAGAMENTOPAG_COBRAR_JUROS.AsString = 'S';
        vDias := DMPagamento.fdqryLISTA_PAGAMENTOFC_DIAS_ATRASO.AsInteger;

        if (vDias <= TGlobal.GetInstance.EmpcRecCarenciaDias) then
          vCobrarJuros := False;

        if (vCobrarJuros) Then
          UClassBorderoPagamento.IncluirBorderoPagamentoItemNovo(DMPagamento.fdqryLISTA_PAGAMENTOPAG_ID.AsInteger,
                                                             DMPagamento.fdqryLISTA_PAGAMENTOVALOR_ABERTO.AsCurrency,
                                                             iif(vDias > 0, DMPagamento.fdqryLISTA_PAGAMENTOPAG_VALOR_MULTA.AsFloat, 0),
                                                             DMPagamento.fdqryLISTA_PAGAMENTOJUROS_ABERTO.AsCurrency)
        else
          UClassBorderoPagamento.IncluirBorderoPagamentoItemNovo(DMPagamento.fdqryLISTA_PAGAMENTOPAG_ID.AsInteger,
                                                             DMPagamento.fdqryLISTA_PAGAMENTOVALOR_ABERTO.AsCurrency,
                                                             0,
                                                             0);
      end;
    finally

      UClassBorderoPagamento.FinalizarCadastro('CON', 'I');
    end;

    FrmManBorderoPagamento := TFrmManBorderoPagamento.Create(nil, 'A', AberturaBordero);
    try
      FrmManBorderoPagamento.ShowModal;
    finally
      FreeAndNil(FrmManBorderoPagamento);
    end;
  finally
    DMPagamento.fdqryLISTA_PAGAMENTO.Locate('pag_id', registro);
    DMPagamento.fdqryLISTA_PAGAMENTO.EnableControls;
  end;

end;

function StatusAtualPagamento(pPagamento: Integer; pTransacao: TFDTransaction): String;
var
  vAberturaItem: TParametro;
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('  select PAG_STATUS from                                   ');
    Query.SQL.Add('    TB_PAGAMENTO                  ');
    Query.SQL.Add('  where                                                       ');
    Query.SQL.Add('       (TB_PAGAMENTO.PAG_EMPRESA = :pag_empresa) and       ');
    Query.SQL.Add('       (TB_PAGAMENTO.PAG_ID = :pag_id)                     ');

    Query.ParamByName('pag_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pag_id').AsInteger      := pPagamento;
    Query.open;
    Result := Query.FieldByName('PAG_STATUS').AsString;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

// Configuração da impressão dos itens de recebimento no borderô.
procedure AbrirQueryConf();
begin
  // Abrir Query para manutenção das configurações de impressão.
  DMPagamento.fdqryPAGAMENTO_CONFIG.Close;
  DMPagamento.fdqryPAGAMENTO_CONFIG.ParamByName('pgc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMPagamento.fdqryPAGAMENTO_CONFIG.Open;
end;

procedure IniciarCadastroConf();
begin
  // Abrir Query Configuração
  UClassPagamento.AbrirQueryConf;
  // Se não encontrar registro inclui um registro de configuração
  if (DMPagamento.fdqryPAGAMENTO_CONFIG.RecordCount = 0) then
  begin
    vAcaoConf := 'I';
    DMPagamento.fdqryPAGAMENTO_CONFIG.Insert;
    DMPagamento.fdqryPAGAMENTO_CONFIGPGC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
  end
  else // Se encontrar coloca em edição
  begin
    DMPagamento.fdqryPAGAMENTO_CONFIG.Edit;
    vAcaoConf := 'A';
    // Copiar Query para Auditar
    QryAnteriorConf := TFDQuery.Create(nil);
    QryAnteriorConf.Connection := DMBase.fdconBase;
    QryAnteriorConf.Transaction := DMPagamento.fdtrnsPagamento;
    QryAnteriorConf.Close;
    QryAnteriorConf.SQL.Clear;
    QryAnteriorConf.SQL.Text := DMPagamento.fdqryPAGAMENTO_CONFIG.SQL.Text;
    QryAnteriorConf.ParamByName('pgc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnteriorConf.Open;
  end;
end;

procedure FinalizarCadastroConf(Botao: string);
begin
  if (Botao = 'CON') then
  begin
    // Gravar Auditoria
    QryNovoConf := DMPagamento.fdqryPAGAMENTO_CONFIG;
    UClassAuditoria.AuditarQuery('TB_PGAMENTO_CONFIG',
                                 'PAGAMENTO CONFIG',
                                 DMPagamento.fdqryPAGAMENTO_CONFIGPGC_EMPRESA.AsString,
                                 'CONFIGURACAO PAGAMENTO',
                                 vAcaoConf,
                                 getNow,
                                 QryAnteriorConf,
                                 QryNovoConf,
                                 DMPagamento.fdtrnsPagamento,
                                 TGlobal.GetInstance.UsuId);
    // Gravar configuração
    if (DMPagamento.fdqryPAGAMENTO_CONFIG.State in [dsEdit, dsInsert]) then
      DMPagamento.fdqryPAGAMENTO_CONFIG.Post;
    // Comitar e fechar Transação
    if (DMPagamento.fdtrnsPagamento.Active) then
      DMPagamento.fdtrnsPagamento.Commit;
  end
  else if (Botao = 'CAN') then
  begin
    if (DMPagamento.fdqryPAGAMENTO_CONFIG.State in [dsEdit]) then
      DMPagamento.fdqryPAGAMENTO_CONFIG.Cancel;
    if (DMPagamento.fdtrnsPagamento.Active) then
      DMPagamento.fdtrnsPagamento.Rollback;
  end;
  DMPagamento.fdqryPAGAMENTO_CONFIG.Close;
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure GerarVariosPagamentos(pTransacao: TFDTransaction);
var
  objPagamento: TPagamento;
  vPessoa: TFornecedor;
begin
//  DMPagamento.fdmtbPARCELAS.DisableControls;
//  try
//    DMPagamento.fdmtbPARCELAS.First;
//    while not(DMPagamento.fdmtbPARCELAS.Eof) do
//    begin
//      objPagamento := TPagamento.Create;
//      try
//        objPagamento.PagTipo            := 'DP';
//        objPagamento.PagStatus          := 'AB';
//        objPagamento.PagEspecieMoeda    := DMPagamento.fdmtbPAGAMENTOPAG_ESPECIE_MOEDA.AsInteger;
//        objPagamento.PagPessoa          := DMPagamento.fdmtbPAGAMENTOPAG_PESSOA.AsInteger;
//        objPagamento.PagFornecedor      := DMPagamento.fdmtbPAGAMENTOPAG_PESSOA.AsInteger;
//        objPagamento.PagDtEmissao       := DMPagamento.fdmtbPAGAMENTOPAG_DT_EMISSAO.AsDateTime;
//        objPagamento.PagDtVencimento    := DMPagamento.fdmtbPARCELASPAG_DT_VENCIMENTO.AsDateTime;
//        objPagamento.PagDtLancamento    := getNow();
//        objPagamento.PagDocumento       := DMPagamento.fdmtbPARCELASPAG_DOCUMENTO.AsString;
//        objPagamento.PagParcela         := DMPagamento.fdmtbPARCELASPAG_PARCELA.AsInteger;
//        objPagamento.PagNrParcela       := DMPagamento.fdmtbPARCELASPAG_NR_PARCELAS.AsInteger;
//        objPagamento.PagValor           := DMPagamento.fdmtbPARCELASPAG_VALOR.AsCurrency;;
//        objPagamento.PagAberto          := 'S';
//        objPagamento.PagUsuario         := TGlobal.GetInstance.UsuId;
//        objPagamento.PagOrigem          := DMPagamento.fdmtbPAGAMENTOPAG_ORIGEM.AsString;;
//        objPagamento.PagIdOrigem        := DMPagamento.fdmtbPAGAMENTOPAG_ID_ORIGEM.AsInteger;
//        objPagamento.PagOrigemItem      := DMPagamento.fdmtbPAGAMENTOPAG_ORIGEM_ITEM.AsInteger;
//        objPagamento.PagObservacao      := DMPagamento.fdmtbPAGAMENTOPAG_OBSERVACAO.AsString;
//        objPagamento.PagSistema         := DMPagamento.fdmtbPAGAMENTOPAG_SISTEMA.AsString;
//        objPagamento.PagPlanoContas     := DMPagamento.fdmtbPAGAMENTOPAG_PLANO_CONTAS.AsInteger;
//        objPagamento.PagCentroCusto     := DMPagamento.fdmtbPAGAMENTOPAG_CENTRO_CUSTO.AsInteger;
//        objPagamento.PagContaDebito     := DMPagamento.fdmtbPAGAMENTOPAG_PLANO_CONTAS.AsInteger;
//        vPessoa := UClassPessoa.RetornarDadosPessoa(DMPagamento.fdmtbPAGAMENTOPAG_PESSOA.AsInteger);
//        try
//          objPagamento.PagContaCredito := vPessoa.PesContaPagar;
//        finally
//          FreeAndNil(vPessoa);
//        end;
//        objPagamento.PagId := UClassPagamento.IncluirPagamento(objPagamento, pTransacao);
//        UClassPagamento.LancarMovimentacaoPlanoContasObjPagamento(objPagamento, pTransacao);
//      finally
//        FreeAndNil(objPagamento);
//      end;
//      DMPagamento.fdmtbPARCELAS.Next;
//    end;
//  finally
//    DMPagamento.fdmtbPARCELAS.EnableControls;
//  end;
end;

function VerificarExisteFinanceiroPagoPedido(pPedido: Integer; pTransacao: TFDTransaction; pStatus: string = ''): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                            ');
    Query.SQL.Add('    count(tb_pagamento.pag_id) as qtde          ');
    Query.SQL.Add('from tb_pagamento                                    ');
    Query.SQL.Add('where                                             ');
    Query.SQL.Add('      (tb_pagamento.pag_empresa = :pag_empresa)      ');
    Query.SQL.Add('   and                                            ');
    Query.SQL.Add('      (tb_pagamento.pag_origem = :pag_origem)        ');
    Query.SQL.Add('   and                                            ');
    Query.SQL.Add('      (tb_pagamento.pag_id_origem = :pag_id_origem)  ');
    Query.SQL.Add('   and                                            ');
    Query.SQL.Add('      (tb_pagamento.pag_status <> ''CN'')             ');
    Query.SQL.Add('   and                                            ');
    Query.SQL.Add('      (tb_pagamento.pag_status <> ''AB'')             ');
    if (pStatus <> '') then
      Query.SQL.Add('   and (tb_pagamento.pag_status = :pag_status)     ');

    Query.ParamByName('pag_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('pag_origem').AsString := 'COMPRA';
    Query.ParamByName('pag_id_origem').AsInteger := pPedido;
    if (pStatus <> '') then
      Query.ParamByName('pag_status').AsString := pStatus;

    Query.Open;
    if (Query.FieldByName('Qtde').AsInteger > 0) then
      Result := True
    else
      Result := False;
  finally
    FreeAndNil(Query);
  end;
end;


end.
