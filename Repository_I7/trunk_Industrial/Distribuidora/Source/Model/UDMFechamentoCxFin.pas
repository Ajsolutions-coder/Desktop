unit UDMFechamentoCxFin;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Comp.Client,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, RDprint, frxClass, frxDBSet;

type
  TDMFechamentoCxFin = class(TDataModule)
    fdtrnsFechamentoCxFin: TFDTransaction;
    fdqryTB_FECHAMENTO_CX_FIN: TFDQuery;
    fdqryLISTA_FECHAMENTO_CX_FIN: TFDQuery;
    dsTB_FECHAMENTO_CX_FIN: TDataSource;
    dsLISTA_FECHAMENTO_CX_FIN: TDataSource;
    fdqryTB_FECHAMENTO_CX_FINFCX_EMPRESA: TIntegerField;
    fdqryTB_FECHAMENTO_CX_FINFCX_ID: TIntegerField;
    fdqryTB_FECHAMENTO_CX_FINFCX_CAIXA: TIntegerField;
    fdqryTB_FECHAMENTO_CX_FINFCX_USUARIO: TIntegerField;
    fdqryTB_FECHAMENTO_CX_FINFCX_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_FECHAMENTO_CX_FINFCX_DT_FECHAMENTO: TDateField;
    fdqryTB_FECHAMENTO_CX_FINFCX_STATUS: TStringField;
    fdqryTB_FECHAMENTO_CX_FINFCX_VALOR_TOTAL: TBCDField;
    fdqryTB_FECHAMENTO_CX_FINFCX_VALOR_CAIXA: TBCDField;
    fdqryTB_FECHAMENTO_CX_FINFCX_VALOR_DIFERENCA: TBCDField;
    fdqryLISTA_FECHAMENTO_CX_FINFCX_EMPRESA: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_FINFCX_ID: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_FINFCX_CAIXA: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_FINFCX_USUARIO: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_FINFCX_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_FECHAMENTO_CX_FINFCX_DT_FECHAMENTO: TDateField;
    fdqryLISTA_FECHAMENTO_CX_FINFCX_STATUS: TStringField;
    fdqryLISTA_FECHAMENTO_CX_FINFCX_VALOR_TOTAL: TBCDField;
    fdqryLISTA_FECHAMENTO_CX_FINFCX_VALOR_CAIXA: TBCDField;
    fdqryLISTA_FECHAMENTO_CX_FINFCX_VALOR_DIFERENCA: TBCDField;
    fdqryLISTA_FECHAMENTO_CX_FINCAX_DESCRICAO: TStringField;
    fdqryLISTA_FECHAMENTO_CX_FINUSU_NOME: TStringField;
    fdqryLISTA_FECHAMENTO_CX_ITEM: TFDQuery;
    dsLISTA_FECHAMENTO_CX_ITEM: TDataSource;
    fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_EMPRESA: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_FECHAMENTO: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_VALOR_DEBITO: TBCDField;
    fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_VALOR_CREDITO: TBCDField;
    fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_VALOR_MOEDA: TBCDField;
    fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_VALOR_CAIXA: TBCDField;
    fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_DIFERENCA: TBCDField;
    fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_ESPECIE_MOEDA: TStringField;
    fdqryTB_FECHAMENTO_CX_FINFC_VALOR_TOTAL: TCurrencyField;
    fdqryTB_FECHAMENTO_CX_FINFC_VALOR_CAIXA: TCurrencyField;
    fdqryTB_FECHAMENTO_CX_FINFC_VALOR_DIFERENCA: TCurrencyField;
    fdqryLISTA_MOVIMENTO_CAIXA: TFDQuery;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_EMPRESA: TIntegerField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_ID: TIntegerField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_CAIXA: TIntegerField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_DEBITO_CREDITO: TStringField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_DT_EMISSAO: TDateField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_VALOR: TBCDField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_COMPENSADO: TStringField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_DT_COMPENSADO: TDateField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_DT_AGENDADO: TDateField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_USUARIO: TIntegerField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_HISTORICO: TStringField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_OBSERVACAO: TBlobField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_STATUS: TStringField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_PLANO_CONTA: TIntegerField;
    fdqryLISTA_MOVIMENTO_CAIXAPLC_CODIGO: TStringField;
    fdqryLISTA_MOVIMENTO_CAIXAPLC_DESCRICAO: TStringField;
    fdqryLISTA_MOVIMENTO_CAIXACAX_DESCRICAO: TStringField;
    fdqryLISTA_MOVIMENTO_CAIXAUSU_NOME: TStringField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_ESPECIE_MOEDA: TStringField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_ORIGEM: TStringField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_ID_ORIGEM: TIntegerField;
    fdqryLISTA_MOVIMENTO_CAIXAMOV_FECHAMENTO: TIntegerField;
    dsLISTA_MOVIMENTO_CAIXA: TDataSource;
    fdqryLISTA_BORDERO_PAG: TFDQuery;
    fdqryLISTA_BORDERO_PAGBDP_EMPRESA: TIntegerField;
    fdqryLISTA_BORDERO_PAGBDP_STATUS: TStringField;
    fdqryLISTA_BORDERO_PAGBDP_ID: TIntegerField;
    fdqryLISTA_BORDERO_PAGBDP_FORNECEDOR: TIntegerField;
    fdqryLISTA_BORDERO_PAGBDP_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_BORDERO_PAGBDP_DT_EMISSAO: TDateField;
    fdqryLISTA_BORDERO_PAGBDP_QTDE_CHEQUE_EMITIDO: TIntegerField;
    fdqryLISTA_BORDERO_PAGBDP_VALOR_CHEQUE_EMITIDO: TBCDField;
    fdqryLISTA_BORDERO_PAGBDP_QUANTIDADE_PAGAMENTO: TIntegerField;
    fdqryLISTA_BORDERO_PAGBDP_VALOR_PAGAMENTO: TBCDField;
    fdqryLISTA_BORDERO_PAGBDP_QUANTIDADE_CREDITO: TIntegerField;
    fdqryLISTA_BORDERO_PAGBDP_VALOR_CREDITO: TBCDField;
    fdqryLISTA_BORDERO_PAGBDP_QUANTIDADE_JUROS: TIntegerField;
    fdqryLISTA_BORDERO_PAGBDP_VALOR_JUROS: TBCDField;
    fdqryLISTA_BORDERO_PAGBDP_VALOR_TOTAL_PAGAR: TBCDField;
    fdqryLISTA_BORDERO_PAGBDP_VALOR_PAGO_DINHEIRO: TBCDField;
    fdqryLISTA_BORDERO_PAGBDP_QTDE_CHEQUE_REC: TIntegerField;
    fdqryLISTA_BORDERO_PAGBDP_VALOR_PAGO_CHEQUE_REC: TBCDField;
    fdqryLISTA_BORDERO_PAGBDP_VALOR_PAGO_TOTAL: TBCDField;
    fdqryLISTA_BORDERO_PAGBDP_USUARIO: TIntegerField;
    fdqryLISTA_BORDERO_PAGFOR_RSOCIAL_NOME: TStringField;
    fdqryLISTA_BORDERO_PAGBDP_VALOR_PAGO_CARTAO: TBCDField;
    fdqryLISTA_BORDERO_PAGBDP_VALOR_MOV_BANCARIA: TBCDField;
    dsLISTA_BORDERO_PAG: TDataSource;
    fdqryLISTA_BORDERO_REC: TFDQuery;
    fdqryLISTA_BORDERO_RECBDR_EMPRESA: TIntegerField;
    fdqryLISTA_BORDERO_RECBDR_STATUS: TStringField;
    fdqryLISTA_BORDERO_RECBDR_ID: TIntegerField;
    fdqryLISTA_BORDERO_RECBDR_CLIENTE: TIntegerField;
    fdqryLISTA_BORDERO_RECCLI_RSOCIAL_NOME: TStringField;
    fdqryLISTA_BORDERO_RECBDR_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_BORDERO_RECBDR_DT_EMISSAO: TDateField;
    fdqryLISTA_BORDERO_RECBDR_QUANTIDADE_CHEQUE: TIntegerField;
    fdqryLISTA_BORDERO_RECBDR_VALOR_CHEQUE: TBCDField;
    fdqryLISTA_BORDERO_RECBDR_QUANTIDADE_RECEBIMENTO: TIntegerField;
    fdqryLISTA_BORDERO_RECBDR_VALOR_RECEBIMENTO: TBCDField;
    fdqryLISTA_BORDERO_RECBDR_QUANTIDADE_CREDITO: TIntegerField;
    fdqryLISTA_BORDERO_RECBDR_VALOR_CREDITO: TBCDField;
    fdqryLISTA_BORDERO_RECBDR_QUANTIDADE_JUROS: TIntegerField;
    fdqryLISTA_BORDERO_RECBDR_VALOR_JUROS: TBCDField;
    fdqryLISTA_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO: TBCDField;
    fdqryLISTA_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO: TBCDField;
    fdqryLISTA_BORDERO_RECBDR_USUARIO: TIntegerField;
    fdqryLISTA_BORDERO_RECBDR_VALOR_RECEBIDO_TOTAL: TBCDField;
    fdqryLISTA_BORDERO_RECBDR_VALOR_TOTAL_RECEBER: TBCDField;
    fdqryLISTA_BORDERO_RECBDR_VALOR_MOV_BANCARIA: TBCDField;
    dsLISTA_BORDERO_REC: TDataSource;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUE: TFDQuery;
    dsLISTA_FECHAMENTO_CX_FIN_CHEQUE: TDataSource;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUEFCXC_EMPRESA: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUEFCXC_FECHAMENTO: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUEFCXC_CHEQUE_RECEBIDO: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_ID: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_CLIENTE: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_STATUS: TStringField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_SITUACAO: TStringField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_NUMERO_CHEQUE: TStringField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_BANCO: TStringField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_NUMERO_AGENCIA: TStringField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_NUMERO_CONTA: TStringField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_TITULAR: TStringField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_VALOR_CHEQUE: TBCDField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_DT_EMISSAO: TDateField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_DT_VENCIMENTO: TDateField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_VENCIMENTO_ORIGINAL: TDateField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_USUARIO: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_TIPO_CHEQUE: TStringField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_ORIGEM: TStringField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_ID_ORIGEM: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_BORDERO_DEPOSITO: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_BORDERO_PAGAMENTO: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_SELECIONADO: TStringField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_OBSERVACAO: TBlobField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_CMC7: TStringField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_CAIXA: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECHR_FECHAMENTO: TIntegerField;
    fdqryLISTA_FECHAMENTO_CX_FIN_CHEQUECLI_RSOCIAL_NOME: TStringField;
    fdqryTB_FECHAMENTO_CX_FINFCX_CAIXA_DESTINO: TIntegerField;
    fdqryTB_FECHAMENTO_CX_FINFC_VALOR_DEBITO: TCurrencyField;
    fdqryTB_FECHAMENTO_CX_FINFC_VALOR_CREDITO: TCurrencyField;
    rdprtFechCxFin: TRDprint;
    fdqryREL_FECHA_CX: TFDQuery;
    fdqryREL_FECHA_CXFCX_EMPRESA: TIntegerField;
    fdqryREL_FECHA_CXFCX_ID: TIntegerField;
    fdqryREL_FECHA_CXFCX_CAIXA: TIntegerField;
    fdqryREL_FECHA_CXFCX_CAIXA_DESTINO: TIntegerField;
    fdqryREL_FECHA_CXFCX_USUARIO: TIntegerField;
    fdqryREL_FECHA_CXFCX_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryREL_FECHA_CXFCX_DT_FECHAMENTO: TDateField;
    fdqryREL_FECHA_CXFCX_STATUS: TStringField;
    fdqryREL_FECHA_CXFCX_VALOR_TOTAL: TBCDField;
    fdqryREL_FECHA_CXFCX_VALOR_CAIXA: TBCDField;
    fdqryREL_FECHA_CXFCX_VALOR_DIFERENCA: TBCDField;
    fdqryREL_FECHA_CXCAX_DESCRICAO_ORIGEM: TStringField;
    fdqryREL_FECHA_CXCAX_DESCRICAO_DESTINO: TStringField;
    fdqryREL_FECHA_CXUSU_NOME: TStringField;
    frxdbREL_FECHA_CX: TfrxDBDataset;
    fdqryREL_FECHA_CX_ITEM: TFDQuery;
    IntegerField5: TIntegerField;
    IntegerField6: TIntegerField;
    BCDField4: TBCDField;
    BCDField5: TBCDField;
    BCDField6: TBCDField;
    BCDField7: TBCDField;
    BCDField8: TBCDField;
    StringField4: TStringField;
    StringField5: TStringField;
    frxdbREL_FECHA_CX_ITEM: TfrxDBDataset;
    frxREL_FECHA_CAIXA: TfrxReport;
    fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_ESPECIE_DESCRICAO: TStringField;
    fdqryLISTA_APTO_CX: TFDQuery;
    fdqryLISTA_APTO_CXSTATUS: TStringField;
    fdqryLISTA_APTO_CXAP_SITUACAO: TStringField;
    fdqryLISTA_APTO_CXAP_STATUS: TStringField;
    fdqryLISTA_APTO_CXAP_ID: TIntegerField;
    fdqryLISTA_APTO_CXAP_DESCRICAO: TStringField;
    fdqryLISTA_APTO_CXTAP_ABREV: TStringField;
    fdqryLISTA_APTO_CXTAP_DESCRICAO: TStringField;
    fdqryLISTA_APTO_CXHOS_EMPRESA: TIntegerField;
    fdqryLISTA_APTO_CXHOS_ID: TIntegerField;
    fdqryLISTA_APTO_CXHOS_STATUS: TStringField;
    fdqryLISTA_APTO_CXHOS_DT_INICIO: TDateField;
    fdqryLISTA_APTO_CXHOS_HR_INICIO: TTimeField;
    fdqryLISTA_APTO_CXHOS_DT_TERMINO: TDateField;
    fdqryLISTA_APTO_CXHOS_HR_TERMINO: TTimeField;
    fdqryLISTA_APTO_CXHOS_DT_CHEGADA: TDateField;
    fdqryLISTA_APTO_CXHOS_HR_CHEGADA: TTimeField;
    fdqryLISTA_APTO_CXHOS_DT_SAIDA: TDateField;
    fdqryLISTA_APTO_CXHOS_HR_SAIDA: TTimeField;
    fdqryLISTA_APTO_CXHOS_CLIENTE: TIntegerField;
    fdqryLISTA_APTO_CXHOS_APARTAMENTO: TIntegerField;
    fdqryLISTA_APTO_CXHOS_TIPO_APARTAMENTO: TIntegerField;
    fdqryLISTA_APTO_CXHOS_CONVENIO: TIntegerField;
    fdqryLISTA_APTO_CXHOS_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_APTO_CXHOS_USUARIO: TIntegerField;
    fdqryLISTA_APTO_CXHOS_PESSOA_RESERVOU: TStringField;
    fdqryLISTA_APTO_CXHOS_TELEFONE_RESERVOU: TStringField;
    fdqryLISTA_APTO_CXHOS_VALOR_DIARIA: TBCDField;
    fdqryLISTA_APTO_CXHOS_DESCONTO: TBCDField;
    fdqryLISTA_APTO_CXHOS_OBSERVACAO: TBlobField;
    fdqryLISTA_APTO_CXHOS_QTDE_HOSPEDE: TIntegerField;
    fdqryLISTA_APTO_CXHOS_CASAL: TStringField;
    fdqryLISTA_APTO_CXHOS_TOTAL_DIARIA: TBCDField;
    fdqryLISTA_APTO_CXHOS_TOTAL_PRODUTOS: TBCDField;
    fdqryLISTA_APTO_CXHOS_VALOR_TOTAL: TBCDField;
    fdqryLISTA_APTO_CXHOS_VALOR_RECEBER: TBCDField;
    fdqryLISTA_APTO_CXHOS_VALOR_RECEBIDO: TBCDField;
    fdqryLISTA_APTO_CXHOS_VALOR_DINHEIRO: TBCDField;
    fdqryLISTA_APTO_CXHOS_VALOR_ACRESCIMO: TBCDField;
    fdqryLISTA_APTO_CXHOS_VALOR_DESCONTO: TBCDField;
    fdqryLISTA_APTO_CXHOS_TIPO_ACRESCIMO: TStringField;
    fdqryLISTA_APTO_CXHOS_TIPO_DESCONTO: TStringField;
    fdqryLISTA_APTO_CXHOS_ACRESCIMO: TBCDField;
    fdqryLISTA_APTO_CXHOS_VALOR_DIFERENCA: TBCDField;
    fdqryLISTA_APTO_CXHOS_CAIXA: TIntegerField;
    fdqryLISTA_APTO_CXHOS_PLACA: TStringField;
    fdqryLISTA_APTO_CXHOS_DIAS: TIntegerField;
    fdqryLISTA_APTO_CXHOS_SUB_TOTAL: TBCDField;
    fdqryLISTA_APTO_CXCLI_RSOCIAL_NOME: TStringField;
    fdqryLISTA_APTO_CXCAX_DESCRICAO: TStringField;
    fdqryLISTA_APTO_CXUSU_NOME: TStringField;
    frxdbREL_LISTA_APTO_CX: TfrxDBDataset;
    fdqryREL_LISTA_APTO_CX: TFDQuery;
    fdqryREL_LISTA_APTO_CXFCXH_EMPRESA: TIntegerField;
    fdqryREL_LISTA_APTO_CXFCXH_ID: TIntegerField;
    fdqryREL_LISTA_APTO_CXFCXH_STATUS: TStringField;
    fdqryREL_LISTA_APTO_CXFCXH_DT_INICIO: TDateField;
    fdqryREL_LISTA_APTO_CXFCXH_DT_TERMINO: TDateField;
    fdqryREL_LISTA_APTO_CXFCXH_CLIENTE: TIntegerField;
    fdqryREL_LISTA_APTO_CXFCXH_APARTAMENTO: TIntegerField;
    fdqryREL_LISTA_APTO_CXFCXH_TIPO_APARTAMENTO: TIntegerField;
    fdqryREL_LISTA_APTO_CXFCXH_USUARIO: TIntegerField;
    fdqryREL_LISTA_APTO_CXFCXH_VALOR_DIARIA: TBCDField;
    fdqryREL_LISTA_APTO_CXFCXH_QTDE_HOSPEDE: TIntegerField;
    fdqryREL_LISTA_APTO_CXFCXH_CASAL: TStringField;
    fdqryREL_LISTA_APTO_CXFCXH_TOTAL_DIARIA: TBCDField;
    fdqryREL_LISTA_APTO_CXFCXH_TOTAL_PRODUTOS: TBCDField;
    fdqryREL_LISTA_APTO_CXFCXH_SUB_TOTAL: TBCDField;
    fdqryREL_LISTA_APTO_CXFCXH_VALOR_TOTAL: TBCDField;
    fdqryREL_LISTA_APTO_CXFCXH_CAIXA: TIntegerField;
    fdqryREL_LISTA_APTO_CXFCXH_DIAS: TIntegerField;
    fdqryREL_LISTA_APTO_CXFCXH_FECHAMENTO_CAIXA: TIntegerField;
    fdqryREL_LISTA_APTO_CXCLI_RSOCIAL_NOME: TStringField;
    dsREL_LISTA_APTO_CX: TDataSource;
    fdqryLISTA_MOVIMENTO_HOSP: TFDQuery;
    dsLISTA_MOVIMENTO_HOSP: TDataSource;
    fdqryLISTA_MOVIMENTO_HOSPHOS_EMPRESA: TIntegerField;
    fdqryLISTA_MOVIMENTO_HOSPHOS_ID: TIntegerField;
    fdqryLISTA_MOVIMENTO_HOSPHOS_STATUS: TStringField;
    fdqryLISTA_MOVIMENTO_HOSPHOS_DT_INICIO: TDateField;
    fdqryLISTA_MOVIMENTO_HOSPHOS_DT_TERMINO: TDateField;
    fdqryLISTA_MOVIMENTO_HOSPHOS_CLIENTE: TIntegerField;
    fdqryLISTA_MOVIMENTO_HOSPHOS_APARTAMENTO: TIntegerField;
    fdqryLISTA_MOVIMENTO_HOSPHOS_TIPO_APARTAMENTO: TIntegerField;
    fdqryLISTA_MOVIMENTO_HOSPHOS_USUARIO: TIntegerField;
    fdqryLISTA_MOVIMENTO_HOSPHOS_VALOR_DIARIA: TBCDField;
    fdqryLISTA_MOVIMENTO_HOSPHOS_QTDE_HOSPEDE: TIntegerField;
    fdqryLISTA_MOVIMENTO_HOSPHOS_CASAL: TStringField;
    fdqryLISTA_MOVIMENTO_HOSPHOS_TOTAL_DIARIA: TBCDField;
    fdqryLISTA_MOVIMENTO_HOSPHOS_TOTAL_PRODUTOS: TBCDField;
    fdqryLISTA_MOVIMENTO_HOSPHOS_SUB_TOTAL: TBCDField;
    fdqryLISTA_MOVIMENTO_HOSPHOS_VALOR_TOTAL: TBCDField;
    fdqryLISTA_MOVIMENTO_HOSPHOS_CAIXA: TIntegerField;
    fdqryLISTA_MOVIMENTO_HOSPHOS_DIAS: TIntegerField;
    fdqryLISTA_MOVIMENTO_HOSPHOS_FECHAMENTO: TIntegerField;
    fdqryLISTA_MOVIMENTO_HOSPCLI_RSOCIAL_NOME: TStringField;
    fdqryLISTA_REC_HOSP: TFDQuery;
    dsLISTA_REC_HOSP: TDataSource;
    fdqryLISTA_REC_HOSPREC_EMPRESA: TIntegerField;
    fdqryLISTA_REC_HOSPREC_ORIGEM: TStringField;
    fdqryLISTA_REC_HOSPREC_ID_ORIGEM: TIntegerField;
    fdqryLISTA_REC_HOSPREC_VALOR: TBCDField;
    fdqryLISTA_REC_HOSPREC_ESPECIE_MOEDA: TStringField;
    fdqryTB_CX_PDV_CONFIG: TFDQuery;
    dsTB_CX_PDV_CONFIG: TDataSource;
    fdqryTB_CX_PDV_CONFIGFCG_EMPRESA: TIntegerField;
    fdqryTB_CX_PDV_CONFIGFCG_TIPO_IMPRESSAO: TStringField;
    fdqryTB_CX_PDV_CONFIGFCG_ARQUIVO_IMPRESSAO: TStringField;
    fdqryTB_CX_PDV_CONFIGFCG_MOSTRAR_PREVIEW: TStringField;
    fdqryTB_CX_PDV_CONFIGFCG_MOSTRAR_IMP: TStringField;
    fdqryTB_CX_PDV_CONFIGFCG_TIPO_CX: TStringField;
    fdqryTB_CX_PDV_CONFIGFCG_MOVIMENTAR_CAIXA: TStringField;
    fdqryTB_CX_PDV_CONFIGFCG_CX_PADRAO_SANGRIA: TIntegerField;
    fdqryTB_CX_PDV_CONFIGFCG_CX_PADRAO_SUPRIMENTO: TIntegerField;
    fdqryTB_CX_PDV_CONFIGFCG_INFORMAR_CX_SANGRIA: TStringField;
    fdqryTB_CX_PDV_CONFIGFCG_INFORMAR_CX_SUPRIMENTO: TStringField;
    fdqryTB_FECHAMENTO_CX_FINFCX_PRINCIPAL: TStringField;
    fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_PLANO_CONTAS: TIntegerField;
    fdqryLISTA_MOV_PROD_HOSP: TFDQuery;
    dsLISTA_MOV_PROD_HOSP: TDataSource;
    fdqryLISTA_MOV_PROD_HOSPHPRD_PRODUTO: TIntegerField;
    fdqryLISTA_MOV_PROD_HOSPPRD_DESCRICAO: TStringField;
    fdqryLISTA_MOV_PROD_HOSPHPRD_QUANTIDADE: TFMTBCDField;
    fdqryLISTA_ORCAMENTO: TFDQuery;
    fdqryLISTA_ORCAMENTOORC_EMPRESA: TIntegerField;
    fdqryLISTA_ORCAMENTOORC_ID: TIntegerField;
    fdqryLISTA_ORCAMENTOORC_NR_ITENS: TBCDField;
    fdqryLISTA_ORCAMENTOORC_DESCONTO_VALOR: TBCDField;
    fdqryLISTA_ORCAMENTOORC_INDICADOR_DESCONTO: TStringField;
    fdqryLISTA_ORCAMENTOORC_ACRESCIMO_VALOR: TBCDField;
    fdqryLISTA_ORCAMENTOORC_INDICADOR_ACRESCIMO: TStringField;
    fdqryLISTA_ORCAMENTOORC_VALOR_PARCELADO: TBCDField;
    fdqryLISTA_ORCAMENTOORC_NR_PARCELAS: TIntegerField;
    fdqryLISTA_ORCAMENTOORC_VALOR_PARCELA: TBCDField;
    fdqryLISTA_ORCAMENTOORC_OBSERVACAO: TStringField;
    fdqryLISTA_ORCAMENTOORC_SUB_TOTAL: TBCDField;
    fdqryLISTA_ORCAMENTOORC_VENDEDOR: TIntegerField;
    fdqryLISTA_ORCAMENTOORC_DT_EMISSAO: TDateField;
    fdqryLISTA_ORCAMENTOORC_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_ORCAMENTOORC_VALOR_TOTAL: TBCDField;
    fdqryLISTA_ORCAMENTOORC_VALOR_TROCO: TBCDField;
    fdqryLISTA_ORCAMENTOORC_VALOR_PAGO: TBCDField;
    fdqryLISTA_ORCAMENTOORC_USUARIO: TIntegerField;
    fdqryLISTA_ORCAMENTOORC_CLIENTE: TIntegerField;
    fdqryLISTA_ORCAMENTOCLI_RSOCIAL_NOME: TStringField;
    fdqryLISTA_ORCAMENTOORC_STATUS: TStringField;
    fdqryLISTA_ORCAMENTOORC_ECF: TIntegerField;
    fdqryLISTA_ORCAMENTOECF_DESCRICAO: TStringField;
    fdqryLISTA_ORCAMENTOUSU_NOME: TStringField;
    dsLISTA_ORCAMENTO: TDataSource;
    fdqryREL_FECHA_CX_FRI: TFDQuery;
    frxdbREL_FECHA_CX_FRI: TfrxDBDataset;
    fdqryREL_FECHA_CX_FRIHPRD_PRODUTO: TIntegerField;
    fdqryREL_FECHA_CX_FRIPRD_DESCRICAO: TStringField;
    fdqryREL_FECHA_CX_FRIHPRD_QUANTIDADE: TFMTBCDField;
    fdqryREL_FECHA_CX_FRIHPRD_VALOR_TOTAL: TBCDField;
    fdqryREL_FECHA_CX_PRE: TFDQuery;
    frxdbREL_FECHA_CX_PRE: TfrxDBDataset;
    fdqryREL_FECHA_CX_PREORCI_PRODUTO: TIntegerField;
    fdqryREL_FECHA_CX_PREPRD_DESCRICAO: TStringField;
    fdqryREL_FECHA_CX_PREORCI_QUANTIDADE: TFMTBCDField;
    fdqryREL_FECHA_CX_PREORCI_VALOR_TOTAL: TBCDField;
    fdqryLISTA_ORCAMENTOORC_FEC_HOTEL: TIntegerField;
    fdqryTB_FX_CX_CONFIG: TFDQuery;
    fdqryTB_FX_CX_CONFIGFCG_EMPRESA: TIntegerField;
    fdqryTB_FX_CX_CONFIGFCG_TIPO_IMPRESSAO: TStringField;
    fdqryTB_FX_CX_CONFIGFCG_ARQUIVO_IMPRESSAO: TStringField;
    fdqryTB_FX_CX_CONFIGFCG_MOSTRAR_PREVIEW: TStringField;
    fdqryTB_FX_CX_CONFIGFCG_MOSTRAR_IMP: TStringField;
    fdqryTB_FX_CX_CONFIGFCG_TIPO_CX: TStringField;
    fdqryTB_FX_CX_CONFIGFCG_MOVIMENTAR_CAIXA: TStringField;
    fdqryTB_FX_CX_CONFIGFCG_CX_PADRAO_SANGRIA: TIntegerField;
    fdqryTB_FX_CX_CONFIGFCG_CX_PADRAO_SUPRIMENTO: TIntegerField;
    fdqryTB_FX_CX_CONFIGFCG_INFORMAR_CX_SANGRIA: TStringField;
    fdqryTB_FX_CX_CONFIGFCG_INFORMAR_CX_SUPRIMENTO: TStringField;
    fdqryTB_FX_CX_CONFIGFCG_CONTROLAR_SALDO_INICIAL: TStringField;
    dsTB_FX_CX_CONFIG: TDataSource;
    procedure fdqryTB_FECHAMENTO_CX_FINCalcFields(DataSet: TDataSet);
    procedure rdprtFechCxFinNewPage(Sender: TObject; Pagina: Integer);
  private
    { Private declarations }
  public
    { Public declarations }
    linha: Integer;
  end;

