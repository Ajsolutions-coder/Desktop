unit iFood.Types;

interface

uses
  iFood.Utils, System.SysUtils;

type
  TiFoodStatusPedido = (
    spNaoMapeado,
    spPendente,                   {Aguardando integração - Status padrão quando recebe um pedido novo}
    spIntegrado,                  {Integrado ao PDV}
    spRejeitado,                  {PDV não consegue integrar. - A central do iFood entra em contato com o restaurante para verificar}
    spConfirmado,                 {Em preparo}
    spEntregando,                 {Saiu para entrega}
    spEntregue,                   {Entragador no cliente - Entregue ao cliente}
    spConcluido,                  {Fim de ciclo - Automático pelo iFood - Não pode enviar}
    spCancelar,                   {Solicita ao iFood o cancelamento do pedido}
    spCancelado,                  {Cancelamento aceito - Cancelado pelo cliente, pela central do iFood ou pelo restaurante}
    spFalhaAoCancelar,            {Cancelamento recusado - O pedido não foi cancelado}
    spPronto,                     {Pronto para entregar/retirar}
    spSolicitarEntregador,
    spSolicitarEntregadorSucesso,
    spSolicitarEntregadorFalha,
    spIndoParaOrigem,
    spChegouNaOrigem,
    spAtribuirEntregador,
    spNotificacaoAtraso,
    spAlterarTempoPreparo,
    spClienteCancelamentoSolicitou,
    spClienteCancelamentoAceito,
    spClienteCancelamentoNegado);

function StatusPedidoToStrNome(const t: TiFoodStatusPedido): string;
function StatusPedidoToStrDesc(const t: TiFoodStatusPedido): string;
function StrToStatusPedidoNome(out ok: boolean; const s: string): TiFoodStatusPedido;

type
  TiFoodStatus = (
    sfNaoMapeado,
    sfDisponivel,
    sfIndisponivel,
    sfExcluir,
    sfAguardandoAtivacao,
    sfInativoChurn,
    sfInativoPeloFinanceiro,
    sfInativoPeloRestaurante,
    sfInativoPelaIntegracao,
    sfInativoParaAtualizacao,
    sfInativoTemporariamente,
    sfInativoPorFaltaDeConexao,
    sfInativoOperacaoFechada);

function StatusToStrNome(const t: TiFoodStatus): string;
function StatusToStrDesc(const t: TiFoodStatus): string;
function StrToStatusNome(out ok: boolean; const s: string): TiFoodStatus;

type
  TiFoodDay = (
    fdSunday,
    fdMonday,
    fdTuesday,
    fdWednesday,
    fdThursday,
    fdFriday,
    fdSaturday);

function iFoodDayToStrNome(const t: TiFoodDay): string;
function iFoodDayToStrDesc(const t: TiFoodDay): string;
function StrToiFoodDayNome(out ok: boolean; const s: string): TiFoodDay;


type
  TiFoodCardapioTemplate = (
    ctPadrao,
    ctPizza);

function CardapioTemplateToStrNome(const t: TiFoodCardapioTemplate): string;
function StrToCardapioTemplateNome(out ok: boolean; const s: string): TiFoodCardapioTemplate;


type
  TiFoodTypePedido = (tpNaoMapeado, tpDelivery, tpTakeOut);
function TypePedidoToStrNome(const t: TiFoodTypePedido): string;
function TypePedidoToStrDesc(const t: TiFoodTypePedido): string;
function StrToTypePedidoNome(out ok: boolean; const s: string)
  : TiFoodTypePedido;
function StrToTypePedidoDesc(out ok: boolean; const s: string)
  : TiFoodTypePedido;

type
  TiFoodTypeBenefits = (tbNaoMapeado, tbUserTag, tbItemTag, tbVoucher);
function TypeBenefitsToStrNome(const t: TiFoodTypeBenefits): string;
function TypeBenefitsToStrDesc(const t: TiFoodTypeBenefits): string;
function StrToTypeBenefitsNome(out ok: boolean; const s: string)
  : TiFoodTypeBenefits;
function StrToTypeBenefitsDesc(out ok: boolean; const s: string)
  : TiFoodTypeBenefits;

type
  TiFoodTargetBenefits = (tabNaoMapeado, tabItem, tabCart, tabDeliveryFee);
function TargetBenefitsToStrNome(const t: TiFoodTargetBenefits): string;
function TargetBenefitsToStrDesc(const t: TiFoodTargetBenefits): string;
function StrToTargetBenefitsNome(out ok: boolean; const s: string): TiFoodTargetBenefits;
function StrToTargetBenefitsDesc(out ok: boolean; const s: string): TiFoodTargetBenefits;

type
  TiFoodIdDelivery = (idDefault, idEconomic, idTakeOut, IdPickupArea);
function IdDeliveryToStrNome(const t: TiFoodIdDelivery): string;
function IdDeliveryToStrDesc(const t: TiFoodIdDelivery): string;
function StrToIdDeliveryNome(out ok: boolean; const s: string): TiFoodIdDelivery;
function StrToIdDeliveryDesc(out ok: boolean; const s: string): TiFoodIdDelivery;

type
  TiFoodDeliveredBy = (dbNotApplicable, dbMerchant, dbiFood);
function DeliveredByToStrNome(const t: TiFoodDeliveredBy): string;
function DeliveredByToStrDesc(const t: TiFoodDeliveredBy): string;
function StrToDeliveredByNome(out ok: boolean; const s: string): TiFoodDeliveredBy;
function StrToDeliveredByDesc(out ok: boolean; const s: string): TiFoodDeliveredBy;

type
  TiFoodCancelOrigin = (coConsumer, coRestaurant, coOperation, coDefault);
function CancelOriginToStrNome(const t: TiFoodCancelOrigin): string;
function CancelOriginToStrDesc(const t: TiFoodCancelOrigin): string;
function StrToCancelOriginNome(out ok: boolean; const s: string): TiFoodCancelOrigin;
function StrToCancelOriginDesc(out ok: boolean; const s: string): TiFoodCancelOrigin;

type
  TiFoodCancelCode = (
  crWrongAdress                  = 401,
  crWrongOrder                   = 402,
  crOrderTakingTooLong           = 403,
  crForgotVoucher                = 404,
  crWrongPayment                 = 405,
  crDidNotMeanToOrder            = 406,
  crWillNotBeInPlace             = 407,
  crChangedMind                  = 408,
  crOther                        = 409,
  crOrderWasNotDelivered         = 410,
  crRestauranteInternalIssue     = 501,
  crDuplicatedOrder              = 502,
  crItemNotAvailable             = 503,
  crRestaurantWithoutDeliveryMan = 504,
  crMenuOutOfDate                = 505,
  crOutOfDeliveryRange           = 506,
  crFake                         = 507,
  crOutOfDeliveryTime            = 508,
  crRestauranteInternalIssue2    = 509,
  crRiskArea                     = 511,
  crRestauranteOpenLater         = 512,
  crNotConfirmed                 = 902);
function IntToCancelCodeNome(const i: Integer): TiFoodCancelCode;
function CancelCodeToStrDesc(const t: TiFoodCancelCode): string;

type
  TiFoodEndPoint = (enpToken,
  enpPedidoEventoPolling,
  enpPedidoEventoAcknowledgment,
  enpPedidoDetalhar,
  enpPedidoAlterarStatus,

  enpRestauranteAlterarStatus,
  enpRestauranteFechar,
  enpRestauranteAbrir,
  enpRestauranteDetalhar,

  enpCardapioCategoriaListar,
  enpCardapioCategoriaAdicionar,
  enpCardapioCategoriaAlterar,
  enpCardapioCategoriaLinkarItem,

  enpCardapioItemListar,
  enpCardapioItemAdicionar,
  enpCardapioItemAlterar,
  enpCardapioItemAlterarImagem,
  enpCardapioItemAlterarPreco,
  enpCardapioItemAlterarStatus,
  enpCardapioItemLinkarCategoriaSubItem,

  enpCardapioCategoriaSubItemAdicionar,
  enpCardapioCategoriaSubItemAlterar,
  enpCardapioCategoriaSubItemLinkarSubItem,

  enpCardapioSubItemListar,
  enpCardapioSubItemAdicionar);

