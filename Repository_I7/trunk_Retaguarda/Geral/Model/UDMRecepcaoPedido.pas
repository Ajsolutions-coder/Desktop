unit UDMRecepcaoPedido;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Comp.Client,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, System.StrUtils,
  System.Sensors, System.Sensors.Components, frxClass, frxDBSet;

type

  TDMRecepcaoPedido = class(TDataModule)
    fdtrnsRecepcaoPedido: TFDTransaction;
    fdqryLISTA_RECEPCAO_PEDIDO: TFDQuery;
    fdqryLISTA_RECEPCAO_PEDIDORECP_EMPRESA: TIntegerField;
    fdqryLISTA_RECEPCAO_PEDIDORECP_ID: TIntegerField;
    fdqryLISTA_RECEPCAO_PEDIDORECP_CLIENTE: TIntegerField;
    fdqryLISTA_RECEPCAO_PEDIDORECP_DESCONTO: TBCDField;
    fdqryLISTA_RECEPCAO_PEDIDORECP_ACRESCIMO: TBCDField;
    fdqryLISTA_RECEPCAO_PEDIDORECP_STATUS: TStringField;
    fdqryLISTA_RECEPCAO_PEDIDORECP_TOTAL_VENDA: TBCDField;
    fdqryLISTA_RECEPCAO_PEDIDORECP_SUB_TOTAL: TBCDField;
    fdqryLISTA_RECEPCAO_PEDIDORECP_VOLUME: TBCDField;
    fdqryLISTA_RECEPCAO_PEDIDORECP_DT_EMISSAO: TDateField;
    fdqryLISTA_RECEPCAO_PEDIDORECP_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_RECEPCAO_PEDIDORECP_AJUSTE: TBCDField;
    fdqryLISTA_RECEPCAO_PEDIDORECP_VENDEDOR: TIntegerField;
    fdqryLISTA_RECEPCAO_PEDIDOCLI_RSOCIAL_NOME: TStringField;
    fdqryLISTA_RECEPCAO_PEDIDOVDR_RSOCIAL_NOME: TStringField;
    dsLISTA_RECEPCAO_PEDIDO: TDataSource;
    fdqryTB_RECEPCAO_PEDIDO: TFDQuery;
    dsTB_RECEPCAO_PEDIDO: TDataSource;
    fdqryTB_RECEPCAO_PEDIDORECP_EMPRESA: TIntegerField;
    fdqryTB_RECEPCAO_PEDIDORECP_ID: TIntegerField;
    fdqryTB_RECEPCAO_PEDIDORECP_CLIENTE: TIntegerField;
    fdqryTB_RECEPCAO_PEDIDORECP_DESCONTO: TBCDField;
    fdqryTB_RECEPCAO_PEDIDORECP_ACRESCIMO: TBCDField;
    fdqryTB_RECEPCAO_PEDIDORECP_STATUS: TStringField;
    fdqryTB_RECEPCAO_PEDIDORECP_TOTAL_VENDA: TBCDField;
    fdqryTB_RECEPCAO_PEDIDORECP_SUB_TOTAL: TBCDField;
    fdqryTB_RECEPCAO_PEDIDORECP_VOLUME: TBCDField;
    fdqryTB_RECEPCAO_PEDIDORECP_DT_EMISSAO: TDateField;
    fdqryTB_RECEPCAO_PEDIDORECP_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_RECEPCAO_PEDIDORECP_AJUSTE: TBCDField;
    fdqryTB_RECEPCAO_PEDIDORECP_VENDEDOR: TIntegerField;
    fdqryLISTA_RECEPCAO_PEDIDORECP_IMPRESSO: TStringField;
    fdqryTB_RECEPCAO_PEDIDORECP_IMPRESSO: TStringField;
    fdqryLISTA_RECEPCAO_PEDIDO_ITEM: TFDQuery;
    fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_EMPRESA: TIntegerField;
    fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_VENDEDOR: TIntegerField;
    fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_RECEPCAO_PEDIDO: TIntegerField;
    fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_SEQUENCIA: TIntegerField;
    fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_PRODUTO: TIntegerField;
    fdqryLISTA_RECEPCAO_PEDIDO_ITEMPRD_DESCRICAO: TStringField;
    fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_QUANTIDADE: TBCDField;
    fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_VALOR_UNITARIO: TBCDField;
    fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_VALOR_ACRESCIMO: TBCDField;
    fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_SUB_TOTAL: TBCDField;
    fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_VALOR_TOTAL: TBCDField;
    dsLISTA_RECEPCAO_PEDIDO_ITEM: TDataSource;
    fdqryTB_RECEPCAO_PEDIDO_ITEM: TFDQuery;
    fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_EMPRESA: TIntegerField;
    fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_VENDEDOR: TIntegerField;
    fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_RECEPCAO_PEDIDO: TIntegerField;
    fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_SEQUENCIA: TIntegerField;
    fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_PRODUTO: TIntegerField;
    fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_QUANTIDADE: TBCDField;
    fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_VALOR_DESCONTO: TBCDField;
    fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_VALOR_ACRESCIMO: TBCDField;
    fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_SUB_TOTAL: TBCDField;
    fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_VALOR_TOTAL: TBCDField;
    dsTB_RECEPCAO_PEDIDO_ITEM: TDataSource;
    fdqryLISTA_RECEPCAO_PEDIDO_ITEMPMAR_DESCRICAO: TStringField;
    fdqryPESQUISA_PEDIDO_ITEM: TFDQuery;
    dtsPESQUISA_PEDIDO_ITEM: TDataSource;
    fdqryPESQUISA_PEDIDO_ITEMREPI_EMPRESA: TIntegerField;
    fdqryPESQUISA_PEDIDO_ITEMREPI_VENDEDOR: TIntegerField;
    fdqryPESQUISA_PEDIDO_ITEMREPI_RECEPCAO_PEDIDO: TIntegerField;
    fdqryPESQUISA_PEDIDO_ITEMREPI_SEQUENCIA: TIntegerField;
    fdqryPESQUISA_PEDIDO_ITEMREPI_PRODUTO: TIntegerField;
    fdqryPESQUISA_PEDIDO_ITEMREPI_QUANTIDADE: TBCDField;
    fdqryPESQUISA_PEDIDO_ITEMREPI_QTDE_VENDIDA: TBCDField;
    fdqryPESQUISA_PEDIDO_ITEMREPI_STATUS: TStringField;
    fdqryPESQUISA_PEDIDO_ITEMREPI_VALOR_UNITARIO: TBCDField;
    fdqryPESQUISA_PEDIDO_ITEMPRD_DESCRICAO: TStringField;
    fdqryTB_RECEPCAO_PEDIDORECP_FORMA_PAGTO: TIntegerField;
    fdqryPESQUISA_PEDIDO: TFDQuery;
    dsPESQUISA_PEDIDO: TDataSource;
    fdqryPESQUISA_PEDIDORECP_ID: TIntegerField;
    fdqryPESQUISA_PEDIDORECP_SUB_TOTAL: TBCDField;
    fdqryPESQUISA_PEDIDORECP_DT_EMISSAO: TDateField;
    fdqryPESQUISA_PEDIDORECP_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryPESQUISA_PEDIDOCLI_RSOCIAL_NOME: TStringField;
    fdqryPESQUISA_PEDIDOVDR_RSOCIAL_NOME: TStringField;
    fdqryPESQUISA_PEDIDO_ITEMPRDC_COD_BARRAS: TStringField;
    fdqryImprime_Pedido_Mestre: TFDQuery;
    fdqryImprime_Pedido_Detalhe: TFDQuery;
    fdqryImprime_Pedido_MestreRECP_EMPRESA: TIntegerField;
    fdqryImprime_Pedido_MestreRECP_ID: TIntegerField;
    fdqryImprime_Pedido_MestreRECP_CLIENTE: TIntegerField;
    fdqryImprime_Pedido_MestreRECP_DESCONTO: TBCDField;
    fdqryImprime_Pedido_MestreRECP_ACRESCIMO: TBCDField;
    fdqryImprime_Pedido_MestreRECP_STATUS: TStringField;
    fdqryImprime_Pedido_MestreRECP_IMPRESSO: TStringField;
    fdqryImprime_Pedido_MestreRECP_TOTAL_VENDA: TBCDField;
    fdqryImprime_Pedido_MestreRECP_SUB_TOTAL: TBCDField;
    fdqryImprime_Pedido_MestreRECP_VOLUME: TBCDField;
    fdqryImprime_Pedido_MestreRECP_DT_EMISSAO: TDateField;
    fdqryImprime_Pedido_MestreRECP_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryImprime_Pedido_MestreRECP_AJUSTE: TBCDField;
    fdqryImprime_Pedido_MestreRECP_VENDEDOR: TIntegerField;
    fdqryImprime_Pedido_MestreCLI_RSOCIAL_NOME: TStringField;
    fdqryImprime_Pedido_MestreVDR_RSOCIAL_NOME: TStringField;
    fdqryImprime_Pedido_MestreRECP_FORMA_PAGTO: TIntegerField;
    fdqryImprime_Pedido_DetalheREPI_EMPRESA: TIntegerField;
    fdqryImprime_Pedido_DetalheREPI_VENDEDOR: TIntegerField;
    fdqryImprime_Pedido_DetalheREPI_RECEPCAO_PEDIDO: TIntegerField;
    fdqryImprime_Pedido_DetalheREPI_SEQUENCIA: TIntegerField;
    fdqryImprime_Pedido_DetalheREPI_PRODUTO: TIntegerField;
    fdqryImprime_Pedido_DetalheREPI_QUANTIDADE: TBCDField;
    fdqryImprime_Pedido_DetalheREPI_VALOR_UNITARIO: TBCDField;
    fdqryImprime_Pedido_DetalheREPI_VALOR_DESCONTO: TBCDField;
    fdqryImprime_Pedido_DetalheREPI_VALOR_ACRESCIMO: TBCDField;
    fdqryImprime_Pedido_DetalheREPI_SUB_TOTAL: TBCDField;
    fdqryImprime_Pedido_DetalheREPI_VALOR_TOTAL: TBCDField;
    fdqryLISTA_RECEPCAO_PEDIDOFPG_DESCRICAO_RESUMIDA: TStringField;
    fdqryLISTA_RECEPCAO_PEDIDORECP_FORMA_PAGTO: TIntegerField;
    fdqryImprime_Pedido_MestreFPG_DESCRICAO: TStringField;
    fdqryImprime_Pedido_DetalhePRD_DESCRICAO: TStringField;
    fdqryImprime_Pedido_DetalhePMAR_DESCRICAO: TStringField;
    fdqryTB_RECEPCAO_PEDIDORECP_OBSERVACAO: TStringField;
    fdqryImprime_Pedido_MestreCLI_CNPJ_CPF: TStringField;
    fdqryImprime_Pedido_MestreCLI_ENDERECO: TStringField;
    fdqryImprime_Pedido_MestreCLI_NUMERO: TStringField;
    fdqryImprime_Pedido_MestreCLI_BAIRRO: TStringField;
    fdqryImprime_Pedido_MestreCID_NOME: TStringField;
    fdqryImprime_Pedido_MestreEST_SIGLA: TStringField;
    fdqryImprime_Pedido_MestreCLI_TELEFONE: TStringField;
    fdqryImprime_Pedido_MestreCLI_CEP: TStringField;
    fdqryImprime_Pedido_MestreRECP_OBSERVACAO: TStringField;
    fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_STATUS: TStringField;
    fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_QTDE_VENDIDA: TBCDField;
    fdqryTB_RECEPCAO_PEDIDOFC_SUB_TOTAL: TCurrencyField;
    fdqryTB_RECEPCAO_PEDIDOFC_TOTAL_VENDA: TCurrencyField;
    fdqryTB_RECEPCAO_PEDIDOFC_TOTAL_DESCONTO: TCurrencyField;
    fdqryTB_RECEPCAO_PEDIDOFC_TOTAL_ACRESCIMO: TCurrencyField;
    fdqryTB_RECEPCAO_PEDIDORECP_DESCONTO_PERC: TBCDField;
    fdqryTB_RECEPCAO_PEDIDORECP_VENDA_ESPECIAL: TIntegerField;
    fdqryTB_RECEPCAO_PEDIDORECP_MENSAGEM_BLOQUEIO: TBlobField;
    fdqryTB_RECEPCAO_PEDIDORECP_LIMITE_TOTAL: TBCDField;
    fdqryTB_RECEPCAO_PEDIDORECP_LIMITE_USADO: TBCDField;
    fdqryTB_RECEPCAO_PEDIDORECP_LIMITE_DISPONIVEL: TBCDField;
    fdqryTB_RECEPCAO_PEDIDORECP_USUARIO_DESBLOQUEIO: TIntegerField;
    fdqryTB_RECEPCAO_PEDIDORECP_DT_DESBLOQUEIO: TSQLTimeStampField;
    fdqryTB_RECEPCAO_PEDIDORECP_USUARIO_IMPRESSAO: TIntegerField;
    fdqryTB_RECEPCAO_PEDIDORECP_DT_IMPRESSAO: TSQLTimeStampField;
    fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_STATUS: TStringField;
    fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_QTDE_VENDIDA: TBCDField;
    fdqryLISTA_RECEPCAO_PEDIDOUSU_NOME_IMPRESSAO: TStringField;
    fdqryLISTA_RECEPCAO_PEDIDORECP_DT_IMPRESSAO: TSQLTimeStampField;
    fdqryTB_RECEPCAO_PEDIDOFC_TOTAL_ATENDIDO: TCurrencyField;
    fdqryLISTA_RECEPCAO_PEDIDOUSU_NOME_DESBLOQUEIO: TStringField;
    fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_VALOR_UNITARIO: TBCDField;
    fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_VALOR_DESCONTO: TBCDField;
    fdqryLISTA_RECEPCAO_PEDIDORECP_NATUREZA_OPERACAO: TIntegerField;
    fdqryTB_RECEPCAO_PEDIDORECP_NATUREZA_OPERACAO: TIntegerField;
    fdqryLISTA_RECEPCAO_PEDIDOFPG_DESCRICAO: TStringField;
    fdqryLISTA_RECEPCAO_PEDIDONOP_DESCRICAO: TStringField;
    fdqryLISTA_RECEPCAO_PEDIDORECP_SELECIONADO: TStringField;
    fdqrySEL_RECEPCAO_PEDIDO: TFDQuery;
    dsSEL_RECEPCAO_PEDIDO: TDataSource;
    fdqrySEL_RECEPCAO_PEDIDORECP_SELECIONADO: TStringField;
    fdqrySEL_RECEPCAO_PEDIDORECP_ID: TIntegerField;
    fdqrySEL_RECEPCAO_PEDIDORECP_CLIENTE: TIntegerField;
    fdqrySEL_RECEPCAO_PEDIDORECP_DESCONTO: TBCDField;
    fdqrySEL_RECEPCAO_PEDIDORECP_ACRESCIMO: TBCDField;
    fdqrySEL_RECEPCAO_PEDIDORECP_STATUS: TStringField;
    fdqrySEL_RECEPCAO_PEDIDORECP_IMPRESSO: TStringField;
    fdqrySEL_RECEPCAO_PEDIDORECP_TOTAL_VENDA: TBCDField;
    fdqrySEL_RECEPCAO_PEDIDORECP_SUB_TOTAL: TBCDField;
    fdqrySEL_RECEPCAO_PEDIDORECP_VOLUME: TBCDField;
    fdqrySEL_RECEPCAO_PEDIDORECP_DT_EMISSAO: TDateField;
    fdqrySEL_RECEPCAO_PEDIDORECP_DT_LANCAMENTO: TSQLTimeStampField;
    fdqrySEL_RECEPCAO_PEDIDORECP_DT_IMPRESSAO: TSQLTimeStampField;
    fdqrySEL_RECEPCAO_PEDIDORECP_AJUSTE: TBCDField;
    fdqrySEL_RECEPCAO_PEDIDORECP_VENDEDOR: TIntegerField;
    fdqrySEL_RECEPCAO_PEDIDORECP_NATUREZA_OPERACAO: TIntegerField;
    fdqrySEL_RECEPCAO_PEDIDOCLI_RSOCIAL_NOME: TStringField;
    fdqrySEL_RECEPCAO_PEDIDOVDR_RSOCIAL_NOME: TStringField;
    fdqrySEL_RECEPCAO_PEDIDOFPG_DESCRICAO_RESUMIDA: TStringField;
    fdqrySEL_RECEPCAO_PEDIDOFPG_DESCRICAO: TStringField;
    fdqrySEL_RECEPCAO_PEDIDORECP_FORMA_PAGTO: TIntegerField;
    fdqrySEL_RECEPCAO_PEDIDOUSU_NOME_IMPRESSAO: TStringField;
    fdqrySEL_RECEPCAO_PEDIDOUSU_NOME_DESBLOQUEIO: TStringField;
    fdqrySEL_RECEPCAO_PEDIDONOP_DESCRICAO: TStringField;
    fdqryLISTA_RECEPCAO_PEDIDORECP_DT_ENTREGA: TDateField;
    fdqryTB_RECEPCAO_PEDIDORECP_DT_ENTREGA: TDateField;
    fdqrySEL_RECEPCAO_PEDIDORECP_DT_ENTREGA: TDateField;
    fdqryImprime_Pedido_MestrePEV_ID: TIntegerField;
    fdqryLISTA_RECEPCAO_PEDIDOPEV_ID: TIntegerField;
    fdqryPEDIDO_VENDA_CONFIG: TFDQuery;
    fdqryPEDIDO_VENDA_CONFIGPVC_EMPRESA: TIntegerField;
    fdqryPEDIDO_VENDA_CONFIGPVC_ID: TIntegerField;
    fdqryPEDIDO_VENDA_CONFIGPVC_PERCENTUAL_AJUSTE: TBCDField;
    fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_FRETE: TStringField;
    fdqryPEDIDO_VENDA_CONFIGPVC_ENVIA_DESCONTO_NOTA: TStringField;
    fdqryPEDIDO_VENDA_CONFIGPVC_DESTACA_TRANSPORTADOR_NF: TStringField;
    fdqryPEDIDO_VENDA_CONFIGPVC_ALTERA_VALOR_ITEM: TStringField;
    fdqryPEDIDO_VENDA_CONFIGPVC_ALTERA_DESCRICAO_ITEM: TStringField;
    fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_DESCONTO_ITEM: TStringField;
    fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_ACRESCIMO_ITEM: TStringField;
    fdqryPEDIDO_VENDA_CONFIGPVC_IMPORTAR_ITENS: TStringField;
    fdqryPEDIDO_VENDA_CONFIGPVC_ENTREGAR_PARCIAL: TStringField;
    fdqryPEDIDO_VENDA_CONFIGPVC_GERAR_OP: TStringField;
    fdqryPEDIDO_VENDA_CONFIGPVC_BLOQUEAR_FINANCEIRO: TStringField;
    fdqryPEDIDO_VENDA_CONFIGPVC_BLOQUEAR_ESTOQUE: TStringField;
    fdqryPEDIDO_VENDA_CONFIGPVC_MODELO_ETIQUETA: TStringField;
    fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_IMPRESSAO: TStringField;
    fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_IMPRESSAO: TStringField;
    dsPEDIDO_VENDA_CONFIG: TDataSource;
    fdqryImprime_Pedido_MestrePEV_DT_FATURAMENTO: TDateField;
    fdqryImprime_Pedido_MestreUSU_NOME: TStringField;
    fdqryImprime_Pedido_MestreCLI_IE_RG: TStringField;
    fdqryImprime_Pedido_MestreCLI_TIPO_PESSOA: TStringField;
    fdqryImprime_Pedido_MestrePEV_TRANSPORTADOR: TIntegerField;
    fdqryImprime_Pedido_MestreTRANSP_RSOCIAL_NOME: TStringField;
    fdqryImprime_Pedido_MestrePEV_CARGA: TIntegerField;
    fdqryImprime_Pedido_MestrePEV_TIPO_FRETE: TIntegerField;
    fdqryImprime_Pedido_MestrePEV_AJUSTE: TBCDField;
    fdqryImprime_Pedido_MestrePEV_PESO_BRUTO: TBCDField;
    fdqryImprime_Pedido_MestrePEV_QTDE_ITENS: TIntegerField;
    fdqryImprime_Pedido_MestrePEV_VOLUME: TIntegerField;
    fdqryImprime_Pedido_DetalheREPI_UN_VENDA: TStringField;
    fdqryImprime_Pedido_Financeiro: TFDQuery;
    fdqryImprime_Pedido_FinanceiroREC_ID: TIntegerField;
    fdqryImprime_Pedido_FinanceiroREC_EMPRESA: TIntegerField;
    fdqryImprime_Pedido_FinanceiroREC_STATUS: TStringField;
    fdqryImprime_Pedido_FinanceiroREC_CLIENTE: TIntegerField;
    fdqryImprime_Pedido_FinanceiroREC_DT_EMISSAO: TDateField;
    fdqryImprime_Pedido_FinanceiroREC_DT_VENCIMENTO: TDateField;
    fdqryImprime_Pedido_FinanceiroREC_DOCUMENTO: TStringField;
    fdqryImprime_Pedido_FinanceiroVALOR_DOCUMENTO: TBCDField;
    fdqryImprime_Pedido_FinanceiroVALOR_ABERTO: TBCDField;
    fdqryImprime_Pedido_FinanceiroREC_VALOR: TBCDField;
    fdqryImprime_Pedido_FinanceiroREC_ORIGEM: TStringField;
    fdqryImprime_Pedido_FinanceiroREC_VALOR_DESCONTO: TBCDField;
    fdqryImprime_Pedido_FinanceiroREC_ID_ORIGEM: TIntegerField;
    fdqryImprime_Pedido_MestrePEV_DT_EMISSAO: TDateField;
    fdqryPESQUISA_LOCALIZACAO: TFDQuery;
    dsPESQUISA_LOCALIZACAO: TDataSource;
    fdqryPESQUISA_LOCALIZACAOLOC_EMPRESA: TIntegerField;
    fdqryPESQUISA_LOCALIZACAOLOC_VENDEDOR: TIntegerField;
    fdqryPESQUISA_LOCALIZACAOLOC_PEDIDO: TIntegerField;
    fdqryPESQUISA_LOCALIZACAOLOC_DATA_HORA: TSQLTimeStampField;
    fdqryPESQUISA_LOCALIZACAOLOC_ENDERECO: TStringField;
    fdqryPESQUISA_LOCALIZACAOLOC_NUMERO: TStringField;
    fdqryPESQUISA_LOCALIZACAOLOC_BAIRRO: TStringField;
    fdqryPESQUISA_LOCALIZACAOLOC_CIDADE: TStringField;
    fdqryPESQUISA_LOCALIZACAOLOC_CEP: TStringField;
    fdqryPESQUISA_LOCALIZACAOLOC_LONGITUDE: TStringField;
    fdqryPESQUISA_LOCALIZACAOLOC_LATITUDE: TStringField;
    frxrprtREL_GEOLOCALIZACAO_PEDIDO: TfrxReport;
    frxdbdtstREL_GEOLOCALIZACAO_PEDIDO: TfrxDBDataset;
    fdqryREL_GEOLOCALIZACAO_PEDIDO: TFDQuery;
    fdqryREL_GEOLOCALIZACAO_PEDIDOPEV_ID: TIntegerField;
    fdqryREL_GEOLOCALIZACAO_PEDIDOPEV_CLIENTE: TIntegerField;
    fdqryREL_GEOLOCALIZACAO_PEDIDOPEV_VALOR_TOTAL: TBCDField;
    fdqryREL_GEOLOCALIZACAO_PEDIDOPEV_DT_EMISSAO: TDateField;
    fdqryREL_GEOLOCALIZACAO_PEDIDOPEV_STATUS: TStringField;
    fdqryREL_GEOLOCALIZACAO_PEDIDOLOC_DATA_HORA: TSQLTimeStampField;
    fdqryREL_GEOLOCALIZACAO_PEDIDOLOC_VENDEDOR: TIntegerField;
    fdqryREL_GEOLOCALIZACAO_PEDIDOLOC_ENDERECO: TStringField;
    fdqryREL_GEOLOCALIZACAO_PEDIDOLOC_LONGITUDE: TStringField;
    fdqryREL_GEOLOCALIZACAO_PEDIDOLOC_LATITUDE: TStringField;
    fdqryREL_GEOLOCALIZACAO_PEDIDOVDR_RSOCIAL_NOME: TStringField;
    fdqryREL_GEOLOCALIZACAO_PEDIDOCLI_RSOCIAL_NOME: TStringField;
    fdqryREL_GEOLOCALIZACAO_PEDIDOCLI_ENDERECO: TStringField;
    fdqryREL_GEOLOCALIZACAO_PEDIDOCLI_COMPLEMENTO: TStringField;
    fdqryREL_GEOLOCALIZACAO_PEDIDOCLI_NUMERO: TStringField;
    fdqryREL_GEOLOCALIZACAO_PEDIDOCLI_BAIRRO: TStringField;
    fdqryREL_GEOLOCALIZACAO_PEDIDOCLI_CEP: TStringField;
    fdqryREL_GEOLOCALIZACAO_PEDIDOCLI_TELEFONE: TStringField;
    fdqryREL_GEOLOCALIZACAO_PEDIDOCLI_FAX: TStringField;
    fdqryREL_GEOLOCALIZACAO_PEDIDOCID_NOME: TStringField;
    fdqryREL_GEOLOCALIZACAO_PEDIDOPRELTITQUEBRA: TStringField;
    fdqryREL_GEOLOCALIZACAO_PEDIDOPRELQUEBRA: TStringField;
    fdqryREL_GEOLOCALIZACAO_PEDIDOPRELLISTAQUEBRA: TStringField;
    fdqryREL_GEOLOCALIZACAO_PEDIDOPEV_DT_FATURAMENTO: TDateField;
    fdqryREL_GEOLOCALIZACAO_PEDIDOEST_SIGLA: TStringField;
    fdqryLISTA_RECEPCAO_PEDIDOCLI_REGIAO: TIntegerField;
    fdqryLISTA_RECEPCAO_PEDIDOREG_DESCRICAO: TStringField;
    fdqryImprime_Pedido_DetalhePGRU_DESCRICAO: TStringField;
    fdqryPEDIDO_VENDA_CONFIGPVC_ORDEM_ITENS_IMP: TStringField;
    fdqryLISTA_RECEPCAO_PEDIDOCID_NOME: TStringField;
    fdqryLISTA_RECEPCAO_PEDIDOEST_SIGLA: TStringField;
    fdqryLISTA_RECEPCAO_PEDIDOCLI_TELEFONE: TStringField;
    fdqryLISTA_RECEPCAO_PEDIDOCLI_CELULAR: TStringField;
    fdqryLISTA_RECEPCAO_PEDIDOCLI_FANTASIA_APELIDO: TStringField;
    fdqryLISTA_RECEPCAO_PEDIDO_ITEM_GRADE: TFDQuery;
    dsLISTA_RECEPCAO_PEDIDO_ITEM_GRADE: TDataSource;
    fdqryLISTA_RECEPCAO_PEDIDO_ITEM_GRADERPIG_EMPRESA: TIntegerField;
    fdqryLISTA_RECEPCAO_PEDIDO_ITEM_GRADERPIG_RECEPCAO_PEDIDO: TIntegerField;
    fdqryLISTA_RECEPCAO_PEDIDO_ITEM_GRADERPIG_RECEPCAO_PEDIDO_VENDA_ITEM: TIntegerField;
    fdqryLISTA_RECEPCAO_PEDIDO_ITEM_GRADERPIG_SEQUENCIA: TIntegerField;
    fdqryLISTA_RECEPCAO_PEDIDO_ITEM_GRADERPIG_GRADE: TIntegerField;
    fdqryLISTA_RECEPCAO_PEDIDO_ITEM_GRADERPIG_QUANTIDADE: TFMTBCDField;
    fdqryLISTA_RECEPCAO_PEDIDO_ITEM_GRADERPIG_OBSERVACAO: TStringField;
    fdqryLISTA_RECEPCAO_PEDIDO_ITEM_GRADERPIG_PRECO_VENDA: TBCDField;
    fdqryLISTA_RECEPCAO_PEDIDO_ITEM_GRADERPIG_SUB_TOTAL: TBCDField;
    fdqryLISTA_RECEPCAO_PEDIDO_ITEM_GRADERPIG_VALOR_DESCONTO: TBCDField;
    fdqryLISTA_RECEPCAO_PEDIDO_ITEM_GRADERPIG_VALOR_ACRESCIMO: TBCDField;
    fdqryLISTA_RECEPCAO_PEDIDO_ITEM_GRADERPIG_VALOR_TOTAL: TBCDField;
    fdqryLISTA_RECEPCAO_PEDIDO_ITEM_GRADERPIG_VALOR_IMPOSTO: TBCDField;
    fdqryLISTA_RECEPCAO_PEDIDO_ITEM_GRADERPIG_TOTAL_GERAL: TBCDField;
    fdqryLISTA_RECEPCAO_PEDIDO_ITEM_GRADEGRA_DESCRICAO: TStringField;
    procedure Print_A4NewPage(Sender: TObject; Pagina: Integer);
    procedure fdqryTB_RECEPCAO_PEDIDOCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    var
      Linha, NrPagina : Integer;
  end;

