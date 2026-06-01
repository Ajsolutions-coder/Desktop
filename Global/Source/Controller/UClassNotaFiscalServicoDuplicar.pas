unit UClassNotaFiscalServicoDuplicar;

interface

uses db, Messages, SysUtils, StrUtils, Forms, FireDAC.Comp.Client,
     UClassGlobal, UDMNotaFiscalServico, UClassAuditoria, UClassNotaFiscalServico, UDMBase;

type
  TOrdemServicoDuplicar = class

  Published
    class procedure AtualizarDadosNovaNFSe(pId: Integer);
    class procedure AtualizarDadosNotaNFSeNF(pNF: Integer);
    class function DuplicarNFSe(pId: Integer): Integer;
  End;

implementation

{ TOrdemProducaoDuplicar }

uses UClassOrdemServicoFinanceiro;

class procedure TOrdemServicoDuplicar.AtualizarDadosNotaNFSeNF(pNF: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalServico.fdtrnsNotaFiscalServico;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_NOTA_SERVICO_NFSE                                 ');
    Query.SQL.Add(' set NFSE_STATUS = NULL,                                     ');
    Query.SQL.Add('     NFSE_CHAVE_ACESSO = NULL,                               ');
    Query.SQL.Add('     NFSE_PROTOCOLO_AUT = NULL,                              ');
    Query.SQL.Add('     NFSE_DATA_HORA_TRANS = NULL,                            ');
    Query.SQL.Add('     NFSE_COD_RETORNO = NULL,                                ');
    Query.SQL.Add('     NFSE_MSG_RETORNO = NULL,                                ');
    Query.SQL.Add('     NFSE_CAMINHO_PDF = NULL,                                ');
    Query.SQL.Add('     NFSE_CAMINHO_XML = NULL,                                ');
    Query.SQL.Add('     NFSE_CAMINHO_XML_CANC = NULL,                           ');
    Query.SQL.Add('     NFSE_CAMINHO_XML_AUT = NULL,                            ');
    Query.SQL.Add('     NFSE_DATA_HORA_CANC = NULL,                             ');
    Query.SQL.Add('     NFSE_PROTOCOLO_CANC = NULL,                             ');
    Query.SQL.Add('     NFSE_MOTIVO_CANCELAMENTO = NULL,                        ');
    Query.SQL.Add('     NFSE_USUARIO = :NFSE_USUARIO,                           ');
    Query.SQL.Add('     NFSE_USUARIO_CANCEL = NULL,                             ');
    Query.SQL.Add('     NFSE_XML_RPS = NULL,                                    ');
    Query.SQL.Add('     NFSE_XML = NULL,                                        ');
    Query.SQL.Add('     NFSE_LOTE = NULL,                                       ');
    Query.SQL.Add('     NFSE_XML_CANC = NULL                                    ');
    Query.SQL.Add(' where (NFSE_EMPRESA = :NFSE_EMPRESA) and                    ');
    Query.SQL.Add('       (NFSE_NOTAFISCAL = :NFSE_NOTAFISCAL)                  ');
    Query.ParamByName('NFSE_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('NFSE_NOTAFISCAL').AsInteger := pNF;
    Query.ParamByName('NFSE_USUARIO').AsInteger := TGlobal.GetInstance.UsuId;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

class procedure TOrdemServicoDuplicar.AtualizarDadosNovaNFSe(pId: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalServico.fdtrnsNotaFiscalServico;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_NOTA_SERVICO                          ');
    Query.SQL.Add(' set                                             ');
    Query.SQL.Add('    NS_STATUS_NFSE = ''A'',                      ');
    Query.SQL.Add('    NS_NUMERO_RPS = NULL,                        ');
    Query.SQL.Add('    NS_NUMERO = NULL,                            ');
    Query.SQL.Add('    NS_PEDIDO_VENDA = NULL,                      ');
    Query.SQL.Add('    NS_ORDEM_SERVICO = NULL,                     ');
    Query.SQL.Add('    NS_DT_LANCAMENTO = :NS_DT_LANCAMENTO,        ');
    Query.SQL.Add('    NS_DT_EMISSAO = :NS_DT_EMISSAO,              ');
    Query.SQL.Add('    NS_USUARIO = :NS_USUARIO                     ');
    Query.SQL.Add(' where (NS_EMPRESA = :NS_EMPRESA) and            ');
    Query.SQL.Add('      (NS_ID = :NS_ID)                           ');
    Query.ParamByName('NS_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('NS_ID').AsInteger := pId;
    Query.ParamByName('NS_DT_EMISSAO').AsDateTime := getNow;
    Query.ParamByName('NS_DT_LANCAMENTO').AsDateTime := getNow;
    Query.ParamByName('NS_USUARIO').AsInteger := TGlobal.GetInstance.UsuId;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

class function TOrdemServicoDuplicar.DuplicarNFSe(pId: Integer): Integer;
var
  vParametro: TParametro;
  vIdNFSe: Integer;
  Query: TFDQuery;
begin
  DMNotaFiscalServico.fdtrnsNotaFiscalServico.StartTransaction;
  try
    vParametro.pInteger01 := pId;
    UClassNotaFiscalServico.AbrirQuery(vParametro);
    vIdNFSe := TGlobal.GetInstance.proximoID('TB_NOTA_SERVICO');
    ConstruiSplash('Duplicando NFS-e: ' + IntToStr(pId) , 'V');
    try
      // Duplicar Pedido
      TGlobal.GetInstance.DuplicarQuery(DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO,
                                        'NS_ID',
                                        vIdNFSe,
                                        DMNotaFiscalServico.fdtrnsNotaFiscalServico);

      TOrdemServicoDuplicar.AtualizarDadosNovaNFSe(vIdNFSe);

      // Duplicar nota
      TGlobal.GetInstance.DuplicarQuery(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_NFSE,
                                        'NFSE_NOTAFISCAL',
                                        vIdNFSe,
                                        DMNotaFiscalServico.fdtrnsNotaFiscalServico);

      TOrdemServicoDuplicar.AtualizarDadosNotaNFSeNF(vIdNFSe);

      // Duplicar Itens
      DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.First;
      while not(DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.Eof) do
      begin
        vParametro.pInteger01 := DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_NOTA_SERVICO.AsInteger;
        vParametro.pInteger02 := DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEMNSI_SEQUENCIA.AsInteger;
        UClassNotaFiscalServico.AbrirQueryItem(vParametro);
        try
          TGlobal.GetInstance.DuplicarQuery(DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM,
                                            'NSI_NOTA_SERVICO',
                                            vIdNFSe,
                                            DMNotaFiscalServico.fdtrnsNotaFiscalServico);
        finally
          DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEM.Close;
        end;
        DMNotaFiscalServico.fdqryLISTA_NOTA_SERVICO_ITEM.Next;
      end;
    finally
      DestruirSplash();
      UClassNotaFiscalServico.FecharQuery;
    end;

    UClassAuditoria.AuditarQuery('TB_NOTA_SERVICO',
                                 'NOTA FISCAL SERIÇO',
                                 IntToStr(vIdNFSe),
                                 'INCLUSAO POR DUPLICACAO DA NFS-e : ' +
                                 IntToStr(pId),
                                 'I',
                                 getNow,
                                 QryAnterior,
                                 QryNovo,
                                 DMNotaFiscalServico.fdtrnsNotaFiscalServico,
                                 TGlobal.GetInstance.UsuId);

    DMNotaFiscalServico.fdtrnsNotaFiscalServico.Commit;
    Result := vIdNFSe;
  except
    on E: Exception do
    begin
      DMNotaFiscalServico.fdtrnsNotaFiscalServico.Rollback;
      raise Exception.Create(E.Message);
    end;
  end;
end;


end.