type
  TiFoodFormaPagamento = (fpNaoMapeado, fpVR_SMA, fpDNREST, fpMEREST, fpTRE,
    fpVIREST, fpVVREST, fpVOUCHER, fpDNR, fpDIN, fpVIS, fpCHE, fpAM, fpMC,
    fpBON, fpRAM, fpGRNCAR, fpRSODEX, fpVSREST, fpRDREST, fpRHIP, fpREC, fpRED,
    fpELO, fpVALECA, fpTVER, fpRSELE, fpBANRC, fpBANRD, fpGOODC, fpVERDEC,
    fpPAY, fpCPRCAR, fpGER_CT, fpGRNCPL, fpVISE, fpMCMA, fpHIPER, fpIFE);
function FormaPagamentoToStrNome(const t: TiFoodFormaPagamento): string;
function FormaPagamentoToStrDesc(const t: TiFoodFormaPagamento): string;
function FormaPagamentoToStrAbv(const t: TiFoodFormaPagamento): string;
function StrToFormaPagamentoAbv(out ok: boolean; const s: string)
  : TiFoodFormaPagamento;
function StrToFormaPagamentoDesc(out ok: boolean; const s: string)
  : TiFoodFormaPagamento;

type
  TiFoodMoeda = (moAFN, moZAR, moALL, moAOA, moSAR, moDZD, moARS, moAMD, moAWG,
    moAUD, moAZN, moBSD, moBHD, moBDT, moBBD, moBYN, moBZD, moBMD, moBOB, moBAM,
    moBWP, moBRL, moBND, moBGN, moBIF, moBTN, moCVE, moKHR, moCAD, moQAR, moKYD,
    moKZT, moCLF, moCLP, moCNY, moSGD, moCOP, moKMF, moCDF, moKPW, moKRW, moCRC,
    moKWD, moHRK, moCUP, moDKK, moDJF, moEGP, moSVC, moAED, moERN, moETB, moFKP,
    moFJD, moPHP, moTWD, moGMD, moGHS, moGEL, moGIP, moGTQ, moGYD, moGNF, moGWP,
    moHTG, moHNL, moHKD, moHUF, moYER, moINR, moIDR, moIRR, moIQD, moISK, moILS,
    moJMD, moJPY, moJOD, moLAK, moLSL, moLBP, moLRD, moLYD, moMOP, moMKD, moMGA,
    moMYR, moMWK, moMVR, moMAD, moMUR, moMRO, moMRU, moMXN, moMMK, moMZN, moMDL,
    moMNT, moNAD, moNPR, moNIO, moNGN, moNOK, moOMR, moPAB, moPGK, moPKR, moPYG,
    moPEN, moXPF, moPLN, moKES, moKGS, moDOP, moRON, moRWF, moRUB, moSBD, moWST,
    moSHP, moSTD, moSLL, moRSD, moSCR, moSYP, moSOS, moLKR, moSZL, moSDG, moSSP,
    moSEK, moSRD, moTJS, moTHB, moTZS, moCZK, moTOP, moTTD, moTND, moTMT, moTRY,
    moUAH, moUGX, moUYU, moUZS, moVUV, moVES, moVND, moZMW, moZWL, moXAU, moEUR,
    moXEU, moCNH, moGBP, moCHF, moXOF, moXAF, moANG, moNZD, moUSD,
    moXCD, moSDR);
function MoedatoToStrNome(const t: TiFoodMoeda): string;
function StrToMoedatoNome(out ok: boolean; const s: string): TiFoodMoeda;
function MoedatoToStrDesc(const t: TiFoodMoeda): string;
function StrToMoedatoDesc(out ok: boolean; const s: string): TiFoodMoeda;

implementation

function StatusPedidoToStrNome(const t: TiFoodStatusPedido): string;
begin
  Result := EnumeradoToStr(t, ['Nao Mapeado', 'PLACED', 'CONFIRMED',
    'INTEGRATED', 'CANCELLED', 'DISPATCHED', 'DELIVERED', 'REJECTED',
    'CONCLUDED', 'CANCELLATION_REQUESTED', 'CANCELLATION_REQUEST_FAILED', 'READY_TO_DELIVER',
    'REQUEST_DRIVER', 'REQUEST_DRIVER_SUCCESS', 'REQUEST_DRIVER_FAILED', 'GOING_TO_ORIGIN',
    'ARRIVED_AT_ORIGIN', 'ASSIGN_DRIVER', 'DELAY_NOTIFICATION', 'CHANGE_PREPARATION_TIME',
    'CONSUMER_CANCELLATION_REQUESTED', 'CONSUMER_CANCELLATION_ACCEPTED', 'CONSUMER_CANCELLATION_DENIED'],
    [spNaoMapeado, spPendente, spConfirmado, spIntegrado, spCancelado, spEntregando, spEntregue,
    spRejeitado, spConcluido, spCancelar, spFalhaAoCancelar, spPronto, spSolicitarEntregador,
    spSolicitarEntregadorSucesso, spSolicitarEntregadorFalha, spIndoParaOrigem, spChegouNaOrigem,
    spAtribuirEntregador, spNotificacaoAtraso, spAlterarTempoPreparo, spClienteCancelamentoSolicitou,
    spClienteCancelamentoAceito, spClienteCancelamentoNegado]);
end;

function StatusPedidoToStrDesc(const t: TiFoodStatusPedido): string;
begin
  Result := EnumeradoToStr(t, ['Nao Mapeado', 'Pendente', 'Em preparo',
    'Integrado ao PDV', 'Cancelado', 'Entregando', 'Entregue',
    'Rejeitado pelo PDV', 'Concluído', 'Solicitação de cancelamento', 'Falha ao cancelar',
    'Pronto para retirar','Solicitar entregador', 'Entregador solicitado', 'Falha ao solicitar entregador', 'Indo ao restaurante',
    'Chegou no restaurante', 'Atribuir entregador', 'Notificação atraso', 'Alterar tempo de preparo',
    'Consumidor solicitou cancelamento', 'Cancelamento via consumidor aceito', 'Cancelamento via consumidor negado'],
    [spNaoMapeado, spPendente, spConfirmado, spIntegrado, spCancelado, spEntregando, spEntregue,
    spRejeitado, spConcluido, spCancelar, spFalhaAoCancelar, spPronto, spSolicitarEntregador,
    spSolicitarEntregadorSucesso, spSolicitarEntregadorFalha, spIndoParaOrigem, spChegouNaOrigem,
    spAtribuirEntregador, spNotificacaoAtraso, spAlterarTempoPreparo, spClienteCancelamentoSolicitou,
    spClienteCancelamentoAceito, spClienteCancelamentoNegado]);
end;

function StrToStatusPedidoNome(out ok: boolean; const s: string)
  : TiFoodStatusPedido;
begin
  Result := StrToEnumerado(ok, s, ['Nao Mapeado', 'PLACED', 'CONFIRMED',
    'INTEGRATED', 'CANCELLED', 'DISPATCHED', 'DELIVERED', 'REJECTED',
    'CONCLUDED', 'CANCELLATION_REQUESTED', 'CANCELLATION_REQUEST_FAILED', 'READY_TO_DELIVER',
    'REQUEST_DRIVER', 'REQUEST_DRIVER_SUCCESS', 'REQUEST_DRIVER_FAILED', 'GOING_TO_ORIGIN',
    'ARRIVED_AT_ORIGIN', 'ASSIGN_DRIVER', 'DELAY_NOTIFICATION', 'CHANGE_PREPARATION_TIME',
    'CONSUMER_CANCELLATION_REQUESTED', 'CONSUMER_CANCELLATION_ACCEPTED', 'CONSUMER_CANCELLATION_DENIED'],
    [spNaoMapeado, spPendente, spConfirmado, spIntegrado, spCancelado, spEntregando, spEntregue,
    spRejeitado, spConcluido, spCancelar, spFalhaAoCancelar, spPronto, spSolicitarEntregador,
    spSolicitarEntregadorSucesso, spSolicitarEntregadorFalha, spIndoParaOrigem, spChegouNaOrigem,
    spAtribuirEntregador, spNotificacaoAtraso, spAlterarTempoPreparo, spClienteCancelamentoSolicitou,
    spClienteCancelamentoAceito, spClienteCancelamentoNegado]);
end;

function CardapioTemplateToStrNome(const t: TiFoodCardapioTemplate): string;
begin
  Result := EnumeradoToStr(t, ['PADRAO', 'PIZZA'], [ctPadrao, ctPizza]);