var
  DMFechamentoCxFin: TDMFechamentoCxFin;


implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase, UClassGlobal, UClassCaixa;

{$R *.dfm}

procedure TDMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINCalcFields(
  DataSet: TDataSet);
var
  registro: TBookmark;
begin
  fdqryTB_FECHAMENTO_CX_FINFC_VALOR_TOTAL.AsCurrency     := 0;
  fdqryTB_FECHAMENTO_CX_FINFC_VALOR_CAIXA.AsCurrency     := 0;
  fdqryTB_FECHAMENTO_CX_FINFC_VALOR_DIFERENCA.AsCurrency := 0;
  fdqryTB_FECHAMENTO_CX_FINFC_VALOR_DEBITO.AsCurrency    := 0;
  fdqryTB_FECHAMENTO_CX_FINFC_VALOR_CREDITO.AsCurrency   := 0;

  registro := fdqryLISTA_FECHAMENTO_CX_ITEM.GetBookmark;

  fdqryLISTA_FECHAMENTO_CX_ITEM.DisableControls;
  try
    fdqryLISTA_FECHAMENTO_CX_ITEM.First;
    while not(fdqryLISTA_FECHAMENTO_CX_ITEM.Eof) do
    begin

      fdqryTB_FECHAMENTO_CX_FINFC_VALOR_TOTAL.AsCurrency := fdqryTB_FECHAMENTO_CX_FINFC_VALOR_TOTAL.AsCurrency
                                                   + fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_VALOR_MOEDA.AsCurrency;

      fdqryTB_FECHAMENTO_CX_FINFC_VALOR_CAIXA.AsCurrency := fdqryTB_FECHAMENTO_CX_FINFC_VALOR_CAIXA.AsCurrency
                                                   + fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_VALOR_CAIXA.AsCurrency;

      fdqryTB_FECHAMENTO_CX_FINFC_VALOR_DIFERENCA.AsCurrency := fdqryTB_FECHAMENTO_CX_FINFC_VALOR_DIFERENCA.AsCurrency
                                                   + fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_DIFERENCA.AsCurrency;

      fdqryTB_FECHAMENTO_CX_FINFC_VALOR_DEBITO.AsCurrency := fdqryTB_FECHAMENTO_CX_FINFC_VALOR_DEBITO.AsCurrency
                                                   + fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_VALOR_DEBITO.AsCurrency;

      fdqryTB_FECHAMENTO_CX_FINFC_VALOR_CREDITO.AsCurrency := fdqryTB_FECHAMENTO_CX_FINFC_VALOR_CREDITO.AsCurrency
                                                   + fdqryLISTA_FECHAMENTO_CX_ITEMFCXI_VALOR_CREDITO.AsCurrency;

      fdqryLISTA_FECHAMENTO_CX_ITEM.Next;
    end;
  finally
    if (Registro <> nil) and (fdqryLISTA_FECHAMENTO_CX_ITEM.RecordCount > 0) then
    begin
      fdqryLISTA_FECHAMENTO_CX_ITEM.GotoBookmark(Registro);
      fdqryLISTA_FECHAMENTO_CX_ITEM.FreeBookmark(Registro);
    end;
    fdqryLISTA_FECHAMENTO_CX_ITEM.EnableControls;
  end;