var
  DMRecepcaoPedido: TDMRecepcaoPedido;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UClassGlobal, UClassCliente;

{$R *.dfm}

procedure TDMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDOCalcFields(
  DataSet: TDataSet);
var
  registro: TBookmark;
begin
  fdqryTB_RECEPCAO_PEDIDOFC_SUB_TOTAL.asFloat := 0.0;
  fdqryTB_RECEPCAO_PEDIDOFC_TOTAL_DESCONTO.asFloat := 0.0;
  fdqryTB_RECEPCAO_PEDIDOFC_TOTAL_ACRESCIMO.asFloat := 0.0;
  fdqryTB_RECEPCAO_PEDIDOFC_TOTAL_VENDA.asFloat := 0.0;
  fdqryTB_RECEPCAO_PEDIDOFC_TOTAL_ATENDIDO.asFloat := 0.0;
  registro := fdqryLISTA_RECEPCAO_PEDIDO_ITEM.GetBookmark;
  fdqryLISTA_RECEPCAO_PEDIDO_ITEM.DisableControls;
  fdqryLISTA_RECEPCAO_PEDIDO_ITEM.First;
  while not(fdqryLISTA_RECEPCAO_PEDIDO_ITEM.Eof) do
  begin
    fdqryTB_RECEPCAO_PEDIDOFC_SUB_TOTAL.AsFloat := fdqryTB_RECEPCAO_PEDIDOFC_SUB_TOTAL.AsFloat
                                                   + (fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_QUANTIDADE.AsFloat
                                                   * fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_VALOR_UNITARIO.AsFloat);

    fdqryTB_RECEPCAO_PEDIDOFC_TOTAL_DESCONTO.AsFloat := fdqryTB_RECEPCAO_PEDIDOFC_TOTAL_DESCONTO.AsFloat
                                                        + (fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_QUANTIDADE.AsFloat
                                                        * fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_VALOR_DESCONTO.AsFloat);

    fdqryTB_RECEPCAO_PEDIDOFC_TOTAL_ACRESCIMO.AsFloat := fdqryTB_RECEPCAO_PEDIDOFC_TOTAL_ACRESCIMO.AsFloat
                                                         + (fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_QUANTIDADE.AsFloat
                                                         * fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_VALOR_ACRESCIMO.AsFloat);

    fdqryTB_RECEPCAO_PEDIDOFC_TOTAL_VENDA.AsFloat := fdqryTB_RECEPCAO_PEDIDOFC_TOTAL_VENDA.AsFloat
                                                     + (fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_QUANTIDADE.AsFloat
                                                       * (fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_VALOR_UNITARIO.AsFloat
                                                       + fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_VALOR_ACRESCIMO.AsFloat
                                                       - fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_VALOR_DESCONTO.AsFloat));


    if (fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_QTDE_VENDIDA.AsFloat > 0) then
      fdqryTB_RECEPCAO_PEDIDOFC_TOTAL_ATENDIDO.AsFloat := fdqryTB_RECEPCAO_PEDIDOFC_TOTAL_ATENDIDO.AsFloat
                                                       + (fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_QTDE_VENDIDA.AsFloat
                                                       * (fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_VALOR_UNITARIO.AsFloat
                                                       + fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_VALOR_ACRESCIMO.AsFloat
                                                       - fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_VALOR_DESCONTO.AsFloat));
    fdqryLISTA_RECEPCAO_PEDIDO_ITEM.Next;
  end;

  fdqryLISTA_RECEPCAO_PEDIDO_ITEM.EnableControls;

  if (Registro <> nil) and (fdqryLISTA_RECEPCAO_PEDIDO_ITEM.RecordCount > 0) then
  begin
    fdqryLISTA_RECEPCAO_PEDIDO_ITEM.GotoBookmark(Registro);
    fdqryLISTA_RECEPCAO_PEDIDO_ITEM.FreeBookmark(Registro);
  end;
