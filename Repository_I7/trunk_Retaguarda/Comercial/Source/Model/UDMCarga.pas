unit UDMCarga;

interface

uses
  System.SysUtils, System.Classes,

  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, RDprint, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, UDMBase, System.StrUtils,
  frxClass, frxDBSet;

type
  TDMCarga = class(TDataModule)
    fdtrnsCarga: TFDTransaction;
    fdqryLISTA_CARGA: TFDQuery;
    fdqryTB_CARGA: TFDQuery;
    dsLISTA_CARGA: TDataSource;
    dsTB_CARGA: TDataSource;
    fdqryLISTA_CARGACARG_EMPRESA: TIntegerField;
    fdqryLISTA_CARGACARG_ID: TIntegerField;
    fdqryLISTA_CARGACARG_DT_EMISSAO: TDateField;
    fdqryLISTA_CARGACARG_DT_FATURAMENTO: TSQLTimeStampField;
    fdqryLISTA_CARGACARG_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_CARGACARG_DT_SAIDA: TDateField;
    fdqryLISTA_CARGACARG_HORA_SAIDA: TTimeField;
    fdqryLISTA_CARGACARG_QTDE_PEDIDOS: TIntegerField;
    fdqryLISTA_CARGACARG_USUARIO: TIntegerField;
    fdqryLISTA_CARGACARG_VALOR_TOTAL: TBCDField;
    fdqryLISTA_CARGACARG_VOLUMES: TIntegerField;
    fdqryLISTA_CARGACARG_TRANSPORTADOR: TIntegerField;
    fdqryLISTA_CARGACARG_METRAGEM: TBCDField;
    fdqryLISTA_CARGACARG_PESO_BRUTO: TBCDField;
    fdqryLISTA_CARGACARG_PESO_LIQUIDO: TBCDField;
    fdqryLISTA_CARGACARG_PLACA: TStringField;
    fdqryLISTA_CARGACARG_UF: TStringField;
    fdqryTB_CARGACARG_EMPRESA: TIntegerField;
    fdqryTB_CARGACARG_ID: TIntegerField;
    fdqryTB_CARGACARG_DT_EMISSAO: TDateField;
    fdqryTB_CARGACARG_DT_FATURAMENTO: TSQLTimeStampField;
    fdqryTB_CARGACARG_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_CARGACARG_DT_SAIDA: TDateField;
    fdqryTB_CARGACARG_HORA_SAIDA: TTimeField;
    fdqryTB_CARGACARG_QTDE_PEDIDOS: TIntegerField;
    fdqryTB_CARGACARG_USUARIO: TIntegerField;
    fdqryTB_CARGACARG_VALOR_TOTAL: TBCDField;
    fdqryTB_CARGACARG_VOLUMES: TIntegerField;
    fdqryTB_CARGACARG_TRANSPORTADOR: TIntegerField;
    fdqryTB_CARGACARG_METRAGEM: TBCDField;
    fdqryTB_CARGACARG_PESO_BRUTO: TBCDField;
    fdqryTB_CARGACARG_PESO_LIQUIDO: TBCDField;
    fdqryTB_CARGACARG_PLACA: TStringField;
    fdqryTB_CARGACARG_UF: TStringField;
    fdqryTB_CARGACARG_TIPO_FRETE: TIntegerField;
    fdqryTB_CARGACARG_STATUS: TStringField;
    fdqryTB_CARGACARG_AJUDANTE: TStringField;
    fdqryLISTA_CARGACARG_STATUS: TStringField;
    fdqryLISTA_CARGATRANSP_RSOCIAL_NOME: TStringField;
    fdqryLISTA_CARGA_ITEM: TFDQuery;
    fdqryTB_CARGA_ITEM: TFDQuery;
    dsLISTA_CARGA_ITEM: TDataSource;
    dsTB_CARGA_ITEM: TDataSource;
    dtfldLISTA_CARGA_ITEMPEV_DT_EMISSAO: TDateField;
    fdqryLISTA_CARGA_ITEMEST_SIGLA: TStringField;
    fdqryLISTA_CARGA_ITEMCID_NOME: TStringField;
    fdqryLISTA_CARGA_ITEMCARGI_SEQUENCIA: TIntegerField;
    fdqryLISTA_CARGA_ITEMCARGI_PEDIDO: TIntegerField;
    fdqryTB_CARGA_ITEMCARGI_EMPRESA: TIntegerField;
    fdqryTB_CARGA_ITEMCARGI_CARGA: TIntegerField;
    fdqryTB_CARGA_ITEMCARGI_PEDIDO: TIntegerField;
    fdqryTB_CARGA_ITEMCARGI_SEQUENCIA: TIntegerField;
    fdqryLISTA_CARGA_ITEMVDR_FANTASIA_APELIDO: TStringField;
    fdqryLISTA_CARGACARG_TIPO_FRETE: TStringField;
    fdqryTB_CARGAFC_VALOR_TOTAL: TCurrencyField;
    fdqryTB_CARGAFC_QTDE_PEDIDOS: TCurrencyField;
    fdqryTB_CARGAFC_VOLUMES: TCurrencyField;
    fdqryTB_CARGAFC_METRAGEM: TCurrencyField;
    fdqryTB_CARGAFC_PESO_BRUTO: TCurrencyField;
    fdqryTB_CARGAFC_PESO_LIQUIDO: TCurrencyField;
    fdqryLISTA_CARGA_ITEMPEV_VALOR_TOTAL: TBCDField;
    fdqryLISTA_CARGA_ITEMPEV_PESO_BRUTO: TBCDField;
    fdqryLISTA_CARGA_ITEMPEV_PESO_LIQUIDO: TBCDField;
    fdqryLISTA_CARGA_ITEMPEV_VOLUME: TIntegerField;
    rdprntCarga: TRDprint;
    fdqryLISTA_CARGA_ITEMPEV_ID: TIntegerField;
    fdqryLISTA_CARGA_ITEMCARGI_EMPRESA: TIntegerField;
    fdqryLISTA_CARGA_ITEMCARGI_CARGA: TIntegerField;
    fdqryLISTA_CARGA_ITEMCLI_ENDERECO: TStringField;
    fdqryTB_PEDIDO_VENDA: TFDQuery;
    fdqryTB_PEDIDO_VENDAPEV_EMPRESA: TIntegerField;
    fdqryTB_PEDIDO_VENDAPEV_ID: TIntegerField;
    fdqryTB_PEDIDO_VENDAPEV_DT_EMISSAO: TDateField;
    fdqryTB_PEDIDO_VENDAPEV_CLIENTE: TIntegerField;
    fdqryTB_PEDIDO_VENDAPEV_VENDEDOR: TIntegerField;
    fdqryTB_PEDIDO_VENDAPEV_OBSERVACAO: TStringField;
    fdqryTB_PEDIDO_VENDAPEV_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_PEDIDO_VENDAPEV_USUARIO: TIntegerField;
    fdqryTB_PEDIDO_VENDAPEV_SUB_TOTAL: TBCDField;
    fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL: TBCDField;
    fdqryTB_PEDIDO_VENDAPEV_VALOR_DESCONTO: TBCDField;
    fdqryTB_PEDIDO_VENDAPEV_VALOR_ACRESCIMO: TBCDField;
    fdqryTB_PEDIDO_VENDAPEV_STATUS: TStringField;
    fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO: TIntegerField;
    fdqryTB_PEDIDO_VENDAPEV_QTDE_ITENS: TIntegerField;
    fdqryTB_PEDIDO_VENDAPEV_VALOR_COMISSAO: TBCDField;
    fdqryTB_PEDIDO_VENDAPEV_COD_PED_CLIENTE: TStringField;
    fdqryTB_PEDIDO_VENDAPEV_COD_PED_VENDEDOR: TStringField;
    fdqryTB_PEDIDO_VENDAPEV_DT_FATURAMENTO: TDateField;
    fdqryTB_PEDIDO_VENDAPEV_DT_ENTREGA: TDateField;
    fdqryTB_PEDIDO_VENDAPEV_AJUSTE: TBCDField;
    fdqryTB_PEDIDO_VENDAPEV_COMISSAO: TBCDField;
    fdqryTB_PEDIDO_VENDAPEV_TIPO_FRETE: TIntegerField;
    fdqryTB_PEDIDO_VENDAPEV_TRANSPORTADOR: TIntegerField;
    fdqryTB_PEDIDO_VENDAPEV_MENSAGEM_ALERTA: TBlobField;
    fdqryTB_PEDIDO_VENDAPEV_LIMITE_CREDITO: TBCDField;
    fdqryTB_PEDIDO_VENDAPEV_LIMITE_DISPONIVEL: TBCDField;
    fdqryTB_PEDIDO_VENDAPEV_LIMITE_UTILIZADO: TBCDField;
    fdqryTB_PEDIDO_VENDAPEV_DT_SAIDA: TDateField;
    fdqryTB_PEDIDO_VENDAPEV_TOTAL_NOTA: TBCDField;
    fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL: TIntegerField;
    fdqryTB_PEDIDO_VENDAPEV_RECEPCAO_PEDIDO: TIntegerField;
    fdqryTB_PEDIDO_VENDAPEV_VOLUME: TIntegerField;
    fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBER_AVISTA: TBCDField;
    fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBER_APRAZO: TBCDField;
    fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO: TBCDField;
    fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CARTAO: TBCDField;
    fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CHEQUE: TBCDField;
    fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO: TBCDField;
    fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBIDO: TBCDField;
    fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO: TIntegerField;
    fdqryTB_PEDIDO_VENDAPEV_VALOR_IMPOSTO: TBCDField;
    fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO: TIntegerField;
    fdqryTB_PEDIDO_VENDAPEV_ACRESC_DESC_NF: TStringField;
    fdqryTB_PEDIDO_VENDAPEV_TIPO_DESCONTO: TStringField;
    fdqryTB_PEDIDO_VENDAPEV_DESCONTO: TBCDField;
    fdqryTB_PEDIDO_VENDAPEV_VALOR_DESC_RAT: TBCDField;
    dsTB_PEDIDO_VENDA: TDataSource;
    fdqryTB_PEDIDO_VENDAPEV_PESO_BRUTO: TBCDField;
    fdqryTB_PEDIDO_VENDAPEV_PESO_LIQUIDO: TBCDField;
    fdqryTB_PEDIDO_VENDACLI_RSOCIAL_NOME: TStringField;
    fdqryTB_PEDIDO_VENDACLI_FANTASIA_APELIDO: TStringField;
    fdqryTB_PEDIDO_VENDACLI_ENDERECO: TStringField;
    fdqryTB_PEDIDO_VENDACLI_NUMERO: TStringField;
    fdqryTB_PEDIDO_VENDACLI_BAIRRO: TStringField;
    fdqryTB_PEDIDO_VENDACLI_COMPLEMENTO: TStringField;
    fdqryTB_PEDIDO_VENDACID_NOME: TStringField;
    fdqryTB_PEDIDO_VENDAEST_SIGLA: TStringField;
    fdqryTB_PEDIDO_VENDAVDR_FANTASIA_APELIDO: TStringField;
    fdqryTB_CARGACARG_OBSERVACAO: TStringField;
    fdqryLISTA_CARGA_ITEMPEV_CLIENTE: TIntegerField;
    fdqryLISTA_CARGA_ITEMCLI_RSOCIAL_NOME: TStringField;
    fdqryLISTA_CARGA_ITEMPEV_VENDEDOR: TIntegerField;
    fdqryIMPRIMIR_CARGA: TFDQuery;
    fdqryIMPRIMIR_CARGA_ITEM: TFDQuery;
    fdqryIMPRIMIR_CARGA_ITEMPEV_ID: TIntegerField;
    fdqryIMPRIMIR_CARGA_ITEMPEV_DT_EMISSAO: TDateField;
    fdqryIMPRIMIR_CARGA_ITEMPEV_CLIENTE: TIntegerField;
    fdqryIMPRIMIR_CARGA_ITEMCLI_RSOCIAL_NOME: TStringField;
    fdqryIMPRIMIR_CARGA_ITEMEST_SIGLA: TStringField;
    fdqryIMPRIMIR_CARGA_ITEMCID_NOME: TStringField;
    fdqryIMPRIMIR_CARGA_ITEMCARGI_EMPRESA: TIntegerField;
    fdqryIMPRIMIR_CARGA_ITEMCARGI_CARGA: TIntegerField;
    fdqryIMPRIMIR_CARGA_ITEMCARGI_SEQUENCIA: TIntegerField;
    fdqryIMPRIMIR_CARGA_ITEMCARGI_PEDIDO: TIntegerField;
    fdqryIMPRIMIR_CARGA_ITEMPEV_VALOR_TOTAL: TBCDField;
    fdqryIMPRIMIR_CARGA_ITEMPEV_PESO_BRUTO: TBCDField;
    fdqryIMPRIMIR_CARGA_ITEMPEV_PESO_LIQUIDO: TBCDField;
    fdqryIMPRIMIR_CARGA_ITEMPEV_VOLUME: TIntegerField;
    fdqryIMPRIMIR_CARGA_ITEMCLI_ENDERECO: TStringField;
    fdqryIMPRIMIR_CARGA_ITEMPEV_VENDEDOR: TIntegerField;
    fdqryIMPRIMIR_CARGA_ITEMVDR_FANTASIA_APELIDO: TStringField;
    fdqryIMPRIMIR_CARGACARG_EMPRESA: TIntegerField;
    fdqryIMPRIMIR_CARGACARG_STATUS: TStringField;
    fdqryIMPRIMIR_CARGACARG_ID: TIntegerField;
    fdqryIMPRIMIR_CARGACARG_DT_EMISSAO: TDateField;
    fdqryIMPRIMIR_CARGACARG_DT_FATURAMENTO: TSQLTimeStampField;
    fdqryIMPRIMIR_CARGACARG_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryIMPRIMIR_CARGACARG_DT_SAIDA: TDateField;
    fdqryIMPRIMIR_CARGACARG_HORA_SAIDA: TTimeField;
    fdqryIMPRIMIR_CARGACARG_QTDE_PEDIDOS: TIntegerField;
    fdqryIMPRIMIR_CARGACARG_USUARIO: TIntegerField;
    fdqryIMPRIMIR_CARGACARG_VALOR_TOTAL: TBCDField;
    fdqryIMPRIMIR_CARGACARG_VOLUMES: TIntegerField;
    fdqryIMPRIMIR_CARGACARG_TRANSPORTADOR: TIntegerField;
    fdqryIMPRIMIR_CARGATRANSP_RSOCIAL_NOME: TStringField;
    fdqryIMPRIMIR_CARGACARG_TIPO_FRETE: TStringField;
    fdqryIMPRIMIR_CARGACARG_METRAGEM: TBCDField;
    fdqryIMPRIMIR_CARGACARG_PESO_BRUTO: TBCDField;
    fdqryIMPRIMIR_CARGACARG_PESO_LIQUIDO: TBCDField;
    fdqryIMPRIMIR_CARGACARG_PLACA: TStringField;
    fdqryIMPRIMIR_CARGACARG_UF: TStringField;
    fdqryIMPRIMIR_CARGACARG_AJUDANTE: TStringField;
    fdqryIMPRIMIR_CARGA_ITEMFPG_DESCRICAO: TStringField;
    fdqryIMPRIMIR_CARGACARG_OBSERVACAO: TStringField;
    fdqryLISTA_CARGA_ITEMPEV_STATUS: TStringField;
    fdqryLISTA_NOTA_FISCAL: TFDQuery;
    fdqryLISTA_NOTA_FISCALNF_EMPRESA: TIntegerField;
    fdqryLISTA_NOTA_FISCALNF_ID: TIntegerField;
    fdqryLISTA_NOTA_FISCALNF_MODELO: TStringField;
    fdqryLISTA_NOTA_FISCALNF_NUMERO: TIntegerField;
    fdqryLISTA_NOTA_FISCALNF_DT_EMISSAO: TDateField;
    fdqryLISTA_NOTA_FISCALNF_NATUREZA_OPERACAO: TIntegerField;
    fdqryLISTA_NOTA_FISCALNOP_DESCRICAO_NF: TStringField;
    fdqryLISTA_NOTA_FISCALNF_PEDIDO_VENDA: TIntegerField;
    fdqryLISTA_NOTA_FISCALNF_DATA_SAIDA: TDateField;
    fdqryLISTA_NOTA_FISCALNF_HORA_SAIDA: TTimeField;
    fdqryLISTA_NOTA_FISCALNF_CLIENTE: TIntegerField;
    fdqryLISTA_NOTA_FISCALNF_VOLUME: TIntegerField;
    fdqryLISTA_NOTA_FISCALNF_PESO_LIQUIDO: TBCDField;
    fdqryLISTA_NOTA_FISCALNF_PESO_BRUTO: TBCDField;
    fdqryLISTA_NOTA_FISCALNF_TIPO_FRETE: TIntegerField;
    fdqryLISTA_NOTA_FISCALNF_FORMA_PAGTO: TIntegerField;
    fdqryLISTA_NOTA_FISCALNF_VALOR_PRODUTOS: TBCDField;
    fdqryLISTA_NOTA_FISCALNF_VALOR_BC_ICMS: TBCDField;
    fdqryLISTA_NOTA_FISCALNF_VALOR_ICMS: TBCDField;
    fdqryLISTA_NOTA_FISCALNF_VALOR_BC_ST: TBCDField;
    fdqryLISTA_NOTA_FISCALNF_VALOR_ST: TBCDField;
    fdqryLISTA_NOTA_FISCALNF_VALOR_BC_IPI: TBCDField;
    fdqryLISTA_NOTA_FISCALNF_VALOR_IPI: TBCDField;
    fdqryLISTA_NOTA_FISCALNF_VALOR_TOTAL: TBCDField;
    fdqryLISTA_NOTA_FISCALNF_SERIE: TIntegerField;
    fdqryLISTA_NOTA_FISCALNF_STATUS: TStringField;
    fdqryLISTA_NOTA_FISCALNFE_CAMINHO_PDF: TStringField;
    dsLISTA_NOTA_FISCAL: TDataSource;
    fdqryLISTA_NOTA_FISCALCLI_RSOCIAL_NOME: TStringField;
    fdqryLISTA_NOTA_FISCALNFE_COD_RETORNO: TIntegerField;
    fdqryLISTA_NOTA_FISCALNFE_MSG_RETORNO: TStringField;
    fdqryLISTA_NOTA_FISCALNFE_CHAVE_ACESSO: TStringField;
    fdqryLISTA_NOTA_FISCALNFE_FORMA_EMISSAO: TIntegerField;
    fdqryLISTA_NOTA_FISCALNF_VALOR_DESPESAS: TBCDField;
    fdqryLISTA_NOTA_FISCALNF_VALOR_DESCONTO: TBCDField;
    fdqryLISTA_CARGA_ITEMPEV_AJUSTE: TBCDField;
    fdqryLISTA_CARGA_ITEMFPG_DESCRICAO: TStringField;
    fdqryLISTA_CARGA_ITEMPEV_FORMA_PAGAMENTO: TIntegerField;
    fdqryLISTA_CARGA_ITEMPEV_COMISSAO: TBCDField;
    fdqryLISTA_CARGA_ITEMPEV_OBSERVACAO: TStringField;
    fdqryLISTA_CARGA_ITEMPEV_MENSAGEM_ALERTA: TBlobField;
    fdqryLISTA_NOTA_FISCALNF_SELECIONADO: TStringField;
    fdqryTB_CARGAFC_NOTAS_TRANSMITIDAS: TIntegerField;
    fdqryTB_CARGAFC_NOTAS_PENDENTES: TIntegerField;
    fdqryLISTA_CARGA_ITEMPEV_NOTA_FISCAL: TIntegerField;
    dsPESQUISA_PEDIDO_VENDA: TDataSource;
    fdqryPESQUISA_PEDIDO_VENDA: TFDQuery;
    fdqryPESQUISA_PEDIDO_VENDAPEV_STATUS: TStringField;
    fdqryPESQUISA_PEDIDO_VENDAPEV_ID: TIntegerField;
    fdqryPESQUISA_PEDIDO_VENDAPEV_DT_EMISSAO: TDateField;
    fdqryPESQUISA_PEDIDO_VENDAPEV_CLIENTE: TStringField;
    fdqryPESQUISA_PEDIDO_VENDAPEV_VALOR_TOTAL: TBCDField;
    fdqryPESQUISA_PEDIDO_VENDAPEV_CIDADE: TStringField;
    fdqryPESQUISA_PEDIDO_VENDAVDR_FANTASIA_APELIDO: TStringField;
    fdqryLISTA_NOTA_FISCALNFE_CAMINHO_XML: TStringField;
    fdqryLISTA_CARGA_ITEMPEV_METRAGEM_CUBICA: TBCDField;
    fdqryTB_CARGACARG_VEICULO: TIntegerField;
    fdqryTB_CARGACARG_KM_SAIDA: TBCDField;
    fdqryTB_CARGACARG_KM_CHEGADA: TBCDField;
    fdqryTB_CARGACARG_VALOR_PREV: TBCDField;
    fdqryTB_CARGACARG_VALOR_GASTO: TBCDField;
    fdqryTB_CARGACARG_REC_DINHEIRO: TBCDField;
    fdqryTB_CARGACARG_REC_CHEQUE: TBCDField;
    fdqryTB_CARGACARG_REC_CARTAO: TBCDField;
    fdqryTB_CARGACARG_LITROS_GASTO: TBCDField;
    fdqryTB_CARGACARG_DT_CHEGADA: TDateField;
    fdqryTB_CARGACARG_VALOR_RESTANTE: TBCDField;
    fdqryTB_CARGACARG_TOTAL_RECEBIDO: TBCDField;
    fdqryTB_CARGACARG_KM_LITRO: TBCDField;
    fdqryVALORES_RECEBER: TFDQuery;
    dsVALORES_RECEBER: TDataSource;
    fdqryVALORES_RECEBERPEV_FORMA_PAGAMENTO: TIntegerField;
    fdqryVALORES_RECEBERFPG_DESCRICAO: TStringField;
    fdqryVALORES_RECEBERVALOR_TOTAL: TBCDField;
    fdqryVALORES_RECEBERQTDE_PEDIDO: TIntegerField;
    fdqryTB_CARGACARG_VALOR_LIQUIDO: TBCDField;
    fdqryTB_CARGACARG_KM_GASTO: TBCDField;
    fdqryTB_CARGACARG_INFORMACOES_ACERTO: TStringField;
    fdqryIMPRIMIR_CARGA_PRODUTOS: TFDQuery;
    fdqryIMPRIMIR_CARGA_PRODUTOSPEVI_PRODUTO: TIntegerField;
    fdqryIMPRIMIR_CARGA_PRODUTOSPEVI_UN_VENDA: TStringField;
    fdqryIMPRIMIR_CARGA_PRODUTOSPEVI_DESCRICAO: TStringField;
    fdqryIMPRIMIR_CARGA_PRODUTOSPMAR_DESCRICAO: TStringField;
    fdqryIMPRIMIR_CARGA_PRODUTOSPGRU_DESCRICAO: TStringField;
    fdqryIMPRIMIR_CARGA_PRODUTOSQUANTIDADE: TFMTBCDField;
    fdqryIMPRIMIR_CARGAVEI_DESCRICAO: TStringField;
    fdqryIMPRIMIR_CARGAVEI_PLACA: TStringField;
    fdqryIMPRIMIR_CARGACARG_VEICULO: TIntegerField;
    fdqryLISTA_CARGA_ITEMCARGI_ORDEM_ENTREGA: TIntegerField;
    fdqryPESQUISA_PEDIDO_VENDAPEV_CARGA_ORDEM: TIntegerField;
    fdqryPESQUISA_PEDIDO_VENDAPEV_SELECIONADO: TStringField;
    fdqryPESQUISA_PEDIDO_VENDAPEV_EMPRESA: TIntegerField;
    fdqrySELECIONAR_PEDIDOS: TFDQuery;
    dsSELECIONAR_PEDIDOS: TDataSource;
    fdqrySELECIONAR_PEDIDOSPEV_ID: TIntegerField;
    fdqrySELECIONAR_PEDIDOSPEV_DT_EMISSAO: TDateField;
    fdqrySELECIONAR_PEDIDOSPEV_CLIENTE: TIntegerField;
    fdqrySELECIONAR_PEDIDOSPEV_AJUSTE: TBCDField;
    fdqrySELECIONAR_PEDIDOSCLI_RSOCIAL_NOME: TStringField;
    fdqrySELECIONAR_PEDIDOSEST_SIGLA: TStringField;
    fdqrySELECIONAR_PEDIDOSCID_NOME: TStringField;
    fdqrySELECIONAR_PEDIDOSPEV_VALOR_TOTAL: TBCDField;
    fdqrySELECIONAR_PEDIDOSPEV_PESO_BRUTO: TBCDField;
    fdqrySELECIONAR_PEDIDOSPEV_PESO_LIQUIDO: TBCDField;
    fdqrySELECIONAR_PEDIDOSPEV_METRAGEM_CUBICA: TBCDField;
    fdqrySELECIONAR_PEDIDOSPEV_VOLUME: TIntegerField;
    fdqrySELECIONAR_PEDIDOSCLI_ENDERECO: TStringField;
    fdqrySELECIONAR_PEDIDOSCLI_NUMERO: TStringField;
    fdqrySELECIONAR_PEDIDOSCLI_BAIRRO: TStringField;
    fdqrySELECIONAR_PEDIDOSCLI_COMPLEMENTO: TStringField;
    fdqrySELECIONAR_PEDIDOSCLI_REGIAO: TIntegerField;
    fdqrySELECIONAR_PEDIDOSPEV_VENDEDOR: TIntegerField;
    fdqrySELECIONAR_PEDIDOSVDR_FANTASIA_APELIDO: TStringField;
    fdqrySELECIONAR_PEDIDOSFPG_DESCRICAO: TStringField;
    fdqrySELECIONAR_PEDIDOSPEV_FORMA_PAGAMENTO: TIntegerField;
    fdqrySELECIONAR_PEDIDOSREG_DESCRICAO: TStringField;
    fdqrySELECIONAR_PEDIDOSPEV_SELECIONADO: TStringField;
    fdqrySELECIONAR_PEDIDOSPEV_CARGA_ORDEM: TIntegerField;
    fdqrySELECIONAR_PEDIDOSPEV_EMPRESA: TIntegerField;
    fdqrySELECIONAR_PEDIDOSPEV_CARGA: TIntegerField;
    fdqryLISTA_CARGA_ITEMPEV_EMPRESA: TIntegerField;
    fdqryLISTA_CARGA_ITEMCLI_REGIAO: TIntegerField;
    fdqryLISTA_CARGA_ITEMREG_DESCRICAO: TStringField;
    fdqryIMPRIMIR_CARGA_ITEMCARGI_ORDEM_ENTREGA: TIntegerField;
    fdqrySEL_PEDIDO_VENDA_ITEM: TFDQuery;
    fdqrySEL_PEDIDO_VENDA_ITEMPRD_DESCRICAO: TStringField;
    fdqrySEL_PEDIDO_VENDA_ITEMGRA_DESCRICAO: TStringField;
    fdqrySEL_PEDIDO_VENDA_ITEMPEVI_EMPRESA: TIntegerField;
    fdqrySEL_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA: TIntegerField;
    fdqrySEL_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA: TIntegerField;
    fdqrySEL_PEDIDO_VENDA_ITEMPEVI_PRODUTO: TIntegerField;
    fdqrySEL_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE: TFMTBCDField;
    fdqrySEL_PEDIDO_VENDA_ITEMPEVI_UN_VENDA: TStringField;
    fdqrySEL_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO: TBCDField;
    fdqrySEL_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO: TBCDField;
    fdqrySEL_PEDIDO_VENDA_ITEMPEVI_VALOR_FRETE: TBCDField;
    fdqrySEL_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL: TBCDField;
    fdqrySEL_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE: TFMTBCDField;
    fdqrySEL_PEDIDO_VENDA_ITEMPEVI_GRADE: TIntegerField;
    fdqrySEL_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL: TBCDField;
    fdqrySEL_PEDIDO_VENDA_ITEMPEVI_VALOR_COMISSAO: TBCDField;
    fdqrySEL_PEDIDO_VENDA_ITEMPEVI_DESCRICAO: TStringField;
    fdqrySEL_PEDIDO_VENDA_ITEMPEVI_DESCONTO: TBCDField;
    fdqrySEL_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO: TBCDField;
    fdqrySEL_PEDIDO_VENDA_ITEMPEVI_FRETE: TBCDField;
    fdqrySEL_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO: TBCDField;
    fdqrySEL_PEDIDO_VENDA_ITEMPEVI_COMISSAO: TBCDField;
    fdqrySEL_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO: TStringField;
    fdqrySEL_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO: TBCDField;
    fdqrySEL_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO: TStringField;
    fdqrySEL_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO_NF: TBCDField;
    fdqrySEL_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL_NF: TBCDField;
    fdqrySEL_PEDIDO_VENDA_ITEMPEVI_SELECIONADO: TStringField;
    fdqrySEL_PEDIDO_VENDA_ITEMESTOQUE_NF: TBCDField;
    fdqrySEL_PEDIDO_VENDA_ITEMPEVI_DESC_RATEADO: TBCDField;
    fdqrySEL_PEDIDO_VENDA_ITEMPEVI_ACRESC_RATEADO: TBCDField;
    fdqrySEL_PEDIDO_VENDA_ITEMPEVI_PESO_BRUTO: TBCDField;
    fdqrySEL_PEDIDO_VENDA_ITEMPEVI_PESO_LIQUIDO: TBCDField;
    fdqrySEL_PEDIDO_VENDA_ITEMPEVI_METRAGEM: TBCDField;
    dsSEL_PEDIDO_VENDA_ITEM: TDataSource;
    fdqrySELECIONAR_PEDIDOSPRODUTO_NEGATIVO: TIntegerField;
    fdqryLISTA_CARGA_ITEMPRODUTO_NEGATIVO: TIntegerField;
    fdqrySELECIONAR_PEDIDOSNOP_DESCRICAO: TStringField;
    fdqryIMPRIMIR_CARGA_ITEMNF_NUMERO: TIntegerField;
    fdqryTB_CARGACARG_DESCRICAO: TStringField;
    fdqryLISTA_CARGACARG_DESCRICAO: TStringField;
    fdqryIMPRIMIR_CARGACARG_DESCRICAO: TStringField;
    fdqrySELECIONAR_PEDIDOSPEV_DT_ENTREGA: TDateField;
    fdqryLISTA_CARGA_ITEMPEV_DT_ENTREGA: TDateField;
    fdqryLISTA_CARGA_ITEMFPG_ESPECIE_MOEDA: TStringField;
    fdqryIMPRIMIR_CARGA_ITEM_PROD: TFDQuery;
    fdqryIMPRIMIR_CARGA_ITEM_PRODPEVI_DESCRICAO: TStringField;
    fdqryIMPRIMIR_CARGA_ITEM_PRODPEVI_EMPRESA: TIntegerField;
    fdqryIMPRIMIR_CARGA_ITEM_PRODPEVI_PEDIDO_VENDA: TIntegerField;
    fdqryIMPRIMIR_CARGA_ITEM_PRODPEVI_SEQUENCIA: TIntegerField;
    fdqryIMPRIMIR_CARGA_ITEM_PRODPEVI_PRODUTO: TIntegerField;
    fdqryIMPRIMIR_CARGA_ITEM_PRODPEVI_QUANTIDADE: TFMTBCDField;
    fdqryIMPRIMIR_CARGA_ITEM_PRODPEVI_UN_VENDA: TStringField;
    fdqryIMPRIMIR_CARGA_ITEM_PRODPEVI_PESO_BRUTO: TBCDField;
    fdqryIMPRIMIR_CARGA_PRODUTOSPRD_LOCAL: TStringField;
    frxdbdtstIMPRIMIR_CARGA_PEDIDOS: TfrxDBDataset;
    frxCarga: TfrxReport;
    fdqryIMPRIMIR_CARGA_PEDIDOS: TFDQuery;
    fdqryIMPRIMIR_CARGA_PEDIDOSPEV_ID: TIntegerField;
    fdqryIMPRIMIR_CARGA_PEDIDOSPEV_DT_EMISSAO: TDateField;
    fdqryIMPRIMIR_CARGA_PEDIDOSPEV_CLIENTE: TIntegerField;
    fdqryIMPRIMIR_CARGA_PEDIDOSCLI_RSOCIAL_NOME: TStringField;
    fdqryIMPRIMIR_CARGA_PEDIDOSEST_SIGLA: TStringField;
    fdqryIMPRIMIR_CARGA_PEDIDOSCID_NOME: TStringField;
    fdqryIMPRIMIR_CARGA_PEDIDOSCARGI_EMPRESA: TIntegerField;
    fdqryIMPRIMIR_CARGA_PEDIDOSCARGI_CARGA: TIntegerField;
    fdqryIMPRIMIR_CARGA_PEDIDOSCARGI_SEQUENCIA: TIntegerField;
    fdqryIMPRIMIR_CARGA_PEDIDOSCARGI_PEDIDO: TIntegerField;
    fdqryIMPRIMIR_CARGA_PEDIDOSCARGI_ORDEM_ENTREGA: TIntegerField;
    fdqryIMPRIMIR_CARGA_PEDIDOSPEV_VALOR_TOTAL: TBCDField;
    fdqryIMPRIMIR_CARGA_PEDIDOSPEV_PESO_BRUTO: TBCDField;
    fdqryIMPRIMIR_CARGA_PEDIDOSPEV_PESO_LIQUIDO: TBCDField;
    fdqryIMPRIMIR_CARGA_PEDIDOSPEV_VOLUME: TIntegerField;
    fdqryIMPRIMIR_CARGA_PEDIDOSCLI_ENDERECO: TStringField;
    fdqryIMPRIMIR_CARGA_PEDIDOSPEV_VENDEDOR: TIntegerField;
    fdqryIMPRIMIR_CARGA_PEDIDOSVDR_FANTASIA_APELIDO: TStringField;
    fdqryIMPRIMIR_CARGA_PEDIDOSFPG_DESCRICAO: TStringField;
    fdqryIMPRIMIR_CARGA_PEDIDOSNF_NUMERO: TIntegerField;
    frxdbdtstIMPRIMIR_CARGA_ROMANEIO: TfrxDBDataset;
    fdqryCARGA_CONFIG: TFDQuery;
    dsCARGA_CONFIG: TDataSource;
    fdqryCARGA_CONFIGCARGC_EMPRESA: TIntegerField;
    fdqryCARGA_CONFIGCARGC_TIPO_IMPRESSAO: TStringField;
    fdqryCARGA_CONFIGCARGC_ARQUIVO_IMPRESAO: TStringField;
    fdqryIMPRIMIR_CARGA_PGTO: TFDQuery;
    frxdbdtstIMPRIMIR_CARGA_PGTO: TfrxDBDataset;
    fdqryIMPRIMIR_CARGA_PGTOREC_ID: TIntegerField;
    fdqryIMPRIMIR_CARGA_PGTOREC_CLIENTE: TIntegerField;
    fdqryIMPRIMIR_CARGA_PGTOREC_DT_EMISSAO: TDateField;
    fdqryIMPRIMIR_CARGA_PGTOREC_DT_VENCIMENTO: TDateField;
    fdqryIMPRIMIR_CARGA_PGTOREC_PRAZO: TIntegerField;
    fdqryIMPRIMIR_CARGA_PGTOREC_ORIGEM: TStringField;
    fdqryIMPRIMIR_CARGA_PGTOREC_ID_ORIGEM: TIntegerField;
    fdqryIMPRIMIR_CARGA_PGTOREC_DOCUMENTO: TStringField;
    fdqryIMPRIMIR_CARGA_PGTOPEV_ID: TIntegerField;
    fdqryIMPRIMIR_CARGA_PGTOPEV_CARGA: TIntegerField;
    fdqryIMPRIMIR_CARGA_PGTOPEV_NOTA_FISCAL: TIntegerField;
    fdqryIMPRIMIR_CARGA_PGTOPEV_FORMA_PAGAMENTO: TIntegerField;
    fdqryIMPRIMIR_CARGA_PGTOFPG_DESCRICAO: TStringField;
    fdqryIMPRIMIR_CARGA_PGTOREC_VALOR: TBCDField;
    fdqryIMPRIMIR_CARGA_ROMANEIO: TFDQuery;
    fdqry2: TIntegerField;
    fdqry3: TStringField;
    fdqry4: TIntegerField;
    fdqry5: TDateField;
    fdqry6: TSQLTimeStampField;
    fdqry7: TSQLTimeStampField;
    fdqry8: TDateField;
    fdqry9: TTimeField;
    fdqryIMPRIMIR_CARGA_ROMANEIO0: TIntegerField;
    fdqryIMPRIMIR_CARGA_ROMANEIO1: TIntegerField;
    fdqryIMPRIMIR_CARGA_ROMANEIO2: TBCDField;
    fdqryIMPRIMIR_CARGA_ROMANEIO3: TIntegerField;
    fdqryIMPRIMIR_CARGA_ROMANEIO4: TIntegerField;
    fdqryIMPRIMIR_CARGA_ROMANEIO5: TStringField;
    fdqryIMPRIMIR_CARGA_ROMANEIO6: TStringField;
    fdqryIMPRIMIR_CARGA_ROMANEIO7: TBCDField;
    fdqryIMPRIMIR_CARGA_ROMANEIO8: TBCDField;
    fdqryIMPRIMIR_CARGA_ROMANEIO9: TBCDField;
    fdqry20: TStringField;
    fdqry21: TStringField;
    fdqry22: TStringField;
    fdqry23: TStringField;
    fdqry24: TStringField;
    fdqry25: TStringField;
    fdqry26: TIntegerField;
    fdqry27: TStringField;
    fdqryIMPRIMIR_CARGA_RESUMO: TFDQuery;
    fdqryIMPRIMIR_CARGA_RESUMOFPG_ESPECIE_MOEDA: TStringField;
    fdqryIMPRIMIR_CARGA_RESUMOPEV_VALOR_TOTAL: TBCDField;
    frxdbdtstIMPRIMIR_CARGA_RESUMO: TfrxDBDataset;
    fdqryTB_CARGA_ITEMCARGI_ORDEM_ENTREGA: TIntegerField;
    fdqryCARGA_CONFIGCARGC_ENVIAR_EMAIL: TStringField;
    fdqryLISTA_NOTA_FISCALCLI_EMAIL: TStringField;
    fdqryTB_CARGACARG_RNTRC: TStringField;
    fdqryTB_CARGA_PRODUTO: TFDQuery;
    dsTB_CARGA_PRODUTO: TDataSource;
    fdqryTB_CARGA_PRODUTOCARGP_EMPRESA: TIntegerField;
    fdqryTB_CARGA_PRODUTOCARGP_SEQUENCIA: TIntegerField;
    fdqryTB_CARGA_PRODUTOCARGP_PRODUTO: TIntegerField;
    fdqryTB_CARGA_PRODUTOCARGP_QUANTIDADE: TFMTBCDField;
    fdqryTB_CARGA_PRODUTOCARGP_METRAGEM: TBCDField;
    fdqryTB_CARGA_PRODUTOCARGP_PESO_BRUTO: TBCDField;
    fdqryTB_CARGA_PRODUTOCARGP_PESO_LIQUIDO: TBCDField;
    fdqryTB_CARGA_PRODUTOCARGP_VOLUMES: TIntegerField;
    fdqryLISTA_CARGA_PRODUTO: TFDQuery;
    fdqryLISTA_CARGA_PRODUTOCARGP_EMPRESA: TIntegerField;
    fdqryLISTA_CARGA_PRODUTOCARGP_SEQUENCIA: TIntegerField;
    fdqryLISTA_CARGA_PRODUTOCARGP_PRODUTO: TIntegerField;
    fdqryLISTA_CARGA_PRODUTOCARGP_QUANTIDADE: TFMTBCDField;
    fdqryLISTA_CARGA_PRODUTOCARGP_METRAGEM: TBCDField;
    fdqryLISTA_CARGA_PRODUTOCARGP_PESO_BRUTO: TBCDField;
    fdqryLISTA_CARGA_PRODUTOCARGP_PESO_LIQUIDO: TBCDField;
    fdqryLISTA_CARGA_PRODUTOCARGP_VOLUMES: TIntegerField;
    fdqryLISTA_CARGA_PRODUTOPRD_DESCRICAO: TStringField;
    dsLISTA_CARGA_PRODUTO: TDataSource;
    fdqryCARGA_CONFIGCARGC_TIPO_CARGA: TStringField;
    fdqryTB_CARGACARG_TIPO: TStringField;
    fdqryTB_CARGA_PRODUTOCARGP_UNIDADE: TStringField;
    fdqryTB_CARGA_PRODUTOCARGP_CARGA: TIntegerField;
    fdqryLISTA_CARGA_PRODUTOCARGP_CARGA: TIntegerField;
    fdqryLISTA_CARGA_PRODUTOCARGP_UNIDADE: TStringField;
    fdqryLISTA_CARGA_PRODUTOCARGP_VALOR_UNITARIO: TBCDField;
    fdqryLISTA_CARGA_PRODUTOCARGP_VALOR_TOTAL: TBCDField;
    fdqryTB_CARGA_PRODUTOCARGP_VALOR_UNITARIO: TBCDField;
    fdqryTB_CARGA_PRODUTOCARGP_VALOR_TOTAL: TBCDField;
    fdqryLISTA_CARGA_PRODUTOQTDE_PEDIDO: TFMTBCDField;
    fdqryLISTA_CARGA_PRODUTOFC_QTDE_RESTANTE: TCurrencyField;
    procedure fdqryTB_CARGACalcFields(DataSet: TDataSet);
    procedure rdprntCargaNewPage(Sender: TObject; Pagina: Integer);
    procedure GMMapAfterPageLoaded(Sender: TObject; First: Boolean);
    procedure fdqryLISTA_CARGA_PRODUTOCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    Linha: Integer;
  end;

