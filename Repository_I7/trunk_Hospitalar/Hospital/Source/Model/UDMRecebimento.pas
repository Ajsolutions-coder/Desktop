unit UDMRecebimento;

interface

uses
  System.Classes, FireDAC.Comp.Client,


  Data.DB, frxClass, frxDBSet, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet;

type
  TDMRecebimento = class(TDataModule)
    fdtrnsRecebimento: TFDTransaction;
    fdqryLISTA_RECEBIMENTO: TFDQuery;
    fdqryTB_RECEBIMENTO: TFDQuery;
    dsLISTA_RECEBIMENTO: TDataSource;
    dsTB_RECEBIMENTO: TDataSource;
    fdqryLISTA_RECEBIMENTOREC_ID: TIntegerField;
    fdqryLISTA_RECEBIMENTOREC_EMPRESA: TIntegerField;
    fdqryLISTA_RECEBIMENTOREC_TIPO: TStringField;
    fdqryLISTA_RECEBIMENTOREC_STATUS: TStringField;
    fdqryLISTA_RECEBIMENTOREC_CLIENTE: TIntegerField;
    fdqryLISTA_RECEBIMENTOREC_DT_EMISSAO: TDateField;
    fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO: TDateField;
    fdqryLISTA_RECEBIMENTOREC_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_RECEBIMENTOREC_DOCUMENTO: TStringField;
    fdqryLISTA_RECEBIMENTOREC_VALOR: TBCDField;
    fdqryLISTA_RECEBIMENTOREC_VALOR_DESCONTO: TBCDField;
    fdqryLISTA_RECEBIMENTOREC_VALOR_ACRESCIMO: TBCDField;
    fdqryLISTA_RECEBIMENTOREC_USUARIO: TIntegerField;
    fdqryLISTA_RECEBIMENTOREC_ABERTO: TStringField;
    fdqryLISTA_RECEBIMENTOREC_SELECIONADO: TStringField;
    fdqryLISTA_RECEBIMENTOCLI_RSOCIAL_NOME: TStringField;
    fdqryLISTA_RECEBIMENTOVALOR_ABERTO: TBCDField;
    fdqryLISTA_RECEBIMENTOVALOR_DOCUMENTO: TBCDField;
    fdqryTB_RECEBIMENTOREC_ID: TIntegerField;
    fdqryTB_RECEBIMENTOREC_EMPRESA: TIntegerField;
    fdqryTB_RECEBIMENTOREC_TIPO: TStringField;
    fdqryTB_RECEBIMENTOREC_STATUS: TStringField;
    fdqryTB_RECEBIMENTOREC_CLIENTE: TIntegerField;
    fdqryTB_RECEBIMENTOREC_DT_EMISSAO: TDateField;
    fdqryTB_RECEBIMENTOREC_DT_VENCIMENTO: TDateField;
    fdqryTB_RECEBIMENTOREC_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_RECEBIMENTOREC_DOCUMENTO: TStringField;
    fdqryTB_RECEBIMENTOVALOR_ABERTO: TBCDField;
    fdqryTB_RECEBIMENTOREC_VALOR: TBCDField;
    fdqryTB_RECEBIMENTOREC_VALOR_DESCONTO: TBCDField;
    fdqryTB_RECEBIMENTOREC_VALOR_ACRESCIMO: TBCDField;
    fdqryTB_RECEBIMENTOREC_USUARIO: TIntegerField;
    fdqryTB_RECEBIMENTOREC_ABERTO: TStringField;
    fdqryTB_RECEBIMENTOREC_SELECIONADO: TStringField;
    fdqryLISTA_RECEBIMENTOREC_OBSERVACAO: TBlobField;
    fdqryTB_RECEBIMENTOREC_OBSERVACAO: TBlobField;
    fdqryLISTA_RECEBIMENTOREC_ORIGEM: TStringField;
    fdqryLISTA_RECEBIMENTOREC_ID_ORIGEM: TIntegerField;
    fdqryTB_RECEBIMENTOREC_ORIGEM: TStringField;
    fdqryTB_RECEBIMENTOREC_ID_ORIGEM: TIntegerField;
    fdqryLISTA_REC_ITEM: TFDQuery;
    dsLISTA_REC_ITEM: TDataSource;
    fdqryLISTA_REC_ITEMRIT_EMPRESA: TIntegerField;
    fdqryLISTA_REC_ITEMRIT_RECEBIMENTO: TIntegerField;
    fdqryLISTA_REC_ITEMRIT_SEQUENCIAL: TIntegerField;
    fdqryLISTA_REC_ITEMRIT_ACAO: TStringField;
    fdqryLISTA_REC_ITEMRIT_DT_ACAO: TDateField;
    fdqryLISTA_REC_ITEMRIT_VALOR: TBCDField;
    fdqryLISTA_REC_ITEMRIT_HISTORICO: TStringField;
    fdqryLISTA_REC_ITEMRIT_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_REC_ITEMRIT_ORIGEM_MOVIMENTO: TStringField;
    fdqryLISTA_REC_ITEMRIT_ORIGEM_NUMERO: TIntegerField;
    fdqryLISTA_REC_ITEMRIT_USUARIO: TIntegerField;
    fdqryLISTA_REC_ITEMUSU_NOME: TStringField;
    fdqryLISTA_REC_ITEMUSU_ID: TIntegerField;
    fdqryTB_RECEBIMENTOFC_VALOR_TOTAL: TFloatField;
    fdqryTB_RECEBIMENTOVALOR_DOCUMENTO: TBCDField;
    fdqryTB_RECEBIMENTOREC_VALOR_DESC_CARTAO: TBCDField;
    fdqryTB_RECEBIMENTOREC_SISTEMA: TStringField;
    fdqryTB_RECEBIMENTOREC_PAGO_CARTAO: TStringField;
    fdqryLISTA_REC_ITEMRIT_ESPECIE_MOEDA: TStringField;
    fdqryRel_Contas_Receber_Sintetico: TFDQuery;
    fdqryRel_Contas_Receber_SinteticoCLI_ID: TIntegerField;
    fdqryRel_Contas_Receber_SinteticoCLI_RSOCIAL_NOME: TStringField;
    fdqryRel_Contas_Receber_SinteticoVALOR_DOCUMENTO: TBCDField;
    fdqryRel_Contas_Receber_SinteticoVALOR_ABERTO: TBCDField;
    fdqryRel_Contas_Receber_SinteticoVALOR_PAGO: TBCDField;
    fdqryRel_Contas_Receber_Analitico_RDPrint: TFDQuery;
    fdqryTB_RECEBIMENTOREC_BOLETO: TStringField;
    fdqryRel_Cx_Sintetico: TFDQuery;
    fdqryRel_Cx_Analitico: TFDQuery;
    fdqryRel_Cx_SinteticoVALOR: TBCDField;
    frxdbdtstRel_Cx_Analitico: TfrxDBDataset;
    frxdbdtstRel_Cx_Sintetico: TfrxDBDataset;
    frxrprtRel_Cx_Sintetico: TfrxReport;
    frxrprtRel_Cx_Analitico: TfrxReport;
    fdqryRel_Cx_SinteticoRIT_ESPECIE_MOEDA: TStringField;
    fdqryRel_Cx_SinteticoRIT_DT_ACAO: TDateField;
    fdqryRel_Cx_AnaliticoRIT_DT_ACAO: TDateField;
    fdqryRel_Cx_AnaliticoRIT_ESPECIE_MOEDA: TStringField;
    fdqryRel_Cx_AnaliticoRIT_VALOR: TBCDField;
    fdqryRel_Cx_AnaliticoCLI_RSOCIAL_NOME: TStringField;
    fdqryRel_Cx_AnaliticoEST_SIGLA: TStringField;
    fdqryRel_Cx_AnaliticoCID_NOME: TStringField;
    fdqryTB_RECEBIMENTOREC_VENDA: TIntegerField;
    fdqryRel_Cx_AnaliticoREC_CLIENTE: TIntegerField;
    frxdbdtstRel_Contas_Receber_Sintetico: TfrxDBDataset;
    frxdbdtstRel_Contas_Receber_Analitico: TfrxDBDataset;
    frxrprtRel_Contas_Receber_Sintetico: TfrxReport;
    frxrprtRel_Contas_Receber_Analitico: TfrxReport;
    fdqryRel_Contas_Receber_Analitico: TFDQuery;
    fdqryRel_Contas_Receber_Analitico_RDPrintREC_ID: TIntegerField;
    fdqryRel_Contas_Receber_Analitico_RDPrintREC_TIPO: TStringField;
    fdqryRel_Contas_Receber_Analitico_RDPrintREC_STATUS: TStringField;
    fdqryRel_Contas_Receber_Analitico_RDPrintREC_DOCUMENTO: TStringField;
    fdqryRel_Contas_Receber_Analitico_RDPrintREC_DT_EMISSAO: TDateField;
    fdqryRel_Contas_Receber_Analitico_RDPrintREC_DT_VENCIMENTO: TDateField;
    bcdfldRel_Contas_Receber_Analitico_RDPrintVALOR_DOCUMENTO: TBCDField;
    fdqryRel_Contas_Receber_Analitico_RDPrintVALOR_ABERTO: TBCDField;
    fdqryRel_Contas_Receber_Analitico_RDPrintVALOR_PAGO: TBCDField;
    fdqryLISTA_RECEBIMENTOREC_PLANO_CONTAS: TIntegerField;
    fdqryTB_RECEBIMENTOREC_PLANO_CONTAS: TIntegerField;
    fdqryTB_RECEBIMENTOREC_CAIXA: TIntegerField;
    fdqryTB_RECEBIMENTOREC_NOSSO_NUMERO: TIntegerField;
    fdqryLISTA_RECEBIMENTOREC_NOSSO_NUMERO: TIntegerField;
    fdqryTB_RECEBIMENTOREC_VALOR_JUROS: TBCDField;
    fdqryTB_RECEBIMENTOREC_JUROS: TBCDField;
    fdqryTB_RECEBIMENTOREC_DIAS_ATRASO: TIntegerField;
    fdqryTB_RECEBIMENTOREC_COBRAR_JUROS: TStringField;
    fdqryLISTA_RECEBIMENTODATA_ULT_REC: TDateField;
    fdqryLISTA_RECEBIMENTOREC_JUROS: TBCDField;
    fdqryLISTA_RECEBIMENTOFC_VALOR_TOTAL: TCurrencyField;
    fdqryLISTA_RECEBIMENTOREC_COBRAR_JUROS: TStringField;
    fdqryLISTA_RECEBIMENTOREC_VALOR_JUROS: TBCDField;
    fdqryLISTA_RECEBIMENTOFC_DIAS_ATRASO: TIntegerField;
    fdqryLISTA_RECEBIMENTOFC_VALOR_ABERTO: TCurrencyField;
    fdqryTB_RECEBIMENTOFC_VALOR_ABERTO: TCurrencyField;
    fdqryTB_RECEBIMENTOFC_DIAS_ATRASO: TIntegerField;
    fdqryTB_RECEBIMENTOVALOR_JUROS: TBCDField;
    fdqryLISTA_RECEBIMENTOJUROS_ABERTO: TBCDField;
    fdqryLISTA_RECEBIMENTOJUROS_TOTAL: TBCDField;
    fdqryLISTA_REC_ITEMRIT_CAIXA: TIntegerField;
    fdqryLISTA_REC_ITEMCAX_DESCRICAO: TStringField;
    fdqryTB_RECEBIMENTOREC_VALOR_MULTA: TBCDField;
    fdqryTB_RECEBIMENTOREC_MULTA: TBCDField;
    fdqryLISTA_RECEBIMENTOREC_VALOR_MULTA: TBCDField;
    fdqryLISTA_RECEBIMENTOREC_MULTA: TBCDField;
    fdqryTB_RECEBIMENTOFC_VALOR_MULTA: TCurrencyField;
    fdqryLISTA_RECEBIMENTOREC_PERC_COMISSAO: TBCDField;
    fdqryLISTA_RECEBIMENTOREC_VALOR_COMISSAO: TBCDField;
    fdqryLISTA_RECEBIMENTOREC_VENDEDOR: TIntegerField;
    fdqryLISTA_RECEBIMENTOVDR_RSOCIAL_NOME: TStringField;
    fdqryTB_RECEBIMENTOREC_PERC_COMISSAO: TBCDField;
    fdqryTB_RECEBIMENTOREC_VALOR_COMISSAO: TBCDField;
    fdqryTB_RECEBIMENTOREC_VENDEDOR: TIntegerField;
    frxrprtRel_Contas_Rec_Analitico_quebra: TfrxReport;
    fdqryRel_Contas_Receber_AnaliticoCLI_ID: TIntegerField;
    fdqryRel_Contas_Receber_AnaliticoCLI_RSOCIAL_NOME: TStringField;
    fdqryRel_Contas_Receber_AnaliticoREG_DESCRICAO: TStringField;
    fdqryRel_Contas_Receber_AnaliticoVDR_FANTASIA_APELIDO: TStringField;
    fdqryRel_Contas_Receber_AnaliticoREC_ID: TIntegerField;
    fdqryRel_Contas_Receber_AnaliticoREC_TIPO: TStringField;
    fdqryRel_Contas_Receber_AnaliticoREC_STATUS: TStringField;
    fdqryRel_Contas_Receber_AnaliticoREC_DOCUMENTO: TStringField;
    fdqryRel_Contas_Receber_AnaliticoREC_DT_EMISSAO: TDateField;
    fdqryRel_Contas_Receber_AnaliticoREC_DT_VENCIMENTO: TDateField;
    fdqryRel_Contas_Receber_AnaliticoVALOR_DOCUMENTO: TBCDField;
    fdqryRel_Contas_Receber_AnaliticoVALOR_ABERTO: TBCDField;
    fdqryRel_Contas_Receber_AnaliticoVALOR_PAGO: TBCDField;
    frxrprtRel_Contas_Receber_Sintetico_Quebra: TfrxReport;
    fdqryRel_Contas_Receber_SinteticoREG_DESCRICAO: TStringField;
    fdqryRel_Contas_Receber_SinteticoVDR_FANTASIA_APELIDO: TStringField;
    fdqryRel_Contas_Receber_SinteticoREC_TIPO_QUEBRA: TStringField;
    fdqryTB_RECEBIMENTOFC_VALOR_COMISSAO: TCurrencyField;
    fdqryTB_RECEBIMENTOREC_VENC_ORIGINAL: TDateField;
    fdqryRel_Cx_Analitico_Forma_Pgto: TFDQuery;
    fdqryRel_Cx_Analitico_Forma_PgtoRIT_ESPECIE_MOEDA: TStringField;
    fdqryRel_Cx_Analitico_Forma_PgtoRIT_VALOR: TBCDField;
    frxdbdtstRel_Cx_Analitico_Forma_Pgto: TfrxDBDataset;
    fdqryRelComissaoSintetico: TFDQuery;
    fdqryRelComissaoAnalitico: TFDQuery;
    fdqryRelComissaoAnaliticoREC_DT_EMISSAO: TDateField;
    fdqryRelComissaoAnaliticoREC_ID: TIntegerField;
    fdqryRelComissaoAnaliticoREC_DT_VENCIMENTO: TDateField;
    fdqryRelComissaoAnaliticoREC_DOCUMENTO: TStringField;
    fdqryRelComissaoAnaliticoREC_VALOR: TBCDField;
    fdqryRelComissaoAnaliticoREC_PERC_COMISSAO: TBCDField;
    fdqryRelComissaoAnaliticoREC_VALOR_COMISSAO: TBCDField;
    fdqryTB_RECEBIMENTOREC_BOLETO_ANTECIPADO: TStringField;
    fdqryRelMensalistaVendedor: TFDQuery;
    fdqryRelMensalistaPreposto: TFDQuery;
    fdqryRelMensalistaPrepostoCLI_ID: TIntegerField;
    fdqryRelMensalistaPrepostoCLI_FANTASIA_APELIDO: TStringField;
    fdqryRelMensalistaPrepostoVALOR_MENSALIDADE: TBCDField;
    fdqryRelMensalistaVendedorCLI_ID: TIntegerField;
    fdqryRelMensalistaVendedorCLI_FANTASIA_APELIDO: TStringField;
    fdqryRelMensalistaVendedorVALOR_COMISSAO: TBCDField;
    fdqryRelMensalistaVendedorVALOR_VENDA: TBCDField;
    fdqryRelMensalistaVendedorVDR_ID: TIntegerField;
    fdqryRelMensalistaVendedorVDR_FANTASIA_APELIDO: TStringField;
    fdqryRelMensalistaPrepostoVALOR_COMISSAO: TBCDField;
    fdqryRel_Contas_Receber_AnaliticoREC_VALOR: TBCDField;
    fdqryRel_Contas_Receber_SinteticoREC_VALOR: TBCDField;
    fdqryTB_RECEBIMENTOREC_CONTA_DEBITO: TIntegerField;
    fdqryTB_RECEBIMENTOREC_CONTA_CREDITO: TIntegerField;
    fdqryLISTA_RECEBIMENTOREC_BOLETO_ANTECIPADO: TStringField;
    fdmPromissorias: TFDMemTable;
    fdqryPromissoriasPRO_EMPRESA: TStringField;
    fdqryPromissoriasPRO_EMPRESA_DADOS: TMemoField;
    fdqryPromissoriasPRO_EMPRESA_CNPJ: TStringField;
    fdqryPromissoriasPRO_EMPRESA_RAZAO: TStringField;
    fdqryPromissoriasPRO_ORDEM: TIntegerField;
    fdqryPromissoriasPRO_DOCUMENTO: TStringField;
    fdqryPromissoriasPRO_NUMERO_VENDA: TStringField;
    fdqryPromissoriasPRO_DT_EMISSAO: TDateField;
    fdqryPromissoriasPRO_DT_VENCIMENTO: TDateField;
    fdqryPromissoriasPRO_VALOR: TCurrencyField;
    fdqryPromissoriasPRO_EXTENSO: TMemoField;
    fdqryPromissoriasPRO_SACADO: TStringField;
    fdqryPromissoriasPRO_CNPJ_CPF_SACADO: TStringField;
    fdqryPromissoriasPRO_END_SACADO: TStringField;
    fdqryPromissoriasPRO_BAI_SACADO: TStringField;
    fdqryPromissoriasPRO_CID_SACADO: TStringField;
    fdqryPromissoriasPRO_EST_SACADO: TStringField;
    fdqryPromissoriasPRO_CEP_SACADO: TStringField;
    fdqryPromissoriasPRO_TEL_SACADO: TStringField;
    fdqryPromissoriasPRO_VENDEDOR: TStringField;
    fdqryIMP_PROMISSORIAS: TFDQuery;
    frxImprimir_Promissoria: TfrxReport;
    frxdbdtstPromissorias: TfrxDBDataset;
    fdqryIMP_PROMISSORIASREC_ID: TIntegerField;
    fdqryIMP_PROMISSORIASREC_EMPRESA: TIntegerField;
    fdqryIMP_PROMISSORIASREC_STATUS: TStringField;
    fdqryIMP_PROMISSORIASREC_CLIENTE: TIntegerField;
    fdqryIMP_PROMISSORIASREC_DT_VENCIMENTO: TDateField;
    fdqryIMP_PROMISSORIASREC_DT_EMISSAO: TDateField;
    fdqryIMP_PROMISSORIASREC_ORIGEM: TStringField;
    fdqryIMP_PROMISSORIASREC_ID_ORIGEM: TIntegerField;
    fdqryIMP_PROMISSORIASREC_DOCUMENTO: TStringField;
    fdqryIMP_PROMISSORIASVALOR_DOCUMENTO: TBCDField;
    fdqryIMP_PROMISSORIASREC_VENDEDOR: TIntegerField;
    fdqryIMP_PROMISSORIASVDR_FANTASIA_APELIDO: TStringField;
    fdqryRelComissaoSinteticoVALOR_COMISSAO: TBCDField;
    fdqryRelComissaoSinteticoMEDIA_COMISSAO: TBCDField;
    fdqryRelComissaoSinteticoVALOR_VENDA: TBCDField;
    fdqryRelComissaoSinteticoVDR_RSOCIAL_NOME: TStringField;
    fdqryRel_Contas_Receber_SinteticoCLI_TELEFONE: TStringField;
    fdqryRel_Contas_Receber_AnaliticoCLI_TELEFONE: TStringField;
    fdqryRel_Contas_Receber_AnaliticoREC_TIPO_QUEBRA: TStringField;
    fdqryLISTA_RECEBIMENTOREC_BOLETO: TStringField;
    fdqryLISTA_RECEBIMENTOREC_DIAS_ATRASO: TIntegerField;
    fdqryTB_RECEBIMENTOREC_FORMA_PAGTO: TIntegerField;
    fdqryLISTA_RECEBIMENTOREC_FORMA_PAGTO: TIntegerField;
    dsDESCARTAR_VALOR: TDataSource;
    fdqryDESCARTAR_VALOR: TFDQuery;
    fdqryDESCARTAR_VALORREC_ID: TIntegerField;
    fdqryDESCARTAR_VALORREC_STATUS: TStringField;
    fdqryDESCARTAR_VALORVALOR_DOCUMENTO: TBCDField;
    fdqryDESCARTAR_VALORVALOR_ABERTO: TBCDField;
    fdqryDESCARTAR_VALORJUROS_ABERTO: TBCDField;
    fdqryDESCARTAR_VALORJUROS_TOTAL: TBCDField;
    fdqryDESCARTAR_VALORREC_VALOR_DESCONTO: TBCDField;
    fdqryDESCARTAR_VALORREC_VALOR_ACRESCIMO: TBCDField;
    fdqryDESCARTAR_VALORREC_VALOR_JUROS: TBCDField;
    fdqryDESCARTAR_VALORREC_VALOR_MULTA: TBCDField;
    fdqryDESCARTAR_VALORREC_ABERTO: TStringField;
    fdqryDESCARTAR_VALORREC_COBRAR_JUROS: TStringField;
    fdqryRel_Cx_AnaliticoVDR_FANTASIA_APELIDO: TStringField;
    fdqryPromissoriasPRO_CEL_SACADO: TStringField;
    fdqryPromissoriasPRO_TRAB_RAZAO: TStringField;
    fdqryPromissoriasPRO_TRAB_COMPLEMENTO: TStringField;
    fdqryPromissoriasPRO_TRAB_ENDERECO: TStringField;
    fdqryPromissoriasPRO_TRAB_NUMERO: TStringField;
    fdqryPromissoriasPRO_TRAB_BAIRRO: TStringField;
    fdqryPromissoriasPRO_TRAB_CIDADE: TStringField;
    fdqryPromissoriasPRO_TRAB_UF: TStringField;
    fdqryPromissoriasPRO_TRAB_CEP: TStringField;
    fdqryPromissoriasPRO_TRAB_TELEFONE: TStringField;
    fdqryPromissoriasPRO_FAX_SACADO: TStringField;
    fdmtbBOLETO_AVULSO: TFDMemTable;
    fdqryBOLETO_AVULSOREC_SEQ: TIntegerField;
    fdqryBOLETO_AVULSOREC_DT_VENCIMENTO: TDateField;
    fdqryBOLETO_AVULSOREC_VALOR: TCurrencyField;
    fdqryBOLETO_AVULSOREC_DIAS: TIntegerField;
    fdqryBOLETO_AVULSOREC_DOCUMENTO: TStringField;
    dsBOLETO_AVULSO: TDataSource;
    fdqryBOLETO_AVULSOREC_CLIENTE: TIntegerField;
    fdqryLISTA_BOLETO_AVULSO: TFDQuery;
    dsLISTA_BOLETO_AVULSO: TDataSource;
    fdqryLISTA_BOLETO_AVULSOREC_ID: TIntegerField;
    fdqryLISTA_BOLETO_AVULSOREC_EMPRESA: TIntegerField;
    fdqryLISTA_BOLETO_AVULSOREC_TIPO: TStringField;
    fdqryLISTA_BOLETO_AVULSOREC_STATUS: TStringField;
    fdqryLISTA_BOLETO_AVULSOREC_CLIENTE: TIntegerField;
    fdqryLISTA_BOLETO_AVULSOREC_DT_EMISSAO: TDateField;
    fdqryLISTA_BOLETO_AVULSOREC_DT_VENCIMENTO: TDateField;
    fdqryLISTA_BOLETO_AVULSOREC_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_BOLETO_AVULSOREC_DOCUMENTO: TStringField;
    fdqryLISTA_BOLETO_AVULSOREC_VALOR: TBCDField;
    fdqryLISTA_BOLETO_AVULSOREC_VALOR_DESCONTO: TBCDField;
    fdqryLISTA_BOLETO_AVULSOREC_VALOR_ACRESCIMO: TBCDField;
    fdqryLISTA_BOLETO_AVULSOREC_USUARIO: TIntegerField;
    fdqryLISTA_BOLETO_AVULSOREC_ABERTO: TStringField;
    fdqryLISTA_BOLETO_AVULSOREC_SELECIONADO: TStringField;
    fdqryLISTA_BOLETO_AVULSOREC_OBSERVACAO: TBlobField;
    fdqryLISTA_BOLETO_AVULSOREC_ORIGEM: TStringField;
    fdqryLISTA_BOLETO_AVULSOREC_ID_ORIGEM: TIntegerField;
    fdqryLISTA_BOLETO_AVULSOREC_SERIE: TStringField;
    fdqryLISTA_BOLETO_AVULSOREC_VALOR_DESC_CARTAO: TBCDField;
    fdqryLISTA_BOLETO_AVULSOREC_PAGO_CARTAO: TStringField;
    fdqryLISTA_BOLETO_AVULSOREC_SISTEMA: TStringField;
    fdqryLISTA_BOLETO_AVULSOREC_BOLETO: TStringField;
    fdqryLISTA_BOLETO_AVULSOREC_VENDA: TIntegerField;
    fdqryLISTA_BOLETO_AVULSOREC_PLANO_CONTAS: TIntegerField;
    fdqryLISTA_BOLETO_AVULSOREC_CAIXA: TIntegerField;
    fdqryLISTA_BOLETO_AVULSOREC_NOSSO_NUMERO: TIntegerField;
    fdqryLISTA_BOLETO_AVULSOREC_VALOR_JUROS: TBCDField;
    fdqryLISTA_BOLETO_AVULSOREC_DIAS_ATRASO: TIntegerField;
    fdqryLISTA_BOLETO_AVULSOREC_COBRAR_JUROS: TStringField;
    fdqryLISTA_BOLETO_AVULSOREC_JUROS: TBCDField;
    fdqryLISTA_BOLETO_AVULSOREC_MULTA: TBCDField;
    fdqryLISTA_BOLETO_AVULSOREC_VALOR_MULTA: TBCDField;
    fdqryLISTA_BOLETO_AVULSOREC_PERC_COMISSAO: TBCDField;
    fdqryLISTA_BOLETO_AVULSOREC_VALOR_COMISSAO: TBCDField;
    fdqryLISTA_BOLETO_AVULSOREC_VENDEDOR: TIntegerField;
    fdqryLISTA_BOLETO_AVULSOREC_VENC_ORIGINAL: TDateField;
    fdqryLISTA_BOLETO_AVULSOREC_BOLETO_ANTECIPADO: TStringField;
    fdqryLISTA_BOLETO_AVULSOREC_CONTA_DEBITO: TIntegerField;
    fdqryLISTA_BOLETO_AVULSOREC_CONTA_CREDITO: TIntegerField;
    fdqryLISTA_BOLETO_AVULSOREC_FORMA_PAGTO: TIntegerField;
    fdqryLISTA_BOLETO_AVULSOREC_DIAS_CARENCIA: TIntegerField;
    fdqryLISTA_BOLETO_AVULSOREC_NOTA_FISCAL: TIntegerField;
    fdqryLISTA_BOLETO_AVULSOREC_ESPECIE_MOEDA: TStringField;
    fdqryTB_RECEBIMENTOREC_PERC_COMISSAO_SUP: TBCDField;
    fdqryTB_RECEBIMENTOREC_VALOR_COMISSAO_SUP: TBCDField;
    fdqryTB_RECEBIMENTOFC_VALOR_COMISSAO_SUP: TCurrencyField;
    fdqryTB_RECEBIMENTOREC_SUPERVISOR: TIntegerField;
    fdqryPromissoriasPRO_COM_SACADO: TStringField;
    fdqryLISTA_RECEBIMENTODADOS_BOLETO: TStringField;
    fdqryRECEBIMENTO_CONFIG: TFDQuery;
    dsRECEBIMENTO_CONFIG: TDataSource;
    fdqryRECEBIMENTO_CONFIGRCO_EMPRESA: TIntegerField;
    fdqryRECEBIMENTO_CONFIGRCO_CAMINHO_REIMPRESSAO: TStringField;
    frxReimpressao: TfrxReport;
    fdqryPromissoriasPRO_VALOR_ABERTO: TCurrencyField;
    fdqryIMP_PROMISSORIASVALOR_ABERTO: TBCDField;
    fdqryIMPRIMIR_RECEBIMENTO: TFDQuery;
    frxdbdtstIMPRIMIR_RECEBIMENTO: TfrxDBDataset;
    frxrIMPRIMIR_RECEBIMENTO: TfrxReport;
    fdqryIMPRIMIR_RECEBIMENTOREC_ID: TIntegerField;
    fdqryIMPRIMIR_RECEBIMENTOREC_ORIGEM: TStringField;
    fdqryIMPRIMIR_RECEBIMENTOREC_TIPO: TStringField;
    fdqryIMPRIMIR_RECEBIMENTOREC_STATUS: TStringField;
    fdqryIMPRIMIR_RECEBIMENTOREC_ID_ORIGEM: TIntegerField;
    fdqryIMPRIMIR_RECEBIMENTOREC_CLIENTE: TIntegerField;
    fdqryIMPRIMIR_RECEBIMENTOREC_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryIMPRIMIR_RECEBIMENTOREC_DT_VENCIMENTO: TDateField;
    fdqryIMPRIMIR_RECEBIMENTOREC_DOCUMENTO: TStringField;
    fdqryIMPRIMIR_RECEBIMENTOREC_NUM_RECIBO: TStringField;
    fdqryIMPRIMIR_RECEBIMENTOPEV_PACIENTE: TStringField;
    fdqryIMPRIMIR_RECEBIMENTOREC_VALOR: TBCDField;
    fdqryIMPRIMIR_RECEBIMENTOTPS_DESCRICAO: TStringField;
    fdqryIMPRIMIR_RECEBIMENTOEMP_FANTASIA: TStringField;
    fdqryIMPRIMIR_RECEBIMENTOEMP_CNPJ: TStringField;
    fdqryTB_RECEBIMENTOREC_PARCELA: TIntegerField;
    fdqryTB_RECEBIMENTOREC_QTDE_PARCELA: TIntegerField;
    fdqryLISTA_RECEBIMENTOBOL_ID: TIntegerField;
    fdqryIMPRIMIR_RECEBIMENTOREC_PAGAMENTO: TStringField;
    fdqryGRAFICO_CARNE: TFDQuery;
    dsGRAFICO_CARNE: TDataSource;
    fdqryGRAFICO_CARNEANO: TSmallintField;
    fdqryGRAFICO_CARNEMES: TSmallintField;
    fdqryGRAFICO_CARNECLIENTES_PAGARAM: TIntegerField;
    fdqryGRAFICO_CARNEMES_EXTENSO: TStringField;
    dsLISTA_REC_ABERTO: TDataSource;
    fdqryLISTA_REC_ABERTO: TFDQuery;
    fdqryLISTA_REC_ABERTOREC_ID: TIntegerField;
    fdqryLISTA_REC_ABERTOREC_EMPRESA: TIntegerField;
    fdqryLISTA_REC_ABERTOREC_TIPO: TStringField;
    fdqryLISTA_REC_ABERTOREC_STATUS: TStringField;
    fdqryLISTA_REC_ABERTOREC_DT_EMISSAO: TDateField;
    fdqryLISTA_REC_ABERTOREC_DT_VENCIMENTO: TDateField;
    fdqryLISTA_REC_ABERTOREC_DOCUMENTO: TStringField;
    fdqryLISTA_REC_ABERTOVALOR_DOCUMENTO: TBCDField;
    fdqryLISTA_REC_ABERTOVALOR_JUROS: TBCDField;
    fdqryLISTA_REC_ABERTOREC_COBRAR_JUROS: TStringField;
    fdqryLISTA_REC_ABERTODIAS_ATRASO: TIntegerField;
    fdqryLISTA_REC_ABERTOFC_VALOR_DOCUMENTO: TCurrencyField;
    fdqryLISTA_REC_ABERTOFC_VALOR_ABERTO: TCurrencyField;
    fdqryLISTA_REC_ABERTOREC_VALOR: TBCDField;
    fdqryLISTA_REC_ABERTOFC_REC_VALOR: TCurrencyField;
    fdqryLISTA_REC_ABERTOREC_SELECIONADO: TStringField;
    fdqryLISTA_REC_ABERTOREC_MULTA: TBCDField;
    fdqryLISTA_REC_ABERTOREC_VALOR_MULTA: TBCDField;
    fdqryLISTA_REC_ABERTOREC_VALOR_DESCONTO: TBCDField;
    fdqryLISTA_REC_ABERTOREC_VALOR_ACRESCIMO: TBCDField;
    fdqryLISTA_REC_ABERTOREC_DIAS_CARENCIA: TIntegerField;
    fdqryLISTA_REC_ABERTOREC_OBSERVACAO: TStringField;
    fdqryLISTA_REC_ABERTOVALOR_TOTAL: TBCDField;
    fdqryLISTA_REC_ABERTOJUROS_ABERTO: TBCDField;
    fdqryLISTA_REC_ABERTOVALOR_DOC_ABERTO: TBCDField;
    fdqryLISTA_REC_ABERTOVALOR_DOC_TOTAL: TBCDField;
    fdqryLISTA_REC_ABERTOVALOR_ABERTO: TBCDField;
    fdqryLISTA_REC_ABERTOREC_CLIENTE: TIntegerField;
    fdqryLISTA_REC_ABERTOREC_NOSSO_NUMERO: TIntegerField;
    dsLISTA_ADESAO: TDataSource;
    fdqryLISTA_ADESAO: TFDQuery;
    fdqryLISTA_ADESAOREC_ID: TIntegerField;
    fdqryLISTA_ADESAOREC_EMPRESA: TIntegerField;
    fdqryLISTA_ADESAOREC_TIPO: TStringField;
    fdqryLISTA_ADESAOREC_STATUS: TStringField;
    fdqryLISTA_ADESAOREC_DT_EMISSAO: TDateField;
    fdqryLISTA_ADESAOREC_DT_VENCIMENTO: TDateField;
    fdqryLISTA_ADESAOREC_DOCUMENTO: TStringField;
    fdqryLISTA_ADESAOVALOR_DOCUMENTO: TBCDField;
    fdqryLISTA_ADESAOVALOR_JUROS: TBCDField;
    fdqryLISTA_ADESAOREC_COBRAR_JUROS: TStringField;
    fdqryLISTA_ADESAODIAS_ATRASO: TIntegerField;
    fdqryLISTA_ADESAOFC_VALOR_DOCUMENTO: TCurrencyField;
    fdqryLISTA_ADESAOFC_VALOR_ABERTO: TCurrencyField;
    fdqryLISTA_ADESAOREC_VALOR: TBCDField;
    fdqryLISTA_ADESAOFC_REC_VALOR: TCurrencyField;
    fdqryLISTA_ADESAOREC_SELECIONADO: TStringField;
    fdqryLISTA_ADESAOREC_MULTA: TBCDField;
    fdqryLISTA_ADESAOREC_VALOR_MULTA: TBCDField;
    fdqryLISTA_ADESAOREC_VALOR_DESCONTO: TBCDField;
    fdqryLISTA_ADESAOREC_VALOR_ACRESCIMO: TBCDField;
    fdqryLISTA_ADESAOREC_DIAS_CARENCIA: TIntegerField;
    fdqryLISTA_ADESAOREC_OBSERVACAO: TStringField;
    fdqryLISTA_ADESAOVALOR_TOTAL: TBCDField;
    fdqryLISTA_ADESAOJUROS_ABERTO: TBCDField;
    fdqryLISTA_ADESAOVALOR_DOC_ABERTO: TBCDField;
    fdqryLISTA_ADESAOVALOR_DOC_TOTAL: TBCDField;
    fdqryLISTA_ADESAOVALOR_ABERTO: TBCDField;
    fdqryLISTA_ADESAOREC_CLIENTE: TIntegerField;
    fdqryLISTA_ADESAOREC_NOSSO_NUMERO: TIntegerField;
    procedure fdqryTB_RECEBIMENTOCalcFields(DataSet: TDataSet);
    procedure fdqryLISTA_RECEBIMENTOCalcFields(DataSet: TDataSet);
    procedure fdqryLISTA_REC_ABERTOCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMRecebimento: TDMRecebimento;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UClassGlobal, UDMBase;

