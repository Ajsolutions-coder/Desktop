unit UClassOrdemServicoFinanceiro;

interface

uses UDMBase, UClassGlobal, SysUtils, Classes, DB, FireDAC.Comp.Client, ACBrGAV,
  ACBrDeviceSerial, Dialogs, Controls, Forms, Variants,
  CxGridDBTableView, DateUtils, UClassEspecieMoeda, ACBrTEFComum, StrUtils, ACBrPIXBase,

  UClassStoneCobranca, UClassPessoa;

Type
  TOrdemServicoFinanceiro = Class
  Protected
    FOsfEmpresa: Integer;
    FOsfOrdemServico: Integer;
    FOsfSequencia: Integer;
    FOsfEspecieMeda: Integer;
    FOsfValor: Currency;
    FOsfTroco: Currency;
    FOsfValorVenda: Currency;
    FOsfDtEmissao: TDate;
    FOsfDtVecto: TDate;
    FOsfUsuario: Integer;
    FOsfDtLancamento: TDateTime;
    FOsfTipo: String;
    FOsfMovimentar: String;
    FOsfCaixa: Integer;
    FOsfIntegracao: Integer;
    FOsfCnpjCredenciadora: String;
    FOsfBandeira: String;
    FOsfCredenciadora: String;
    FOsfDocumento: String;
    FOsfSemBxAdm: String;
    FOsfParcela: String;
    FOsfNrParcelas: Integer;
    FOsfConta: Integer;
    FOsfTef: String;
    FOsfIdMovimento: Integer;
    FOsfAdmCartao: Integer;
    FOsfPagador: Integer;
    FOsfFechamento: Integer;
    FOsfCodigoPSP           : string;
    FOsfIdCarteiraDigital   : String;
    FOsfNomeCarteiraDigital : String;
    FOsfNSU: String;
    FOsfNrCartao : String;
    FOsfIdPagarMe: String;
    FOsfPix: Integer;
    FOsfStoneCode           : string;
    FOsfCodigoAut           : string;

  Published
    property OsffEmpresa: Integer read FOsfEmpresa write FOsfEmpresa;
    property OsfOrdemServico: Integer read FOsfOrdemServico write FOsfOrdemServico;
    property OsfSequencia: Integer read FOsfSequencia write FOsfSequencia;
    property OsfEspecieMoeda: Integer read FOsfEspecieMeda write FOsfEspecieMeda;
    property OsfValor: Currency read FOsfValor write FOsfValor;
    property OsfTroco: Currency read FOsfTroco write FOsfTroco;
    property OsfValorVenda: Currency read FOsfValorVenda write FOsfValorVenda;
    property OsfDtEmissao: TDate read FOsfDtEmissao write FOsfDtEmissao;
    property OsfDtVecto: TDate read FOsfDtVecto write FOsfDtVecto;
    property OsfUsuario: Integer read FOsfUsuario write FOsfUsuario;
    property OsfDtLancamento: TDateTime read FOsfDtLancamento write FOsfDtLancamento;
    property OsfTipo: String read FOsfTipo write FOsfTipo;
    property OsfMovimentar: String read FOsfMovimentar write FOsfMovimentar;
    property OsfCaixa: Integer read FOsfCaixa write FOsfCaixa;
    property OsfIntegracao: Integer read FOsfIntegracao write FOsfIntegracao;
    property OsfCnpjCredenciadora: String read FOsfCnpjCredenciadora write FOsfCnpjCredenciadora;
    property OsfBandeira: String read FOsfBandeira write FOsfBandeira;
    property OsfCredenciadora: String read FOsfCredenciadora write FOsfCredenciadora;
    property OsfDocumento: String read FOsfDocumento write FOsfDocumento;
    property OsfSemBxAdm: String read FOsfSemBxAdm write FOsfSemBxAdm;
    property OsfConta: Integer read FOsfConta write FOsfConta;
    property OsfParcela: String read FOsfParcela write FOsfParcela;
    property OsfNrParcelas: Integer read FOsfNrParcelas write FOsfNrParcelas;
    property OsfTef: String read FOsfTef write FOsfTef;
    property OsfIdMovimento: Integer read FOsfIdMovimento write FOsfIdMovimento;
    property OsfAdmCartao: Integer read FOsfAdmCartao write FOsfAdmCartao;
    property OsfFechamento: Integer read FOsfFechamento write FOsfFechamento;
    property OsfCodigoPSP           : string read FOsfCodigoPSP           write FOsfCodigoPSP;
    property OsfIdCarteiraDigital   : String read FOsfIdCarteiraDigital   write FOsfIdCarteiraDigital;
    property OsfNomeCarteiraDigital : String read FOsfNomeCarteiraDigital write FOsfNomeCarteiraDigital;
    property OsfNSU                 : String read FOsfNSU                 write FOsfNSU;
    property OsfNrCartao            : String read FOsfNrCartao            write FOsfNrCartao;
    property OsfPix                 : Integer read FOsfPix                write FOsfPix;
    property OsfIdPagarMe           : String read FOsfIdPagarMe           write FOsfIdPagarMe;
    property OsfStoneCode           : String read FOsfStoneCode           write FOsfStoneCode;
    property OsfCodigoAut           : String read FOsfCodigoAut           write FOsfCodigoAut;

    procedure IncluirMovCaixa(pTransacao: TFDTransaction);
    function IncluirFinanceiro(pTransacao: TFDTransaction): Integer;
    class function AjustarDataVencimento(DataVenc: TDateTime; pNaoGerarFimSemana: string): TDateTime;
    class procedure LancarMovimentacaoPlanoContas(pContaDebito, pContaCredito, pOrigemID: Integer; pHistorico, pOrigem: String; pData: TDate; pValor: Currency);
    class function MovimentarConta(pEspecieMoeda, pConta: Integer; pValorCaixa, pValor: Currency;
      pCodPSP: String = ''; pIDCD: String = ''; pNomeCD: String = ''; pTEFNSU: String = ''; pPIXID: Integer = 0; pIdPagarme: String = ''; pBandeira: String = ''; pCodigoAut: String = ''): Integer;
    class procedure AdicionarFinanceiro(pEspeciemoeda: TEspeciemoeda; pTipo: String; pIDMov, pPixID: Integer; pValor: Currency; pDadosTEF: TACBrTEFResp= nil; pDadosStone: TStoneCobranca = nil);
    class function EfetuarRecebimentoContaBancaria(pEspecieMoeda: TEspecieMoeda; pValor: Currency; pCodPSP: String = ''; pIDCD: String = ''; pNomeCD: String = ''; pTEFNSU: String = ''; pPIXID: Integer = 0; pIdPagarme: String = ''): Integer;
    class function EfetuarRecebimentoCheque(pEspecieMoeda: TEspecieMoeda; pValor: Currency): Integer;
    class function LancarCobVencimentoPIXPSP(pPSP, pConta: Integer; pDoc: String; pValor: Currency; pVencimento: TDateTime; pPessoa: TPessoa): Integer;
    class function LancarCobImediataPIXPSP(pPSP: Integer; pValor: Currency): Integer;
    class procedure LancarFinanceiroCarteiraDigitalTEF(pEspecieMoeda: TEspecieMoeda; pOs: integer; pValor: Double; pDadosTEF: TACBrTEFResp = nil; pDadosStone: TStoneCobranca = nil);
    class function LancarFinanceiroTEF(var pEspecieMoeda: TEspecieMoeda; pOS: integer; pValor: Double): Boolean;
    class function LancarFinanceiroPendenteTEFAPP(pOS: integer): Boolean;
    class function LancarFinanceiroTEFStoneConnect(pEspecieMoeda: TEspecieMoeda; pOS: integer; pValor: Double): Boolean;
    class procedure LancarFinanceiroPrazo(vEspecieMoeda: TEspecieMoeda; pCartaoCredito, pConta: Integer; pDoc: String = '';
  dadosTef: TACBrTEFResp = nil; pBandeira: String = ''; pCobPagarme: TStoneCobranca = nil);
    class procedure LancarFinanceiroPrazoSemParcelamento(pEspecieMoeda: TEspecieMoeda; pValor: Currency);
    class procedure LancarFinanceiroPrazoComParcelas(pEspecieMoeda: TEspecieMoeda; pValor: Currency);
    class procedure LancarFinanceiroOS(pEspecieMoeda, pConta: Integer; pValor: Currency);

    class procedure AbrirListaFinanceiro(pPedido: Integer);
    class procedure FecharListaFinanceiro;
    class procedure InformarFechamentoCaixa();
    class function PreencherTipoTroco(): Boolean;
    class procedure GerarCreditoDiferenca();
    class procedure LancarTroco();
    class function RetornarValorPermiteTroco(pOS: Integer): Currency;
    class procedure AbrirQueryListaRecebimentos(pPedido: Integer);
    class procedure FecharQueryListaRecebimentos();
    class procedure AbrirQueryListaCheques(pAberturaItem: TParametro);
    class procedure FecharQueryListaCheques();
    class procedure AbrirQueryMovContaBancaria(pAbertura: TParametro);
    class procedure FecharQueryMovContaBancaria();
    class procedure AbrirQueryListaParcelas(pOrdemServico: Integer);
    class procedure FecharQueryListaParcelas();
    class procedure AbrirQueryMovContaCaixa(pAbertura: TParametro);
    class procedure FecharQueryMovContaCaixa();
    class procedure AbrirQueryMovPlanoContas(pAbertura: TParametro);
    class procedure FecharQueryMovPlanoContas();
    class function SequencialOSParcelas(pPedido: Integer): Integer;
    class procedure IncluirParcela(pOrdemServico, pDias: Integer);
    class procedure ExcluirParcelas(pPedido: Integer);
    class procedure GerarParcelas(pPedido, pNrParcelas, pIntervaloDias: Integer);
    class function RetornarDescricaoParcelas(pPedido: Integer): string;
    class procedure LancarValorEntrada(pIdMov: Integer; pValor: Currency; pSistema, pTipoOs: string);
    class procedure ExcluirValorEntrada(pSistema: string);
    class procedure GerarRecebimentosAPrazo(pFormaPagto, pIdOrigem, pDevedor, pVendedor, pPlanoConta: Integer;
      pOrigem, pDocumento, pObservacao, pSistema, pTipoOs: string; pValorTotal, pPercComissao: Currency; pTransacao: TFDTransaction);
    class procedure LancarTrocoFinanceiro;
    class procedure LancarRecebimento(pValor: Currency; pSistema: String);
    class procedure GerarRecebimentos();
    class procedure ParcelarValorRestante();
    class function ExisteMovimentacaoCheque(var msg: string): Boolean;
    class procedure CancelarCheques();
    class procedure CancelarFinanceiro();
    class procedure ExcluirOrdemServicoFinanceiro(pOrdemServico: Integer; pTransacao: TFDTransaction);
    class procedure ExcluiFinanceiro();
    class procedure EmitirBoletosS(pConta, pEspecieMoeda: Integer);
    class procedure CarregarParcelasPDV(pValor: Currency);


    class procedure AdicionarCreditosOSFinanceiro(pRegistros: TCxGridDBTableView);
    class procedure AbrirSelecionarCreditosFinanceiro();
    class procedure RecalcularParcelas(pSeq: Integer);
  End;

  // Financeiro

implementation

// Financeiro

uses UDMOrdemServico, UClassOrdemServico, UClassMovimentoConta, UClassConta,
  UClassRecebimento, UClassChequeRecebido, UClassMovPlanoContas,
  UClassBoleto, UClassNotaFiscalEmitida, UDMRecebimento, UClassCliente,
  UDMCliente, UClassFormaPagto, UDMFormaPagto, UClassCartaoCredito, UClassTEF,
  UDMCartaoCredito, UntPesquisar, UManBalcaoMovBancaria, UManBalcaoPrazo,
  UClassNotaFiscalEmitidaFinanceiro, UManSelecionarCredito,
  UClassMovimentoCaixa, UDMTEF, UManChequeRecebido, frMsgTEF, UClassPagarMeApi,
  UClassPIXCobranca, UManTipoTroco, UClassFechamentoCaixa, UClassMaquinaCartao;

