unit UDMOrcamento;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Comp.Client,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, ACBrECF, ACBrBase, ACBrBAL, RDprint, ACBrGAV,
  ACBrPosPrinter, frxClass, frxDBSet, frxExportPDF;

type
  TDMOrcamento = class(TDataModule)
    fdtrnsOrcamento: TFDTransaction;
    fdqryLISTA_ORCAMENTO: TFDQuery;
    fdqryTB_ORCAMENTO: TFDQuery;
    dsLISTA_ORCAMENTO: TDataSource;
    dsTB_ORCAMENTO: TDataSource;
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
    fdqryTB_ORCAMENTOORC_EMPRESA: TIntegerField;
    fdqryTB_ORCAMENTOORC_ID: TIntegerField;
    fdqryTB_ORCAMENTOORC_NR_ITENS: TBCDField;
    fdqryTB_ORCAMENTOORC_DESCONTO_VALOR: TBCDField;
    fdqryTB_ORCAMENTOORC_INDICADOR_DESCONTO: TStringField;
    fdqryTB_ORCAMENTOORC_ACRESCIMO_VALOR: TBCDField;
    fdqryTB_ORCAMENTOORC_INDICADOR_ACRESCIMO: TStringField;
    fdqryTB_ORCAMENTOORC_VALOR_PARCELADO: TBCDField;
    fdqryTB_ORCAMENTOORC_NR_PARCELAS: TIntegerField;
    fdqryTB_ORCAMENTOORC_VALOR_PARCELA: TBCDField;
    fdqryTB_ORCAMENTOORC_OBSERVACAO: TStringField;
    fdqryTB_ORCAMENTOORC_SUB_TOTAL: TBCDField;
    fdqryTB_ORCAMENTOORC_VENDEDOR: TIntegerField;
    fdqryTB_ORCAMENTOORC_DT_EMISSAO: TDateField;
    fdqryTB_ORCAMENTOORC_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_ORCAMENTOORC_VALOR_TOTAL: TBCDField;
    fdqryTB_ORCAMENTOORC_VALOR_TROCO: TBCDField;
    fdqryTB_ORCAMENTOORC_VALOR_PAGO: TBCDField;
    fdqryTB_ORCAMENTOORC_USUARIO: TIntegerField;
    fdqryTB_ORCAMENTOORC_CLIENTE: TIntegerField;
    fdqryLISTA_ORCAMENTOORC_STATUS: TStringField;
    fdqryTB_ORCAMENTOORC_STATUS: TStringField;
    dsLISTA_ORCAMENTO_ITEM: TDataSource;
    fdqryLISTA_ORCAMENTO_ITEM: TFDQuery;
    fdqryLISTA_ORCAMENTO_ITEMORCI_EMPRESA: TIntegerField;
    fdqryLISTA_ORCAMENTO_ITEMORCI_ORCAMENTO: TIntegerField;
    fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL: TIntegerField;
    fdqryLISTA_ORCAMENTO_ITEMORCI_PRODUTO: TIntegerField;
    fdqryLISTA_ORCAMENTO_ITEMORCI_UNIDADE: TStringField;
    fdqryLISTA_ORCAMENTO_ITEMORCI_QUANTIDADE: TFMTBCDField;
    fdqryLISTA_ORCAMENTO_ITEMORCI_VOLUMES: TIntegerField;
    fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_UNITARIO: TBCDField;
    fdqryLISTA_ORCAMENTO_ITEMORCI_SUB_TOTAL: TBCDField;
    fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_TOTAL: TBCDField;
    fdqryLISTA_ORCAMENTO_ITEMORCI_INDICADOR_DESCONTO: TStringField;
    fdqryLISTA_ORCAMENTO_ITEMORCI_INDICADOR_ACRESCIMO: TStringField;
    fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_DESCONTO: TBCDField;
    fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_ACRESCIMO: TBCDField;
    fdqryLISTA_ORCAMENTO_ITEMORCI_TRIBUTACAO: TStringField;
    fdqryLISTA_ORCAMENTO_ITEMORCI_ALIQUOTA: TBCDField;
    fdqryLISTA_ORCAMENTO_ITEMORCI_PRODUTO_DIGITADO: TStringField;
    fdqryLISTA_ORCAMENTO_ITEMORCI_GRADE: TIntegerField;
    fdqryLISTA_ORCAMENTO_ITEMPRD_DESCRICAO: TStringField;
    fdqryTB_ORCAMENTOFC_NR_ITENS: TIntegerField;
    fdqryTB_ORCAMENTOFC_VALOR_TOTAL: TBCDField;
    fdqryPESQUISA_CUPOM_ITEM: TFDQuery;
    fdqryPESQUISA_CUPOM_ITEMCFII_EMPRESA: TIntegerField;
    fdqryPESQUISA_CUPOM_ITEMCFII_ECF: TIntegerField;
    fdqryPESQUISA_CUPOM_ITEMCFII_CUPOM_FISCAL: TIntegerField;
    fdqryPESQUISA_CUPOM_ITEMCFII_SEQUENCIAL: TIntegerField;
    fdqryPESQUISA_CUPOM_ITEMCFII_PRODUTO: TIntegerField;
    fdqryPESQUISA_CUPOM_ITEMCFII_UNIDADE: TStringField;
    fdqryPESQUISA_CUPOM_ITEMCFII_QUANTIDADE: TFMTBCDField;
    fdqryPESQUISA_CUPOM_ITEMCFII_VOLUMES: TIntegerField;
    fdqryPESQUISA_CUPOM_ITEMCFII_VALOR_UNITARIO: TBCDField;
    fdqryPESQUISA_CUPOM_ITEMCFII_SITUACAO: TStringField;
    fdqryPESQUISA_CUPOM_ITEMCFII_SUB_TOTAL: TBCDField;
    fdqryPESQUISA_CUPOM_ITEMCFII_VALOR_TOTAL: TBCDField;
    fdqryPESQUISA_CUPOM_ITEMCFII_INDICADOR_DESCONTO: TStringField;
    fdqryPESQUISA_CUPOM_ITEMCFII_INDICADOR_ACRESCIMO: TStringField;
    fdqryPESQUISA_CUPOM_ITEMCFII_VALOR_DESCONTO: TBCDField;
    fdqryPESQUISA_CUPOM_ITEMCFII_VALOR_ACRESCIMO: TBCDField;
    fdqryPESQUISA_CUPOM_ITEMCFII_TRIBUTACAO: TStringField;
    fdqryPESQUISA_CUPOM_ITEMCFII_ALIQUOTA: TBCDField;
    fdqryPESQUISA_CUPOM_ITEMPRD_DESCRICAO: TStringField;
    fdqryPESQUISA_CUPOM_ITEMCFII_PRODUTO_DIGITADO: TStringField;
    fdqryPESQUISA_PRODUTO: TFDQuery;
    fdqryPESQUISA_PRODUTOPRD_ID: TIntegerField;
    fdqryPESQUISA_PRODUTOPRD_COD_BARRAS: TStringField;
    fdqryPESQUISA_PRODUTOPRD_DESCRICAO: TStringField;
    fdqryPESQUISA_PRODUTOPRD_UN_VENDA: TStringField;
    fdqryPESQUISA_PRODUTOPRD_STATUS: TStringField;
    dsPESQUISA_PRODUTO: TDataSource;
    dsPESQUISA_CUPOM_ITEM: TDataSource;
    fdqryPESQUISA_CLIENTE: TFDQuery;
    fdqryPESQUISA_CLIENTECLI_EMPRESA: TIntegerField;
    fdqryPESQUISA_CLIENTECLI_ID: TIntegerField;
    fdqryPESQUISA_CLIENTECLI_TIPO_PESSOA: TStringField;
    fdqryPESQUISA_CLIENTECLI_RSOCIAL_NOME: TStringField;
    fdqryPESQUISA_CLIENTECLI_FANTASIA_APELIDO: TStringField;
    fdqryPESQUISA_CLIENTECLI_CNPJ_CPF: TStringField;
    fdqryPESQUISA_CLIENTECLI_IE_RG: TStringField;
    fdqryPESQUISA_CLIENTECLI_ENDERECO: TStringField;
    fdqryPESQUISA_CLIENTECLI_COMPLEMENTO: TStringField;
    fdqryPESQUISA_CLIENTECLI_NUMERO: TStringField;
    fdqryPESQUISA_CLIENTECLI_BAIRRO: TStringField;
    fdqryPESQUISA_CLIENTECLI_CIDADE: TIntegerField;
    fdqryPESQUISA_CLIENTECLI_CEP: TStringField;
    fdqryPESQUISA_CLIENTEEST_SIGLA: TStringField;
    fdqryPESQUISA_CLIENTECLI_TELEFONE: TStringField;
    fdqryPESQUISA_CLIENTECLI_CELULAR: TStringField;
    fdqryPESQUISA_CLIENTECLI_OBSERVACAO: TStringField;
    fdqryPESQUISA_CLIENTECLI_COMPRADOR_AUTORIZADO_1: TStringField;
    fdqryPESQUISA_CLIENTECLI_COMPRADOR_AUTORIZADO_2: TStringField;
    fdqryPESQUISA_CLIENTECLI_LIMITE_CREDITO: TBCDField;
    fdqryPESQUISA_CLIENTECLI_STATUS: TStringField;
    fdqryPESQUISA_CLIENTECLI_VENDEDOR: TIntegerField;
    fdqryPESQUISA_CLIENTEVDR_FANTASIA_APELIDO: TStringField;
    fdqryPESQUISA_CLIENTECID_NOME: TStringField;
    dsPESQUISA_CLIENTE: TDataSource;
    fdmtbFormasPagto: TFDMemTable;
    fdmtbFormasPagtoDESCRICAO: TStringField;
    fdmtbFormasPagtoESPECIE_MOEDA: TStringField;
    dsFORMA_PAGTO: TDataSource;
    fdqryLISTA_RECEBIMENTO: TFDQuery;
    fdqryLISTA_RECEBIMENTOREC_ID: TIntegerField;
    fdqryLISTA_RECEBIMENTOREC_EMPRESA: TIntegerField;
    fdqryLISTA_RECEBIMENTOREC_STATUS: TStringField;
    fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO: TDateField;
    fdqryLISTA_RECEBIMENTOREC_DOCUMENTO: TStringField;
    fdqryLISTA_RECEBIMENTOVALOR_DOCUMENTO: TBCDField;
    fdqryLISTA_RECEBIMENTOREC_VALOR: TBCDField;
    fdqryLISTA_RECEBIMENTOREC_ORIGEM: TStringField;
    fdqryLISTA_RECEBIMENTOREC_ID_ORIGEM: TIntegerField;
    fdqryLISTA_RECEBIMENTOREC_BOLETO: TStringField;
    fdqryLISTA_RECEBIMENTOREC_VALOR_DESCONTO: TBCDField;
    fdqryLISTA_RECEBIMENTOREC_DT_EMISSAO: TDateField;
    fdqryLISTA_RECEBIMENTOREC_CLIENTE: TIntegerField;
    dsLISTA_RECEBIMENTO: TDataSource;
    fdqryTB_ECF: TFDQuery;
    fdqryLISTA_ORCAMENTO_PARCELA: TFDQuery;
    fdqryLISTA_ORCAMENTO_PARCELAORCP_EMPRESA: TIntegerField;
    fdqryLISTA_ORCAMENTO_PARCELAORCP_ORCAMENTO: TIntegerField;
    fdqryLISTA_ORCAMENTO_PARCELAORCP_PARCELA: TIntegerField;
    fdqryLISTA_ORCAMENTO_PARCELAORCP_FORMA_PAGTO: TIntegerField;
    fdqryLISTA_ORCAMENTO_PARCELAORCP_VALOR: TBCDField;
    fdmtbLISTA_ORCAMENTO_PARCELAORCP_STATUS: TStringField;
    fdqryLISTA_ORCAMENTO_PARCELAORCP_ESPECIE_MOEDA: TStringField;
    dsLISTA_ORCAMENTO_PARCELA: TDataSource;
    fdqryTB_ORCAMENTOFC_TOTAL_PAGO: TCurrencyField;
    fdqryTB_ORCAMENTOFC_VALOR_TROCO: TCurrencyField;
    fdqryTB_ORCAMENTOFC_VALOR_FALTA: TCurrencyField;
    ECFBuscaPeso: TACBrBAL;
    ECFImpressora: TACBrECF;
    rdprtTICKET: TRDprint;
    fdqryIMP_ORCAMENTO: TFDQuery;
    fdqryIMP_ORCAMENTOORC_EMPRESA: TIntegerField;
    fdqryIMP_ORCAMENTOORC_ID: TIntegerField;
    fdqryIMP_ORCAMENTOORC_NR_ITENS: TBCDField;
    fdqryIMP_ORCAMENTOORC_STATUS: TStringField;
    fdqryIMP_ORCAMENTOORC_DESCONTO_VALOR: TBCDField;
    fdqryIMP_ORCAMENTOORC_INDICADOR_DESCONTO: TStringField;
    fdqryIMP_ORCAMENTOORC_ACRESCIMO_VALOR: TBCDField;
    fdqryIMP_ORCAMENTOORC_INDICADOR_ACRESCIMO: TStringField;
    fdqryIMP_ORCAMENTOORC_VALOR_PARCELADO: TBCDField;
    fdqryIMP_ORCAMENTOORC_NR_PARCELAS: TIntegerField;
    fdqryIMP_ORCAMENTOORC_VALOR_PARCELA: TBCDField;
    fdqryIMP_ORCAMENTOORC_OBSERVACAO: TStringField;
    fdqryIMP_ORCAMENTOORC_SUB_TOTAL: TBCDField;
    fdqryIMP_ORCAMENTOORC_VENDEDOR: TIntegerField;
    fdqryIMP_ORCAMENTOORC_DT_EMISSAO: TDateField;
    fdqryIMP_ORCAMENTOORC_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryIMP_ORCAMENTOORC_VALOR_TOTAL: TBCDField;
    fdqryIMP_ORCAMENTOORC_VALOR_TROCO: TBCDField;
    fdqryIMP_ORCAMENTOORC_VALOR_PAGO: TBCDField;
    fdqryIMP_ORCAMENTOORC_USUARIO: TIntegerField;
    fdqryIMP_ORCAMENTOORC_CLIENTE: TIntegerField;
    fdqryIMP_ORCAMENTOCLI_RSOCIAL_NOME: TStringField;
    fdqryIMP_ORCAMENTO_ITEM: TFDQuery;
    fdqryIMP_ORCAMENTO_ITEMORCI_EMPRESA: TIntegerField;
    fdqryIMP_ORCAMENTO_ITEMORCI_ORCAMENTO: TIntegerField;
    fdqryIMP_ORCAMENTO_ITEMORCI_PRODUTO: TIntegerField;
    fdqryIMP_ORCAMENTO_ITEMORCI_UNIDADE: TStringField;
    fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_ACRESCIMO: TBCDField;
    fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_DESCONTO: TBCDField;
    fdqryIMP_ORCAMENTO_ITEMORCI_QUANTIDADE: TFMTBCDField;
    fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_TOTAL: TBCDField;
    fdqryIMP_ORCAMENTO_ITEMPRD_DESCRICAO: TStringField;
    fdqryIMP_ORCAMENTOCLI_ENDERECO: TStringField;
    fdqryIMP_ORCAMENTOCLI_NUMERO: TStringField;
    fdqryIMP_ORCAMENTOCLI_BAIRRO: TStringField;
    fdqryIMP_ORCAMENTOCLI_CEP: TStringField;
    fdqryIMP_ORCAMENTOCID_NOME: TStringField;
    fdqryIMP_ORCAMENTOEST_SIGLA: TStringField;
    fdqryIMP_ORCAMENTOCLI_TELEFONE: TStringField;
    fdqryLISTA_ORCAMENTO_ITEMORCI_STATUS: TStringField;
    fdqryTB_PERMISSOES_ECF: TFDQuery;
    fdqryTB_PERMISSOES_ECFPER_EMPRESA: TIntegerField;
    fdqryTB_PERMISSOES_ECFPER_ID: TIntegerField;
    fdqryTB_PERMISSOES_ECFPER_STATUS: TStringField;
    fdqryTB_PERMISSOES_ECFPER_ABRIR_GAVETA: TStringField;
    fdqryTB_PERMISSOES_ECFPER_CANCELAR_ITEM: TStringField;
    fdqryTB_PERMISSOES_ECFPER_CANCELAR_CUPOM: TStringField;
    fdqryTB_PERMISSOES_ECFPER_DESCONTO_ITEM: TStringField;
    fdqryTB_PERMISSOES_ECFPER_DESCONTO_CUPOM: TStringField;
    fdqryTB_PERMISSOES_ECFPER_FECHAMENTO_CAIXA: TStringField;
    fdqryTB_PERMISSOES_ECFPER_LEITURA_X: TStringField;
    fdqryTB_PERMISSOES_ECFPER_MEMORIA_FISCAL: TStringField;
    fdqryTB_PERMISSOES_ECFPER_REDUCAO_Z: TStringField;
    fdqryTB_PERMISSOES_ECFPER_SANGRIA: TStringField;
    fdqryTB_PERMISSOES_ECFPER_SUPRIMENTO: TStringField;
    fdqryTB_PERMISSOES_ECFPER_SAIR_SISTEMA: TStringField;
    fdqryTB_PERMISSOES_ECFUSU_NOME: TStringField;
    ACBrGAV: TACBrGAV;
    fdqryIMP_PROMISSORIAS: TFDQuery;
    fdqryIMP_PROMISSORIASREC_ID: TIntegerField;
    fdqryIMP_PROMISSORIASREC_EMPRESA: TIntegerField;
    fdqryIMP_PROMISSORIASREC_STATUS: TStringField;
    fdqryIMP_PROMISSORIASREC_CLIENTE: TIntegerField;
    fdqryIMP_PROMISSORIASREC_DT_VENCIMENTO: TDateField;
    fdqryIMP_PROMISSORIASREC_DOCUMENTO: TStringField;
    fdqryIMP_PROMISSORIASVALOR_DOCUMENTO: TBCDField;
    fdqryIMP_PROMISSORIASCLI_RSOCIAL_NOME: TStringField;
    fdqryIMP_PROMISSORIASCLI_ENDERECO: TStringField;
    fdqryIMP_PROMISSORIASCLI_NUMERO: TStringField;
    fdqryIMP_PROMISSORIASCLI_BAIRRO: TStringField;
    fdqryIMP_PROMISSORIASCLI_CEP: TStringField;
    fdqryIMP_PROMISSORIASCLI_TELEFONE: TStringField;
    fdqryIMP_PROMISSORIASCID_NOME: TStringField;
    fdqryIMP_PROMISSORIASEST_SIGLA: TStringField;
    fdqryIMP_PROMISSORIASREC_ORIGEM: TStringField;
    fdqryIMP_PROMISSORIASREC_ID_ORIGEM: TIntegerField;
    fdqryTB_ORCAMENTOORC_ECF: TIntegerField;
    fdqryLISTA_ORCAMENTOORC_ECF: TIntegerField;
    fdqryLISTA_ORCAMENTOECF_DESCRICAO: TStringField;
    fdqryPESQUISA_PRODUTOESTOQUE_PRODUTO: TBCDField;
    fdqryLISTA_ORCAMENTO_ITEMORCI_IMPORTAR: TStringField;
    dsEXPORTAR_ORCAMENTO_ITEM: TDataSource;
    fdqryEXPORTAR_ORCAMENTO_ITEM: TFDQuery;
    IntegerField1: TIntegerField;
    fdqryEXPORTAR_ORCAMENTO_ITEMORCI_ORCAMENTO: TIntegerField;
    IntegerField3: TIntegerField;
    IntegerField4: TIntegerField;
    StringField1: TStringField;
    fdqryEXPORTAR_ORCAMENTO_ITEMORCI_QUANTIDADE: TFMTBCDField;
    IntegerField5: TIntegerField;
    BCDField1: TBCDField;
    BCDField2: TBCDField;
    StringField2: TStringField;
    StringField3: TStringField;
    BCDField4: TBCDField;
    BCDField5: TBCDField;
    StringField4: TStringField;
    BCDField6: TBCDField;
    StringField5: TStringField;
    IntegerField6: TIntegerField;
    StringField6: TStringField;
    StringField7: TStringField;
    fdqryEXPORTAR_ORCAMENTO_ITEMORCI_IMPORTAR: TStringField;
    fdqryEXPORTAR_ORCAMENTO_ITEMESTOQUE_NF: TBCDField;
    fdqryTB_ORCAMENTOFC_TOTAL_EXPORTADO: TCurrencyField;
    fdqryEXPORTAR_ORCAMENTO_ITEMORCI_VALOR_TOTAL: TBCDField;
    fdqryTB_ORCAMENTOFC_QTDE_ITENS_EXPORTAR: TIntegerField;
    fdqryLISTA_RECEBIMENTOVALOR_ABERTO: TBCDField;
    fdqryLISTA_CHEQUE_RECEBIDO: TFDQuery;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_EMPRESA: TIntegerField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_STATUS: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_SITUACAO: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_ID: TIntegerField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_BANCO: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_AGENCIA: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_CONTA: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_DT_EMISSAO: TDateField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_DT_VENCIMENTO: TDateField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_VENCIMENTO_ORIGINAL: TDateField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE: TBCDField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_TIPO_CHEQUE: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOEMT_RSOCIAL_NOME: TStringField;
    dsLISTA_CHEQUE_RECEBIDO: TDataSource;
    fdqryLISTA_ORCAMENTOUSU_NOME: TStringField;
    fdqryLISTA_ORCAMENTOVDR_FANTASIA_APELIDO: TStringField;
    fdqryLISTA_ORCAMENTO_ITEMORCI_OBS_ITEM: TStringField;
    fdqryEXPORTAR_ORCAMENTO_ITEMORCI_OBS_ITEM: TStringField;
    fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM: TStringField;
    rdprtA4: TRDprint;
    fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_UNITARIO: TBCDField;
    fdqryIMP_ORCAMENTO_ITEMORCI_SUB_TOTAL: TBCDField;
    fdqryTB_ORCAMENTOFC_SUB_TOTAL: TCurrencyField;
    fdqryTB_PERMISSOES_ECFPER_LIBERAR_VENDA: TStringField;
    fdqryValorAbertoCliente: TFDQuery;
    fdqryValorAbertoClienteVALOR_ABERTO: TBCDField;
    fdqryLISTA_ORCAMENTO_ITEMPRD_APLICA_DESCONTO: TStringField;
    fdqryLISTA_ORCAMENTOCOM_ID: TIntegerField;
    fdqryLISTA_ORCAMENTOCOM_NOME_DESC: TStringField;
    fdqryTB_ORCAMENTOORC_COMISSIONADO: TIntegerField;
    fdqryLISTA_ORCAMENTOORC_DT_FATURAMENTO: TSQLTimeStampField;
    fdqryTB_ORCAMENTOORC_DT_FATURAMENTO: TSQLTimeStampField;
    fdqryIMP_FORMA_PGTO: TFDQuery;
    fdqryIMP_FORMA_PGTOORCP_EMPRESA: TIntegerField;
    fdqryIMP_FORMA_PGTOORCP_ORCAMENTO: TIntegerField;
    fdqryIMP_FORMA_PGTOORCP_VALOR: TBCDField;
    fdqryIMP_FORMA_PGTOORCP_FORMA_PAGTO: TStringField;
    fdqryEXPORTAR_ORCAMENTO_ITEMESTOQUE_PRODUTO: TBCDField;
    fdqryIMP_ORCAMENTO_ITEMORCI_STATUS: TStringField;
    fdqryTB_ORCAMENTOFC_VALOR_DESC_RAT: TCurrencyField;
    fdqryTB_ORCAMENTOFC_VALOR_ACRES_RAT: TCurrencyField;
    fdqryLISTA_ORCAMENTO_ITEMORCI_DESCONTO_RATEADO: TBCDField;
    fdqryLISTA_ORCAMENTO_ITEMORCI_ACRESCIMO_RATEADO: TBCDField;
    fdqryIMP_PARCELAS: TFDQuery;
    fdqryIMP_PARCELASREC_ID: TIntegerField;
    fdqryIMP_PARCELASREC_EMPRESA: TIntegerField;
    fdqryIMP_PARCELASREC_STATUS: TStringField;
    fdqryIMP_PARCELASREC_CLIENTE: TIntegerField;
    fdqryIMP_PARCELASREC_DT_VENCIMENTO: TDateField;
    fdqryIMP_PARCELASREC_DT_EMISSAO: TDateField;
    fdqryIMP_PARCELASREC_DOCUMENTO: TStringField;
    fdqryIMP_PARCELASVALOR_DOCUMENTO: TBCDField;
    fdqryIMP_PARCELASVALOR_ABERTO: TBCDField;
    fdqryIMP_PARCELASREC_VALOR: TBCDField;
    fdqryIMP_PARCELASREC_VALOR_DESCONTO: TBCDField;
    fdqryIMP_PARCELASREC_BOLETO: TStringField;
    fdqryIMP_PARCELASREC_ORIGEM: TStringField;
    fdqryIMP_PARCELASREC_ID_ORIGEM: TIntegerField;
    PosPrinter: TACBrPosPrinter;
    fdqryIMP_ORCAMENTO_ITEMORCI_ACRESCIMO_RATEADO: TBCDField;
    fdqryIMP_ORCAMENTO_ITEMORCI_DESCONTO_RATEADO: TBCDField;
    fdqryTB_ORCAMENTOORC_FECHAMENTO_CAIXA: TIntegerField;
    fdqryTB_ORCAMENTOORC_TIPO_MOVIMENTO: TStringField;
    fdqryLISTA_ORCAMENTOORC_FECHAMENTO_CAIXA: TIntegerField;
    fdqryLISTA_ORCAMENTOORC_TIPO_MOVIMENTO: TStringField;
    fdqryLISTA_ORCAMENTO_ITEMPRD_COMISSAO_PERC: TBCDField;
    fdqryLISTA_ORCAMENTO_ITEMPRD_CALCULA_COMISSAO: TStringField;
    fdqryTB_ORCAMENTOVDR_COMISSAO: TBCDField;
    fdqryLISTA_ORCAMENTOORC_VALOR_COMISSAO: TBCDField;
    fdqryLISTA_ORCAMENTOORC_PERC_COMISSAO: TBCDField;
    fdqryTB_ORCAMENTOORC_VALOR_COMISSAO: TBCDField;
    fdqryTB_ORCAMENTOORC_PERC_COMISSAO: TBCDField;
    fdqryLISTA_ORCAMENTO_ITEMORCI_COMISSAO: TBCDField;
    fdqryTB_ORCAMENTOFC_TOTAL_DESCONTO: TCurrencyField;
    fdqryRelCupomFormaPgto: TFDQuery;
    frxCupom: TfrxReport;
    frxDBDtsCupom: TfrxDBDataset;
    frxDBDtsItens: TfrxDBDataset;
    fdqryRelCupomFormaPgtoORC_ID: TIntegerField;
    fdqryRelCupomFormaPgtoORC_VALOR_TOTAL: TBCDField;
    fdqryRelCupomFormaPgtoORC_DT_EMISSAO: TDateField;
    fdqryRelCupomFormaPgtoORCP_PARCELA: TIntegerField;
    fdqryRelCupomFormaPgtoORCP_VALOR: TBCDField;
    fdqryRelCupomFormaPgtoORCP_STATUS: TStringField;
    fdqryRelCupomFormaPgtoORCP_ESPECIE_MOEDA: TStringField;
    fdqryRelCupomFormaPgtoCLI_RSOCIAL_NOME: TStringField;
    fdqryRelCupomFormaPgtoVDR_RSOCIAL_NOME: TStringField;
    fdqryLISTA_ORCAMENTOORC_NR_NF: TIntegerField;
    fdqryTB_ORCAMENTOORC_NR_NF: TIntegerField;
    fdqryTB_NOTA_SERIE_D: TFDQuery;
    fdqryTB_NOTA_SERIE_DNFC_EMPRESA: TIntegerField;
    fdqryTB_NOTA_SERIE_DNFC_ID: TIntegerField;
    fdqryTB_NOTA_SERIE_DNFC_DT_VENDA: TDateField;
    fdqryTB_NOTA_SERIE_DNFC_SUB_TOTAL: TBCDField;
    fdqryTB_NOTA_SERIE_DNFC_VALOR_TOTAL: TBCDField;
    fdqryTB_NOTA_SERIE_DNFC_VALOR_DESCONTO: TBCDField;
    fdqryTB_NOTA_SERIE_DNFC_SITUACAO: TStringField;
    fdqryTB_NOTA_SERIE_DFC_VALOR_TOTAL: TCurrencyField;
    fdqryTB_NOTA_SERIE_DFC_SUB_TOTAL: TCurrencyField;
    fdqryTB_NOTA_SERIE_DFC_VALOR_DESCONTO: TCurrencyField;
    dsTB_NOTA_SERIE_D: TDataSource;
    dsTB_NOTA_SERIE_D_ITEM: TDataSource;
    fdqryTB_NOTA_SERIE_D_ITEM: TFDQuery;
    fdqryTB_NOTA_SERIE_D_ITEMNFCI_EMPRESA: TIntegerField;
    fdqryTB_NOTA_SERIE_D_ITEMNFCI_NUMERO_NOTA: TIntegerField;
    fdqryTB_NOTA_SERIE_D_ITEMNFCI_SEQUENCIA: TIntegerField;
    fdqryTB_NOTA_SERIE_D_ITEMNFCI_PRODUTO: TIntegerField;
    fdqryTB_NOTA_SERIE_D_ITEMNFCI_UNIDADE: TStringField;
    fdqryTB_NOTA_SERIE_D_ITEMNFCI_QUANTIDADE: TBCDField;
    fdqryTB_NOTA_SERIE_D_ITEMNFCI_VALOR_UNITARIO: TBCDField;
    fdqryTB_NOTA_SERIE_D_ITEMNFCI_VALOR_TOTAL: TBCDField;
    fdqryTB_NOTA_SERIE_D_ITEMNFCI_VALOR_DESCONTO: TBCDField;
    fdqryTB_NOTA_SERIE_D_ITEMNFCI_SITUACAO: TStringField;
    fdqryTB_NOTA_SERIE_D_ITEMNFCI_SUB_TOTAL: TBCDField;
    fdqryTB_NOTA_SERIE_D_ITEMNFCI_TRIBUTACAO: TStringField;
    fdqryTB_NOTA_SERIE_D_ITEMNFCI_ALIQUOTA: TBCDField;
    fdqryTB_NOTA_SERIE_D_ITEMNFCI_ICMS_VALOR: TBCDField;
    fdqryPESQUISA_SERIE_D_ITEM: TFDQuery;
    fdqryPESQUISA_SERIE_D_ITEMNFCI_EMPRESA: TIntegerField;
    fdqryPESQUISA_SERIE_D_ITEMNFCI_NUMERO_NOTA: TIntegerField;
    fdqryPESQUISA_SERIE_D_ITEMNFCI_SEQUENCIA: TIntegerField;
    fdqryTB_ORCAMENTOORC_NF_DATA: TDateField;
    fdqryPESQUISA_SERIE_D_ITEMNFCI_SITUACAO: TStringField;
    fdqryLISTA_ORCAMENTO_ITEMORCI_FATOR_CONVERSAO: TStringField;
    fdqryLISTA_ORCAMENTO_ITEMORCI_QTDE_CONVERSAO: TBCDField;
    fdqryLISTA_ORCAMENTO_ITEMORCI_QTDE_ESTOQUE: TFMTBCDField;
    fdqryTB_ORCAMENTOORC_TABELA_PRECO: TIntegerField;
    fdqryTB_ORCAMENTOORC_TABELA_PRECO_VALOR: TCurrencyField;
    fdqryTB_ORCAMENTOORC_TABELA_PRECO_TIPO: TStringField;
    fdqryPESQUISA_PRODUTOPRD_PRECO_VENDA: TBCDField;
    fdqryIMP_ORCAMENTO_ITEM_FAST: TFDQuery;
    fdqryIMP_ORCAMENTO_ITEM_FASTORCI_EMPRESA: TIntegerField;
    fdqryIMP_ORCAMENTO_ITEM_FASTORCI_STATUS: TStringField;
    fdqryIMP_ORCAMENTO_ITEM_FASTORCI_ORCAMENTO: TIntegerField;
    fdqryIMP_ORCAMENTO_ITEM_FASTORCI_PRODUTO: TIntegerField;
    fdqryIMP_ORCAMENTO_ITEM_FASTORCI_PRODUTO_DIGITADO: TStringField;
    fdqryIMP_ORCAMENTO_ITEM_FASTORCI_OBS_ITEM: TStringField;
    fdqryIMP_ORCAMENTO_ITEM_FASTORCI_UNIDADE: TStringField;
    fdqryIMP_ORCAMENTO_ITEM_FASTORCI_VALOR_UNITARIO: TBCDField;
    fdqryIMP_ORCAMENTO_ITEM_FASTORCI_VALOR_ACRESCIMO: TBCDField;
    fdqryIMP_ORCAMENTO_ITEM_FASTORCI_ACRESCIMO_RATEADO: TBCDField;
    fdqryIMP_ORCAMENTO_ITEM_FASTORCI_VALOR_DESCONTO: TBCDField;
    fdqryIMP_ORCAMENTO_ITEM_FASTORCI_DESCONTO_RATEADO: TBCDField;
    fdqryIMP_ORCAMENTO_ITEM_FASTORCI_QUANTIDADE: TFMTBCDField;
    fdqryIMP_ORCAMENTO_ITEM_FASTORCI_SUB_TOTAL: TBCDField;
    fdqryIMP_ORCAMENTO_ITEM_FASTORCI_VALOR_TOTAL: TBCDField;
    fdqryIMP_ORCAMENTO_ITEM_FASTPRD_DESCRICAO: TStringField;
    fdqryIMP_ORCAMENTO_ITEM_FASTORCI_SEQUENCIAL: TStringField;
    fdqryIMP_ORCAMENTOORC_NUMERO: TStringField;
    fdqryIMP_ORCAMENTO_ITEMORCI_SEQUENCIAL: TIntegerField;
    fdqryIMP_ORCAMENTOCLI_TIPO_PESSOA: TStringField;
    frxdbdtstPgto: TfrxDBDataset;
    frxdbdtstParcelas: TfrxDBDataset;
    fdqryIMP_ORCAMENTOCLI_CNPJ_CPF: TStringField;
    fdqryIMP_ORCAMENTOCLI_IE_RG: TStringField;
    frxPromissorias: TfrxReport;
    fdqryIMP_PROMISSORIAS_FAST: TFDQuery;
    fdqryIMP_PROMISSORIAS_FASTREC_ID: TIntegerField;
    fdqryIMP_PROMISSORIAS_FASTREC_EMPRESA: TIntegerField;
    fdqryIMP_PROMISSORIAS_FASTREC_STATUS: TStringField;
    fdqryIMP_PROMISSORIAS_FASTREC_CLIENTE: TIntegerField;
    fdqryIMP_PROMISSORIAS_FASTREC_DT_VENCIMENTO: TDateField;
    fdqryIMP_PROMISSORIAS_FASTREC_DT_EMISSAO: TDateField;
    fdqryIMP_PROMISSORIAS_FASTREC_DOCUMENTO: TStringField;
    fdqryIMP_PROMISSORIAS_FASTVALOR_DOCUMENTO: TBCDField;
    fdqryIMP_PROMISSORIAS_FASTVALOR_ABERTO: TBCDField;
    fdqryIMP_PROMISSORIAS_FASTREC_VALOR: TBCDField;
    fdqryIMP_PROMISSORIAS_FASTREC_VALOR_DESCONTO: TBCDField;
    fdqryIMP_PROMISSORIAS_FASTREC_BOLETO: TStringField;
    fdqryIMP_PROMISSORIAS_FASTREC_ORIGEM: TStringField;
    fdqryIMP_PROMISSORIAS_FASTREC_ID_ORIGEM: TIntegerField;
    fdqryIMP_ORCAMENTOVDR_FANTASIA_APELIDO: TStringField;
    frxSangriaSuprimento: TfrxReport;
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
    fdqryTB_ORCAMENTOORC_CLIENTE_AVULSO: TStringField;
    fdqryTB_ORCAMENTOORC_CLIENTE_NOME: TStringField;
    fdqryTB_ORCAMENTOORC_CLIENTE_ENDERECO: TStringField;
    fdqryTB_ORCAMENTOORC_CLIENTE_BAIRRO: TStringField;
    fdqryTB_ORCAMENTOORC_CLIENTE_CIDADE: TStringField;
    fdqryTB_ORCAMENTOORC_CLIENTE_TEL: TStringField;
    fdqryTB_ORCAMENTOORC_CLIENTE_CNPJ_CPF: TStringField;
    fdqryTB_ORCAMENTOORC_CLIENTE_IE_CI: TStringField;
    fdqryTB_ORCAMENTOORC_CLIENTE_ESTADO: TStringField;
    fdqryTB_ORCAMENTOORC_CLIENTE_CEP: TStringField;
    fdqryIMP_ORCAMENTOORC_CLIENTE_AVULSO: TStringField;
    fdqryIMP_ORCAMENTOORC_CLIENTE_NOME: TStringField;
    fdqryIMP_ORCAMENTOORC_CLIENTE_ENDERECO: TStringField;
    fdqryIMP_ORCAMENTOORC_CLIENTE_BAIRRO: TStringField;
    fdqryIMP_ORCAMENTOORC_CLIENTE_CIDADE: TStringField;
    fdqryIMP_ORCAMENTOORC_CLIENTE_CEP: TStringField;
    fdqryIMP_ORCAMENTOORC_CLIENTE_ESTADO: TStringField;
    fdqryIMP_ORCAMENTOORC_CLIENTE_TEL: TStringField;
    fdqryIMP_ORCAMENTOORC_CLIENTE_IE_CI: TStringField;
    fdqryIMP_ORCAMENTOORC_CLIENTE_CNPJ_CPF: TStringField;
    fdqryTB_ECFECF_ORCAMENTO_TIPO_FOLHA: TIntegerField;
    fdqryTB_ECFECF_TIPO_PROMISSORIA: TStringField;
    frxdbdtstPromissorias: TfrxDBDataset;
    frxImprimir_Promissoria: TfrxReport;
    fdmPromissorias: TFDMemTable;
    fdqryPromissoriasPRO_ORDEM: TIntegerField;
    fdqryPromissoriasPRO_DOCUMENTO: TStringField;
    fdqryPromissoriasPRO_NUMERO_VENDA: TStringField;
    fdqryPromissoriasPRO_DT_EMISSAO: TDateField;
    fdqryPromissoriasPRO_DT_VENCIMENTO: TDateField;
    fdqryPromissoriasPRO_VALOR: TCurrencyField;
    fdqryPromissoriasPRO_EXTENSO: TMemoField;
    fdqryPromissoriasPRO_CNPJ_CPF_SACADO: TStringField;
    fdqryPromissoriasPRO_SACADO: TStringField;
    fdqryPromissoriasPRO_END_SACADO: TStringField;
    fdqryPromissoriasPRO_BAI_SACADO: TStringField;
    fdqryPromissoriasPRO_CID_SACADO: TStringField;
    fdqryPromissoriasPRO_EST_SACADO: TStringField;
    fdqryPromissoriasPRO_CEP_SACADO: TStringField;
    fdqryPromissoriasPRO_TEL_SACADO: TStringField;
    fdqryPromissoriasPRO_VENDEDOR: TStringField;
    fdqryLISTA_ORCAMENTOCLI_CNPJ_CPF: TStringField;
    fdqryLISTA_ORCAMENTOCLI_ENDERECO: TStringField;
    fdqryLISTA_ORCAMENTOCLI_NUMERO: TStringField;
    fdqryLISTA_ORCAMENTOCLI_BAIRRO: TStringField;
    fdqryLISTA_ORCAMENTOCID_NOME: TStringField;
    fdqryLISTA_ORCAMENTOEST_SIGLA: TStringField;
    fdqryLISTA_ORCAMENTOCLI_CEP: TStringField;
    fdqryLISTA_ORCAMENTOCLI_TELEFONE: TStringField;
    fdqryPromissoriasPRO_EMPRESA: TStringField;
    fdqryPromissoriasPRO_EMPRESA_DADOS: TMemoField;
    fdqryPromissoriasPRO_EMPRESA_CNPJ: TStringField;
    fdqryPromissoriasPRO_EMPRESA_RAZAO: TStringField;
    fdqryPESQUISA_CONV_UNIDADE: TFDQuery;
    fdqryPESQUISA_CONV_UNIDADEPRDU_UNIDADE: TStringField;
    fdqryPESQUISA_CONV_UNIDADEPRDU_PRECO_VENDA: TBCDField;
    fdqryPESQUISA_CONV_UNIDADEPRDU_PRODUTO: TIntegerField;
    fdqryPESQUISA_CONV_UNIDADEPRDU_FATOR_CONVERSAO: TStringField;
    fdqryPESQUISA_CONV_UNIDADEPRDU_QUANTIDADE: TBCDField;
    fdqryPESQUISA_CONV_UNIDADEPRDU_COD_BARRAS: TStringField;
    fdqryPESQUISA_CONV_UNIDADEPRD_DESCRICAO: TStringField;
    fdqryPESQUISA_CONV_UNIDADEPRDU_SEQUENCIA: TIntegerField;
    dsPESQUISA_CONV_UNIDADE: TDataSource;
    fdqryTB_ECFECF_DESC_PADRAO_TIPO: TStringField;
    fdqryTB_ECFECF_DESC_PADRAO_VALOR: TBCDField;
    fdqryTB_ECFECF_ALTERAR_DESCONTO: TStringField;
    fdqryTB_ORCAMENTOFC_TOTAL_ACRESC: TCurrencyField;
    frxReport1: TfrxReport;
    frxDBDataset1: TfrxDBDataset;
    frxCupomOrcamento: TfrxReport;
    fdqryIMP_ORCAMENTOCLI_FANTASIA_APELIDO: TStringField;
    procedure fdqryTB_ORCAMENTOCalcFields(DataSet: TDataSet);
    procedure rdprtTICKETNewPage(Sender: TObject; Pagina: Integer);
    procedure rdprtA4NewPage(Sender: TObject; Pagina: Integer);
    procedure fdqryTB_NOTA_SERIE_DCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMOrcamento: TDMOrcamento;