{$R *.dfm}

procedure TDMRecebimento.fdqryLISTA_RECEBIMENTOCalcFields(DataSet: TDataSet);
begin
  fdqryLISTA_RECEBIMENTOFC_DIAS_ATRASO.AsInteger := fdqryLISTA_RECEBIMENTOREC_DIAS_ATRASO.AsInteger;


  if (fdqryLISTA_RECEBIMENTOREC_COBRAR_JUROS.AsString = 'S') then
  begin
    fdqryLISTA_RECEBIMENTOFC_VALOR_TOTAL.AsFloat  := (DMRecebimento.fdqryLISTA_RECEBIMENTOVALOR_DOCUMENTO.AsFloat + fdqryLISTA_RECEBIMENTOJUROS_ABERTO.AsFloat);
    fdqryLISTA_RECEBIMENTOFC_VALOR_ABERTO.AsFloat := (DMRecebimento.fdqryLISTA_RECEBIMENTOVALOR_ABERTO.AsFloat);
    if (fdqryLISTA_RECEBIMENTOFC_DIAS_ATRASO.AsCurrency > 0) then
      fdqryLISTA_RECEBIMENTOFC_VALOR_TOTAL.AsFloat  := fdqryLISTA_RECEBIMENTOFC_VALOR_TOTAL.AsFloat + fdqryLISTA_RECEBIMENTOREC_VALOR_MULTA.AsFloat;
  end
  else
  begin
    fdqryLISTA_RECEBIMENTOFC_VALOR_TOTAL.AsFloat  := DMRecebimento.fdqryLISTA_RECEBIMENTOVALOR_DOCUMENTO.AsFloat;
    fdqryLISTA_RECEBIMENTOFC_VALOR_ABERTO.AsFloat := DMRecebimento.fdqryLISTA_RECEBIMENTOVALOR_ABERTO.AsFloat;
  end;



  if (fdqryLISTA_RECEBIMENTOREC_TIPO.AsString = 'CR') then
  begin
    fdqryLISTA_RECEBIMENTOFC_VALOR_TOTAL.AsFloat  := fdqryLISTA_RECEBIMENTOFC_VALOR_TOTAL.AsFloat  * -1;
    fdqryLISTA_RECEBIMENTOFC_VALOR_ABERTO.AsFloat := fdqryLISTA_RECEBIMENTOFC_VALOR_ABERTO.AsFloat * -1;
  end;                