var
  DMCarga: TDMCarga;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UClassGlobal, UManCarga;

{$R *.dfm}

procedure TDMCarga.fdqryLISTA_CARGA_PRODUTOCalcFields(DataSet: TDataSet);
begin
  fdqryLISTA_CARGA_PRODUTOFC_QTDE_RESTANTE.AsCurrency := fdqryLISTA_CARGA_PRODUTOCARGP_QUANTIDADE.AsCurrency - fdqryLISTA_CARGA_PRODUTOQTDE_PEDIDO.AsCurrency;
end;

procedure TDMCarga.fdqryTB_CARGACalcFields(DataSet: TDataSet);
var
  registro: TBookmark;
  registroNF: TBookmark;
begin

  fdqryTB_CARGAFC_VALOR_TOTAL.AsCurrency := 0;
  fdqryTB_CARGAFC_QTDE_PEDIDOS.AsCurrency := 0;
  fdqryTB_CARGAFC_VOLUMES.AsCurrency := 0;
  fdqryTB_CARGAFC_METRAGEM.AsCurrency := 0;
  fdqryTB_CARGAFC_PESO_BRUTO.AsCurrency := 0;
  fdqryTB_CARGAFC_PESO_LIQUIDO.AsCurrency := 0;
  if (DMCarga.fdqryTB_CARGACARG_TIPO.AsString = 'PRODUTOS') then
  begin
    registro := fdqryLISTA_CARGA_PRODUTO.GetBookmark;
    fdqryLISTA_CARGA_PRODUTO.DisableControls;
    try
      fdqryLISTA_CARGA_PRODUTO.First;
      while not(fdqryLISTA_CARGA_PRODUTO.Eof) do
      begin
        //Valor todal da carga
        fdqryTB_CARGAFC_VALOR_TOTAL.AsCurrency := (fdqryTB_CARGAFC_VALOR_TOTAL.AsCurrency
                                                  + fdqryLISTA_CARGA_PRODUTOCARGP_VALOR_TOTAL.AsCurrency);


        //Peso Bruto
        fdqryTB_CARGAFC_PESO_BRUTO.AsCurrency := (fdqryTB_CARGAFC_PESO_BRUTO.AsCurrency
                                                  + (fdqryLISTA_CARGA_PRODUTOCARGP_PESO_BRUTO.AsCurrency * fdqryLISTA_CARGA_PRODUTOCARGP_QUANTIDADE.AsCurrency));

        //Peso Liquido
        fdqryTB_CARGAFC_PESO_LIQUIDO.AsCurrency := (fdqryTB_CARGAFC_PESO_LIQUIDO.AsCurrency
                                                  + (fdqryLISTA_CARGA_PRODUTOCARGP_PESO_LIQUIDO.AsCurrency * fdqryLISTA_CARGA_PRODUTOCARGP_QUANTIDADE.AsCurrency));

        //Peso Liquido
        fdqryTB_CARGAFC_METRAGEM.AsCurrency := (fdqryTB_CARGAFC_METRAGEM.AsCurrency
                                                  + (fdqryLISTA_CARGA_PRODUTOCARGP_METRAGEM.AsCurrency * fdqryLISTA_CARGA_PRODUTOCARGP_QUANTIDADE.AsCurrency));

        //Volumes
        fdqryTB_CARGAFC_VOLUMES.AsCurrency := (fdqryTB_CARGAFC_VOLUMES.AsCurrency
                                                  + fdqryLISTA_CARGA_PRODUTOCARGP_VOLUMES.AsCurrency);

        fdqryLISTA_CARGA_PRODUTO.Next;
      end;
    finally
      if (Registro <> nil) and (fdqryLISTA_CARGA_PRODUTO.RecordCount > 0) then
      begin
        fdqryLISTA_CARGA_PRODUTO.GotoBookmark(Registro);
        fdqryLISTA_CARGA_PRODUTO.FreeBookmark(Registro);
      end;
      fdqryLISTA_CARGA_PRODUTO.EnableControls;
    end;
  end
  else
  begin
    registro := fdqryLISTA_CARGA_ITEM.GetBookmark;
    fdqryLISTA_CARGA_ITEM.DisableControls;
    try
      fdqryLISTA_CARGA_ITEM.First;
      while not(fdqryLISTA_CARGA_ITEM.Eof) do
      begin
        //Valor todal da carga
        fdqryTB_CARGAFC_VALOR_TOTAL.AsCurrency := (fdqryTB_CARGAFC_VALOR_TOTAL.AsCurrency
                                                  + fdqryLISTA_CARGA_ITEMPEV_VALOR_TOTAL.AsCurrency);
        //Peso Bruto
        fdqryTB_CARGAFC_PESO_BRUTO.AsCurrency := (fdqryTB_CARGAFC_PESO_BRUTO.AsCurrency
                                                  + fdqryLISTA_CARGA_ITEMPEV_PESO_BRUTO.AsCurrency);

        //Peso Liquido
        fdqryTB_CARGAFC_PESO_LIQUIDO.AsCurrency := (fdqryTB_CARGAFC_PESO_LIQUIDO.AsCurrency
                                                  + fdqryLISTA_CARGA_ITEMPEV_PESO_LIQUIDO.AsCurrency);

        //Peso Liquido
        fdqryTB_CARGAFC_METRAGEM.AsCurrency := (fdqryTB_CARGAFC_METRAGEM.AsCurrency
                                                  + fdqryLISTA_CARGA_ITEMPEV_METRAGEM_CUBICA.AsCurrency);

        //Volumes
        fdqryTB_CARGAFC_VOLUMES.AsCurrency := (fdqryTB_CARGAFC_VOLUMES.AsCurrency
                                                  + fdqryLISTA_CARGA_ITEMPEV_VOLUME.AsCurrency);

        fdqryLISTA_CARGA_ITEM.Next;
      end;
    finally
      if (Registro <> nil) and (fdqryLISTA_CARGA_ITEM.RecordCount > 0) then
      begin
        fdqryLISTA_CARGA_ITEM.GotoBookmark(Registro);
        fdqryLISTA_CARGA_ITEM.FreeBookmark(Registro);
      end;
      fdqryLISTA_CARGA_ITEM.EnableControls;
    end;
  end;
  //Quantidade de Pedidos
  if (fdqryLISTA_CARGA_ITEM.Active) then
    fdqryTB_CARGAFC_QTDE_PEDIDOS.AsCurrency := (fdqryLISTA_CARGA_ITEM.RecordCount);

  fdqryTB_CARGAFC_NOTAS_TRANSMITIDAS.AsCurrency := 0;
  fdqryTB_CARGAFC_NOTAS_PENDENTES.AsCurrency := 0;
  registroNF := fdqryLISTA_NOTA_FISCAL.GetBookmark;
  fdqryLISTA_NOTA_FISCAL.DisableControls;
  try
    fdqryLISTA_NOTA_FISCAL.First;
    while not(fdqryLISTA_NOTA_FISCAL.Eof) do
    begin
      if (fdqryLISTA_NOTA_FISCALNF_STATUS.AsString = 'T') or (fdqryLISTA_NOTA_FISCALNF_STATUS.AsString = 'E') then
        fdqryTB_CARGAFC_NOTAS_TRANSMITIDAS.AsInteger := (fdqryTB_CARGAFC_NOTAS_TRANSMITIDAS.AsInteger + 1)
      else
        fdqryTB_CARGAFC_NOTAS_PENDENTES.AsInteger := (fdqryTB_CARGAFC_NOTAS_PENDENTES.AsInteger + 1);

      fdqryLISTA_NOTA_FISCAL.Next;
    end;
  finally
    if (RegistroNF <> nil) and (fdqryLISTA_NOTA_FISCAL.RecordCount > 0) then
    begin
      fdqryLISTA_NOTA_FISCAL.GotoBookmark(registroNF);
      fdqryLISTA_NOTA_FISCAL.FreeBookmark(registroNF);
    end;
    fdqryLISTA_NOTA_FISCAL.EnableControls;
  end;