end;

function StrToCardapioTemplateNome(out ok: boolean; const s: string): TiFoodCardapioTemplate;
begin
  Result := StrToEnumerado(ok, s, ['PADRAO', 'PIZZA'], [ctPadrao, ctPizza]);
end;

function StatusToStrNome(const t: TiFoodStatus): string;
begin
  Result := EnumeradoToStr(t, ['Nao Mapeado', 'AVAILABLE', 'UNAVAILABLE', 'DELETED',
    'WAITING_ACTIVATION', 'INACTIVE_CHURN', 'INACTIVE_BY_FINANCIAL', 'INACTIVE_BY_RESTAURANT',
    'INACTIVE_BY_INTEGRATION', 'INACTIVE_FOR_UPDATE', 'INACTIVE_TEMPORARILY',
    'INACTIVE_NO_CONNECTION','INACTIVE_OPERATION_CLOSED'],
    [sfNaoMapeado, sfDisponivel, sfIndisponivel, sfExcluir, sfAguardandoAtivacao, sfInativoChurn,
    sfInativoPeloFinanceiro, sfInativoPeloRestaurante, sfInativoPelaIntegracao,
    sfInativoParaAtualizacao, sfInativoTemporariamente,sfInativoPorFaltaDeConexao,
    sfInativoOperacaoFechada]);

end;

function StrToStatusNome(out ok: boolean; const s: string): TiFoodStatus;
begin
  Result := StrToEnumerado(ok, s, ['Nao Mapeado', 'AVAILABLE', 'UNAVAILABLE', 'DELETED',
    'WAITING_ACTIVATION', 'INACTIVE_CHURN', 'INACTIVE_BY_FINANCIAL', 'INACTIVE_BY_RESTAURANT',
    'INACTIVE_BY_INTEGRATION', 'INACTIVE_FOR_UPDATE', 'INACTIVE_TEMPORARILY',
    'INACTIVE_NO_CONNECTION','INACTIVE_OPERATION_CLOSED'],
    [sfNaoMapeado, sfDisponivel, sfIndisponivel, sfExcluir, sfAguardandoAtivacao, sfInativoChurn,
    sfInativoPeloFinanceiro, sfInativoPeloRestaurante, sfInativoPelaIntegracao,
    sfInativoParaAtualizacao, sfInativoTemporariamente,sfInativoPorFaltaDeConexao,
    sfInativoOperacaoFechada]);
end;

function IdDeliveryToStrNome(const t: TiFoodIdDelivery): string;
begin
  Result := EnumeradoToStr(t, ['DEFAULT', 'ECONOMIC', 'TAKEOUT', 'PICKUP_AREA'],
    [idDefault, idEconomic, idTakeOut, IdPickupArea]);
end;

function IdDeliveryToStrDesc(const t: TiFoodIdDelivery): string;
begin
  Result := EnumeradoToStr(t, ['Padrão', 'Econômica', 'Retira', 'Retira local específico'],
    [idDefault, idEconomic, idTakeOut, IdPickupArea]);
end;

function StrToIdDeliveryNome(out ok: boolean; const s: string): TiFoodIdDelivery;
begin
  Result := StrToEnumerado(ok, s, ['DEFAULT', 'ECONOMIC', 'TAKEOUT', 'PICKUP_AREA'],
    [idDefault, idEconomic, idTakeOut, IdPickupArea]);
end;

function StrToIdDeliveryDesc(out ok: boolean; const s: string): TiFoodIdDelivery;
begin
  Result := StrToEnumerado(ok, s, ['Padrão', 'Econômica', 'Retira', 'Retira local específico'],
    [idDefault, idEconomic, idTakeOut, IdPickupArea]);
end;

function DeliveredByToStrNome(const t: TiFoodDeliveredBy): string;
begin
  Result := EnumeradoToStr(t, ['NOT_APPLICABLE', 'MERCHANT', 'IFOOD'],
    [dbNotApplicable, dbMerchant, dbiFood]);
end;

function DeliveredByToStrDesc(const t: TiFoodDeliveredBy): string;
begin
  Result := EnumeradoToStr(t, ['Não se aplica', 'Restaurante', 'iFood'],
    [dbNotApplicable, dbMerchant, dbiFood]);
end;

function StrToDeliveredByNome(out ok: boolean; const s: string): TiFoodDeliveredBy;
begin
  Result := StrToEnumerado(ok, s, ['NOT_APPLICABLE', 'MERCHANT', 'IFOOD'],
    [dbNotApplicable, dbMerchant, dbiFood]);
end;

function StrToDeliveredByDesc(out ok: boolean; const s: string): TiFoodDeliveredBy;
begin
  Result := StrToEnumerado(ok, s, ['Não se aplica', 'Restaurante', 'iFood'],
    [dbNotApplicable, dbMerchant, dbiFood]);
end;


function iFoodDayToStrNome(const t: TiFoodDay): string;
begin
  Result := EnumeradoToStr(t, ['SUNDAY', 'MONDAY', 'TUESDAY', 'WEDNESDAY',
    'THURSDAY', 'FRIDAY', 'SATURDAY'],
    [fdSunday, fdMonday, fdTuesday, fdWednesday, fdThursday, fdFriday, fdSaturday]);
end;

function iFoodDayToStrDesc(const t: TiFoodDay): string;
begin
  Result := EnumeradoToStr(t, ['Domingo', 'Segunda-feira', 'Terça-feira', 'Quarta-feira',
    'Quinta-feira', 'Sexta-feira', 'Sábado'],
    [fdSunday, fdMonday, fdTuesday, fdWednesday, fdThursday, fdFriday, fdSaturday]);
end;

function StrToiFoodDayNome(out ok: boolean; const s: string): TiFoodDay;
begin
  Result := StrToEnumerado(ok, s, ['SUNDAY', 'MONDAY', 'TUESDAY', 'WEDNESDAY',
    'THURSDAY', 'FRIDAY', 'SATURDAY'],
    [fdSunday, fdMonday, fdTuesday, fdWednesday, fdThursday, fdFriday, fdSaturday]);
end;

function TypePedidoToStrNome(const t: TiFoodTypePedido): string;
begin
  Result := EnumeradoToStr(t, ['Nao Mapeado', 'DELIVERY', 'TAKEOUT'],
    [tpNaoMapeado, tpDelivery, tpTakeOut]);
end;

function TypePedidoToStrDesc(const t: TiFoodTypePedido): string;
begin
  Result := EnumeradoToStr(t, ['Nao Mapeado', 'Entraga', 'Retirar no local'],
    [tpNaoMapeado, tpDelivery, tpTakeOut]);
end;

function StrToTypePedidoNome(out ok: boolean; const s: string)
  : TiFoodTypePedido;
begin
  Result := StrToEnumerado(ok, s, ['Nao Mapeado', 'DELIVERY', 'TAKEOUT'],
    [tpNaoMapeado, tpDelivery, tpTakeOut]);
end;

function StrToTypePedidoDesc(out ok: boolean; const s: string)
  : TiFoodTypePedido;
begin
  Result := StrToEnumerado(ok, s, ['Nao Mapeado', 'Entraga',
    'Retirar no local'], [tpNaoMapeado, tpDelivery, tpTakeOut]);
end;

function TypeBenefitsToStrNome(const t: TiFoodTypeBenefits): string;
begin
  Result := EnumeradoToStr(t, ['Nao Mapeado', 'USER_TAG', 'ITEM_TAG',
    'VOUCHER'], [tbNaoMapeado, tbUserTag, tbItemTag, tbVoucher]);
end;

function TypeBenefitsToStrDesc(const t: TiFoodTypeBenefits): string;
begin
  Result := EnumeradoToStr(t, ['Nao Mapeado', 'Cliente do pedido',
    'Item do pedido', 'Cupom de desconto'], [tbNaoMapeado, tbUserTag, tbItemTag,
    tbVoucher]);
end;

function StrToTypeBenefitsNome(out ok: boolean; const s: string)
  : TiFoodTypeBenefits;
begin
  Result := StrToEnumerado(ok, s, ['Nao Mapeado', 'USER_TAG', 'ITEM_TAG',
    'VOUCHER'], [tbNaoMapeado, tbUserTag, tbItemTag, tbVoucher]);
end;

function StrToTypeBenefitsDesc(out ok: boolean; const s: string)
  : TiFoodTypeBenefits;