class procedure TOrdemServicoFinanceiro.AbrirQueryListaRecebimentos(pPedido: Integer);
begin
  DMOrdemServico.fdqryLISTA_RECEBIMENTO_SERV.Close;
  DMOrdemServico.fdqryLISTA_RECEBIMENTO_SERV.ParamByName('rec_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemServico.fdqryLISTA_RECEBIMENTO_SERV.ParamByName('id_origem').AsInteger := pPedido;
  DMOrdemServico.fdqryLISTA_RECEBIMENTO_SERV.Open();
end;

class procedure TOrdemServicoFinanceiro.FecharQueryListaRecebimentos();
begin
  DMOrdemServico.fdqryLISTA_RECEBIMENTO_SERV.Close;
end;

// Cheques
class procedure TOrdemServicoFinanceiro.AbrirQueryListaCheques(pAberturaItem: TParametro);
begin
  DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.Close;
  DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.ParamByName('id_origem').AsInteger := pAberturaItem.pInteger01;
  DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.Open();
end;

class procedure TOrdemServicoFinanceiro.FecharQueryListaCheques();
begin
  DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.Close;
end;

class procedure TOrdemServicoFinanceiro.AbrirQueryMovContaBancaria(pAbertura: TParametro);
begin
  DMOrdemServico.fdqryLISTA_MOVIMENTO_CONTA_BANC.Close;
  DMOrdemServico.fdqryLISTA_MOVIMENTO_CONTA_BANC.ParamByName('mov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemServico.fdqryLISTA_MOVIMENTO_CONTA_BANC.ParamByName('id_origem').AsInteger := pAbertura.pInteger01;
  DMOrdemServico.fdqryLISTA_MOVIMENTO_CONTA_BANC.Open();
end;

class procedure TOrdemServicoFinanceiro.FecharQueryMovContaBancaria();
begin
  DMOrdemServico.fdqryLISTA_MOVIMENTO_CONTA_BANC.Close;
end;

// Parcelas
class procedure TOrdemServicoFinanceiro.AbrirQueryListaParcelas(pOrdemServico: Integer);
begin
  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_PARCELAS.Close;
  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_PARCELAS.ParamByName('osp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_PARCELAS.ParamByName('osp_ordem_servico').AsInteger := pOrdemServico;
  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_PARCELAS.Open();
end;

class procedure TOrdemServicoFinanceiro.FecharQueryListaParcelas();
begin
  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_PARCELAS.Close;
end;

// Movimentos Conta Bancaria
class procedure TOrdemServicoFinanceiro.AbrirQueryMovContaCaixa(pAbertura: TParametro);
begin
  DMOrdemServico.fdqryLISTA_MOVIMENTO_CONTA_CX.Close;
  DMOrdemServico.fdqryLISTA_MOVIMENTO_CONTA_CX.ParamByName('mov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemServico.fdqryLISTA_MOVIMENTO_CONTA_CX.ParamByName('id_origem').AsInteger := pAbertura.pInteger01;
  DMOrdemServico.fdqryLISTA_MOVIMENTO_CONTA_CX.Open();
end;

class procedure TOrdemServicoFinanceiro.FecharQueryMovContaCaixa;
begin
  DMOrdemServico.fdqryLISTA_MOVIMENTO_CONTA_CX.Close;
end;

// Abrir Query Mov. Contas
class procedure TOrdemServicoFinanceiro.AbrirQueryMovPlanoContas(pAbertura: TParametro);
begin
  DMOrdemServico.fdqryLISTA_MOV_PLANO_CONTAS.Close;
  DMOrdemServico.fdqryLISTA_MOV_PLANO_CONTAS.ParamByName('mov_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemServico.fdqryLISTA_MOV_PLANO_CONTAS.ParamByName('mov_id_origem').AsInteger := pAbertura.pInteger01;
  DMOrdemServico.fdqryLISTA_MOV_PLANO_CONTAS.Open();
end;

class procedure  TOrdemServicoFinanceiro.FecharQueryMovPlanoContas();
begin
  DMOrdemServico.fdqryLISTA_MOV_PLANO_CONTAS.Close;
end;

class function TOrdemServicoFinanceiro.SequencialOSParcelas(pPedido: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrdemServico.fdtrnsOrdemServico;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_ordem_servico_parcelas.osp_sequencia), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_ordem_servico_parcelas                                                  ');
    Query.SQL.Add('where                                                                           ');
    Query.SQL.Add('  (tb_ordem_servico_parcelas.osp_empresa = :osp_empresa) and                   ');
    Query.SQL.Add('  (tb_ordem_servico_parcelas.osp_ordem_servico = :osp_ordem_servico)            ');
    Query.ParamByName('osp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('osp_ordem_servico').AsInteger := pPedido;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

class procedure TOrdemServicoFinanceiro.IncluirParcela(pOrdemServico, pDias: Integer);
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrdemServico.fdtrnsOrdemServico;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_ORDEM_SERVICO_PARCELAS (OSP_EMPRESA,       ');
    Query.SQL.Add('                                        OSP_ORDEM_SERVICO, ');
    Query.SQL.Add('                                        OSP_SEQUENCIA,     ');
    Query.SQL.Add('                                        OSP_DIAS)          ');
    Query.SQL.Add('                               values (:OSP_EMPRESA,       ');
    Query.SQL.Add('                                       :OSP_ORDEM_SERVICO, ');
    Query.SQL.Add('                                       :OSP_SEQUENCIA,     ');
    Query.SQL.Add('                                       :OSP_DIAS)          ');

    Query.ParamByName('osp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('osp_ordem_servico').AsInteger := pOrdemServico;
    Query.ParamByName('osp_sequencia').AsInteger := SequencialOSParcelas(pOrdemServico);;
    Query.ParamByName('osp_dias').AsInteger := pDias;
    Query.ExecSQL;

  finally
    FreeAndNil(Query);
  end;
end;

class procedure TOrdemServicoFinanceiro.ExcluirParcelas(pPedido: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrdemServico.fdtrnsOrdemServico;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_ordem_servico_parcelas      ');
    Query.SQL.Add(' where                                      ');
    Query.SQL.Add('   (osp_empresa = :osp_empresa) and         ');
    Query.SQL.Add('   (osp_ordem_servico = :osp_ordem_servico) ');
    Query.ParamByName('osp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('osp_ordem_servico').AsInteger := pPedido;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

class procedure TOrdemServicoFinanceiro.GerarParcelas(pPedido, pNrParcelas, pIntervaloDias: Integer);
var
  I, vPrazoDias: Integer;
begin
  // Excluir Parcelas
  TOrdemServicoFinanceiro.ExcluirParcelas(pPedido);
  vPrazoDias := pIntervaloDias;
  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_PARCELAS.Refresh;
  // Incluir Parcelas
  for I := 0 to Pred(pNrParcelas) do
  begin
    TOrdemServicoFinanceiro.IncluirParcela(pPedido, pIntervaloDias);
    pIntervaloDias := vPrazoDias + pIntervaloDias;
  end;
end;

class function TOrdemServicoFinanceiro.RetornarDescricaoParcelas(pPedido: Integer): string;
var
  vDescParcelas: string;
begin
  TOrdemServicoFinanceiro.AbrirQueryListaParcelas(pPedido);
  try
    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_PARCELAS.First;
    while not(DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_PARCELAS.Eof) do
    begin
      vDescParcelas := vDescParcelas + iif(vDescParcelas = EmptyStr, '', '/') + DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_PARCELASOSP_DIAS.AsString;
      DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_PARCELAS.Next;
    end;
  finally
    TOrdemServicoFinanceiro.FecharQueryListaParcelas;
  end;
  Result := vDescParcelas;
end;

class procedure TOrdemServicoFinanceiro.LancarValorEntrada(pIdMov: Integer; pValor: Currency; pSistema, pTipoOs: string);
var
  objRecebimento: TRecebimento;
  objRecebimentoItem: TRecebimentoItem;
  vIdRecebimento: Integer;
  vPercComissao: Currency;
begin
  vPercComissao := TGlobal.GetInstance.Arredondar((DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_COMISSAO.AsCurrency * 100 /
    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_TOTAL.AsCurrency), 2);
  objRecebimento := TRecebimento.Create;
  try
    objRecebimento.RecTipo := 'AV';
    objRecebimento.RecStatus := 'AB';
    objRecebimento.RecOSTipo := pTipoOs;
    if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_GARANTIA_TERCEIROS.AsString = 'S') and
      (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_FINANCEIRO_GARANTIDOR.AsString = 'S') and
      (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_GARANTIDOR.AsInteger > 0) then
      objRecebimento.RecPessoa := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_GARANTIDOR.AsInteger
    else
      objRecebimento.RecPessoa := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger;
    objRecebimento.RecVendedor := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VENDEDOR.AsInteger;
    objRecebimento.RecDtEmissao := getDate;
    objRecebimento.RecDtVencimento := getDate;
    objRecebimento.RecDtLancamento := getNow();
    objRecebimento.RecDocumento := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsString;
    objRecebimento.RecParcela := DMOrdemServico.fdqryPESQUISAR_ESPECIE_MOEDAESP_SIGLA.AsString;
    objRecebimento.RecValor := pValor;
    objRecebimento.RecPercComissao := vPercComissao;
    objRecebimento.RecValorComissao := TGlobal.GetInstance.Arredondar(((pValor * vPercComissao) / 100), 2);;
    objRecebimento.RecValorDescCartao := 0;
    objRecebimento.RecAberto := 'S';
    objRecebimento.RecUsuario := TGlobal.GetInstance.UsuId;
    objRecebimento.RecOrigem := 'O.S';
    objRecebimento.RecIdOrigem := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger;

    if DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_OBS_NFSE.AsString <> '' then
      objRecebimento.RecObservacao := 'RECEBIDO EM ' + DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINESP_DESCRICAO.AsString + ' NA O.S: ' +
        DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsString + ' - Obs.: ' + DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_OBS_NFSE.AsString
    else
      objRecebimento.RecObservacao := 'RECEBIDO EM ' + DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINESP_DESCRICAO.AsString + ' NA O.S: ' +
        DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsString;

    objRecebimento.RecSistema := pSistema;
    objRecebimento.RecPagoCartao := 'N';
    objRecebimento.RecEspecieMoeda := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_ESPECIE_MOEDA.AsInteger;
    objRecebimento.RecMovimentar := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_MOVIMENTAR.AsString;
    objRecebimento.RecIdMovimento := pIdMov;
    vIdRecebimento := UClassRecebimento.IncluirRecebimento(objRecebimento, DMOrdemServico.fdtrnsOrdemServico);
  finally
    FreeAndNil(objRecebimento);
  end;

  objRecebimentoItem := TRecebimentoItem.Create;
  try
    // Alimentar Objeto para passar por parametro
    objRecebimentoItem.RitRecebimento := vIdRecebimento;
    objRecebimentoItem.RitAcao := 'RC';
    objRecebimentoItem.RitDtAcao := getDate;
    objRecebimentoItem.RitDtLancamento := getNow;
    objRecebimentoItem.RitValor := pValor;
    objRecebimentoItem.RitHistorico := 'BAIXADO PELA O.S: ' + DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsString;
    objRecebimentoItem.RitOrigemMovimento := 'O.S';
    objRecebimentoItem.RitOrigemNumero := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger;
    objRecebimentoItem.RitUsuario := TGlobal.GetInstance.UsuId;
    objRecebimentoItem.RitEspecieMoeda := DMOrdemServico.fdqryPESQUISAR_ESPECIE_MOEDAESP_ID.AsInteger;
    // Lançar Baixa no Recebimento
    UClassRecebimento.LancarBaixaRecebimento(objRecebimentoItem, DMOrdemServico.fdtrnsOrdemServico);
  finally
    FreeAndNil(objRecebimentoItem);
  end;
end;

class procedure TOrdemServicoFinanceiro.ExcluirValorEntrada(pSistema: string);
var
  vAberturaCheque: TParametro;
begin
  if (pSistema = 'S') then
  begin
    if not(DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.RecordCount > 0) then
      Exit;

    // eXCLUIR CHEQUE OU MOVIMENTAÇÃO DE CAIXA REFERENTE À RECEBIMENTO
    if (DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_MOVIMENTAR.AsString = 'CX') or
      (DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_MOVIMENTAR.AsString = 'CB') then
    begin
      UClassMovimentoConta.ExcluirMovimentacaoConta(DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_ID_MOVIMENTO.AsInteger,
        DMOrdemServico.fdtrnsOrdemServico);
    end
    else if (DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_MOVIMENTAR.AsString = 'CH') then
    begin
      vAberturaCheque.pInteger01 := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_ID_MOVIMENTO.AsInteger;
      vAberturaCheque.pTransacao := DMOrdemServico.fdtrnsOrdemServico;
      try
        UClassChequeRecebido.IniciarCadastro('E', vAberturaCheque);
      finally
        UClassChequeRecebido.FinalizarCadastro('CON', 'E');
      end;
    end;

    TMovimentoCaixa.ExcluirMovimentacaoCaixaOrigem('O.S', DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_ORDEM_SERVICO.AsInteger,
      DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_SEQUENCIA.AsInteger, DMOrdemServico.fdtrnsOrdemServico);
    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Delete;
  end;
end;


class procedure TOrdemServicoFinanceiro.LancarMovimentacaoPlanoContas(pContaDebito, pContaCredito, pOrigemID: Integer; pHistorico, pOrigem: String; pData: TDate; pValor: Currency);
var
  objMovConta: TMovimentoPlanoContas;
begin
  if not(pContaCredito > 0) or not(pContaDebito > 0) then
    Exit;
  objMovConta := TMovimentoPlanoContas.Create;
  try
    objMovConta.MovContaDebito := pContaDebito;
    objMovConta.MovContaCredito := pContaCredito;
    objMovConta.MovStatus := 'P';
    objMovConta.MovDtEmissao := pData;
    objMovConta.MovDtCompensado := pData;
    objMovConta.MovDtAgendado := pData;
    objMovConta.MovDtLancamento := getNow;
    objMovConta.MovValor := pValor;
    objMovConta.MovCompensado := 'S';
    objMovConta.MovUsuario := TGlobal.GetInstance.UsuId;
    objMovConta.MovHistorico := 'MOVIMENTO REF ' + pHistorico + ' O.S: ' + DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsString;
    objMovConta.MovObservacao := EmptyStr;
    objMovConta.MovOrigem := pOrigem;
    objMovConta.MovIdOrigem := pOrigemID;

    objMovConta.MovId := UClassMovPlanoContas.RetornarIdMovimentoPlanoContas(pOrigem, pOrigemID,
      TFDTransaction(DMOrdemServico.fdqryTB_ORDEM_SERVICO.Transaction));
    UClassMovPlanoContas.IncluirMovimentacaoConta(objMovConta, TFDTransaction(DMOrdemServico.fdqryTB_ORDEM_SERVICO.Transaction));
  finally
    FreeAndNil(objMovConta);
  end;
end;

class procedure TOrdemServicoFinanceiro.GerarRecebimentosAPrazo(pFormaPagto, pIdOrigem, pDevedor, pVendedor, pPlanoConta: Integer;
  pOrigem, pDocumento, pObservacao, pSistema, pTipoOs: string; pValorTotal, pPercComissao: Currency; pTransacao: TFDTransaction);
var
  QueryParcelas, Query: TFDQuery;
  objRecebimentoItem: TRecebimentoItem;
  objRecebimento: TRecebimento;
  vFormaPagto: TFormaPagto;
  vNrParcelas, vIndiceParcelas, vQtdeIndice: Integer;
  vValorParcela, vValorTotalParcelado, vValorDescCartao, vValorComissao: Currency;
  vPessoaPix: TPessoa;
  vFinanceiro: TOrdemServicoFinanceiro;
  vCartaoCredito: TCartaoCredito;
begin
  vValorComissao := 0;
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
        QueryParcelas.SQL.Add('    tb_ordem_servico_parcelas.osp_empresa,                             ');
        QueryParcelas.SQL.Add('    tb_ordem_servico_parcelas.osp_ordem_servico,                       ');
        QueryParcelas.SQL.Add('    tb_ordem_servico_parcelas.osp_sequencia,                           ');
        QueryParcelas.SQL.Add('    tb_ordem_servico_parcelas.osp_dias                                 ');
        QueryParcelas.SQL.Add('from tb_ordem_servico_parcelas                                           ');
        QueryParcelas.SQL.Add('where                                                                  ');
        QueryParcelas.SQL.Add('   (                                                                   ');
        QueryParcelas.SQL.Add('      (tb_ordem_servico_parcelas.osp_empresa = :osp_empresa)           ');
        QueryParcelas.SQL.Add('   and                                                                 ');
        QueryParcelas.SQL.Add('      (tb_ordem_servico_parcelas.osp_ordem_servico = :osp_ordem_servico)');
        QueryParcelas.SQL.Add('   )                                                                   ');
        QueryParcelas.SQL.Add('order by tb_ordem_servico_parcelas.osp_sequencia                        ');
        QueryParcelas.ParamByName('osp_empresa').AsInteger := TGlobal.GetInstance.EmpId;
        QueryParcelas.ParamByName('osp_ordem_servico').AsInteger := pIdOrigem;
        QueryParcelas.Open();
        QueryParcelas.FetchAll;
        if (QueryParcelas.RecordCount <= 0) then
          raise Exception.Create('Pedido sem Parcelas.');
        vNrParcelas := QueryParcelas.RecordCount;

        // Se Numero de Parcelas = 0 e Valor a ser Parcelado > 0 disparo erro
        if (vNrParcelas = 0) and (pValorTotal > 0) then
          raise Exception.Create('Forma de Pagamento não pode parcelar o Valor à Prazo. VERIFIQUE!');

        // 4º -  SE EXISTIREM PARCELAS LANÇAR RECEBIMENTOS PARCELADOS
        if ((vNrParcelas > 0) and (pValorTotal > 0)) then
        begin
          vValorTotalParcelado := 0;
          vValorDescCartao := 0;
          vIndiceParcelas := 1;
          vValorComissao := 0;

          // Calcular valor da parcela
          vValorParcela := TGlobal.GetInstance.Arredondar((pValorTotal / vNrParcelas), 2);

          // Calcular valor da comissão da parcela
          vValorComissao := CalculaValorComissaoRecebimento(pPercComissao, vValorParcela);

          QueryParcelas.First;
          while not(QueryParcelas.Eof) do
          begin
            // Se for a ultima parcela Valor da Parcela será Valor total - Total Parcelado
            if (vIndiceParcelas = vNrParcelas) then
            begin
              vValorParcela := pValorTotal - vValorTotalParcelado;
              vValorComissao := CalculaValorComissaoRecebimento(pPercComissao, vValorParcela);
            end;

            // Alimenta Total Parcelado
            vValorTotalParcelado := vValorTotalParcelado + vValorParcela;
            Inc(vIndiceParcelas);

            vFinanceiro := TOrdemServicoFinanceiro.Create;
            try
              vFinanceiro.OsfFechamento := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_FECHAMENTO.AsInteger;
              vFinanceiro.OsfOrdemServico := pIdOrigem;
              vFinanceiro.OsfEspecieMoeda := vFormaPagto.FpgEspecieMoeda.EspId;
              vFinanceiro.OsfTipo := iif((vFormaPagto.FpgEspecieMoeda.EspMovimentar = 'CC') or (vFormaPagto.FpgEspecieMoeda.EspMovimentar = 'CD'),
                'CC', 'DP');
              vFinanceiro.OsfValor := vValorParcela;
              vFinanceiro.OsfTroco := 0;
              vFinanceiro.OsfValorVenda := vValorParcela;
              vFinanceiro.OsfDtEmissao := getDate;

              if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_DT_BASE_FIN.asDateTime > 0) then
                vFinanceiro.OsfDtVecto := AjustarDataVencimento(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_DT_BASE_FIN.AsDateTime + QueryParcelas.FieldByName('osp_dias').AsInteger, vFormaPagto.FpgNaoGerarFinalSemana)
              else
                vFinanceiro.OsfDtVecto := AjustarDataVencimento(getDate + QueryParcelas.FieldByName('osp_dias').AsInteger,  vFormaPagto.FpgNaoGerarFinalSemana);

              //vFinanceiro.OsfDtVecto := getDate + QueryParcelas.FieldByName('osp_dias').AsInteger;
              vFinanceiro.OsfUsuario := TGlobal.GetInstance.UsuId;
              vFinanceiro.OsfDtLancamento := getNow;
              vFinanceiro.OsfMovimentar := vFormaPagto.FpgEspecieMoeda.EspMovimentar;
              vFinanceiro.OsfCaixa := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CAIXA.AsInteger;
              vFinanceiro.OsfParcela := IntToStr(vIndiceParcelas - 1);
              vFinanceiro.OsfNrParcelas := vNrParcelas;
              vFinanceiro.OsfTef := 'N';
              vFinanceiro.OsfIdMovimento := 0;
              vFinanceiro.OsfDocumento := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsString + '-' + vFinanceiro.OsfParcela;

              vFinanceiro.OsfAdmCartao := 0;
              vFinanceiro.OsfIntegracao := 0;
              vFinanceiro.OsfCnpjCredenciadora := '';
              vFinanceiro.OsfBandeira := EmptyStr;
              vFinanceiro.OsfCredenciadora := EmptyStr;

              vFinanceiro.OsfAdmCartao := vFormaPagto.FpgEspecieMoeda.EspAdmCartao;
              if (vFinanceiro.OsfAdmCartao > 0) then
              begin
                vCartaoCredito := UClassCartaoCredito.RetornarDadosCartaoCredito(vFinanceiro.OsfAdmCartao);
                try
                  vFinanceiro.OsfIntegracao := vCartaoCredito.CcIntegracao;
                  vFinanceiro.OsfCnpjCredenciadora := vCartaoCredito.CcCNPJ;
                  vFinanceiro.OsfBandeira := vCartaoCredito.CcBandeira;
                  vFinanceiro.OsfCredenciadora := vCartaoCredito.CcDescricao;
                finally
                  FreeAndNil(vCartaoCredito);
                end;
              end;

              if (vFormaPagto.FpgEspecieMoeda.EspMovimentar = 'PV') then
              begin
                vPessoaPix := UClassPessoa.RetornarDadosPessoa(pDevedor);
                try
                  vFinanceiro.OsfTipo := 'PX';
                  vFinanceiro.OsfPix := TOrdemServicoFinanceiro.LancarCobVencimentoPIXPSP(vFormaPagto.FpgEspecieMoeda.EspPSP,
                                                                                          vFormaPagto.FpgEspecieMoeda.EspId,
                                                                                             vFinanceiro.OsfDocumento,
                                                                                             vFinanceiro.OsfValor,
                                                                                             vFinanceiro.OsfDtVecto,
                                                                                             vPessoaPix);
                finally
                  if Assigned(vPessoaPix) then
                    FreeAndNil(vPessoaPix)
                end;
              end;


              vFinanceiro.IncluirFinanceiro(pTransacao);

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
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Gerar Recebimentos: ' + E.Message);
    end;
  end;
end;

class procedure TOrdemServicoFinanceiro.LancarTrocoFinanceiro;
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
      Query.Transaction := DMOrdemServico.fdtrnsOrdemServico;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' update tb_ordem_servico_fin set   ');
      Query.SQL.Add('       osf_valor_venda = osf_valor,   ');
      Query.SQL.Add('       osf_troco = 0   ');
      Query.SQL.Add(' where   ');
      Query.SQL.Add('       (tb_ordem_servico_fin.osf_empresa = :osf_empresa)     ');
      Query.SQL.Add('    and                                              ');
      Query.SQL.Add('       (tb_ordem_servico_fin.osf_ordem_servico = :osf_ordem_servico)     ');
      Query.ParamByName('osf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('osf_ordem_servico').AsInteger := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger;
      Query.ExecSQL;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
  end;

begin
  if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TIPO_TROCO.AsString = 'D') then
    Exit;
  vValorTrocoTotal := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_DIFERENCA.AsCurrency;
  // Se existir Troco
  if (vValorTrocoTotal > 0) then
  begin
    vEspecieTroco := UClassEspecieMoeda.RetornarEspecieMoedaTroco;


    ZerarTrocoFinanceiro;
    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Refresh;

    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.DisableControls;
    try
      vTrocoRestante := vValorTrocoTotal;

      DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.IndexFieldNames := 'osf_valor:D';
      // Primeiro lança na especie moeda utilizada pra troco
      DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Filter := 'osf_especie_moeda = ' + IntToStr(vEspecieTroco.EspId);
      DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Filtered := True;
      DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.First;
      while not(DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Eof) do
      begin
        if (vTrocoRestante > DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_VALOR.AsCurrency) then
          vTroco := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_VALOR.AsCurrency
        else
          vTroco := vTrocoRestante;

        DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Edit;
        DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_TROCO.AsCurrency := vTroco;
        DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_VALOR_VENDA.AsCurrency :=
          DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_VALOR.AsCurrency - vTroco;
        DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Post;

        vTrocoRestante := vTrocoRestante - vTroco;
        if (vTrocoRestante < 0) then
          Exit;
        DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Next;
      end;
      if (vTrocoRestante < 0) then
        Exit;
      // Depois lança nas demais especie moeda
      DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Filter := 'osf_especie_moeda <> ' + IntToStr(vEspecieTroco.EspId);
      DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Filtered := True;
      DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.First;
      while not(DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Eof) do
      begin
        if (vTrocoRestante > DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_VALOR.AsCurrency) then
          vTroco := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_VALOR.AsCurrency
        else
          vTroco := vTrocoRestante;

        DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Edit;
        DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_TROCO.AsCurrency := vTroco;
        DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_VALOR_VENDA.AsCurrency :=
          DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_VALOR.AsCurrency - vTroco;
        DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Post;

        vTrocoRestante := vTrocoRestante - vTroco;
        if (vTrocoRestante < 0) then
          Exit;
        DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Next;
      end;

    finally
      DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Filter := EmptyStr;
      DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Filtered := False;
      DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.IndexFieldNames := 'osf_sequencia';
      DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.EnableControls;
    end;
  end;
end;

class procedure TOrdemServicoFinanceiro.LancarRecebimento(pValor: Currency; pSistema: String);
var
  objRecebimento: TRecebimento;
  objRecebimentoItem: TRecebimentoItem;
  vIdRecebimento, vIDMov: Integer;
  vPercComissao, vDesCartao, vTaxa: Currency;
  vNotaFiscal: TNotaFiscalEmitida;
  vEspecieMoeda: TEspecieMoeda;
  vContaDebito, vContaCredito: Integer;
  vCartaoCredito: TCartaoCredito;
  vPessoa: TPessoa;
begin
  vIDMov := 0;
  vPercComissao := 0;
  if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_TOTAL.AsCurrency > 0) then
    vPercComissao := TGlobal.GetInstance.Arredondar((DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_COMISSAO.AsCurrency * 100 /
      DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_TOTAL.AsCurrency), 2);

  vDesCartao := 0;
  if ((DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_MOVIMENTAR.AsString = 'CC') or
    (DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_MOVIMENTAR.AsString = 'CD')) and
    (DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_SEM_BX_ADM.AsString = 'S') then
  begin
    vTaxa := UClassCartaoCredito.RetornarTxCartao(DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_ADM_CARTAO.AsInteger,
      DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_NR_PARCELAS.AsInteger,
      DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_MOVIMENTAR.AsString,
      DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_BANDEIRA.AsString,
      DMOrdemServico.fdtrnsOrdemServico);
    if (vTaxa > 0) then
      vDesCartao := TGlobal.GetInstance.Arredondar((DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_VALOR.AsCurrency * vTaxa / 100), 2);

    vIDMov := TOrdemServicoFinanceiro.MovimentarConta(DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_ESPECIE_MOEDA.AsInteger,
      DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_CONTA.AsInteger, DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_VALOR.AsCurrency,
      (DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_VALOR.AsCurrency - vDesCartao));
  end;

  vEspecieMoeda := UClassEspecieMoeda.RetornarDadosEspecieMoeda(DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_ESPECIE_MOEDA.AsInteger);
  try
    // Alimentar plano de contas ativo
    if ((DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_MOVIMENTAR.AsString = 'CC') or
      (DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_MOVIMENTAR.AsString = 'CD')) and
      (DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_ADM_CARTAO.AsInteger > 0) then
    begin
      vCartaoCredito := UClassCartaoCredito.RetornarDadosCartaoCredito(DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_ADM_CARTAO.AsInteger);
      try
        vContaDebito := vCartaoCredito.CcPlanoContas;
      finally
        FreeAndNil(vCartaoCredito);
      end;
    end
    else
    begin
      vPessoa := UClassPessoa.RetornarDadosPessoa(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger);
      try
        vContaDebito := vPessoa.PesContaReceber;
      finally
        FreeAndNil(vPessoa);
      end;
    end;
    if (vEspecieMoeda.EspPlanoContas > 0) then
      vContaCredito := vEspecieMoeda.EspPlanoContas
    else
      vContaCredito := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_PLANO_CONTAS.AsInteger;

    objRecebimento := TRecebimento.Create;
    try
      objRecebimento.RecTipo := iif(DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_TIPO.AsString = 'PV', 'PX',
                                    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_TIPO.AsString);
      objRecebimento.RecStatus := 'AB';
      objRecebimento.RecPessoa := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger;
      objRecebimento.RecVendedor := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VENDEDOR.AsInteger;
      objRecebimento.RecDtEmissao := getDate;
      objRecebimento.RecDtVencimento := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_DT_VECTO.AsDateTime;
      objRecebimento.RecDtLancamento := getNow();
      objRecebimento.RecDocumento := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsString;
      objRecebimento.RecParcela := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_PARCELA.AsString;
      objRecebimento.RecNrParcelas := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_NR_PARCELAS.AsInteger;
      objRecebimento.RecValor := pValor;
      objRecebimento.RecPercComissao := vPercComissao;
      objRecebimento.RecValorComissao := TGlobal.GetInstance.Arredondar(((pValor * vPercComissao) / 100), 2);;
      objRecebimento.RecValorDescCartao := vDesCartao;
      objRecebimento.RecAberto := 'S';
      objRecebimento.RecUsuario := TGlobal.GetInstance.UsuId;
      objRecebimento.RecOrigem := 'O.S';
      objRecebimento.RecIdOrigem := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger;

      if DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_OBS_NFSE.AsString <> '' then
        objRecebimento.RecObservacao := 'VENDIDO EM ' + vEspecieMoeda.EspDescricao + ' O.S: ' + DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsString +
          ' - Obs.: ' + DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_OBS_NFSE.AsString
      else
        objRecebimento.RecObservacao := 'VENDIDO EM ' + vEspecieMoeda.EspDescricao + ' O.S: ' + DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsString;

      objRecebimento.RecSistema := pSistema;
      objRecebimento.RecPagoCartao := iif(((DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_TIPO.AsString = 'CC') or
        (DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_TIPO.AsString = 'CD')), 'S', 'N');
      objRecebimento.RecEspecieMoeda := vEspecieMoeda.EspId;
      objRecebimento.RecMovimentar := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_MOVIMENTAR.AsString;
      objRecebimento.RecIdMovimento := iif(vIDMov > 0, vIDMov, DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_ID_MOVIMENTO.AsInteger);

      if ((objRecebimento.RecMovimentar = 'CC') or (objRecebimento.RecMovimentar = 'CD')) then
      begin
        objRecebimento.RecCartaoCredito := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_ADM_CARTAO.AsInteger;
        objRecebimento.RecIntegracao := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_INTEGRACAO.AsInteger;
        objRecebimento.RecCNPJCredenciadora := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_CNPJ_CREDENCIADORA.AsString;
        objRecebimento.RecBandeira := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_BANDEIRA.AsString;
        objRecebimento.RecTefNSU := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_TEF_NSU.AsString;
        objRecebimento.RecCredenciadora := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_CREDENCIADORA.AsString;
      end
      else  // se não for cartão mas foi TEF
      if (DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_TEF.AsString = 'S') then
      begin
        objRecebimento.RecIntegracao := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_INTEGRACAO.AsInteger;
        objRecebimento.RecTefNSU := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_TEF_NSU.AsString;
      end;
      objRecebimento.RecTEf := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_TEF.AsString;
      objRecebimento.RecPlanoContas := vContaCredito;
      objRecebimento.RecContaCredito := vContaCredito;
      objRecebimento.RecContaDebito := vContaDebito;

      objRecebimento.RecPix := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_PIX.AsInteger;
      objRecebimento.RecIdPagarme := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_ID_PAGARME.AsString;
      objRecebimento.RecStoneCode := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_STONE_CODE.AsString;
      objRecebimento.RecCodigoAut := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_CODIGO_AUT.AsString;

      vIdRecebimento := UClassRecebimento.IncluirRecebimento(objRecebimento, DMOrdemServico.fdtrnsOrdemServico);
    finally
      FreeAndNil(objRecebimento);
    end;

    if (MatchStr(DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_TIPO.AsString, ['AV', 'PX'])) or
      ((DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_SEM_BX_ADM.AsString = 'S')) then
    begin
      objRecebimentoItem := TRecebimentoItem.Create;
      try
        // Alimentar Objeto para passar por parametro
        objRecebimentoItem.RitRecebimento := vIdRecebimento;
        objRecebimentoItem.RitAcao := 'RC';
        objRecebimentoItem.RitDtAcao := getDate;
        objRecebimentoItem.RitDtLancamento := getNow;
        objRecebimentoItem.RitValor := pValor - vDesCartao;
        objRecebimentoItem.RitHistorico := 'BAIXADO PELA O.S: ' + DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsString;
        objRecebimentoItem.RitOrigemMovimento := 'O.S';
        objRecebimentoItem.RitOrigemNumero := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger;
        objRecebimentoItem.RitUsuario := TGlobal.GetInstance.UsuId;
        objRecebimentoItem.RitEspecieMoeda := vEspecieMoeda.EspId;
        // Lançar Baixa no Recebimento
        UClassRecebimento.LancarBaixaRecebimento(objRecebimentoItem, DMOrdemServico.fdtrnsOrdemServico);
      finally
        FreeAndNil(objRecebimentoItem);
      end;
    end
    else
    begin
      TOrdemServicoFinanceiro.LancarMovimentacaoPlanoContas(vContaDebito, vContaCredito, DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger,
        DMOrdemServico.fdqryPESQUISAR_ESPECIE_MOEDAESP_DESCRICAO.AsString, 'O.S', getDate, pValor);
    end;

  finally
    FreeAndNil(vEspecieMoeda);
  end;
end;

class procedure TOrdemServicoFinanceiro.GerarRecebimentos();
var
  vTotalReceber, vValorServico, vTotalRecebido, vValorProdutos, vValorRec, vPercComissao, vValorParcelar: Currency;
  registro: TBookMark;
begin
  // Garantir que excluiu qualquere recebimento gerado
  UClassRecebimento.ExcluirRecebimentosGerados('O.S', DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger, DMOrdemServico.fdtrnsOrdemServico);
  // lançar troco em um ou mais registros Financeiro
  TOrdemServicoFinanceiro.LancarTrocoFinanceiro;

  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.IndexFieldNames := 'osf_tipo';
  registro := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.GetBookmark;
  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.DisableControls;
  try
    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.First;
    while not(DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Eof) do
    begin
      // Só lanca recebimento diferente de credito
      vValorRec := iif(DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_TIPO.AsString = 'AV',
        DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_VALOR_VENDA.AsCurrency, DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_VALOR.AsCurrency);

      if (DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_TIPO.AsString <> 'CR') then
      begin
        TOrdemServicoFinanceiro.LancarRecebimento(vValorRec, 'S');

      end;

      vTotalRecebido := vTotalRecebido + vValorRec;

      DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Next;
    end;

  finally
    if (registro <> nil) and (DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.RecordCount > 0) then
    begin
      DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.GotoBookmark(registro);
      DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.FreeBookmark(registro);
    end;
    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.IndexFieldNames := 'osf_sequencia';
    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.EnableControls;
  end;

end;

class procedure TOrdemServicoFinanceiro.ParcelarValorRestante();
var
  vValorParcelar, vPercComissao, vValorServico, vValorProdutos: Currency;
  // vNotaFiscal: TNotaFiscalEmitida;
  vPessoa: TPessoa;
  vFormaPagto: TFormaPagto;
  vPlanoContas: Integer;
begin
  vPercComissao := 0;

  TOrdemServico.CarregarDtBaseFinanceiro;

  if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_TOTAL.AsCurrency > 0) then
    vPercComissao := TGlobal.GetInstance.Arredondar((DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_COMISSAO.AsCurrency * 100 /
      DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_TOTAL.AsCurrency), 2);
  // Multiplica por -1 pois o restante é a diferença negativa, a diferença qdo positiva gera crédito
  vValorServico := (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_DIFERENCA.AsCurrency * -1);

  TOrdemServicoFinanceiro.GerarRecebimentosAPrazo(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_FORMA_PAGTO.AsInteger,
    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger, iif(((DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_GARANTIA_TERCEIROS.AsString = 'S') and
    (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_FINANCEIRO_GARANTIDOR.AsString = 'S') and (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_GARANTIDOR.AsInteger >
    0)), DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_GARANTIDOR.AsInteger, DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger),
    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VENDEDOR.AsInteger, DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_PLANO_CONTAS.AsInteger, 'O.S',
    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsString, DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_OBS_NFSE.AsString, 'N', 'S', vValorServico,
    vPercComissao, DMOrdemServico.fdtrnsOrdemServico);

  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Refresh;

  // Lançar Plano Contas
  vFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_FORMA_PAGTO.AsInteger);
  vPessoa := UClassPessoa.RetornarDadosPessoa(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger);
  try
    if (vFormaPagto.FpgEspecieMoeda.EspPlanoContas > 0) then
      vPlanoContas := vFormaPagto.FpgEspecieMoeda.EspPlanoContas
    else
      vPlanoContas := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_PLANO_CONTAS.AsInteger;

    TOrdemServicoFinanceiro.LancarMovimentacaoPlanoContas(vPessoa.PesContaReceber, vPlanoContas,
      DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger, vFormaPagto.FpgEspecieMoeda.EspDescricao, 'O.S', getDate, vValorParcelar);
  finally
    FreeAndNil(vPessoa);
    FreeAndNil(vFormaPagto);
  end;
end;

class function TOrdemServicoFinanceiro.ExisteMovimentacaoCheque(var msg: string): Boolean;
var
  ExisteMovimentacao: Boolean;
  Registros: Integer;
  Query: TFDQuery;
begin
  ExisteMovimentacao := False;
  Registros := 1;
  if (DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.RecordCount > 0) then
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMOrdemServico.fdtrnsOrdemServico;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('select count(*) as registros from tb_cheque_recebido_item ');
      Query.SQL.Add(' left outer join tb_cheque_recebido on (tb_cheque_recebido_item.chri_empresa = tb_cheque_recebido.chr_empresa) and ');
      Query.SQL.Add('                                        (tb_cheque_recebido_item.chri_cheque_recebido = tb_cheque_recebido.chr_id) ');
      Query.SQL.Add('where ');
      Query.SQL.Add('   (tb_cheque_recebido_item.chri_empresa = :chri_empresa) ');
      Query.SQL.Add('   and (tb_cheque_recebido_item.chri_cheque_recebido = :chri_cheque_recebido) ');
      Query.SQL.Add('   and (tb_cheque_recebido.chr_status <> ''CN'' ) ');
      DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.First;
      while not(DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.Eof) do
      begin
        Query.Close;
        Query.ParamByName('chri_empresa').AsInteger := TGlobal.GetInstance.EmpId;
        Query.ParamByName('chri_cheque_recebido').AsInteger := DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger;
        Query.Open;
        if (Query.RecordCount > 0) then
          Registros := Query.FieldByName('registros').AsInteger;
        if (Registros > 1) then
        begin
          msg := 'Não podemos cancelar a O.S, existe movimentação para o cheque: ' +
            DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE.AsString;
          ExisteMovimentacao := True;
          Result := ExisteMovimentacao;
          Exit;
        end;
        DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.Next;
      end;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;
  end;
  Result := ExisteMovimentacao;
end;

class procedure TOrdemServicoFinanceiro.CancelarCheques();
var
  Query: TFDQuery;
  objChequeRecebidoItem: TChequeRecebidoItem;
begin
  DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.Refresh;
  // Se existir cheque lançado no Borderô
  if (DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.RecordCount > 0) then
  begin
    DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.First;
    while not(DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.Eof) do
    begin
      if (DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDOCHR_STATUS.AsString = 'CN') then
      begin
        DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.Next;
        Continue;
      end;
      // (1) - Inseri registro de cancelamento de cheque no tb_cheque_recebido_item
      // Alimentar Objeto RecebimentoItem para inclusão do registro de Movimentação
      objChequeRecebidoItem := TChequeRecebidoItem.Create;
      try
        objChequeRecebidoItem.ChriChequeRecebido := DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger;
        objChequeRecebidoItem.ChriAcao := 'CN';
        objChequeRecebidoItem.ChriDtAcao := getDate;
        objChequeRecebidoItem.ChriHistorico := 'CANCELAMENTO CHEQUE RECEBIDO PELA OS NÚMERO: ' + DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsString;
        objChequeRecebidoItem.ChriDtLancamento := getNow();
        objChequeRecebidoItem.ChriOrigemMovimento := 'VENDA';
        objChequeRecebidoItem.ChriOrigemNumero := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger;
        objChequeRecebidoItem.ChriUsuario := TGlobal.GetInstance.UsuId;
        // Incluir Movimentação para o Cheque
        UClassChequeRecebido.IncluirMovimentacaoChequeRecebidoItem(objChequeRecebidoItem, DMOrdemServico.fdtrnsOrdemServico);
        // Cancela Plano Contas gerado por Cheque
        UClassMovPlanoContas.CancelarMovimentoPlanoContas('CHQ.REC', DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger,
          DMOrdemServico.fdtrnsOrdemServico);
      finally
        FreeAndNil(objChequeRecebidoItem);
      end;
      // (2) - Atualiza tb_cheque_recebido para cancelado
      UClassChequeRecebido.AlterarStatusSituacaoCheque(DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger, 'CN', 'CC',
        DMOrdemServico.fdtrnsOrdemServico);
      DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.Next;
    end;
  end;
end;

class procedure TOrdemServicoFinanceiro.CancelarFinanceiro();
var
  registro: TBookMark;
  vAbertura: TParametro;
  vStatusNF, mensagem: string;
begin
  // Verificar se recebimentos criados tem movimentações
  if (UClassRecebimento.ExisteMovimentacaoRecebimentoCriado(mensagem, 'O.S', DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger,
    TFDTransaction(DMOrdemServico.fdqryTB_ORDEM_SERVICO.Transaction))) then
    raise Exception.Create(mensagem);

  if (ExisteMovimentacaoCheque(mensagem)) then
    raise Exception.Create(mensagem);

  if (UClassBoleto.VerificarExisteBoletos('O.S', DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger,
    TFDTransaction(DMOrdemServico.fdqryTB_ORDEM_SERVICO.Transaction))) then
    raise Exception.Create('O.S possui Boletos Bancários.' + sLineBreak + 'Antes de cancelar faturamento do O.S é necessário cancelar os boletos.');

  // Cancelar Recebimentos Criados
  UClassRecebimento.CancelarRecebimentoCriado('O.S', DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger,
    TFDTransaction(DMOrdemServico.fdqryTB_ORDEM_SERVICO.Transaction));
  // Cancelar Movimentação de Contas
  UClassMovimentoConta.CancelarMovimentacaoConta('O.S', DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger,
    TFDTransaction(DMOrdemServico.fdqryTB_ORDEM_SERVICO.Transaction));

  TMovimentoCaixa.ExcluirMovimentacaoCaixaOrigem('O.S', DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger, 0,
                                                 TFDTransaction(DMOrdemServico.fdqryTB_ORDEM_SERVICO.Transaction));

  // Cancelar Movimentações de Plano de Contas Geradas pelo pedido
  UClassMovPlanoContas.CancelarMovimentoPlanoContas('O.S', DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger,
    TFDTransaction(DMOrdemServico.fdqryTB_ORDEM_SERVICO.Transaction));


  // Cancelar Cheques Recebidos
  TOrdemServicoFinanceiro.CancelarCheques;

  TOrdemServicoFinanceiro.ExcluirOrdemServicoFinanceiro(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger,
                                                             TFDTransaction(DMOrdemServico.fdqryTB_ORDEM_SERVICO.Transaction));
end;

class procedure TOrdemServicoFinanceiro.ExcluirOrdemServicoFinanceiro(pOrdemServico: Integer; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_ordem_servico_fin    ');
    Query.SQL.Add(' where                                               ');
    Query.SQL.Add('       (tb_ordem_servico_fin.osf_empresa = :osf_empresa)   ');
    Query.SQL.Add('    and                                              ');
    Query.SQL.Add('       (tb_ordem_servico_fin.osf_ordem_servico = :osf_ordem_servico)     ');

    Query.ParamByName('osf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('osf_ordem_servico').AsInteger := pOrdemServico;
    Query.ExecSQL;
    Query.Close;

    TMovimentoCaixa.ExcluirMovimentacaoCaixaOrigem('O.S', pOrdemServico, 0, pTransacao);
  finally
    FreeAndNil(Query);
  end;
end;

class procedure TOrdemServicoFinanceiro.ExcluiFinanceiro();
var
  registro: TBookMark;
  vAberturaCheque: TParametro;
begin
  try
    if (DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEM.Active) and (DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEM.State in [dsEdit]) then
    begin
      DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEM.Post;
    end;

    if (DMOrdemServico.fdqryLISTA_RECEBIMENTO_SERV.RecordCount > 0) then
      UClassRecebimento.ExcluirRecebimentosGerados('O.S', DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger, DMOrdemServico.fdtrnsOrdemServico);
    DMOrdemServico.fdqryLISTA_RECEBIMENTO_SERV.Refresh;

    // Excluir Movimentação de Contas
    UClassMovimentoConta.ExcluirMovimentacaoContaOrigem('O.S', DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger,
      DMOrdemServico.fdtrnsOrdemServico);
    // Excluir Movimentação de Plano de Contas
    UClassMovPlanoContas.ExcluirMovimentoPlanoContas('O.S', DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger, DMOrdemServico.fdtrnsOrdemServico);

    UClassBoleto.ExcluirBoletos('O.S', DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger, DMOrdemServico.fdtrnsOrdemServico);

    // Excluir Cheques
    if (DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.RecordCount > 0) then
    begin
      DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.First;
      while not(DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.Eof) do
      begin
        vAberturaCheque.pInteger01 := DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger;
        vAberturaCheque.pTransacao := DMOrdemServico.fdtrnsOrdemServico;
        try
          UClassChequeRecebido.IniciarCadastro('E', vAberturaCheque);
        finally
          UClassChequeRecebido.FinalizarCadastro('CON', 'E');
        end;
        DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.Next;
      end;
    end;
    DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.Refresh;

    TOrdemServicoFinanceiro.ExcluirOrdemServicoFinanceiro(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger,
      DMOrdemServico.fdtrnsOrdemServico);
    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Refresh;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Excluir Financeiro: ' + E.Message);
    end;
  end;
end;

class procedure TOrdemServicoFinanceiro.EmitirBoletosS(pConta, pEspecieMoeda: Integer);
var
  AberturaBordero: TParametro;
  registro, vBoletoAdd: Integer;
begin
  registro := DMOrdemServico.fdqryLISTA_RECEBIMENTO_SERVREC_ID.AsInteger;
  DMOrdemServico.fdqryLISTA_RECEBIMENTO_SERV.DisableControls;
  try
    if not(DMOrdemServico.fdqryLISTA_RECEBIMENTO_SERV.RecordCount > 0) then
      Exit;
    // Se Conta não informada Busca conta do primeiro Recebimento
    // OBS: Já foi verificado antes da chamada dessa função se todos os boletos selecionados possuem a mesma conta bancaria
    DMOrdemServico.fdqryLISTA_RECEBIMENTO_SERV.First;
    UClassBoleto.ConfigurarComponenteACBrBoleto(pConta);
    while not(DMOrdemServico.fdqryLISTA_RECEBIMENTO_SERV.Eof) do
    begin
      // Verificar se Recebimento já tem boleto vinculado
      if (DMOrdemServico.fdqryLISTA_RECEBIMENTO_SERVREC_BOLETO.AsInteger > 0) then
        vBoletoAdd := DMOrdemServico.fdqryLISTA_RECEBIMENTO_SERVREC_BOLETO.AsInteger
      else if (DMOrdemServico.fdqryLISTA_RECEBIMENTO_SERVREC_STATUS.AsString <> 'AB') or // Se Recebimento não estiver em aberto
        (DMOrdemServico.fdqryLISTA_RECEBIMENTO_SERVREC_TIPO.AsString = 'BL') or
      // Se Recebimento já for do tipo Boleto
        (DMOrdemServico.fdqryLISTA_RECEBIMENTO_SERVREC_TIPO.AsString = 'CR') or
      // Se Recebimento já for do tipo Crédito
        (DMOrdemServico.fdqryLISTA_RECEBIMENTO_SERVREC_DT_VENCIMENTO.AsDateTime < getDate) then // Se Recebimento estiver vencido
      begin
        DMOrdemServico.fdqryLISTA_RECEBIMENTO_SERV.Next; // Não Emite Boleto
        Continue;
      end
      else
        vBoletoAdd := UClassBoleto.GerarBoleto('O.S', pConta, DMOrdemServico.fdqryLISTA_RECEBIMENTO_SERVREC_ID.AsInteger, pEspecieMoeda,
          DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger, DMOrdemServico.fdtrnsOrdemServico);

      UClassBoleto.AdicionarBoleto(vBoletoAdd, DMOrdemServico.fdtrnsOrdemServico, 'IMPRIMIR');

      DMOrdemServico.fdqryLISTA_RECEBIMENTO_SERV.Next;
    end;
  finally
    DMOrdemServico.fdqryLISTA_RECEBIMENTO_SERV.Locate('rec_id', registro);
    DMOrdemServico.fdqryLISTA_RECEBIMENTO_SERV.EnableControls;
  end;
end;

class procedure TOrdemServicoFinanceiro.CarregarParcelasPDV(pValor: Currency);
var
  vValorParcelar, vValorParcelado: Currency;
begin
  // 1º - Verifica se cliente tem parcelas definidas
  // 2º - Verifica se Pedido tem forma de pagamento e pega suas parcelas
  // 3º - Se não existir parcelas nas opções acima gera 1 parcela para 30 dias

  DMRecebimento.fdmtbRECEBIMENTO.EmptyDataSet;
  vValorParcelar := pValor;

  UClassCliente.AbrirQueryListaParcelas(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger);
  try
    if (DMCliente.fdqryLISTA_CLIENTE_PARCELAS.RecordCount > 0) then
    begin
      vValorParcelado := 0;
      DMCliente.fdqryLISTA_CLIENTE_PARCELAS.First;
      while not(DMCliente.fdqryLISTA_CLIENTE_PARCELAS.Eof) do
      begin
        DMRecebimento.fdmtbRECEBIMENTO.Insert;
        DMRecebimento.fdmtbRECEBIMENTOREC_SEQ.AsInteger := DMCliente.fdqryLISTA_CLIENTE_PARCELASCLIP_SEQUENCIA.AsInteger;;
        DMRecebimento.fdmtbRECEBIMENTOREC_DOCUMENTO.AsString := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsString;
        DMRecebimento.fdmtbRECEBIMENTOREC_DIAS.AsInteger := DMCliente.fdqryLISTA_CLIENTE_PARCELASCLIP_DIAS.AsInteger;;
        DMRecebimento.fdmtbRECEBIMENTOREC_DT_VENCIMENTO.AsDateTime := getDate + DMCliente.fdqryLISTA_CLIENTE_PARCELASCLIP_DIAS.AsInteger;;
        // Se for a ultima parcela recebe o restante
        if (DMCliente.fdqryLISTA_CLIENTE_PARCELAS.RecordCount = DMCliente.fdqryLISTA_CLIENTE_PARCELAS.RecNo) then
          DMRecebimento.fdmtbRECEBIMENTOREC_VALOR.AsCurrency := vValorParcelar - vValorParcelado
        else
          DMRecebimento.fdmtbRECEBIMENTOREC_VALOR.AsCurrency :=
            TGlobal.GetInstance.Arredondar((vValorParcelar / DMCliente.fdqryLISTA_CLIENTE_PARCELAS.RecordCount), 2);

        vValorParcelado := vValorParcelado + DMRecebimento.fdmtbRECEBIMENTOREC_VALOR.AsCurrency;

        DMRecebimento.fdmtbRECEBIMENTO.Post;

        DMCliente.fdqryLISTA_CLIENTE_PARCELAS.Next;
      end;
      Exit;
    end;
  finally
    UClassCliente.FecharQueryListaParcelas;
  end;

  UClassFormaPagto.AbrirQueryListaParcelas(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_FORMA_PAGTO.AsInteger);
  try
    if (DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.RecordCount > 0) then
    begin
      vValorParcelado := 0;
      DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.First;
      while not(DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.Eof) do
      begin
        DMRecebimento.fdmtbRECEBIMENTO.Insert;
        DMRecebimento.fdmtbRECEBIMENTOREC_SEQ.AsInteger := DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELASFPGP_SEQUENCIA.AsInteger;;
        DMRecebimento.fdmtbRECEBIMENTOREC_DOCUMENTO.AsString := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsString;
        DMRecebimento.fdmtbRECEBIMENTOREC_DIAS.AsInteger := DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELASFPGP_PRAZO_DIAS.AsInteger;;
        DMRecebimento.fdmtbRECEBIMENTOREC_DT_VENCIMENTO.AsDateTime := getDate + DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELASFPGP_PRAZO_DIAS.
          AsInteger;;
        // Se for a ultima parcela recebe o restante
        if (DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.RecordCount = DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.RecNo) then
          DMRecebimento.fdmtbRECEBIMENTOREC_VALOR.AsCurrency := vValorParcelar - vValorParcelado
        else
          DMRecebimento.fdmtbRECEBIMENTOREC_VALOR.AsCurrency :=
            TGlobal.GetInstance.Arredondar((vValorParcelado / DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.RecordCount), 2);

        vValorParcelado := vValorParcelado + DMRecebimento.fdmtbRECEBIMENTOREC_VALOR.AsCurrency;

        DMRecebimento.fdmtbRECEBIMENTO.Post;

        DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.Next;
      end;
      Exit;
    end;
  finally
    UClassFormaPagto.FecharQueryListaParcelas;
  end;
end;

class procedure TOrdemServicoFinanceiro.AbrirSelecionarCreditosFinanceiro();
var
  vAberturaCredito: TParametro;
begin
  try
    UClassRecebimento.AbrirQueryCreditosAbertos(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger, DMOrdemServico.fdtrnsOrdemServico);
    vAberturaCredito.pInteger01 := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger;
    FrmManSelecionarCredito := TFrmManSelecionarCredito.Create(nil, '', vAberturaCredito);
    try
      if (FrmManSelecionarCredito.ShowModal = mrOk) then
        TOrdemServicoFinanceiro.AdicionarCreditosOSFinanceiro(FrmManSelecionarCredito.cxgrdCadastroDBTableView1);
    finally
      FreeAndNil(FrmManSelecionarCredito);
    end;
  finally
    UClassRecebimento.FecharQueryCreditosAbertos;
    // Abrir Query Lista Valores Recebidos
    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Refresh;
    // Abrir Query Lista Valores Recebidos
    DMOrdemServico.fdqryLISTA_RECEBIMENTO_SERV.Refresh;
    DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.Refresh;
    DMOrdemServico.fdqryLISTA_MOVIMENTO_CONTA_BANC.Refresh;
    DMOrdemServico.fdqryLISTA_MOVIMENTO_CONTA_CX.Refresh;
    DMOrdemServico.fdqryLISTA_MOV_PLANO_CONTAS.Refresh;

    // Se diferença maior que 0 gera crédito
    if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_DIFERENCA.AsCurrency > 0) and
      (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TIPO_TROCO.AsString = EmptyStr) then
    begin
      DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TIPO_TROCO.AsString := 'P';
    end;
  end;
end;

class procedure TOrdemServicoFinanceiro.AdicionarCreditosOSFinanceiro(pRegistros: TCxGridDBTableView);
var
  AberturaBordero: TParametro;
  vFiltro, vSistema, vDoc: String;
  vPessoa: TPessoa;
  vFinanceiro: TOrdemServicoFinanceiro;
  objRecebimentoItem: TRecebimentoItem;
  vEspecieMoeda: TEspecieMoeda;
  I, vRec, vEsp, vPlanoContas: Integer;
  vValor: Currency;
begin
  if not(pRegistros.Controller.SelectedRecordCount > 0) then
    raise Exception.Create('Nenhum recebimento foi selecionado');

  for I := 0 to pRegistros.Controller.SelectedRecordCount - 1 do
  begin
    vValor := Currency(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex,
      pRegistros.GetColumnByFieldName('VALOR_ABERTO').Index]);
    vRec := Integer(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex,
      pRegistros.GetColumnByFieldName('REC_ID').Index]);
    vEsp := Integer(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex,
      pRegistros.GetColumnByFieldName('REC_ESPECIE_MOEDA').Index]);
    vDoc := String(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex,
      pRegistros.GetColumnByFieldName('REC_DOCUMENTO').Index]);

    // Incluir Registro Financeiro Pedido
    vEspecieMoeda := UClassEspecieMoeda.RetornarDadosEspecieMoeda(vEsp);
    try
      vFinanceiro := TOrdemServicoFinanceiro.Create;
      try
        vFinanceiro.OsfFechamento := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_FECHAMENTO.AsInteger;
        vFinanceiro.FOsfOrdemServico := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger;
        vFinanceiro.OsfEspecieMoeda := vEspecieMoeda.EspId;
        vFinanceiro.OsfTipo := 'CR';
        vFinanceiro.OsfValor := vValor;
        vFinanceiro.OsfTroco := 0;
        vFinanceiro.OsfValorVenda := vValor;
        vFinanceiro.OsfDtEmissao := getDate;
        vFinanceiro.OsfDtVecto := getDate;
        vFinanceiro.OsfUsuario := TGlobal.GetInstance.UsuId;
        vFinanceiro.OsfDtLancamento := getNow;
        vFinanceiro.OsfMovimentar := vEspecieMoeda.EspMovimentar;
        vFinanceiro.OsfCaixa := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CAIXA.AsInteger;
        vFinanceiro.OsfParcela := vEspecieMoeda.EspSigla;
        vFinanceiro.OsfNrParcelas := 0;
        vFinanceiro.OsfTef := 'N';
        vFinanceiro.OsfIdMovimento := vRec;
        vFinanceiro.OsfDocumento := vDoc;

        vFinanceiro.OsfAdmCartao := 0;
        vFinanceiro.OsfIntegracao := 0;
        vFinanceiro.OsfCnpjCredenciadora := '';
        vFinanceiro.OsfBandeira := EmptyStr;
        vFinanceiro.OsfCredenciadora := EmptyStr;

        vFinanceiro.IncluirFinanceiro(DMOrdemServico.fdtrnsOrdemServico);

      finally
        FreeAndNil(vFinanceiro);
      end;

      // Baixar Credito
      objRecebimentoItem := TRecebimentoItem.Create;
      try
        // Alimentar Objeto para passar por parametro
        objRecebimentoItem.RitRecebimento := vRec;
        objRecebimentoItem.RitEspecieMoeda := vEspecieMoeda.EspId;
        objRecebimentoItem.RitAcao := 'RC';
        objRecebimentoItem.RitDtAcao := getDate;
        objRecebimentoItem.RitDtLancamento := getNow;
        objRecebimentoItem.RitValor := vValor;;
        objRecebimentoItem.RitHistorico := 'BAIXADO PELA OS: ' + DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsString;
        objRecebimentoItem.RitOrigemMovimento := 'O.S.';
        objRecebimentoItem.RitOrigemNumero := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger;
        objRecebimentoItem.RitUsuario := TGlobal.GetInstance.UsuId;
        // Lançar Baixa no Recebimento
        UClassRecebimento.LancarBaixaRecebimento(objRecebimentoItem, DMOrdemServico.fdtrnsOrdemServico);

        if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_NOTA_FISCAL_SERV.AsInteger > 0) then
          vSistema := 'S'
        else
          vSistema := 'N';

        // Atualizar recebimento com dados da venda
        UClassRecebimento.IncluirCreditoVenda(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger, vRec, vSistema, DMOrdemServico.fdtrnsOrdemServico);

      finally
        FreeAndNil(objRecebimentoItem);
      end;

      // Movimentar Plano de contas
      if (vEspecieMoeda.EspPlanoContas > 0) then
        vPlanoContas := vEspecieMoeda.EspPlanoContas
      else
        vPlanoContas := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_PLANO_CONTAS.AsInteger;

      vPessoa := UClassPessoa.RetornarDadosPessoa(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger);
      try
        TOrdemServicoFinanceiro.LancarMovimentacaoPlanoContas(vPessoa.PesContaCreditoRec, vPlanoContas,
          DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger, vEspecieMoeda.EspDescricao, 'O.S.', getDate, vValor);
      finally
        FreeAndNil(vPessoa);
      end;
    finally
      FreeAndNil(vEspecieMoeda);
    end;
  end;
