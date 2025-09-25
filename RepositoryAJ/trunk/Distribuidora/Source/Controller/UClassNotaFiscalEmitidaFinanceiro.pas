unit UClassNotaFiscalEmitidaFinanceiro;

interface

uses UDMBase, UClassGlobal, SysUtils, Classes, DB, FireDAC.Comp.Client, UClassProduto, ACBrBal, ACBrGAV, ACBrDeviceSerial, Dialogs, Controls, Forms, Variants,
 CxGridDBTableView, DateUtils, UClassEspecieMoeda, ACBrTEFComum, UClassRecebimento, UDMNotaFiscalEmitida;


Type
  TNotaFiscalFinanceiro = Class
  Protected
     FNffEmpresa            : Integer;
     FNffNotaFiscal        : Integer;
     FNffSequencia          : Integer;
     FNffEspecieMoeda       : Integer;
     FNffValor              : Currency;
     FNffTroco              : Currency;
     FNffValorVenda         : Currency;
     FNffDtEmissao          : TDate;
     FNffDtVecto            : TDate;
     FNffUsuario            : Integer;
     FNffDtLancamento       : TDateTime;
     FNffTipo               : String;
     FNffMovimentar         : String;
     FNffCaixa              : Integer;
     FNffIntegracao         : Integer;
     FNffCnpjCredenciadora  : String;
     FNffBandeira           : String;
     FNffCredenciadora      : String;
     FNffDocumento          : String;
     FNffSemBxAdm           : String;
     FNffParcela            : String;
     FNffNrParcelas         : Integer;
     FNffConta              : Integer;
     FNffTef                : String;
     FNffTefnsu             : String;
     FNffCodigoAut          : String;
     FNffIdMovimento        : Integer;
     FNffAdmCartao          : Integer;
     FNffPix                : Integer;
  Published
    property NffEmpresa           : Integer    read FNffEmpresa           write FNffEmpresa          ;
    property NffNotaFiscal        : Integer    read FNffNotaFiscal       write FNffNotaFiscal      ;
    property NffSequencia         : Integer    read FNffSequencia         write FNffSequencia        ;
    property NffEspecieMoeda      : Integer    read FNffEspecieMoeda       write FNffEspecieMoeda      ;
    property NffValor             : Currency   read FNffValor             write FNffValor            ;
    property NffTroco             : Currency   read FNffTroco             write FNffTroco            ;
    property NffValorVenda        : Currency   read FNffValorVenda        write FNffValorVenda       ;
    property NffDtEmissao         : TDate      read FNffDtEmissao         write FNffDtEmissao        ;
    property NffDtVecto           : TDate      read FNffDtVecto           write FNffDtVecto          ;
    property NffUsuario           : Integer    read FNffUsuario           write FNffUsuario          ;
    property NffDtLancamento      : TDateTime  read FNffDtLancamento      write FNffDtLancamento     ;
    property NffTipo              : String     read FNffTipo              write FNffTipo             ;
    property NffMovimentar        : String     read FNffMovimentar        write FNffMovimentar       ;
    property NffCaixa             : Integer    read FNffCaixa             write FNffCaixa            ;
    property NffIntegracao        : Integer    read FNffIntegracao        write FNffIntegracao       ;
    property NffCnpjCredenciadora : String     read FNffCnpjCredenciadora write FNffCnpjCredenciadora;
    property NffBandeira          : String     read FNffBandeira          write FNffBandeira         ;
    property NffCredenciadora     : String     read FNffCredenciadora     write FNffCredenciadora    ;
    property NffDocumento         : String     read FNffDocumento         write FNffDocumento        ;
    property NffSemBxAdm          : String     read FNffSemBxAdm          write FNffSemBxAdm         ;
    property NffParcela           : String     read FNffParcela           write FNffParcela          ;
    property NffNrParcelas        : Integer    read FNffNrParcelas        write FNffNrParcelas       ;
    property NffConta             : Integer    read FNffConta             write FNffConta            ;
    property NffTef               : String     read FNffTef               write FNffTef              ;
    property NffTefNSU           : String     read FNffTefnsu            write FNffTefnsu           ;
    property NffCodigoAut           : String     read FNffCodigoAut            write FNffCodigoAut           ;
    property NffIdMovimento       : Integer    read FNffIdMovimento       write FNffIdMovimento      ;
    property NffAdmCartao         : Integer    read FNffAdmCartao         write FNffAdmCartao        ;
    property NffPix       : Integer    read FNffPix       write FNffPix      ;
  End;

  // Financeiro
  procedure AbrirQueryListaRecebimentos(pAberturaItem: TParametro);
  procedure FecharQueryListaRecebimentos();
  procedure AbrirQueryListaCheques(pAberturaItem: TParametro);
  procedure FecharQueryListaCheques();
//  procedure AbrirQueryMovContaBancaria(pAbertura: TParametro);
//  procedure FecharQueryMovContaBancaria();
//  procedure AbrirQueryMovContaCaixa(pAbertura: TParametro);
//  procedure FecharQueryMovContaCaixa();
  procedure GerarFinanceiroAPrazo(pFormaPagto, pIdOrigem, pDevedor, pVendedor, pPlanoConta, pNotaFiscal: integer; pOrigem, pDocumento, pObservacao, pSistema: string; pValorTotal: Currency; pTransacao: TFDTransaction);
  procedure ParcelarValorRestante();
  procedure ExcluiFinanceiro();
  function MovimentarConta(pEspecieMoeda, pConta : Integer; pValorCaixa, pValor: Currency): Integer;
  procedure LancarValorEntrada(pIdMov: Integer; pValor: Currency);
  procedure ExcluirValorEntrada();
  procedure GerarCreditoDiferenca();
  procedure AtribuirNotaFiscalRecebimentos(pNotaFiscal, pBorderoNegociacao: Integer; pTransacao: TFDTransaction);
  procedure RetirarNotaFiscalRecNegociados(pNotaFiscal: Integer; pTransacao: TFDTransaction);
  function VerificarRecebimentoAberto(): Boolean;
  procedure IncluirBorderoNegociacao();
  procedure AdicionarListaBoletos(pTransacao: TFDTransaction; pSituacao: String);
  function VerificarSelecaoBoleto(pSituacao: String): Boolean;
  procedure EmitirBoletos(pConta, pEspecieMoeda: Integer);
  procedure MostrarMsgAlerta(pMsg: String);
  procedure AbrirListaFinanceiro(pNotaFiscal: Integer);
  procedure FecharListaFinanceiro;
  function IncluirFinanceiro(pObjFinanceiro: TNotaFiscalFinanceiro; pTransacao: TFDTransaction) : Integer;
  procedure ExcluirNotaFiscalFinanceiro(pNota: Integer; pTransacao: TFDTransaction);
  procedure LancarTrocoFinaneiro;
  procedure LancarRecebimento(pValor: Currency);
  procedure GerarRecebimentos();
  function EfetuarRecebimentoCheque(pEspecieMoeda: TEspecieMoeda; pValor: Currency): Integer;
  procedure LancarFinanceiroPrazoComParcelas(pEspecieMoeda: TEspecieMoeda; pValor: Currency);
  procedure LancarFinanceiroPrazoSemParcelamento(pEspecieMoeda: TEspecieMoeda; pValor: Currency);
  procedure LancarFinanceiroNotaFiscal(pEspecieMoeda, pConta: Integer; pValor: Currency; pBandeira: String = '');
  function RetornarTotalFinanceiro(pNota: Integer): Currency;
  procedure AplicarDiferencaFinanceiro(pNota: Integer; pValor: Currency);
  function CorrigirDiferencaFinanceiro(): Boolean;


implementation

// Financeiro


uses UClassMovimentoConta, UClassChequeRecebido, UClassBorderoNegociacao,
  UDMBorderoNegociacao, UManBorderoNegociacao, UDMBoleto, UClassBoleto,
  UClassFormaPagto, UClassPessoa, UClassNotaFiscalEmitida, UClassCartaoCredito,
  UClassNaturezaOperacao, UClassConta, UManChequeRecebido, UDMRecebimento,
  UManBalcaoPrazo, UClassTEF, UntPesquisar, UDMCartaoCredito, UMsgAlerta,
  UManBalcaoMovBancaria, UManSelecionarCredito;// Cheques
procedure AbrirQueryListaCheques(pAberturaItem: TParametro);
begin
  DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.Close;
  DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('id_origem').AsInteger := pAberturaItem.pInteger01;
  DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.Open();
end;


procedure FecharQueryListaCheques();
begin
  DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.Close;
end;

//procedure AbrirQueryMovContaBancaria(pAbertura: TParametro);
//begin
//  DMNotaFiscalEmitida.fdqryLISTA_MOVIMENTO_CONTA_BANC.Close;
//  DMNotaFiscalEmitida.fdqryLISTA_MOVIMENTO_CONTA_BANC.ParamByName('mov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//  DMNotaFiscalEmitida.fdqryLISTA_MOVIMENTO_CONTA_BANC.ParamByName('id_origem').AsInteger := pAbertura.pInteger01;
//  DMNotaFiscalEmitida.fdqryLISTA_MOVIMENTO_CONTA_BANC.Open();
//end;
//
//procedure FecharQueryMovContaBancaria();
//begin
//  DMNotaFiscalEmitida.fdqryLISTA_MOVIMENTO_CONTA_BANC.Close;
//end;

// Movimentos Conta Bancaria
//procedure AbrirQueryMovContaCaixa(pAbertura: TParametro);
//begin
//  DMNotaFiscalEmitida.fdqryLISTA_MOVIMENTO_CONTA_CX.Close;
//  DMNotaFiscalEmitida.fdqryLISTA_MOVIMENTO_CONTA_CX.ParamByName('mov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//  DMNotaFiscalEmitida.fdqryLISTA_MOVIMENTO_CONTA_CX.ParamByName('id_origem').AsInteger := pAbertura.pInteger01;
//  DMNotaFiscalEmitida.fdqryLISTA_MOVIMENTO_CONTA_CX.Open();
//end;
//
//procedure FecharQueryMovContaCaixa;
//begin
//  DMNotaFiscalEmitida.fdqryLISTA_MOVIMENTO_CONTA_CX.Close;
//end;


// Recebimentos
procedure AbrirQueryListaRecebimentos(pAberturaItem: TParametro);
begin
  // Abrir Query Lista Recebimentos
   DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Close();
  DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.ParamByName('rec_nota_fiscal').AsInteger   := pAberturaItem.pInteger01;
  DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Open();
end;

procedure FecharQueryListaRecebimentos();
begin
   DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Close;
end;

procedure GerarFinanceiroAPrazo(pFormaPagto, pIdOrigem, pDevedor, pVendedor, pPlanoConta, pNotaFiscal: integer; pOrigem, pDocumento, pObservacao, pSistema: string; pValorTotal: Currency; pTransacao: TFDTransaction);
var
  QueryParcelas, Query: TFDQuery;
  objRecebimentoItem: TRecebimentoItem;
  objRecebimento: TRecebimento;
  vFormaPagto: TFormaPagto;
  vNrParcelas, vIndiceParcelas, vQtdeIndice: Integer;
  vValorParcela, vValorTotalParcelado, vValorDescCartao: Currency;
  vPessoa: TPessoa;
  vFinanceiro: TNotaFiscalFinanceiro;
  vCartaoCredito: TCartaoCredito;
