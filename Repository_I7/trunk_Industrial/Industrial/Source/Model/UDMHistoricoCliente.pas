unit UDMHistoricoCliente;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  FireDAC.Stan.Async, FireDAC.DApt, UDMBase;

type
  TDMHistoricoCliente = class(TDataModule)
    fdtrnsHistorico: TFDTransaction;
    fdmtbHistorico: TFDMemTable;
    dsHistorico: TDataSource;
    fdqryRECEBIMENTOS_BAIXADOS: TFDQuery;
    fdqryRECEBIMENTOS_VENCIDOS: TFDQuery;
    fdqryRECEBIMENTO_ABERTO: TFDQuery;
    fdqryRECEBIMENTO_ABERTOVALOR_ABERTO: TBCDField;
    fdqryRECEBIMENTOS_VENCIDOSVALOR_VENCIDO: TBCDField;
    fdqryRECEBIMENTOS_BAIXADOSVALOR_BAIXADOS: TBCDField;
    fdmtbHistoricoRECEBIMENTOS_BAIXADOS: TCurrencyField;
    fdmtbHistoricoRECEBIMENTOS_VENCIDOS: TCurrencyField;
    fdmtbHistoricoRECEBIMENTOS_ABERTOS: TCurrencyField;
    fdqryRECEBIMENTO_SISTEMA_S: TFDQuery;
    fdqryRECEBIMENTO_SISTEMA_N: TFDQuery;
    fdqryRECEBIMENTO_SISTEMA_SQTD_RECEB_AB_S: TIntegerField;
    fdqryRECEBIMENTO_SISTEMA_SVALOR_REC_AB_S: TBCDField;
    fdqryRECEBIMENTO_SISTEMA_NQTD_REC_ABERTO_N: TIntegerField;
    fdqryRECEBIMENTO_SISTEMA_NVALOR_REC_ABERTO_N: TBCDField;
    fdqryRECEBIMENTOS_BAIXADOSQTD_BAIXADOS: TIntegerField;
    fdqryRECEBIMENTOS_VENCIDOSQTD_VENCIDO: TIntegerField;
    fdqryRECEBIMENTO_ABERTOQTD_ABERTO: TIntegerField;
    fdmtbHistoricoQTD_REC_BAIXADOS: TIntegerField;
    fdmtbHistoricoQTD_REC_VENCIDOS: TIntegerField;
    fdmtbHistoricoQTD_REC_ABERTO: TIntegerField;
    fdmtbHistoricoRECEBIMENTO_ABERTO_S: TCurrencyField;
    fdmtbHistoricoRECEBIMENTO_ABERTO_N: TCurrencyField;
    fdmtbHistoricoQTD_REC_ABERTO_S: TIntegerField;
    fdmtbHistoricoQTD_REC_ABERTO_N: TIntegerField;
    fdqryRECEBIMENTO_TOTAL: TFDQuery;
    fdqryRECEBIMENTO_TOTALQTD_RECEBIMENTOS: TIntegerField;
    fdqryRECEBIMENTO_TOTALVALOR_TOTAL: TBCDField;
    fdmtbHistoricoQTR_RECEBIMENTOS: TIntegerField;
    fdmtbHistoricoVALOR_TOTAL_RECEBIMENTOS: TCurrencyField;
    fdqryPRIMEIRA_FATURA: TFDQuery;
    fdqryULTIMA_FATURA: TFDQuery;
    fdqryMAIOR_FATURA: TFDQuery;
    fdqryTOTAL_FATURA: TFDQuery;
    fdqryULTIMO_MES: TFDQuery;
    fdqryVALOR_MEDIO_PEDIDO: TFDQuery;
    fdqryULTIMO_PEDIDO: TFDQuery;
    fdqryULTIMO_PEDIDOPEV_VALOR_TOTAL: TBCDField;
    fdqryULTIMO_PEDIDOPEV_DT_EMISSAO: TDateField;
    fdmtbHistoricoDT_PRIMEIRA_FATURA: TDateField;
    fdmtbHistoricoVALOR_PRIMEIRA_FATURA: TCurrencyField;
    fdmtbHistoricoDT_ULTIMA_FATURA: TDateField;
    fdmtbHistoricoVALOR_ULTIMA_FATURA: TCurrencyField;
    fdmtbHistoricoDT_MAIOR_FATURA: TDateField;
    fdmtbHistoricoVALOR_MAIOR_FATURA: TCurrencyField;
    fdmtbHistoricoVALOR_TOTAL_FATURA: TCurrencyField;
    fdmtbHistoricoTOTAL_ULTIMO_MES: TCurrencyField;
    fdmtbHistoricoQTD_ULTIMO_MES: TIntegerField;
    fdmtbHistoricoTOTAL_ULTIMO_PEDIDO: TCurrencyField;
    fdmtbHistoricoDT_ULTIMO_PEDIDO: TDateField;
    fdmtbHistoricoQTD_TOTAL_FATURA: TIntegerField;
    fdqryCHEQUE_PRORROGADO: TFDQuery;
    fdqryCHEQUE_DEVOLVIDO: TFDQuery;
    fdqryCHEQUE_BAIXADO: TFDQuery;
    fdqryCHEQUE_DEPOSITAR: TFDQuery;
    fdqryCHEQUE_TOTAL: TFDQuery;
    fdqryCHEQUE_BAIXADO_VENCER: TFDQuery;
    fdqryRECEBIMENTO_PRORROGADOS: TFDQuery;
    fdqryRECEBIMENTO_PRORROGADOSQTD_PRORROGADOS: TIntegerField;
    fdqryRECEBIMENTO_PRORROGADOSVALOR_PRORROGADO: TBCDField;
    fdmtbHistoricoQTD_REC_PRORROGADO: TIntegerField;
    fdmtbHistoricoVALOR_PROROGADO: TCurrencyField;
    fdqryPRIMEIRA_FATURAPEV_DT_FATURAMENTO: TDateField;
    fdqryULTIMA_FATURAPEV_DT_FATURAMENTO: TDateField;
    fdqryULTIMA_FATURAPEV_VALOR_TOTAL: TBCDField;
    fdqryPRIMEIRA_FATURAPEV_VALOR_TOTAL: TBCDField;
    fdqryMAIOR_FATURAPEV_DT_FATURAMENTO: TDateField;
    fdqryMAIOR_FATURAPEV_VALOR_TOTAL: TBCDField;
    fdqryTOTAL_FATURAQTDE: TIntegerField;
    fdqryTOTAL_FATURAVALOR: TBCDField;
    fdqryVALOR_MEDIO_PEDIDOQTDE: TIntegerField;
    fdqryVALOR_MEDIO_PEDIDOVALOR_MEDIO: TBCDField;
    fdqryULTIMO_MESQTDE: TIntegerField;
    fdqryULTIMO_MESVALOR: TBCDField;
    fdmtbHistoricoVALOR_MEDIO: TCurrencyField;
    fdmtbHistoricoCHR_PRORROGADO_QTDE: TIntegerField;
    fdmtbHistoricoCHR_PRORROGADO_VALOR: TCurrencyField;
    fdmtbHistoricoCHR_DEV_QTDE: TIntegerField;
    fdmtbHistoricoCHR_DEV_VALOR: TCurrencyField;
    fdmtbHistoricoCHR_BX_QTDE: TIntegerField;
    fdmtbHistoricoCHR_BX_VALOR: TCurrencyField;
    fdmtbHistoricoCHR_ABERTO_QTDE: TIntegerField;
    fdmtbHistoricoCHR_ABERTO_VALOR: TCurrencyField;
    fdmtbHistoricoCHR_TOTAL_QTDE: TIntegerField;
    fdmtbHistoricoCHR_TOTAL_VALOR: TCurrencyField;
    fdqryCHEQUE_PRORROGADOQTDE: TIntegerField;
    fdqryCHEQUE_PRORROGADOVALOR: TBCDField;
    fdqryCHEQUE_DEVOLVIDOQTD: TIntegerField;
    fdqryCHEQUE_DEVOLVIDOVALOR: TBCDField;
    fdqryCHEQUE_BAIXADOQTD: TIntegerField;
    fdqryCHEQUE_BAIXADOVALOR: TBCDField;
    fdqryCHEQUE_DEPOSITARQTD: TIntegerField;
    fdqryCHEQUE_DEPOSITARVALOR: TBCDField;
    fdqryCHEQUE_TOTALQTD: TIntegerField;
    fdqryCHEQUE_TOTALVALOR: TBCDField;
    fdqryCHEQUE_BAIXADO_VENCERQTD: TIntegerField;
    fdqryCHEQUE_BAIXADO_VENCERVALOR: TBCDField;
    fdqryTOTAL_PEDIDO: TFDQuery;
    fdmtbHistoricoQTD_PEDIDO: TIntegerField;
    fdmtbHistoricoVALOR_PEDIDO: TCurrencyField;
    fdmtbHistoricoLIMITE_CREDITO: TCurrencyField;
    fdmtbHistoricoLIMITE_DISPONIVEL: TCurrencyField;
    fdqryLIMITE_CLIENTE: TFDQuery;
    fdqryLIMITE_CLIENTECLI_LIMITE_CREDITO: TBCDField;
    fdqryLIMITE_CLIENTELIMITE_DISPONIVEL: TBCDField;
    fdqryLIMITE_CLIENTELIMITE_UTILIZADO: TBCDField;
    fdmtbHistoricoLIMITE_UTILIZADO: TCurrencyField;
    fdqryTOTAL_PEDIDOQTDE: TIntegerField;
    fdqryTOTAL_PEDIDOVALOR: TBCDField;
    fdqryLIMITE_REC: TFDQuery;
    fdqryLIMITE_CHEQUE: TFDQuery;
    fdmtbHistoricoLIMITE_REC: TCurrencyField;
    fdmtbHistoricoLIMITE_CHEQUE: TCurrencyField;
    fdqryLIMITE_CHEQUEQTD: TIntegerField;
    fdqryLIMITE_CHEQUEVALOR: TBCDField;
    fdqryLIMITE_RECQTD_ABERTO: TIntegerField;
    fdqryLIMITE_RECVALOR_ABERTO: TBCDField;
    fdmtbHistoricoLIMITE_REC_QTDE: TIntegerField;
    fdmtbHistoricoLIMITE_CHEQUE_QTDE: TIntegerField;
    fdqryMEDIA_ATRASO: TFDQuery;
    fdqryMEDIA_ATRASOMEDIA_DIAS: TLargeintField;
    fdmtbHistoricoMEDIA_DIAS: TIntegerField;
    fdqryLISTA_CLIENTE_LIMITE: TFDQuery;
    fdqryLISTA_CLIENTE_LIMITECLIL_CLIENTE: TIntegerField;
    fdqryLISTA_CLIENTE_LIMITECLIL_EMPRESA: TIntegerField;
    fdqryLISTA_CLIENTE_LIMITECLIL_LIMITE_CREDITO: TBCDField;
    fdqryLISTA_CLIENTE_LIMITELIMITE_DISPONIVEL: TBCDField;
    fdqryLISTA_CLIENTE_LIMITELIMITE_UTILIZADO: TBCDField;
    fdqryLISTA_CLIENTE_LIMITEEMP_FANTASIA: TStringField;
    dsLISTA_CLIENTE_LIMITE: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMHistoricoCliente: TDMHistoricoCliente;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