end;


class procedure TOrdemServicoFinanceiro.RecalcularParcelas(pSeq: Integer);
var
  AberturaBordero: TParametro;
  registro, vQtdeParcelas: Integer;
  vFiltro: String;
  vValorParcela, vValorRestante, vValorTotalParcelar, vValorParcelado, vValorSistemaN: Currency;
begin
  vFiltro := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Filter;
  registro := DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_SEQUENCIA.AsInteger;
  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.DisableControls;
  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Filter := 'osf_tipo = ''DP''';
  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Filtered := True;
  try
    vValorParcela := 0;
    vQtdeParcelas := 0;
    vValorParcelado := 0;

    vValorTotalParcelar := TGlobal.GetInstance.Arredondar(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_TOTAL_RECEBER.AsCurrency, 2) -
      TGlobal.GetInstance.Arredondar(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_TOTAL_RECEBIDO.AsCurrency, 2);
    vValorRestante := vValorTotalParcelar;

    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.First;
    while not(DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Eof) do
    begin
      if (DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_SEQUENCIA.AsInteger <= pSeq) then
        vValorRestante := vValorRestante - DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_VALOR.AsCurrency
      else
        vQtdeParcelas := vQtdeParcelas + 1;

      DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.next;
    end;
    if not(vQtdeParcelas > 0) then
      Exit;
    vValorParcela := TGlobal.GetInstance.Arredondar((vValorRestante / vQtdeParcelas), 2);

    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Filtered := False;
    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Filter := 'osf_tipo = ''DP'' and osf_sequencia > ' + IntToStr(pSeq);
    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Filtered := True;

    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.First;
    while not(DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Eof) do
    begin
      DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Edit;
      DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_VALOR.AsCurrency := vValorParcela;
      vValorParcelado := vValorParcelado + vValorParcela;
      DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.next;
    end;
    // Jogar possivél diferença na ultima parcela
    vValorRestante := vValorRestante - vValorParcelado;
    if (vValorRestante <> 0) then
    begin
      DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Edit;
      DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_VALOR.AsCurrency :=
        DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FINOSF_VALOR.AsCurrency + vValorRestante;
      DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Post;
    end;
  finally
    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Filtered := False;
    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Filter := vFiltro;
    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Filtered := True;
    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Refresh;
    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Locate('osf_sequencia', registro);
    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.EnableControls;
  end;