implementation

uses UDMBase, UClassCliente, UClassGlobal;

{$R *.dfm}

procedure TDMOrcamento.fdqryTB_NOTA_SERIE_DCalcFields(DataSet: TDataSet);
var
  registro: TBookmark;
  vValorFalta, vValorTroco, vAcreDesc: Currency;
begin
  fdqryTB_NOTA_SERIE_DFC_VALOR_TOTAL.AsCurrency := 0;
  fdqryTB_NOTA_SERIE_DFC_SUB_TOTAL.AsCurrency   := 0;
  fdqryTB_NOTA_SERIE_DFC_SUB_TOTAL.AsCurrency   := 0;

   // Totalizar Cupom
  registro := fdqryTB_NOTA_SERIE_D_ITEM.GetBookmark;
  fdqryTB_NOTA_SERIE_D_ITEM.DisableControls;
  fdqryTB_NOTA_SERIE_D_ITEM.First;

  while not(fdqryTB_NOTA_SERIE_D_ITEM.Eof) do
  begin
    if (fdqryTB_NOTA_SERIE_D_ITEMNFCI_SITUACAO.AsString = 'A') then
      fdqryTB_NOTA_SERIE_DFC_SUB_TOTAL.AsCurrency      := TGlobal.GetInstance.Arredondar(fdqryTB_NOTA_SERIE_DFC_SUB_TOTAL.AsCurrency + fdqryTB_NOTA_SERIE_D_ITEMNFCI_VALOR_TOTAL.AsCurrency, 2);
    fdqryTB_NOTA_SERIE_D_ITEM.Next;
  end;

  fdqryTB_NOTA_SERIE_D_ITEM.EnableControls;

  if (Registro <> nil) and (fdqryTB_NOTA_SERIE_D_ITEM.RecordCount > 0) then
  begin
    fdqryTB_NOTA_SERIE_D_ITEM.GotoBookmark(Registro);
    fdqryTB_NOTA_SERIE_D_ITEM.FreeBookmark(Registro);
  end;

  //Atualizo o total do cupom
  fdqryTB_NOTA_SERIE_DFC_VALOR_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar((fdqryTB_NOTA_SERIE_DFC_SUB_TOTAL.AsCurrency - fdqryTB_NOTA_SERIE_DFC_VALOR_TOTAL.AsCurrency), 2);