begin
  Result := StrToEnumerado(ok, s, ['Nao Mapeado', 'Cliente do pedido',
    'Item do pedido', 'Cupom de desconto'], [tbNaoMapeado, tbUserTag, tbItemTag,
    tbVoucher]);
end;

function TargetBenefitsToStrNome(const t: TiFoodTargetBenefits): string;
begin
  Result := EnumeradoToStr(t, ['Nao Mapeado', 'ITEM', 'CART', 'DELIVERY_FEE'],
    [tabNaoMapeado, tabItem, tabCart, tabDeliveryFee]);
end;

function TargetBenefitsToStrDesc(const t: TiFoodTargetBenefits): string;
begin
  Result := EnumeradoToStr(t, ['Nao Mapeado', 'Item do pedido',
    'Subtotal do pedido', 'Taxa de entrega'], [tabNaoMapeado, tabItem, tabCart,
    tabDeliveryFee]);
end;

function StrToTargetBenefitsNome(out ok: boolean; const s: string)
  : TiFoodTargetBenefits;
begin
  Result := StrToEnumerado(ok, s, ['Nao Mapeado', 'ITEM', 'CART',
    'DELIVERY_FEE'], [tabNaoMapeado, tabItem, tabCart, tabDeliveryFee]);
end;

function StrToTargetBenefitsDesc(out ok: boolean; const s: string)
  : TiFoodTargetBenefits;
begin
  Result := StrToEnumerado(ok, s, ['Nao Mapeado', 'Item do pedido',
    'Subtotal do pedido', 'Taxa de entrega'], [tabNaoMapeado, tabItem, tabCart,
    tabDeliveryFee]);
end;

function CancelOriginToStrNome(const t: TiFoodCancelOrigin): string;
begin
  Result := EnumeradoToStr(t, ['CONSUMER', 'RESTAURANT', 'OPERATION', 'DEFAULT'],
    [coConsumer, coRestaurant, coOperation, coDefault]);
end;

function CancelOriginToStrDesc(const t: TiFoodCancelOrigin): string;
begin
  Result := EnumeradoToStr(t, ['Cliente', 'Restaurante', 'Operação', 'Padrão'],
    [coConsumer, coRestaurant, coOperation, coDefault]);
end;

function StrToCancelOriginNome(out ok: boolean; const s: string): TiFoodCancelOrigin;
begin
  Result := StrToEnumerado(ok, s, ['CONSUMER', 'RESTAURANT', 'OPERATION', 'DEFAULT'],
    [coConsumer, coRestaurant, coOperation, coDefault]);
end;

function StrToCancelOriginDesc(out ok: boolean; const s: string): TiFoodCancelOrigin;
begin
  Result := StrToEnumerado(ok, s, ['Cliente', 'Restaurante', 'Operação', 'Padrão'],
    [coConsumer, coRestaurant, coOperation, coDefault]);
end;

function IntToCancelCodeNome(const i: Integer): TiFoodCancelCode;
begin
  Result := TiFoodCancelCode(i);
end;

function CancelCodeToStrDesc(const t: TiFoodCancelCode): string;
begin
  Result := EnumeradoToStr(t, ['O endereço está incorreto', 'Prato errado ou item faltando', 'Pedido demorou para ser confirmado',
    'Esqueci de inserir meu cupom', 'Errei a forma de pagamento', 'Comprei sem querer', 'Não estarei no local', 'Mudei de ideia',
    'Outro', 'O pedido não foi entregue', 'Dificuldades internas do restaurante', 'Pedido duplicado','Item não disponível',
    'Restaurante sem motoboy', 'Cardápio desatualizado', 'Pedido fora da área de entrega', 'Cliente golpista / Trote',
    'Fora do horário de entrega', 'Dificuldades internas do restaurante', 'Área de risco', 'Restaurante irá abrir mais tarde',
    'Restaurante não confirmou o pedido'],
    [crWrongAdress, crWrongOrder, crOrderTakingTooLong, crForgotVoucher, crWrongPayment, crDidNotMeanToOrder,
     crWillNotBeInPlace, crChangedMind, crOther, crOrderWasNotDelivered, crRestauranteInternalIssue, crDuplicatedOrder,
     crItemNotAvailable, crRestaurantWithoutDeliveryMan, crMenuOutOfDate, crOutOfDeliveryRange, crFake, crOutOfDeliveryTime,
     crRestauranteInternalIssue2, crRiskArea, crRestauranteOpenLater, crNotConfirmed]);
end;

function StatusToStrDesc(const t: TiFoodStatus): string;
begin
  Result := EnumeradoToStr(t, ['Nao Mapeado', 'Disponível', 'Indiponível', 'Deletado',
    'Aguardando ativação', 'Inativo por Churn', 'Inativo pelo financeiro', 'Inativo pelo restaurante',
    'Inativo pela integração', 'Inativo para atualização', 'Inativo temporariamente',
    'Inativo por falta de conexão','Inativo - Operação fechada'],
    [sfNaoMapeado, sfDisponivel, sfIndisponivel, sfExcluir, sfAguardandoAtivacao, sfInativoChurn,
    sfInativoPeloFinanceiro, sfInativoPeloRestaurante, sfInativoPelaIntegracao,
    sfInativoParaAtualizacao, sfInativoTemporariamente,sfInativoPorFaltaDeConexao,
    sfInativoOperacaoFechada]);
end;

function FormaPagamentoToStrNome(const t: TiFoodFormaPagamento): string;
begin
  Result := EnumeradoToStr(t, ['Nao Mapeado', 'VALE REFEICAO', 'CARTAO OFFLINE',
    'CARTAO OFFLINE', 'VALE REFEICAO', 'CARTAO OFFLINE', 'VALE REFEICAO',
    'VOUCHER', 'CARTAO ONLINE', 'DINHEIRO', 'CARTAO ONLINE', 'CHEQUE',
    'CARTAO ONLINE', 'CARTAO ONLINE', 'DESCONTO', 'CARTAO OFFLINE',
    'VALE REFEICAO', 'VALE REFEICAO', 'CARTAO OFFLINE', 'CARTAO OFFLINE',
    'CARTAO OFFLINE', 'CARTAO OFFLINE', 'CARTAO OFFLINE', 'CARTAO ONLINE',
    'VALE REFEICAO', 'VALE REFEICAO', 'VALE REFEICAO', 'CARTAO OFFLINE',
    'CARTAO OFFLINE', 'CARTAO OFFLINE', 'CARTAO OFFLINE', 'APP ONLINE',
    'VALE REFEICAO', 'CARTAO OFFLINE', 'VALE REFEICAO', 'CARTAO ONLINE',
    'CARTAO ONLINE', 'CARTAO ONLINE', 'CARTAO ONLINE'], [fpNaoMapeado, fpVR_SMA, fpDNREST,
    fpMEREST, fpTRE, fpVIREST, fpVVREST, fpVOUCHER, fpDNR, fpDIN, fpVIS, fpCHE,
    fpAM, fpMC, fpBON, fpRAM, fpGRNCAR, fpRSODEX, fpVSREST, fpRDREST, fpRHIP,
    fpREC, fpRED, fpELO, fpVALECA, fpTVER, fpRSELE, fpBANRC, fpBANRD, fpGOODC,
    fpVERDEC, fpPAY, fpCPRCAR, fpGER_CT, fpGRNCPL, fpVISE, fpMCMA, fpHIPER, fpIFE]);
end;

