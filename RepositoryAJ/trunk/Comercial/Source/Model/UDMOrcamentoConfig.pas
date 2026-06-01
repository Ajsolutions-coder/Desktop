unit UDMOrcamentoConfig;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, ACBrBAL, ACBrBase,
  ACBrECF, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMOrcamentoConfig = class(TDataModule)
    fdtrnsEcf: TFDTransaction;
    fdqryTB_ECF: TFDQuery;
    fdqryLISTA_ECF: TFDQuery;
    fdqryLISTA_ECFECF_EMPRESA: TIntegerField;
    fdqryLISTA_ECFECF_ID: TIntegerField;
    fdqryLISTA_ECFECF_DESCRICAO: TStringField;
    fdqryLISTA_ECFECF_NUMERO_SERIE: TStringField;
    fdqryLISTA_ECFECF_MODELO: TIntegerField;
    fdqryLISTA_ECFECF_MARCA: TStringField;
    fdqryLISTA_ECFECF_NUMERO_CX: TStringField;
    fdqryLISTA_ECFECF_STATUS: TStringField;
    fdqryLISTA_ECFECF_DATA_CADASTRO: TDateField;
    fdqryLISTA_ECFECF_MODELO_IMPRESSAO: TStringField;
    fdqryLISTA_ECFECF_ORCAMENTO_MODELO: TStringField;
    fdqryLISTA_ECFECF_ORCAMENTO_IMP_BOBINA: TStringField;
    fdqryLISTA_ECFECF_ORCAMENTO_PORTA: TStringField;
    fdqryLISTA_ECFECF_ORCAMENTO_PORTA_REDE: TStringField;
    fdqryLISTA_ECFECF_ORCAMENTO_IMP_REDE: TStringField;
    fdqryLISTA_ECFECF_ORCAMENTO_BAUD: TStringField;
    fdqryLISTA_ECFECF_ORCAMENTO_MOSTRAR_PREVIEW: TStringField;
    fdqryLISTA_ECFECF_SOLICITA_TIPO_MOVIMENTO: TStringField;
    dsLISTA_ECF: TDataSource;
    dsTB_ECF: TDataSource;
    ECFImpressora: TACBrECF;
    ECFBalanca: TACBrBAL;
    fdqryLISTA_UN_FRACIONADA: TFDQuery;
    fdqryLISTA_UN_FRACIONADAUNF_EMPRESA: TIntegerField;
    fdqryLISTA_UN_FRACIONADAUNF_ECF: TIntegerField;
    fdqryLISTA_UN_FRACIONADAUNF_UNIDADE: TStringField;
    dsLISTA_UN_FRACIONADA: TDataSource;
    fdqryPESQUISA_UNIDADE_MEDIDA: TFDQuery;
    fdqryPESQUISA_UNIDADE_MEDIDAUN_SIGLA: TStringField;
    fdqryPESQUISA_UNIDADE_MEDIDAUN_DESCRICAO: TStringField;
    dsPESQUISA_UNIDADE_MEDIDA: TDataSource;
    fdqryLISTA_ECF_FORMA_PGTO: TFDQuery;
    fdqryLISTA_ECF_FORMA_PGTOECFF_EMPRESA: TIntegerField;
    fdqryLISTA_ECF_FORMA_PGTOECFF_ECF: TIntegerField;
    fdqryLISTA_ECF_FORMA_PGTOECFF_ID: TIntegerField;
    fdqryLISTA_ECF_FORMA_PGTOECFF_DESCRICAO: TStringField;
    fdqryLISTA_ECF_FORMA_PGTOECFF_TEF: TStringField;
    fdqryLISTA_ECF_FORMA_PGTOECFF_STATUS: TStringField;
    fdqryLISTA_ECF_FORMA_PGTOECFF_PADRAO: TStringField;
    fdqryLISTA_ECF_FORMA_PGTOECFF_VINCULADO: TStringField;
    fdqryLISTA_ECF_FORMA_PGTOECFF_PARCELAR: TStringField;
    fdqryLISTA_ECF_FORMA_PGTOECFF_INDICE: TStringField;
    dsLISTA_ECF_FORMA_PGTO: TDataSource;
    fdqryTB_ECF_FORMA_PGTO: TFDQuery;
    fdqryTB_ECF_FORMA_PGTOECFF_EMPRESA: TIntegerField;
    fdqryTB_ECF_FORMA_PGTOECFF_ECF: TIntegerField;
    fdqryTB_ECF_FORMA_PGTOECFF_ID: TIntegerField;
    fdqryTB_ECF_FORMA_PGTOECFF_DESCRICAO: TStringField;
    fdqryTB_ECF_FORMA_PGTOECFF_TEF: TStringField;
    fdqryTB_ECF_FORMA_PGTOECFF_STATUS: TStringField;
    fdqryTB_ECF_FORMA_PGTOECFF_PADRAO: TStringField;
    fdqryTB_ECF_FORMA_PGTOECFF_VINCULADO: TStringField;
    fdqryTB_ECF_FORMA_PGTOECFF_ESPECIE_MOEDA: TStringField;
    fdqryTB_ECF_FORMA_PGTOECFF_PARCELAR: TStringField;
    fdqryTB_ECF_FORMA_PGTOECFF_MAX_PARCELAR: TIntegerField;
    fdqryTB_ECF_FORMA_PGTOECFF_INDICE: TStringField;
    dsTB_ECF_FORMA_PGTO: TDataSource;
    fdqryTB_ECF_TEF: TFDQuery;
    fdqryTB_ECF_TEFTEF_EMPRESA: TIntegerField;
    fdqryTB_ECF_TEFTEF_CODIGO_LOJA: TStringField;
    fdqryTB_ECF_TEFTEF_ENDERECO_IP: TStringField;
    fdqryTB_ECF_TEFTEF_NUMERO_TERMINAL: TStringField;
    fdqryTB_ECF_TEFTEF_MAXIMO_CARTOES: TIntegerField;
    fdqryTB_ECF_TEFTEF_PIN_PAD_PORTA: TIntegerField;
    dsTB_ECF_TEF: TDataSource;
    fdqryPESQUISA_ECF: TFDQuery;
    fdqryPESQUISA_ECFECF_ID: TIntegerField;
    fdqryPESQUISA_ECFECF_DESCRICAO: TStringField;
    fdqryPESQUISA_ECFECF_NUMERO_CX: TStringField;
    fdqryPESQUISA_ECFECF_MODELO: TStringField;
    fdqryPESQUISA_ECFECF_NUMERO_SERIE: TStringField;
    fdqryLISTA_ECFECF_NFCE_SERIE: TIntegerField;
    fdqryPESQUISA_ECFECF_NFCE_SERIE: TIntegerField;
    fdqryPESQUISA_NFCE: TFDQuery;
    fdqryPESQUISA_NFCEECF_ID: TIntegerField;
    fdqryPESQUISA_NFCEECF_DESCRICAO: TStringField;
    fdqryPESQUISA_NFCEECF_NFCE_SERIE: TIntegerField;
    fdqryTB_ECFECF_EMPRESA: TIntegerField;
    fdqryTB_ECFECF_ID: TIntegerField;
    fdqryTB_ECFECF_DESCRICAO: TStringField;
    fdqryTB_ECFECF_NUMERO_SERIE: TStringField;
    fdqryTB_ECFECF_MODELO: TIntegerField;
    fdqryTB_ECFECF_PORTA: TStringField;
    fdqryTB_ECFECF_VELOCIDADE: TIntegerField;
    fdqryTB_ECFECF_TIME_OUT: TIntegerField;
    fdqryTB_ECFECF_MD5: TStringField;
    fdqryTB_ECFECF_MODELO_COMERCIAL: TStringField;
    fdqryTB_ECFECF_MARCA: TStringField;
    fdqryTB_ECFECF_NUMERO_CX: TStringField;
    fdqryTB_ECFECF_STATUS: TStringField;
    fdqryTB_ECFECF_DATA_CADASTRO: TDateField;
    fdqryTB_ECFECF_INTERVALO: TIntegerField;
    fdqryTB_ECFECF_SOFT_HOUSE: TIntegerField;
    fdqryTB_ECFECF_CODIGO_CONSUMIDOR: TIntegerField;
    fdqryTB_ECFECF_BAL_MODELO: TIntegerField;
    fdqryTB_ECFECF_BAL_PORTA: TStringField;
    fdqryTB_ECFECF_BAL_VELOCIDADE: TStringField;
    fdqryTB_ECFECF_BAL_DATA: TStringField;
    fdqryTB_ECFECF_BAL_PARITY: TIntegerField;
    fdqryTB_ECFECF_BAL_STOP: TIntegerField;
    fdqryTB_ECFECF_BAL_HANDSHAKE: TIntegerField;
    fdqryTB_ECFECF_BAL_TIME_OUT: TIntegerField;
    fdqryTB_ECFECF_BAL_MONITORAR: TStringField;
    fdqryTB_ECFECF_BAL_CODIGO: TIntegerField;
    fdqryTB_ECFECF_BAL_INICIO: TIntegerField;
    fdqryTB_ECFECF_BAL_TAMANHO: TIntegerField;
    fdqryTB_ECFECF_MENSAGEM_CUPOM: TStringField;
    fdqryTB_ECFECF_QTDE_MAX_INTEIRO: TIntegerField;
    fdqryTB_ECFECF_QTDE_MAX_FRACIONADO: TBCDField;
    fdqryTB_ECFECF_IMPRIMIR_VENDEDOR: TStringField;
    fdqryTB_ECFECF_VENDER_ESTOQUE_NEGATIVO: TStringField;
    fdqryTB_ECFECF_IMPRIMIR_DEBITO: TStringField;
    fdqryTB_ECFECF_PEDIR_LIBERACAO: TStringField;
    fdqryTB_ECFECF_LANCAR_CHEQUE: TStringField;
    fdqryTB_ECFECF_LIBERAR_PARCELA: TStringField;
    fdqryTB_ECFECF_MODELO_IMPRESSAO: TStringField;
    fdqryTB_ECFECF_ORCAMENTO_MODELO: TStringField;
    fdqryTB_ECFECF_ORCAMENTO_IMP_BOBINA: TStringField;
    fdqryTB_ECFECF_ORCAMENTO_PORTA: TStringField;
    fdqryTB_ECFECF_ORCAMENTO_BAUD: TStringField;
    fdqryTB_ECFECF_ORCAMENTO_PORTA_REDE: TStringField;
    fdqryTB_ECFECF_ORCAMENTO_IMP_REDE: TStringField;
    fdqryTB_ECFECF_ORCAMENTO_MOSTRAR_PREVIEW: TStringField;
    fdqryTB_ECFECF_SOLICITA_TIPO_MOVIMENTO: TStringField;
    fdqryTB_ECFECF_PERMITIR_ALTERAR_PRECO: TStringField;
    fdqryTB_ECFECF_INFORMAR_COMISSIONADO: TStringField;
    fdqryTB_ECFECF_ORDEM_IMPRESSAO: TStringField;
    fdqryTB_ECFECF_ARQUIVO_IMPRESSAO: TStringField;
    fdqryTB_ECFECF_ORCAMENTO_MOSTRAR_IMP: TStringField;
    fdqryTB_ECFECF_ARQUIVO_PROMISSORIA: TStringField;
    fdqryTB_ECFECF_IMPRIMIR_AO_GRAVAR: TStringField;
    fdqryTB_ECFECF_ARQUIVO_SAN_SUP: TStringField;
    fdqryTB_ECFECF_IMPRIMIR_NOME_EMPRESA: TStringField;
    fdqryTB_ECFECF_ORCAMENTO_VENDA_CONTINUA: TStringField;
    fdqryTB_ECFECF_ORCAMENTO_TIPO_FOLHA: TIntegerField;
    fdqryTB_ECFECF_TIPO_PROMISSORIA: TStringField;
    fdqryTB_ECFECF_TEM_TEF: TStringField;
    fdqryTB_ECFECF_QTDE_VIAS_PRAZO: TIntegerField;
    fdqryTB_ECFECF_TIPO_CONSULTA: TStringField;
    fdqryTB_ECFECF_DESC_PADRAO_TIPO: TStringField;
    fdqryTB_ECFECF_DESC_PADRAO_VALOR: TBCDField;
    fdqryTB_ECFECF_ALTERAR_DESCONTO: TStringField;
    fdqryTB_ECFECF_ORCAMENTO_QTDE_LINHAS: TIntegerField;
    fdqryTB_ECFECF_QUAL_ESTOQUE_BAIXAR: TStringField;
    fdqryTB_ECFECF_RESTAURANTE: TStringField;
    fdqryTB_ECFECF_TEMPO_ATUALIZACAO: TIntegerField;
    fdqryTB_ECFECF_DESCRICAO_GRANDE: TStringField;
    fdqryTB_ECFECF_TRUNCAR_BALANCA: TStringField;
    fdqryTB_ECFECF_INDICE_CONF_MESAS: TStringField;
    fdqryTB_ECFECF_INDICE_MESAS_ABERTAS: TStringField;
    fdqryTB_ECFECF_FECHAR_FORMA_CLIENTE: TStringField;
    fdqryTB_ECFECF_GERAR_MOVIMENTACAO_ITEM: TStringField;
    fdqryTB_ECFECF_BAL_BUSCA_PESO: TStringField;
    fdqryTB_ECFECF_CONTROLAR_CARTAO_CREDITO: TStringField;
    fdqryTB_ECFECF_TEMPO_CONSUMINDO: TIntegerField;
    fdqryTB_ECFECF_TEMPO_OCIOSA: TIntegerField;
    fdqryTB_ECFECF_TEMPO_PERDIDA: TIntegerField;
    fdqryTB_ECFECF_CONTROLA_COMANDA: TStringField;
    fdqryTB_ECFECF_PRECO_PADRAO: TStringField;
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
    fdqryTB_ECFECF_HOTEL: TStringField;
    fdqryTB_ECFECF_HOTEL_GRUPO: TIntegerField;
    fdqryTB_ECFECF_INFORMAR_PESSOAS: TStringField;
    fdqryTB_ECFECF_HORARIO_INICIAL: TTimeField;
    fdqryTB_ECFECF_HORARIO_FINAL: TTimeField;
    fdqryTB_ECFECF_PERMITIR_DESCONTO_PROMOCAO: TStringField;
    fdqryTB_ECFECF_MOSTRAR_QUAL_ESTOQUE: TStringField;
    fdqryTB_ECFECF_FC_CX_IMPORTADO: TStringField;
    fdqryTB_ECFECF_FC_CX_POR_DATA: TStringField;
    fdqryTB_ECFECF_NFCE: TStringField;
    fdqryTB_ECFECF_CAIXA: TIntegerField;
    fdqryTB_ECFECF_MOSTRAR_VENDAS: TStringField;
    fdqryTB_ECFECF_DESCONTO_NFCE: TStringField;
    fdqryTB_ECFECF_CANCELAR_SEM_ITEM: TStringField;
    fdqryTB_ECFECF_TIPO_CALC_COMISSAO: TStringField;
    fdqryTB_ECFECF_INFORMAR_SUPERVISOR: TStringField;
    fdqryTB_ECFECF_TABELA_PRECO: TIntegerField;
    fdqryTB_ECFECF_HABILITAR_DESCONTO_UNITARIO: TStringField;
    fdqryTB_ECFECF_HABILITAR_CANCELAR_FAT: TStringField;
    fdqryTB_ECFECF_HABILITAR_CAIXA_RECEBER: TStringField;
    fdqryTB_ECFECF_TROCA_EMISSAO_AUTOMATICA: TStringField;
    fdqryTB_ECFECF_IMPRIMIR_PRINT_MODE: TStringField;
    fdqryTB_ECFECF_IMPRIMIR_SEM_PAGAMENTO: TStringField;
    fdqryTB_ECFECF_IMPRIMIR_COZINHA_VALORES: TStringField;
    fdqryTB_ECFECF_VAREJO_SHOPPING: TIntegerField;
    fdqryTB_ECFECF_MOSTRAR_DEB_VCTO: TStringField;
    fdqryTB_ECFECF_PERMITIR_DESCONTO_TABELA: TStringField;
    fdqryTB_ECFECF_DESCONTO_MAXIMO: TCurrencyField;
    fdqryTB_ECFECF_IMPRIMIR_COZINHA: TStringField;
    fdqryTB_ECFECF_MOSTRAR_ESTOQUE_POSITIVO: TStringField;
    fdqryTB_ECFECF_PERMITIR_MUDAR_PRECO: TStringField;
    fdqryTB_ECFECF_MOSTRAR_ERRO: TStringField;
    fdqryTB_ECFECF_PERMITIR_ALTERAR_PARCELAS: TStringField;
    fdqryTB_ECFECF_HABILITAR_VENDA_AGRUPADA: TStringField;
    fdqryTB_ECFECF_CODIGO_NFCE_VENDA_AGRUPADA: TIntegerField;
    fdqryTB_ECFECF_ARQUIVO_IMPRESSAO_COZINHA: TStringField;
    fdqryTB_ECFECF_BUSCAR_VEND_CADASTRO: TStringField;
    fdqryTB_ECFECF_BAIXAR_COMPOSICAO: TStringField;
    fdqryTB_ECFECF_PERGUNTAR_LOCAL_VENDA: TStringField;
    fdqryTB_ECFECF_ITEM_KG: TIntegerField;
    fdqryTB_ECFECF_COPIAS_COZINHA: TIntegerField;
    fdqryTB_ECFECF_ARQUIVO_PAINEL_SENHA: TStringField;
    fdqryTB_ECFECF_MOSTRAR_ABAIXO_MINIMO: TStringField;
    fdqryTB_ECFECF_PDV_NOVO: TStringField;
    fdqryTB_ECFECF_PGTO_TOUCH_LINHA: TIntegerField;
    fdqryTB_ECFECF_PGTO_TOUCH_COLUNA: TIntegerField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMOrcamentoConfig: TDMOrcamentoConfig;

implementation

uses
  UDMBase;



{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