end;

procedure TDMFechamentoCxFin.rdprtFechCxFinNewPage(Sender: TObject;
  Pagina: Integer);
begin
//================================================================================================
//                                   MINAS RIO AUTO SERVICO
// FECHAMENTO DE CONTA CAIXA                                EMISSAO: 99/99/9999 99:99     PAG: 001
// CONTA CAIXA: 1 - DESCRICAO             DT. FECHAMENTO: 23/04/2016  USUARIO: 1 - NOME DO USUARIO
//================================================================================================
// MOVIMENTACOES DO CAIXA
//------------------------------------------------------------------------------------------------
//DT. MOV.   COD. MOV. DESCRICAO DO HISTORICO                          TIPO  MOEDA        VALOR
//------------------------------------------------------------------------------------------------
//14/01/2016   000001  DEBITO REFERENTE A CHEQUE                        DB   CHEQUE     000.000,00
//14/01/2016   000001  CREDITO REF CHEQUE:  000003 BD.REC: 723          CR   CHEQUE     000.000,00
//14/01/2016   000001  DEBITO REF DEPOSITO CHQ.REC 017119 BD.DEP: 20    DB   CHEQUE     000.000,00
//14/01/2016   000001  CREDITO REF TRANS.BANC. BD.REC: 712              CR   TRANS.BANC 000.000,00
//14/01/2016   000001  DEBITO REF DINHEIRO BD.PAG: 40                   CR   DINHEIRO   000.000,00
//                                                                   -----------------------------
//																   (+) CREDITOS =   0.000.000,00
//																   (-)  DEBITOS =   0.000.000,00
//																   (=)    SALDO =   0.000.000,00
//================================================================================================
// RESUMO VALORES EM CAIXA
//------------------------------------------------------------------------------------------------
//MOEDA          VLR CREDITO        VLR DEBITO         VLR SALDO     VLR EM CAIXA        DIFERENCA
//DINHEIRO      0.000.000,00      0.000.000,00      0.000.000,00      0.000.000,00    0.000.000,00
//CHEQUE        0.000.000,00      0.000.000,00      0.000.000,00      0.000.000,00    0.000.000,00
//TRANS.BANC    0.000.000,00      0.000.000,00      0.000.000,00      0.000.000,00    0.000.000,00
//CARTAO        0.000.000,00      0.000.000,00      0.000.000,00      0.000.000,00    0.000.000,00
//------------------------------------------------------------------------------------------------
//TOTALIZADO =  0.000.000,00      0.000.000,00      0.000.000,00      0.000.000,00    0.000.000,00
//================================================================================================
// CHEQUES EM CAIXA
//------------------------------------------------------------------------------------------------
//ST  CODIGO NUMERO  CLIENTE RAZAO SOCIAL / NOME      DT. EMISSAO  DT. VENCTO  PRAZO         VALOR
//------------------------------------------------------------------------------------------------
//AB  000001 0000001  000001 NOME DO CLIENTE BLA BLA   14/01/2016  14/01/2016   100   0.000.000,00
//AB  000001 0000001  000001 NOME DO CLIENTE BLA BLA   14/01/2016  14/01/2016   100   0.000.000,00
//AB  000001 0000001  000001 NOME DO CLIENTE BLA BLA   14/01/2016  14/01/2016   100   0.000.000,00
//AB  000001 0000001  000001 NOME DO CLIENTE BLA BLA   14/01/2016  14/01/2016   100   0.000.000,00
//                                                         ---------------------------------------
//                                                         NR. CHEQUES: 0.000 TOTAL: 0.000.000,00
//================================================================================================

  rdprtFechCxFin.Impf(1, Round(48 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, [comp12, negrito]);
  rdprtFechCxFin.Impf(3, 02, 'FECHAMENTO DE CONTA CAIXA', [negrito]);
  rdprtFechCxFin.Imp(3, 42, 'DT.FECHAMENTO: ' + FormatDateTime('DD/MM/YYYY', DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_DT_FECHAMENTO.AsDateTime));
  rdprtFechCxFin.Imp(3, 72, 'EMISSAO: ' + FormatDateTime('DD/MM/YYYY HH:MM', getNow));
  rdprtFechCxFin.Imp(4, 2, copy('CONTA CAIXA: ' + DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_CAIXA.AsString + ' - ' + UClassCaixa.RetornaDadosCaixa(DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_CAIXA.AsInteger).PCaxNome, 01, 39));
  rdprtFechCxFin.Imp(4, 42, 'USUARIO: ' + Copy(IntToStr(TGlobal.GetInstance.UsuId) + ' - ' + TGlobal.GetInstance.UsuNome, 01, 37) );
  rdprtFechCxFin.Imp(4, 89, 'PAG: ' + FormatFloat('000', Pagina)); // aqui é método de contagem de páginas
  rdprtFechCxFin.LinhaH(5, 1, 96, 0, True); //Imprime linha separando

  Linha := 6;



end;

end.