end;

procedure TDMOrcamento.fdqryTB_ORCAMENTOCalcFields(DataSet: TDataSet);
var
  registro, RegistroParcelas: TBookmark;
  vValorFalta, vValorTroco : Currency;
begin
  if (fdqryLISTA_ORCAMENTO_ITEM.Active) then
  begin
    fdqryTB_ORCAMENTOFC_NR_ITENS.AsInteger := 0;
    fdqryTB_ORCAMENTOFC_VALOR_TOTAL.AsCurrency := 0;
    fdqryTB_ORCAMENTOFC_SUB_TOTAL.AsCurrency := 0;
    fdqryTB_ORCAMENTOFC_VALOR_DESC_RAT.AsFloat := 0;
    fdqryTB_ORCAMENTOFC_VALOR_ACRES_RAT.AsFloat := 0;
    fdqryTB_ORCAMENTOFC_TOTAL_DESCONTO.AsFloat := 0;
    fdqryTB_ORCAMENTOFC_TOTAL_ACRESC.AsFloat := 0;

    registro := fdqryLISTA_ORCAMENTO_ITEM.GetBookmark;

    fdqryLISTA_ORCAMENTO_ITEM.DisableControls;
    try
      fdqryLISTA_ORCAMENTO_ITEM.First;
      while not(fdqryLISTA_ORCAMENTO_ITEM.Eof) do
      begin
        fdqryTB_ORCAMENTOFC_NR_ITENS.AsInteger := fdqryTB_ORCAMENTOFC_NR_ITENS.AsInteger + 1;

        fdqryTB_ORCAMENTOFC_SUB_TOTAL.AsCurrency := fdqryTB_ORCAMENTOFC_SUB_TOTAL.AsCurrency
                                                     + fdqryLISTA_ORCAMENTO_ITEMORCI_SUB_TOTAL.AsCurrency;

        fdqryTB_ORCAMENTOFC_VALOR_DESC_RAT.AsFloat := fdqryTB_ORCAMENTOFC_VALOR_DESC_RAT.AsFloat
                                                      + fdqryLISTA_ORCAMENTO_ITEMORCI_DESCONTO_RATEADO.AsFloat;

        fdqryTB_ORCAMENTOFC_TOTAL_DESCONTO.AsFloat := fdqryTB_ORCAMENTOFC_TOTAL_DESCONTO.AsFloat
                                                      + fdqryLISTA_ORCAMENTO_ITEMORCI_DESCONTO_RATEADO.AsFloat
                                                      + fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_DESCONTO.AsFloat;

        fdqryTB_ORCAMENTOFC_VALOR_TOTAL.AsCurrency := fdqryTB_ORCAMENTOFC_VALOR_TOTAL.AsCurrency
                                                      + fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_TOTAL.AsFloat;

        fdqryTB_ORCAMENTOFC_VALOR_ACRES_RAT.AsFloat := (fdqryTB_ORCAMENTOFC_VALOR_ACRES_RAT.AsFloat
                                                        + fdqryLISTA_ORCAMENTO_ITEMORCI_ACRESCIMO_RATEADO.AsFloat);

        fdqryTB_ORCAMENTOFC_TOTAL_ACRESC.AsFloat := fdqryTB_ORCAMENTOFC_TOTAL_ACRESC.AsFloat
                                                      + fdqryLISTA_ORCAMENTO_ITEMORCI_ACRESCIMO_RATEADO.AsFloat
                                                      + fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_ACRESCIMO.AsFloat;

        fdqryLISTA_ORCAMENTO_ITEM.Next;
      end;
