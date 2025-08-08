unit UDMBorderoRecebimento;

interface

uses
  System.Classes,
  Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  frxClass, frxDBSet, UClassMovimentoConta;

type
  TDMBorderoRecebimento = class(TDataModule)
    fdtrnsBorderoRecebimento: TFDTransaction;
    fdqryLISTA_BORDERO_REC: TFDQuery;
    fdqryLISTA_BORDERO_RECBDR_EMPRESA: TIntegerField;
    fdqryLISTA_BORDERO_RECBDR_ID: TIntegerField;
    fdqryLISTA_BORDERO_RECBDR_CLIENTE: TIntegerField;
    fdqryLISTA_BORDERO_RECBDR_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_BORDERO_RECBDR_DT_EMISSAO: TDateField;
    fdqryLISTA_BORDERO_RECBDR_QUANTIDADE_CHEQUE: TIntegerField;
    fdqryLISTA_BORDERO_RECBDR_VALOR_CHEQUE: TBCDField;
    fdqryLISTA_BORDERO_RECBDR_QUANTIDADE_RECEBIMENTO: TIntegerField;
    fdqryLISTA_BORDERO_RECBDR_VALOR_RECEBIMENTO: TBCDField;
    fdqryLISTA_BORDERO_RECBDR_QUANTIDADE_CREDITO: TIntegerField;
    fdqryLISTA_BORDERO_RECBDR_VALOR_CREDITO: TBCDField;
    fdqryLISTA_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO: TBCDField;
    fdqryLISTA_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO: TBCDField;
    fdqryLISTA_BORDERO_RECBDR_USUARIO: TIntegerField;
    fdqryLISTA_BORDERO_RECBDR_STATUS: TStringField;
    fdqryLISTA_BORDERO_RECCLI_RSOCIAL_NOME: TStringField;
    dsLISTA_BORDERO_REC: TDataSource;
    dsTB_BORDERO_REC: TDataSource;
    fdqryLISTA_BORDERO_RECBDR_QUANTIDADE_JUROS: TIntegerField;
    fdqryLISTA_BORDERO_RECBDR_VALOR_JUROS: TBCDField;
    fdqryLISTA_BORDERO_RECBDR_VALOR_RECEBIDO_TOTAL: TBCDField;
    fdqryLISTA_BORDERO_REC_ITEM: TFDQuery;
    dsLISTA_BORDERO_REC_ITEM: TDataSource;
    fdqryLISTA_BORDERO_REC_ITEMBRI_EMPRESA: TIntegerField;
    fdqryLISTA_BORDERO_REC_ITEMBRI_BORDERO_RECEBIMENTO: TIntegerField;
    fdqryLISTA_BORDERO_REC_ITEMBRI_SEQUENCIAL: TIntegerField;
    fdqryLISTA_BORDERO_REC_ITEMBRI_RECEBIMENTO: TIntegerField;
    fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_ABERTO: TBCDField;
    fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_RECEBIDO: TBCDField;
    fdqryLISTA_BORDERO_REC_ITEMREC_DOCUMENTO: TStringField;
    fdqryLISTA_BORDERO_REC_ITEMREC_TIPO: TStringField;
    fdqryLISTA_BORDERO_REC_ITEMREC_STATUS: TStringField;
    fdqryLISTA_BORDERO_REC_ITEMREC_DT_EMISSAO: TDateField;
    fdqryLISTA_BORDERO_REC_ITEMVALOR_DOCUMENTO: TBCDField;
    fdqryLISTA_BORDERO_REC_ITEMREC_DT_VENCIMENTO: TDateField;
    fdqrySEL_RECEBIMENTOS: TFDQuery;
    fdqrySEL_RECEBIMENTOSREC_SELECIONADO: TStringField;
    fdqrySEL_RECEBIMENTOSREC_TIPO: TStringField;
    fdqrySEL_RECEBIMENTOSREC_STATUS: TStringField;
    fdqrySEL_RECEBIMENTOSREC_ID: TIntegerField;
    fdqrySEL_RECEBIMENTOSREC_DOCUMENTO: TStringField;
    fdqrySEL_RECEBIMENTOSREC_DT_EMISSAO: TDateField;
    fdqrySEL_RECEBIMENTOSREC_DT_VENCIMENTO: TDateField;
    fdqrySEL_RECEBIMENTOSVALOR_DOCUMENTO: TBCDField;
    fdqrySEL_RECEBIMENTOSVALOR_ABERTO: TBCDField;
    dsSEL_RECEBIMENTOS: TDataSource;
    fdqryLISTA_BORDERO_RECBDR_VALOR_TOTAL_RECEBER: TBCDField;
    fdqryTB_BORDERO_REC: TFDQuery;
    fdqryTB_BORDERO_RECBDR_EMPRESA: TIntegerField;
    fdqryTB_BORDERO_RECBDR_ID: TIntegerField;
    fdqryTB_BORDERO_RECBDR_CLIENTE: TIntegerField;
    fdqryTB_BORDERO_RECBDR_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_BORDERO_RECBDR_DT_EMISSAO: TDateField;
    fdqryTB_BORDERO_RECBDR_QUANTIDADE_CHEQUE: TIntegerField;
    fdqryTB_BORDERO_RECBDR_VALOR_CHEQUE: TBCDField;
    fdqryTB_BORDERO_RECBDR_QUANTIDADE_RECEBIMENTO: TIntegerField;
    fdqryTB_BORDERO_RECBDR_VALOR_RECEBIMENTO: TBCDField;
    fdqryTB_BORDERO_RECBDR_QUANTIDADE_CREDITO: TIntegerField;
    fdqryTB_BORDERO_RECBDR_VALOR_CREDITO: TBCDField;
    fdqryTB_BORDERO_RECBDR_QUANTIDADE_JUROS: TIntegerField;
    fdqryTB_BORDERO_RECBDR_VALOR_JUROS: TBCDField;
    fdqryTB_BORDERO_RECBDR_USUARIO: TIntegerField;
    fdqryTB_BORDERO_RECBDR_STATUS: TStringField;
    fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO: TBCDField;
    fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO: TBCDField;
    fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_TOTAL: TBCDField;
    fdqryTB_BORDERO_RECBDR_VALOR_TOTAL_RECEBER: TBCDField;
    fdqryTB_BORDERO_RECFC_QTDE_RECEBIMENTO: TIntegerField;
    fdqryTB_BORDERO_RECFC_VALOR_RECEBIMENTO: TFloatField;
    fdqryTB_BORDERO_RECFC_QTDE_CREDITO: TIntegerField;
    fdqryTB_BORDERO_RECFC_VALOR_CREDITO: TFloatField;
    fdqryTB_BORDERO_RECFC_QTDE_JUROS: TIntegerField;
    fdqryTB_BORDERO_RECFC_VALOR_JUROS: TFloatField;
    fdqryTB_BORDERO_RECFC_QTDE_CHEQUE: TIntegerField;
    fdqryTB_BORDERO_RECFC_VALOR_CHEQUE: TFloatField;
    fdqryTB_BORDERO_RECFC_TOTAL_RECEBIDO: TFloatField;
    fdqryTB_BORDERO_RECFC_TOTAL_DIFERENCA: TFloatField;
    fdqryTB_BORDERO_RECFC_TOTAL_RECEBER: TFloatField;
    fdqryLISTA_CHEQUE_RECEBIDO: TFDQuery;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_EMPRESA: TIntegerField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_ID: TIntegerField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_STATUS: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_SITUACAO: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_BANCO: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_AGENCIA: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_CONTA: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE: TBCDField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_DT_EMISSAO: TDateField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_DT_VENCIMENTO: TDateField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_VENCIMENTO_ORIGINAL: TDateField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_TIPO_CHEQUE: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOEMT_RSOCIAL_NOME: TStringField;
    dsLISTA_CHEQUE_RECEBIDO: TDataSource;
    fdqryTB_BORDERO_RECBDR_GERA_CREDITO: TStringField;
    fdqryBORDERO_RECEBIMENTO_CONFIG: TFDQuery;
    fdqrySEL_RECEBIMENTOSREC_ORIGEM: TStringField;
    fdqrySEL_RECEBIMENTOSREC_ID_ORIGEM: TIntegerField;
    fdqryLISTA_BORDERO_REC_ITEMREC_ID_ORIGEM: TIntegerField;
    fdqryLISTA_BORDERO_REC_ITEMREC_ORIGEM: TStringField;
    dsBORDERO_RECEBIMENTO_CONFIG: TDataSource;
    fdqryLISTA_CONTA_BANCARIA_MOV: TFDQuery;
    fdqryLISTA_CONTA_BANCARIA_MOVCBCM_EMPRESA: TIntegerField;
    fdqryLISTA_CONTA_BANCARIA_MOVCBCM_ID: TIntegerField;
    fdqryLISTA_CONTA_BANCARIA_MOVCBCM_BANCO: TStringField;
    fdqryLISTA_CONTA_BANCARIA_MOVCBCM_BANCO_AGENCIA: TStringField;
    fdqryLISTA_CONTA_BANCARIA_MOVCBCM_NUMERO_CONTA: TStringField;
    fdqryLISTA_CONTA_BANCARIA_MOVCBCM_DEBITO_CREDITO: TStringField;
    fdqryLISTA_CONTA_BANCARIA_MOVCBCM_DT_EMISSAO: TDateField;
    fdqryLISTA_CONTA_BANCARIA_MOVCBCM_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_CONTA_BANCARIA_MOVCBCM_VALOR: TBCDField;
    fdqryLISTA_CONTA_BANCARIA_MOVCBCM_COMPENSADO: TStringField;
    fdqryLISTA_CONTA_BANCARIA_MOVCBCM_DT_COMPENSADO: TDateField;
    fdqryLISTA_CONTA_BANCARIA_MOVCBCM_DT_AGENDADO: TDateField;
    fdqryLISTA_CONTA_BANCARIA_MOVCBCM_USUARIO: TIntegerField;
    fdqryLISTA_CONTA_BANCARIA_MOVCBCM_HISTORICO: TStringField;
    fdqryLISTA_CONTA_BANCARIA_MOVCBCM_OBSERVACAO: TStringField;
    fdqryLISTA_CONTA_BANCARIA_MOVCBCM_ORIGEM: TStringField;
    fdqryLISTA_CONTA_BANCARIA_MOVCBCM_ID_ORIGEM: TIntegerField;
    fdqryLISTA_CONTA_BANCARIA_MOVUSU_NOME: TStringField;
    dsLISTA_CONTA_BANCARIA_MOV: TDataSource;
    fdqrySEL_RECEBIMENTOSREC_EMPRESA: TIntegerField;
    fdqrySEL_RECEBIMENTOSREC_COBRAR_JUROS: TStringField;
    fdqrySEL_RECEBIMENTOSREC_JUROS: TBCDField;
    fdqrySEL_RECEBIMENTOSREC_VALOR_JUROS: TBCDField;
    fdqryLISTA_BORDERO_REC_ITEMFC_VALOR_TOTAL: TCurrencyField;
    fdqryLISTA_BORDERO_REC_ITEMREC_COBRAR_JUROS: TStringField;
    fdqrySEL_RECEBIMENTOSJUROS_ABERTO: TBCDField;
    fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_JUROS: TBCDField;
    fdqryLISTA_CONTA_BANCARIA_MOVCBCM_STATUS: TStringField;
    fdqryTB_BORDERO_RECBDR_VALOR_MOV_BANCARIA: TBCDField;
    fdqryTB_BORDERO_RECFC_VALOR_MOV_BANCARIA: TCurrencyField;
    fdqryLISTA_BORDERO_RECBDR_VALOR_MOV_BANCARIA: TBCDField;
    fdqryReciboPagamento: TFDQuery;
    fdqryTB_BORDERO_RECBDR_CAIXA: TIntegerField;
    fdqryReciboPagamentoBDR_CLIENTE: TIntegerField;
    fdqryReciboPagamentoBDR_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryReciboPagamentoBDR_DT_EMISSAO: TDateField;
    fdqryReciboPagamentoBDR_VALOR_RECEBIDO_TOTAL: TBCDField;
    fdqryReciboPagamentoCLI_RSOCIAL_NOME: TStringField;
    fdqryReciboPagamentoCLI_CNPJ_CPF: TStringField;
    fdqryReciboPagamentoCLI_IE_RG: TStringField;
    fdqryReciboPagamentoCLI_ENDERECO: TStringField;
    fdqryReciboPagamentoCLI_COMPLEMENTO: TStringField;
    fdqryReciboPagamentoCLI_NUMERO: TStringField;
    fdqryReciboPagamentoCLI_BAIRRO: TStringField;
    fdqryReciboPagamentoCLI_CIDADE: TIntegerField;
    fdqryReciboPagamentoCLI_CEP: TStringField;
    fdqryReciboPagamentoCLI_TELEFONE: TStringField;
    fdqryReciboPagamentoEST_SIGLA: TStringField;
    fdqryReciboPagamentoCID_NOME: TStringField;
    fdqryValorAbertoCliente: TFDQuery;
    fdqryValorAbertoClienteVALOR_ABERTO: TBCDField;
    fdqrySEL_RECEBIMENTOSREC_VALOR_DESCONTO: TBCDField;
    fdqryREL_BORDERO_REC_ITEM: TFDQuery;
    fdqryREL_BORDERO_REC_CHEQUE: TFDQuery;
    fdqryREL_BORDERO_REC_MOV_CONTA: TFDQuery;
    fdqryREL_BORDERO_REC: TFDQuery;
    fdqryREL_BORDERO_RECBDR_EMPRESA: TIntegerField;
    fdqryREL_BORDERO_RECBDR_ID: TIntegerField;
    fdqryREL_BORDERO_RECBDR_CLIENTE: TIntegerField;
    fdqryREL_BORDERO_RECBDR_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryREL_BORDERO_RECBDR_DT_EMISSAO: TDateField;
    fdqryREL_BORDERO_RECBDR_QUANTIDADE_CHEQUE: TIntegerField;
    fdqryREL_BORDERO_RECBDR_VALOR_CHEQUE: TBCDField;
    fdqryREL_BORDERO_RECBDR_QUANTIDADE_RECEBIMENTO: TIntegerField;
    fdqryREL_BORDERO_RECBDR_VALOR_RECEBIMENTO: TBCDField;
    fdqryREL_BORDERO_RECBDR_QUANTIDADE_CREDITO: TIntegerField;
    fdqryREL_BORDERO_RECBDR_VALOR_CREDITO: TBCDField;
    fdqryREL_BORDERO_RECBDR_QUANTIDADE_JUROS: TIntegerField;
    fdqryREL_BORDERO_RECBDR_VALOR_JUROS: TBCDField;
    fdqryREL_BORDERO_RECBDR_VALOR_TOTAL_RECEBER: TBCDField;
    fdqryREL_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO: TBCDField;
    fdqryREL_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO: TBCDField;
    fdqryREL_BORDERO_RECBDR_VALOR_RECEBIDO_TOTAL: TBCDField;
    fdqryREL_BORDERO_RECBDR_USUARIO: TIntegerField;
    fdqryREL_BORDERO_RECBRD_STATUS: TStringField;
    fdqryREL_BORDERO_RECBDR_GERA_CREDITO: TStringField;
    fdqryREL_BORDERO_RECBDR_VALOR_MOV_BANCARIA: TBCDField;
    fdqryREL_BORDERO_RECBDR_CAIXA: TIntegerField;
    fdqryREL_BORDERO_RECCLI_RSOCIAL_NOME: TStringField;
    fdqryREL_BORDERO_REC_ITEMBRI_EMPRESA: TIntegerField;
    fdqryREL_BORDERO_REC_ITEMBRI_BORDERO_RECEBIMENTO: TIntegerField;
    fdqryREL_BORDERO_REC_ITEMBRI_SEQUENCIAL: TIntegerField;
    fdqryREL_BORDERO_REC_ITEMBRI_RECEBIMENTO: TIntegerField;
    fdqryREL_BORDERO_REC_ITEMBRI_VALOR_ABERTO: TBCDField;
    fdqryREL_BORDERO_REC_ITEMBRI_VALOR_RECEBIDO: TBCDField;
    fdqryREL_BORDERO_REC_ITEMBRI_VALOR_JUROS: TBCDField;
    fdqryREL_BORDERO_RECCLI_ENDERECO: TStringField;
    fdqryREL_BORDERO_RECCLI_NUMERO: TStringField;
    fdqryREL_BORDERO_RECCLI_BAIRRO: TStringField;
    fdqryREL_BORDERO_RECCLI_CIDADE: TIntegerField;
    fdqryREL_BORDERO_RECCLI_CEP: TStringField;
    fdqryREL_BORDERO_RECCLI_TELEFONE: TStringField;
    fdqryReciboPagamentoBDR_VALOR_TOTAL_RECEBER: TBCDField;
    fdqryREL_BORDERO_REC_ITEMREC_DOCUMENTO: TStringField;
    fdqryREL_BORDERO_REC_ITEMREC_DT_EMISSAO: TDateField;
    fdqryREL_BORDERO_REC_ITEMREC_DT_VENCIMENTO: TDateField;
    fdqryREL_BORDERO_REC_ITEMREC_VALOR: TBCDField;
    fdqryREL_BORDERO_RECCID_NOME: TStringField;
    fdqryREL_BORDERO_RECEST_SIGLA: TStringField;
    fdqryLISTA_BORDERO_RECBDR_FECHAMENTO: TIntegerField;
    fdqrySEL_RECEBIMENTOSFC_VALOR_MULTA: TCurrencyField;
    fdqrySEL_RECEBIMENTOSREC_VALOR_DESC_CARTAO: TBCDField;
    fdqrySEL_RECEBIMENTOSREC_VALOR_ACRESCIMO: TBCDField;
    fdqrySEL_RECEBIMENTOSREC_VALOR_MULTA: TBCDField;
    fdqrySEL_RECEBIMENTOSREC_VALOR: TBCDField;
    fdqrySEL_RECEBIMENTOSREC_MULTA: TBCDField;
    fdqrySEL_RECEBIMENTOSREC_PERC_COMISSAO: TBCDField;
    fdqrySEL_RECEBIMENTOSREC_VALOR_COMISSAO: TBCDField;
    fdqrySEL_RECEBIMENTOSDIAS_ATRASO: TIntegerField;
    fdqrySEL_RECEBIMENTOSVALOR_TOTAL: TBCDField;
    frxRecibo: TfrxReport;
    frxdbdtstRECIBO_ITENS: TfrxDBDataset;
    frxdbdtstRECIBO_CAPA: TfrxDBDataset;
    fdqryReciboPagamentoBDR_ID: TIntegerField;
    fdqryLISTA_BORDERO_REC_ITEMREC_CONTA_DEBITO: TIntegerField;
    fdqryTB_BORDERO_RECBDR_CONTA: TIntegerField;
    fdqrySEL_RECEBIMENTOSREC_CONTA_DEBITO: TIntegerField;
    fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_MULTA: TBCDField;
    fdqryLISTA_MOVIMENTO_CONTA: TFDQuery;
    fdqryLISTA_MOVIMENTO_CONTAMOV_EMPRESA: TIntegerField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_ID: TIntegerField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_DT_EMISSAO: TDateField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_VALOR: TBCDField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_COMPENSADO: TStringField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_DT_COMPENSADO: TDateField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_DT_AGENDADO: TDateField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_USUARIO: TIntegerField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_HISTORICO: TStringField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_OBSERVACAO: TBlobField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_STATUS: TStringField;
    fdqryLISTA_MOVIMENTO_CONTAUSU_NOME: TStringField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_ORIGEM: TStringField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_ID_ORIGEM: TIntegerField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_CONTA_DEBITO: TIntegerField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_CONTA_CREDITO: TIntegerField;
    fdqryLISTA_MOVIMENTO_CONTAPLC_CODIGO_DB: TStringField;
    fdqryLISTA_MOVIMENTO_CONTAPLC_DESCRICAO_DB: TStringField;
    fdqryLISTA_MOVIMENTO_CONTAPLC_CODIGO_CR: TStringField;
    fdqryLISTA_MOVIMENTO_CONTAPLC_DESCRICAO_CR: TStringField;
    dsLISTA_MOVIMENTO_CONTA: TDataSource;
    fdqryTB_BORDERO_RECFC_VALOR_MULTA_REC: TCurrencyField;
    fdqryTB_BORDERO_RECFC_VALOR_MORA_JUROS: TCurrencyField;
    fdqryLISTA_BORDERO_REC_ITEMREC_VALOR_JUROS: TBCDField;
    frxdbdtstRECIBO_RESTO: TfrxDBDataset;
    fdqryReciboPagamentoBRD_TROCO: TBCDField;
    fdqryBORDERO_RECEBIMENTO_CONFIGBRC_EMPRESA: TIntegerField;
    fdqryBORDERO_RECEBIMENTO_CONFIGBRC_ID: TIntegerField;
    fdqryBORDERO_RECEBIMENTO_CONFIGBRC_IMPRIME_ITENS_DOCUMENTO: TStringField;
    fdqryBORDERO_RECEBIMENTO_CONFIGBRC_IMPRIME_RECIBO: TStringField;
    fdqryBORDERO_RECEBIMENTO_CONFIGBRC_TIPO_IMPRESSAO: TStringField;
    fdqryBORDERO_RECEBIMENTO_CONFIGBRC_ARQUIVO_IMPRESSAO: TStringField;
    fdqryBORDERO_RECEBIMENTO_CONFIGBRC_ARQUIVO_IMPRESSAO_ITENS: TStringField;
    fdqryBORDERO_RECEBIMENTO_CONFIGBRC_MOSTRAR_PREVIEW: TStringField;
    fdqryBORDERO_RECEBIMENTO_CONFIGBRC_MOSTRAR_IMPRESSORA: TStringField;
    fdqryTB_BORDERO_RECFC_TOTAL_DESCONTO: TCurrencyField;
    fdqryLISTA_BORDERO_REC_ITEMREC_VALOR_DESCONTO: TBCDField;
    fdqryLISTA_BORDERO_REC_ITEMREC_VALOR_ACRESCIMO: TBCDField;
    fdqryTB_BORDERO_RECFC_VALOR_JUROS_REC: TCurrencyField;
    fdqryTB_BORDERO_RECFC_VALOR_DESCONTO_CONCEDIDO: TCurrencyField;
    fdqryItensReciboPagamento: TFDQuery;
    fdqryItensReciboPagamentoBRI_VALOR_ABERTO: TBCDField;
    fdqryItensReciboPagamentoBRI_VALOR_RECEBIDO: TBCDField;
    fdqryItensReciboPagamentoBRI_VALOR_JUROS: TBCDField;
    fdqryItensReciboPagamentoBRI_RECEBIMENTO: TIntegerField;
    fdqryItensReciboPagamentoBRI_BORDERO_RECEBIMENTO: TIntegerField;
    fdqryItensReciboPagamentoREC_VALOR: TBCDField;
    fdqryItensReciboPagamentoREC_TIPO: TStringField;
    fdqryTB_BORDERO_RECBDR_ORIGEM: TStringField;
    fdqryTB_BORDERO_RECBDR_ID_ORIGEM: TIntegerField;
    fdqryTB_BORDERO_RECBDR_CAIXA_TROCO: TIntegerField;
    frxrprtREL_BORDERO_RECEBIMENTO: TfrxReport;
    frxdbdtstREL_BORDERO_REC: TfrxDBDataset;
    frxdbdtstREL_BORDERO_REC_ITEM: TfrxDBDataset;
    frxdbdtstREL_BORDERO_REC_CHEQUE: TfrxDBDataset;
    frxdbdtstREL_BORDERO_REC_MOV_CONTA: TfrxDBDataset;
    fdqryREL_BORDERO_REC_ITEMREC_TIPO: TStringField;
    fdqryREL_BORDERO_REC_ITEMREC_STATUS: TStringField;
    fdqryREL_BORDERO_REC_CHEQUECHR_EMPRESA: TIntegerField;
    fdqryREL_BORDERO_REC_CHEQUECHR_ID: TIntegerField;
    fdqryREL_BORDERO_REC_CHEQUECHR_STATUS: TStringField;
    fdqryREL_BORDERO_REC_CHEQUECHR_SITUACAO: TStringField;
    fdqryREL_BORDERO_REC_CHEQUECHR_CLIENTE: TIntegerField;
    fdqryREL_BORDERO_REC_CHEQUECHR_NUMERO_CHEQUE: TStringField;
    fdqryREL_BORDERO_REC_CHEQUECHR_BANCO: TStringField;
    fdqryREL_BORDERO_REC_CHEQUECHR_NUMERO_AGENCIA: TStringField;
    fdqryREL_BORDERO_REC_CHEQUECHR_NUMERO_CONTA: TStringField;
    fdqryREL_BORDERO_REC_CHEQUECHR_VALOR_CHEQUE: TBCDField;
    fdqryREL_BORDERO_REC_CHEQUECHR_DT_EMISSAO: TDateField;
    fdqryREL_BORDERO_REC_CHEQUECHR_DT_VENCIMENTO: TDateField;
    fdqryREL_BORDERO_REC_CHEQUECHR_VENCIMENTO_ORIGINAL: TDateField;
    fdqryREL_BORDERO_REC_CHEQUECHR_TIPO_CHEQUE: TStringField;
    fdqryREL_BORDERO_REC_CHEQUEBCO_NOME_BANCO: TStringField;
    fdqryREL_BORDERO_REC_CHEQUECLI_RSOCIAL_NOME: TStringField;
    fdqryREL_BORDERO_REC_MOV_CONTACBCM_EMPRESA: TIntegerField;
    fdqryREL_BORDERO_REC_MOV_CONTACBCM_STATUS: TStringField;
    fdqryREL_BORDERO_REC_MOV_CONTACBCM_ID: TIntegerField;
    fdqryREL_BORDERO_REC_MOV_CONTACBCM_BANCO: TStringField;
    fdqryREL_BORDERO_REC_MOV_CONTACBCM_BANCO_AGENCIA: TStringField;
    fdqryREL_BORDERO_REC_MOV_CONTACBCM_NUMERO_CONTA: TStringField;
    fdqryREL_BORDERO_REC_MOV_CONTACBCM_DEBITO_CREDITO: TStringField;
    fdqryREL_BORDERO_REC_MOV_CONTACBCM_DT_EMISSAO: TDateField;
    fdqryREL_BORDERO_REC_MOV_CONTACBCM_VALOR: TBCDField;
    fdqryREL_BORDERO_REC_MOV_CONTACBCM_COMPENSADO: TStringField;
    fdqryREL_BORDERO_REC_MOV_CONTACBCM_DT_COMPENSADO: TDateField;
    fdqryREL_BORDERO_REC_MOV_CONTACBCM_DT_AGENDADO: TDateField;
    fdqryREL_BORDERO_REC_MOV_CONTACBCM_USUARIO: TIntegerField;
    fdqryREL_BORDERO_REC_MOV_CONTACBCM_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryREL_BORDERO_REC_MOV_CONTACBCM_HISTORICO: TStringField;
    fdqryREL_BORDERO_REC_MOV_CONTACBCM_OBSERVACAO: TStringField;
    fdqryREL_BORDERO_REC_MOV_CONTACBCM_ORIGEM: TStringField;
    fdqryREL_BORDERO_REC_MOV_CONTACBCM_ID_ORIGEM: TIntegerField;
    fdqryREL_BORDERO_REC_MOV_CONTAUSU_NOME: TStringField;
    fdqryREL_BORDERO_REC_MOV_CONTABCO_NOME_BANCO: TStringField;
    fdqryREL_BORDERO_REC_ITEMREC_SISTEMA: TStringField;
    fdqryREL_BORDERO_REC_CHEQUECHR_SISTEMA: TStringField;
    fdqryREL_BORDERO_REC_ITEMREC_VALOR_DESCONTO: TBCDField;
    fdqryREL_BORDERO_REC_ITEMREC_VALOR_ACRESCIMO: TBCDField;
    fdmtblBorderoPrevisao: TFDMemTable;
    fdmtblBorderoPrevisaoItens: TFDMemTable;
    fdqryBorderoPrevisaoBDRP_ID: TIntegerField;
    fdqryBorderoPrevisaoBDRP_DATA_LANCAMENTO: TDateField;
    fdqryBorderoPrevisaoBDRP_USUARIO: TIntegerField;
    fdqryBorderoPrevisaoItensBDRIP_SEQUENCIAL: TIntegerField;
    fdqryBorderoPrevisaoItensBDRIP_STATUS: TStringField;
    fdqryBorderoPrevisaoItensBDRIP_TIPO: TStringField;
    fdqryBorderoPrevisaoItensBDRIP_RECEBIMENTO: TIntegerField;
    fdqryBorderoPrevisaoItensBDRIP_DOCUMENTO: TStringField;
    fdqryBorderoPrevisaoItensBDRIP_DT_EMISSAO: TDateField;
    fdqryBorderoPrevisaoItensBDRIP_DT_VCTO: TDateField;
    fdqryBorderoPrevisaoItensBDRIP_VLR_DOCUMENTO: TCurrencyField;
    fdqryBorderoPrevisaoItensBDRIP_VLR_DESCONTO: TCurrencyField;
    fdqryBorderoPrevisaoItensBDRIP_VLR_MULTA: TCurrencyField;
    fdqryBorderoPrevisaoItensBDRIP_VLR_JUROS: TCurrencyField;
    fdqryBorderoPrevisaoItensBDRIP_VLR_TOTAL: TCurrencyField;
    fdqryBorderoPrevisaoItensBDRIP_VLR_ABERTO: TCurrencyField;
    fdqryBorderoPrevisaoItensBDRIP_CLIENTE: TIntegerField;
    fdqryBorderoPrevisaoItensBDRIP_RAZAO_SOCIAL: TStringField;
    dsBORDERO_PREVISAO: TDataSource;
    dsBORDERO_PREVISAO_ITEM: TDataSource;
    fdqryBorderoPrevisaoBDRP_QTDE_CREDITO: TIntegerField;
    fdqryBorderoPrevisaoBDRP_QTDE_JUROS: TIntegerField;
    fdqryBorderoPrevisaoBDRP_QTDE_RECEBIMENTO: TIntegerField;
    fdqryBorderoPrevisaoFC_QTDE_CREDITO: TIntegerField;
    fdqryBorderoPrevisaoFC_QTDE_JUROS: TIntegerField;
    fdqryBorderoPrevisaoFC_QTDE_RECEBIMENTO: TIntegerField;
    fdqrySEL_RECEBIMENTOSREC_CLIENTE: TIntegerField;
    fdqryBorderoPrevisaoBDRP_VALOR_MORA_JUROS: TFloatField;
    fdqryBorderoPrevisaoBDRP_TOTAL_DESCONTO: TFloatField;
    fdqryBorderoPrevisaoBDRP_TOTAL_RECEBER: TFloatField;
    fdqryBorderoPrevisaoFC_VALOR_CREDITO: TFloatField;
    fdqryBorderoPrevisaoFC_VALOR_MORA_JUROS: TFloatField;
    fdqryBorderoPrevisaoFC_TOTAL_DESCONTO: TFloatField;
    fdqryBorderoPrevisaoFC_TOTAL_RECEBER: TFloatField;
    fdqryBorderoPrevisaoBDRP_VALOR_CREDITO: TFloatField;
    fdqryBorderoPrevisaoFC_VALOR_RECEBIMENTO: TFloatField;
    fdqryBorderoPrevisaoItensBDRIP_VLR_ACRESCIMO: TFloatField;
    fdqryBorderoPrevisaoItensBDRIP_SISTEMA: TStringField;
    fdqrySEL_RECEBIMENTOSREC_SISTEMA: TStringField;
    frxdbREL_PREVISAO: TfrxDBDataset;
    frxdbREL_PREVISAO_ITENS: TfrxDBDataset;
    frxREL_PREVISAO: TfrxReport;
    fdqryBorderoPrevisaoBDRP_VALOR_SELECIONADO: TFloatField;
    fdqryBorderoPrevisaoFC_VALOR_SELECIONADO: TFloatField;
    fdqryBorderoPrevisaoItensBDRIP_FORMA_PGTO: TStringField;
    fdqrySEL_RECEBIMENTOSREC_FORMA_PAGTO: TIntegerField;
    fdqryBorderoPrevisaoItensBDRIP_VALOR_RECEBER: TCurrencyField;
    fdqrySEL_RECEBIMENTOSCLI_GRUPO: TIntegerField;
    fdqrySEL_RECEBIMENTOSCLIG_DESCRICAO: TStringField;
    fdqrySEL_RECEBIMENTOSCLI_RSOCIAL_NOME: TStringField;
    fdqryLISTA_BORDERO_REC_ITEMCLI_RSOCIAL_NOME: TStringField;
    fdqryLISTA_BORDERO_REC_ITEMREC_CLIENTE: TIntegerField;
    fdqryLISTA_BORDERO_RECBDR_GERA_CREDITO: TStringField;
    fdqryREL_BORDERO_REC_ITEMREC_ID_ORIGEM: TIntegerField;
    fdqryREL_BORDERO_REC_ITEMREC_CLIENTE: TIntegerField;
    fdqryREL_BORDERO_REC_ITEMCLI_RSOCIAL_NOME: TStringField;
    fdqryREL_BORDERO_REC_ITEMREC_QUEBRA: TStringField;
    fdqryREL_BORDERO_REC_CHEQUECHR_QUEBRA: TStringField;
    fdqryREL_BORDERO_REC_ITEMBRDI_ULTIMO_BORDERO: TIntegerField;
    fdqryTB_BORDERO_RECBDR_OBSERVACAO: TStringField;
    fdqryREL_BORDERO_RECBDR_OBSERVACAO: TStringField;
    fdqryBORDERO_RECEBIMENTO_CONFIGBRC_TIPO_RECEBIMENTO: TStringField;
    fdqryBORDERO_RECEBIMENTO_CONFIGBRC_ARQUIVO_IMPRESSAO_RESTANTE: TStringField;
    procedure fdqryTB_BORDERO_RECCalcFields(DataSet: TDataSet);
    procedure fdqryLISTA_BORDERO_REC_ITEMCalcFields(DataSet: TDataSet);
    procedure printNewPage(Sender: TObject; Pagina: Integer);
    procedure fdmtblBorderoPrevisaoCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMBorderoRecebimento: TDMBorderoRecebimento;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UClassGlobal, UDMBase;