begin
  // 1º - ABRIR FORMA PAGAMENTO
  vFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(pFormaPagto);
  try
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
        QueryParcelas.SQL.Add('      (tb_forma_pagto_parcelas.fpgp_forma_pagto = :fpgp_forma_pagto)   ');
        QueryParcelas.SQL.Add('   )                                                                   ');
        QueryParcelas.SQL.Add('order by tb_forma_pagto_parcelas.fpgp_sequencia                        ');
        QueryParcelas.ParamByName('fpgp_forma_pagto').AsInteger := pFormaPagto;
        QueryParcelas.Open();
        QueryParcelas.FetchAll;
        if (QueryParcelas.RecordCount <= 0) then
          raise Exception.Create('Pedido sem Parcelas.');
        vNrParcelas := QueryParcelas.RecordCount;

        // Se Numero de Parcelas = 0 e Valor a ser Parcelado > 0 disparo erro
        if (vNrParcelas = 0 ) and (pValorTotal > 0) then
          raise Exception.Create('Forma de Pagamento não pode parcelar o Valor à Prazo. VERIFIQUE!');

        //4º -  SE EXISTIREM PARCELAS LANÇAR RECEBIMENTOS PARCELADOS
        if ((vNrParcelas > 0) and (pValorTotal > 0)) then
        begin
          vValorTotalParcelado := 0;
          vValorDescCartao := 0;
          vIndiceParcelas := 1;

          // Calcular valor da parcela
          vValorParcela := TGlobal.GetInstance.Arredondar((pValorTotal / vNrParcelas),2);

          QueryParcelas.First;
          while not(QueryParcelas.Eof) do
          begin
            // Se for a ultima parcela Valor da Parcela será Valor total - Total Parcelado
            if (vIndiceParcelas = vNrParcelas) then
            begin
              vValorParcela := pValorTotal - vValorTotalParcelado;
            end;

            // Alimenta Total Parcelado
            vValorTotalParcelado := vValorTotalParcelado + vValorParcela;
            Inc(vIndiceParcelas);

            vFinanceiro := TNotaFiscalFinanceiro.Create;
            try
              vFinanceiro.NffNotaFiscal  := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.Asinteger;
              vFinanceiro.NffEspecieMoeda := vFormaPagto.FpgEspecieMoeda.EspId;
              vFinanceiro.NffTipo         := iif((vFormaPagto.FpgEspecieMoeda.EspMovimentar = 'CC') or (vFormaPagto.FpgEspecieMoeda.EspMovimentar = 'CD'), 'CC', 'DP');
              vFinanceiro.NffValor        := vValorParcela;
              vFinanceiro.NffTroco        := 0;
              vFinanceiro.NffValorVenda   := vValorParcela;
              vFinanceiro.NffDtEmissao    := getDate;
              vFinanceiro.NffDtVecto      := getDate + QueryParcelas.FieldByName('fpgp_prazo_dias').AsInteger;
              vFinanceiro.NffUsuario      := TGlobal.GetInstance.UsuId;
              vFinanceiro.NffDtLancamento := getNow;
              vFinanceiro.NffMovimentar   := vFormaPagto.FpgEspecieMoeda.EspMovimentar;
              vFinanceiro.NffCaixa        := 0;
              vFinanceiro.NffParcela      := IntToStr(vIndiceParcelas - 1);
              vFinanceiro.NffNrParcelas   := vNrParcelas;
              vFinanceiro.NffTef          := 'N';
              vFinanceiro.NffIdMovimento  := 0;
              vFinanceiro.NffDocumento     := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString + '-' + vFinanceiro.NffParcela;

              vFinanceiro.NffAdmCartao := 0;
              vFinanceiro.NffIntegracao   := 0;
              vFinanceiro.NffCnpjCredenciadora   := '';
              vFinanceiro.NffBandeira      := EmptyStr;
              vFinanceiro.NffCredenciadora := EmptyStr;

              vFinanceiro.NffAdmCartao := vFormaPagto.FpgEspecieMoeda.EspAdmCartao;
              if (vFinanceiro.NffAdmCartao > 0) then
              begin
                vCartaoCredito := UClassCartaoCredito.RetornarDadosCartaoCredito(vFinanceiro.NffAdmCartao);
                try
                  vFinanceiro.NffIntegracao := vCartaoCredito.CcIntegracao;
                  vFinanceiro.NffCnpjCredenciadora := vCartaoCredito.CcCNPJ;
                  vFinanceiro.NffBandeira := vCartaoCredito.CcBandeira;
                  vFinanceiro.NffCredenciadora := vCartaoCredito.CcDescricao;
                finally
                  FreeAndNil(vCartaoCredito);
                end;
              end;

              UClassNotaFiscalEmitidaFinanceiro.IncluirFinanceiro(vFinanceiro, pTransacao);

            finally
              FreeAndNil(vFinanceiro);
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
  except
    on E : Exception do
    begin
      raise Exception.Create('Erro ao Gerar Recebimentos: '+E.Message);
    end;
  end;
end;

procedure ParcelarValorRestante();
var
  vValorParcelar: Currency;
begin
  // Multiplica por -1 pois o restante é a diferença negativa, a diferença qdo positiva gera crédito
  vValorParcelar := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_DIFERENCA.AsCurrency * -1);

  UClassNotaFiscalEmitidaFinanceiro.GerarFinanceiroAPrazo(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORMA_PAGTO.AsInteger,
                                        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PESSOA.AsInteger,
                                        0,
                                        0,
                                        0, // NF
                                        'NF.EMIT',
                                        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString,
                                        'INCLUSÃO DO RECEBIMENTO PELA NOTA FISCAL:' + iif(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger > 0,
                                                                                          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString,
                                                                                          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString),
                                        'N',
                                        vValorParcelar,
                                        DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);

  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.Refresh;

  // Lançar Plano Contas
//  vFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger);
//  vPessoa:= UClassPessoa.RetornarDadosPessoa(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger);
//  try
//    if (vFormaPagto.FpgEspecieMoeda.EspPlanoContas > 0) then
//      vPlanoContas := vFormaPagto.FpgEspecieMoeda.EspPlanoContas
//    else
//      vPlanoContas := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PLANO_CONTAS.AsInteger;
//
//    UClassNotaFiscalEmitidaFinanceiro.LancarMovimentacaoPlanoContas(vPessoa.PesContaReceber,
//                                                    vPlanoContas,
//                                                    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger,
//                                                    vFormaPagto.FpgEspecieMoeda.EspDescricao,
//                                                    'VENDA',
//                                                    getDate,
//                                                    vValorParcelar);
//  finally
//    FreeAndNil(vPessoa);
//    FreeAndNil(vFormaPagto);
//  end;
//  UClassRecebimento.GerarRecebimentosAPrazo(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORMA_PAGTO.AsInteger,
//                                      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
//                                      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
//                                      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PESSOA.AsInteger,
//                                      0,
//                                      0,
//                                      'NF.EMIT',
//                                      iif(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger > 0, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString),
//                                      'INCLUSÃO DO RECEBIMENTO PELA NOTA FISCAL:' + iif(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger > 0, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString),
//                                      '',
//                                      'S',
//                                      'N',
//                                      'N',
//                                      vValorParcelar,
//                                      0,
//                                      0,
//                                      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
end;

procedure ExcluiFinanceiro();
var
  vAberturaCheque: TParametro;
