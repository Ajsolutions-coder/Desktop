unit UDMBorderoRecebimento;

interface

uses
  System.Classes,
  Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  RDprint, frxClass, frxDBSet, ACBrBase, ACBrPosPrinter;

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
    rdprtItensRecebimentos: TRDprint;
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
    print: TRDprint;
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
    fdqryREL_BORDERO_REC_CARTAO: TFDQuery;
    fdqryREL_BORDERO_REC_CARTAOCHE_EMPRESA: TIntegerField;
    fdqryREL_BORDERO_REC_CARTAOCHE_STATUS: TStringField;
    fdqryREL_BORDERO_REC_CARTAOCHE_ID: TIntegerField;
    fdqryREL_BORDERO_REC_CARTAOCHE_NUMERO_CHEQUE: TStringField;
    fdqryREL_BORDERO_REC_CARTAOCHE_CONTA_BANCARIA: TStringField;
    fdqryREL_BORDERO_REC_CARTAOCHE_BANCO_AGENCIA: TStringField;
    fdqryREL_BORDERO_REC_CARTAOCHE_DT_EMISSAO: TDateField;
    fdqryREL_BORDERO_REC_CARTAOCHE_DT_VENCIMENTO: TDateField;
    fdqryREL_BORDERO_REC_CARTAOCHE_VALOR_CHEQUE: TBCDField;
    fdqryREL_BORDERO_REC_CARTAOCHE_BANCO: TStringField;
    fdqryREL_BORDERO_REC_CARTAOBCO_NOME_BANCO: TStringField;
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
    fdqryREL_BORDERO_REC_ITEMREC_TIPO: TStringField;
    fdqryREL_BORDERO_REC_ITEMREC_STATUS: TStringField;
    fdqryREL_BORDERO_REC_ITEMREC_DOCUMENTO: TStringField;
    fdqryREL_BORDERO_REC_ITEMREC_DT_EMISSAO: TDateField;
    fdqryREL_BORDERO_REC_ITEMREC_DT_VENCIMENTO: TDateField;
    fdqryREL_BORDERO_REC_ITEMREC_VALOR: TBCDField;
    fdqryREL_BORDERO_RECCID_NOME: TStringField;
    fdqryREL_BORDERO_RECEST_SIGLA: TStringField;
    printA4: TRDprint;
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
    fdqryBORDERO_RECEBIMENTO_CONFIGBRC_ARQUIVO_IMPRESSAO_RESTANTE: TStringField;
    fdqryBORDERO_RECEBIMENTO_CONFIGBRC_TIPO_RECEBIMENTO: TStringField;
    frxRestantePgto: TfrxReport;
    fdmmtImprimeItensComprasBordero: TFDMemTable;
    fdqryImprimeItensComprasBorderoSEQUENCIA: TIntegerField;
    fdmmtImprimeItensComprasBorderoORIGEM: TStringField;
    fdmmtImprimeItensComprasBorderoID_ORIGEM: TIntegerField;
    fdmmtImprimeItensComprasBorderoCODIGO: TIntegerField;
    fdmmtImprimeItensComprasBorderoDESCRICAO: TStringField;
    fdmmtImprimeItensComprasBorderoQUANTIDADE: TCurrencyField;
    fdmmtImprimeItensComprasBorderoVALOR_UNITARIO: TCurrencyField;
    fdmmtImprimeItensComprasBorderoVALOR_TOTAL: TCurrencyField;
    fdmmtImprimeItensComprasBorderoDT_EMISSAO: TDateField;
    fdmmtImprimeItensComprasBorderoOBSERVACAO: TStringField;
    ACBrPrinter: TACBrPosPrinter;
    frxItensComprados: TfrxReport;
    frxdbdtstITENS_COMPRADOS: TfrxDBDataset;
    fdqryTB_BORDERO_RECBDR_ECF: TIntegerField;
    fdqryTB_ECF: TFDQuery;
    fdqryTB_ECFECF_EMPRESA: TIntegerField;
    fdqryTB_ECFECF_ID: TIntegerField;
    fdqryTB_ECFECF_DESCRICAO: TStringField;
    fdqryTB_ECFECF_NUMERO_SERIE: TStringField;
    fdqryTB_ECFECF_MODELO: TIntegerField;
    fdqryTB_ECFECF_PORTA: TStringField;
    fdqryTB_ECFECF_VELOCIDADE: TIntegerField;
    fdqryTB_ECFECF_TIME_OUT: TIntegerField;
    fdqryTB_ECFECF_INTERVALO: TIntegerField;
    fdqryTB_ECFECF_MD5: TStringField;
    fdqryTB_ECFECF_MODELO_COMERCIAL: TStringField;
    fdqryTB_ECFECF_MARCA: TStringField;
    fdqryTB_ECFECF_NUMERO_CX: TStringField;
    fdqryTB_ECFECF_STATUS: TStringField;
    fdqryTB_ECFECF_DATA_CADASTRO: TDateField;
    fdqryTB_ECFECF_SOFT_HOUSE: TIntegerField;
    fdqryTB_ECFECF_CODIGO_CONSUMIDOR: TIntegerField;
    fdqryTB_ECFECF_MENSAGEM_CUPOM: TStringField;
    fdqryTB_ECFECF_QTDE_MAX_INTEIRO: TIntegerField;
    fdqryTB_ECFECF_QTDE_MAX_FRACIONADO: TBCDField;
    fdqryTB_ECFECF_IMPRIMIR_VENDEDOR: TStringField;
    fdqryTB_ECFECF_VENDER_ESTOQUE_NEGATIVO: TStringField;
    fdqryTB_ECFECF_IMPRIMIR_DEBITO: TStringField;
    fdqryTB_ECFECF_PEDIR_LIBERACAO: TStringField;
    fdqryTB_ECFECF_LANCAR_CHEQUE: TStringField;
    fdqryTB_ECFECF_BAL_MONITORAR: TStringField;
    fdqryTB_ECFECF_BAL_MODELO: TIntegerField;
    fdqryTB_ECFECF_BAL_PORTA: TStringField;
    fdqryTB_ECFECF_BAL_VELOCIDADE: TStringField;
    fdqryTB_ECFECF_BAL_DATA: TStringField;
    fdqryTB_ECFECF_BAL_PARITY: TIntegerField;
    fdqryTB_ECFECF_BAL_STOP: TIntegerField;
    fdqryTB_ECFECF_BAL_HANDSHAKE: TIntegerField;
    fdqryTB_ECFECF_BAL_TIME_OUT: TIntegerField;
    fdqryTB_ECFECF_BAL_CODIGO: TIntegerField;
    fdqryTB_ECFECF_BAL_INICIO: TIntegerField;
    fdqryTB_ECFECF_BAL_TAMANHO: TIntegerField;
    fdqryTB_ECFECF_LIBERAR_PARCELA: TStringField;
    fdqryTB_ECFECF_MODELO_IMPRESSAO: TStringField;
    fdqryTB_ECFECF_ORCAMENTO_MODELO: TStringField;
    fdqryTB_ECFECF_ORCAMENTO_IMP_BOBINA: TStringField;
    fdqryTB_ECFECF_ORCAMENTO_PORTA: TStringField;
    fdqryTB_ECFECF_ORCAMENTO_BAUD: TStringField;
    fdqryTB_ECFECF_ORCAMENTO_PORTA_REDE: TStringField;
    fdqryTB_ECFECF_ORCAMENTO_IMP_REDE: TStringField;
    fdqryTB_ECFECF_ORCAMENTO_MOSTRAR_PREVIEW: TStringField;
    fdqryTB_ECFECF_ORCAMENTO_MOSTRAR_IMP: TStringField;
    fdqryTB_ECFECF_SOLICITA_TIPO_MOVIMENTO: TStringField;
    fdqryTB_ECFECF_PERMITIR_ALTERAR_PRECO: TStringField;
    fdqryTB_ECFECF_INFORMAR_COMISSIONADO: TStringField;
    fdqryTB_ECFECF_ORDEM_IMPRESSAO: TStringField;
    fdqryTB_ECFECF_ARQUIVO_IMPRESSAO: TStringField;
    fdqryTB_ECFECF_ARQUIVO_PROMISSORIA: TStringField;
    fdqryTB_ECFECF_IMPRIMIR_AO_GRAVAR: TStringField;
    fdqryTB_ECFECF_ARQUIVO_SAN_SUP: TStringField;
    fdqryTB_ECFECF_IMPRIMIR_NOME_EMPRESA: TStringField;
    fdqryTB_ECFECF_ORCAMENTO_VENDA_CONTINUA: TStringField;
    fdqryTB_ECFECF_ORCAMENTO_TIPO_FOLHA: TIntegerField;
    fdqryTB_ECFECF_TIPO_PROMISSORIA: TStringField;
    fdqryTB_ECFECF_DESC_PADRAO_TIPO: TStringField;
    fdqryTB_ECFECF_DESC_PADRAO_VALOR: TBCDField;
    fdqryTB_ECFECF_ALTERAR_DESCONTO: TStringField;
    fdqryTB_ECFECF_RESTAURANTE: TStringField;
    fdqryTB_ECFECF_TEMPO_ATUALIZACAO: TIntegerField;
    fdqryTB_ECFECF_FECHAR_FORMA_CLIENTE: TStringField;
    fdqryTB_ECFECF_GERAR_MOVIMENTACAO_ITEM: TStringField;
    fdqryTB_ECFECF_BAL_BUSCA_PESO: TStringField;
    fdqryTB_ECFECF_TEMPO_CONSUMINDO: TIntegerField;
    fdqryTB_ECFECF_TEMPO_PERDIDA: TIntegerField;
    fdqryTB_ECFECF_CONTROLAR_CARTAO_CREDITO: TStringField;
    fdqryTB_ECFECF_CONTROLA_COMANDA: TStringField;
    fdqryTB_ECFECF_CAMINHO_IMAGENS: TStringField;
    fdqryTB_ECFECF_COMIDA_KG: TIntegerField;
    fdqryTB_ECFECF_LIBERAR_PENDENCIA_FIN: TStringField;
    fdqryTB_ECFECF_DELIVERY: TStringField;
    fdqryTB_ECFECF_BINA: TStringField;
    fdqryTB_ECFECF_CAMINHO_BINA: TStringField;
    fdqryTB_ECFECF_CODIGO_ENTREGADOR: TIntegerField;
    fdqryTB_ECFECF_CODIGO_TX_ENTREGA: TIntegerField;
    fdqryTB_ECFECF_TP_ENTREGA: TStringField;
    fdqryTB_ECFECF_CONTROLA_MESA: TStringField;
    fdqryTB_ECFECF_PRE_VENDA: TStringField;
    fdqryTB_ECFECF_NFCE_SERIE: TIntegerField;
    fdqryTB_ECFECF_NFCE_EMITIR_CARTAO: TStringField;
    fdqryTB_ECFECF_PRECO_PADRAO: TStringField;
    fdqryTB_ECFECF_MOSTRAR_QUAL_ESTOQUE: TStringField;
    fdqryTB_ECFECF_FC_CX_IMPORTADO: TStringField;
    fdqryTB_ECFECF_FC_CX_POR_DATA: TStringField;
    fdqryTB_ECFECF_QUAL_ESTOQUE_BAIXAR: TStringField;
    fdqryTB_ECFECF_CAIXA: TIntegerField;
    fdqryTB_BORDERO_RECBDR_REC_PLANO_CONTAS_DINHEIRO: TIntegerField;
    fdqryTB_BORDERO_RECBDR_REC_PLANO_CONTAS_CHEQUE: TIntegerField;
    fdqryTB_BORDERO_RECBDR_REC_PLANO_CONTAS_TRANSF: TIntegerField;
    fdqryTB_BORDERO_RECBDR_REC_PLANO_CONTAS_CARTAO: TIntegerField;
    fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO_DEB: TBCDField;
    fdqryTB_BORDERO_RECBDR_REC_PLANO_CONTAS_CARTAO_DEB: TIntegerField;
    fdqryItensReciboPagamentoVDR_RSOCIAL_NOME: TStringField;
    fdqryBORDERO_RECEBIMENTO_CONFIGBRC_VENCIMENTO: TIntegerField;
    frxdbdtstREL_BORDERO_REC: TfrxDBDataset;
    frxdbdtstREL_BORDERO_REC_ITEM: TfrxDBDataset;
    frxdbdtstREL_BORDERO_REC_CHEQUE: TfrxDBDataset;
    frxrprtREL_BORDERO_REC: TfrxReport;
    fdqryREL_BORDERO_REC_CHEQUECHR_EMPRESA: TIntegerField;
    fdqryREL_BORDERO_REC_CHEQUECHR_ID: TIntegerField;
    fdqryREL_BORDERO_REC_CHEQUECHR_STATUS: TStringField;
    fdqryREL_BORDERO_REC_CHEQUECHR_SITUACAO: TStringField;
    fdqryREL_BORDERO_REC_CHEQUECHR_SITUACAO_1: TStringField;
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
    fdqryREL_BORDERO_REC_CHEQUEEMT_RSOCIAL_NOME: TStringField;
    fdqryBORDERO_RECEBIMENTO_CONFIGBRC_IMPRIMIR_PRINT_MODE: TStringField;
    fdqryBORDERO_RECEBIMENTO_CONFIGBRC_DESCRICAO_RESTANTE: TStringField;
    fdqryBORDERO_RECEBIMENTO_CONFIGBRC_LOCAL_PLANO_CONTAS: TStringField;
    fdqrySEL_RECEBIMENTOSREC_CLIENTE: TIntegerField;
    fdqrySEL_RECEBIMENTOSCLI_RSOCIAL_NOME: TStringField;
    fdqryREL_BORDERO_REC_ITEMREC_CLIENTE: TIntegerField;
    fdqryREL_BORDERO_REC_ITEMCLI_RSOCIAL_NOME: TStringField;
    fdqryLISTA_BORDERO_REC_ITEMREC_VENC_ORIGINAL: TDateField;
    fdqryLISTA_BORDERO_REC_ITEMVALOR_DOC_ABERTO: TBCDField;
    fdqryLISTA_BORDERO_REC_ITEMVALOR_DOC_TOTAL: TBCDField;
    fdqrySEL_RECEBIMENTOSVALOR_DOC_ABERTO: TBCDField;
    fdqrySEL_RECEBIMENTOSVALOR_DOC_TOTAL: TBCDField;
    fdqryLISTA_BORDERO_REC_ITEMCLI_RSOCIAL_NOME: TStringField;
    fdqryLISTA_CONTA_BANCARIA_MOVCBCM_TIPO_OPERACAO: TStringField;
    fdqryREL_BORDERO_RECBDR_VALOR_PIX: TBCDField;
    fdqryREL_BORDERO_RECBDR_VALOR_TED: TBCDField;
    fdqryLISTA_BORDERO_RECBDR_VALOR_PIX: TBCDField;
    fdqryLISTA_BORDERO_RECBDR_VALOR_TED: TBCDField;
    fdqryLISTA_BORDERO_REC_ITEMFC_VALOR_DOCUMENTO: TCurrencyField;
    fdqryLISTA_BORDERO_REC_ITEMFC_VALOR_ABERTO: TCurrencyField;
    fdqrySEL_RECEBIMENTOSFC_REC_VALOR: TCurrencyField;
    fdqrySEL_RECEBIMENTOSFC_VALOR_DOCUMENTO: TCurrencyField;
    fdqrySEL_RECEBIMENTOSFC_VALOR_ABERTO: TCurrencyField;
    fdqryLISTA_BORDERO_REC_ITEMREC_ABERTO: TStringField;
    fdqrySEL_RECEBIMENTOSCLI_DIAS_CARENCIA: TIntegerField;
    fdqryItensReciboPagamentoREC_DT_EMISSAO: TDateField;
    fdqryItensReciboPagamentoREC_DT_VENCIMENTO: TDateField;
    dsLISTA_RECIBO_ITENS: TDataSource;
    fdqryREL_BORDERO_REC_ITEMREC_ID_ORIGEM: TIntegerField;
    fdqrySEL_RECEBIMENTOSVDR_FANTASIA_APELIDO: TStringField;
    fdqrySEL_RECEBIMENTOSREC_VENDEDOR: TIntegerField;
    fdqryLISTA_BORDERO_REC_ITEMREC_VENDEDOR: TIntegerField;
    fdqryLISTA_BORDERO_REC_ITEMVDR_FANTASIA_APELIDO: TStringField;
    fdqryTB_BORDERO_RECBDR_FECHAMENTO: TIntegerField;
    fdqryTB_BORDERO_RECBDR_ECF_FECHAMENTO: TIntegerField;
    fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_PIX: TBCDField;
    fdqryLISTA_BORDERO_RECBDR_VALOR_RECEBIDO_PIX: TBCDField;
    fdqryReciboPagamentoTIPO_PAGAMENTO: TStringField;
    fdqryReciboPagamentoVALOR: TBCDField;
    procedure fdqryTB_BORDERO_RECCalcFields(DataSet: TDataSet);
    procedure fdqryLISTA_BORDERO_REC_ITEMCalcFields(DataSet: TDataSet);
    procedure printNewPage(Sender: TObject; Pagina: Integer);
    procedure fdqrySEL_RECEBIMENTOSCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMBorderoRecebimento: TDMBorderoRecebimento;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UClassGlobal;