//      fdqryTB_ORCAMENTOFC_VALOR_TOTAL.AsCurrency := fdqryTB_ORCAMENTOFC_SUB_TOTAL.AsCurrency
//                                                  + fdqryTB_ORCAMENTOORC_ACRESCIMO_VALOR.AsCurrency
//                                                  - fdqryTB_ORCAMENTOORC_DESCONTO_VALOR.AsCurrency;

    finally
      if (Registro <> nil) and (fdqryLISTA_ORCAMENTO_ITEM.RecordCount > 0) then
      begin
        fdqryLISTA_ORCAMENTO_ITEM.GotoBookmark(Registro);
        fdqryLISTA_ORCAMENTO_ITEM.FreeBookmark(Registro);
      end;
      fdqryLISTA_ORCAMENTO_ITEM.EnableControls;
    end;
  end;

  if (fdqryLISTA_ORCAMENTO_PARCELA.Active) then
  begin
    try
      // Financeiro
      fdqryTB_ORCAMENTOFC_TOTAL_PAGO.AsCurrency := 0;
      fdqryTB_ORCAMENTOFC_VALOR_TROCO.AsInteger := 0;
      vValorFalta := 0;
      vValorTroco := 0;
      registro := fdqryLISTA_ORCAMENTO_PARCELA.GetBookmark;
      fdqryLISTA_ORCAMENTO_PARCELA.DisableControls;
      fdqryLISTA_ORCAMENTO_PARCELA.First;
      while not(fdqryLISTA_ORCAMENTO_PARCELA.Eof) do
      begin
        fdqryTB_ORCAMENTOFC_TOTAL_PAGO.AsCurrency := (fdqryTB_ORCAMENTOFC_TOTAL_PAGO.AsCurrency + fdqryLISTA_ORCAMENTO_PARCELAORCP_VALOR.AsCurrency);
        fdqryLISTA_ORCAMENTO_PARCELA.Next;
      end;
      // Calcular valor faltante ou troco
      vValorFalta :=  fdqryTB_ORCAMENTOFC_VALOR_TOTAL.AsCurrency - fdqryTB_ORCAMENTOFC_TOTAL_PAGO.AsCurrency;
      if (vValorFalta > 0) then
      begin
        fdqryTB_ORCAMENTOFC_VALOR_FALTA.AsCurrency := vValorFalta;
        fdqryTB_ORCAMENTOFC_VALOR_TROCO.AsCurrency := 0;
      end
      else
      begin
        fdqryTB_ORCAMENTOFC_VALOR_TROCO.AsCurrency :=  vValorFalta * -1;
        fdqryTB_ORCAMENTOFC_VALOR_FALTA.AsCurrency := 0;
      end;

    finally
      fdqryLISTA_ORCAMENTO_PARCELA.EnableControls;
      if (Registro <> nil) and (fdqryLISTA_ORCAMENTO_PARCELA.RecordCount > 0) then
      begin
        fdqryLISTA_ORCAMENTO_PARCELA.GotoBookmark(Registro);
        fdqryLISTA_ORCAMENTO_PARCELA.FreeBookmark(Registro);
      end;
    end;
  end;

  if (DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.Active) then
  begin
    fdqryTB_ORCAMENTOFC_TOTAL_EXPORTADO.AsCurrency := 0;
    fdqryTB_ORCAMENTOFC_QTDE_ITENS_EXPORTAR.AsInteger := 0;
    registro := fdqryEXPORTAR_ORCAMENTO_ITEM.GetBookmark;
    fdqryEXPORTAR_ORCAMENTO_ITEM.DisableControls;
    try
      fdqryEXPORTAR_ORCAMENTO_ITEM.First;
      while not(fdqryEXPORTAR_ORCAMENTO_ITEM.Eof) do
      begin
        if (fdqryEXPORTAR_ORCAMENTO_ITEMORCI_IMPORTAR.AsString = 'S') then
        begin
          fdqryTB_ORCAMENTOFC_TOTAL_EXPORTADO.AsCurrency := fdqryTB_ORCAMENTOFC_TOTAL_EXPORTADO.AsCurrency + fdqryEXPORTAR_ORCAMENTO_ITEMORCI_VALOR_TOTAL.AsCurrency;
          fdqryTB_ORCAMENTOFC_QTDE_ITENS_EXPORTAR.AsInteger := fdqryTB_ORCAMENTOFC_QTDE_ITENS_EXPORTAR.AsInteger + 1;
        end;
        fdqryEXPORTAR_ORCAMENTO_ITEM.Next;
      end;
    finally
      fdqryEXPORTAR_ORCAMENTO_ITEM.EnableControls;
      if (Registro <> nil) and (fdqryEXPORTAR_ORCAMENTO_ITEM.RecordCount > 0) then
      begin
        fdqryEXPORTAR_ORCAMENTO_ITEM.GotoBookmark(Registro);
        fdqryEXPORTAR_ORCAMENTO_ITEM.FreeBookmark(Registro);
      end;
    end;
  end;