function FormaPagamentoToStrDesc(const t: TiFoodFormaPagamento): string;
begin
  Result := EnumeradoToStr(t, ['Nao Mapeado', 'VALE - VR SMART (CARTÃO)',
    'CRÉDITO - DINERS (MÁQUINA)', 'DÉBITO - MASTERCARD (MÁQUINA)',
    'VALE - TICKET RESTAURANTE (CARTÃO)', 'DÉBITO - VISA (MÁQUINA)',
    'VALE - ALELO REFEIÇÃO / VISA VALE (CARTÃO)', 'VOUCHER', 'DINERS',
    'DINHEIRO', 'VISA', 'CHEQUE', 'AMEX', 'MASTERCARD', 'DESCONTO',
    'CRÉDITO - AMERICAN EXPRESS (MÁQUINA)', 'VALE - GREEN CARD (CARTÃO)',
    'VALE - SODEXO (CARTÃO)', 'CRÉDITO - VISA (MÁQUINA)',
    'CRÉDITO - MASTERCARD (MÁQUINA)', 'CRÉDITO - HIPERCARD (MÁQUINA)',
    'CRÉDITO - ELO (MÁQUINA)', 'DÉBITO - ELO (MÁQUINA)', 'ELO',
    'VALE - VALE CARD', 'VALE - VEROCARD (CARTÃO)', 'VALE - REFEISUL (CARTÃO)',
    'CRÉDITO - BANRICOMPRAS (MÁQUINA)', 'DÉBITO - BANRICOMPRAS (MÁQUINA)',
    'CRÉDITO - GOODCARD (MÁQUINA)', 'CRÉDITO - VERDECARD (MÁQUINA)', 'PAYPAL',
    'VALE - COOPER CARD CARTÃO)', 'TERMINAL BANCARIA - PAGO CONTRA ENTREGA',
    'VALE - GREEN CARD (PAPEL)', 'VISA ELECTRON', 'MASTERCARD MAESTRO',
    'HIPERCARD ONLINE', 'IFOOD OFFICE'], [fpNaoMapeado, fpVR_SMA, fpDNREST, fpMEREST, fpTRE,
    fpVIREST, fpVVREST, fpVOUCHER, fpDNR, fpDIN, fpVIS, fpCHE, fpAM, fpMC,
    fpBON, fpRAM, fpGRNCAR, fpRSODEX, fpVSREST, fpRDREST, fpRHIP, fpREC, fpRED,
    fpELO, fpVALECA, fpTVER, fpRSELE, fpBANRC, fpBANRD, fpGOODC, fpVERDEC,
    fpPAY, fpCPRCAR, fpGER_CT, fpGRNCPL, fpVISE, fpMCMA, fpHIPER, fpIFE]);
end;

function FormaPagamentoToStrAbv(const t: TiFoodFormaPagamento): string;
begin
  Result := EnumeradoToStr(t, ['Nao Mapeado', 'VR_SMA', 'DNREST', 'MEREST',
    'TRE', 'VIREST', 'VVREST', 'VOUCHER', 'DNR', 'DIN', 'VIS', 'CHE', 'AM',
    'MC', 'BON', 'RAM', 'GRNCAR', 'RSODEX', 'VSREST', 'RDREST', 'RHIP', 'REC',
    'RED', 'ELO', 'VALECA', 'TVER', 'RSELE', 'BANRC', 'BANRD', 'GOODC',
    'VERDEC', 'PAY', 'CPRCAR', 'GER_CT', 'GRNCPL', 'VISE', 'MCMA', 'HIPER', 'IFE'],
    [fpNaoMapeado, fpVR_SMA, fpDNREST, fpMEREST, fpTRE, fpVIREST, fpVVREST,
    fpVOUCHER, fpDNR, fpDIN, fpVIS, fpCHE, fpAM, fpMC, fpBON, fpRAM, fpGRNCAR,
    fpRSODEX, fpVSREST, fpRDREST, fpRHIP, fpREC, fpRED, fpELO, fpVALECA, fpTVER,
    fpRSELE, fpBANRC, fpBANRD, fpGOODC, fpVERDEC, fpPAY, fpCPRCAR, fpGER_CT,
    fpGRNCPL, fpVISE, fpMCMA, fpHIPER, fpIFE]);
end;

function StrToFormaPagamentoDesc(out ok: boolean; const s: string)
  : TiFoodFormaPagamento;
begin
  Result := StrToEnumerado(ok, s, ['Nao Mapeado', 'VALE - VR SMART (CARTÃO)',
    'CRÉDITO - DINERS (MÁQUINA)', 'DÉBITO - MASTERCARD (MÁQUINA)',
    'VALE - TICKET RESTAURANTE (CARTÃO)', 'DÉBITO - VISA (MÁQUINA)',
    'VALE - ALELO REFEIÇÃO / VISA VALE (CARTÃO)', 'VOUCHER', 'DINERS',
    'DINHEIRO', 'VISA', 'CHEQUE', 'AMEX', 'MASTERCARD', 'DESCONTO',
    'CRÉDITO - AMERICAN EXPRESS (MÁQUINA)', 'VALE - GREEN CARD (CARTÃO)',
    'VALE - SODEXO (CARTÃO)', 'CRÉDITO - VISA (MÁQUINA)',
    'CRÉDITO - MASTERCARD (MÁQUINA)', 'CRÉDITO - HIPERCARD (MÁQUINA)',
    'CRÉDITO - ELO (MÁQUINA)', 'DÉBITO - ELO (MÁQUINA)', 'ELO',
    'VALE - VALE CARD', 'VALE - VEROCARD (CARTÃO)', 'VALE - REFEISUL (CARTÃO)',
    'CRÉDITO - BANRICOMPRAS (MÁQUINA)', 'DÉBITO - BANRICOMPRAS (MÁQUINA)',
    'CRÉDITO - GOODCARD (MÁQUINA)', 'CRÉDITO - VERDECARD (MÁQUINA)', 'PAYPAL',
    'VALE - COOPER CARD CARTÃO)', 'TERMINAL BANCARIA - PAGO CONTRA ENTREGA',
    'VALE - GREEN CARD (PAPEL)', 'VISA ELECTRON', 'MASTERCARD MAESTRO',
    'HIPERCARD ONLINE', 'IFOOD OFFICE'], [fpNaoMapeado, fpVR_SMA, fpDNREST, fpMEREST, fpTRE,
    fpVIREST, fpVVREST, fpVOUCHER, fpDNR, fpDIN, fpVIS, fpCHE, fpAM, fpMC,
    fpBON, fpRAM, fpGRNCAR, fpRSODEX, fpVSREST, fpRDREST, fpRHIP, fpREC, fpRED,
    fpELO, fpVALECA, fpTVER, fpRSELE, fpBANRC, fpBANRD, fpGOODC, fpVERDEC,
    fpPAY, fpCPRCAR, fpGER_CT, fpGRNCPL, fpVISE, fpMCMA, fpHIPER, fpIFE]);
end;

function StrToFormaPagamentoAbv(out ok: boolean; const s: string)
  : TiFoodFormaPagamento;
begin
  Result := StrToEnumerado(ok, s, ['Nao Mapeado', 'VR_SMA', 'DNREST', 'MEREST',
    'TRE', 'VIREST', 'VVREST', 'VOUCHER', 'DNR', 'DIN', 'VIS', 'CHE', 'AM',
    'MC', 'BON', 'RAM', 'GRNCAR', 'RSODEX', 'VSREST', 'RDREST', 'RHIP', 'REC',
    'RED', 'ELO', 'VALECA', 'TVER', 'RSELE', 'BANRC', 'BANRD', 'GOODC',
    'VERDEC', 'PAY', 'CPRCAR', 'GER_CT', 'GRNCPL', 'VISE', 'MCMA', 'HIPER', 'IFE'],
    [fpNaoMapeado, fpVR_SMA, fpDNREST, fpMEREST, fpTRE, fpVIREST, fpVVREST,
    fpVOUCHER, fpDNR, fpDIN, fpVIS, fpCHE, fpAM, fpMC, fpBON, fpRAM, fpGRNCAR,
    fpRSODEX, fpVSREST, fpRDREST, fpRHIP, fpREC, fpRED, fpELO, fpVALECA, fpTVER,
    fpRSELE, fpBANRC, fpBANRD, fpGOODC, fpVERDEC, fpPAY, fpCPRCAR, fpGER_CT,
    fpGRNCPL, fpVISE, fpMCMA, fpHIPER, fpIFE]);
end;

