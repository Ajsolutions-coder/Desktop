unit Wpp.Types;

interface

uses
  Wpp.Utils;

type
  // Type para Status usado apenas no wrStatus
  TWppStatusType = (wpPronto, wpSolicitando, wpEnviando, wpFinalizado, wpRetirada, wpAceito, wpRecusado);

  // Type para URL
  TWppRequestType = (wrMensagem, wrPdf, wrImagem, wrStatus);

  THTTPMethod = (hmGet, hmPost, hmPut, hmPatch, hmDelete);

  function StatusTypeToStr(const t: TWppStatusType): string;
  function RequestTypeToStr(const t: TWppRequestType): String;

implementation

function RequestTypeToStr(const t: TWppRequestType): String;
begin
  Result := WppEnumUtilities.EnumeradoToStr(t, ['/send-message', '/send-pdf', '/send-image', '/send-status'],
    [wrMensagem, wrPdf, wrImagem, wrStatus]);
end;

function StatusTypeToStr(const t: TWppStatusType): string;
begin
  Result := WppEnumUtilities.EnumeradoToStr(t, ['mensagem_pronto', 'mensagem_solicitando_entregador', 'mensagem_entregando',
                                                'mensagem_finalizado', 'mensagem_retirada', 'mensagem_pedido_aceito',
                                                'mensagem_pedido_recusado'],
    [wpPronto, wpSolicitando, wpEnviando, wpFinalizado, wpRetirada, wpAceito, wpRecusado]);
end;

end.