end;

procedure TDMRecepcaoPedido.Print_A4NewPage(Sender: TObject; Pagina: Integer);
var
  Abertura : TParametro;
  Cliente : TCliente;
begin
{ MODELO PARA IMPRESSORA MATRICIAL / JATO DE TINTA / LASER / FORMULÁRIO CONTÍNUO


123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456
         10        20        30        40        50        60        70        80         90
|---------------------------------------------------------------------------------------------|
|                                   MINAS RIO AUTO SERVICO                                    |
|						                         Fone - (32) 35413217                    99/99/9999 99:99 |
|---------------------------------------------------------------------------------------------|
|PEDIDO: 000429  VENDEDOR: MINAS RIO             EMISSAO: 23/04/14   HORA: 14:51      PAG: 01 |
|Cliente: 0704 - PARMASOFT LTDA.                           FORMA PAGTO: TABLET CHEQUE A VISTA |
|ENDERECO: RUA PROF. ARTUR NAPOLEAO PEREIRA, 109                              CEP: 36500-000  |
|BAIRRO: COHAB                        CIDADE: UBÁ - MG                     TEL: (32)3021-3102 |
|---------------------------------------------------------------------------------------------|
| CODIGO    DESCRICAO MERCADORIA                        MARCA          QTD     UNIT     TOTAL |
|---------------------------------------------------------------------------------------------|
| 8071389   ACHOCOLATADO DANETE                         DANONE   ##,##0.00 0.001,79  00.005,37|
| 8071389   ACHOCOLATADO DANETE                         DANONE      000003 0.001,79  00.005,37|
| 8071389   ACHOCOLATADO DANETE                         DANONE      000003 0.001,79  00.005,37|
| 8071389   ACHOCOLATADO DANETE                         DANONE      000003 0.001,79  00.005,37|
| 8071389   ACHOCOLATADO DANETE                         DANONE      000003 0.001,79  00.005,37|
| 8071389   ACHOCOLATADO DANETE                         DANONE      000003 0.001,79  00.005,37|
| 8071389   ACHOCOLATADO DANETE                         DANONE      000003 0.001,79  00.005,37|
| 8071389   ACHOCOLATADO DANETE                         DANONE      000003 0.001,79  00.005,37|
| 8071389   ACHOCOLATADO DANETE                         DANONE      000003 0.001,79  00.005,37|
| 8071389   ACHOCOLATADO DANETE                         DANONE      000003 0.001,79  00.005,37|
|                                                                                             |
|                                                                                CONTINUA ->  |
|---------------------------------------------------------------------------------------------|
| SUB TOTAL: 011.234,59     ACRESCIMO: 0.329,68    DESCONTO: 0.329,68     LIQUIDO: 011.214,23 |
|---------------------------------------------------------------------------------------------|}
  Linha := 1;
  NrPagina := Pagina;