end;

class procedure TOrdemServicoFinanceiro.AbrirListaFinanceiro(pPedido: Integer);
begin
  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Close;
  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.ParamByName('OSF_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.ParamByName('OSF_ORDEM_SERVICO').AsInteger := pPedido;
  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Open;
end;

class procedure TOrdemServicoFinanceiro.AdicionarFinanceiro(pEspeciemoeda: TEspeciemoeda; pTipo: String; pIDMov, pPixID: Integer; pValor: Currency; pDadosTEF: TACBrTEFResp= nil; pDadosStone: TStoneCobranca = nil);
var
  vFinanceiro: TOrdemServicoFinanceiro;
  vCartaoCredito: TCartaoCredito;
  msg: String;
begin
  vFinanceiro := TOrdemServicoFinanceiro.Create;
  try
    vFinanceiro.OsfFechamento   := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_FECHAMENTO.Asinteger;
    vFinanceiro.OsfOrdemServico := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.Asinteger;
    vFinanceiro.OsfEspecieMoeda := pEspeciemoeda.EspId;
    vFinanceiro.OsfTipo         := pTipo;
    vFinanceiro.OsfValor        := pValor;
    vFinanceiro.OsfTroco        := 0;
    vFinanceiro.OsfValorVenda   := pValor;
    vFinanceiro.OsfDtEmissao    := getDate;
    vFinanceiro.OsfDtVecto      := getDate;
    vFinanceiro.OsfUsuario      := TGlobal.GetInstance.UsuId;
    vFinanceiro.OsfDtLancamento := getNow;
    vFinanceiro.OsfMovimentar   := pEspeciemoeda.EspMovimentar;
    vFinanceiro.OsfCaixa        := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CAIXA.AsInteger;
    vFinanceiro.OsfParcela      := pEspeciemoeda.EspSigla;
    vFinanceiro.OsfNrParcelas   := 0;
    vFinanceiro.OsfTef          := 'N';
    vFinanceiro.OsfIdMovimento  := pIDMov;
    vFinanceiro.OsfDocumento     := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsString + '-' + iif(pEspeciemoeda.EspSigla<> EmptyStr, pEspeciemoeda.EspSigla, 'A');

    vFinanceiro.OsfSemBxAdm     := 'N';

    if pDadosTEF <> Nil then
    begin
      vFinanceiro.OsfDocumento := Copy(iif(pDadosTEF.NSU_TEF <> '', pDadosTEF.NSU_TEF, pDadosTEF.NSU), 1, 20);
      vFinanceiro.OsfSemBxAdm := 'N';
      vFinanceiro.OsfBandeira := EmptyStr;
      vFinanceiro.OsfCnpjCredenciadora := TGlobal.GetInstance.RemoveMascara(Trim(pDadosTef.NFCeSAT.CNPJCredenciadora));
      vFinanceiro.OsfCredenciadora := pDadosTEF.Rede;
      vFinanceiro.OsfTef := 'S';
      vFinanceiro.OsfIntegracao := 1;
      vFinanceiro.OsfCodigoPSP := pDadosTEF.CodigoPSP;
      vFinanceiro.OsfIdCarteiraDigital := pDadosTEF.IdCarteiraDigital;
      vFinanceiro.OsfNomeCarteiraDigital := pDadosTEF.NomeCarteiraDigital;
      vFinanceiro.OsfNSU := pDadosTEF.NSU;

      if TGlobal.GetInstance.ValidarDocumento(msg, 'CNPJ', '', TGlobal.GetInstance.RemoveMascara(Trim(pDadosTEF.NFCeSAT.CNPJCredenciadora))) then
      begin
        vFinanceiro.OsfCnpjCredenciadora := TGlobal.GetInstance.RemoveMascara(Trim(pDadosTef.NFCeSAT.CNPJCredenciadora));
        vCartaoCredito := UClassCartaoCredito.RetornarDadosCartaoCredito(0, vFinanceiro.OsfCnpjCredenciadora);
        try
          if (vCartaoCredito.CCId > 0) then
          begin
            vFinanceiro.OsfCredenciadora := vCartaoCredito.CcDescricao;
            vFinanceiro.OsfAdmCartao := vCartaoCredito.CCId;
          end;
        finally
          FreeAndNil(vCartaoCredito);
        end;
      end;
    end
    else
    if pDadosStone <> Nil then
    begin
      vFinanceiro.OsfDocumento := Copy(iif(pDadosStone.CPagNSU <> '', pDadosStone.CPagNSU, DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsString), 1, 20);
      vFinanceiro.OsfSemBxAdm := 'N';
      vFinanceiro.OsfAdmCartao := 0;
      vFinanceiro.OsfBandeira := EmptyStr;
      vFinanceiro.OsfCnpjCredenciadora := '';
      vFinanceiro.OsfCredenciadora := '';
      vFinanceiro.OsfTef := 'S';
      vFinanceiro.OsfIntegracao := 1;
      vFinanceiro.OsfCodigoPSP := '';
      vFinanceiro.OsfIdCarteiraDigital := '';
      vFinanceiro.OsfNomeCarteiraDigital := '';
      vFinanceiro.OsfNSU := pDadosStone.CPagNSU;
      vFinanceiro.OsfIdPagarMe := pDadosStone.CPagId;
    end;

    if (pEspeciemoeda.EspAdmCartao > 0) then
    begin
      vCartaoCredito := UClassCartaoCredito.RetornarDadosCartaoCredito(pEspeciemoeda.EspAdmCartao);
      try
        vFinanceiro.OsfAdmCartao := vCartaoCredito.CcId;
        vFinanceiro.OsfIntegracao := vCartaoCredito.CcIntegracao;
        vFinanceiro.OsfCredenciadora := vCartaoCredito.CcDescricao;
        vFinanceiro.OsfCnpjCredenciadora := vCartaoCredito.CcCNPJ;
      finally
        FreeAndNil(vCartaoCredito);
      end;
    end;
    vFinanceiro.OsfBandeira := EmptyStr;
    vFinanceiro.OsfNSU := EmptyStr;

    // se foi PIX - PSP
    if (pPixID > 0) then
    begin
      vFinanceiro.OsfTipo := 'PX';
      vFinanceiro.OsfPix := pPixID;
    end;

    vFinanceiro.IncluirFinanceiro(DMOrdemServico.fdtrnsOrdemServico);

  finally
    FreeAndNil(vFinanceiro);
  end;
end;

class function TOrdemServicoFinanceiro.EfetuarRecebimentoCheque(
  pEspecieMoeda: TEspecieMoeda; pValor: Currency): Integer;
var
  vAberturaCheque: TParametro;
  vEspMoeda: Integer;
begin
  Result := 0;
  try
    vAberturaCheque.pInteger01 := 0;
    vAberturaCheque.pInteger02 := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger;
    vAberturaCheque.pInteger03 := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger;
    if (pEspecieMoeda.EspPlanoContas > 0) then
      vAberturaCheque.pInteger04 := pEspecieMoeda.EspPlanoContas
    else
      vAberturaCheque.pInteger04 := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_PLANO_CONTAS.AsInteger;
    vAberturaCheque.pInteger05 := pEspecieMoeda.EspId;
    vAberturaCheque.pInteger06 := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CAIXA.AsInteger;
    vAberturaCheque.pInteger07 := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VENDEDOR.AsInteger;
    vAberturaCheque.pInteger08 := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_FECHAMENTO.AsInteger;
    vAberturaCheque.pCurrency01 := pValor;
    vAberturaCheque.pString01  := 'O.S';
    vAberturaCheque.pTransacao := DMOrdemServico.fdtrnsOrdemServico;
    FrmManChequeRecebido := TFrmManChequeRecebido.Create(nil, 'I', vAberturaCheque);
    if (FrmManChequeRecebido.ShowModal = mrOk) then
      Result := FrmManChequeRecebido.ParametroAbertura.pInteger01
    else
      Result := 0;
  finally
    FreeAndNil(FrmManChequeRecebido);
  end;
end;

class function TOrdemServicoFinanceiro.EfetuarRecebimentoContaBancaria(
  pEspecieMoeda: TEspecieMoeda; pValor: Currency; pCodPSP, pIDCD, pNomeCD,
  pTEFNSU: String; pPIXID: Integer; pIdPagarme: String): Integer;
var
  vAberturaMovBanc: TParametro;
begin
  Result := 0;
  // Se Especie moeda já tem conta movimenta se não abre tela para escolher conta bancaria
  if (pEspecieMoeda.EspConta > 0) then
  begin
    Result := TOrdemServicofinanceiro.MovimentarConta(pEspecieMoeda.EspId,
                                                          pEspecieMoeda.EspConta,
                                                          pValor,
                                                          pValor,
                                                          pCodPSP,
                                                          pIDCD,
                                                          pNomeCD,
                                                          pTEFNSU,
                                                          pPIXID,
                                                          pIdPagarme);
  end
  else
  begin
    vAberturaMovBanc.pCurrency01 := pValor;
    vAberturaMovBanc.pString01 := pEspecieMoeda.EspMovimentar;
    FrmManBalcaoMovBancario := TFrmManBalcaoMovBancario.Create(nil, 'A', vAberturaMovBanc);
    try
      if (FrmManBalcaoMovBancario.ShowModal = mrOk) then
      begin
        Result := TOrdemServicofinanceiro.MovimentarConta(pEspecieMoeda.EspId,
                                                FrmManBalcaoMovBancario.ParametroAbertura.pInteger01,
                                                FrmManBalcaoMovBancario.ParametroAbertura.pCurrency01,
                                                FrmManBalcaoMovBancario.ParametroAbertura.pCurrency01,
                                                pCodPSP,
                                                pIDCD,
                                                pNomeCD,
                                                pTEFNSU,
                                                pPIXID,
                                                pIdPagarme);
      end
      else
        Result := 0;
    finally
      FreeAndNil(FrmManBalcaoMovBancario);
    end;
  end;
end;

class procedure TOrdemServicoFinanceiro.FecharListaFinanceiro;
begin
  DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Close;
end;

class procedure TOrdemServicoFinanceiro.GerarCreditoDiferenca;
var
  ObjRecebimento: TRecebimento;
  vEspecieMoedaTroco: TEspecieMoeda;
  vPessoa: TPessoa;
  vPlanoContas: Integer;
begin
  ObjRecebimento := TRecebimento.Create;
  try
    ObjRecebimento.RecTipo           := 'CR';
    ObjRecebimento.RecStatus         := 'AB';
    ObjRecebimento.RecPessoa         := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger;
    ObjRecebimento.RecDtEmissao      := getDate;
    ObjRecebimento.RecDtVencimento   := getDate + 30;
    ObjRecebimento.RecDtLancamento   := getNow;
    ObjRecebimento.RecDocumento      := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsString + '-CR';
    ObjRecebimento.RecValor          := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_DIFERENCA.AsCurrency;
    ObjRecebimento.RecValorDesconto  := 0;
    ObjRecebimento.RecValorAcrescimo := 0;
    ObjRecebimento.RecUsuario        := TGlobal.GetInstance.UsuId;
    ObjRecebimento.RecAberto         := 'S';
    ObjRecebimento.RecHistorico      := 'INCLUSÃO DE CREDITO PELA OS: ' + DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsString;
    ObjRecebimento.RecOrigem         := 'O.S';
    ObjRecebimento.RecIdOrigem       := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger;
    ObjRecebimento.RecEspecieMoeda   := UClassEspecieMoeda.RetornarEspecieMoedaCredito;
    vEspecieMoedaTroco := UClassEspecieMoeda.RetornarDadosEspecieMoeda(ObjRecebimento.RecEspecieMoeda);
    try
      if (vEspecieMoedaTroco.EspPlanoContas > 0) then
        vPlanoContas := vEspecieMoedaTroco.EspPlanoContas
      else
        vPlanoContas := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_PLANO_CONTAS.AsInteger;
    finally
      FreeAndNil(vEspecieMoedaTroco);
    end;
    ObjRecebimento.RecPlanoContas   := vPlanoContas;
    UClassRecebimento.IncluirRecebimento(ObjRecebimento, DMOrdemServico.fdtrnsOrdemServico);
  finally
    FreeAndNil(ObjRecebimento);
  end;

  // Lançar Plano Contas
  vPessoa:= UClassPessoa.RetornarDadosPessoa(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger);
  try
    TOrdemServicoFinanceiro.LancarMovimentacaoPlanoContas(vPlanoContas,
                                                    vPessoa.PesContaCreditoRec,
                                                    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger,
                                                    'CREDITO',
                                                    'O.S',
                                                    getDate,
                                                    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_DIFERENCA.AsCurrency);
  finally
    FreeAndNil(vPessoa);
  end;
end;

function TOrdemServicoFinanceiro.IncluirFinanceiro(
  pTransacao: TFDTransaction): Integer;
var
  Query: TFDQuery;
  function SequencialFinanceiro(pPedido: Integer): Integer;
  var
    Query: TFDQuery;
    sequencial: Integer;
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := DMOrdemServico.fdtrnsOrdemServico;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('select coalesce(max(tb_ordem_servico_fin.osf_sequencia), 0) + 1 sequencial ');
      Query.SQL.Add('from tb_ordem_servico_fin                                                   ');
      Query.SQL.Add('where                                                                       ');
      Query.SQL.Add('  (tb_ordem_servico_fin.osf_empresa = :osf_empresa) and                   ');
      Query.SQL.Add('  (tb_ordem_servico_fin.osf_ordem_servico = :osf_ordem_servico)             ');
      Query.ParamByName('osf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('osf_ordem_servico').AsInteger := pPedido;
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
    Query.SQL.Add(' insert into TB_ORDEM_SERVICO_FIN (OSF_EMPRESA,                 ');
    Query.SQL.Add('                                 OSF_ORDEM_SERVICO,             ');
    Query.SQL.Add('                                 OSF_SEQUENCIA,                ');
    Query.SQL.Add('                                 OSF_ESPECIE_MOEDA,            ');
    Query.SQL.Add('                                 OSF_TIPO,                     ');
    Query.SQL.Add('                                 OSF_VALOR,                    ');
    Query.SQL.Add('                                 OSF_TROCO,                    ');
    Query.SQL.Add('                                 OSF_VALOR_VENDA,              ');
    Query.SQL.Add('                                 OSF_DT_EMISSAO,               ');
    Query.SQL.Add('                                 OSF_DT_VECTO,                 ');
    Query.SQL.Add('                                 OSF_USUARIO,                  ');
    Query.SQL.Add('                                 OSF_DT_LANCAMENTO,            ');
    Query.SQL.Add('                                 OSF_MOVIMENTAR,               ');
    Query.SQL.Add('                                 OSF_CAIXA,                    ');
    Query.SQL.Add('                                 OSF_INTEGRACAO,               ');
    Query.SQL.Add('                                 OSF_CNPJ_CREDENCIADORA,       ');
    Query.SQL.Add('                                 OSF_BANDEIRA,                 ');
    Query.SQL.Add('                                 OSF_CREDENCIADORA,            ');
    Query.SQL.Add('                                 OSF_DOCUMENTO,                ');
    Query.SQL.Add('                                 OSF_CONTA,                    ');
    Query.SQL.Add('                                 OSF_SEM_BX_ADM,               ');
    Query.SQL.Add('                                 OSF_PARCELA,                  ');
    Query.SQL.Add('                                 OSF_NR_PARCELAS,              ');
    Query.SQL.Add('                                 OSF_TEF,                      ');
    Query.SQL.Add('                                 OSF_ID_MOVIMENTO,             ');
    Query.SQL.Add('                                 OSF_FECHAMENTO,               ');
    Query.SQL.Add('                                 OSF_CODIGO_PSP,               ');
    Query.SQL.Add('                                 OSF_ID_CARTEIRA_DIGITAL,      ');
    Query.SQL.Add('                                 OSF_NOME_CARTEIRA_DIGITAL,    ');
    Query.SQL.Add('                                 OSF_TEF_NSU,                  ');
    Query.SQL.Add('                                 OSF_CODIGO_AUT,               ');
    Query.SQL.Add('                                 OSF_NR_CARTAO,                ');
    Query.SQL.Add('                                 OSF_PIX,                      ');
    Query.SQL.Add('                                 OSF_ID_PAGARME,               ');
    Query.SQL.Add('                                 OSF_STONE_CODE,               ');
    Query.SQL.Add('                                 OSF_ADM_CARTAO)               ');
    Query.SQL.Add('                        values (:OSF_EMPRESA,                  ');
    Query.SQL.Add('                                :OSF_ORDEM_SERVICO,             ');
    Query.SQL.Add('                                :OSF_SEQUENCIA,                ');
    Query.SQL.Add('                                :OSF_ESPECIE_MOEDA,            ');
    Query.SQL.Add('                                :OSF_TIPO,                     ');
    Query.SQL.Add('                                :OSF_VALOR,                    ');
    Query.SQL.Add('                                :OSF_TROCO,                    ');
    Query.SQL.Add('                                :OSF_VALOR_VENDA,              ');
    Query.SQL.Add('                                :OSF_DT_EMISSAO,               ');
    Query.SQL.Add('                                :OSF_DT_VECTO,                 ');
    Query.SQL.Add('                                :OSF_USUARIO,                  ');
    Query.SQL.Add('                                :OSF_DT_LANCAMENTO,            ');
    Query.SQL.Add('                                :OSF_MOVIMENTAR,               ');
    Query.SQL.Add('                                :OSF_CAIXA,                    ');
    Query.SQL.Add('                                :OSF_INTEGRACAO,               ');
    Query.SQL.Add('                                :OSF_CNPJ_CREDENCIADORA,       ');
    Query.SQL.Add('                                :OSF_BANDEIRA,                 ');
    Query.SQL.Add('                                :OSF_CREDENCIADORA,            ');
    Query.SQL.Add('                                :OSF_DOCUMENTO,                ');
    Query.SQL.Add('                                :OSF_CONTA,                    ');
    Query.SQL.Add('                                :OSF_SEM_BX_ADM,               ');
    Query.SQL.Add('                                :OSF_PARCELA,                  ');
    Query.SQL.Add('                                :OSF_NR_PARCELAS,              ');
    Query.SQL.Add('                                :OSF_TEF,                      ');
    Query.SQL.Add('                                :OSF_ID_MOVIMENTO,             ');
    Query.SQL.Add('                                :OSF_FECHAMENTO,               ');
    Query.SQL.Add('                                :OSF_CODIGO_PSP,               ');
    Query.SQL.Add('                                :OSF_ID_CARTEIRA_DIGITAL,      ');
    Query.SQL.Add('                                :OSF_NOME_CARTEIRA_DIGITAL,    ');
    Query.SQL.Add('                                :OSF_TEF_NSU,                  ');
    Query.SQL.Add('                                :OSF_CODIGO_AUT,               ');
    Query.SQL.Add('                                :OSF_NR_CARTAO,                ');
    Query.SQL.Add('                                :OSF_PIX,                      ');
    Query.SQL.Add('                                :OSF_ID_PAGARME,               ');
    Query.SQL.Add('                                :OSF_STONE_CODE,               ');
    Query.SQL.Add('                                :OSF_ADM_CARTAO)               ');

    // Prencher Parametros
    OsfSequencia := SequencialFinanceiro(OsfOrdemServico);
    Query.ParamByName('OSF_EMPRESA').AsInteger           := TGlobal.GetInstance.EmpId;
    Query.ParamByName('OSF_ORDEM_SERVICO').AsInteger     := OsfOrdemServico;
    Query.ParamByName('OSF_SEQUENCIA').AsInteger         := OsfSequencia;
    Query.ParamByName('OSF_ESPECIE_MOEDA').AsInteger     := OsfEspecieMoeda;
    Query.ParamByName('OSF_TIPO').AsString               := OsfTipo;
    Query.ParamByName('OSF_VALOR').AsCurrency            := OsfValor;
    Query.ParamByName('OSF_TROCO').AsCurrency            := OsfTroco;
    Query.ParamByName('OSF_VALOR_VENDA').AsCurrency      := OsfValorVenda;
    Query.ParamByName('OSF_DT_EMISSAO').AsDateTime       := OsfDtEmissao;
    Query.ParamByName('OSF_DT_VECTO').AsDateTime         := OsfDtVecto;
    Query.ParamByName('OSF_USUARIO').AsInteger           := OsfUsuario;
    Query.ParamByName('OSF_DT_LANCAMENTO').AsDateTime    := OsfDtLancamento;
    Query.ParamByName('OSF_MOVIMENTAR').AsString         := OsfMovimentar;
    Query.ParamByName('OSF_CAIXA').AsInteger             := OsfCaixa;
    Query.ParamByName('OSF_INTEGRACAO').AsInteger        := OsfIntegracao;
    Query.ParamByName('OSF_CNPJ_CREDENCIADORA').AsString := OsfCnpjCredenciadora;
    Query.ParamByName('OSF_BANDEIRA').AsString           := OsfBandeira;
    Query.ParamByName('OSF_CREDENCIADORA').AsString      := OsfCredenciadora;
    Query.ParamByName('OSF_DOCUMENTO').AsString          := OsfDocumento;
    Query.ParamByName('OSF_CONTA').AsInteger             := OsfConta;
    Query.ParamByName('OSF_SEM_BX_ADM').AsString         := OsfSemBxAdm;
    Query.ParamByName('OSF_PARCELA').AsString            := OsfParcela;
    Query.ParamByName('OSF_NR_PARCELAS').AsInteger       := OsfNrParcelas;
    Query.ParamByName('OSF_TEF').AsString                := OsfTef;
    Query.ParamByName('OSF_ID_MOVIMENTO').AsInteger      := OsfIdMovimento;
    Query.ParamByName('OSF_ADM_CARTAO').AsInteger        := OsfAdmCartao;
    Query.ParamByName('OSF_FECHAMENTO').AsInteger        := OsfFechamento;

    Query.ParamByName('OSF_CODIGO_PSP').AsString            := OsfCodigoPSP;
    Query.ParamByName('OSF_ID_CARTEIRA_DIGITAL').AsString   := OsfIdCarteiraDigital;
    Query.ParamByName('OSF_NOME_CARTEIRA_DIGITAL').AsString := OsfNomeCarteiraDigital;
    Query.ParamByName('OSF_ID_PAGARME').AsString            := OsfIdPagarMe;
    Query.ParamByName('OSF_STONE_CODE').AsString            := OsfStoneCode;
    Query.ParamByName('OSF_TEF_NSU').AsString               := OsfNSU;
    Query.ParamByName('OSF_CODIGO_AUT').AsString               := OsfCodigoAut;
    Query.ParamByName('OSF_NR_CARTAO').AsString             := OsfNrCartao;
    if (OsfPix > 0) then
      Query.ParamByName('OSF_PIX').AsInteger  := OsfPix;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  IncluirMovCaixa(pTransacao);

  Result := OsfSequencia;
end;


procedure TOrdemServicoFinanceiro.IncluirMovCaixa(pTransacao: TFDTransaction);
var
  vEspecieMoeda: TEspecieMoeda;
  objMovimentoCaixa: TMovimentoCaixa;
begin
  if (OsfFechamento > 0) then
  begin
    vEspecieMoeda := UClassEspecieMoeda.RetornarDadosEspecieMoeda(OsfEspecieMoeda);
    objMovimentoCaixa := TMovimentoCaixa.Create;
    try
      objMovimentoCaixa.MovDtEmissao := getDate;
      objMovimentoCaixa.MovValor := OsfValor;
      objMovimentoCaixa.MovCaixa := OsfCaixa;
      objMovimentoCaixa.MovEspecieMoeda := OsfEspecieMoeda;
      objMovimentoCaixa.MovFechamento := OsfFechamento;
      objMovimentoCaixa.MovDtLancamento := OsfDtLancamento;
      objMovimentoCaixa.MovStatus := 'A';
      objMovimentoCaixa.MovTipo := 'C';
      objMovimentoCaixa.MovUsuario := TGlobal.GetInstance.UsuId;
      objMovimentoCaixa.MovHistorico := Copy('MOVIMENTO REF ' + vEspecieMoeda.EspDescricao +
                                             ' O.S: ' + IntToStr(OsfOrdemServico) + ' SEQ.:' + IntToStr(OsfSequencia), 1, 100);
      objMovimentoCaixa.MovOrigem := 'O.S';
      objMovimentoCaixa.MovIdOrigem := OsfOrdemServico;
      objMovimentoCaixa.MovItemOrigem := OsfSequencia;
      objMovimentoCaixa.MovIdMovimento := OsfIdMovimento;
      objMovimentoCaixa.MovTroco := 'N';
      objMovimentoCaixa.IncluirMovimentacaoCaixa(pTransacao)

    finally
      FreeAndNil(objMovimentoCaixa);
      FreeAndNil(vEspecieMoeda);
    end;
  end;
end;

class procedure TOrdemServicoFinanceiro.InformarFechamentoCaixa;
var
  vFechamento: Integer;
  vCaixa: TConta;
begin
  // Se Pedido tem caixa busca o fechamento
  if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CAIXA.AsInteger > 0) then
  begin
    if not(UClassConta.VerificarAberturaCaixa(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CAIXA.AsInteger)) then
      raise Exception.Create('Não é possível informar fechamento de caixa - Verifique!');
    vFechamento := UClassFechamentoCaixa.RetornarIDFechamentoAberto(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CAIXA.AsInteger);
    if (vFechamento > 0) then
      DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_FECHAMENTO.AsInteger := vFechamento;
  end;
end;

class function TOrdemServicoFinanceiro.LancarCobImediataPIXPSP(pPSP: Integer;
  pValor: Currency): Integer;
var
  vPagtoPIX : TPixCobranca;
  vPessoa: TPessoa;
begin
  vPagtoPIX := TPixCobranca.Create;
  try
    try
//      if (Trim(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOME.asString) <> EmptyStr) then
//      begin
//        vPagtoPIX.PixNomePagador := Trim(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NOME.asString);
//        vPagtoPIX.PixCnpjCpf := TGlobal.GetInstance.RemoveMascara(Trim(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CPF_CNPJ.asString));
//      end
//      else
      if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger > 0) then
      begin
        vPessoa := UClassPessoa.RetornarDadosPessoa(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger);
        try
          vPagtoPIX.PixNomePagador := Trim(vPessoa.PesRSocialNome);
          vPagtoPIX.PixCnpjCpf := TGlobal.GetInstance.RemoveMascara(Trim(vPessoa.PesCnpjCpf));
          vPagtoPIX.PixPessoa := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger;
        finally
          FreeAndNil(vPessoa);
        end;
      end;
      vPagtoPIX.PixDocumento := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsString;
      vPagtoPIX.PixOrigem := 'O.S';
      vPagtoPIX.PixIdOrigem := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger;
      vPagtoPIX.PixValorDoc := pValor;
      vPagtoPIX.PixValor := pValor;
      vPagtoPIX.PixPsp := pPSP;

      vPagtoPIX.GerarCobrancaImediata;

      if (vPagtoPIX.PixStatusCobranca <> stcCONCLUIDA) then
        vPagtoPIX.PixId := 0;

      Result := vPagtoPIX.PixId;
    except
      on E: Exception do
      begin
        raise Exception.Create('Erro ao pagar com PIX PSP: ' + SlineBreak + E.Message);
      end;
    end;
  finally
    FreeAndNil(vPagtoPIX);
  end;
