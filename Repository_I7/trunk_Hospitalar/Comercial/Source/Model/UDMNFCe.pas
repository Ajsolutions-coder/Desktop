unit UDMNFCe;

interface

uses
  System.SysUtils, System.Classes, ACBrDFe, ACBrNFe, ACBrDFeReport,
  ACBrDFeDANFeReport, ACBrNFeDANFEClass, ACBrNFeDANFEFR, ACBrBase, ACBrMail,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, ACBrNFeDANFeESCPOS, ACBrPosPrinter, ACBrBAL;

type
  TDMNFCe = class(TDataModule)
    ACBrMail: TACBrMail;
    ACBrNFeDANFEFast: TACBrNFeDANFEFR;
    ACBrPosPrinter: TACBrPosPrinter;
    ACBrNFeDANFeESCPOS: TACBrNFeDANFeESCPOS;
    fdtrnsNFCe: TFDTransaction;
    dsLISTA_NFCE: TDataSource;
    fdqryLISTA_NFCE: TFDQuery;
    fdqryTB_NFCE_CONF: TFDQuery;
    dsTB_NFCE_CONF: TDataSource;
    fdqryLISTA_NFCE_CONF: TFDQuery;
    dsLISTA_NFCE_CONF: TDataSource;
    fdqryLISTA_NFCE_CONFEMPN_SERIE: TIntegerField;
    fdqryLISTA_NFCE_CONFEMPN_DESCRICAO: TStringField;
    fdqryLISTA_NFCE_CONFEMPN_STATUS: TStringField;
    fdqryLISTA_NFCE_CONFEMPN_DATA_CADASTRO: TDateField;
    fdqryLISTA_NFCENF_SELECIONADO: TStringField;
    fdqryLISTA_NFCENF_EMPRESA: TIntegerField;
    fdqryLISTA_NFCENF_ID: TIntegerField;
    fdqryLISTA_NFCENF_SERIE: TIntegerField;
    fdqryLISTA_NFCENF_NUMERO: TIntegerField;
    fdqryLISTA_NFCENF_DT_EMISSAO: TDateField;
    fdqryLISTA_NFCENF_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_NFCENF_CLIENTE: TIntegerField;
    fdqryLISTA_NFCENF_VOLUME: TIntegerField;
    fdqryLISTA_NFCENF_VALOR_TOTAL: TBCDField;
    fdqryLISTA_NFCENFE_CAMINHO_PDF: TStringField;
    fdqryLISTA_NFCENFE_CAMINHO_XML: TStringField;
    fdqryLISTA_NFCECLI_RSOCIAL_NOME: TStringField;
    fdqryLISTA_NFCENF_STATUS: TStringField;
    dsTB_NFCE: TDataSource;
    fdqryPESQUISA_NFCE: TFDQuery;
    fdqryPESQUISA_NFCENF_ID: TIntegerField;
    fdqryPESQUISA_NFCENF_NUMERO: TIntegerField;
    fdqryPESQUISA_NFCENF_MODELO: TStringField;
    fdqryPESQUISA_NFCENF_SERIE: TIntegerField;
    fdqryPESQUISA_NFCENF_VALOR_TOTAL: TBCDField;
    fdqryPESQUISA_NFCENF_DESTINATARIO: TStringField;
    fdqryPESQUISA_NFCENOP_EMITIR_RECEBER: TStringField;
    fdqryPESQUISA_NFCENFE_CHAVE_ACESSO: TStringField;
    fdqryTB_NFCE_NFE: TFDQuery;
    fdqryTB_NFCE_NFENFE_EMPRESA: TIntegerField;
    fdqryTB_NFCE_NFENFE_NOTAFISCAL: TIntegerField;
    fdqryTB_NFCE_NFENFE_STATUS: TStringField;
    fdqryTB_NFCE_NFENFE_CHAVE_ACESSO: TStringField;
    fdqryTB_NFCE_NFENFE_PROTOCOLO_AUT: TStringField;
    fdqryTB_NFCE_NFENFE_RECIBO: TStringField;
    fdqryTB_NFCE_NFENFE_COD_RETORNO: TIntegerField;
    fdqryTB_NFCE_NFENFE_MSG_RETORNO: TStringField;
    fdqryTB_NFCE_NFENFE_CAMINHO_PDF: TStringField;
    fdqryTB_NFCE_NFENFE_CAMINHO_XML: TStringField;
    fdqryTB_NFCE_NFENFE_CAMINHO_XML_AUT: TStringField;
    fdqryTB_NFCE_NFENFE_CAMINHO_XML_CANC: TStringField;
    fdqryTB_NFCE_NFENFE_DATA_HORA_CANC: TSQLTimeStampField;
    fdqryTB_NFCE_NFENFE_MOTIVO_CANCELAMENTO: TStringField;
    fdqryTB_NFCE_NFENFE_USUARIO: TIntegerField;
    fdqryTB_NFCE_NFENFE_PROTOCOLO_CANC: TStringField;
    fdqryTB_NFCE_NFENFE_USUARIO_CANCEL: TIntegerField;
    fdqryTB_NFCE_NFENFE_AMBIENTE: TIntegerField;
    fdqryTB_NFCE_NFENFE_FORMA_EMISSAO: TIntegerField;
    fdqryTB_NFCE_NFENFE_CAMINHO_XML_CCE: TStringField;
    fdqryTB_NFCE_NFENFE_DATA_HORA_CCE: TSQLTimeStampField;
    fdqryTB_NFCE_NFENFE_PROTOCOLO_CCE: TStringField;
    fdqryTB_NFCE_NFENFE_SEQUENCIA_CCE: TIntegerField;
    fdqryTB_NFCE_NFENFE_DATA_HORA_TRANS: TSQLTimeStampField;
    fdqryTB_NFCE_NFENFE_XML: TBlobField;
    fdqryTB_NFCE_NFENFE_XML_CANC: TBlobField;
    fdqryTB_NFCE_NFENFE_XML_CCE: TBlobField;
    dsTB_NFCE_NFE: TDataSource;
    fdmtbMSG_FISCAIS: TFDMemTable;
    fdmtbMSG_FISCAISMSG_ID: TIntegerField;
    fdmtbMSG_FISCAISMSG_MENSAGEM: TStringField;
    fdqryTB_NFCE_ITEM: TFDQuery;
    fdqryTB_NFCE_ITEMNFI_EMPRESA: TIntegerField;
    fdqryTB_NFCE_ITEMNFI_NOTA_FISCAL: TIntegerField;
    fdqryTB_NFCE_ITEMNFI_SEQUENCIA: TIntegerField;
    fdqryTB_NFCE_ITEMNFI_PRODUTO: TIntegerField;
    fdqryTB_NFCE_ITEMNFI_DESCRICAO: TStringField;
    fdqryTB_NFCE_ITEMNFI_QUANTIDADE: TFMTBCDField;
    fdqryTB_NFCE_ITEMNFI_VALOR_UNITARIO: TFMTBCDField;
    fdqryTB_NFCE_ITEMNFI_VALOR_DESCONTO: TBCDField;
    fdqryTB_NFCE_ITEMNFI_VALOR_DESPESAS: TBCDField;
    fdqryTB_NFCE_ITEMNFI_VALOR_TOTAL: TBCDField;
    fdqryTB_NFCE_ITEMNFI_CFOP: TStringField;
    fdqryTB_NFCE_ITEMNFI_NCM: TStringField;
    fdqryTB_NFCE_ITEMNFI_UNIDADE: TStringField;
    fdqryTB_NFCE_ITEMNFI_VALOR_SUB_TOTAL: TBCDField;
    fdqryTB_NFCE_ITEMNFI_VALOR_IMPOSTOS: TBCDField;
    fdqryTB_NFCE_ITEMNFI_TIPO_PRODUTO: TStringField;
    fdqryTB_NFCE_ITEMNFI_ICMS_ORIGEM: TStringField;
    fdqryTB_NFCE_ITEMNFI_ICMS_CSOSN: TStringField;
    fdqryTB_NFCE_ITEMNFI_ICMS_CST: TStringField;
    fdqryTB_NFCE_ITEMNFI_ICMS_BC: TBCDField;
    fdqryTB_NFCE_ITEMNFI_ICMS_VALOR: TBCDField;
    fdqryTB_NFCE_ITEMNFI_ICMS_ALIQ: TBCDField;
    fdqryTB_NFCE_ITEMNFI_ICMS_CRED_ALIQ: TBCDField;
    fdqryTB_NFCE_ITEMNFI_ICMS_CRED_VALOR: TBCDField;
    fdqryTB_NFCE_ITEMNFI_ICMS_ST_BC: TBCDField;
    fdqryTB_NFCE_ITEMNFI_ICMS_ST_VALOR: TBCDField;
    fdqryTB_NFCE_ITEMNFI_ICMS_ST_ALIQ: TBCDField;
    fdqryTB_NFCE_ITEMNFI_IPI_CST: TStringField;
    fdqryTB_NFCE_ITEMNFI_IPI_VALOR: TBCDField;
    fdqryTB_NFCE_ITEMNFI_IPI_ALIQ: TBCDField;
    fdqryTB_NFCE_ITEMNFI_FCP_BC: TBCDField;
    fdqryTB_NFCE_ITEMNFI_PERC_ST: TBCDField;
    fdqryTB_NFCE_ITEMNFI_FCP_ST_RET_VALOR: TBCDField;
    fdqryTB_NFCE_ITEMNFI_FCP_ST_RET_ALIQ: TBCDField;
    fdqryTB_NFCE_ITEMNFI_FCP_ST_RET_BC: TBCDField;
    fdqryTB_NFCE_ITEMNFI_FCP_ST_VALOR: TBCDField;
    fdqryTB_NFCE_ITEMNFI_FCP_ST_ALIQ: TBCDField;
    fdqryTB_NFCE_ITEMNFI_FCP_ST_BC: TBCDField;
    fdqryTB_NFCE_ITEMNFI_FCP_ICMS_VALOR: TBCDField;
    fdqryTB_NFCE_ITEMNFI_FCP_ICMS_ALIQ: TBCDField;
    fdqryTB_NFCE_ITEMNFI_FCP_ICMS_BC: TBCDField;
    fdqryTB_NFCE_ITEMNFI_PIS_CST: TStringField;
    fdqryTB_NFCE_ITEMNFI_PIS_BC: TBCDField;
    fdqryTB_NFCE_ITEMNFI_PIS_ALIQ: TBCDField;
    fdqryTB_NFCE_ITEMNFI_PIS_VALOR: TBCDField;
    fdqryTB_NFCE_ITEMNFI_CONFINS_CST: TStringField;
    fdqryTB_NFCE_ITEMNFI_CONFINS_BC: TBCDField;
    fdqryTB_NFCE_ITEMNFI_CONFINS_ALIQ: TBCDField;
    fdqryTB_NFCE_ITEMNFI_CONFINS_VALOR: TBCDField;
    fdqryTB_NFCE_ITEMNFI_QTDE_ESTOQUE: TFMTBCDField;
    fdqryTB_NFCE_ITEMNFI_FATOR_CONVERSAO: TStringField;
    fdqryTB_NFCE_ITEMNFI_QTDE_CONVERSAO: TBCDField;
    fdqryTB_NFCE_ITEMNFI_VALOR_SEGURO: TBCDField;
    fdqryTB_NFCE_ITEMNFI_VALOR_FRETE: TBCDField;
    fdqryTB_NFCE_ITEMNFI_ICMS_MVA: TBCDField;
    fdqryTB_NFCE_ITEMNFI_CALCULA_IMPOSTO: TStringField;
    fdqryTB_NFCE_ITEMNFI_ICMS_RED_BC: TBCDField;
    fdqryTB_NFCE_ITEMNFI_ICMS_ST_RED_BC: TBCDField;
    fdqryTB_NFCE_ITEMNFI_PESO_LIQUIDO: TBCDField;
    fdqryTB_NFCE_ITEMNFI_PESO_BRUTO: TBCDField;
    fdqryTB_NFCE_ITEMNFI_METRAGEM_CUBICA: TBCDField;
    fdqryTB_NFCE_ITEMNFI_CEST: TStringField;
    fdqryTB_NFCE_ITEMNFI_ICMS_ALIQ_UF_DEST: TBCDField;
    fdqryTB_NFCE_ITEMNFI_ICMS_PARTILHA: TBCDField;
    fdqryTB_NFCE_ITEMNFI_ICMS_VALOR_DIFAL: TBCDField;
    fdqryTB_NFCE_ITEMNFI_ICMS_VALOR_UF_DEST: TBCDField;
    fdqryTB_NFCE_ITEMNFI_ICMS_VALOR_UF_ORIGEM: TBCDField;
    fdqryTB_NFCE_ITEMNFI_FCP_ALIQ: TBCDField;
    fdqryTB_NFCE_ITEMNFI_FCP_VALOR: TBCDField;
    fdqryTB_NFCE_ITEMNFI_ICMS_BC_UF_DEST: TBCDField;
    fdqryTB_NFCE_ITEMNFI_ICMS_ALIQ_INTER: TBCDField;
    fdqryTB_NFCE_ITEMNFI_PIS_NAT_REC: TStringField;
    fdqryTB_NFCE_ITEMNFI_CONFINS_NAT_REC: TStringField;
    fdqryTB_NFCE_ITEMNFI_PEDIDO_ITEM: TIntegerField;
    fdqryTB_NFCE_ITEMNFI_PEDIDO: TStringField;
    fdqryTB_NFCE_ITEMNFI_DEV_TOTAL: TBCDField;
    fdqryTB_NFCE_ITEMNFI_DEV_PERC: TBCDField;
    fdqryTB_NFCE_ITEMNFI_DEV_VALOR_IPI: TBCDField;
    fdqryTB_NFCE_ITEMNFI_INF_ADICIONAIS: TStringField;
    dsTB_NFCE_ITEM: TDataSource;
    fdqryLISTA_NFCE_ITEM: TFDQuery;
    fdqryLISTA_NFCE_ITEMNFI_EMPRESA: TIntegerField;
    fdqryLISTA_NFCE_ITEMNFI_NOTA_FISCAL: TIntegerField;
    fdqryLISTA_NFCE_ITEMNFI_SEQUENCIA: TIntegerField;
    fdqryLISTA_NFCE_ITEMNFI_PRODUTO: TIntegerField;
    fdqryLISTA_NFCE_ITEMNFI_DESCRICAO: TStringField;
    fdqryLISTA_NFCE_ITEMNFI_QUANTIDADE: TFMTBCDField;
    fdqryLISTA_NFCE_ITEMNFI_VALOR_UNITARIO: TFMTBCDField;
    fdqryLISTA_NFCE_ITEMNFI_VALOR_DESCONTO: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_VALOR_DESPESAS: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_VALOR_SEGURO: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_VALOR_FRETE: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_VALOR_TOTAL: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_CFOP: TStringField;
    fdqryLISTA_NFCE_ITEMNFI_NCM: TStringField;
    fdqryLISTA_NFCE_ITEMNFI_UNIDADE: TStringField;
    fdqryLISTA_NFCE_ITEMPRD_DESCRICAO: TStringField;
    fdqryLISTA_NFCE_ITEMPRD_COD_BARRAS: TStringField;
    fdqryLISTA_NFCE_ITEMNFI_VALOR_SUB_TOTAL: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_TIPO_PRODUTO: TStringField;
    fdqryLISTA_NFCE_ITEMNFI_ICMS_ORIGEM: TStringField;
    fdqryLISTA_NFCE_ITEMNFI_ICMS_CSOSN: TStringField;
    fdqryLISTA_NFCE_ITEMNFI_ICMS_CST: TStringField;
    fdqryLISTA_NFCE_ITEMNFI_ICMS_BC: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_ICMS_VALOR: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_ICMS_ALIQ: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_ICMS_CRED_ALIQ: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_ICMS_CRED_VALOR: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_IPI_VALOR: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_IPI_ALIQ: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_ICMS_ST_BC: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_ICMS_ST_VALOR: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_ICMS_ST_ALIQ: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_VALOR_IMPOSTOS: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_FCP_BC: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_PERC_ST: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_FCP_ST_RET_VALOR: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_FCP_ST_RET_ALIQ: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_FCP_ST_RET_BC: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_DEV_TOTAL: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_DEV_PERC: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_DEV_VALOR_IPI: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_INF_ADICIONAIS: TStringField;
    fdqryLISTA_NFCE_ITEMNFI_FCP_ST_VALOR: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_FCP_ST_ALIQ: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_FCP_ST_BC: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_FCP_ICMS_VALOR: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_FCP_ICMS_ALIQ: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_FCP_ICMS_BC: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_IPI_CST: TStringField;
    fdqryLISTA_NFCE_ITEMNFI_PIS_CST: TStringField;
    fdqryLISTA_NFCE_ITEMNFI_PIS_BC: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_PIS_ALIQ: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_PIS_VALOR: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_CONFINS_CST: TStringField;
    fdqryLISTA_NFCE_ITEMNFI_CONFINS_BC: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_CONFINS_ALIQ: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_CONFINS_VALOR: TBCDField;
    fdqryLISTA_NFCE_ITEMCST_CSOSN: TStringField;
    fdqryLISTA_NFCE_ITEMNFI_QTDE_ESTOQUE: TFMTBCDField;
    fdqryLISTA_NFCE_ITEMNFI_FATOR_CONVERSAO: TStringField;
    fdqryLISTA_NFCE_ITEMNFI_QTDE_CONVERSAO: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_ICMS_MVA: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_ICMS_RED_BC: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_ICMS_ST_RED_BC: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_PESO_LIQUIDO: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_PESO_BRUTO: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_METRAGEM_CUBICA: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_CEST: TStringField;
    fdqryLISTA_NFCE_ITEMNFI_ICMS_ALIQ_UF_DEST: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_ICMS_PARTILHA: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_ICMS_VALOR_DIFAL: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_ICMS_VALOR_UF_DEST: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_ICMS_VALOR_UF_ORIGEM: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_FCP_ALIQ: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_FCP_VALOR: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_ICMS_BC_UF_DEST: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_ICMS_ALIQ_INTER: TBCDField;
    fdqryLISTA_NFCE_ITEMNFI_PEDIDO_ITEM: TIntegerField;
    fdqryLISTA_NFCE_ITEMNFI_PEDIDO: TStringField;
    dsLISTA_NFCE_ITEM: TDataSource;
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
    dsLISTA_RECEBIMENTO: TDataSource;
    fdqryLISTA_RECEBIMENTO: TFDQuery;
    fdqryLISTA_RECEBIMENTOREC_ID: TIntegerField;
    fdqryLISTA_RECEBIMENTOREC_EMPRESA: TIntegerField;
    fdqryLISTA_RECEBIMENTOREC_STATUS: TStringField;
    fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO: TDateField;
    fdqryLISTA_RECEBIMENTOREC_DOCUMENTO: TStringField;
    fdqryLISTA_RECEBIMENTOVALOR_DOCUMENTO: TBCDField;
    fdqryLISTA_RECEBIMENTOVALOR_ABERTO: TBCDField;
    fdqryLISTA_RECEBIMENTOREC_VALOR: TBCDField;
    fdqryLISTA_RECEBIMENTOREC_ORIGEM: TStringField;
    fdqryLISTA_RECEBIMENTOREC_ID_ORIGEM: TIntegerField;
    fdqryLISTA_RECEBIMENTOREC_VALOR_DESC_CARTAO: TBCDField;
    fdqryLISTA_RECEBIMENTOFPG_FORMA_PAGTO_NFE: TStringField;
    fdqryLISTA_NFCE_INUT: TFDQuery;
    fdqryLISTA_NFCE_INUTNFEIN_EMPRESA: TIntegerField;
    fdqryLISTA_NFCE_INUTNFEIN_MODELO: TStringField;
    fdqryLISTA_NFCE_INUTNFEIN_SERIE: TIntegerField;
    fdqryLISTA_NFCE_INUTNFEIN_NR_INICIAL: TIntegerField;
    fdqryLISTA_NFCE_INUTNFEIN_NR_FINAL: TIntegerField;
    fdqryLISTA_NFCE_INUTNFEIN_ANO: TIntegerField;
    fdqryLISTA_NFCE_INUTNFEIN_DT_INUTILIZACAO: TDateField;
    fdqryLISTA_NFCE_INUTNFEIN_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_NFCE_INUTNFEIN_JUSTIFICATIVA: TStringField;
    fdqryLISTA_NFCE_INUTNFEIN_USUARIO: TIntegerField;
    fdqryLISTA_NFCE_INUTUSU_NOME: TStringField;
    dsNFCE_INUT: TDataSource;
    fdqryLISTA_NFCECLI_EMAIL: TStringField;
    fdqryTB_NFCE_CONFEMPN_EMPRESA: TIntegerField;
    fdqryTB_NFCE_CONFEMPN_SERIE: TIntegerField;
    fdqryTB_NFCE_CONFEMPN_GERAL_FORMA_EMISSAO: TIntegerField;
    fdqryTB_NFCE_CONFEMPN_GERAL_LOGO: TStringField;
    fdqryTB_NFCE_CONFEMPN_GERAL_SALVAR_RESPOSTA: TStringField;
    fdqryTB_NFCE_CONFEMPN_GERAL_ARQUIVOS_RESPOSTA: TStringField;
    fdqryTB_NFCE_CONFEMPN_GERAL_ARQUIVOS_SCHEMA: TStringField;
    fdqryTB_NFCE_CONFEMPN_CERTIFICADO_CAMINHO: TStringField;
    fdqryTB_NFCE_CONFEMPN_WS_UF: TStringField;
    fdqryTB_NFCE_CONFEMPN_WS_AMBIENTE: TIntegerField;
    fdqryTB_NFCE_CONFEMPN_WS_PROXY_HOST: TStringField;
    fdqryTB_NFCE_CONFEMPN_WS_PROXY_PORTA: TStringField;
    fdqryTB_NFCE_CONFEMPN_WS_PROXY_USUARIO: TStringField;
    fdqryTB_NFCE_CONFEMPN_WS_PROXY_SENHA: TStringField;
    fdqryTB_NFCE_CONFEMPN_WS_SSL_TYPE: TStringField;
    fdqryTB_NFCE_CONFEMPN_DT_HR_CONT: TSQLTimeStampField;
    fdqryTB_NFCE_CONFEMPN_MOTIVO_CONT: TStringField;
    fdqryTB_NFCE_CONFEMPN_ULTIMO_NSU: TStringField;
    fdqryTB_NFCE_CONFEMPN_CAMINHO_XML_RECEBIDO: TStringField;
    fdqryTB_NFCE_CONFEMPN_ICMS_PARTILHA_UF_DEST: TBCDField;
    fdqryTB_NFCE_CONFEMPN_NFE_NR_VIAS: TIntegerField;
    fdqryTB_NFCE_CONFEMPN_NFE_PREVIEW: TStringField;
    fdqryTB_NFCE_CONFEMPN_EMAIL_HOST: TStringField;
    fdqryTB_NFCE_CONFEMPN_EMAIL_PORTA: TStringField;
    fdqryTB_NFCE_CONFEMPN_EMAIL_USUARIO: TStringField;
    fdqryTB_NFCE_CONFEMPN_EMAIL_SENHA: TStringField;
    fdqryTB_NFCE_CONFEMPN_EMAIL_ASSUNTO: TStringField;
    fdqryTB_NFCE_CONFEMPN_EMAIL_SSL: TStringField;
    fdqryTB_NFCE_CONFEMPN_EMAIL_TSL: TStringField;
    fdqryTB_NFCE_CONFEMPN_EMAIL_CONFIRMA: TStringField;
    fdqryTB_NFCE_CONFEMPN_EMAIL_THREAD: TStringField;
    fdqryTB_NFCE_CONFEMPN_CAMPOS_FAT_OBRIG: TStringField;
    fdqryTB_NFCE_CONFEMPN_DESCRICAO: TStringField;
    fdqryTB_NFCE_CONFEMPN_STATUS: TStringField;
    fdqryTB_NFCE_CONFEMPN_DATA_CADASTRO: TDateField;
    fdqryTB_NFCE_CONFEMPN_BAL_MODELO: TIntegerField;
    fdqryTB_NFCE_CONFEMPN_BAL_PORTA: TStringField;
    fdqryTB_NFCE_CONFEMPN_BAL_VELOCIDADE: TStringField;
    fdqryTB_NFCE_CONFEMPN_BAL_DATA: TStringField;
    fdqryTB_NFCE_CONFEMPN_BAL_PARITY: TIntegerField;
    fdqryTB_NFCE_CONFEMPN_BAL_STOP: TIntegerField;
    fdqryTB_NFCE_CONFEMPN_BAL_HANDSHAKE: TIntegerField;
    fdqryTB_NFCE_CONFEMPN_BAL_TIME_OUT: TIntegerField;
    fdqryTB_NFCE_CONFEMPN_BAL_MONITORAR: TStringField;
    fdqryTB_NFCE_CONFEMPN_BAL_CODIGO: TIntegerField;
    fdqryTB_NFCE_CONFEMPN_BAL_INICIO: TIntegerField;
    fdqryTB_NFCE_CONFEMPN_BAL_TAMANHO: TIntegerField;
    fdqryTB_NFCE_CONFEMPN_BAL_TRUNCAR_BALANCA: TStringField;
    fdqryTB_NFCE_CONFEMPN_BAL_BUSCA_PESO: TStringField;
    fdqryTB_NFCE_CONFEMPN_ID: TIntegerField;
    fdqryTB_NFCE_CONFEMPN_CODIGO_CONSUMIDOR: TIntegerField;
    fdqryTB_NFCE_CONFEMPN_QTDE_MAX_INTEIRO: TIntegerField;
    fdqryTB_NFCE_CONFEMPN_QTDE_MAX_FRACIONADO: TBCDField;
    fdqryTB_NFCE_CONFEMPN_VENDER_ESTOQUE_NEGATIVO: TStringField;
    fdqryLISTA_NFCE_CONFEMPN_ID: TIntegerField;
    fdqryTB_NFCE_CONFEMPN_CAMINHO_IMAGENS: TStringField;
    fdqryTB_NFCE_CONFEMPN_NOME_IMPRESSORA: TStringField;
    fdqryTB_NFCE_CONFEMPN_MODELO_IMPRESSORA: TStringField;
    ACBrBuscaPeso: TACBrBAL;
    fdqryPESQUISA_PRODUTO: TFDQuery;
    fdqryPESQUISA_PRODUTOPRD_STATUS: TStringField;
    fdqryPESQUISA_PRODUTOPRD_ID: TIntegerField;
    fdqryPESQUISA_PRODUTOPRD_COD_BARRAS: TStringField;
    fdqryPESQUISA_PRODUTOPRD_DESCRICAO: TStringField;
    fdqryPESQUISA_PRODUTOPRD_UN_VENDA: TStringField;
    fdqryPESQUISA_PRODUTOESTOQUE_PRODUTO: TBCDField;
    fdqryPESQUISA_PRODUTOPRD_PRECO_VENDA: TBCDField;
    fdqryPESQUISA_PRODUTOPRD_GRUPO: TIntegerField;
    fdqryPESQUISA_PRODUTOPRD_UTILIZAR_GRADE: TStringField;
    dsPESQUISA_PRODUTO: TDataSource;
    fdqryTB_NFCE: TFDQuery;
    fdqryTB_NFCEFC_VALOR_FCP_ICMS: TCurrencyField;
    fdqryTB_NFCEFC_VALOR_FCP_ST: TCurrencyField;
    fdqryTB_NFCEFC_VALOR_FCP_ST_RET: TCurrencyField;
    fdqryTB_NFCEFC_VALOR_FRETE: TCurrencyField;
    fdqryTB_NFCEFC_VALOR_SEGURO: TCurrencyField;
    fdqryTB_NFCEFC_TOTAL_NOTA: TFloatField;
    fdqryTB_NFCEFC_TOTAL_ACREC: TFloatField;
    fdqryTB_NFCEFC_TOTAL_DESC: TFloatField;
    fdqryTB_NFCEFC_VALOR_IPI: TFloatField;
    fdqryTB_NFCEFC_TOTAL_PRODUTOS: TFloatField;
    fdqryTB_NFCEFC_VALOR_ST: TFloatField;
    fdqryTB_NFCEFC_BC_ST: TFloatField;
    fdqryTB_NFCEFC_VALOR_ICMS: TFloatField;
    fdqryTB_NFCEFC_BC_ICMS: TFloatField;
    fdqryTB_NFCEFC_VALOR_RECEBER_APRAZO: TFloatField;
    fdqryTB_NFCEFC_VALOR_TOTAL_RECEBIDO: TFloatField;
    fdqryTB_NFCEFC_VALOR_RECEBIDO_CHEQUE: TFloatField;
    fdqryTB_NFCEFC_TOTAL_RECEBER: TCurrencyField;
    fdqryTB_NFCEFC_TOTAL_FINANCEIRO: TCurrencyField;
    fdqryTB_NFCEFC_VALOR_PIS: TCurrencyField;
    fdqryTB_NFCEFC_VALOR_COFINS: TCurrencyField;
    fdqryTB_NFCEFC_PESO_BRUTO: TCurrencyField;
    fdqryTB_NFCEFC_PESO_LIQUIDO: TCurrencyField;
    fdqryTB_NFCEFC_METRAGEM_CUBICA: TCurrencyField;
    fdqryTB_NFCEFC_VALOR_FCP: TCurrencyField;
    fdqryTB_NFCEFC_VALOR_CRED_ICMS: TCurrencyField;
    fdqryTB_NFCEFC_VALOR_ICMS_UF_ORIGEM: TCurrencyField;
    fdqryTB_NFCEFC_VALOR_ICMS_UF_DEST: TCurrencyField;
    fdqryTB_NFCEFC_TOTAL_DESPESAS: TCurrencyField;
    fdqryTB_NFCEFC_VALOR_IPI_DEV: TCurrencyField;
    fdqryPESQUISA_CONV_UNIDADE: TFDQuery;
    fdqryPESQUISA_CONV_UNIDADEPRDU_SEQUENCIA: TIntegerField;
    fdqryPESQUISA_CONV_UNIDADEPRD_DESCRICAO: TStringField;
    fdqryPESQUISA_CONV_UNIDADEPRDU_UNIDADE: TStringField;
    fdqryPESQUISA_CONV_UNIDADEPRDU_PRECO_VENDA: TBCDField;
    fdqryPESQUISA_CONV_UNIDADEPRDU_PRODUTO: TIntegerField;
    fdqryPESQUISA_CONV_UNIDADEPRDU_FATOR_CONVERSAO: TStringField;
    fdqryPESQUISA_CONV_UNIDADEPRDU_QUANTIDADE: TBCDField;
    fdqryPESQUISA_CONV_UNIDADEPRDU_COD_BARRAS: TStringField;
    dsPESQUISA_CONV_UNIDADE: TDataSource;
    fdqryTB_NFCE_ITEMNFI_STATUS: TStringField;
    fdqryTB_NFCE_ITEMNFI_COD_DIGITADO: TStringField;
    fdqryLISTA_NFCE_ITEMNFI_STATUS: TStringField;
    fdqryLISTA_NFCE_ITEMNFI_COD_DIGITADO: TStringField;
    fdqryTB_NFCENF_EMPRESA: TIntegerField;
    fdqryTB_NFCENF_ID: TIntegerField;
    fdqryTB_NFCENF_ENTRADA_SAIDA: TStringField;
    fdqryTB_NFCENF_MODELO: TStringField;
    fdqryTB_NFCENF_SERIE: TIntegerField;
    fdqryTB_NFCENF_SUBSERIE: TStringField;
    fdqryTB_NFCENF_NUMERO: TIntegerField;
    fdqryTB_NFCENF_AMBIENTE: TIntegerField;
    fdqryTB_NFCENF_FINALIDADE: TIntegerField;
    fdqryTB_NFCENF_NFE_REFERENCIADA: TStringField;
    fdqryTB_NFCENF_NOTA_FISCAL_IMPORTADA: TIntegerField;
    fdqryTB_NFCENF_DT_EMISSAO: TDateField;
    fdqryTB_NFCENF_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_NFCENF_NATUREZA_OPERACAO: TIntegerField;
    fdqryTB_NFCENF_PEDIDO_VENDA: TIntegerField;
    fdqryTB_NFCENF_CARGA: TIntegerField;
    fdqryTB_NFCENF_DATA_SAIDA: TDateField;
    fdqryTB_NFCENF_HORA_SAIDA: TTimeField;
    fdqryTB_NFCENF_CLIENTE: TIntegerField;
    fdqryTB_NFCENF_FORNECEDOR: TIntegerField;
    fdqryTB_NFCENF_VOLUME: TIntegerField;
    fdqryTB_NFCENF_ESPECIE: TStringField;
    fdqryTB_NFCENF_MARCA: TStringField;
    fdqryTB_NFCENF_NUMERACAO: TStringField;
    fdqryTB_NFCENF_PESO_LIQUIDO: TBCDField;
    fdqryTB_NFCENF_PESO_BRUTO: TBCDField;
    fdqryTB_NFCENF_TRANSPORTADOR: TIntegerField;
    fdqryTB_NFCENF_PLACA: TStringField;
    fdqryTB_NFCENF_UF_PLACA: TStringField;
    fdqryTB_NFCENF_RNTRC: TStringField;
    fdqryTB_NFCENF_TIPO_FRETE: TIntegerField;
    fdqryTB_NFCENF_FORMA_PAGTO: TIntegerField;
    fdqryTB_NFCENF_DADOS_ADICIONAIS: TBlobField;
    fdqryTB_NFCENF_DADOS_FISCAIS: TBlobField;
    fdqryTB_NFCENF_VALOR_BC_ICMS_FRETE: TBCDField;
    fdqryTB_NFCENF_ALIQ_ICMS_FRETE: TBCDField;
    fdqryTB_NFCENF_VALOR_ICMS_FRETE: TBCDField;
    fdqryTB_NFCENF_VALOR_PRODUTOS: TBCDField;
    fdqryTB_NFCENF_VALOR_BC_ICMS: TBCDField;
    fdqryTB_NFCENF_VALOR_ICMS: TBCDField;
    fdqryTB_NFCENF_VALOR_BC_ST: TBCDField;
    fdqryTB_NFCENF_VALOR_ST: TBCDField;
    fdqryTB_NFCENF_VALOR_BC_IPI: TBCDField;
    fdqryTB_NFCENF_VALOR_IPI: TBCDField;
    fdqryTB_NFCENF_VALOR_IPI_DEVOLV: TBCDField;
    fdqryTB_NFCENF_VALOR_PIS: TBCDField;
    fdqryTB_NFCENF_VALOR_COFINS: TBCDField;
    fdqryTB_NFCENF_VALOR_DESPESAS: TBCDField;
    fdqryTB_NFCENF_VALOR_DESCONTO: TBCDField;
    fdqryTB_NFCENF_VALOR_FRETE: TBCDField;
    fdqryTB_NFCENF_VALOR_SEGURO: TBCDField;
    fdqryTB_NFCENF_VALOR_TOTAL: TBCDField;
    fdqryTB_NFCENF_VALOR_FCP: TBCDField;
    fdqryTB_NFCENF_VALOR_FCP_ICMS: TBCDField;
    fdqryTB_NFCENF_VALOR_FCP_ST: TBCDField;
    fdqryTB_NFCENF_VALOR_FCP_ST_RET: TBCDField;
    fdqryTB_NFCENF_VALOR_ICMS_UF_ORIGEM: TBCDField;
    fdqryTB_NFCENF_VALOR_ICMS_UF_DEST: TBCDField;
    fdqryTB_NFCENF_VALOR_CRED_ICMS: TBCDField;
    fdqryTB_NFCENF_ALIQ_CRED_ICMS: TBCDField;
    fdqryTB_NFCENF_USUARIO: TIntegerField;
    fdqryTB_NFCENF_STATUS: TStringField;
    fdqryTB_NFCENF_VALOR_RECEBER_AVISTA: TBCDField;
    fdqryTB_NFCENF_VALOR_RECEBER_APRAZO: TBCDField;
    fdqryTB_NFCENF_VALOR_RECEBIDO_DINHEIRO: TBCDField;
    fdqryTB_NFCENF_VALOR_RECEBIDO_CARTAO: TBCDField;
    fdqryTB_NFCENF_VALOR_RECEBIDO_CHEQUE: TBCDField;
    fdqryTB_NFCENF_VALOR_TOTAL_RECEBER: TBCDField;
    fdqryTB_NFCENF_VALOR_TOTAL_RECEBIDO: TBCDField;
    fdqryTB_NFCENF_ALTERAR_DADOS_VOLUME: TStringField;
    ACBrNFe: TACBrNFe;
    fdqryTB_NFCE_CONFEMPN_ID_CSC: TStringField;
    fdqryTB_NFCE_CONFEMPN_CSC: TStringField;
    procedure fdqryTB_NFCECalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMNFCe: TDMNFCe;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TDMNFCe.fdqryTB_NFCECalcFields(DataSet: TDataSet);