{$R *.dfm}

procedure TDMBorderoRecebimento.fdqryLISTA_BORDERO_REC_ITEMCalcFields(
  DataSet: TDataSet);
begin
  if (fdqryBORDERO_RECEBIMENTO_CONFIGBRC_TIPO_RECEBIMENTO.AsString = 'N') then
  begin
    if (fdqryLISTA_BORDERO_REC_ITEMREC_COBRAR_JUROS.AsString = 'S') then
    begin
      if (fdqryLISTA_BORDERO_REC_ITEMREC_STATUS.AsString = 'BX') or (fdqryLISTA_BORDERO_REC_ITEMREC_STATUS.AsString = 'PB') then
      begin

        if (fdqryLISTA_BORDERO_REC_ITEMREC_ABERTO.AsString = 'S') then
        begin
          fdqryLISTA_BORDERO_REC_ITEMFC_VALOR_DOCUMENTO.AsFloat := fdqryLISTA_BORDERO_REC_ITEMVALOR_DOC_ABERTO.AsFloat;
          fdqryLISTA_BORDERO_REC_ITEMFC_VALOR_TOTAL.AsFloat := fdqryLISTA_BORDERO_REC_ITEMVALOR_DOC_TOTAL.AsFloat;
          fdqryLISTA_BORDERO_REC_ITEMFC_VALOR_ABERTO.AsFloat := fdqryLISTA_BORDERO_REC_ITEMVALOR_DOC_TOTAL.AsFloat;
        end
        else
        begin
          fdqryLISTA_BORDERO_REC_ITEMFC_VALOR_ABERTO.AsFloat := fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_ABERTO.AsFloat;
          fdqryLISTA_BORDERO_REC_ITEMFC_VALOR_DOCUMENTO.AsFloat := fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_ABERTO.AsFloat -
                                                                   fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_JUROS.AsFloat ;
          fdqryLISTA_BORDERO_REC_ITEMFC_VALOR_TOTAL.AsFloat := fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_ABERTO.AsFloat;
        end;
      end
      else
      begin
        fdqryLISTA_BORDERO_REC_ITEMFC_VALOR_DOCUMENTO.AsFloat := fdqryLISTA_BORDERO_REC_ITEMVALOR_DOC_ABERTO.AsFloat;
        fdqryLISTA_BORDERO_REC_ITEMFC_VALOR_TOTAL.AsFloat := fdqryLISTA_BORDERO_REC_ITEMVALOR_DOC_TOTAL.AsFloat;
        fdqryLISTA_BORDERO_REC_ITEMFC_VALOR_ABERTO.AsFloat := fdqryLISTA_BORDERO_REC_ITEMVALOR_DOC_TOTAL.AsFloat;
      end;
    end
    else
    begin
      if (fdqryLISTA_BORDERO_REC_ITEMREC_STATUS.AsString = 'BX') or (fdqryLISTA_BORDERO_REC_ITEMREC_STATUS.AsString = 'PB') then
      begin
        fdqryLISTA_BORDERO_REC_ITEMFC_VALOR_ABERTO.AsFloat := fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_ABERTO.AsFloat;
        fdqryLISTA_BORDERO_REC_ITEMFC_VALOR_DOCUMENTO.AsFloat := fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_ABERTO.AsFloat;
        fdqryLISTA_BORDERO_REC_ITEMFC_VALOR_TOTAL.AsFloat := fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_ABERTO.AsFloat;
      end
      else
      begin
        fdqryLISTA_BORDERO_REC_ITEMFC_VALOR_ABERTO.AsFloat := fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_ABERTO.AsFloat;
        fdqryLISTA_BORDERO_REC_ITEMFC_VALOR_DOCUMENTO.AsFloat := fdqryLISTA_BORDERO_REC_ITEMVALOR_DOC_ABERTO.AsFloat;
        fdqryLISTA_BORDERO_REC_ITEMFC_VALOR_TOTAL.AsFloat := fdqryLISTA_BORDERO_REC_ITEMVALOR_DOC_TOTAL.AsFloat;
      end;
    end;
  end
  else
  begin
    if (fdqryLISTA_BORDERO_REC_ITEMREC_COBRAR_JUROS.AsString = 'S') then
    begin
      fdqryLISTA_BORDERO_REC_ITEMFC_VALOR_ABERTO.AsFloat := fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_ABERTO.AsFloat;
      fdqryLISTA_BORDERO_REC_ITEMFC_VALOR_DOCUMENTO.AsFloat := fdqryLISTA_BORDERO_REC_ITEMVALOR_DOCUMENTO.AsFloat;
      fdqryLISTA_BORDERO_REC_ITEMFC_VALOR_TOTAL.AsFloat := (fdqryLISTA_BORDERO_REC_ITEMVALOR_DOCUMENTO.AsFloat
                                                          - fdqryLISTA_BORDERO_REC_ITEMREC_VALOR_DESCONTO.AsFloat
                                                          + fdqryLISTA_BORDERO_REC_ITEMREC_VALOR_ACRESCIMO.AsFloat
                                                          + fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_JUROS.AsFloat
                                                          + fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_MULTA.AsFloat);
    end
    else
    begin
      fdqryLISTA_BORDERO_REC_ITEMFC_VALOR_ABERTO.AsFloat := fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_ABERTO.AsFloat;
      fdqryLISTA_BORDERO_REC_ITEMFC_VALOR_DOCUMENTO.AsFloat := fdqryLISTA_BORDERO_REC_ITEMVALOR_DOCUMENTO.AsFloat;
      fdqryLISTA_BORDERO_REC_ITEMFC_VALOR_TOTAL.AsFloat   := fdqryLISTA_BORDERO_REC_ITEMVALOR_DOCUMENTO.AsFloat
                                                           - fdqryLISTA_BORDERO_REC_ITEMREC_VALOR_DESCONTO.AsFloat
                                                           + fdqryLISTA_BORDERO_REC_ITEMREC_VALOR_ACRESCIMO.AsFloat
                                                           + fdqryLISTA_BORDERO_REC_ITEMREC_VALOR_JUROS.AsFloat;
    end;
  end;