end;

class function TOrdemServicoFinanceiro.LancarCobVencimentoPIXPSP(pPSP, pConta: Integer;
  pDoc: String; pValor: Currency; pVencimento: TDateTime;
  pPessoa: TPessoa): Integer;
var
  vPagtoPIX : TPixCobranca;
begin
  vPagtoPIX := TPixCobranca.Create;
  try
    try
      vPagtoPIX.PixObjPessoa := pPessoa;
      vPagtoPIX.PixPessoa := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger;
      vPagtoPIX.PixOrigem := 'O.S';
      vPagtoPIX.PixIdOrigem := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger;
      vPagtoPIX.PixValor := pValor;
      vPagtoPIX.PixPsp := pPSP;
      vPagtoPIX.PixDocumento := pDoc;
      vPagtoPIX.PixDtVencimento := pVencimento;
//      vPagtoPIX.Transacao := DMPedidoVenda.fdtrnsPedidoVenda;

      vPagtoPIX.GerarCobrancaVencimento(pConta);
      Result := vPagtoPIX.PixId;
    except
      on E: Exception do
      begin
        raise Exception.Create('Erro ao gerar cobrança PIX Vencimento: ' + SlineBreak + E.Message);
      end;
    end;
  finally
    FreeAndNil(vPagtoPIX);
  end;