begin
  // Excluir Recebimentos
  try
    // Só excluir recebimento se nota manual pq origem NF.EMIT
    if (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
      UClassRecebimento.ExcluirRecebimentosGerados('NF.EMIT',
                                                   DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                                   DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);


    // Excluir Movimento de Contas
    // Excluir Movimentação de Contas
      UClassMovimentoConta.ExcluirMovimentacaoContaOrigem('NF.EMIT', DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);

    // Excluir Cheques
    if (DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.RecordCount > 0) then
    begin
      DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.First;
      while not(DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.Eof) do
      begin
        vAberturaCheque.pInteger01 := DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger;
        try
          UClassChequeRecebido.IniciarCadastro('E', vAberturaCheque);
        finally
          UClassChequeRecebido.FinalizarCadastro('CON', 'E');
        end;
        DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.Next;
      end;
    end;

    UClassNotaFiscalEmitidaFinanceiro.ExcluirNotaFiscalFinanceiro(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.Refresh;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Excluir Financeiro: ' + E.Message);
    end;
  end;
end;

function MovimentarConta(pEspecieMoeda, pConta : Integer; pValorCaixa, pValor: Currency): Integer;
var
  objMovConta: TMovimentoConta;
  vIDMov, vPlanoContas: Integer;
  vEspecieMoeda: TEspecieMoeda;
  vConta: TConta;
begin
  vEspecieMoeda := UClassEspecieMoeda.RetornarDadosEspecieMoeda(pEspecieMoeda);
  try
    objMovConta := TMovimentoConta.Create;
    try
      objMovConta.MovTipo         := 'C';
      objMovConta.MovDtEmissao    := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime;
      objMovConta.MovDtLancamento := getNow;
      objMovConta.MovValorCaixa   := pValorCaixa;
      objMovConta.MovValor        := pValor;
      objMovConta.MovConta        := pConta;
      objMovConta.MovPlanoContas  := 0;
      objMovConta.MovCompensado   := 'S';
      objMovConta.MovDtCompensado := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime;
      objMovConta.MovDtAgendado   := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime;
      objMovConta.MovUsuario      := TGlobal.GetInstance.UsuId;
      objMovConta.MovHistorico    := 'MOVIMENTO REF: ' + vEspecieMoeda.EspDescricao + ' NF.EMIT: ' + iif(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger > 0, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString) ;
      objMovConta.MovStatus       := 'P';
      objMovConta.MovOrigem       := 'NF.EMIT';
      objMovConta.MovIdOrigem     := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
      vIDMov := UClassMovimentoConta.IncluirMovimentacaoConta(objMovConta, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
    finally
      FreeAndNil(objMovConta);
    end;
    Result := vIDMov;

    if (vEspecieMoeda.EspPlanoContas > 0) then
      vPlanoContas := vEspecieMoeda.EspPlanoContas;

    vConta := UClassConta.RetornarDadosConta(pConta);
    try
//        UClassPedidoVenda.LancarMovimentacaoPlanoContas(vConta.CntPlanoContas,
//                                                        vPlanoContas,
//                                                        vIDMov,
//                                                        vEspecieMoeda.EspDescricao,
//                                                        'MOV.CONTA',
//                                                        getDate,
//                                                        pValor);
    finally
      FreeAndNil(vConta);
    end;
finally
    FreeAndNil(vEspecieMoeda);
  end;
end;

procedure LancarValorEntrada(pIdMov: Integer; pValor: Currency);
var
  objRecebimento: TRecebimento;
  objRecebimentoItem: TRecebimentoItem;
  vIdRecebimento: Integer;
begin
  objRecebimento := TRecebimento.Create;
  try
    objRecebimento.RecTipo            := 'AV';
    objRecebimento.RecStatus          := 'AB';
    ObjRecebimento.RecNotaFiscal := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    objRecebimento.RecPessoa          := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PESSOA.AsInteger;
    objRecebimento.RecVendedor        := 0;
    objRecebimento.RecDtEmissao       := getDate;
    objRecebimento.RecDtVencimento    := getDate;
    objRecebimento.RecDtLancamento    := getNow();
    objRecebimento.RecDocumento       := iif(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger > 0, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString);
    objRecebimento.RecParcela         := DMNotaFiscalEmitida.fdqryPESQUISAR_ESPECIE_MOEDAESP_SIGLA.AsString;
    objRecebimento.RecValor           := pValor;
    objRecebimento.RecPercComissao    := 0;
    objRecebimento.RecValorComissao   := 0;
    objRecebimento.RecValorDescCartao := 0;
    objRecebimento.RecAberto          := 'S';
    objRecebimento.RecUsuario         := TGlobal.GetInstance.UsuId;
    objRecebimento.RecOrigem          := 'NF.EMIT';
    objRecebimento.RecIdOrigem        := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    objRecebimento.RecObservacao      := 'RECEBIDO EM ' + DMNotaFiscalEmitida.fdqryPESQUISAR_ESPECIE_MOEDAESP_DESCRICAO.AsString + ' NA NF.EMIT: ' + iif(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger > 0, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString);
    objRecebimento.RecSistema         := 'S';
    objRecebimento.RecPagoCartao      := 'N';
    objRecebimento.RecEspecieMoeda    := DMNotaFiscalEmitida.fdqryPESQUISAR_ESPECIE_MOEDAESP_ID.AsInteger;
    objRecebimento.RecMovimentar      := DMNotaFiscalEmitida.fdqryPESQUISAR_ESPECIE_MOEDAESP_MOVIMENTAR.AsString;
    objRecebimento.RecIdMovimento     := pIdMov;
    if ((objRecebimento.RecMovimentar = 'CC') or (objRecebimento.RecMovimentar = 'CD')) and (DMNotaFiscalEmitida.fdqryPESQUISAR_ESPECIE_MOEDAESP_ADM_CARTAO.AsInteger > 0) then
      objRecebimento.RecCartaoCredito    := DMNotaFiscalEmitida.fdqryPESQUISAR_ESPECIE_MOEDAESP_ADM_CARTAO.AsInteger;
    vIdRecebimento := UClassRecebimento.IncluirRecebimento(objRecebimento, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
  finally
    FreeAndNil(objRecebimento);
  end;

  ObjRecebimentoItem := TRecebimentoItem.Create;
  try
    // Alimentar Objeto para passar por parametro
    ObjRecebimentoItem.RitRecebimento := vIdRecebimento;
    ObjRecebimentoItem.RitAcao := 'RC';
    ObjRecebimentoItem.RitDtAcao := getDate;
    ObjRecebimentoItem.RitDtLancamento := getNow;
    ObjRecebimentoItem.RitValor := pValor;
    ObjRecebimentoItem.RitHistorico := 'BAIXADO PELA NF.EMIT: ' + iif(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger > 0, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString);
    ObjRecebimentoItem.RitOrigemMovimento := 'NF.EMIT';
    ObjRecebimentoItem.RitOrigemNumero := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    ObjRecebimentoItem.RitUsuario := TGlobal.GetInstance.UsuId;
    ObjRecebimentoItem.RitEspecieMoeda := DMNotaFiscalEmitida.fdqryPESQUISAR_ESPECIE_MOEDAESP_ID.AsInteger;
    // Lançar Baixa no Recebimento
    UClassRecebimento.LancarBaixaRecebimento(ObjRecebimentoItem, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
  finally
    FreeAndnil(ObjRecebimentoItem);
  end;
end;

procedure ExcluirValorEntrada();
var
  vAberturaCheque: TParametro;
begin
  if not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.RecordCount > 0) then
    Exit;

  // eXCLUIR CHEQUE OU MOVIMENTAÇÃO DE CAIXA REFERENTE À RECEBIMENTO
  if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_MOVIMENTAR.AsString = 'CX') or
     (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_MOVIMENTAR.AsString = 'CB') then
  begin
    UClassMovimentoConta.ExcluirMovimentacaoConta(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_ID_MOVIMENTO.AsInteger, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
  end
  else
  if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_MOVIMENTAR.AsString = 'CH') then
  begin
    vAberturaCheque.pInteger01 := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_ID_MOVIMENTO.AsInteger;
    vAberturaCheque.pTransacao := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    try
      UClassChequeRecebido.IniciarCadastro('E', vAberturaCheque);
    finally
      UClassChequeRecebido.FinalizarCadastro('CON', 'E');
    end;
  end;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.Delete;
end;


procedure GerarCreditoDiferenca();
var
  ObjRecebimento: TRecebimento;
begin
  ObjRecebimento := TRecebimento.Create;
  try
    ObjRecebimento.RecTipo := 'CR';
    ObjRecebimento.RecStatus := 'AB';
    ObjRecebimento.RecNotaFiscal := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    ObjRecebimento.RecPessoa := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PESSOA.AsInteger;
    ObjRecebimento.RecDtEmissao := getDate;
    ObjRecebimento.RecDtVencimento := getDate + 30;
    ObjRecebimento.RecDtLancamento := getNow;
    ObjRecebimento.RecDocumento := iif(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger > 0, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString) + '-CR';
    ObjRecebimento.RecValor := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_DIFERENCA.AsCurrency;
    ObjRecebimento.RecValorDesconto := 0;
    ObjRecebimento.RecValorAcrescimo := 0;
    ObjRecebimento.RecUsuario := TGlobal.GetInstance.UsuId;
    ObjRecebimento.RecAberto := 'S';
    ObjRecebimento.RecObservacao := 'INCLUSÃO DE CREDITO PELA NF.EMIT: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString;
    ObjRecebimento.RecOrigem := 'NF.EMIT';
    ObjRecebimento.RecEspecieMoeda := DMNotaFiscalEmitida.fdqryPESQUISAR_ESPECIE_MOEDAESP_ID.AsInteger;
    ObjRecebimento.RecIdOrigem := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    UClassRecebimento.IncluirRecebimento(ObjRecebimento, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
  finally
    FreeAndNil(ObjRecebimento);
  end;
end;

procedure AtribuirNotaFiscalRecebimentos(pNotaFiscal, pBorderoNegociacao: Integer; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  // Calcular Itens
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add('  update TB_RECEBIMENTO                     ');
    Query.SQL.Add('  set                                       ');
    Query.SQL.Add('      REC_NOTA_FISCAL = :REC_NOTA_FISCAL,   ');
    Query.SQL.Add('      REC_SISTEMA = ''S''                   ');
    Query.SQL.Add('  where (REC_EMPRESA = :REC_EMPRESA) and    ');
    Query.SQL.Add('        ((REC_ORIGEM = ''NEGOCIACAO'') and  ');
    Query.SQL.Add('         (REC_ID_ORIGEM = :REC_ID_ORIGEM))  ');

    Query.ParamByName('REC_EMPRESA').AsInteger     := TGlobal.GetInstance.EmpId;
    Query.ParamByName('REC_ID_ORIGEM').AsInteger   := pBorderoNegociacao;
    Query.ParamByName('REC_NOTA_FISCAL').AsInteger := pNotaFiscal;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure RetirarNotaFiscalRecNegociados(pNotaFiscal: Integer; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  // Calcular Itens
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add('  update TB_RECEBIMENTO                           ');
    Query.SQL.Add('  set                                             ');
    Query.SQL.Add('      REC_NOTA_FISCAL = null,                     ');
    Query.SQL.Add('      REC_SISTEMA = ''N''                         ');
    Query.SQL.Add('  where (REC_EMPRESA = :REC_EMPRESA) and          ');
    Query.SQL.Add('        (REC_NOTA_FISCAL = :REC_NOTA_FISCAL) and  ');
    Query.SQL.Add('        (REC_STATUS = ''NG'')                     ');

    Query.ParamByName('REC_EMPRESA').AsInteger     := TGlobal.GetInstance.EmpId;
    Query.ParamByName('REC_NOTA_FISCAL').AsInteger := pNotaFiscal;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function VerificarRecebimentoAberto(): Boolean;
var
  registro, vPessoa, vConta: Integer;
  vFiltro: String;
begin
  vFiltro := DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Filter;
  registro :=  DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger;
  DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.DisableControls;
  DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Filter := 'rec_status = ''AB''';
  DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Filtered := True;
  try
    Result := (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.RecordCount > 0);
  finally
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Filtered := False;
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Filter := vFiltro;
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Filtered := True;
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Refresh;
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Locate('rec_id', registro);
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.EnableControls;
  end;
end;

// Incluir Bordero Negociação e add recebimentos selecionados
procedure IncluirBorderoNegociacao();
var
  AberturaBordero, vAberturaRec: TParametro;
  registro: Integer;
  vFiltro: String;
begin
  registro :=  DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger;
  DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.DisableControls;
  try
    if not(DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
      raise Exception.Create('Nenhum recebimento foi selecionado');

    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.First;
    AberturaBordero.pInteger01 := 0;
    UClassBorderoNegociacao.IniciarCadastro('I', AberturaBordero);
    try
      AberturaBordero.pInteger01 := DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_ID.AsInteger;
      DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_PESSOA.AsInteger := DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_PESSOA.AsInteger;
      while not(DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Eof) do
      begin
        if (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString = 'AB') then
        begin
          if (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_COBRAR_JUROS.AsString = 'S') then
            UClassBorderoNegociacao.IncluirBorderoNegociacaoItem(DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger,
                                                                 DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOVALOR_ABERTO.AsCurrency,
                                                                 DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOJUROS_ABERTO.AsCurrency,
                                                                 iif(DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_DIAS_ATRASO.AsInteger > 0,
                                                                 DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_VALOR_MULTA.AsFloat, 0))
          else
            UClassBorderoNegociacao.IncluirBorderoNegociacaoItem(DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger,
                                                                 DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOVALOR_ABERTO.AsCurrency, 0, 0);
        end;
        DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Next;
      end;
    finally
      DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.Refresh;
      UClassBorderoNegociacao.FinalizarCadastro('CON', 'I');
    end;

    FrmManBorderoNegociacao := TFrmManBorderoNegociacao.Create(nil, 'A', AberturaBordero);
    try
      if (FrmManBorderoNegociacao.ShowModal = mrOk) then
      begin
        // Limpar Nota dos recebimento atuais abertos
        UClassNotaFiscalEmitidaFinanceiro.RetirarNotaFiscalRecNegociados(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
        // Incluir Nota Fiscal nos novos Recebimentos Gerados
        UClassNotaFiscalEmitidaFinanceiro.AtribuirNotaFiscalRecebimentos(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                                               AberturaBordero.pInteger01, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
      end;
    finally
      FreeAndNil(FrmManBorderoNegociacao);
    end;
  finally
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Locate('rec_id', registro);
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.EnableControls;
  end;
end;

procedure AdicionarListaBoletos(pTransacao: TFDTransaction; pSituacao: String);
var
  registro, vConta: Integer;
  vFiltro: String;
begin
  // Limpar Componente
  DMBoleto.ACBrBoleto.ListadeBoletos.Clear;
  DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.DisableControls;
  try
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Filter := 'rec_tipo = ''BL''';
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Filtered := True;
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.First;
    vConta := DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOBOL_CONTA.AsInteger;
    // OBS: Já foi verificado antes da chamada dessa função se todos os boletos selecionados possuem a mesma conta bancaria
    UClassBoleto.ConfigurarComponenteACBrBoleto(vConta);
    while not(DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Eof) do
    begin
      UClassBoleto.AdicionarBoleto(DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_BOLETO.AsInteger, pTransacao, pSituacao);
      DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Next;
    end;
  finally
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Filtered := False;
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.EnableControls;
  end;
end;

function VerificarSelecaoBoleto(pSituacao: String): Boolean;
var
  registro, vPessoa, vConta: Integer;
  vFiltro: String;
begin
  vFiltro := DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Filter;
  registro :=  DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger;
  DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.DisableControls;
  if (pSituacao = 'EMITIR') then
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Filter := 'rec_tipo = ''BL'' or rec_tipo = ''DP'''
  else
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Filter := 'rec_tipo = ''BL''';
  DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Filtered := True;
  try
    Result := (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.RecordCount > 0);
  finally
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Filtered := False;
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Filter := vFiltro;
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Filtered := True;
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Refresh;
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Locate('rec_id', registro);
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.EnableControls;
  end;
end;

procedure EmitirBoletos(pConta, pEspecieMoeda: Integer);
var
  AberturaBordero: TParametro;
  vBoletoAdd: Integer;
begin
  DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.DisableControls;
  try
    if not(DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
      Exit;
    // Se Conta não informada Busca conta do primeiro Recebimento
    // OBS: Já foi verificado antes da chamada dessa função se todos os boletos selecionados possuem a mesma conta bancaria
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.First;
    UClassBoleto.ConfigurarComponenteACBrBoleto(pConta);
    while not(DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Eof) do
    begin
      // Verificar se Recebimento já tem boleto vinculado
      if (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_BOLETO.AsInteger > 0) then
        vBoletoAdd := DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_BOLETO.AsInteger
      else
      if (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_STATUS.AsString <> 'AB') or               // Se Recebimento não estiver em aberto
         (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_TIPO.AsString = 'CR') or                   // Se Recebimento já for do tipo Crédito
         not((DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_TIPO.AsString = 'BL') or (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_TIPO.AsString = 'DP')) or // Se Recebimento não for duplicata ou boleto
         (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsDateTime < getDate) then  //Se Recebimento estiver vencido
      begin
        DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Next;                                                                 // Não Emite Boleto
        continue;
      end
      else
        vBoletoAdd := UClassBoleto.GerarBoleto('NF.EMIT', pConta,
                                               DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger,
                                               pEspecieMoeda,
                                               DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                               DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);

      UClassBoleto.AdicionarBoleto(vBoletoAdd, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida, 'IMPRIMIR');

      DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Next;
    end;
  finally
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.First;
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.EnableControls;
  end;
end;

procedure MostrarMsgAlerta(pMsg: String);
begin
  FrmMsgAlerta := TFrmMsgAlerta.Create(nil, pMsg, 'ALERTA');
  try
    FrmMsgAlerta.ShowModal;
  finally
    FreeAndNil(FrmMsgAlerta);
  end;
end;

procedure AbrirListaFinanceiro(pNotaFiscal: Integer);
begin
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.Close;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.ParamByName('NFF_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.ParamByName('NFF_NOTA_FISCAL').AsInteger := pNotaFiscal;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.Open;
end;

procedure FecharListaFinanceiro;
begin
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.Close;
end;

function IncluirFinanceiro(pObjFinanceiro: TNotaFiscalFinanceiro; pTransacao: TFDTransaction) : Integer;
var
  Query: TFDQuery;
  vSeq: Integer;
  function SequencialFinanceiro(pPedido: Integer): Integer;
  var
    Query: TFDQuery;
    sequencial: Integer;
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := pTransacao;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('select coalesce(max(tb_nota_fiscal_fin.nff_sequencia), 0) + 1 sequencial ');
      Query.SQL.Add('from tb_nota_fiscal_fin                                                   ');
      Query.SQL.Add('where                                                                       ');
      Query.SQL.Add('  (tb_nota_fiscal_fin.nff_empresa = :nff_empresa) and                   ');
      Query.SQL.Add('  (tb_nota_fiscal_fin.nff_nota_fiscal = :nff_nota_fiscal)             ');
      Query.ParamByName('nff_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('nff_nota_fiscal').AsInteger := pPedido;
      Query.Open;
      sequencial := Query.FieldByName('sequencial').AsInteger;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
    Result := sequencial;
  end;

begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_NOTA_FISCAL_FIN (NFF_EMPRESA,                  ');
    Query.SQL.Add('                                 NFF_NOTA_FISCAL,              ');
    Query.SQL.Add('                                 NFF_SEQUENCIA,                ');
    Query.SQL.Add('                                 NFF_ESPECIE_MOEDA,            ');
    Query.SQL.Add('                                 NFF_TIPO,                     ');
    Query.SQL.Add('                                 NFF_VALOR,                    ');
    Query.SQL.Add('                                 NFF_TROCO,                    ');
    Query.SQL.Add('                                 NFF_VALOR_VENDA,              ');
    Query.SQL.Add('                                 NFF_DT_EMISSAO,               ');
    Query.SQL.Add('                                 NFF_DT_VECTO,                 ');
    Query.SQL.Add('                                 NFF_USUARIO,                  ');
    Query.SQL.Add('                                 NFF_DT_LANCAMENTO,            ');
    Query.SQL.Add('                                 NFF_MOVIMENTAR,               ');
    Query.SQL.Add('                                 NFF_CAIXA,                    ');
    Query.SQL.Add('                                 NFF_INTEGRACAO,               ');
    Query.SQL.Add('                                 NFF_CNPJ_CREDENCIADORA,       ');
    Query.SQL.Add('                                 NFF_BANDEIRA,                 ');
    Query.SQL.Add('                                 NFF_CREDENCIADORA,            ');
    Query.SQL.Add('                                 NFF_DOCUMENTO,                ');
    Query.SQL.Add('                                 NFF_CONTA,                    ');
    Query.SQL.Add('                                 NFF_SEM_BX_ADM,               ');
    Query.SQL.Add('                                 NFF_PARCELA,                  ');
    Query.SQL.Add('                                 NFF_NR_PARCELAS,              ');
    Query.SQL.Add('                                 NFF_TEF,                      ');
    Query.SQL.Add('                                 NFF_TEF_NSU,                  ');
    Query.SQL.Add('                                 NFF_CODIGO_AUT,               ');
    Query.SQL.Add('                                 NFF_ID_MOVIMENTO,             ');
    Query.SQL.Add('                                 NFF_PIX,                      ');
    Query.SQL.Add('                                 NFF_ADM_CARTAO)               ');
    Query.SQL.Add('                        values (:NFF_EMPRESA,                  ');
    Query.SQL.Add('                                :NFF_NOTA_FISCAL,              ');
    Query.SQL.Add('                                :NFF_SEQUENCIA,                ');
    Query.SQL.Add('                                :NFF_ESPECIE_MOEDA,            ');
    Query.SQL.Add('                                :NFF_TIPO,                     ');
    Query.SQL.Add('                                :NFF_VALOR,                    ');
    Query.SQL.Add('                                :NFF_TROCO,                    ');
    Query.SQL.Add('                                :NFF_VALOR_VENDA,              ');
    Query.SQL.Add('                                :NFF_DT_EMISSAO,               ');
    Query.SQL.Add('                                :NFF_DT_VECTO,                 ');
    Query.SQL.Add('                                :NFF_USUARIO,                  ');
    Query.SQL.Add('                                :NFF_DT_LANCAMENTO,            ');
    Query.SQL.Add('                                :NFF_MOVIMENTAR,               ');
    Query.SQL.Add('                                :NFF_CAIXA,                    ');
    Query.SQL.Add('                                :NFF_INTEGRACAO,               ');
    Query.SQL.Add('                                :NFF_CNPJ_CREDENCIADORA,       ');
    Query.SQL.Add('                                :NFF_BANDEIRA,                 ');
    Query.SQL.Add('                                :NFF_CREDENCIADORA,            ');
    Query.SQL.Add('                                :NFF_DOCUMENTO,                ');
    Query.SQL.Add('                                :NFF_CONTA,                    ');
    Query.SQL.Add('                                :NFF_SEM_BX_ADM,               ');
    Query.SQL.Add('                                :NFF_PARCELA,                  ');
    Query.SQL.Add('                                :NFF_NR_PARCELAS,              ');
    Query.SQL.Add('                                :NFF_TEF,                      ');
    Query.SQL.Add('                                :NFF_TEF_NSU,                  ');
    Query.SQL.Add('                                :NFF_CODIGO_AUT,               ');
    Query.SQL.Add('                                :NFF_ID_MOVIMENTO,             ');
    Query.SQL.Add('                                :NFF_PIX,                      ');
    Query.SQL.Add('                                :NFF_ADM_CARTAO)               ');

    // Prencher Parametros
    vSeq := SequencialFinanceiro(pObjFinanceiro.NffNotaFiscal);
    Query.ParamByName('NFF_EMPRESA').AsInteger         := TGlobal.GetInstance.EmpId;
    Query.ParamByName('NFF_NOTA_FISCAL').AsInteger    := pObjFinanceiro.NffNotaFiscal;
    Query.ParamByName('NFF_SEQUENCIA').AsInteger       := vSeq;
    Query.ParamByName('NFF_ESPECIE_MOEDA').AsInteger   := pObjFinanceiro.NffEspecieMoeda;
    Query.ParamByName('NFF_TIPO').AsString             := pObjFinanceiro.NffTipo;
    Query.ParamByName('NFF_VALOR').AsCurrency           := pObjFinanceiro.NffValor;
    Query.ParamByName('NFF_TROCO').AsCurrency           := pObjFinanceiro.NffTroco;
    Query.ParamByName('NFF_VALOR_VENDA').AsCurrency     := pObjFinanceiro.NffValorVenda;
    Query.ParamByName('NFF_DT_EMISSAO').AsDateTime      := pObjFinanceiro.NffDtEmissao;
    Query.ParamByName('NFF_DT_VECTO').AsDateTime        := pObjFinanceiro.NffDtVecto;
    Query.ParamByName('NFF_USUARIO').AsInteger          := pObjFinanceiro.NffUsuario;
    Query.ParamByName('NFF_DT_LANCAMENTO').AsDateTime  := pObjFinanceiro.NffDtLancamento;
    Query.ParamByName('NFF_MOVIMENTAR').AsString       := pObjFinanceiro.NffMovimentar;
    Query.ParamByName('NFF_CAIXA').AsInteger           := pObjFinanceiro.NffCaixa;
    Query.ParamByName('NFF_INTEGRACAO').AsInteger      := pObjFinanceiro.NffIntegracao;
    Query.ParamByName('NFF_CNPJ_CREDENCIADORA').AsString := pObjFinanceiro.NffCnpjCredenciadora;
    Query.ParamByName('NFF_BANDEIRA').AsString         := pObjFinanceiro.NffBandeira;
    Query.ParamByName('NFF_CREDENCIADORA').AsString    := pObjFinanceiro.NffCredenciadora;
    Query.ParamByName('NFF_DOCUMENTO').AsString        := pObjFinanceiro.NffDocumento;
    Query.ParamByName('NFF_CONTA').AsInteger           := pObjFinanceiro.NffConta;
    Query.ParamByName('NFF_SEM_BX_ADM').AsString       := pObjFinanceiro.NffSemBxAdm;
    Query.ParamByName('NFF_PARCELA').AsString          := pObjFinanceiro.NffParcela;
    Query.ParamByName('NFF_NR_PARCELAS').AsInteger     := pObjFinanceiro.NffNrParcelas;
    Query.ParamByName('NFF_TEF').AsString              := pObjFinanceiro.NffTef;
    Query.ParamByName('NFF_ID_MOVIMENTO').AsInteger    := pObjFinanceiro.NffIdMovimento;
    Query.ParamByName('NFF_ADM_CARTAO').AsInteger      := pObjFinanceiro.NffAdmCartao;
    Query.ParamByName('NFF_PIX').AsInteger      := pObjFinanceiro.Nffpix;
    Query.ParamByName('NFF_TEF_NSU').AsString          := pObjFinanceiro.NffTefNSU;
    Query.ParamByName('NFF_CODIGO_AUT').AsString          := pObjFinanceiro.FNffCodigoAut;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vSeq;
end;

procedure ExcluirNotaFiscalFinanceiro(pNota: Integer; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_nota_fiscal_fin    ');
    Query.SQL.Add(' where                                               ');
    Query.SQL.Add('       (tb_nota_fiscal_fin.nff_empresa = :nff_empresa)   ');
    Query.SQL.Add('    and                                              ');
    Query.SQL.Add('       (tb_nota_fiscal_fin.nff_nota_fiscal = :nff_nota_fiscal)     ');
    Query.ParamByName('nff_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nff_nota_fiscal').AsInteger := pNota;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure LancarTrocoFinaneiro;
var
  vEspecieTroco: TEspecieMoeda;
  vValorTrocoTotal, vTrocoRestante, vTroco: Currency;
  registro: TBookMark;

  procedure ZerarTrocoFinanceiro;
  var
    Query: TFDQuery;
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' update tb_nota_fiscal_fin set   ');
      Query.SQL.Add('       nff_valor_venda = nff_valor,   ');
      Query.SQL.Add('       nff_troco = 0   ');
      Query.SQL.Add(' where   ');
      Query.SQL.Add('       (tb_nota_fiscal_fin.nff_empresa = :nff_empresa)     ');
      Query.SQL.Add('    and                                              ');
      Query.SQL.Add('       (tb_nota_fiscal_fin.nff_nota_fiscal = :nff_nota_fiscal)     ');
      Query.ParamByName('nff_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('nff_nota_fiscal').AsInteger := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
      Query.ExecSQL;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
  end;
begin
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ORIGEM.AsString <> 'MANUAL') then
    exit;
  vValorTrocoTotal := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_DIFERENCA.AsCurrency;
  // Se existir Troco
  if (vValorTrocoTotal > 0) then
  begin
    ZerarTrocoFinanceiro;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.Refresh;
    vEspecieTroco := UClassEspecieMoeda.RetornarEspecieMoedaTroco;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.DisableControls;
    try
      vTrocoRestante := vValorTrocoTotal;

      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.IndexFieldNames := 'nff_valor:D';
      // Primeiro lança na especie moeda utilizada pra troco
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.Filter := 'nff_especie_moeda = ' + IntToStr(vEspecieTroco.EspId);
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.Filtered := True;
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.First;
      while not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.Eof) do
      begin
        if (vTrocoRestante > DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_VALOR.AsCurrency) then
          vTroco := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_VALOR.AsCurrency
        else
          vTroco := vTrocoRestante;

        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.Edit;
        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_TROCO.AsCurrency := vTroco;
        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_VALOR_VENDA.AsCurrency := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_VALOR.AsCurrency - vTroco;
        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.Post;

        vTrocoRestante := vTrocoRestante - vTroco;
        if (vTrocoRestante < 0) then
          exit;
        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.Next;
      end;
      if (vTrocoRestante < 0) then
          exit;
      // Depois lança nas demais especie moeda
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.Filter := 'nff_especie_moeda <> ' + IntToStr(vEspecieTroco.EspId);
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.Filtered := True;
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.First;
      while not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.Eof) do
      begin
        if (vTrocoRestante > DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_VALOR.AsCurrency) then
          vTroco := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_VALOR.AsCurrency
        else
          vTroco := vTrocoRestante;

        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.Edit;
        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_TROCO.AsCurrency := vTroco;
        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_VALOR_VENDA.AsCurrency := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_VALOR.AsCurrency - vTroco;
        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.Post;

        vTrocoRestante := vTrocoRestante - vTroco;
        if (vTrocoRestante < 0) then
          exit;
        DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.Next;
      end;

    finally
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.Filter := EmptyStr;
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.Filtered := False;
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.IndexFieldNames := 'nff_sequencia';
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.EnableControls;
    end;

    UclassNotaFiscalEmitidaFinanceiro.GerarCreditoDiferenca;
  end;
end;

procedure LancarRecebimento(pValor: Currency);
var
  objRecebimento: TRecebimento;
  objRecebimentoItem: TRecebimentoItem;
  vIdRecebimento, vIdMov: Integer;
  vPercComissao, vDesCartao, vTaxa: Currency;
  vNotaFiscal: TNotaFiscalEmitida;
  vEspecieMoeda: TEspecieMoeda;
  vContaDebito, vContaCredito: Integer;
  vCartaoCredito: TCartaoCredito;
  vPessoa: TPessoa;
  vNatOp: TNaturezaOperacao;
begin
  vIDMov := 0;
  vPercComissao := 0;

  vEspecieMoeda := UClassEspecieMoeda.RetornarDadosEspecieMoeda(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_ESPECIE_MOEDA.AsInteger);
  try
    vDesCartao := 0;
    if ((DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_MOVIMENTAR.AsString = 'CC') or
        (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_MOVIMENTAR.AsString = 'CD'))
        and (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_SEM_BX_ADM.AsString = 'S') then
    begin
      vTaxa := UClassCartaoCredito.RetornarTxCartao(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_ADM_CARTAO.AsInteger,
                                                    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_NR_PARCELAS.AsInteger,
                                                    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_MOVIMENTAR.AsString,
                                                    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_BANDEIRA.AsString,
                                                    DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
      if (vTaxa >  0)then
        vDesCartao := Tglobal.GetInstance.Arredondar((DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_VALOR.AsCurrency * vTaxa / 100), 2);

      vIDMov := UClassNotaFiscalEmitidaFinanceiro.MovimentarConta(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_ESPECIE_MOEDA.AsInteger,
                                                  vEspecieMoeda.EspConta,
                                                  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_VALOR.AsCurrency,
                                                  (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_VALOR.AsCurrency - vDesCartao));
    end;


    // Alimentar plano de contas ativo
    if ((vEspecieMoeda.EspMovimentar = 'CC') or
        (vEspecieMoeda.EspMovimentar = 'CD')) and
        (vEspecieMoeda.EspAdmCartao > 0) then
    begin
      vCartaoCredito := UClassCartaoCredito.RetornarDadosCartaoCredito(vEspecieMoeda.EspAdmCartao);
      try
        vContaDebito := vCartaoCredito.CcPlanoContas;
      finally
        FreeAndNil(vCartaoCredito);
      end;
    end
    else
    begin
      vPessoa:= UClassPessoa.RetornarDadosPessoa(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PESSOA.AsInteger);
      try
        vContaDebito := vPessoa.PesContaReceber;
      finally
        FreeAndNil(vPessoa);
      end;
    end;
    if (vEspecieMoeda.EspPlanoContas > 0) then
      vContaCredito := vEspecieMoeda.EspPlanoContas
    else
    begin
      vNatOp := UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger);
      try
        vContaCredito := vNatOp.NopPlanoContas;
      finally
        FreeAndNil(vNatOp);
      end;
    end;

    objRecebimento := TRecebimento.Create;
    try
      objRecebimento.RecTipo            := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_TIPO.AsString;
      objRecebimento.RecStatus          := 'AB';
      objRecebimento.RecPessoa          := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PESSOA.AsInteger;
      objRecebimento.RecVendedor        := 0;
      objRecebimento.RecDtEmissao       := getDate;
      objRecebimento.RecDtVencimento    := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_DT_VECTO.AsDateTime;
      objRecebimento.RecDtLancamento    := getNow();
      objRecebimento.RecDocumento       := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString;
      objRecebimento.RecParcela         := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_PARCELA.AsString;
      objRecebimento.RecNrParcelas      := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_NR_PARCELAS.AsInteger;
      objRecebimento.RecValor           := pValor;
      objRecebimento.RecPercComissao    := vPercComissao;
      objRecebimento.RecValorComissao   := TGlobal.GetInstance.Arredondar(((pValor * vPercComissao) / 100), 2);;
      objRecebimento.RecValorDescCartao := vDesCartao;
      objRecebimento.RecAberto          := 'S';
      objRecebimento.RecUsuario         := TGlobal.GetInstance.UsuId;
      objRecebimento.RecOrigem          := 'NF.EMIT';
      objRecebimento.RecIdOrigem        := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
      objRecebimento.RecObservacao      := 'VENDIDO NO ' + vEspecieMoeda.EspDescricao + ' NF NR: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString;
      objRecebimento.RecSistema         := 'S';
      objRecebimento.RecNotaFiscal      := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
      objRecebimento.RecPagoCartao      := iif(((DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_TIPO.AsString = 'CC') or (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_TIPO.AsString ='CD')), 'S', 'N');
      objRecebimento.RecEspecieMoeda    := vEspecieMoeda.EspId;
      objRecebimento.RecMovimentar      := vEspecieMoeda.EspMovimentar;
      objRecebimento.RecIdMovimento     := iif(vIdMov > 0, vIDMov, DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_ID_MOVIMENTO.AsInteger);

      if ((objRecebimento.RecMovimentar = 'CC') or (objRecebimento.RecMovimentar = 'CD')) then
      begin
        objRecebimento.RecCartaoCredito := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_ADM_CARTAO.AsInteger;
        objRecebimento.RecIntegracao := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_INTEGRACAO.AsInteger;
        objRecebimento.RecCNPJCredenciadora := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_CNPJ_CREDENCIADORA.AsString;
        objRecebimento.RecBandeira := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_BANDEIRA.AsString;
        objRecebimento.RecTefNSU := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_DOCUMENTO.AsString;
        objRecebimento.RecCodigoAut := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_CODIGO_AUT.AsString;
        objRecebimento.RecCredenciadora := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_CREDENCIADORA.AsString;
      end;

      objRecebimento.RecPlanoContas  := vContaCredito;
      objRecebimento.RecContaCredito := vContaCredito;
      objRecebimento.RecContaDebito  := vContaDebito;

      vIdRecebimento := UClassRecebimento.IncluirRecebimento(objRecebimento, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
    finally
      FreeAndNil(objRecebimento);
    end;

    if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_TIPO.AsString = 'AV')
      or ((DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_SEM_BX_ADM.AsString = 'S')) then
    begin
      ObjRecebimentoItem := TRecebimentoItem.Create;
      try
        // Alimentar Objeto para passar por parametro
        ObjRecebimentoItem.RitRecebimento := vIdRecebimento;
        ObjRecebimentoItem.RitAcao := 'RC';
        ObjRecebimentoItem.RitDtAcao := getDate;
        ObjRecebimentoItem.RitDtLancamento := getNow;
        ObjRecebimentoItem.RitValor := pValor - vDesCartao;
        ObjRecebimentoItem.RitHistorico := 'BAIXADO PELA NUMERO NR: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString;
        ObjRecebimentoItem.RitOrigemMovimento := 'NF.EMIT';
        ObjRecebimentoItem.RitOrigemNumero := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
        ObjRecebimentoItem.RitUsuario := TGlobal.GetInstance.UsuId;
        ObjRecebimentoItem.RitEspecieMoeda := vEspecieMoeda.EspId;
        // Lançar Baixa no Recebimento
        UClassRecebimento.LancarBaixaRecebimento(ObjRecebimentoItem, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
      finally
        FreeAndnil(ObjRecebimentoItem);
      end;
    end
    else
    begin
//      UClassPedidoVenda.LancarMovimentacaoPlanoContas(vContaDebito,
//                                                      vContaCredito,
//                                                      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger,
//                                                      DMPedidoVendaFinanceiro.fdqryPESQUISAR_ESPECIE_MOEDAESP_DESCRICAO.AsString,
//                                                      'VENDA',
//                                                      getDate,
//                                                      pValor);
    end;

  finally
    FreeAndnil(vEspecieMoeda);
  end;
end;

procedure GerarRecebimentos();
var
  vTotalReceber, vTotalRecebido: Currency;
  registro: TBookMark;
begin
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ORIGEM.AsString <> 'MANUAL') then
    exit;
  // Garantir que excluiu qualquere recebimento gerado
  UClassRecebimento.ExcluirRecebimentosGerados('NF.EMIT',
                                                   DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                                   DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);

  // gerar recebimentos sistema S e sistema N
  vTotalRecebido := 0;
  vTotalReceber := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBER.AsCurrency, 2);

  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.IndexFieldNames := 'nff_tipo';
  registro := DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.GetBookmark;
  DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.DisableControls;
  try
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.First;
    while not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.Eof) do
    begin
      // Só lanca recebimento diferente de credito
      if (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_TIPO.AsString <> 'CR') then
      begin
        UClassNotaFiscalEmitidaFinanceiro.LancarRecebimento(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_VALOR.asCurrency);
      end;

      vTotalRecebido := vTotalRecebido + DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FINNFF_VALOR.asCurrency;

      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.Next;
    end;


  finally
    if (Registro <> nil) and (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.RecordCount > 0) then
    begin
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.GotoBookmark(Registro);
      DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.FreeBookmark(Registro);
    end;
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.IndexFieldNames := 'nff_sequencia';
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.EnableControls;
  end;

end;

function EfetuarRecebimentoCheque(pEspecieMoeda: TEspecieMoeda; pValor: Currency): Integer;
var
  vAberturaCheque: TParametro;
  vEspMoeda: Integer;
begin
  Result := 0;
  try
    vAberturaCheque.pInteger01  := 0;
    vAberturaCheque.pInteger02  := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PESSOA.AsInteger;
    vAberturaCheque.pInteger03  := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    if (pEspecieMoeda.EspPlanoContas > 0) then
      vAberturaCheque.pInteger04  := pEspecieMoeda.EspPlanoContas;
    vAberturaCheque.pInteger05  := pEspecieMoeda.EspId;
    vAberturaCheque.pInteger06  := 0;
    vAberturaCheque.pInteger07  := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VENDEDOR.AsInteger;
    vAberturaCheque.pCurrency01 := pValor;
    vAberturaCheque.pString01  := 'NF.EMIT';
    vAberturaCheque.pTransacao := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    FrmManChequeRecebido := TFrmManChequeRecebido.Create(nil, 'I', vAberturaCheque);
    if (FrmManChequeRecebido.ShowModal = mrOk) then
      Result := FrmManChequeRecebido.ParametroAbertura.pInteger01
    else
      Result := 0;
  finally
    FreeAndNil(FrmManChequeRecebido);
    TNotaFiscalEmitida.AbrirQueryLookups('A');
  end;
end;

procedure LancarFinanceiroPrazo(vEspecieMoeda: TEspecieMoeda; pCartaoCredito, pConta: Integer; pDoc: String = ''; dadosTef: TACBrTEFResp = nil; pBandeira: String = '');
var
  vFinanceiro: TNotaFiscalFinanceiro;
  vIDMov: Integer;
  msg: STring;
  vCartaoCredito: TCartaoCredito;
begin
  vIDMov := 0;
  DMRecebimento.fdmtbRECEBIMENTO.First;
  while not(DMRecebimento.fdmtbRECEBIMENTO.Eof) do
  begin
    vFinanceiro := TNotaFiscalFinanceiro.Create;
    try
      vFinanceiro.NffTipo := iif((vEspecieMoeda.EspMovimentar = 'CC') or (vEspecieMoeda.EspMovimentar = 'CD'), 'CC', 'DP');
      vFinanceiro.NffNotaFiscal  := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.Asinteger;
      vFinanceiro.NffEspecieMoeda := vEspecieMoeda.EspId;
      vFinanceiro.NffValor        := DMRecebimento.fdmtbRECEBIMENTOREC_VALOR.AsCurrency;
      vFinanceiro.NffTroco        := 0;
      vFinanceiro.NffValorVenda   := DMRecebimento.fdmtbRECEBIMENTOREC_VALOR.AsCurrency;
      vFinanceiro.NffDtEmissao    := getDate;
      vFinanceiro.NffDtVecto      := DMRecebimento.fdmtbRECEBIMENTOREC_DT_VENCIMENTO.AsDateTime;
      vFinanceiro.NffUsuario      := TGlobal.GetInstance.UsuId;
      vFinanceiro.NffDtLancamento := getNow;
      vFinanceiro.NffMovimentar   := vEspecieMoeda.EspMovimentar;
      vFinanceiro.NffCaixa        := 0;
      vFinanceiro.NffParcela      := DMRecebimento.fdmtbRECEBIMENTOREC_SEQ.AsString;
      vFinanceiro.NffNrParcelas   := DMRecebimento.fdmtbRECEBIMENTO.RecordCount;
      vFinanceiro.NffConta        := pConta;

      vFinanceiro.NffSemBxAdm     := vEspecieMoeda.EspSemBxAdm;
      vFinanceiro.NffTef          := 'N';
      vFinanceiro.NffIdMovimento  := vIdMov;
      vFinanceiro.NffAdmCartao    := pCartaoCredito;
      vFinanceiro.NffIntegracao   := 0;
      vFinanceiro.NffCnpjCredenciadora   := '';
      vFinanceiro.NffBandeira      := EmptyStr;
      vFinanceiro.NffCredenciadora := EmptyStr;
      vFinanceiro.NffDocumento     := iif((pDoc <> EmptyStr), pDoc, DMRecebimento.fdmtbRECEBIMENTOREC_DOCUMENTO.AsString);

      if Assigned(dadosTef) then
      begin
        vFinanceiro.NffTef          := 'S';
        vFinanceiro.NffIntegracao   := 1;
        if TGlobal.GetInstance.ValidarDocumento(msg, 'CNPJ', '', TGlobal.GetInstance.RemoveMascara(Trim(dadosTef.NFCeSAT.CNPJCredenciadora))) then
          vFinanceiro.NffCnpjCredenciadora := TGlobal.GetInstance.RemoveMascara(Trim(dadosTef.NFCeSAT.CNPJCredenciadora))
        else
        begin
          vCartaoCredito := UClassCartaoCredito.RetornarDadosCartaoCredito(pCartaoCredito);
          try
            vFinanceiro.NffCnpjCredenciadora := vCartaoCredito.CcCNPJ;
            vFinanceiro.NffCredenciadora := vCartaoCredito.CcDescricao;
          finally
            FreeAndNil(vCartaoCredito);
          end;
        end;
        vFinanceiro.NffBandeira := UClassTef.RetornarBandeira(dadosTef);

        vFinanceiro.NffDocumento := dadosTef.NSU;
      end
      else
      if (pCartaoCredito > 0) then
      begin
        vFinanceiro.NffAdmCartao := pCartaoCredito;
        vCartaoCredito := UClassCartaoCredito.RetornarDadosCartaoCredito(pCartaoCredito);
        try
          vFinanceiro.NffIntegracao := vCartaoCredito.CcIntegracao;
          vFinanceiro.NffCNPJCredenciadora := vCartaoCredito.CcCNPJ;
          if pBandeira <> '' then
            vFinanceiro.NffBandeira := pBandeira
          else
            vFinanceiro.NffBandeira := vCartaoCredito.CcBandeira;

          vFinanceiro.NffCredenciadora := vCartaoCredito.CcDescricao;
        finally
          FreeAndNil(vCartaoCredito);
        end;
      end;
      UClassNotaFiscalEmitidaFinanceiro.IncluirFinanceiro(vFinanceiro, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
    finally
      FreeAndNil(vFinanceiro);
    end;

    DMRecebimento.fdmtbRECEBIMENTO.Next;
  end;
end;

procedure LancarFinanceiroPrazoComParcelas(pEspecieMoeda: TEspecieMoeda; pValor: Currency);
var
  vAberturaPrazo: TParametro;
begin
  vAberturaPrazo.pCurrency01 := pValor;
  vAberturaPrazo.pString01 := pEspecieMoeda.EspMovimentar;
  vAberturaPrazo.pString02 := pEspecieMoeda.EspSemBxAdm;
  vAberturaPrazo.pString03 := pEspecieMoeda.EspDocCartao;
  vAberturaPrazo.pInteger01 := pEspecieMoeda.EspAdmCartao;
  vAberturaPrazo.pInteger02 := pEspecieMoeda.EspNrParcelas;
  vAberturaPrazo.pInteger03 := pEspecieMoeda.EspDias;
  vAberturaPrazo.pInteger04 := pEspecieMoeda.EspConta;
  vAberturaPrazo.pInteger05 := pEspecieMoeda.EspDiaVencimento;
  vAberturaPrazo.pString06  := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString;
  vAberturaPrazo.pData01    := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime;

  DMRecebimento.fdmtbRECEBIMENTO.Open;
  FrmManBalcaoPrazo := TFrmManBalcaoPrazo.Create(nil, 'A', vAberturaPrazo);
  try
    if (FrmManBalcaoPrazo.ShowModal = mrOk) then
    begin
      pValor := FrmManBalcaoPrazo.edtValor.Value;
      UClassNotaFiscalEmitidaFinanceiro.LancarFinanceiroPrazo(pEspecieMoeda,
                                                        FrmManBalcaoPrazo.ParametroAbertura.pInteger01,
                                                        FrmManBalcaoPrazo.ParametroAbertura.pInteger02,
                                                        FrmManBalcaoPrazo.edtDocumento.Text,
                                                        nil, FrmManBalcaoPrazo.ParametroAbertura.pString04);
    end;
  finally
    FreeAndNil(FrmManBalcaoPrazo);
    DMRecebimento.fdmtbRECEBIMENTO.Close;
  end;
end;

procedure LancarFinanceiroPrazoSemParcelamento(pEspecieMoeda: TEspecieMoeda; pValor: Currency);
var
  vAberturaMovBanc: TParametro;
  vAdmCartao, vConta: Integer;
  vNSU: String;
begin
  DMRecebimento.fdmtbRECEBIMENTO.Open;
  try
    // Se for cartão
    if (pEspecieMoeda.EspMovimentar = 'CC') or (pEspecieMoeda.EspMovimentar = 'CD')  then
    begin
      DMCartaoCredito.fdqryPESQUISA_CARTAO_CREDITO.open;
      if (DMCartaoCredito.fdqryPESQUISA_CARTAO_CREDITO.RecordCount = 0) then
      begin
        MostrarMsgAlerta('Tipo documento não permite parcelar e não possui Administradora Cartão cadastrada no sistema.');
        exit;
      end
      else
      if (pEspecieMoeda.EspAdmCartao > 0) then
      begin
        vAdmCartao := pEspecieMoeda.EspAdmCartao;
      end
      else
      begin
        FrmPesquisar := TFrmPesquisar.Create(nil, DMCartaoCredito.fdqryPESQUISA_CARTAO_CREDITO, 600, 400);
        try
          FrmPesquisar.Caption := FrmPesquisar.Caption + 'Administradoras Cartão';
          if (FrmPesquisar.ShowModal = mrOk) then
            vAdmCartao := DMCartaoCredito.fdqryPESQUISA_CARTAO_CREDITOCC_ID.AsInteger
          else
            exit;
        finally
          FreeAndNil(FrmPesquisar);
        end;
      end;
    end
    else
    begin
      vAdmCartao := pEspecieMoeda.EspAdmCartao;
    end;
    // Não encontrou busca parcelas Tipo Documento (Especie Moeda)
    if not(DMRecebimento.fdmtbRECEBIMENTO.RecordCount > 0) then
    begin
      if not(pEspecieMoeda.EspNrParcelas > 0) then
      begin
        MostrarMsgAlerta('Tipo documento não permite alterar parcelamento e não foi informado número de parcelas.');
        exit;
      end;
      vNSU := EmptyStr;
      if (pEspecieMoeda.EspDocCartao = 'S') then
      begin
        if not(inputQuery('Informe o Nr. Doc/NSU', 'Documento: ', vNSU)) then
          exit;

        if (Trim(vNSU) = EmptyStr) then
        begin
          MessageDlg('Número do Documento deve ser informado.', mtInformation, [mbOk], 0);
          exit;
        end;
      end;

      UClassRecebimento.GerarParcelasTemp(pEspecieMoeda.EspNrParcelas,
                                               pEspecieMoeda.EspDias,
                                               pEspecieMoeda.EspDiaVencimento,
                                               pValor,
                                               DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString,
                                               vNSU);
    end;

    if (pEspecieMoeda.EspSemBxAdm = 'S') then
    begin
      // Se Especie moeda já tem conta movimenta se não abre tela para escolher conta bancaria
      if (pEspecieMoeda.EspConta > 0) then
         UClassNotaFiscalEmitidaFinanceiro.LancarFinanceiroPrazo(pEspecieMoeda, vAdmCartao, pEspecieMoeda.EspConta)
      else
      begin
        vAberturaMovBanc.pCurrency01 := pValor;
        vAberturaMovBanc.pString01 := pEspecieMoeda.EspMovimentar;
        FrmManBalcaoMovBancario := TFrmManBalcaoMovBancario.Create(nil, 'A', vAberturaMovBanc);
        try
          if (FrmManBalcaoMovBancario.ShowModal = mrOk) then
          begin
            UClassNotaFiscalEmitidaFinanceiro.LancarFinanceiroPrazo(pEspecieMoeda, vAdmCartao, FrmManBalcaoMovBancario.ParametroAbertura.pInteger01);
          end;
        finally
          FreeAndNil(FrmManBalcaoMovBancario);
        end;
      end;
    end
    else
    begin
      UClassNotaFiscalEmitidaFinanceiro.LancarFinanceiroPrazo(pEspecieMoeda, vAdmCartao, 0);
    end;

  finally
    DMRecebimento.fdmtbRECEBIMENTO.Close;
  end;
end;

procedure AdicionarCreditosVendaFinanceiro(pRegistros: TCxGridDBTableView);
var
  AberturaBordero: TParametro;
  vFiltro, vSistema, vDoc: String;
  vPessoa: TPessoa;
  vFinanceiro: TNotaFiscalFinanceiro;
  ObjRecebimentoItem: TRecebimentoItem;
  vEspecieMoeda: TEspecieMoeda;
  I, vRec, vEsp, vPlanoContas: Integer;
  vValor: Currency;
begin
  if not(pRegistros.Controller.SelectedRecordCount > 0) then
    raise Exception.Create('Nenhum recebimento foi selecionado');

  for I := 0 to pRegistros.Controller.SelectedRecordCount - 1 do
  begin
    vValor    := Currency(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('VALOR_ABERTO').Index]);
    vRec    := Integer(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('REC_ID').Index]);
    vEsp    := Integer(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('REC_ESPECIE_MOEDA').Index]);
    vDoc    := String(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex, pRegistros.GetColumnByFieldName('REC_DOCUMENTO').Index]);

    // Incluir Registro Financeiro Pedido
    vEspecieMoeda := UClassEspecieMoeda.RetornarDadosEspecieMoeda(vEsp);
    try
      vFinanceiro := TNotaFiscalFinanceiro.Create;
      try
        vFinanceiro.NffNotaFiscal  := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.Asinteger;
        vFinanceiro.NffEspecieMoeda := vEspecieMoeda.EspId;
        vFinanceiro.NffTipo         := 'CR';
        vFinanceiro.NffValor        := vValor;
        vFinanceiro.NffTroco        := 0;
        vFinanceiro.NffValorVenda   := vValor;
        vFinanceiro.NffDtEmissao    := getDate;
        vFinanceiro.NffDtVecto      := getDate;
        vFinanceiro.NffUsuario      := TGlobal.GetInstance.UsuId;
        vFinanceiro.NffDtLancamento := getNow;
        vFinanceiro.NffMovimentar   := vEspecieMoeda.EspMovimentar;
        vFinanceiro.NffCaixa        := 0;
        vFinanceiro.NffParcela      := vEspecieMoeda.EspSigla;
        vFinanceiro.NffNrParcelas   := 0;
        vFinanceiro.NffTef          := 'N';
        vFinanceiro.NffIdMovimento  := vRec;
        vFinanceiro.NffDocumento    := vDoc;

        vFinanceiro.NffAdmCartao := 0;
        vFinanceiro.NffIntegracao   := 0;
        vFinanceiro.NffCnpjCredenciadora   := '';
        vFinanceiro.NffBandeira      := EmptyStr;
        vFinanceiro.NffCredenciadora := EmptyStr;

        UClassNotaFiscalEmitidaFinanceiro.IncluirFinanceiro(vFinanceiro, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);

      finally
        FreeAndNil(vFinanceiro);
      end;

      // Baixar Credito
      ObjRecebimentoItem := TRecebimentoItem.Create;
      try
        // Alimentar Objeto para passar por parametro
        ObjRecebimentoItem.RitRecebimento  := vRec;
        ObjRecebimentoItem.RitEspecieMoeda := vEspecieMoeda.EspId;
        ObjRecebimentoItem.RitAcao := 'RC';
        ObjRecebimentoItem.RitDtAcao := getDate;
        ObjRecebimentoItem.RitDtLancamento := getNow;
        ObjRecebimentoItem.RitValor := vValor;;
        ObjRecebimentoItem.RitHistorico := 'BAIXADO PELO NF.EMIT: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString;
        ObjRecebimentoItem.RitOrigemMovimento := 'NF.EMIT';
        ObjRecebimentoItem.RitOrigemNumero := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
        ObjRecebimentoItem.RitUsuario := TGlobal.GetInstance.UsuId;
        // Lançar Baixa no Recebimento
        UClassRecebimento.LancarBaixaRecebimento(ObjRecebimentoItem, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
        vSistema := 'S';

        // Atualizar recebimento com dados da venda
        UClassRecebimento.IncluirCreditoVenda(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                              vRec,
                                              vSistema,
                                              DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);

      finally
        FreeAndnil(ObjRecebimentoItem);
      end;

      // Movimentar Plano de contas
      if (vEspecieMoeda.EspPlanoContas > 0) then
        vPlanoContas := vEspecieMoeda.EspPlanoContas;

//      vPessoa:= UClassPessoa.RetornarDadosPessoa(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PESSOA.AsInteger);
//      try
//        UClassnoPedidoVenda.LancarMovimentacaoPlanoContas(vPessoa.PesContaCreditoRec,
//                                                        vPlanoContas,
//                                                        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger,
//                                                        vEspecieMoeda.EspDescricao,
//                                                        'VENDA',
//                                                        getDate,
//                                                        vValor);
//      finally
//        FreeAndNil(vPessoa);
//      end;
    finally
      FreeAndnil(vEspecieMoeda);
    end;
  end;
end;

procedure AbrirSelecionarCreditosFinanceiro();
var
  vAberturaCredito: TParametro;
begin
  try
    UClassRecebimento.AbrirQueryCreditosAbertos(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PESSOA.AsInteger, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
    vAberturaCredito.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PESSOA.AsInteger;
    FrmManSelecionarCredito := TFrmManSelecionarCredito.Create(nil, '', vAberturaCredito);
    try
      if (FrmManSelecionarCredito.ShowModal = mrOk) then
        UClassNotaFiscalEmitidaFinanceiro.AdicionarCreditosVendaFinanceiro(FrmManSelecionarCredito.cxgrdCadastroDBTableView1);
    finally
      FreeAndNil(FrmManSelecionarCredito);
    end;
  finally
    UClassRecebimento.FecharQueryCreditosAbertos;
    // Abrir Query Lista Valores Recebidos
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.Refresh;
    // Abrir Query Lista Valores Recebidos
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Refresh;
    DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.Refresh;
//    DMNotaFiscalEmitida.fdqryLISTA_MOVIMENTO_CONTA_BANC.Refresh;
//    DMNotaFiscalEmitida.fdqryLISTA_MOVIMENTO_CONTA_CX.Refresh;
    TNotaFiscalEmitida.CalcularValorNotaFiscal('A');

    // Se diferença maior que 0 gera crédito
//    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_DIFERENCA.AsCurrency > 0) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_TROCO.AsString = EmptyStr) then
//    begin
//      if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_TROCO.AsString = 'P') or (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_TROCO.AsString = '')  then
//        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_TROCO.AsString := EmptyStr
//      else
//        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_TROCO.AsString := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_TROCO.AsString;
//    end;
  end;
end;

procedure LancarFinanceiroNotaFiscal(pEspecieMoeda, pConta: Integer; pValor: Currency; pBandeira: String = '');
var
  vIDMov, vEspMoeda, vAdmCartao, vConta: Integer;
  vAberturaCheque, vAberturaPrazo: TParametro;
  vTotalReceber, vValorSistemaN, vValorEntSistemaN, vValorEntrada: Currency;
  vSistema, vDoc: String;
  vEspecieMoeda: TEspecieMoeda;
  vFinanceiro: TNotaFiscalFinanceiro;
  vCartao: TCartaoCredito;
  vNotaManual: Boolean;
begin
  vNotaManual := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ORIGEM.AsString = 'MANUAL') ;
  vEspecieMoeda := UClassEspecieMoeda.RetornarDadosEspecieMoeda(pEspecieMoeda);
  try
    vIDMov := 0;
    if (vEspecieMoeda.EspMovimentar = 'CX') or (vEspecieMoeda.EspMovimentar = 'CB') then
    begin
      if (vNotaManual) then
      begin
        vIDMov := UClassNotaFiscalEmitidaFinanceiro.MovimentarConta(vEspecieMoeda.EspId,
                                             pConta,
                                             pValor,
                                             pValor);
      end
      else
      begin
        vIDMov := -1;
      end;
    end
    else
    // Se especie moeda movimenta Cheque
    if (vEspecieMoeda.EspMovimentar = 'CH') then
    begin
      if not(vNotaManual) then
      begin
        raise Exception.Create('Apenas nota fiscal de origem MANUAL pode lançar cheques');
      end;
      vIDMov := UClassNotaFiscalEmitidaFinanceiro.EfetuarRecebimentoCheque(vEspecieMoeda, pValor);
    end
    else
    // Se especie moeda movimenta Prazo
    if (vEspecieMoeda.EspMovimentar = 'PZ') or
       (vEspecieMoeda.EspMovimentar = 'CC') or
       (vEspecieMoeda.EspMovimentar = 'CD') or
       (vEspecieMoeda.EspMovimentar = 'BL') then
    begin
      vAdmCartao := 0;
      // Se configurado pra parcelar abre tela parcelamento

      if (vEspecieMoeda.EspParcelar = 'S') then
      begin
        UClassNotaFiscalEmitidaFinanceiro.LancarFinanceiroPrazoComParcelas(vEspecieMoeda, pValor);
        vIDMov := 0;
      end
      else  //Se não configurado pra parcelar, gera recebimentos automaticamente
      begin
        UClassNotaFiscalEmitidaFinanceiro.LancarFinanceiroPrazoSemParcelamento(vEspecieMoeda, pValor);
        vIDMov := 0;
      end;
    end
    else
    // Se especie moeda movimenta Crédito
    if (vEspecieMoeda.EspMovimentar = 'CR') then
    begin
      if not(vNotaManual) then
      begin
        raise Exception.Create('Apenas nota fiscal de origem MANUAL pode selecionar créditos');
      end;
      vIDMov := 0;
      UClassNotaFiscalEmitidaFinanceiro.AbrirSelecionarCreditosFinanceiro();
      exit;
    end;

    if (vIDMov > 0) or (vIDMov = -1) then
    begin
    vFinanceiro := TNotaFiscalFinanceiro.Create;
      try
        vFinanceiro.NffNotaFiscal   := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.Asinteger;
        vFinanceiro.NffEspecieMoeda := vEspecieMoeda.EspId;
        vFinanceiro.NffTipo         := 'AV';
        vFinanceiro.NffValor        := pValor;
        vFinanceiro.NffTroco        := 0;
        vFinanceiro.NffValorVenda   := pValor;
        vFinanceiro.NffDtEmissao    := getDate;
        vFinanceiro.NffDtVecto      := getDate;
        vFinanceiro.NffUsuario      := TGlobal.GetInstance.UsuId;
        vFinanceiro.NffDtLancamento := getNow;
        vFinanceiro.NffMovimentar   := vEspecieMoeda.EspMovimentar;
        vFinanceiro.NffCaixa        := 0;
        vFinanceiro.NffParcela      := vEspecieMoeda.EspSigla;
        vFinanceiro.NffNrParcelas   := 0;
        vFinanceiro.NffTef          := 'N';
        vFinanceiro.NffIdMovimento  := vIdMov;
        vFinanceiro.NffDocumento     := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsString + '-' + vEspecieMoeda.EspSigla;

        vFinanceiro.NffSemBxAdm     := 'N';
        if (vEspecieMoeda.EspAdmCartao > 0) then
        begin
          vCartao := UClassCartaoCredito.RetornarDadosCartaoCredito(vEspecieMoeda.EspAdmCartao);
          try
            vFinanceiro.NffAdmCartao := vCartao.CcId;
            vFinanceiro.NffIntegracao := vCartao.CcIntegracao;
            vFinanceiro.NffCredenciadora := vCartao.CcDescricao;
            vFinanceiro.NffCnpjCredenciadora := vCartao.CcCNPJ;
          finally
            FreeAndNil(vCartao);
          end;
        end;
        vFinanceiro.NffBandeira := EmptyStr;
        vFinanceiro.NffTefNSU := EmptyStr;


        UClassNotaFiscalEmitidaFinanceiro.IncluirFinanceiro(vFinanceiro, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);

      finally
        FreeAndNil(vFinanceiro);
      end;
    end;
    // Abrir Query Lista Valores Recebidos
    // Abrir Query Lista Valores Recebidos
    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_FIN.Refresh;
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Refresh;
    DMNotaFiscalEmitida.fdqryLISTA_CHEQUE_RECEBIDO.Refresh;
//    DMNotaFiscalEmitida.fdqryLISTA_MOVIMENTO_CONTA_BANC.Refresh;
//    DMNotaFiscalEmitida.fdqryLISTA_MOVIMENTO_CONTA_CX.Refresh;
    TNotaFiscalEmitida.CalcularValorNotaFiscal('A');

    // Se diferença maior que 0 gera crédito
//    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_DIFERENCA.AsCurrency > 0) and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_TROCO.AsString = EmptyStr) then
//    begin
//      if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_TROCO.AsString = 'P') or (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_TROCO.AsString = '')  then
//        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_TROCO.AsString := EmptyStr
//      else
//        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_TROCO.AsString := DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_TROCO.AsString;
//    end;
  finally
    FreeAndNil(vEspecieMoeda);
  end;
end;

function RetornarTotalFinanceiro(pNota: Integer): Currency;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('  select                                          ');
    Query.SQL.Add('       sum(tb_nota_fiscal_fin.nff_valor) as valor ');
    Query.SQL.Add('  from tb_nota_fiscal_fin                         ');
    Query.SQL.Add('  where                                           ');
    Query.SQL.Add('  tb_nota_fiscal_fin.nff_empresa = :empresa       ');
    Query.SQL.Add('  and                                             ');
    Query.SQL.Add('  tb_nota_fiscal_fin.nff_nota_fiscal = :nota      ');

    Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nota').AsInteger := pNota;
    Query.Open;
    Result := Query.FieldByName('valor').AsCurrency;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AplicarDiferencaFinanceiro(pNota: Integer; pValor: Currency);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('  update tb_nota_fiscal_fin set                               ');
    Query.SQL.Add('    tb_nota_fiscal_fin.nff_valor =                            ');
    Query.SQL.Add('      (tb_nota_fiscal_fin.nff_valor + :valor),                ');
    Query.SQL.Add('    tb_nota_fiscal_fin.nff_valor_venda =                      ');
    Query.SQL.Add('      (tb_nota_fiscal_fin.nff_valor_venda + :valor)           ');
    Query.SQL.Add('  where                                                       ');
    Query.SQL.Add('  tb_nota_fiscal_fin.nff_empresa = :empresa                   ');
    Query.SQL.Add('  and                                                         ');
    Query.SQL.Add('  tb_nota_fiscal_fin.nff_sequencia =                          ');
    Query.SQL.Add('    (select first 1 F.nff_sequencia from tb_nota_fiscal_fin F ');
    Query.SQL.Add('     where F.nff_nota_fiscal = :nff_nota                      ');
    Query.SQL.Add('     order by F.nff_sequencia desc)                           ');

    Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nff_nota').AsInteger := pNota;
    Query.ParamByName('valor').AsCurrency := pValor;
    Query.ExecSql;
  finally
    FreeAndNil(Query);
  end;
end;

function CorrigirDiferencaFinanceiro(): Boolean;
var
  vDiferenca: Currency;
begin
  Result := False;
  // Consertar possivel diferença entre total da nota e financeiro
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_GERA_FINANCEIRO.AsString = 'S') and
     (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SUBSTITUIDA.AsString <> 'S') and
     (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_FINANCEIRO.AsCurrency < DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBER.AsCurrency) then
  begin
    vDiferenca := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBER.AsCurrency -
                   RetornarTotalFinanceiro(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger));


    if (vDiferenca <> 0) then
    begin
      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_COD_RETORNO.AsInteger = 865) then
      begin
        AplicarDiferencaFinanceiro(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger, vDiferenca);
      end
      else
      if (vDiferenca > -0.05) and (vDiferenca < 0.05) then
      begin
       AplicarDiferencaFinanceiro(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger, vDiferenca);
      end;
       Result := True;
    end;
  end;
end;

end.