end;

procedure TDMBorderoRecebimento.fdqrySEL_RECEBIMENTOSCalcFields(DataSet: TDataSet);
begin
  if (fdqrySEL_RECEBIMENTOSREC_COBRAR_JUROS.AsString = 'S') then
  begin
    if (fdqryBORDERO_RECEBIMENTO_CONFIGBRC_TIPO_RECEBIMENTO.AsString = 'N') then
    begin
      fdqrySEL_RECEBIMENTOSFC_REC_VALOR.AsFloat  := fdqrySEL_RECEBIMENTOSVALOR_DOC_ABERTO.AsFloat;
      fdqrySEL_RECEBIMENTOSFC_VALOR_DOCUMENTO.AsFloat  := fdqrySEL_RECEBIMENTOSVALOR_DOC_TOTAL.AsFloat;
      fdqrySEL_RECEBIMENTOSFC_VALOR_ABERTO.AsFloat     := fdqrySEL_RECEBIMENTOSVALOR_DOC_TOTAL.AsFloat;
    end
    else
    begin
      fdqrySEL_RECEBIMENTOSFC_REC_VALOR.AsFloat  := fdqrySEL_RECEBIMENTOSREC_VALOR.AsFloat;
      fdqrySEL_RECEBIMENTOSFC_VALOR_DOCUMENTO.AsFloat  := fdqrySEL_RECEBIMENTOSVALOR_ABERTO.AsFloat;
      fdqrySEL_RECEBIMENTOSFC_VALOR_ABERTO.AsFloat     := fdqrySEL_RECEBIMENTOSVALOR_ABERTO.AsFloat;
    end;
  end
  else
  begin
    if (fdqryBORDERO_RECEBIMENTO_CONFIGBRC_TIPO_RECEBIMENTO.AsString = 'N') then
    begin
      fdqrySEL_RECEBIMENTOSFC_REC_VALOR.AsFloat  := fdqrySEL_RECEBIMENTOSVALOR_DOC_ABERTO.AsFloat;
      fdqrySEL_RECEBIMENTOSFC_VALOR_DOCUMENTO.AsFloat  := fdqrySEL_RECEBIMENTOSVALOR_DOC_ABERTO.AsFloat;
      fdqrySEL_RECEBIMENTOSFC_VALOR_ABERTO.AsFloat     := fdqrySEL_RECEBIMENTOSVALOR_DOC_ABERTO.AsFloat;
    end
    else
    begin
      fdqrySEL_RECEBIMENTOSFC_REC_VALOR.AsFloat  := fdqrySEL_RECEBIMENTOSVALOR_DOCUMENTO.AsFloat;
      fdqrySEL_RECEBIMENTOSFC_VALOR_DOCUMENTO.AsFloat     := fdqrySEL_RECEBIMENTOSVALOR_ABERTO.AsFloat;
      fdqrySEL_RECEBIMENTOSFC_VALOR_ABERTO.AsFloat     := fdqrySEL_RECEBIMENTOSVALOR_ABERTO.AsFloat;
    end;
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

        fdqryTB_BORDERO_RECFC_VALOR_RECEBIMENTO.AsFloat := fdqryTB_BORDERO_RECFC_VALOR_RECEBIMENTO.AsFloat +
                                                           fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_ABERTO.AsFloat;

        fdqryTB_BORDERO_RECFC_VALOR_MORA_JUROS.AsFloat  := fdqryTB_BORDERO_RECFC_VALOR_MORA_JUROS.AsFloat + fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_ABERTO.AsFloat + fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_MULTA.AsFloat;

        if (fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_RECEBIDO.AsFloat >= 0) then
          fdqryTB_BORDERO_RECFC_VALOR_JUROS_REC.AsFloat   := fdqryTB_BORDERO_RECFC_VALOR_JUROS_REC.AsFloat + fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_RECEBIDO.AsFloat;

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
        //