{$R *.dfm}

procedure TDMBorderoRecebimento.fdmtblBorderoPrevisaoCalcFields(
  DataSet: TDataSet);
var
  registro: TBookmark;
begin
  fdqryBorderoPrevisaoFC_TOTAL_DESCONTO.AsFloat := 0;
  fdqryBorderoPrevisaoFC_VALOR_CREDITO.AsFloat := 0;
  fdqryBorderoPrevisaoFC_VALOR_MORA_JUROS.AsFloat := 0;
  fdqryBorderoPrevisaoFC_TOTAL_RECEBER.AsFloat := 0;
  fdqryBorderoPrevisaoFC_VALOR_RECEBIMENTO.AsFloat := 0;
  fdqryBorderoPrevisaoFC_VALOR_SELECIONADO.AsFloat := 0;

  fdqryBorderoPrevisaoFC_QTDE_RECEBIMENTO.AsInteger := 0;
  fdqryBorderoPrevisaoFC_QTDE_CREDITO.AsInteger := 0;
  fdqryBorderoPrevisaoFC_QTDE_JUROS.AsInteger := 0;

  registro := fdmtblBorderoPrevisaoItens.GetBookmark;
  fdmtblBorderoPrevisaoItens.DisableControls;
  try
    if (fdmtblBorderoPrevisaoItens.RecordCount > 0) then
    begin
      fdmtblBorderoPrevisaoItens.First;
      while not(fdmtblBorderoPrevisaoItens.Eof) do
      begin
        { separar os totais de crédito }
        if (fdqryBorderoPrevisaoItensBDRIP_TIPO.AsString = 'CREDITO') then
        begin
          fdqryBorderoPrevisaoFC_QTDE_CREDITO.AsInteger    := fdqryBorderoPrevisaoFC_QTDE_CREDITO.AsInteger + 1;
          fdqryBorderoPrevisaoFC_VALOR_CREDITO.AsFloat     := fdqryBorderoPrevisaoFC_VALOR_CREDITO.AsFloat +
                                                              fdqryBorderoPrevisaoItensBDRIP_VLR_ABERTO.AsFloat;
          fdqryBorderoPrevisaoFC_VALOR_RECEBIMENTO.AsFloat := (fdqryBorderoPrevisaoFC_VALOR_RECEBIMENTO.AsFloat -
                                                              fdqryBorderoPrevisaoItensBDRIP_VLR_ABERTO.AsFloat);
        end
        else { separar os totais de Juros }
        if (fdqryBorderoPrevisaoItensBDRIP_TIPO.AsString = 'JUROS') then
        begin
          fdqryBorderoPrevisaoFC_QTDE_JUROS.AsInteger     := fdqryBorderoPrevisaoFC_QTDE_JUROS.AsInteger + 1;

          fdqryBorderoPrevisaoFC_TOTAL_DESCONTO.AsFloat   := fdqryBorderoPrevisaoFC_TOTAL_DESCONTO.AsFloat +
                                                             fdqryBorderoPrevisaoItensBDRIP_VLR_DESCONTO.AsFloat;

          fdqryBorderoPrevisaoFC_VALOR_MORA_JUROS.AsFloat := fdqryBorderoPrevisaoFC_VALOR_MORA_JUROS.AsFloat +
                                                             fdqryBorderoPrevisaoItensBDRIP_VLR_JUROS.AsFloat +
                                                             fdqryBorderoPrevisaoItensBDRIP_VLR_ACRESCIMO.AsFloat +
                                                             fdqryBorderoPrevisaoItensBDRIP_VLR_MULTA.AsFloat;

          fdqryBorderoPrevisaoFC_VALOR_RECEBIMENTO.AsFloat := (fdqryBorderoPrevisaoFC_VALOR_RECEBIMENTO.AsFloat +
                                                              fdqryBorderoPrevisaoItensBDRIP_VLR_ABERTO.AsFloat);
        end
        else
        if (fdqryBorderoPrevisaoItensBDRIP_TIPO.AsString = 'DEBITO') then
        begin
          fdqryBorderoPrevisaoFC_QTDE_RECEBIMENTO.AsInteger := fdqryBorderoPrevisaoFC_QTDE_RECEBIMENTO.AsInteger + 1;

          fdqryBorderoPrevisaoFC_VALOR_RECEBIMENTO.AsFloat := (fdqryBorderoPrevisaoFC_VALOR_RECEBIMENTO.AsFloat +
                                                              fdqryBorderoPrevisaoItensBDRIP_VLR_ABERTO.AsFloat);

          fdqryBorderoPrevisaoFC_VALOR_SELECIONADO.AsFloat := (fdqryBorderoPrevisaoFC_VALOR_SELECIONADO.AsFloat +
                                                              fdqryBorderoPrevisaoItensBDRIP_VLR_ABERTO.AsFloat);

          fdqryBorderoPrevisaoFC_TOTAL_DESCONTO.AsFloat     := fdqryBorderoPrevisaoFC_TOTAL_DESCONTO.AsFloat +
                                                               fdqryBorderoPrevisaoItensBDRIP_VLR_DESCONTO.AsFloat;

          if (fdqryBorderoPrevisaoItensBDRIP_VLR_JUROS.AsFloat > 0) then
            fdqryBorderoPrevisaoFC_QTDE_JUROS.AsInteger := fdqryBorderoPrevisaoFC_QTDE_JUROS.AsInteger + 1;

          // Valor de Mora Juros Selecionados Juros + Multa + Acréscimo
          fdqryBorderoPrevisaoFC_VALOR_MORA_JUROS.AsFloat   := fdqryBorderoPrevisaoFC_VALOR_MORA_JUROS.AsFloat +
                                                               fdqryBorderoPrevisaoItensBDRIP_VLR_JUROS.AsFloat +
                                                               fdqryBorderoPrevisaoItensBDRIP_VLR_ACRESCIMO.AsFloat +
                                                               fdqryBorderoPrevisaoItensBDRIP_VLR_MULTA.AsFloat;
        end;

        fdmtblBorderoPrevisaoItens.Next;
      end;
    end;
  finally
    if (Registro <> nil) and (fdmtblBorderoPrevisaoItens.RecordCount > 0) then
    begin
      fdmtblBorderoPrevisaoItens.GotoBookmark(Registro);
      fdmtblBorderoPrevisaoItens.FreeBookmark(Registro);
    end;
    fdmtblBorderoPrevisaoItens.EnableControls;
  end;
  fdqryBorderoPrevisaoFC_TOTAL_RECEBER.AsFloat   := fdqryBorderoPrevisaoFC_VALOR_RECEBIMENTO.AsFloat;