//  // Se não for primeira pagna nao imprime cabeçalho
//  if (Pagina > 1) then
//    Exit;
//  Print_A4.Imp(1, 1, '+---------------------------------------------------------------------------------------------+');
//  Print_A4.Imp(2, 1, '|');
//  Print_A4.Imp(2, 95, '|');
//  Print_A4.Impf(2, 30, UClassGlobal.TGlobal.GetInstance.EmpFantasia, [expandido]);
//  Print_A4.Impf(3, 38, 'FONE: ' + UClassGlobal.TGlobal.GetInstance.EmpTelefone, []);
//  Print_A4.Imp(3, 1, '|');
//  Print_A4.Imp(3, 95, '|');
////  Print_A4.Imp(4, 1, '|                            IMPRESSAO DE PEDIDO DE VENDA - TABLET                            |');
////  Print_A4.Imp(5, 1, '|                     Favor conferir as mercadorias no ato da separacao                       |');
//  Print_A4.Imp(5, 01, '|');
//  Print_A4.Imp(5, 78, FormatDateTime('DD/MM/YYYY HH:MM', getNow));
//  Print_A4.Imp(5, 95, '|');
//
//  Print_A4.Imp(6, 1, '|---------------------------------------------------------------------------------------------|');
//  Linha := 7;
//  DMRecepcaoPedido.Print_A4.Imp(7, 1, '|PEDIDO: ' +  FormatFloat('000000', DMRecepcaoPedido.fdqryImprime_Pedido_MestrePEV_ID.AsInteger));
//  DMRecepcaoPedido.Print_A4.Imp(7, 18, 'VENDEDOR: ' + Copy(DMRecepcaoPedido.fdqryImprime_Pedido_MestreVDR_RSOCIAL_NOME.AsString, 01, 17) );
//  DMRecepcaoPedido.Print_A4.Imp(7, 50, 'EMISSAO: ' + FormatDateTime('DD/MM/YYYY', DMRecepcaoPedido.fdqryImprime_Pedido_MestreRECP_DT_EMISSAO.AsDateTime));
//  DMRecepcaoPedido.Print_A4.Imp(7, 70, 'HORA: ' + FormatDateTime('HH:MM:SS', DMRecepcaoPedido.fdqryImprime_Pedido_MestreRECP_DT_LANCAMENTO.AsDateTime));
//  DMRecepcaoPedido.Print_A4.Imp(7, 87, 'PAG: ' + FormatFloat('00', Pagina)); // aqui é método de contagem de páginas
//  DMRecepcaoPedido.Print_A4.Imp(7, 95, '|');
//
//  DMRecepcaoPedido.Print_A4.Imp(8, 1, copy('|CLIENTE: ' + FormatFloat('00000', DMRecepcaoPedido.fdqryImprime_Pedido_MestreRECP_CLIENTE.AsInteger) + ' - ' + DMRecepcaoPedido.fdqryImprime_Pedido_MestreCLI_RSOCIAL_NOME.AsString, 1, 58));
//  DMRecepcaoPedido.Print_A4.Imp(8, 60, Copy('FORMA PAGTO: ' + DMRecepcaoPedido.fdqryImprime_Pedido_MestreFPG_DESCRICAO.AsString, 01, 34));
//  DMRecepcaoPedido.Print_A4.Imp(8, 95, '|');
//
//  DMRecepcaoPedido.Print_A4.Imp(9, 01, '|ENDERECO: ' + copy(DMRecepcaoPedido.fdqryImprime_Pedido_MestreCLI_ENDERECO.AsString, 1 ,69) + ', ' + copy(DMRecepcaoPedido.fdqryImprime_Pedido_MestreCLI_NUMERO.AsString, 1, 8));
//  DMRecepcaoPedido.Print_A4.Imp(9, 79, ' CEP: ' +copy(TGlobal.GetInstance.FormatarCampo('CEP', DMRecepcaoPedido.fdqryImprime_Pedido_MestreCLI_CEP.AsString),1 ,9));
//  DMRecepcaoPedido.Print_A4.Imp(9, 95, '|');
//
//  DMRecepcaoPedido.Print_A4.Imp(10, 1, '|BAIRRO: ' + copy(DMRecepcaoPedido.fdqryImprime_Pedido_MestreCLI_BAIRRO.AsString,1 ,28));
//  DMRecepcaoPedido.Print_A4.Imp(10, 39, 'CIDADE: ' + copy(DMRecepcaoPedido.fdqryImprime_Pedido_MestreCID_NOME.AsString, 1, 24) + ' - ' + copy(DMRecepcaoPedido.fdqryImprime_Pedido_MestreEST_SIGLA.AsString, 1, 2));
//
//  DMRecepcaoPedido.Print_A4.Imp(10, 76, 'TEL: ' + copy(DMRecepcaoPedido.fdqryImprime_Pedido_MestreCLI_TELEFONE.AsString, 1, 13));
//  DMRecepcaoPedido.Print_A4.Imp(10, 95, '|');
//
//
//  DMRecepcaoPedido.Print_A4.Imp(11, 1, '|---------------------------------------------------------------------------------------------|');
//  DMRecepcaoPedido.Print_A4.Imp(12, 1, '| CODIGO    DESCRICAO MERCADORIA                        MARCA          QTD     UNIT     TOTAL |');
//  DMRecepcaoPedido.Print_A4.Imp(13, 1, '|---------------------------------------------------------------------------------------------|');
  Linha := 14;

end;

end.