//        if (fdqryBORDERO_RECEBIMENTO_CONFIGBRC_TIPO_RECEBIMENTO.AsString = 'N') then //continuar
//        begin
//          if (fdqryLISTA_BORDERO_REC_ITEMREC_COBRAR_JUROS.AsString = 'S') then
//          begin
//            fdqryTB_BORDERO_RECFC_VALOR_RECEBIMENTO.AsFloat  := fdqryTB_BORDERO_RECFC_VALOR_RECEBIMENTO.AsFloat +
//                                                                fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_ABERTO.AsFloat;
//          end
//          else
//          begin
//            fdqryTB_BORDERO_RECFC_VALOR_RECEBIMENTO.AsFloat  := fdqryTB_BORDERO_RECFC_VALOR_RECEBIMENTO.AsFloat +
//                                                                fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_ABERTO.AsFloat;
//          end;
//        end
//        else
//        begin
          if (fdqryBORDERO_RECEBIMENTO_CONFIGBRC_TIPO_RECEBIMENTO.AsString = 'N') then //continuar
            fdqryTB_BORDERO_RECFC_VALOR_RECEBIMENTO.AsFloat  := ((fdqryTB_BORDERO_RECFC_VALOR_RECEBIMENTO.AsFloat +
                                                                fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_ABERTO.AsFloat) -
                                                                fdqryLISTA_BORDERO_REC_ITEMREC_VALOR_DESCONTO.AsFloat)
          else
            fdqryTB_BORDERO_RECFC_VALOR_RECEBIMENTO.AsFloat  := fdqryTB_BORDERO_RECFC_VALOR_RECEBIMENTO.AsFloat +
                                                                fdqryLISTA_BORDERO_REC_ITEMBRI_VALOR_ABERTO.AsFloat;

//        end;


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

        // Se o valor Recebido Maior que zero Totaliza Juros Recebidos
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
      fdqryTB_BORDERO_RECFC_VALOR_MOV_BANCARIA.AsCurrency := fdqryTB_BORDERO_RECFC_VALOR_MOV_BANCARIA.AsCurrency +
                                                             fdqryLISTA_CONTA_BANCARIA_MOVCBCM_VALOR.AsCurrency;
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
                                                  fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_PIX.AsFloat +
                                                  fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO.AsFloat;

  fdqryTB_BORDERO_RECFC_TOTAL_RECEBER.AsFloat   := fdqryTB_BORDERO_RECFC_VALOR_RECEBIMENTO.AsFloat;

  fdqryTB_BORDERO_RECFC_TOTAL_DIFERENCA.AsFloat := fdqryTB_BORDERO_RECFC_TOTAL_RECEBIDO.AsFloat -
                                                   fdqryTB_BORDERO_RECFC_TOTAL_RECEBER.AsFloat;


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