function MoedatoToStrNome(const t: TiFoodMoeda): string;
begin
  Result := EnumeradoToStr(t, ['AFN', 'ZAR', 'ALL', 'AOA', 'SAR', 'DZD', 'ARS',
    'AMD', 'AWG', 'AUD', 'AZN', 'BSD', 'BHD', 'BDT', 'BBD', 'BYN', 'BZD', 'BMD',
    'BOB', 'BAM', 'BWP', 'BRL', 'BND', 'BGN', 'BIF', 'BTN', 'CVE', 'KHR', 'CAD',
    'QAR', 'KYD', 'KZT', 'CLF', 'CLP', 'CNY', 'SGD', 'COP', 'KMF', 'CDF', 'KPW',
    'KRW', 'CRC', 'KWD', 'HRK', 'CUP', 'DKK', 'DJF', 'EGP', 'SVC', 'AED', 'ERN',
    'ETB', 'FKP', 'FJD', 'PHP', 'TWD', 'GMD', 'GHS', 'GEL', 'GIP', 'GTQ', 'GYD',
    'GNF', 'GWP', 'HTG', 'HNL', 'HKD', 'HUF', 'YER', 'INR', 'IDR', 'IRR', 'IQD',
    'ISK', 'ILS', 'JMD', 'JPY', 'JOD', 'LAK', 'LSL', 'LBP', 'LRD', 'LYD', 'MOP',
    'MKD', 'MGA', 'MYR', 'MWK', 'MVR', 'MAD', 'MUR', 'MRO', 'MRU', 'MXN', 'MMK',
    'MZN', 'MDL', 'MNT', 'NAD', 'NPR', 'NIO', 'NGN', 'NOK', 'OMR', 'PAB', 'PGK',
    'PKR', 'PYG', 'PEN', 'XPF', 'PLN', 'KES', 'KGS', 'DOP', 'RON', 'RWF', 'RUB',
    'SBD', 'WST', 'SHP', 'STD', 'SLL', 'RSD', 'SCR', 'SYP', 'SOS', 'LKR', 'SZL',
    'SDG', 'SSP', 'SEK', 'SRD', 'TJS', 'THB', 'TZS', 'CZK', 'TOP', 'TTD', 'TND',
    'TMT', 'TRY', 'UAH', 'UGX', 'UYU', 'UZS', 'VUV', 'VES', 'VND', 'ZMW', 'ZWL',
    'XAU', 'EUR', 'XEU', 'CNH', 'GBP', 'CHF', 'XOF', 'XAF', 'ANG', 'NZD', 'USD',
    'XCD', 'SDR'], [moAFN, moZAR, moALL, moAOA, moSAR, moDZD, moARS, moAMD,
    moAWG, moAUD, moAZN, moBSD, moBHD, moBDT, moBBD, moBYN, moBZD, moBMD, moBOB,
    moBAM, moBWP, moBRL, moBND, moBGN, moBIF, moBTN, moCVE, moKHR, moCAD, moQAR,
    moKYD, moKZT, moCLF, moCLP, moCNY, moSGD, moCOP, moKMF, moCDF, moKPW, moKRW,
    moCRC, moKWD, moHRK, moCUP, moDKK, moDJF, moEGP, moSVC, moAED, moERN, moETB,
    moFKP, moFJD, moPHP, moTWD, moGMD, moGHS, moGEL, moGIP, moGTQ, moGYD, moGNF,
    moGWP, moHTG, moHNL, moHKD, moHUF, moYER, moINR, moIDR, moIRR, moIQD, moISK,
    moILS, moJMD, moJPY, moJOD, moLAK, moLSL, moLBP, moLRD, moLYD, moMOP, moMKD,
    moMGA, moMYR, moMWK, moMVR, moMAD, moMUR, moMRO, moMRU, moMXN, moMMK, moMZN,
    moMDL, moMNT, moNAD, moNPR, moNIO, moNGN, moNOK, moOMR, moPAB, moPGK, moPKR,
    moPYG, moPEN, moXPF, moPLN, moKES, moKGS, moDOP, moRON, moRWF, moRUB, moSBD,
    moWST, moSHP, moSTD, moSLL, moRSD, moSCR, moSYP, moSOS, moLKR, moSZL, moSDG,
    moSSP, moSEK, moSRD, moTJS, moTHB, moTZS, moCZK, moTOP, moTTD, moTND, moTMT,
    moTRY, moUAH, moUGX, moUYU, moUZS, moVUV, moVES, moVND, moZMW, moZWL, moXAU,
    moEUR, moXEU, moCNH, moGBP, moCHF, moXOF, moXAF, moANG, moNZD, moUSD,
    moXCD, moSDR]);
end;

function StrToMoedatoNome(out ok: boolean; const s: string): TiFoodMoeda;
begin
  Result := StrToEnumerado(ok, s, ['AFN', 'ZAR', 'ALL', 'AOA', 'SAR', 'DZD',
    'ARS', 'AMD', 'AWG', 'AUD', 'AZN', 'BSD', 'BHD', 'BDT', 'BBD', 'BYN', 'BZD',
    'BMD', 'BOB', 'BAM', 'BWP', 'BRL', 'BND', 'BGN', 'BIF', 'BTN', 'CVE', 'KHR',
    'CAD', 'QAR', 'KYD', 'KZT', 'CLF', 'CLP', 'CNY', 'SGD', 'COP', 'KMF', 'CDF',
    'KPW', 'KRW', 'CRC', 'KWD', 'HRK', 'CUP', 'DKK', 'DJF', 'EGP', 'SVC', 'AED',
    'ERN', 'ETB', 'FKP', 'FJD', 'PHP', 'TWD', 'GMD', 'GHS', 'GEL', 'GIP', 'GTQ',
    'GYD', 'GNF', 'GWP', 'HTG', 'HNL', 'HKD', 'HUF', 'YER', 'INR', 'IDR', 'IRR',
    'IQD', 'ISK', 'ILS', 'JMD', 'JPY', 'JOD', 'LAK', 'LSL', 'LBP', 'LRD', 'LYD',
    'MOP', 'MKD', 'MGA', 'MYR', 'MWK', 'MVR', 'MAD', 'MUR', 'MRO', 'MRU', 'MXN',
    'MMK', 'MZN', 'MDL', 'MNT', 'NAD', 'NPR', 'NIO', 'NGN', 'NOK', 'OMR', 'PAB',
    'PGK', 'PKR', 'PYG', 'PEN', 'XPF', 'PLN', 'KES', 'KGS', 'DOP', 'RON', 'RWF',
    'RUB', 'SBD', 'WST', 'SHP', 'STD', 'SLL', 'RSD', 'SCR', 'SYP', 'SOS', 'LKR',
    'SZL', 'SDG', 'SSP', 'SEK', 'SRD', 'TJS', 'THB', 'TZS', 'CZK', 'TOP', 'TTD',
    'TND', 'TMT', 'TRY', 'UAH', 'UGX', 'UYU', 'UZS', 'VUV', 'VES', 'VND', 'ZMW',
    'ZWL', 'XAU', 'EUR', 'XEU', 'CNH', 'GBP', 'CHF', 'XOF', 'XAF', 'ANG', 'NZD',
    'USD', 'XCD', 'SDR'], [moAFN, moZAR, moALL, moAOA, moSAR, moDZD, moARS,
    moAMD, moAWG, moAUD, moAZN, moBSD, moBHD, moBDT, moBBD, moBYN, moBZD, moBMD,
    moBOB, moBAM, moBWP, moBRL, moBND, moBGN, moBIF, moBTN, moCVE, moKHR, moCAD,
    moQAR, moKYD, moKZT, moCLF, moCLP, moCNY, moSGD, moCOP, moKMF, moCDF, moKPW,
    moKRW, moCRC, moKWD, moHRK, moCUP, moDKK, moDJF, moEGP, moSVC, moAED, moERN,
    moETB, moFKP, moFJD, moPHP, moTWD, moGMD, moGHS, moGEL, moGIP, moGTQ, moGYD,
    moGNF, moGWP, moHTG, moHNL, moHKD, moHUF, moYER, moINR, moIDR, moIRR, moIQD,
    moISK, moILS, moJMD, moJPY, moJOD, moLAK, moLSL, moLBP, moLRD, moLYD, moMOP,
    moMKD, moMGA, moMYR, moMWK, moMVR, moMAD, moMUR, moMRO, moMRU, moMXN, moMMK,
    moMZN, moMDL, moMNT, moNAD, moNPR, moNIO, moNGN, moNOK, moOMR, moPAB, moPGK,
    moPKR, moPYG, moPEN, moXPF, moPLN, moKES, moKGS, moDOP, moRON, moRWF, moRUB,
    moSBD, moWST, moSHP, moSTD, moSLL, moRSD, moSCR, moSYP, moSOS, moLKR, moSZL,
    moSDG, moSSP, moSEK, moSRD, moTJS, moTHB, moTZS, moCZK, moTOP, moTTD, moTND,
    moTMT, moTRY, moUAH, moUGX, moUYU, moUZS, moVUV, moVES, moVND, moZMW, moZWL,
    moXAU, moEUR, moXEU, moCNH, moGBP, moCHF, moXOF, moXAF, moANG, moNZD, moUSD,
    moXCD, moSDR]);