end;

procedure TDMCarga.GMMapAfterPageLoaded(Sender: TObject; First: Boolean);
begin
//  GMMap.DoMap;
end;

procedure TDMCarga.rdprntCargaNewPage(Sender: TObject; Pagina: Integer);
begin
{        10        20        30        40        50        60        70        80        90
1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
|   000000  XXXXXXXXXXXXXXXXXXXXXXXXXXX                              CX   00.000,000  000,000 |
|---------------------------------------------------------------------------------------------|
|                                   MINAS RIO AUTO SERVICO                                    |
|	ROMANEIO DE CARGA                   Fone - (32) 35413217                   99/99/9999 99:99 |
|---------------------------------------------------------------------------------------------|
|CARGA: 000429 - DESCRICAO                          SAIDA: 23/04/1499  HORA: 14:51    PAG: 01 |
|TRANSPORTADOR: 0704 - PARMASOFT LTDA.                                                        |
|AJUDANTE: NOME DO AJUDANTE                                                                   |
|---------------------------------------------------------------------------------------------|
|SEQ PEDIDO  NF    CLIENTE RAZAO SOCIAL          ENDERECO            FORMA PAGTO        TOTAL |
|---------------------------------------------------------------------------------------------|
|001 807138 999999 0000001 NOME CLIENTE          ENDERECO DO CLIENTE BOLETO A PR 28 00.005,37 |
|---------------------------------------------------------------------------------------------|
|   CODIGO  DESCRICAO MERCADORIA                                  UN     QTDE      PESO       |
|   --------------------------------------------------------------------------------------    |
|   000000  XXXXXXXXXXXXXXXXXXXXXXXXXXX                           CX  00.000,000  000,000     |
|   000000  XXXXXXXXXXXXXXXXXXXXXXXXXXX                           CX  00.000,000  000,000     |
|---------------------------------------------------------------------------------------------|
|002 807138 999999 0000001 NOME CLIENTE          ENDERECO DO CLIENTE BOLETO A PR 28 00.005,37 |
|---------------------------------------------------------------------------------------------|
|   CODIGO  DESCRICAO MERCADORIA                                      UN     QTDE      PESO   |
|   ------------------------------------------------------------------------------------------|
|   000000  XXXXXXXXXXXXXXXXXXXXXXXXXXX                               CX  00.000,000  000,000 |
|   000000  XXXXXXXXXXXXXXXXXXXXXXXXXXX                               CX  00.000,000  000,000 |
|   ------------------------------------------------------------------------------------------|
|003 807138 999999 0000001 NOME CLIENTE          ENDERECO DO CLIENTE BOLETO A PR 28 00.005,37 |
|   CODIGO  DESCRICAO MERCADORIA                                      UN     QTDE      PESO   |
|   000000  XXXXXXXXXXXXXXXXXXXXXXXXXXX                               CX  00.000,000  000,000 |
|   000000  XXXXXXXXXXXXXXXXXXXXXXXXXXX                               CX  00.000,000  000,000 |
|   000000  XXXXXXXXXXXXXXXXXXXXXXXXXXX                               CX  00.000,000  000,000 |
|004 807138 999999 0000001 NOME CLIENTE          ENDERECO DO CLIENTE BOLETO A PR 28 00.005,37 |
|    ######0                                                                                         |
|                                                                                CONTINUA ->  |
|---------------------------------------------------------------------------------------------|
| QTDE PEDIDOS      VOLUMES     MT.CUBICOS     PESO BRUTO     PESO LIQUIDO     TOTAL DA CARGA |
|  999.999.999  999.999.999     999.999,99     999.999,99       999.999,99     999.011.214,23
|---------------------------------------------------------------------------------------------|
+----------------------------------+ OBSERVACAO:                                              |
|                                  |                                                          |
| BOLETO   :_____________________  |                                                          |
|                                  |                                                          |
| MOEDA    :_____________________  |                                                          |
|                                  |                                                          |
| CHEQUE   :_____________________  |                                                          |
|                                  |                                                          |
| NOTINHA  :_____________________  |                                                          |
|                                  |                                                          |
| CEDULAS  :_____________________  |                                                          |
|                                  |                                                          |
| TOTAL>>> :_____________________  |                                                          |
+----------------------------------+----------------------------------------------------------+
}