end;


procedure TDMOrcamento.rdprtTICKETNewPage(Sender: TObject; Pagina: Integer);
begin
//         10        20        30        40        50
//123456789012345678901234567890123456789012345678901234567890
//                NOME FANTASIA
//
//CNPJ: 45.170.289/0001-25
//IE:   688023460111
//--------------------------------------------------------
//                     TICKET ORCAMENTO
//                       (CANCELADO)
//--------------------------------------------------------
//Cliente: 704 - PARMASOFT LTDA.
//RUA PROF. ARTUR NAPOLEAO PEREIRA, 109
//COHAB - UBÁ
//36500-000           UF: MG            TEL: (32)3021-3102
//--------------------------------------------------------
//NUMERO: 000000123         22/04/2014         09:13:52
//--------------------------------------------------------
//ITEM CODIGO  DESCRICAO           QTD   UNIT      TOTAL
//--------------------------------------------------------
//001  8071389 ACHOCOLATADO DANETE 0003 0.001,79  0.005,37
//001  8071389 ACHOCOLATADO DANETE 0003 0.001,79  0.005,37
//001  8071389 ACHOCOLATADO DANETE 0003 0.001,79  0.005,37
//--------------------------------------------------------
//Sub-Total(R$)...............................: 123.456,78
//Desconto (R$)...............................: 123.456,78
//Acrescimo(R$)...............................: 123.456,78
//TOTAL    (R$)...............................: 123.456,78
//--------------------------------------------------------
//			        OBRIGADO PELA PREFERENCIA
//                     VOLTE SEMPRE!
//               *** SEM VALOR FISCAL ***