end;

function MoedatoToStrDesc(const t: TiFoodMoeda): string;
begin
  Result := EnumeradoToStr(t, ['AFEGANE AFEGANIST', 'RANDE/AFRICA SUL',
    'LEK ALBANIA REP', 'KWANZA/ANGOLA', 'RIAL/ARAB SAUDITA', 'DINAR ARGELINO',
    'PESO ARGENTINO', 'DRAM ARMENIA REP', 'FLORIM/ARUBA', 'DOLAR AUSTRALIANO',
    'MANAT ARZEBAIJAO', 'DOLAR/BAHAMAS', 'DINAR/BAHREIN', 'TACA/BANGLADESH',
    'DOLAR/BARBADOS', 'RUBLO BELARUS', 'DOLAR/BELIZE', 'DOLAR/BERMUDAS',
    'BOLIVIANO/BOLIVIA', 'MARCO CONV BOSNIA', 'PULA/BOTSWANA', 'REAL BRASIL',
    'DOLAR BRUNEI', 'LEV/BULGARIA, REP', 'FRANCO/BURUNDI', 'NGULTRUM/BUTAO',
    'ESCUDO CABO VERDE', 'RIEL/CAMBOJA', 'DOLAR CANADENSE', 'RIAL/CATAR',
    'DOLAR CAYMAN', 'TENGE CAZAQUISTAO', 'UNIDADE DE FOMENTO DO CHILE',
    'PESO CHILE', 'RENMINBI CHINES', 'DOLAR CINGAPURA', 'PESO/COLOMBIA',
    'FRANCO/COMORES', 'FRANCO CONGOLES', 'WON/COREIA NORTE', 'WON COREIA SUL',
    'COLON/COSTA RICA', 'DINAR/KWAIT', 'KUNA/CROACIA', 'PESO/CUBA',
    'COROA DINAMARQUESA', 'FRANCO/DJIBUTI', 'LIBRA/EGITO', 'COLON/EL SALVADOR',
    'DIRHAM/EMIR.ARABE', 'NAKFA ERITREIA', 'BIRR/ETIOPIA', 'LIBRA/FALKLAND',
    'DOLAR FIJI', 'PESO/FILIPINAS', 'NOVO DOLAR/TAIWAN', 'DALASI/GAMBIA',
    'CEDI GANA', 'LARI GEORGIA', 'LIBRA/GIBRALTAR', 'QUETZAL/GUATEMALA',
    'DOLAR DA GUIANA', 'FRANCO/GUINE', 'PESO/GUINE BISSAU', 'GOURDE/HAITI',
    'LEMPIRA/HONDURAS', 'DOLAR HONG KONG', 'FORINT/HUNGRIA', 'RIAL/IEMEN',
    'RUPIA/INDIA', 'RUPIA/INDONESIA', 'RIAL/IRAN, REP', 'DINAR/IRAQUE',
    'COROA ISLND/ISLAN', 'SHEKEL/ISRAEL', 'DOLAR/JAMAICA', 'IENE',
    'DINAR/JORDANIA', 'QUIPE/LAOS, REP', 'LOTI/LESOTO', 'LIBRA/LIBANO',
    'DOLAR LIBERIA', 'DINAR/LIBIA', 'PATACA/MACAU', 'DINAR/MACEDONIA',
    'ARIARY MADAGASCAR', 'RINGGIT/MALASIA', 'QUACHA/MALAVI', 'RUFIA/MALDIVAS',
    'DIRHAM/MARROCOS', 'RUPIA/MAURICIO', 'UGUIA MAURITANIA', 'UGUIA MAURITANIA',
    'PESO/MEXICO', 'QUIATE/BIRMANIA', 'NOVA METICAL/MOCA', 'LEU/MOLDAVIA, REP',
    'TUGRIK/MONGOLIA', 'DOLAR DA NAMIBIA', 'RUPIA/NEPAL', 'CORDOBA OURO',
    'NAIRA/NIGERIA', 'COROA NORUEGUESA', 'RIAL/OMA', 'BALBOA/PANAMA',
    'KINA/PAPUA N GUIN', 'RUPIA/PAQUISTAO', 'GUARANI/PARAGUAI', 'NOVO SOL/PERU',
    'FRANCO CFP', 'ZLOTY/POLONIA', 'XELIM/QUENIA', 'SOM QUIRGUISTAO',
    'PESO/REP. DOMINIC', 'NOVO LEU/ROMENIA', 'FRANCO/RUANDA', 'RUBLO/RUSSIA',
    'DOLAR IL SALOMAO', 'TALA SAMOA', 'LIBRA/STA HELENA', 'DOBRA S TOME PRIN',
    'LEONE/SERRA LEOA', 'DINAR SERVIO SERVIA', 'RUPIA/SEYCHELES',
    'LIBRA/SIRIA, REP', 'XELIM/SOMALIA', 'RUPIA/SRI LANKA', 'LILANGENI/SUAZIL',
    'NOVA LIBRA SUDANESA', 'LIBRA SUL SUDANESA', 'COROA SUECA',
    'DOLAR/SURINAME', 'SOMONI TADJIQUISTAO', 'BATH/TAILANDIA', 'XELIM/TANZANIA',
    'COROA TCHECA', 'PAANGA/TONGA', 'DOLAR/TRIN. TOBAG', 'DINAR/TUNISIA',
    'NOVO MANAT TURCOM', 'LIRA TURCA', 'HRYVNIA UCRANIA', 'XELIM/UGANDA',
    'PESO/URUGUAIO', 'SOM UZBEQUISTAO', 'VATU VANUATU',
    'BOLIVAR SOBERANO VENEZUELANO', 'DONGUE/VIETNAN', 'QUACHA ZAMBIA',
    'DOLAR ZIMBABUE', 'OURO', 'EURO', 'UNID.MONET.EUROP.', 'RENMINBI HONG KONG',
    'LIBRA ESTERLINA', 'FRANCO SUICO', 'FRANCO CFA BCEAO', 'FRANCO CFA BEAC',
    'GUILDER ANTILHAS HOLANDESAS', 'DOLAR NOVA ZELANDIA', 'DOLAR DOS EUA',
    'DOLAR CARIBE ORIENTAL', 'DIREITO ESPECIAL'], [moAFN, moZAR, moALL, moAOA,
    moSAR, moDZD, moARS, moAMD, moAWG, moAUD, moAZN, moBSD, moBHD, moBDT, moBBD,
    moBYN, moBZD, moBMD, moBOB, moBAM, moBWP, moBRL, moBND, moBGN, moBIF, moBTN,
    moCVE, moKHR, moCAD, moQAR, moKYD, moKZT, moCLF, moCLP, moCNY, moSGD, moCOP,
    moKMF, moCDF, moKPW, moKRW, moCRC, moKWD, moHRK, moCUP, moDKK, moDJF, moEGP,
    moSVC, moAED, moERN, moETB, moFKP, moFJD, moPHP, moTWD, moGMD, moGHS, moGEL,
    moGIP, moGTQ, moGYD, moGNF, moGWP, moHTG, moHNL, moHKD, moHUF, moYER, moINR,
    moIDR, moIRR, moIQD, moISK, moILS, moJMD, moJPY, moJOD, moLAK, moLSL, moLBP,
    moLRD, moLYD, moMOP, moMKD, moMGA, moMYR, moMWK, moMVR, moMAD, moMUR, moMRO,
    moMRU, moMXN, moMMK, moMZN, moMDL, moMNT, moNAD, moNPR, moNIO, moNGN, moNOK,
    moOMR, moPAB, moPGK, moPKR, moPYG, moPEN, moXPF, moPLN, moKES, moKGS, moDOP,
    moRON, moRWF, moRUB, moSBD, moWST, moSHP, moSTD, moSLL, moRSD, moSCR, moSYP,
    moSOS, moLKR, moSZL, moSDG, moSSP, moSEK, moSRD, moTJS, moTHB, moTZS, moCZK,
    moTOP, moTTD, moTND, moTMT, moTRY, moUAH, moUGX, moUYU, moUZS, moVUV, moVES,
    moVND, moZMW, moZWL, moXAU, moEUR, moXEU, moCNH, moGBP, moCHF, moXOF, moXAF,
    moANG, moNZD, moUSD, moXCD, moSDR]);