end;

procedure TDMRecebimento.fdqryLISTA_REC_ABERTOCalcFields(DataSet: TDataSet);
begin
 if (fdqryLISTA_REC_ABERTOREC_COBRAR_JUROS.AsString = 'S') then
  begin
    fdqryLISTA_REC_ABERTOFC_VALOR_DOCUMENTO.AsFloat  := fdqryLISTA_REC_ABERTOVALOR_DOCUMENTO.AsFloat + fdqryLISTA_REC_ABERTOVALOR_JUROS.AsFloat;
    fdqryLISTA_REC_ABERTOFC_VALOR_ABERTO.AsFloat     := fdqryLISTA_REC_ABERTOVALOR_ABERTO.AsFloat;
  end
  else
  begin
    fdqryLISTA_REC_ABERTOFC_VALOR_DOCUMENTO.AsFloat  := fdqryLISTA_REC_ABERTOVALOR_DOCUMENTO.AsFloat;
    fdqryLISTA_REC_ABERTOFC_VALOR_ABERTO.AsFloat     := fdqryLISTA_REC_ABERTOVALOR_ABERTO.AsFloat;
  end;


  if (fdqryLISTA_REC_ABERTOREC_TIPO.AsString = 'CR') then
  begin
    fdqryLISTA_REC_ABERTOFC_VALOR_DOCUMENTO.AsFloat  := fdqryLISTA_REC_ABERTOVALOR_DOCUMENTO.AsFloat  * -1;
    fdqryLISTA_REC_ABERTOFC_VALOR_ABERTO.AsFloat := fdqryLISTA_REC_ABERTOVALOR_ABERTO.AsFloat * -1;
  end;