end;

class procedure TOrdemServicoFinanceiro.LancarFinanceiroCarteiraDigitalTEF(pEspecieMoeda: TEspecieMoeda;
  pOs: integer; pValor: Double; pDadosTEF: TACBrTEFResp = nil; pDadosStone: TStoneCobranca = nil);
var
  vIdMov: Integer;
  msg: String;
  vCartaoCredito: TCartaoCredito;
begin
  if pDadosTEF <> Nil then
  begin
    vIdMov := TOrdemServicoFinanceiro.EfetuarRecebimentoContaBancaria(pEspecieMoeda,
                                                                        pValor,
                                                                        pDadosTEF.CodigoPSP,
                                                                        pDadosTEF.IdCarteiraDigital,
                                                                        pDadosTEF.NomeCarteiraDigital,
                                                                        pDadosTEF.NSU);
  end
  else
  if pDadosStone <> Nil then
  begin
    vIdMov := TOrdemServicoFinanceiro.EfetuarRecebimentoContaBancaria(pEspecieMoeda,
                                                                        pValor,
                                                                        '',
                                                                        '',
                                                                        '',
                                                                        pDadosStone.CPagNSU,
                                                                        0,
                                                                        pDadosStone.CPagId);
  end;

  if (vIDMov > 0) then
  begin
     TOrdemServicoFinanceiro.AdicionarFinanceiro(pEspeciemoeda,
                                                 iif((pEspecieMoeda.EspMovimentar = 'PX'), 'PX', 'AV'),
                                                 vIDMov, 0, pValor, pDadosTef, pDadosStone);
  end;
end;


class procedure TOrdemServicoFinanceiro.LancarFinanceiroOS(pEspecieMoeda,
  pConta: Integer; pValor: Currency);
var
  vIDMov, vEspMoeda, vAdmCartao, vConta: Integer;
  vAberturaCheque, vAberturaPrazo: TParametro;
  vTotalReceber, vValorSistemaN, vValorEntSistemaN, vValorEntrada: Currency;
  vSistema, vDoc: String;
  vEspecieMoeda: TEspecieMoeda;
  vFinanceiro: TOrdemServicoFinanceiro;
  vFormaPagto: TFormaPagto;
  vAjustouFormapagto, vPagouTEF: Boolean;
  vPIXID: Integer;
  vMsg: String;
  vCartao: TCartaoCredito;
begin
  vPIXID := 0;
  vIDMov := 0;
  vEspecieMoeda := UClassEspecieMoeda.RetornarDadosEspecieMoeda(pEspecieMoeda);
  try
    // Validar
    if not(vEspecieMoeda.ValidarValor(pValor, vMsg)) then
    begin
      TGlobal.MostrarMsgAlerta(vMsg);
      exit;
    end;
    // Se especie moeda movimenta TEF
    if (vEspecieMoeda.EspTEF = 'S') then
    begin
      if (vEspecieMoeda.EspIntegracaoTEF = 'STONE_CONNECT') or (vEspecieMoeda.EspIntegracaoTEF = 'TEF_APP')  then
      begin
        try
          vPagouTEF := TOrdemServicoFinanceiro.LancarFinanceiroTEFStoneConnect(vEspecieMoeda,
                                                                               DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger,
                                                                               pValor);
          if not(vPagouTEF) then
            exit;

          vIDMov := 0;
        except
          on E: Exception do
          begin
            raise Exception.Create('Erro ao pagar com Stone Connect: ' +  TGlobal.GetInstance.TraduzirErro(E.Message, nil));
          end;
        end;

      end
      else
      begin
        try
          vPagouTEF := TOrdemServicoFinanceiro.LancarFinanceiroTEF(vEspecieMoeda,
                                                                   DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger,
                                                                   pValor);
          if not(vPagouTEF) then
            exit;

          vIDMov := 0;
        except
          on E: Exception do
          begin
            DMTEF.ACBrTEFD1.CancelarTransacoesPendentes;
            raise Exception.Create('Erro ao pagar com TEF: ' +  TGlobal.GetInstance.TraduzirErro(E.Message, nil));
          end;
        end;
      end;
    end
    else
    if (vEspecieMoeda.EspMovimentar = 'CX') and (pConta > 0) then
    begin
      vIDMov := TOrdemServicoFinanceiro.MovimentarConta(vEspecieMoeda.EspId, pConta,
        pValor, pValor);
    end
    else
    // Se especie moeda movimenta PX cobrança imediata
    if (vEspecieMoeda.EspMovimentar = 'PX') then
    begin
      vPIXID := 0;
      // Se for PIX - PSP
      if (vEspecieMoeda.EspPixPsp = 'S') then
      begin
        vPIXID := TOrdemServicoFinanceiro.LancarCobImediataPIXPSP(vEspecieMoeda.EspPSP, pValor);
        if not(vPIXID > 0) then
          Exit;
      end;
      vIDMov := TOrdemServicoFinanceiro.EfetuarRecebimentoContaBancaria(vEspecieMoeda, pValor);
    end
    else
    // Se especie moeda movimenta Conta
    if (vEspecieMoeda.EspMovimentar = 'CB') then
    begin
      vIDMov := TOrdemServicoFinanceiro.EfetuarRecebimentoContaBancaria(vEspecieMoeda, pValor);
    end
    else
    // Se especie moeda movimenta Cheque
    if (vEspecieMoeda.EspMovimentar = 'CH') then
    begin
      vIDMov := TOrdemServicoFinanceiro.EfetuarRecebimentoCheque(vEspecieMoeda, pValor);
    end
    else
    // Se especie moeda movimenta Prazo
    if (vEspecieMoeda.EspMovimentar = 'PZ') or
       (vEspecieMoeda.EspMovimentar = 'CC') or
       (vEspecieMoeda.EspMovimentar = 'CD') or
       (vEspecieMoeda.EspMovimentar = 'BL') or
       (vEspecieMoeda.EspMovimentar = 'PV') then
    begin
      vAdmCartao := 0;

      // Lucas 15/12/2022 nao achei em nenhum lugar chamando essa funcao