end;

function StrToMoedatoDesc(out ok: boolean; const s: string): TiFoodMoeda;
begin
  Result := StrToEnumerado(ok, s, ['AFEGANE AFEGANIST', 'RANDE/AFRICA SUL',
    'LEK ALBANIA REP', 'KWANZA/ANGOLA', 'RIAL/ARAB SAUDITA', 'DINAR ARGELINO',
    'PESO ARGENTINO', 'DRAM ARMENIA REP', 'FLORIM/ARUBA', 'DOLAR AUSTRALIANO',
    'MANAT ARZEBAIJAO', 'DOLAR/BAHAMAS', 'DINAR/BAHREIN', 'TACA/BANGLADESH',
    'DOLAR/BARBADOS', 'RUBLO BELARUS', 'DOLAR/BELIZE', 'DOLAR/BERMUDAS',
    'BOLIVIANO/BOLIVIA', 'MARCO CONV BOSNIA', 'PULA/BOTSWANA', 'REAL BRASIL',
    'DOLAR BRUNEI', 'LEV/BULGARIA, REP', 'FRANCO/BURUNDI', 'NGULTRUM/BUTAO',
    'ESCUDO CABO VERDE', 'RIEL/CAMBOJA', 'DOLAR CANADENSE', 'RIAL/CATAR',
    'DOLAR CAYMAN', 'TENGE CAZAQUISTAO', 'UNIDADE DE FOMENTO DO CHILE',
    'PESO CHILE', 'RENMINBI CHINES', 'DOLAR CINGAPURA', 'PESO/COLOMBIA',
    'FRANCO/COMORES', 'FRANCO CONGOLES', 'WON/COREIA NORTE', 'WON COREIA SUL',
    'COLON/COSTA RICA', 'DINAR/KWAIT', 'KUNA/CROACIA', 'PESO/CUBA',
    'COROA DINAMARQUESA', 'FRANCO/DJIBUTI', 'LIBRA/EGITO', 'COLON/EL SALVADOR',
    'DIRHAM/EMIR.ARABE', 'NAKFA ERITREIA', 'BIRR/ETIOPIA', 'LIBRA/FALKLAND',
    'DOLAR FIJI', 'PESO/FILIPINAS', 'NOVO DOLAR/TAIWAN', 'DALASI/GAMBIA',
    'CEDI GANA', 'LARI GEORGIA', 'LIBRA/GIBRALTAR', 'QUETZAL/GUATEMALA',
    'DOLAR DA GUIANA', 'FRANCO/GUINE', 'PESO/GUINE BISSAU', 'GOURDE/HAITI',
    'LEMPIRA/HONDURAS', 'DOLAR HONG KONG', 'FORINT/HUNGRIA', 'RIAL/IEMEN',
    'RUPIA/INDIA', 'RUPIA/INDONESIA', 'RIAL/IRAN, REP', 'DINAR/IRAQUE',
    'COROA ISLND/ISLAN', 'SHEKEL/ISRAEL', 'DOLAR/JAMAICA', 'IENE',
    'DINAR/JORDANIA', 'QUIPE/LAOS, REP', 'LOTI/LESOTO', 'LIBRA/LIBANO',
    'DOLAR LIBERIA', 'DINAR/LIBIA', 'PATACA/MACAU', 'DINAR/MACEDONIA',
    'ARIARY MADAGASCAR', 'RINGGIT/MALASIA', 'QUACHA/MALAVI', 'RUFIA/MALDIVAS',
    'DIRHAM/MARROCOS', 'RUPIA/MAURICIO', 'UGUIA MAURITANIA', 'UGUIA MAURITANIA',
    'PESO/MEXICO', 'QUIATE/BIRMANIA', 'NOVA METICAL/MOCA', 'LEU/MOLDAVIA, REP',
    'TUGRIK/MONGOLIA', 'DOLAR DA NAMIBIA', 'RUPIA/NEPAL', 'CORDOBA OURO',
    'NAIRA/NIGERIA', 'COROA NORUEGUESA', 'RIAL/OMA', 'BALBOA/PANAMA',
    'KINA/PAPUA N GUIN', 'RUPIA/PAQUISTAO', 'GUARANI/PARAGUAI', 'NOVO SOL/PERU',
    'FRANCO CFP', 'ZLOTY/POLONIA', 'XELIM/QUENIA', 'SOM QUIRGUISTAO',
    'PESO/REP. DOMINIC', 'NOVO LEU/ROMENIA', 'FRANCO/RUANDA', 'RUBLO/RUSSIA',
    'DOLAR IL SALOMAO', 'TALA SAMOA', 'LIBRA/STA HELENA', 'DOBRA S TOME PRIN',
    'LEONE/SERRA LEOA', 'DINAR SERVIO SERVIA', 'RUPIA/SEYCHELES',
    'LIBRA/SIRIA, REP', 'XELIM/SOMALIA', 'RUPIA/SRI LANKA', 'LILANGENI/SUAZIL',
    'NOVA LIBRA SUDANESA', 'LIBRA SUL SUDANESA', 'COROA SUECA',
    'DOLAR/SURINAME', 'SOMONI TADJIQUISTAO', 'BATH/TAILANDIA', 'XELIM/TANZANIA',
    'COROA TCHECA', 'PAANGA/TONGA', 'DOLAR/TRIN. TOBAG', 'DINAR/TUNISIA',
    'NOVO MANAT TURCOM', 'LIRA TURCA', 'HRYVNIA UCRANIA', 'XELIM/UGANDA',
    'PESO/URUGUAIO', 'SOM UZBEQUISTAO', 'VATU VANUATU',
    'BOLIVAR SOBERANO VENEZUELANO', 'DONGUE/VIETNAN', 'QUACHA ZAMBIA',
    'DOLAR ZIMBABUE', 'OURO', 'EURO', 'UNID.MONET.EUROP.', 'RENMINBI HONG KONG',
    'LIBRA ESTERLINA', 'FRANCO SUICO', 'FRANCO CFA BCEAO', 'FRANCO CFA BEAC',
    'GUILDER ANTILHAS HOLANDESAS', 'DOLAR NOVA ZELANDIA', 'DOLAR DOS EUA',
    'DOLAR CARIBE ORIENTAL', 'DIREITO ESPECIAL'], [moAFN, moZAR, moALL, moAOA,
    moSAR, moDZD, moARS, moAMD, moAWG, moAUD, moAZN, moBSD, moBHD, moBDT, moBBD,
    moBYN, moBZD, moBMD, moBOB, moBAM, moBWP, moBRL, moBND, moBGN, moBIF, moBTN,
    moCVE, moKHR, moCAD, moQAR, moKYD, moKZT, moCLF, moCLP, moCNY, moSGD, moCOP,
    moKMF, moCDF, moKPW, moKRW, moCRC, moKWD, moHRK, moCUP, moDKK, moDJF, moEGP,
    moSVC, moAED, moERN, moETB, moFKP, moFJD, moPHP, moTWD, moGMD, moGHS, moGEL,
    moGIP, moGTQ, moGYD, moGNF, moGWP, moHTG, moHNL, moHKD, moHUF, moYER, moINR,
    moIDR, moIRR, moIQD, moISK, moILS, moJMD, moJPY, moJOD, moLAK, moLSL, moLBP,
    moLRD, moLYD, moMOP, moMKD, moMGA, moMYR, moMWK, moMVR, moMAD, moMUR, moMRO,
    moMRU, moMXN, moMMK, moMZN, moMDL, moMNT, moNAD, moNPR, moNIO, moNGN, moNOK,
    moOMR, moPAB, moPGK, moPKR, moPYG, moPEN, moXPF, moPLN, moKES, moKGS, moDOP,
    moRON, moRWF, moRUB, moSBD, moWST, moSHP, moSTD, moSLL, moRSD, moSCR, moSYP,
    moSOS, moLKR, moSZL, moSDG, moSSP, moSEK, moSRD, moTJS, moTHB, moTZS, moCZK,
    moTOP, moTTD, moTND, moTMT, moTRY, moUAH, moUGX, moUYU, moUZS, moVUV, moVES,
    moVND, moZMW, moZWL, moXAU, moEUR, moXEU, moCNH, moGBP, moCHF, moXOF, moXAF,
    moANG, moNZD, moUSD, moXCD, moSDR])
end;

end.