end;

procedure TDMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMCalcFields(
  DataSet: TDataSet);
begin
  if (fdqryLISTA_BORDERO_REC_ITEMREC_COBRAR_JUROS.AsString = 'S') then
  begin
    fdqryLISTA_BORDERO_REC_ITEMFC_VALOR_TOTAL.AsFloat := (fdqryLISTA_BORDERO_REC_ITEMVALOR_DOCUMENTO.AsFloat
                                                        - fdqryLISTA_BORDERO_REC_ITEMREC_VALOR_DESCONTO.AsFloat
                                                        + fdqryLISTA_BORDERO_REC_ITEMREC_VALOR_ACRESCIMO.AsFloat
                                                        + fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_JUROS.AsFloat
                                                        + fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_MULTA.AsFloat
                                                        + fdqryLISTA_BORDERO_REC_ITEMREC_VALOR_JUROS.AsFloat);
  end
  else
  begin
    fdqryLISTA_BORDERO_REC_ITEMFC_VALOR_TOTAL.AsFloat   := fdqryLISTA_BORDERO_REC_ITEMVALOR_DOCUMENTO.AsFloat
                                                         - fdqryLISTA_BORDERO_REC_ITEMREC_VALOR_DESCONTO.AsFloat
                                                         + fdqryLISTA_BORDERO_REC_ITEMREC_VALOR_ACRESCIMO.AsFloat
                                                         + fdqryLISTA_BORDERO_REC_ITEMREC_VALOR_JUROS.AsFloat;
  end;