var
  registro, RegistroCheque: TBookmark;
begin
  fdqryTB_NFCEFC_BC_ICMS.asFloat := 0.0;
  fdqryTB_NFCEFC_VALOR_ICMS.AsFloat := 0;
  fdqryTB_NFCEFC_BC_ST.AsFloat := 0;
  fdqryTB_NFCEFC_VALOR_ST.AsFloat := 0;
  fdqryTB_NFCEFC_TOTAL_PRODUTOS.AsFloat := 0;
  fdqryTB_NFCEFC_VALOR_IPI.AsFloat := 0;
  fdqryTB_NFCEFC_VALOR_PIS.AsFloat := 0;
  fdqryTB_NFCEFC_VALOR_COFINS.AsFloat := 0;
  fdqryTB_NFCEFC_TOTAL_DESC.AsFloat := 0;
  fdqryTB_NFCEFC_TOTAL_ACREC.AsFloat := 0;
  fdqryTB_NFCEFC_VALOR_SEGURO.AsCurrency := 0;
  fdqryTB_NFCEFC_VALOR_FRETE.AsCurrency  := 0;
  fdqryTB_NFCEFC_TOTAL_NOTA.AsFloat := 0;
  fdqryTB_NFCEFC_PESO_BRUTO.AsFloat := 0;
  fdqryTB_NFCEFC_PESO_LIQUIDO.AsFloat := 0;
  fdqryTB_NFCEFC_METRAGEM_CUBICA.AsFloat := 0;
  fdqryTB_NFCEFC_VALOR_CRED_ICMS.AsFloat := 0;

  fdqryTB_NFCEFC_VALOR_FCP.AsFloat := 0;
  fdqryTB_NFCEFC_VALOR_FCP_ICMS.AsFloat := 0;
  fdqryTB_NFCEFC_VALOR_FCP_ST.AsFloat := 0;
  fdqryTB_NFCEFC_VALOR_FCP_ST_RET.AsFloat := 0;
  fdqryTB_NFCEFC_VALOR_ICMS_UF_ORIGEM.AsFloat := 0;
  fdqryTB_NFCEFC_VALOR_ICMS_UF_DEST.AsFloat := 0;

  fdqryTB_NFCEFC_VALOR_IPI_DEV.AsFloat := 0;

  registro := fdqryLISTA_NFCE_ITEM.GetBookmark;
  fdqryLISTA_NFCE_ITEM.DisableControls;
  fdqryLISTA_NFCE_ITEM.First;
  while not(fdqryLISTA_NFCE_ITEM.Eof) do
  begin
    fdqryTB_NFCEFC_BC_ICMS.AsFloat := fdqryTB_NFCEFC_BC_ICMS.AsFloat +
                                      fdqryLISTA_NFCE_ITEMNFI_ICMS_BC.AsFloat;

    fdqryTB_NFCEFC_VALOR_ICMS.AsFloat := fdqryTB_NFCEFC_VALOR_ICMS.AsFloat +
                                         fdqryLISTA_NFCE_ITEMNFI_ICMS_VALOR.AsFloat;

    fdqryTB_NFCEFC_VALOR_CRED_ICMS.AsFloat := fdqryTB_NFCEFC_VALOR_CRED_ICMS.AsFloat +
                                              fdqryLISTA_NFCE_ITEMNFI_ICMS_CRED_VALOR.AsFloat;

    fdqryTB_NFCEFC_VALOR_FCP.AsFloat := fdqryTB_NFCEFC_VALOR_FCP.AsFloat +
                                        fdqryLISTA_NFCE_ITEMNFI_FCP_VALOR.AsFloat;

    fdqryTB_NFCEFC_VALOR_ICMS_UF_ORIGEM.AsFloat := fdqryTB_NFCEFC_VALOR_ICMS_UF_ORIGEM.AsFloat +
                                                   fdqryLISTA_NFCE_ITEMNFI_ICMS_VALOR_UF_ORIGEM.AsFloat;

    fdqryTB_NFCEFC_VALOR_ICMS_UF_DEST.AsFloat := fdqryTB_NFCEFC_VALOR_ICMS_UF_DEST.AsFloat +
                                                 fdqryLISTA_NFCE_ITEMNFI_ICMS_VALOR_UF_DEST.AsFloat;

    fdqryTB_NFCEFC_BC_ST.AsFloat := fdqryTB_NFCEFC_BC_ST.AsFloat +
                                    fdqryLISTA_NFCE_ITEMNFI_ICMS_ST_BC.AsFloat;

    fdqryTB_NFCEFC_VALOR_ST.AsFloat := fdqryTB_NFCEFC_VALOR_ST.AsFloat +
                                       fdqryLISTA_NFCE_ITEMNFI_ICMS_ST_VALOR.AsFloat;

    fdqryTB_NFCEFC_TOTAL_PRODUTOS.AsFloat := fdqryTB_NFCEFC_TOTAL_PRODUTOS.AsFloat +
                                             fdqryLISTA_NFCE_ITEMNFI_VALOR_SUB_TOTAL.AsFloat;

    fdqryTB_NFCEFC_VALOR_FCP_ICMS.AsFloat := fdqryTB_NFCEFC_VALOR_FCP_ICMS.AsFloat +
                                             fdqryLISTA_NFCE_ITEMNFI_FCP_ICMS_VALOR.AsFloat;

    fdqryTB_NFCEFC_VALOR_FCP_ST.AsFloat := fdqryTB_NFCEFC_VALOR_FCP_ST.AsFloat +
                                           fdqryLISTA_NFCE_ITEMNFI_FCP_ST_VALOR.AsFloat;

    fdqryTB_NFCEFC_VALOR_FCP_ST_RET.AsFloat := fdqryTB_NFCEFC_VALOR_FCP_ST_RET.AsFloat +
                                               fdqryLISTA_NFCE_ITEMNFI_FCP_ST_RET_VALOR.AsFloat;

    fdqryTB_NFCEFC_VALOR_IPI.AsFloat := fdqryTB_NFCEFC_VALOR_IPI.AsFloat +
                                        fdqryLISTA_NFCE_ITEMNFI_IPI_VALOR.AsFloat;

    fdqryTB_NFCEFC_VALOR_IPI_DEV.AsFloat := fdqryTB_NFCEFC_VALOR_IPI_DEV.AsFloat +
                                            fdqryLISTA_NFCE_ITEMNFI_DEV_VALOR_IPI.AsFloat;

    fdqryTB_NFCEFC_VALOR_PIS.AsFloat := fdqryTB_NFCEFC_VALOR_PIS.AsFloat +
                                        fdqryLISTA_NFCE_ITEMNFI_PIS_VALOR.AsFloat;

    fdqryTB_NFCEFC_VALOR_COFINS.AsFloat := fdqryTB_NFCEFC_VALOR_COFINS.AsFloat +
                                           fdqryLISTA_NFCE_ITEMNFI_CONFINS_VALOR.AsFloat;

    fdqryTB_NFCEFC_TOTAL_DESC.AsFloat := fdqryTB_NFCEFC_TOTAL_DESC.AsFloat +
                                         fdqryLISTA_NFCE_ITEMNFI_VALOR_DESCONTO.AsFloat;

    fdqryTB_NFCEFC_TOTAL_ACREC.AsFloat := fdqryTB_NFCEFC_TOTAL_ACREC.AsFloat
                                          + fdqryLISTA_NFCE_ITEMNFI_VALOR_DESPESAS.AsFloat;

    fdqryTB_NFCEFC_VALOR_SEGURO.AsCurrency := fdqryTB_NFCEFC_VALOR_SEGURO.AsCurrency
                                               + fdqryLISTA_NFCE_ITEMNFI_VALOR_SEGURO.AsCurrency;

    fdqryTB_NFCEFC_VALOR_FRETE.AsCurrency := fdqryTB_NFCEFC_VALOR_FRETE.AsCurrency
                                               + fdqryLISTA_NFCE_ITEMNFI_VALOR_FRETE.AsCurrency;

    fdqryTB_NFCEFC_TOTAL_NOTA.AsFloat := fdqryTB_NFCEFC_TOTAL_NOTA.AsFloat +
                                              fdqryLISTA_NFCE_ITEMNFI_VALOR_TOTAL.AsFloat;

    fdqryTB_NFCEFC_PESO_BRUTO.AsFloat := fdqryTB_NFCEFC_PESO_BRUTO.AsFloat +
                                              (fdqryLISTA_NFCE_ITEMNFI_PESO_BRUTO.AsFloat * fdqryLISTA_NFCE_ITEMNFI_QUANTIDADE.AsFloat);

    fdqryTB_NFCEFC_PESO_LIQUIDO.AsFloat := fdqryTB_NFCEFC_PESO_LIQUIDO.AsFloat +
                                              (fdqryLISTA_NFCE_ITEMNFI_PESO_LIQUIDO.AsFloat * fdqryLISTA_NFCE_ITEMNFI_QUANTIDADE.AsFloat);

    fdqryTB_NFCEFC_METRAGEM_CUBICA.AsFloat := fdqryTB_NFCEFC_METRAGEM_CUBICA.AsFloat +
                                              (fdqryLISTA_NFCE_ITEMNFI_METRAGEM_CUBICA.AsFloat * fdqryLISTA_NFCE_ITEMNFI_QUANTIDADE.AsFloat);

    fdqryLISTA_NFCE_ITEM.Next;
  end;
  fdqryLISTA_NFCE_ITEM.EnableControls;
  if (Registro <> nil) and (fdqryLISTA_NFCE_ITEM.RecordCount > 0) then
  begin
    fdqryLISTA_NFCE_ITEM.GotoBookmark(Registro);
    fdqryLISTA_NFCE_ITEM.FreeBookmark(Registro);
  end;
  fdqryTB_NFCEFC_TOTAL_NOTA.AsFloat := fdqryTB_NFCEFC_TOTAL_NOTA.AsFloat;

  // Financeiro
  fdqryTB_NFCEFC_VALOR_RECEBIDO_CHEQUE.AsFloat := 0;
  fdqryTB_NFCEFC_VALOR_TOTAL_RECEBIDO.AsFloat := 0;
  fdqryTB_NFCEFC_VALOR_RECEBER_APRAZO.AsFloat := 0;
  fdqryTB_NFCEFC_TOTAL_RECEBER.AsFloat        := 0;
  fdqryTB_NFCEFC_TOTAL_FINANCEIRO.AsFloat     := 0;

  // Cheques Recebidos
  registro := fdqryLISTA_CHEQUE_RECEBIDO.GetBookmark;
  fdqryLISTA_CHEQUE_RECEBIDO.DisableControls;
  fdqryLISTA_CHEQUE_RECEBIDO.First;
  while not(fdqryLISTA_CHEQUE_RECEBIDO.Eof) do
  begin
    fdqryTB_NFCEFC_VALOR_RECEBIDO_CHEQUE.AsFloat := (fdqryTB_NFCEFC_VALOR_RECEBIDO_CHEQUE.AsFloat
                                                     + fdqryLISTA_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE.AsFloat);

    fdqryLISTA_CHEQUE_RECEBIDO.Next;
  end;
  fdqryLISTA_CHEQUE_RECEBIDO.EnableControls;
  if (Registro <> nil) and (fdqryLISTA_CHEQUE_RECEBIDO.RecordCount > 0) then
  begin
    fdqryLISTA_CHEQUE_RECEBIDO.GotoBookmark(Registro);
    fdqryLISTA_CHEQUE_RECEBIDO.FreeBookmark(Registro);
  end;

  // Recebidos
  if (fdqryLISTA_RECEBIMENTO.Active) then
  begin
    registro := fdqryLISTA_RECEBIMENTO.GetBookmark;
    fdqryLISTA_RECEBIMENTO.DisableControls;
    fdqryLISTA_RECEBIMENTO.First;
    while not(fdqryLISTA_RECEBIMENTO.Eof) do
    begin
      fdqryTB_NFCEFC_TOTAL_RECEBER.AsFloat := (fdqryTB_NFCEFC_TOTAL_RECEBER.AsFloat
                                               + fdqryLISTA_RECEBIMENTOVALOR_DOCUMENTO.AsFloat);

      fdqryTB_NFCEFC_TOTAL_FINANCEIRO.AsFloat := (fdqryTB_NFCEFC_TOTAL_FINANCEIRO.AsFloat
                                                  + fdqryLISTA_RECEBIMENTOREC_VALOR.AsFloat);

      fdqryLISTA_RECEBIMENTO.Next;
    end;
    fdqryLISTA_RECEBIMENTO.EnableControls;
    if (Registro <> nil) and (fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
    begin
      fdqryLISTA_RECEBIMENTO.GotoBookmark(Registro);
      fdqryLISTA_RECEBIMENTO.FreeBookmark(Registro);
    end;

    // Total Recebido
    fdqryTB_NFCEFC_VALOR_TOTAL_RECEBIDO.AsFloat := (fdqryTB_NFCEFC_VALOR_RECEBIDO_CHEQUE.AsFloat
                                                    + fdqryTB_NFCENF_VALOR_RECEBIDO_DINHEIRO.AsFloat
                                                    + fdqryTB_NFCENF_VALOR_RECEBIDO_CARTAO.AsFloat);
    // Valor a Receber à Prazo
    fdqryTB_NFCEFC_VALOR_RECEBER_APRAZO.AsFloat := (fdqryTB_NFCEFC_TOTAL_RECEBER.AsFloat
                                                    - fdqryTB_NFCEFC_VALOR_TOTAL_RECEBIDO.AsFloat);
  end;
end;

end.