end;

procedure TDMRecebimento.fdqryTB_RECEBIMENTOCalcFields(DataSet: TDataSet);
begin
  fdqryTB_RECEBIMENTOFC_VALOR_TOTAL.AsFloat := (DMRecebimento.fdqryTB_RECEBIMENTOREC_VALOR.AsFloat
                                                + DMRecebimento.fdqryTB_RECEBIMENTOREC_VALOR_ACRESCIMO.AsFloat
                                                + DMRecebimento.fdqryTB_RECEBIMENTOREC_VALOR_JUROS.AsFloat
                                                - DMRecebimento.fdqryTB_RECEBIMENTOREC_VALOR_DESC_CARTAO.AsFloat
                                                - DMRecebimento.fdqryTB_RECEBIMENTOREC_VALOR_DESCONTO.AsFloat);

  fdqryTB_RECEBIMENTOFC_VALOR_MULTA.AsFloat := TGlobal.GetInstance.Arredondar(((DMRecebimento.fdqryTB_RECEBIMENTOREC_VALOR.AsFloat
                                                  + DMRecebimento.fdqryTB_RECEBIMENTOREC_VALOR_ACRESCIMO.AsFloat
                                                  - DMRecebimento.fdqryTB_RECEBIMENTOREC_VALOR_DESC_CARTAO.AsFloat
                                                  - DMRecebimento.fdqryTB_RECEBIMENTOREC_VALOR_DESCONTO.AsFloat)
                                                  * fdqryTB_RECEBIMENTOREC_MULTA.AsFloat / 100), 2);

  fdqryTB_RECEBIMENTOFC_DIAS_ATRASO.AsInteger := fdqryTB_RECEBIMENTOREC_DIAS_ATRASO.AsInteger;

  if (fdqryTB_RECEBIMENTOREC_COBRAR_JUROS.AsString = 'S') and (fdqryTB_RECEBIMENTOFC_DIAS_ATRASO.AsCurrency > 0) then
  begin
    fdqryTB_RECEBIMENTOFC_VALOR_TOTAL.AsFloat := (fdqryTB_RECEBIMENTOFC_VALOR_TOTAL.AsFloat + fdqryTB_RECEBIMENTOVALOR_JUROS.AsFloat + fdqryTB_RECEBIMENTOFC_VALOR_MULTA.AsFloat)
  end
  else
    fdqryTB_RECEBIMENTOFC_VALOR_TOTAL.AsFloat  := fdqryTB_RECEBIMENTOFC_VALOR_TOTAL.AsFloat;

  fdqryTB_RECEBIMENTOFC_VALOR_COMISSAO.AsFloat := TGlobal.GetInstance.Arredondar((DMRecebimento.fdqryTB_RECEBIMENTOREC_VALOR.AsFloat
                                                  * DMRecebimento.fdqryTB_RECEBIMENTOREC_PERC_COMISSAO.AsFloat / 100), 2);

  fdqryTB_RECEBIMENTOFC_VALOR_COMISSAO_SUP.AsFloat := TGlobal.GetInstance.Arredondar((DMRecebimento.fdqryTB_RECEBIMENTOREC_VALOR.AsFloat
                                                      * DMRecebimento.fdqryTB_RECEBIMENTOREC_PERC_COMISSAO_SUP.AsFloat / 100), 2);

end;

end.