end;

procedure TDMBorderoRecebimento.fdqryTB_BORDERO_RECCalcFields(
  DataSet: TDataSet);
var
  registro: TBookmark;
begin
  fdqryTB_BORDERO_RECFC_TOTAL_RECEBIDO.AsFloat := 0;
  fdqryTB_BORDERO_RECFC_TOTAL_DIFERENCA.AsFloat := 0;
  fdqryTB_BORDERO_RECFC_TOTAL_DESCONTO.AsFloat := 0;

  fdqryTB_BORDERO_RECFC_QTDE_CHEQUE.AsInteger := 0;
  fdqryTB_BORDERO_RECFC_QTDE_RECEBIMENTO.AsInteger := 0;
  fdqryTB_BORDERO_RECFC_QTDE_CREDITO.AsInteger := 0;
  fdqryTB_BORDERO_RECFC_QTDE_JUROS.AsInteger := 0;

  fdqryTB_BORDERO_RECFC_VALOR_CHEQUE.AsFloat := 0;
  fdqryTB_BORDERO_RECFC_VALOR_RECEBIMENTO.AsFloat := 0;
  fdqryTB_BORDERO_RECFC_VALOR_CREDITO.AsFloat := 0;
  fdqryTB_BORDERO_RECFC_VALOR_JUROS.AsFloat := 0;

  fdqryTB_BORDERO_RECFC_VALOR_MOV_BANCARIA.AsCurrency := 0;
  fdqryTB_BORDERO_RECFC_VALOR_MORA_JUROS.AsCurrency := 0;
  fdqryTB_BORDERO_RECFC_VALOR_MULTA_REC.AsCurrency := 0;
  fdqryTB_BORDERO_RECFC_VALOR_JUROS_REC.AsCurrency := 0;
  fdqryTB_BORDERO_RECFC_VALOR_DESCONTO_CONCEDIDO.AsFloat := 0;

  registro := fdqryLISTA_BORDERO_REC_ITEM.GetBookmark;
  fdqryLISTA_BORDERO_REC_ITEM.DisableControls;
  try
    fdqryLISTA_BORDERO_REC_ITEM.First;
    while not(fdqryLISTA_BORDERO_REC_ITEM.Eof) do
    begin
      { separar os totais de crédito }
      if (fdqryLISTA_BORDERO_REC_ITEMREC_TIPO.AsString = 'CR') then
      begin
        fdqryTB_BORDERO_RECFC_QTDE_CREDITO.AsInteger := fdqryTB_BORDERO_RECFC_QTDE_CREDITO.AsInteger + 1;
        fdqryTB_BORDERO_RECFC_VALOR_CREDITO.AsFloat := fdqryTB_BORDERO_RECFC_VALOR_CREDITO.AsFloat + fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_ABERTO.AsFloat;
      end
      else
      if (fdqryLISTA_BORDERO_REC_ITEMREC_TIPO.AsString = 'JR') then
      begin
        fdqryTB_BORDERO_RECFC_QTDE_JUROS.AsInteger := fdqryTB_BORDERO_RECFC_QTDE_JUROS.AsInteger + 1;
        fdqryTB_BORDERO_RECFC_VALOR_JUROS.AsFloat := fdqryTB_BORDERO_RECFC_VALOR_JUROS.AsFloat + fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_ABERTO.AsFloat;
        fdqryTB_BORDERO_RECFC_TOTAL_DESCONTO.AsFloat     := fdqryTB_BORDERO_RECFC_TOTAL_DESCONTO.AsFloat + fdqryLISTA_BORDERO_REC_ITEMREC_VALOR_DESCONTO.AsFloat;
        fdqryTB_BORDERO_RECFC_VALOR_RECEBIMENTO.AsFloat := fdqryTB_BORDERO_RECFC_VALOR_RECEBIMENTO.AsFloat + fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_ABERTO.AsFloat;
        fdqryTB_BORDERO_RECFC_VALOR_MORA_JUROS.AsFloat  := fdqryTB_BORDERO_RECFC_VALOR_MORA_JUROS.AsFloat + fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_ABERTO.AsFloat + fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_MULTA.AsFloat;

        if (fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_RECEBIDO.AsFloat >= 0) then
        begin
          // Se existir Movimentação plano de contar pro recebimento não grava o valor em juros recebido para nao movimentar novamente
          if not(UClassMovimentoConta.RetornarIdMovimentoConta('REC', fdqryLISTA_BORDERO_REC_ITEMBRI_RECEBIMENTO.AsInteger, DMBorderoRecebimento.fdtrnsBorderoRecebimento) > 0) then
            fdqryTB_BORDERO_RECFC_VALOR_JUROS_REC.AsFloat   := fdqryTB_BORDERO_RECFC_VALOR_JUROS_REC.AsFloat + fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_RECEBIDO.AsFloat;
        end;

        // Multa, Acrescimo e Desconto será lançado qdo Recebimento for todo Baixado ou seja Valor Recebido >= Valor em Aberto
        if (fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_RECEBIDO.AsFloat >= fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_ABERTO.AsFloat) then
        begin
          fdqryTB_BORDERO_RECFC_VALOR_MULTA_REC.AsFloat := fdqryTB_BORDERO_RECFC_VALOR_MULTA_REC.AsFloat + fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_MULTA.AsFloat + fdqryLISTA_BORDERO_REC_ITEMREC_VALOR_ACRESCIMO.AsFloat;
          fdqryTB_BORDERO_RECFC_VALOR_DESCONTO_CONCEDIDO.AsFloat := fdqryTB_BORDERO_RECFC_VALOR_DESCONTO_CONCEDIDO.AsFloat + fdqryLISTA_BORDERO_REC_ITEMREC_VALOR_DESCONTO.AsFloat;
        end;
      end
      else
      if (fdqryLISTA_BORDERO_REC_ITEMREC_TIPO.AsString = 'DP') then
      begin
        fdqryTB_BORDERO_RECFC_QTDE_RECEBIMENTO.AsInteger := fdqryTB_BORDERO_RECFC_QTDE_RECEBIMENTO.AsInteger + 1;
        fdqryTB_BORDERO_RECFC_VALOR_RECEBIMENTO.AsFloat  := fdqryTB_BORDERO_RECFC_VALOR_RECEBIMENTO.AsFloat + fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_ABERTO.AsFloat;
        fdqryTB_BORDERO_RECFC_VALOR_JUROS.AsFloat        := fdqryTB_BORDERO_RECFC_VALOR_JUROS.AsFloat + fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_JUROS.AsFloat;
        fdqryTB_BORDERO_RECFC_TOTAL_DESCONTO.AsFloat     := fdqryTB_BORDERO_RECFC_TOTAL_DESCONTO.AsFloat + fdqryLISTA_BORDERO_REC_ITEMREC_VALOR_DESCONTO.AsFloat;

        if (fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_JUROS.AsFloat > 0) then
          fdqryTB_BORDERO_RECFC_QTDE_JUROS.AsInteger := fdqryTB_BORDERO_RECFC_QTDE_JUROS.AsInteger + 1;

        // Multa, Acrescimo e Desconto será lançado qdo Recebimento for todo Baixado ou seja Valor Recebido >= Valor em Aberto
        if (fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_RECEBIDO.AsFloat >= fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_ABERTO.AsFloat) then
        begin
          fdqryTB_BORDERO_RECFC_VALOR_MULTA_REC.AsFloat := fdqryTB_BORDERO_RECFC_VALOR_MULTA_REC.AsFloat + fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_MULTA.AsFloat + fdqryLISTA_BORDERO_REC_ITEMREC_VALOR_ACRESCIMO.AsFloat;
          fdqryTB_BORDERO_RECFC_VALOR_DESCONTO_CONCEDIDO.AsFloat := fdqryTB_BORDERO_RECFC_VALOR_DESCONTO_CONCEDIDO.AsFloat + fdqryLISTA_BORDERO_REC_ITEMREC_VALOR_DESCONTO.AsFloat;
        end;

        // Se o valor Recebido Maior que zero Totaliza Juros Recebidos e recebimento não movimentou Plano de Contas ao ser lançado
        if (fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_RECEBIDO.AsFloat > 0) then
          fdqryTB_BORDERO_RECFC_VALOR_JUROS_REC.AsFloat   := fdqryTB_BORDERO_RECFC_VALOR_JUROS_REC.AsFloat + fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_JUROS.AsFloat;

        // Valor de Mora Juros Selecionados Juros + Multa + Acréscimo
        fdqryTB_BORDERO_RECFC_VALOR_MORA_JUROS.AsFloat   := fdqryTB_BORDERO_RECFC_VALOR_MORA_JUROS.AsFloat + fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_JUROS.AsFloat + fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_MULTA.AsFloat + fdqryLISTA_BORDERO_REC_ITEMREC_VALOR_ACRESCIMO.AsFloat;

      end;
      fdqryLISTA_BORDERO_REC_ITEM.Next;
    end;
  finally
    if (Registro <> nil) and (fdqryLISTA_BORDERO_REC_ITEM.RecordCount > 0) then
    begin
      fdqryLISTA_BORDERO_REC_ITEM.GotoBookmark(Registro);
      fdqryLISTA_BORDERO_REC_ITEM.FreeBookmark(Registro);
    end;
    fdqryLISTA_BORDERO_REC_ITEM.EnableControls;
  end;

  registro := fdqryLISTA_CHEQUE_RECEBIDO.GetBookmark;
  fdqryLISTA_CHEQUE_RECEBIDO.DisableControls;
  try
    fdqryLISTA_CHEQUE_RECEBIDO.First;
    while not(fdqryLISTA_CHEQUE_RECEBIDO.Eof) do
    begin
      fdqryTB_BORDERO_RECFC_QTDE_CHEQUE.AsInteger := fdqryTB_BORDERO_RECFC_QTDE_CHEQUE.AsInteger + 1;
      fdqryTB_BORDERO_RECFC_VALOR_CHEQUE.AsFloat := fdqryTB_BORDERO_RECFC_VALOR_CHEQUE.AsFloat + fdqryLISTA_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE.AsFloat;
      fdqryLISTA_CHEQUE_RECEBIDO.Next;
    end;
  finally
    if (Registro <> nil) and (fdqryLISTA_CHEQUE_RECEBIDO.RecordCount > 0) then
    begin
      fdqryLISTA_CHEQUE_RECEBIDO.GotoBookmark(Registro);
      fdqryLISTA_CHEQUE_RECEBIDO.FreeBookmark(Registro);
    end;
    fdqryLISTA_CHEQUE_RECEBIDO.EnableControls;
  end;

  registro := fdqryLISTA_CONTA_BANCARIA_MOV.GetBookmark;
  fdqryLISTA_CONTA_BANCARIA_MOV.DisableControls;
  try
    fdqryLISTA_CONTA_BANCARIA_MOV.First;
    while not(fdqryLISTA_CONTA_BANCARIA_MOV.Eof) do
    begin
      fdqryTB_BORDERO_RECFC_VALOR_MOV_BANCARIA.AsCurrency := fdqryTB_BORDERO_RECFC_VALOR_MOV_BANCARIA.AsCurrency + fdqryLISTA_CONTA_BANCARIA_MOVCBCM_VALOR.AsCurrency;
      fdqryLISTA_CONTA_BANCARIA_MOV.Next;
    end;
  finally
    if (Registro <> nil) and (fdqryLISTA_CONTA_BANCARIA_MOV.RecordCount > 0) then
    begin
      fdqryLISTA_CONTA_BANCARIA_MOV.GotoBookmark(Registro);
      fdqryLISTA_CONTA_BANCARIA_MOV.FreeBookmark(Registro);
    end;
    fdqryLISTA_CONTA_BANCARIA_MOV.EnableControls;
  end;


  fdqryTB_BORDERO_RECFC_TOTAL_RECEBIDO.AsFloat := fdqryTB_BORDERO_RECFC_VALOR_CREDITO.AsFloat +
                                                  fdqryTB_BORDERO_RECFC_VALOR_CHEQUE.AsFloat +
                                                  fdqryTB_BORDERO_RECFC_VALOR_MOV_BANCARIA.AsFloat +
                                                  fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO.AsFloat +
                                                  fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO.AsFloat;

  fdqryTB_BORDERO_RECFC_TOTAL_RECEBER.AsFloat   := fdqryTB_BORDERO_RECFC_VALOR_RECEBIMENTO.AsFloat;
  fdqryTB_BORDERO_RECFC_TOTAL_DIFERENCA.AsFloat := fdqryTB_BORDERO_RECFC_TOTAL_RECEBIDO.AsFloat - fdqryTB_BORDERO_RECFC_TOTAL_RECEBER.AsFloat;

end;

procedure TDMBorderoRecebimento.printNewPage(Sender: TObject; Pagina: Integer);
begin
//RECIBO
//--------------------------------------------------------
//                      NOME FANTASIA
//22/04/2014                                     09:13:52
//--------------------------------------------------------
//                  RECIBO DE PAGAMENTO
//--------------------------------------------------------
//Cliente: 704 - PARMASOFT LTDA.
//RUA PROF. ARTUR NAPOLEAO PEREIRA, 109
//COHAB - UBÁ
//36500-000           UF: MG            TEL: (32)3021-3102
//--------------------------------------------------------
//DATA DO RECEBIMENTO :.................   22/04/2014
//VALOR RECEBIDO(R$) :.................. 123456789,00
//--------------------------------------------------------
//ESTE RECIBO NAO QUITA DEBITOS ANTERIORES.
end;

end.