// PROMISSORIA
//--------------------------------------------------------
//NOME FANTASIA
//ORCAMENTO: 000000123
//22/04/2014         09:13:52
//--------------------------------------------------------
//                     PROMISSORIA
//--------------------------------------------------------
//Cliente: 704 - PARMASOFT LTDA.
//RUA PROF. ARTUR NAPOLEAO PEREIRA, 109
//COHAB - UBÁ
//36500-000           UF: MG            TEL: (32)3021-3102
//--------------------------------------------------------
//PARCELA               VENCIMENTO               VALOR
//--------------------------------------------------------
//001                   10/10/2014                0.005,37
//002                   10/10/2014                0.005,37
//003                   10/10/2014                0.005,37
//--------------------------------------------------------
//            POR ESTAR CIENTE DOS VALOR ACIMA
//              RECONHECO O PRESENTE DOCUMENTO
//
//ASS: ___________________________________________________
end;

procedure TDMOrcamento.rdprtA4NewPage(Sender: TObject; Pagina: Integer);
var
  Cliente : TCliente;
  Abertura : TParametro;
begin
{ MODELO PARA IMPRESSORA MATRICIAL / JATO DE TINTA / LASER / FORMULÁRIO CONTÍNUO


123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456
         10        20        30        40        50        60        70        80         90
|----------------------------------------------------------------------------------------------|
|                                           CLIENTE                                            |
|   		                             Fone - (32) 35413217                                      |
|                          ORCAMENTO NAO E VALIDO COMO DOCUMENTO FISCAL                        |
|----------------------------------------------------------------------------------------------|
|EMISSAO: 23/04/14   HORA: 14:51  VENDEDOR: MINAS RIO                                 PAG: 001 |
|Cliente: 704 - PARMASOFT LTDA.                                                                |
|RUA PROF. ARTUR NAPOLEAO PEREIRA, 109                                                         |
|COHAB - UBÁ                                                                                   |
|36500-000           UF: MG                                                 TEL: (32)3021-3102 |
|----------------------------------------------------------------------------------------------|
| CODIGO  |    DESCRICAO MERCADORIA                             | QTD |  UNITARIO | TOTAL ITEM |
|----------------------------------------------------------------------------------------------|
| 8071389 | ACHOCOLATADO DANETE                                   0003 | 0.001,79 |  0.005,37  |
| 8071389 | ACHOCOLATADO DANETE                                   0003 | 0.001,79 |  0.005,37  |
| 8071389 | ACHOCOLATADO DANETE                                   0003 | 0.001,79 |  0.005,37  |
| 8071389 | ACHOCOLATADO DANETE                                   0003 | 0.001,79 |  0.005,37  |
| 8071389 | ACHOCOLATADO DANETE                                   0003 | 0.001,79 |  0.005,37  |
| 8071389 | ACHOCOLATADO DANETE                                   0003 | 0.001,79 |  0.005,37  |
| 8071389 | ACHOCOLATADO DANETE                                   0003 | 0.001,79 |  0.005,37  |
| 8071389 | ACHOCOLATADO DANETE                                   0003 | 0.001,79 |  0.005,37  |
| 8071389 | ACHOCOLATADO DANETE                                   0003 | 0.001,79 |  0.005,37  |
| 8071389 | ACHOCOLATADO DANETE                                   0003 | 0.001,79 |  0.005,37  |
|----------------------------------------------------------------------------------------------|
| SUB TOTAL: 011.234,59   ACRESCIMO: 000.329,68  DESCONTO: 000.329,68    LIQUIDO: 011.214,23   |
|----------------------------------------------------------------------------------------------|
| PARCELAS                                                                                     |
|           DINHEIRO: 000.000,00                                                               |
|           CARTAO:   000.000,00                                                               |
|           CHEQUE:   000.000,00                                                               |
|           PRAZO:    000.000,00   NR: 2            INTERVALO DIAS: 30                         |
|----------------------------------------------------------------------------------------------|

| OBSERVACAO:                                                                                  |
| 123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890   |
| 123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890   |
| 123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890   | }