//      TPedidoVenda.CarregarDtBaseFinanceiro;

      // Se configurado pra parcelar abre tela parcelamento
      if (vEspecieMoeda.EspParcelar = 'S') then
      begin
        TOrdemServicoFinanceiro.LancarFinanceiroPrazoComParcelas(vEspecieMoeda, pValor);
        vIDMov := 0;
      end
      else // Se não configurado pra parcelar, gera recebimentos automaticamente
      begin
        TOrdemServicoFinanceiro.LancarFinanceiroPrazoSemParcelamento(vEspecieMoeda, pValor);
        vIDMov := 0;
      end;
    end
    else
    // Se especie moeda movimenta Crédito
    if (vEspecieMoeda.EspMovimentar = 'CR') then
    begin
      vIDMov := 0;
      TOrdemServicoFinanceiro.AbrirSelecionarCreditosFinanceiro();
    end;

    if (vIDMov > 0) then
    begin
      TOrdemServicoFinanceiro.AdicionarFinanceiro(vEspecieMoeda, 'AV', vIDMov, vPIXID, pValor);
    end;
  finally
    FreeAndNil(vEspecieMoeda);
    DMOrdemServico.fdqryLISTA_ORDEM_SERVICO_FIN.Refresh;
    DMOrdemServico.fdqryLISTA_RECEBIMENTO_SERV.Refresh;
    DMOrdemServico.fdqryLISTA_CHEQUE_RECEBIDO.Refresh;
    DMOrdemServico.fdqryLISTA_MOVIMENTO_CONTA_BANC.Refresh;
    DMOrdemServico.fdqryLISTA_MOVIMENTO_CONTA_CX.Refresh;
    DMOrdemServico.fdqryLISTA_MOV_PLANO_CONTAS.Refresh;
    TOrdemServico.CalcularValorOrdemServico('A');
    Application.ProcessMessages;
  end;
end;

class function TOrdemServicoFinanceiro.LancarFinanceiroPendenteTEFAPP(
  pOs: integer): Boolean;
var
  Query: TFDQuery;
  vId: String;
  vCobranca: TStoneCobranca;
  vEspecieMoeda: TEspecieMoeda;
begin
  Result := False;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrdemServico.fdtrnsOrdemServico;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select first 1                                                             ');
    Query.SQL.Add('      c.cpag_id                                                             ');
    Query.SQL.Add('  from tb_cobranca_pagarme c                                                ');
    Query.SQL.Add('  left outer join tb_ordem_servico_fin f on (f.osf_id_pagarme = c.cpag_id ) ');
    Query.SQL.Add('  where                                                                     ');
    Query.SQL.Add('     (c.cpag_status = ''P'')                                                ');
    Query.SQL.Add('    and                                                                     ');
    Query.SQL.Add('     (c.cpag_origem = ''VENDA'')                                            ');
    Query.SQL.Add('    and                                                                     ');
    Query.SQL.Add('     (c.cpag_id_origem = :cpag_id_origem)                                   ');
    Query.SQL.Add('    and                                                                     ');
    Query.SQL.Add('     (f.osf_sequencia is null)                                              ');
    Query.ParamByName('cpag_id_origem').AsInteger := pOS;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vId := Query.FieldByname('cpag_id').AsString;

      if (vId <> EmptyStr) then
      begin
        vCobranca := TStoneCobranca.RetornarCobranca(vId);

        if (MsgBoxUp('Existe um pagamento efetuado no valor de R$ ' + FormatCurr(',0.00', vCobranca.CPagValor) + sLineBreak +
                    'Deseja adicionar esse pagamento à venda?', 'Sim', 'Não') = mrYes) then
        begin
          vEspecieMoeda := UClassEspecieMoeda.RetornarDadosEspecieMoeda(vCobranca.CPagEspecieMoeda);
          try
            if MatchStr(vCobranca.CPagMovimentar, ['CB', 'PX']) then
            begin
              TOrdemServicoFinanceiro.LancarFinanceiroCarteiraDigitalTEF(vEspecieMoeda,
                                                                         pOS, vCobranca.CPagValor, nil, vCobranca);
            end
            else
            begin
              DMRecebimento.fdmtbRECEBIMENTO.Open;
              try
                UClassRecebimento.GerarParcelasTemp(vCobranca.CPagParcelas,
                                                    vEspecieMoeda.EspDias,
                                                    vEspecieMoeda.EspDiaVencimento,
                                                    vCobranca.CPagValor,
                                                    0, 0,
                                                    IntToStr(pOS),
                                                    '');

                TOrdemServicoFinanceiro.LancarFinanceiroPrazo(vEspecieMoeda,
                                                                  vEspecieMoeda.EspAdmCartao,
                                                                  vEspecieMoeda.EspConta, '', nil,
                                                                  '',
                                                                  vCobranca);
              finally
                DMRecebimento.fdmtbRECEBIMENTO.Close;
              end;
            end;
          finally
            FreeAndNil(vEspecieMoeda);
          end;

          Result := True;
        end
        else
        begin
          vCobranca.CPagStatus := 'N';
          vCobranca.SalvarCobranca;
        end;
      end;
    end;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

class procedure TOrdemServicoFinanceiro.LancarFinanceiroPrazo(
  vEspecieMoeda: TEspecieMoeda; pCartaoCredito, pConta: Integer; pDoc: String = '';
  dadosTef: TACBrTEFResp = nil; pBandeira: String = ''; pCobPagarme: TStoneCobranca = nil);
var
  vFinanceiro: TOrdemServicoFinanceiro;
  vIDMov: Integer;
  msg: STring;
  vCartaoCredito: TCartaoCredito;
  vPessoaPix: TPessoa;
begin
  vIDMov := 0;
  DMRecebimento.fdmtbRECEBIMENTO.First;
  while not(DMRecebimento.fdmtbRECEBIMENTO.Eof) do
  begin
    vFinanceiro := TOrdemServicoFinanceiro.Create;
    try
      if (MatchStr(vEspecieMoeda.EspMovimentar, ['CC', 'CD'])) then
        vFinanceiro.OsfTipo := 'CC'
      else
      if (vEspecieMoeda.EspMovimentar = 'PV') then
        vFinanceiro.OsfTipo := 'PX'

      else
        vFinanceiro.OsfTipo := 'DP';
      vFinanceiro.OsfFechamento := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_FECHAMENTO.AsInteger;
      vFinanceiro.OsfOrdemServico := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger;
      vFinanceiro.OsfEspecieMoeda := vEspecieMoeda.EspId;
      vFinanceiro.OsfValor := DMRecebimento.fdmtbRECEBIMENTOREC_VALOR.AsCurrency;
      vFinanceiro.OsfTroco := 0;
      vFinanceiro.OsfValorVenda := DMRecebimento.fdmtbRECEBIMENTOREC_VALOR.AsCurrency;
      vFinanceiro.OsfDtEmissao := getDate;
      vFinanceiro.OsfDtVecto := DMRecebimento.fdmtbRECEBIMENTOREC_DT_VENCIMENTO.AsDateTime;
      vFinanceiro.OsfUsuario := TGlobal.GetInstance.UsuId;
      vFinanceiro.OsfDtLancamento := getNow;
      vFinanceiro.OsfMovimentar := vEspecieMoeda.EspMovimentar;
      vFinanceiro.OsfCaixa := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CAIXA.AsInteger;
      vFinanceiro.OsfParcela := DMRecebimento.fdmtbRECEBIMENTOREC_SEQ.AsString;
      vFinanceiro.OsfNrParcelas := DMRecebimento.fdmtbRECEBIMENTO.RecordCount;
      vFinanceiro.OsfConta := pConta;

      vFinanceiro.OsfSemBxAdm := vEspecieMoeda.EspSemBxAdm;
      vFinanceiro.OsfTef := 'N';
      vFinanceiro.OsfIdMovimento := vIDMov;
      vFinanceiro.OsfAdmCartao := pCartaoCredito;
      vFinanceiro.OsfIntegracao := 0;
      vFinanceiro.OsfCnpjCredenciadora := '';

      try
        vFinanceiro.OsfBandeira := pBandeira;
      except
        vFinanceiro.OsfBandeira := EmptyStr;
      end;

      vFinanceiro.OsfCredenciadora := EmptyStr;
      vFinanceiro.OsfDocumento := iif((pDoc <> EmptyStr), pDoc, DMRecebimento.fdmtbRECEBIMENTOREC_DOCUMENTO.AsString);
      vFinanceiro.OsfNSU := DMRecebimento.fdmtbRECEBIMENTOREC_TEF_NSU.AsString;
      vFinanceiro.OsfPix := 0;

      if Assigned(dadosTef) then
      begin
        vFinanceiro.OsfTef := 'S';
        vFinanceiro.OsfIntegracao := 1;
        vFinanceiro.OsfNSU := dadosTef.NSU;
        vFinanceiro.OsfCodigoAut := dadosTef.CodigoAutorizacaoTransacao;
        vFinanceiro.OsfNrCartao := dadosTef.BIN;
//        vFinanceiro.PevfTefComprovante1 := dadosTef.ImagemComprovante1aVia.Text;
//        vFinanceiro.PevfTefComprovante2 := dadosTef.ImagemComprovante2aVia.Text;

        if TGlobal.GetInstance.ValidarDocumento(msg, 'CNPJ', '', TGlobal.GetInstance.RemoveMascara(Trim(dadosTef.NFCeSAT.CNPJCredenciadora))) then
          vFinanceiro.OsfCnpjCredenciadora := TGlobal.GetInstance.RemoveMascara(Trim(dadosTef.NFCeSAT.CNPJCredenciadora))
        else
        begin
          vCartaoCredito := UClassCartaoCredito.RetornarDadosCartaoCredito(pCartaoCredito);
          try
            vFinanceiro.OsfCnpjCredenciadora := vCartaoCredito.CcCNPJ;
            vFinanceiro.OsfCredenciadora := vCartaoCredito.CcDescricao;
          finally
            FreeAndNil(vCartaoCredito);
          end;
        end;
        vFinanceiro.OsfBandeira := UClassTef.RetornarBandeira(dadosTef);

        vFinanceiro.OsfDocumento := dadosTef.NSU;
      end
      else if ((vFinanceiro.OsfMovimentar = 'CC') or (vFinanceiro.OsfMovimentar = 'CD')) and (pCartaoCredito > 0) then
      begin
        vFinanceiro.OsfAdmCartao := pCartaoCredito;
        vCartaoCredito := UClassCartaoCredito.RetornarDadosCartaoCredito(pCartaoCredito);
        try
          vFinanceiro.OsfIntegracao := vCartaoCredito.CcIntegracao;
          vFinanceiro.OsfCnpjCredenciadora := vCartaoCredito.CcCNPJ;
          if pBandeira = '' then
            vFinanceiro.OsfBandeira := vCartaoCredito.CcBandeira;

          vFinanceiro.OsfCredenciadora := vCartaoCredito.CcDescricao;
        finally
          FreeAndNil(vCartaoCredito);
        end;
      end;

      if (pCobPagarme <> nil) then
      begin
        vFinanceiro.OsfIdPagarMe := pCobPagarme.CPagId;
        if pBandeira <> '' then
          vFinanceiro.OsfBandeira := pBandeira
        else
          vFinanceiro.OsfBandeira := pCobPagarme.CPagBandeira;
        vFinanceiro.OsfNSU := pCobPagarme.CPagNSU;
        vFinanceiro.OsfNrCartao := pCobPagarme.CPagNrCartao;
        vFinanceiro.OsfStoneCode := pCobPagarme.CPagStoneCode;
      end;


      if (vEspecieMoeda.EspMovimentar = 'PV') then
      begin
        vPessoaPix := UClassPessoa.RetornarDadosPessoa(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger);
        try
          vFinanceiro.OsfPix := TOrdemServicoFinanceiro.LancarCobVencimentoPIXPSP(vEspecieMoeda.EspPSP,
                                                                                  vEspecieMoeda.EspConta,
                                                                                   vFinanceiro.OsfDocumento,
                                                                                   vFinanceiro.OsfValor,
                                                                                   vFinanceiro.OsfDtVecto,
                                                                                   vPessoaPix);
        finally
          if Assigned(vPessoaPix) then
            FreeAndNil(vPessoaPix);
        end;
      end;


      vFinanceiro.IncluirFinanceiro(DMOrdemServico.fdtrnsOrdemServico);
    finally
      FreeAndNil(vFinanceiro);
    end;

    DMRecebimento.fdmtbRECEBIMENTO.Next;
  end;
end;

class procedure TOrdemServicoFinanceiro.LancarFinanceiroPrazoComParcelas(
  pEspecieMoeda: TEspecieMoeda; pValor: Currency);
var
  vAberturaPrazo: TParametro;
begin
  InitParametro(vAberturaPrazo);
  vAberturaPrazo.pCurrency01 := pValor;
  vAberturaPrazo.pString01 := pEspecieMoeda.EspMovimentar;
  vAberturaPrazo.pString02 := pEspecieMoeda.EspSemBxAdm;
  vAberturaPrazo.pString03 := pEspecieMoeda.EspDocCartao;
  vAberturaPrazo.pInteger01 := pEspecieMoeda.EspAdmCartao;
  vAberturaPrazo.pInteger02 := pEspecieMoeda.EspNrParcelas;
  vAberturaPrazo.pInteger03 := pEspecieMoeda.EspDias;
  vAberturaPrazo.pInteger04 := pEspecieMoeda.EspConta;
  vAberturaPrazo.pInteger05 := pEspecieMoeda.EspDiaVencimento;
  vAberturaPrazo.pString06 := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsString;
  vAberturaPrazo.pData01 := getDate;
  DMRecebimento.fdmtbRECEBIMENTO.Open;
  TOrdemServicoFinanceiro.CarregarParcelasPDV(pValor);
  FrmManBalcaoPrazo := TFrmManBalcaoPrazo.Create(nil, 'A', vAberturaPrazo);
  try

    if (FrmManBalcaoPrazo.ShowModal = mrOk) then
    begin
      pValor := FrmManBalcaoPrazo.edtValor.Value;
      TOrdemServicoFinanceiro.LancarFinanceiroPrazo(pEspecieMoeda, FrmManBalcaoPrazo.ParametroAbertura.pInteger01,
        FrmManBalcaoPrazo.ParametroAbertura.pInteger02, FrmManBalcaoPrazo.edtDocumento.Text, nil, FrmManBalcaoPrazo.ParametroAbertura.pString04);
    end;
  finally
    FreeAndNil(FrmManBalcaoPrazo);
    DMRecebimento.fdmtbRECEBIMENTO.Close;
  end;
end;

class procedure TOrdemServicoFinanceiro.LancarFinanceiroPrazoSemParcelamento(
  pEspecieMoeda: TEspecieMoeda; pValor: Currency);
var
  vAberturaMovBanc: TParametro;
  vAdmCartao, vConta: Integer;
  vNSU: String;
begin
  DMRecebimento.fdmtbRECEBIMENTO.Open;
  try
    // Se for cartão
    if (pEspecieMoeda.EspMovimentar = 'CC') or (pEspecieMoeda.EspMovimentar = 'CD') then
    begin
      DMCartaoCredito.fdqryPESQUISA_CARTAO_CREDITO.Open;
      if (DMCartaoCredito.fdqryPESQUISA_CARTAO_CREDITO.RecordCount = 0) then
      begin
        MostrarMsgAlerta('Tipo documento não permite parcelar e não possui Administradora Cartão cadastrada no sistema.');
        Exit;
      end
      else if (pEspecieMoeda.EspAdmCartao > 0) then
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
            Exit;
        finally
          FreeAndNil(FrmPesquisar);
        end;
      end;
    end;
    // buscar Parcelas Cliente
    TOrdemServicoFinanceiro.CarregarParcelasPDV(pValor);
    // Não encontrou busca parcelas Tipo Documento (Especie Moeda)
    if not(DMRecebimento.fdmtbRECEBIMENTO.RecordCount > 0) then
    begin
      if not(pEspecieMoeda.EspNrParcelas > 0) then
      begin
        MostrarMsgAlerta('Tipo documento não permite alterar parcelamento e não foi informado número de parcelas.');
        Exit;
      end;
      vNSU := EmptyStr;
      if (pEspecieMoeda.EspDocCartao = 'S') then
      begin
        if not(inputQuery('Informe o Nr. Doc/NSU', 'Doc/NSU: ', vNSU)) then
          Exit;

        if (Trim(vNSU) = EmptyStr) then
        begin
          MessageDlg('Número do Doc/NSU deve ser informado.', mtInformation, [mbOk], 0);
          Exit;
        end;
      end;
      UClassRecebimento.GerarParcelasTemp(pEspecieMoeda.EspNrParcelas,
                                         pEspecieMoeda.
                                         EspDias,
                                         pEspecieMoeda.
                                         EspDiaVencimento,
                                         pValor,
                                         0, 0,
                                         DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsString,
                                         vNSU);
    end;

    if (pEspecieMoeda.EspSemBxAdm = 'S') then
    begin
      // Se Especie moeda já tem conta movimenta se não abre tela para escolher conta bancaria
      if (pEspecieMoeda.EspConta > 0) then
        TOrdemServicoFinanceiro.LancarFinanceiroPrazo(pEspecieMoeda, vAdmCartao, pEspecieMoeda.EspConta,  '')
      else
      begin
        vAberturaMovBanc.pCurrency01 := pValor;
        vAberturaMovBanc.pString01 := pEspecieMoeda.EspMovimentar;
        FrmManBalcaoMovBancario := TFrmManBalcaoMovBancario.Create(nil, 'A', vAberturaMovBanc);
        try
          if (FrmManBalcaoMovBancario.ShowModal = mrOk) then
          begin
            TOrdemServicoFinanceiro.LancarFinanceiroPrazo(pEspecieMoeda, vAdmCartao, FrmManBalcaoMovBancario.ParametroAbertura.pInteger01, '');
          end;
        finally
          FreeAndNil(FrmManBalcaoMovBancario);
        end;
      end;
    end
    else
    begin
      TOrdemServicoFinanceiro.LancarFinanceiroPrazo(pEspecieMoeda, vAdmCartao, 0);
    end;

  finally
    DMRecebimento.fdmtbRECEBIMENTO.Close;
  end;
end;

class function TOrdemServicoFinanceiro.LancarFinanceiroTEF(
  var pEspecieMoeda: TEspecieMoeda; pOS: integer;
  pValor: Double): Boolean;
var
  UltResp: TACBrTEFResp;
  FRedeCNPJ: String;
  FNSU: String;
  FRede: String;
  vCartaoCredito: TCartaoCredito;