{ Romaneio de carregamento
         10        20        30        40        50        60        70        80        90
1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
|---------------------------------------------------------------------------------------------|
|                                   MINAS RIO AUTO SERVICO                                    |
|	ROMANEIO DE CARREGAMENTO           Fone - (32) 35413217                    99/99/9999 99:99 |
|---------------------------------------------------------------------------------------------|
|CARGA: 000429                                      SAIDA: 23/04/1499  HORA: 14:51    PAG: 01 |
|TRANSPORTADOR: 0704 - PARMASOFT LTDA.                                                        |
|VEICULO: 001 - NOME DO VEICULO       PLACA: XXXX-XXXX   AJUDANTE: NOME DO AJUDANTE           |
|---------------------------------------------------------------------------------------------|
| QUANT      QT CONF   UN   DESCRICAO MERCADORIA                           CODIGO  LOCALIZACAO|
|---------------------------------------------------------------------------------------------|
|10.565,555  ________  CX   DESCRICAO MERCADORIA                         00000001  DESCRICAO  |
|       100            UN   DESCRICAO MERCADORIA                         00000001  DESCRICAO  |
|       100            CJT  DESCRICAO MERCADORIA                         00000001  DESCRICAO  |
|       100                 DESCRICAO MERCADORIA                         00000001  DESCRICAO  |
|                                                                                             |
|                                                                                CONTINUA ->  |
|---------------------------------------------------------------------------------------------|
| QTDE PRODUTOS            MT.CUBICOS             PESO BRUTO             PESO LIQUIDO         |
|  999.999.999            999.999.999             999.999,99               999.999,99         |
|---------------------------------------------------------------------------------------------|
}

  if (DMCarga.Linha > 52) and (DMCarga.Linha < 62)  then
    Exit;