//  Linha := 1;
//  // Se não for primeira pagna nao imprime cabeçalho
//  if (Pagina > 1) then
//    Exit;
//
//  rdprtA4.Imp(1, 1, '+---------------------------------------------------------------------------------------------+');
//  rdprtA4.Imp(2, 1, '|');
//  rdprtA4.Imp(2, 95, '|');
//  rdprtA4.Impf(2, 30, UClassGlobal.TGlobal.GetInstance.EmpFantasia, [expandido]);
//  rdprtA4.Impf(3, 38, 'FONE: ' + UClassGlobal.TGlobal.GetInstance.EmpTelefone, []);
//  rdprtA4.Imp(3, 1, '|');
//  rdprtA4.Imp(3, 95, '|');
//  rdprtA4.Imp(2, 1, '|                         ORCAMENTO NAO E VALIDO COMO DOCUMENTO FISCAL                        |');
//  rdprtA4.Imp(5, 1, '|---------------------------------------------------------------------------------------------|');
//
//  rdprtA4.Imp(6, 1, '|ORCAMENTO: ' + FormatFloat('000000', fdqryIMP_ORCAMENTOORC_ID.AsInteger));
//  rdprtA4.Imp(6, 18, 'VENDEDOR: ' + Copy(fdqryIMP_ORCAMENTOVDR_RSOCIAL_NOME.AsString, 01, 17) );
//  rdprtA4.Imp(6, 50, 'EMISSAO: ' + FormatDateTime('DD/MM/YYYY', fdqryIMP_ORCAMENTOORC_DT_EMISSAO.AsDateTime));
////  rdprtA4.Imp(6, 70, 'HORA: ' + FormatDateTime('HH:MM:SS', fdqryImprimePDVMestrePDV_HORA.AsDateTime));
//  rdprtA4.Imp(6, 87, 'PAG: ' + FormatFloat('00', Pagina)); // aqui é método de contagem de páginas
//  rdprtA4.Imp(6, 95, '|');
//
//  rdprtA4.Imp(7, 1, copy('|CLIENTE: ' + FormatFloat('00000', fdqryIMP_ORCAMENTOORC_CLIENTE.AsInteger) + ' - ' + fdqryIMP_ORCAMENTOCLI_RSOCIAL_NOME.AsString, 1, 58));
////  rdprtA4.Imp(7, 60, Copy('FORMA PAGTO: ' + fdqryImprimePDVMestreFPG_DESCRICAO.AsString, 01, 34));
//  rdprtA4.Imp(7, 95, '|');
//
//  rdprtA4.Imp(8, 01, '|ENDERECO: ' + copy(fdqryIMP_ORCAMENTOCLI_ENDERECO.AsString, 1 ,69) + ', ' + copy(fdqryIMP_ORCAMENTOCLI_NUMERO.AsString, 1, 8));
//  rdprtA4.Imp(8, 79, ' CEP: ' +copy(TGlobal.GetInstance.FormatarCampo('CEP', fdqryIMP_ORCAMENTOCLI_CEP.AsString),1 ,9));
//  rdprtA4.Imp(8, 95, '|');
//
//  rdprtA4.Imp(9, 1, '|BAIRRO: ' + copy(fdqryIMP_ORCAMENTOCLI_BAIRRO.AsString,1 ,28));
//  rdprtA4.Imp(9, 39, 'CIDADE: ' + copy(fdqryIMP_ORCAMENTOCID_NOME.AsString, 1, 24) + ' - ' + copy(fdqryIMP_ORCAMENTOEST_SIGLA.AsString, 1, 2));
//
//  rdprtA4.Imp(9, 76, 'TEL: ' + copy(fdqryIMP_PROMISSORIASCLI_TELEFONE.AsString, 1, 13));
//  rdprtA4.Imp(9, 95, '|');
//
//
//  rdprtA4.Imp(10, 1, '|---------------------------------------------------------------------------------------------|');
//  rdprtA4.Imp(11, 1, '| CODIGO  |    DESCRICAO MERCADORIA                            | QTD |  UNITARIO |  TOTAL ITEM|');
//  rdprtA4.Imp(12, 1, '|---------------------------------------------------------------------------------------------|');
//  Linha := 13;

end;

end.