begin
  Result := False;
  // Abrir Conf TEF
  try
    DMTEF.FTipoBotaoOperacao := bopLiberarCaixa;
    UClassTEF.AbrirTEFConf;
    UClassTEF.ConfigurarTEF;
  except
    on E : Exception do
    begin
      raise Exception.Create('Erro ao configurar TEF: ' + sLineBreak + E.Message);
    end;
  end;

  UltResp := UClassTEF.AdicionarPagamento(pEspecieMoeda, pOS, 0, pValor);
  if (UltResp <> Nil) then
  begin
    UltResp := DMTEF.ACBrTEFD1.RespostasPendentes[DMTEF.ACBrTEFD1.RespostasPendentes.Count-1];
    // trocar especie de moeda que é diferente do retorno que veio do TEF
    pEspecieMoeda := UClassTEf.ValidarTipoDocumentoRetornoTef(pEspecieMoeda, UltResp);

    FNSU := UltResp.NSU;
    FRede := UltResp.Rede;
    FRedeCNPJ := UltResp.NFCeSAT.CNPJCredenciadora;

    // Se for CB ou PX - PIX - CARTEIRA DIGITAL
    if MatchStr(pEspecieMoeda.EspMovimentar, ['CB', 'PX']) then
    begin
      TOrdemServicoFinanceiro.LancarFinanceiroCarteiraDigitalTEF(pEspecieMoeda, pOS, pValor, UltResp, nil);
    end
    else
    begin
      if (FRedeCNPJ = EmptyStr) then
      begin
        if (pEspecieMoeda.EspAdmCartao > 0) then
        begin
          vCartaoCredito := UClassCartaoCredito.RetornarDadosCartaoCredito(pEspecieMoeda.EspAdmCartao);
          try
            if (vCartaoCredito.CcCNPJ = EmptyStr) then
            begin
              raise Exception.Create('CNPJ Credenciadora não informado');
              exit;
            end;
          finally
            FreeAndNil(vCartaoCredito);
          end;
        end;
      end;

      DMRecebimento.fdmtbRECEBIMENTO.Open;
      try
        UClassRecebimento.GerarParcelasTemp(iif((UltResp.ParceladoPor = parcLoja),
                                                   UltResp.QtdParcelas, 1),
                                            pEspecieMoeda.EspDias,
                                            pEspecieMoeda.EspDiaVencimento,
                                            pValor, 0, 0,
                                            IntToStr(pOS),
                                            '');

        TOrdemServicoFinanceiro.LancarFinanceiroPrazo(pEspecieMoeda,
                                                          pEspecieMoeda.EspAdmCartao,
                                                          pEspecieMoeda.EspConta, '', UltResp);
      finally
        DMRecebimento.fdmtbRECEBIMENTO.Close;
      end;
    end;

    Result := True;

    if (Assigned(FrmMsgTEF)) then
    begin
      Sleep(1000);
      FrmMsgTEF.Close;
      FreeAndNil(FrmMsgTEF);
    end;
  end;
end;


class function TOrdemServicoFinanceiro.LancarFinanceiroTEFStoneConnect(
  pEspecieMoeda: TEspecieMoeda; pOS: integer; pValor: Double): Boolean;
var
  vJson, vURL, vDisplay, vTemp: String;
  vPagarMe: TPagarMeApi;
  vCobrancaStone: TStoneCobranca;
  Parcelas, vAdmCartao: Integer;
  vMaquinaCartao: TMaquinaCartao;
begin
  Result := False;
  vCobrancaStone := TStoneCobranca.Create;
  vPagarMe := TPagarMeApi.Create();
  try
    if (pEspecieMoeda.EspIntegracaoTEF = 'STONE_CONNECT') then
    begin
      // Diego 12/12/2023 com as instabilidades do STONE connect preferi tirar esse teste

      // if not(vPagarMe.VerificarCobrancaPendente(pEspecieMoeda.EspId, TStoneCobranca.RetornarSerialMaquina())) then
      // raise Exception.Create('Não foi possível resolver cobrança pendente - Vireifque!');
    end
    else
    begin
      if (TOrdemServicoFinanceiro.LancarFinanceiroPendenteTEFAPP(pOS)) then
      begin
        Result := True;
        exit;
      end;
    end;

    Parcelas := 1;
    if (pEspecieMoeda.EspMovimentar = 'CC') then
    begin
      if (pEspecieMoeda.EspParcelar = 'S') then
      begin
        vTemp := TGlobal.TecladoTouchValor('Informar Número Parcelas', false);
        if vTemp = '-1' then
          exit;

        Parcelas := StrToIntDef(vTemp, 1);
      end
      else
      begin
        Parcelas := iif(pEspecieMoeda.EspNrParcelas > 0, pEspecieMoeda.EspNrParcelas, 1);
      end;
    end;


    vDisplay := 'Ordem Serviço ' + DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsString;
    vCobrancaStone.CPagId := '';
    vCobrancaStone.CPagOrigem := 'O.S';
    vCobrancaStone.CPagIdOrigem := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger;
    vCobrancaStone.CPagEmpresa := TGlobal.GetInstance.EmpId;
    vCobrancaStone.CPagGuidOrigem := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_GUID.AsString;
    vCobrancaStone.CPagUsuario := TGlobal.GetInstance.UsuId;
    vCobrancaStone.CPagDtLancamento := getNow;
    vCobrancaStone.CPagEspecieMoeda := pEspecieMoeda.EspId;
    vCobrancaStone.CPagTipoIntegracao := pEspecieMoeda.EspIntegracaoTEF;
    vCobrancaStone.CPagParcelas := Parcelas;
    vCobrancaStone.CPagPrazo := pEspecieMoeda.EspDias;
    vCobrancaStone.CPagMovimentar := pEspecieMoeda.EspMovimentar;
    vCobrancaStone.CPagValor := pValor;

    vMaquinaCartao := TStoneCobranca.RetornarMaquina();
    try
      vAdmCartao := vMaquinaCartao.MaqAdmcartao;
      vCobrancaStone.CPagSerialStone := vMaquinaCartao.MaqSerial;

      if not(vAdmCartao > 0) then
      begin
        vAdmCartao := pEspecieMoeda.EspAdmCartao;
      end;
    finally
      FreeAndNil(vMaquinaCartao)
    end;

    if (pEspecieMoeda.EspIntegracaoTEF = 'TEF_APP') then
    begin
      vCobrancaStone := vCobrancaStone.ConsultarPagamentoAPP();
    end
    else
    begin

      vCobrancaStone.CPagJsonEnvio := TPagarMeApi.RetornarJsonPedido(pEspecieMoeda,
                                                                     DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger,
                                                                     Parcelas, pValor, vDisplay,
                                                                     '');
      vCobrancaStone := vPagarMe.EnviarPedido(vCobrancaStone);
    end;


    if vCobrancaStone.CPagStatus = 'P' then
    begin
      if MatchStr(pEspecieMoeda.EspMovimentar, ['CB', 'PX']) then
      begin
        TOrdemServicoFinanceiro.LancarFinanceiroCarteiraDigitalTEF(pEspecieMoeda,
                                                                       DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger,
                                                                       pValor, nil, vCobrancaStone);
      end
      else
      begin
        DMRecebimento.fdmtbRECEBIMENTO.Open;
        try
          UClassRecebimento.GerarParcelasTemp(Parcelas,
                                              pEspecieMoeda.EspDias,
                                              pEspecieMoeda.EspDiaVencimento,
                                              pValor, 0 ,0,
                                              DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsString,
                                              '');

          TOrdemServicoFinanceiro.LancarFinanceiroPrazo(pEspecieMoeda,
                                                            vAdmCartao,
                                                            pEspecieMoeda.EspConta, '', nil,
                                                            '',
                                                            vCobrancaStone);
        finally
          DMRecebimento.fdmtbRECEBIMENTO.Close;
        end;
      end;
    end;

  finally
    FreeAndnil(vPagarMe);
    FreeAndNil(vCobrancaStone);
  end;
  Result := True;
end;

class procedure TOrdemServicoFinanceiro.LancarTroco;
var
  objMovConta: TMovimentoConta;
  objMovimentoCaixa: TMovimentoCaixa;
  vIDMov, vPlanoContas: Integer;
  vConta: TConta;
  vEspecieMoeda: TEspecieMoeda;
  vEspecieMoedaTroco: TEspecieMoeda;
begin
  // Descartar
  if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TIPO_TROCO.AsString = 'D') then
    exit
  else
  if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TIPO_TROCO.AsString = 'C') then
  begin
    // Lançar Crédito da Diferença
    TOrdemServicoFinanceiro.GerarCreditoDiferenca;
  end
  else
  if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TIPO_TROCO.AsString = 'T') then
  begin
    // Voltar TRoco, Movimentar Caixa e Plano de Contas
    vEspecieMoeda := UClassEspecieMoeda.RetornarEspecieMoedaTroco();
    try
      objMovConta := TMovimentoConta.Create;
      try
        objMovConta.MovTipo         := 'D';
        objMovConta.MovDtEmissao    := getDate;
        objMovConta.MovDtLancamento := getNow;
        objMovConta.MovValor        := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_DIFERENCA.AsCurrency;
        objMovConta.MovConta        := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CAIXA.AsInteger;
        objMovConta.MovEspecieMoeda := vEspecieMoeda.EspId;
        objMovConta.MovPlanoContas  := 0;
        objMovConta.MovCompensado   := 'S';
        objMovConta.MovDtCompensado := getDate;
        objMovConta.MovDtAgendado   := getDate;
        objMovConta.MovUsuario      := TGlobal.GetInstance.UsuId;
        objMovConta.MovHistorico    := 'MOVIMENTO REF TROCO OS: ' + DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsString ;
        objMovConta.MovStatus       := 'P';
        objMovConta.MovTroco        := 'S';
        objMovConta.MovOrigem       := 'O.S';
        objMovConta.MovIdOrigem     := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger;
        objMovConta.MovFechamento   := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_FECHAMENTO.AsInteger;
        vIDMov := UClassMovimentoConta.IncluirMovimentacaoConta(objMovConta, DMOrdemServico.fdtrnsOrdemServico);
      finally
        FreeAndNil(objMovConta);
      end;

      if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_FECHAMENTO.AsInteger > 0) then
      begin
        objMovimentoCaixa := TMovimentoCaixa.Create;
        try
          objMovimentoCaixa.MovDtEmissao := getDate;
          objMovimentoCaixa.MovValor := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_DIFERENCA.AsCurrency;
          objMovimentoCaixa.MovCaixa := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CAIXA.AsInteger;
          objMovimentoCaixa.MovEspecieMoeda := vEspecieMoeda.EspId;
          objMovimentoCaixa.MovFechamento := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_FECHAMENTO.AsInteger;
          objMovimentoCaixa.MovDtLancamento := getNow;;
          objMovimentoCaixa.MovStatus := 'A';
          objMovimentoCaixa.MovTipo := 'D';
          objMovimentoCaixa.MovUsuario := TGlobal.GetInstance.UsuId;
          objMovimentoCaixa.MovHistorico := 'MOVIMENTO REF TROCO O.S: ' + DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsString;
          objMovimentoCaixa.MovStatus := 'A';
          objMovimentoCaixa.MovTroco  := 'S';
          objMovimentoCaixa.MovOrigem := 'O.S';
          objMovimentoCaixa.MovIdOrigem := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger;
          objMovimentoCaixa.MovItemOrigem := 0;

          objMovimentoCaixa.IncluirMovimentacaoCaixa(DMOrdemServico.fdtrnsOrdemServico)

        finally
          FreeAndNil(objMovimentoCaixa);
        end;
      end;

      vConta := UClassConta.RetornarDadosConta(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CAIXA.AsInteger);
      try
        if (vEspecieMoedaTroco.EspPlanoContas > 0) then
          vPlanoContas := vEspecieMoedaTroco.EspPlanoContas
        else
          vPlanoContas := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_PLANO_CONTAS.AsInteger;
        TOrdemServicoFinanceiro.LancarMovimentacaoPlanoContas(vPlanoContas,
                                                        vConta.CntPlanoContas,
                                                        vIDMov,
                                                        'TROCO',
                                                        'MOV.CONTA',
                                                        getDate,
                                                        DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_DIFERENCA.AsCurrency);
      finally
        FreeAndNil(vConta);
      end;
    finally
      FreeAndNil(vEspecieMoeda);
    end;
  end;
end;


class function TOrdemServicoFinanceiro.MovimentarConta(pEspecieMoeda,
  pConta: Integer; pValorCaixa, pValor: Currency;
  pCodPSP: String = ''; pIDCD: String = ''; pNomeCD: String = ''; pTEFNSU: String = ''; pPIXID: Integer = 0; pIdPagarme: String = ''; pBandeira: String = ''; pCodigoAut: String = ''): Integer;
var
  objMovConta: TMovimentoConta;
  vIDMov, vPlanoContas: Integer;
  vConta: TConta;
  vEspecieMoeda: TEspecieMoeda;
begin
  // Preencher FEchamento Caixa
  TOrdemServicoFinanceiro.InformarFechamentoCaixa;

  vEspecieMoeda := UClassEspecieMoeda.RetornarDadosEspecieMoeda(pEspecieMoeda);
  try
    objMovConta := TMovimentoConta.Create;
    try
      objMovConta.MovTipo := 'C';
      objMovConta.MovDtEmissao := getDate;
      objMovConta.MovDtLancamento := getNow;
      objMovConta.MovValor := pValor;
      objMovConta.MovValorCaixa := pValorCaixa;
      objMovConta.MovConta := pConta;
      objMovConta.MovEspecieMoeda := pEspecieMoeda;
      objMovConta.MovPlanoContas := 0;
      objMovConta.MovCompensado := 'S';
      objMovConta.MovDtCompensado := getDate;
      objMovConta.MovDtAgendado := getDate;
      objMovConta.MovUsuario := TGlobal.GetInstance.UsuId;
      objMovConta.MovHistorico := 'MOVIMENTO REF: ' + vEspecieMoeda.EspDescricao + ' O.S: ' + DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsString;
      objMovConta.MovStatus := 'P';
      objMovConta.MovOrigem := 'O.S';
      objMovConta.MovIdOrigem := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_ID.AsInteger;
      objMovConta.MovFechamento := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_FECHAMENTO.AsInteger;

      objMovConta.MovCodigoPSP := pCodPSP;
      objMovConta.MovIdCarteiraDigital := pIDCD;
      objMovConta.MovNomeCarteiraDigital := pNomeCD;
      objMovConta.MovTefNSU := pTEFNSU;
      objMovConta.MovCodigoAut := pCodigoAut;

      objMovConta.MovPix:= pPIXID;
      objMovConta.MovIdPagarme := pIdPagarme;
      objMovConta.MovBandeira := pBandeira;

      vIDMov := UClassMovimentoConta.IncluirMovimentacaoConta(objMovConta, DMOrdemServico.fdtrnsOrdemServico);
    finally
      FreeAndNil(objMovConta);
    end;
    Result := vIDMov;

    if (vEspecieMoeda.EspPlanoContas > 0) then
      vPlanoContas := vEspecieMoeda.EspPlanoContas
    else
      vPlanoContas := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_PLANO_CONTAS.AsInteger;

    vConta := UClassConta.RetornarDadosConta(pConta);
    try
      TOrdemServicoFinanceiro.LancarMovimentacaoPlanoContas(vConta.CntPlanoContas, vPlanoContas, vIDMov, vEspecieMoeda.EspDescricao, 'MOV.CONTA',
        getDate, pValor);
    finally
      FreeAndNil(vConta);
    end;
  finally
    FreeAndNil(vEspecieMoeda);
  end;
end;

class function TOrdemServicoFinanceiro.PreencherTipoTroco: Boolean;
var
  vAberturaTroco: TParametro;
begin
  Result := False;
  if not(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_DIFERENCA.AsCurrency > 0) then
  begin
    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TIPO_TROCO.AsString := EmptyStr;
    Result := True;
    exit;
  end;

  if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TIPO_TROCO.AsString = '')  then
  begin
    vAberturaTroco.pInteger01  := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CAIXA.AsInteger;
    vAberturaTroco.pCurrency01 := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_DIFERENCA.AsCurrency;
    FrmManTipoTroco := TFrmManTipoTroco.Create(nil, 'A', vAberturaTroco);
    try
      if (FrmManTipoTroco.ShowModal = mrOk) then
      begin
        DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TIPO_TROCO.AsString := FrmManTipoTroco.ParametroAbertura.pString01;
        Result := True;
      end
      else
        Result := False;
    finally
      FreeAndNil(FrmManTipoTroco);
    end;
    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VALOR_DIFERENCA.AsCurrency
  end;
end;

class function TOrdemServicoFinanceiro.RetornarValorPermiteTroco(
  pOS: Integer): Currency;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrdemServico.fdtrnsOrdemServico;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('  select                                                                                                    ');
    Query.SQL.Add('     coalesce(sum(coalesce(tb_ordem_servico_fin.osf_valor, 0)), 0) as valor_troco                           ');
    Query.SQL.Add('  from tb_ordem_servico_fin                                                                                 ');
    Query.SQL.Add('     left outer join tb_especie_moeda on (tb_ordem_servico_fin.osf_especie_moeda = tb_especie_moeda.esp_id) ');
    Query.SQL.Add('  where                                                                                                     ');
    Query.SQL.Add('     (                                                                                                      ');
    Query.SQL.Add('        (tb_ordem_servico_fin.osf_empresa = :empresa)                                                       ');
    Query.SQL.Add('     and                                                                                                    ');
    Query.SQL.Add('        (tb_ordem_servico_fin.osf_ordem_servico = :os)                                                      ');
    Query.SQL.Add('     and                                                                                                    ');
    Query.SQL.Add('        (tb_especie_moeda.esp_aceitar_troco = ''S'')                                                        ');
    Query.SQL.Add('     )                                                                                                      ');

    Query.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('os').AsInteger := pOS;
    Query.Open;
  finally
    Result := Query.FieldbyName('valor_troco').AsCurrency;
    FreeAndNil(Query);
  end;
end;

class function TOrdemServicoFinanceiro.AjustarDataVencimento(DataVenc: TDateTime; pNaoGerarFimSemana: string): TDateTime;
begin
  Result := DataVenc; // Mantém a data se for um dia útil

  if (pNaoGerarFimSemana = 'S') then
  begin
    case DayOfWeek(DataVenc) of
      7: Result := DataVenc + 2; // Se for sábado (7), ajusta para segunda-feira
      1: Result := DataVenc + 1; // Se for domingo (1), ajusta para segunda-feira
    end;
  end;
end;



end.