//  rdprntCarga.Imp(1, 1, '+---------------------------------------------------------------------------------------------+');
//  rdprntCarga.LinhaH(1, 01, 96, 0, false); //Imprime linha separando
  rdprntCarga.Impf(1, Round(48 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, [comp12, negrito]);
  rdprntCarga.Impf(3, 38, 'FONE: ' + UClassGlobal.TGlobal.GetInstance.EmpTelefone, []);
  rdprntCarga.Imp(3, 78, FormatDateTime('DD/MM/YYYY HH:MM', getNow));
  rdprntCarga.LinhaH(4, 01, 96, 0, false); //Imprime linha separando
  rdprntCarga.Imp(5, 2, copy('CARGA: ' + FormatFloat('000000', DMCarga.fdqryIMPRIMIR_CARGACARG_ID.AsInteger) + ifthen(DMCarga.fdqryIMPRIMIR_CARGACARG_DESCRICAO.AsString = EmptyStr, ' ', ' - ' + DMCarga.fdqryIMPRIMIR_CARGACARG_DESCRICAO.AsString), 01, 50));
  rdprntCarga.Imp(5, 53, 'SAIDA: ' + FormatDateTime('DD/MM/YYYY', DMCarga.fdqryIMPRIMIR_CARGACARG_DT_SAIDA.AsDateTime));
  rdprntCarga.Imp(5, 72, 'HORA: ' + FormatDateTime('HH:MM:SS', DMCarga.fdqryIMPRIMIR_CARGACARG_HORA_SAIDA.AsDateTime));
  rdprntCarga.Imp(5, 87, 'PAG: ' + FormatFloat('00', Pagina)); // aqui é método de contagem de páginas
  rdprntCarga.Imp(6, 2, 'TRANSPORTADOR: ' + Copy(DMCarga.fdqryIMPRIMIR_CARGACARG_TRANSPORTADOR.AsString + ' - ' + DMCarga.fdqryIMPRIMIR_CARGATRANSP_RSOCIAL_NOME.AsString, 01, 90) );
  rdprntCarga.Imp(7, 02, 'VEICULO: ' + Copy(DMCarga.fdqryIMPRIMIR_CARGACARG_VEICULO.AsString + ' - ' + DMCarga.fdqryIMPRIMIR_CARGAVEI_DESCRICAO.AsString, 01, 26) );
  rdprntCarga.Imp(7, 39, 'PLACA: ' + Copy(DMCarga.fdqryIMPRIMIR_CARGACARG_PLACA.AsString, 01, 10) );
  rdprntCarga.Imp(7, 58, 'AJUDANTE: ' + Copy(DMCarga.fdqryIMPRIMIR_CARGACARG_AJUDANTE.AsString, 01, 27) );
  rdprntCarga.LinhaH(8, 01, 96, 0, false); //Imprime linha separando

  DMCarga.Linha := 11;
end;

end.
