object DMECF: TDMECF
  Height = 548
  Width = 1048
  object fdtrnsEcf: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 57
  end
  object fdqryTB_ECF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEcf
    SQL.Strings = (
      'select *'
      'from tb_ecf'
      'where '
      '   ('
      '      (tb_ecf.ecf_empresa = :ecf_empresa)'
      '   and '
      '      (tb_ecf.ecf_id = :ecf_id)'
      '   )')
    Left = 180
    Top = 169
    ParamData = <
      item
        Name = 'ECF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ECF_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_ECFECF_EMPRESA: TIntegerField
      FieldName = 'ECF_EMPRESA'
      Origin = 'ECF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ECFECF_ID: TIntegerField
      FieldName = 'ECF_ID'
      Origin = 'ECF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ECFECF_DESCRICAO: TStringField
      FieldName = 'ECF_DESCRICAO'
      Origin = 'ECF_DESCRICAO'
      Size = 50
    end
    object fdqryTB_ECFECF_NUMERO_SERIE: TStringField
      FieldName = 'ECF_NUMERO_SERIE'
      Origin = 'ECF_NUMERO_SERIE'
      Size = 30
    end
    object fdqryTB_ECFECF_MODELO: TIntegerField
      FieldName = 'ECF_MODELO'
      Origin = 'ECF_MODELO'
    end
    object fdqryTB_ECFECF_PORTA: TStringField
      FieldName = 'ECF_PORTA'
      Origin = 'ECF_PORTA'
    end
    object fdqryTB_ECFECF_VELOCIDADE: TIntegerField
      FieldName = 'ECF_VELOCIDADE'
      Origin = 'ECF_VELOCIDADE'
    end
    object fdqryTB_ECFECF_TIME_OUT: TIntegerField
      FieldName = 'ECF_TIME_OUT'
      Origin = 'ECF_TIME_OUT'
    end
    object fdqryTB_ECFECF_INTERVALO: TIntegerField
      FieldName = 'ECF_INTERVALO'
      Origin = 'ECF_INTERVALO'
    end
    object fdqryTB_ECFECF_MD5: TStringField
      FieldName = 'ECF_MD5'
      Origin = 'ECF_MD5'
      Size = 50
    end
    object fdqryTB_ECFECF_MODELO_COMERCIAL: TStringField
      FieldName = 'ECF_MODELO_COMERCIAL'
      Origin = 'ECF_MODELO_COMERCIAL'
      Size = 30
    end
    object fdqryTB_ECFECF_MARCA: TStringField
      FieldName = 'ECF_MARCA'
      Origin = 'ECF_MARCA'
      Size = 30
    end
    object fdqryTB_ECFECF_NUMERO_CX: TStringField
      FieldName = 'ECF_NUMERO_CX'
      Origin = 'ECF_NUMERO_CX'
      Size = 3
    end
    object fdqryTB_ECFECF_STATUS: TStringField
      FieldName = 'ECF_STATUS'
      Origin = 'ECF_STATUS'
      Size = 1
    end
    object fdqryTB_ECFECF_DATA_CADASTRO: TDateField
      FieldName = 'ECF_DATA_CADASTRO'
      Origin = 'ECF_DATA_CADASTRO'
    end
    object fdqryTB_ECFECF_SOFT_HOUSE: TIntegerField
      FieldName = 'ECF_SOFT_HOUSE'
      Origin = 'ECF_SOFT_HOUSE'
    end
    object fdqryTB_ECFECF_CODIGO_CONSUMIDOR: TIntegerField
      FieldName = 'ECF_CODIGO_CONSUMIDOR'
      Origin = 'ECF_CODIGO_CONSUMIDOR'
    end
    object fdqryTB_ECFECF_MENSAGEM_CUPOM: TStringField
      FieldName = 'ECF_MENSAGEM_CUPOM'
      Origin = 'ECF_MENSAGEM_CUPOM'
      Size = 96
    end
    object fdqryTB_ECFECF_QTDE_MAX_INTEIRO: TIntegerField
      FieldName = 'ECF_QTDE_MAX_INTEIRO'
      Origin = 'ECF_QTDE_MAX_INTEIRO'
    end
    object fdqryTB_ECFECF_QTDE_MAX_FRACIONADO: TBCDField
      FieldName = 'ECF_QTDE_MAX_FRACIONADO'
      Origin = 'ECF_QTDE_MAX_FRACIONADO'
      DisplayFormat = ',0.000'
      Precision = 18
      Size = 3
    end
    object fdqryTB_ECFECF_IMPRIMIR_VENDEDOR: TStringField
      FieldName = 'ECF_IMPRIMIR_VENDEDOR'
      Origin = 'ECF_IMPRIMIR_VENDEDOR'
      Size = 1
    end
    object fdqryTB_ECFECF_VENDER_ESTOQUE_NEGATIVO: TStringField
      FieldName = 'ECF_VENDER_ESTOQUE_NEGATIVO'
      Origin = 'ECF_VENDER_ESTOQUE_NEGATIVO'
      Size = 1
    end
    object fdqryTB_ECFECF_IMPRIMIR_DEBITO: TStringField
      FieldName = 'ECF_IMPRIMIR_DEBITO'
      Origin = 'ECF_IMPRIMIR_DEBITO'
      Size = 1
    end
    object fdqryTB_ECFECF_PEDIR_LIBERACAO: TStringField
      FieldName = 'ECF_PEDIR_LIBERACAO'
      Origin = 'ECF_PEDIR_LIBERACAO'
      Size = 1
    end
    object fdqryTB_ECFECF_LANCAR_CHEQUE: TStringField
      FieldName = 'ECF_LANCAR_CHEQUE'
      Origin = 'ECF_LANCAR_CHEQUE'
      Size = 1
    end
    object fdqryTB_ECFECF_BAL_MONITORAR: TStringField
      FieldName = 'ECF_BAL_MONITORAR'
      Origin = 'ECF_BAL_MONITORAR'
      Size = 1
    end
    object fdqryTB_ECFECF_BAL_MODELO: TIntegerField
      FieldName = 'ECF_BAL_MODELO'
      Origin = 'ECF_BAL_MODELO'
    end
    object fdqryTB_ECFECF_BAL_PORTA: TStringField
      FieldName = 'ECF_BAL_PORTA'
      Origin = 'ECF_BAL_PORTA'
    end
    object fdqryTB_ECFECF_BAL_VELOCIDADE: TStringField
      FieldName = 'ECF_BAL_VELOCIDADE'
      Origin = 'ECF_BAL_VELOCIDADE'
      Size = 10
    end
    object fdqryTB_ECFECF_BAL_DATA: TStringField
      FieldName = 'ECF_BAL_DATA'
      Origin = 'ECF_BAL_DATA'
      Size = 10
    end
    object fdqryTB_ECFECF_BAL_PARITY: TIntegerField
      FieldName = 'ECF_BAL_PARITY'
      Origin = 'ECF_BAL_PARITY'
    end
    object fdqryTB_ECFECF_BAL_STOP: TIntegerField
      FieldName = 'ECF_BAL_STOP'
      Origin = 'ECF_BAL_STOP'
    end
    object fdqryTB_ECFECF_BAL_HANDSHAKE: TIntegerField
      FieldName = 'ECF_BAL_HANDSHAKE'
      Origin = 'ECF_BAL_HANDSHAKE'
    end
    object fdqryTB_ECFECF_BAL_TIME_OUT: TIntegerField
      FieldName = 'ECF_BAL_TIME_OUT'
      Origin = 'ECF_BAL_TIME_OUT'
    end
    object fdqryTB_ECFECF_BAL_CODIGO: TIntegerField
      FieldName = 'ECF_BAL_CODIGO'
      Origin = 'ECF_BAL_CODIGO'
    end
    object fdqryTB_ECFECF_BAL_INICIO: TIntegerField
      FieldName = 'ECF_BAL_INICIO'
      Origin = 'ECF_BAL_INICIO'
    end
    object fdqryTB_ECFECF_BAL_TAMANHO: TIntegerField
      FieldName = 'ECF_BAL_TAMANHO'
      Origin = 'ECF_BAL_TAMANHO'
    end
    object fdqryTB_ECFECF_LIBERAR_PARCELA: TStringField
      FieldName = 'ECF_LIBERAR_PARCELA'
      Origin = 'ECF_LIBERAR_PARCELA'
      Size = 10
    end
    object fdqryTB_ECFECF_ORCAMENTO_MOSTRAR_PREVIEW: TStringField
      FieldName = 'ECF_ORCAMENTO_MOSTRAR_PREVIEW'
      Origin = 'ECF_ORCAMENTO_MOSTRAR_PREVIEW'
      Size = 1
    end
    object fdqryTB_ECFECF_SOLICITA_TIPO_MOVIMENTO: TStringField
      FieldName = 'ECF_SOLICITA_TIPO_MOVIMENTO'
      Origin = 'ECF_SOLICITA_TIPO_MOVIMENTO'
      Size = 1
    end
    object fdqryTB_ECFECF_PERMITIR_ALTERAR_PRECO: TStringField
      FieldName = 'ECF_PERMITIR_ALTERAR_PRECO'
      Origin = 'ECF_PERMITIR_ALTERAR_PRECO'
      Size = 1
    end
    object fdqryTB_ECFECF_INFORMAR_COMISSIONADO: TStringField
      FieldName = 'ECF_INFORMAR_COMISSIONADO'
      Origin = 'ECF_INFORMAR_COMISSIONADO'
      Size = 1
    end
    object fdqryTB_ECFECF_MODELO_IMPRESSAO: TStringField
      FieldName = 'ECF_MODELO_IMPRESSAO'
      Origin = 'ECF_MODELO_IMPRESSAO'
      Size = 1
    end
    object fdqryTB_ECFECF_ORCAMENTO_MODELO: TStringField
      FieldName = 'ECF_ORCAMENTO_MODELO'
      Origin = 'ECF_ORCAMENTO_MODELO'
    end
    object fdqryTB_ECFECF_ORCAMENTO_IMP_BOBINA: TStringField
      FieldName = 'ECF_ORCAMENTO_IMP_BOBINA'
      Origin = 'ECF_ORCAMENTO_IMP_BOBINA'
      Size = 1
    end
    object fdqryTB_ECFECF_ORCAMENTO_PORTA: TStringField
      FieldName = 'ECF_ORCAMENTO_PORTA'
      Origin = 'ECF_ORCAMENTO_PORTA'
    end
    object fdqryTB_ECFECF_ORCAMENTO_BAUD: TStringField
      FieldName = 'ECF_ORCAMENTO_BAUD'
      Origin = 'ECF_ORCAMENTO_BAUD'
    end
    object fdqryTB_ECFECF_ORCAMENTO_PORTA_REDE: TStringField
      FieldName = 'ECF_ORCAMENTO_PORTA_REDE'
      Origin = 'ECF_ORCAMENTO_PORTA_REDE'
      Size = 50
    end
    object fdqryTB_ECFECF_ORCAMENTO_IMP_REDE: TStringField
      FieldName = 'ECF_ORCAMENTO_IMP_REDE'
      Origin = 'ECF_ORCAMENTO_IMP_REDE'
      Size = 1
    end
    object fdqryTB_ECFECF_ORDEM_IMPRESSAO: TStringField
      FieldName = 'ECF_ORDEM_IMPRESSAO'
      Origin = 'ECF_ORDEM_IMPRESSAO'
      Size = 1
    end
    object fdqryTB_ECFECF_ARQUIVO_IMPRESSAO: TStringField
      FieldName = 'ECF_ARQUIVO_IMPRESSAO'
      Origin = 'ECF_ARQUIVO_IMPRESSAO'
      Size = 255
    end
    object fdqryTB_ECFECF_ORCAMENTO_MOSTRAR_IMP: TStringField
      FieldName = 'ECF_ORCAMENTO_MOSTRAR_IMP'
      Origin = 'ECF_ORCAMENTO_MOSTRAR_IMP'
      Size = 1
    end
    object fdqryTB_ECFECF_ARQUIVO_PROMISSORIA: TStringField
      FieldName = 'ECF_ARQUIVO_PROMISSORIA'
      Origin = 'ECF_ARQUIVO_PROMISSORIA'
      Size = 255
    end
    object fdqryTB_ECFECF_IMPRIMIR_AO_GRAVAR: TStringField
      FieldName = 'ECF_IMPRIMIR_AO_GRAVAR'
      Origin = 'ECF_IMPRIMIR_AO_GRAVAR'
      Size = 1
    end
    object fdqryTB_ECFECF_ARQUIVO_SAN_SUP: TStringField
      FieldName = 'ECF_ARQUIVO_SAN_SUP'
      Origin = 'ECF_ARQUIVO_SAN_SUP'
      Size = 255
    end
    object fdqryTB_ECFECF_IMPRIMIR_NOME_EMPRESA: TStringField
      FieldName = 'ECF_IMPRIMIR_NOME_EMPRESA'
      Origin = 'ECF_IMPRIMIR_NOME_EMPRESA'
      Size = 1
    end
    object fdqryTB_ECFECF_ORCAMENTO_VENDA_CONTINUA: TStringField
      FieldName = 'ECF_ORCAMENTO_VENDA_CONTINUA'
      Origin = 'ECF_ORCAMENTO_VENDA_CONTINUA'
      Size = 1
    end
    object fdqryTB_ECFECF_ORCAMENTO_TIPO_FOLHA: TIntegerField
      FieldName = 'ECF_ORCAMENTO_TIPO_FOLHA'
      Origin = 'ECF_ORCAMENTO_TIPO_FOLHA'
    end
    object fdqryTB_ECFECF_TIPO_PROMISSORIA: TStringField
      FieldName = 'ECF_TIPO_PROMISSORIA'
      Origin = 'ECF_TIPO_PROMISSORIA'
      Size = 1
    end
    object fdqryTB_ECFECF_TEM_TEF: TStringField
      FieldName = 'ECF_TEM_TEF'
      Origin = 'ECF_TEM_TEF'
      Size = 1
    end
    object fdqryTB_ECFECF_QTDE_VIAS_PRAZO: TIntegerField
      FieldName = 'ECF_QTDE_VIAS_PRAZO'
      Origin = 'ECF_QTDE_VIAS_PRAZO'
    end
    object fdqryTB_ECFECF_TIPO_CONSULTA: TStringField
      FieldName = 'ECF_TIPO_CONSULTA'
      Origin = 'ECF_TIPO_CONSULTA'
      Size = 1
    end
    object fdqryTB_ECFECF_DESC_PADRAO_TIPO: TStringField
      DisplayLabel = 'Tipo Desconto'
      FieldName = 'ECF_DESC_PADRAO_TIPO'
      Origin = 'ECF_DESC_PADRAO_TIPO'
      Size = 1
    end
    object fdqryTB_ECFECF_DESC_PADRAO_VALOR: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'ECF_DESC_PADRAO_VALOR'
      Origin = 'ECF_DESC_PADRAO_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ECFECF_ALTERAR_DESCONTO: TStringField
      DisplayLabel = 'Alterar Desconto'
      FieldName = 'ECF_ALTERAR_DESCONTO'
      Origin = 'ECF_ALTERAR_DESCONTO'
      Size = 1
    end
    object fdqryTB_ECFECF_ORCAMENTO_QTDE_LINHAS: TIntegerField
      FieldName = 'ECF_ORCAMENTO_QTDE_LINHAS'
      Origin = 'ECF_ORCAMENTO_QTDE_LINHAS'
    end
    object fdqryTB_ECFECF_QUAL_ESTOQUE_BAIXAR: TStringField
      FieldName = 'ECF_QUAL_ESTOQUE_BAIXAR'
      Origin = 'ECF_QUAL_ESTOQUE_BAIXAR'
      Size = 1
    end
    object fdqryTB_ECFECF_RESTAURANTE: TStringField
      FieldName = 'ECF_RESTAURANTE'
      Origin = 'ECF_RESTAURANTE'
      Size = 1
    end
    object fdqryTB_ECFECF_TEMPO_ATUALIZACAO: TIntegerField
      FieldName = 'ECF_TEMPO_ATUALIZACAO'
      Origin = 'ECF_TEMPO_ATUALIZACAO'
    end
    object fdqryTB_ECFECF_DESCRICAO_GRANDE: TStringField
      FieldName = 'ECF_DESCRICAO_GRANDE'
      Origin = 'ECF_DESCRICAO_GRANDE'
      Size = 1
    end
    object fdqryTB_ECFECF_TRUNCAR_BALANCA: TStringField
      FieldName = 'ECF_TRUNCAR_BALANCA'
      Origin = 'ECF_TRUNCAR_BALANCA'
      Size = 1
    end
    object fdqryTB_ECFECF_INDICE_CONF_MESAS: TStringField
      FieldName = 'ECF_INDICE_CONF_MESAS'
      Origin = 'ECF_INDICE_CONF_MESAS'
      Size = 2
    end
    object fdqryTB_ECFECF_INDICE_MESAS_ABERTAS: TStringField
      FieldName = 'ECF_INDICE_MESAS_ABERTAS'
      Origin = 'ECF_INDICE_MESAS_ABERTAS'
      Size = 2
    end
    object fdqryTB_ECFECF_BAL_BUSCA_PESO: TStringField
      FieldName = 'ECF_BAL_BUSCA_PESO'
      Origin = 'ECF_BAL_BUSCA_PESO'
      Size = 1
    end
    object fdqryTB_ECFECF_CONTROLAR_CARTAO_CREDITO: TStringField
      FieldName = 'ECF_CONTROLAR_CARTAO_CREDITO'
      Origin = 'ECF_CONTROLAR_CARTAO_CREDITO'
      Size = 1
    end
    object fdqryTB_ECFECF_PRECO_PADRAO: TStringField
      FieldName = 'ECF_PRECO_PADRAO'
      Origin = 'ECF_PRECO_PADRAO'
      Size = 1
    end
    object fdqryTB_ECFECF_TEMPO_CONSUMINDO: TIntegerField
      FieldName = 'ECF_TEMPO_CONSUMINDO'
      Origin = 'ECF_TEMPO_CONSUMINDO'
    end
    object fdqryTB_ECFECF_TEMPO_PERDIDA: TIntegerField
      FieldName = 'ECF_TEMPO_PERDIDA'
      Origin = 'ECF_TEMPO_PERDIDA'
    end
    object fdqryTB_ECFECF_CAMINHO_IMAGENS: TStringField
      FieldName = 'ECF_CAMINHO_IMAGENS'
      Origin = 'ECF_CAMINHO_IMAGENS'
      Size = 2000
    end
    object fdqryTB_ECFECF_FECHAR_FORMA_CLIENTE: TStringField
      FieldName = 'ECF_FECHAR_FORMA_CLIENTE'
      Origin = 'ECF_FECHAR_FORMA_CLIENTE'
      Size = 1
    end
    object fdqryTB_ECFECF_GERAR_MOVIMENTACAO_ITEM: TStringField
      FieldName = 'ECF_GERAR_MOVIMENTACAO_ITEM'
      Origin = 'ECF_GERAR_MOVIMENTACAO_ITEM'
      Size = 1
    end
    object fdqryTB_ECFECF_TEMPO_OCIOSA: TIntegerField
      FieldName = 'ECF_TEMPO_OCIOSA'
      Origin = 'ECF_TEMPO_OCIOSA'
    end
    object fdqryTB_ECFECF_CONTROLA_COMANDA: TStringField
      FieldName = 'ECF_CONTROLA_COMANDA'
      Origin = 'ECF_CONTROLA_COMANDA'
      Size = 1
    end
    object fdqryTB_ECFECF_COMIDA_KG: TIntegerField
      FieldName = 'ECF_COMIDA_KG'
      Origin = 'ECF_COMIDA_KG'
    end
    object fdqryTB_ECFECF_LIBERAR_PENDENCIA_FIN: TStringField
      FieldName = 'ECF_LIBERAR_PENDENCIA_FIN'
      Origin = 'ECF_LIBERAR_PENDENCIA_FIN'
      Size = 1
    end
    object fdqryTB_ECFECF_DELIVERY: TStringField
      FieldName = 'ECF_DELIVERY'
      Origin = 'ECF_DELIVERY'
      Size = 1
    end
    object fdqryTB_ECFECF_BINA: TStringField
      FieldName = 'ECF_BINA'
      Origin = 'ECF_BINA'
      Size = 1
    end
    object fdqryTB_ECFECF_CAMINHO_BINA: TStringField
      FieldName = 'ECF_CAMINHO_BINA'
      Origin = 'ECF_CAMINHO_BINA'
      Size = 2000
    end
    object fdqryTB_ECFECF_CODIGO_ENTREGADOR: TIntegerField
      FieldName = 'ECF_CODIGO_ENTREGADOR'
      Origin = 'ECF_CODIGO_ENTREGADOR'
    end
    object fdqryTB_ECFECF_CODIGO_TX_ENTREGA: TIntegerField
      FieldName = 'ECF_CODIGO_TX_ENTREGA'
      Origin = 'ECF_CODIGO_TX_ENTREGA'
    end
    object fdqryTB_ECFECF_TP_ENTREGA: TStringField
      FieldName = 'ECF_TP_ENTREGA'
      Origin = 'ECF_TP_ENTREGA'
      Size = 1
    end
    object fdqryTB_ECFECF_CONTROLA_MESA: TStringField
      FieldName = 'ECF_CONTROLA_MESA'
      Origin = 'ECF_CONTROLA_MESA'
      Size = 1
    end
    object fdqryTB_ECFECF_PRE_VENDA: TStringField
      FieldName = 'ECF_PRE_VENDA'
      Origin = 'ECF_PRE_VENDA'
      Size = 1
    end
    object fdqryTB_ECFECF_NFCE_SERIE: TIntegerField
      FieldName = 'ECF_NFCE_SERIE'
      Origin = 'ECF_NFCE_SERIE'
    end
    object fdqryTB_ECFECF_NFCE_EMITIR_CARTAO: TStringField
      FieldName = 'ECF_NFCE_EMITIR_CARTAO'
      Origin = 'ECF_NFCE_EMITIR_CARTAO'
      Size = 1
    end
    object fdqryTB_ECFECF_HOTEL: TStringField
      FieldName = 'ECF_HOTEL'
      Origin = 'ECF_HOTEL'
      Size = 1
    end
    object fdqryTB_ECFECF_INFORMAR_PESSOAS: TStringField
      FieldName = 'ECF_INFORMAR_PESSOAS'
      Origin = 'ECF_INFORMAR_PESSOAS'
      Size = 1
    end
    object fdqryTB_ECFECF_HORARIO_INICIAL: TTimeField
      FieldName = 'ECF_HORARIO_INICIAL'
      Origin = 'ECF_HORARIO_INICIAL'
    end
    object fdqryTB_ECFECF_HORARIO_FINAL: TTimeField
      FieldName = 'ECF_HORARIO_FINAL'
      Origin = 'ECF_HORARIO_FINAL'
    end
    object fdqryTB_ECFECF_PERMITIR_DESCONTO_PROMOCAO: TStringField
      FieldName = 'ECF_PERMITIR_DESCONTO_PROMOCAO'
      Origin = 'ECF_PERMITIR_DESCONTO_PROMOCAO'
      Size = 1
    end
    object fdqryTB_ECFECF_HOTEL_GRUPO: TIntegerField
      FieldName = 'ECF_HOTEL_GRUPO'
      Origin = 'ECF_HOTEL_GRUPO'
    end
    object fdqryTB_ECFECF_MOSTRAR_QUAL_ESTOQUE: TStringField
      FieldName = 'ECF_MOSTRAR_QUAL_ESTOQUE'
      Origin = 'ECF_MOSTRAR_QUAL_ESTOQUE'
      Size = 1
    end
    object fdqryTB_ECFECF_FC_CX_IMPORTADO: TStringField
      FieldName = 'ECF_FC_CX_IMPORTADO'
      Origin = 'ECF_FC_CX_IMPORTADO'
      Size = 1
    end
    object fdqryTB_ECFECF_FC_CX_POR_DATA: TStringField
      FieldName = 'ECF_FC_CX_POR_DATA'
      Origin = 'ECF_FC_CX_POR_DATA'
      Size = 1
    end
    object fdqryTB_ECFECF_NFCE: TStringField
      FieldName = 'ECF_NFCE'
      Origin = 'ECF_NFCE'
      Size = 1
    end
    object fdqryTB_ECFECF_CAIXA: TIntegerField
      FieldName = 'ECF_CAIXA'
      Origin = 'ECF_CAIXA'
    end
    object fdqryTB_ECFECF_MOSTRAR_VENDAS: TStringField
      FieldName = 'ECF_MOSTRAR_VENDAS'
      Origin = 'ECF_MOSTRAR_VENDAS'
      Size = 1
    end
    object fdqryTB_ECFECF_DESCONTO_NFCE: TStringField
      FieldName = 'ECF_DESCONTO_NFCE'
      Origin = 'ECF_DESCONTO_NFCE'
      Size = 1
    end
    object fdqryTB_ECFECF_CANCELAR_SEM_ITEM: TStringField
      FieldName = 'ECF_CANCELAR_SEM_ITEM'
      Origin = 'ECF_CANCELAR_SEM_ITEM'
      Size = 1
    end
    object fdqryTB_ECFECF_TIPO_CALC_COMISSAO: TStringField
      FieldName = 'ECF_TIPO_CALC_COMISSAO'
      Origin = 'ECF_TIPO_CALC_COMISSAO'
      Size = 1
    end
    object fdqryTB_ECFECF_INFORMAR_SUPERVISOR: TStringField
      FieldName = 'ECF_INFORMAR_SUPERVISOR'
      Origin = 'ECF_INFORMAR_SUPERVISOR'
      Size = 1
    end
    object fdqryTB_ECFECF_TABELA_PRECO: TIntegerField
      FieldName = 'ECF_TABELA_PRECO'
      Origin = 'ECF_TABELA_PRECO'
    end
    object fdqryTB_ECFECF_HABILITAR_DESCONTO_UNITARIO: TStringField
      FieldName = 'ECF_HABILITAR_DESCONTO_UNITARIO'
      Origin = 'ECF_HABILITAR_DESCONTO_UNITARIO'
      Size = 1
    end
    object fdqryTB_ECFECF_HABILITAR_CANCELAR_FAT: TStringField
      FieldName = 'ECF_HABILITAR_CANCELAR_FAT'
      Origin = 'ECF_HABILITAR_CANCELAR_FAT'
      Size = 1
    end
    object fdqryTB_ECFECF_HABILITAR_CAIXA_RECEBER: TStringField
      FieldName = 'ECF_HABILITAR_CAIXA_RECEBER'
      Origin = 'ECF_HABILITAR_CAIXA_RECEBER'
      Size = 1
    end
    object fdqryECF_TROCA_EMISSAO_AUTOMATICA: TStringField
      FieldName = 'ECF_TROCA_EMISSAO_AUTOMATICA'
      Origin = 'ECF_TROCA_EMISSAO_AUTOMATICA'
      Size = 1
    end
    object fdqryTB_ECFECF_IMPRIMIR_PRINT_MODE: TStringField
      FieldName = 'ECF_IMPRIMIR_PRINT_MODE'
      Origin = 'ECF_IMPRIMIR_PRINT_MODE'
      Size = 1
    end
    object fdqryTB_ECFECF_IMPRIMIR_SEM_PAGAMENTO: TStringField
      FieldName = 'ECF_IMPRIMIR_SEM_PAGAMENTO'
      Origin = 'ECF_IMPRIMIR_SEM_PAGAMENTO'
      Size = 1
    end
    object fdqryTB_ECFECF_IMPRIMIR_COZINHA_VALORES: TStringField
      FieldName = 'ECF_IMPRIMIR_COZINHA_VALORES'
      Origin = 'ECF_IMPRIMIR_COZINHA_VALORES'
      Size = 1
    end
    object fdqryTB_ECFECF_VAREJO_SHOPPING: TIntegerField
      FieldName = 'ECF_VAREJO_SHOPPING'
      Origin = 'ECF_VAREJO_SHOPPING'
    end
    object fdqryTB_ECFECF_MOSTRAR_DEB_VCTO: TStringField
      FieldName = 'ECF_MOSTRAR_DEB_VCTO'
      Origin = 'ECF_MOSTRAR_DEB_VCTO'
      Size = 1
    end
    object fdqryTB_ECFECF_PERMITIR_DESCONTO_TABELA: TStringField
      FieldName = 'ECF_PERMITIR_DESCONTO_TABELA'
      Origin = 'ECF_PERMITIR_DESCONTO_TABELA'
      Size = 1
    end
    object fdqryTB_ECFECF_DESCONTO_MAXIMO: TCurrencyField
      FieldName = 'ECF_DESCONTO_MAXIMO'
      Origin = 'ECF_DESCONTO_MAXIMO'
    end
    object fdqryTB_ECFECF_IMPRIMIR_COZINHA: TStringField
      FieldName = 'ECF_IMPRIMIR_COZINHA'
      Origin = 'ECF_IMPRIMIR_COZINHA'
      Size = 1
    end
    object fdqryTB_ECFECF_MOSTRAR_ESTOQUE_POSITIVO: TStringField
      FieldName = 'ECF_MOSTRAR_ESTOQUE_POSITIVO'
      Origin = 'ECF_MOSTRAR_ESTOQUE_POSITIVO'
      Size = 1
    end
    object fdqryTB_ECFECF_PERMITIR_MUDAR_PRECO: TStringField
      FieldName = 'ECF_PERMITIR_MUDAR_PRECO'
      Origin = 'ECF_PERMITIR_MUDAR_PRECO'
      Size = 1
    end
    object fdqryTB_ECFECF_MOSTRAR_ERRO: TStringField
      FieldName = 'ECF_MOSTRAR_ERRO'
      Origin = 'ECF_MOSTRAR_ERRO'
      Size = 1
    end
    object fdqryTB_ECFECF_PERMITIR_ALTERAR_PARCELAS: TStringField
      FieldName = 'ECF_PERMITIR_ALTERAR_PARCELAS'
      Origin = 'ECF_PERMITIR_ALTERAR_PARCELAS'
      Size = 1
    end
    object fdqryTB_ECFECF_HABILITAR_VENDA_AGRUPADA: TStringField
      FieldName = 'ECF_HABILITAR_VENDA_AGRUPADA'
      Origin = 'ECF_HABILITAR_VENDA_AGRUPADA'
      Size = 1
    end
    object fdqryTB_ECFECF_CODIGO_NFCE_VENDA_AGRUPADA: TIntegerField
      FieldName = 'ECF_CODIGO_NFCE_VENDA_AGRUPADA'
      Origin = 'ECF_CODIGO_NFCE_VENDA_AGRUPADA'
    end
    object fdqryTB_ECFECF_ARQUIVO_IMPRESSAO_COZINHA: TStringField
      FieldName = 'ECF_ARQUIVO_IMPRESSAO_COZINHA'
      Origin = 'ECF_ARQUIVO_IMPRESSAO_COZINHA'
      Size = 255
    end
    object fdqryTB_ECFECF_BUSCAR_VEND_CADASTRO: TStringField
      FieldName = 'ECF_BUSCAR_VEND_CADASTRO'
      Origin = 'ECF_BUSCAR_VEND_CADASTRO'
      Size = 1
    end
    object fdqryTB_ECFECF_BAIXAR_COMPOSICAO: TStringField
      FieldName = 'ECF_BAIXAR_COMPOSICAO'
      Origin = 'ECF_BAIXAR_COMPOSICAO'
      Size = 1
    end
    object fdqryTB_ECFECF_PERGUNTAR_LOCAL_VENDA: TStringField
      FieldName = 'ECF_PERGUNTAR_LOCAL_VENDA'
      Origin = 'ECF_PERGUNTAR_LOCAL_VENDA'
      Size = 1
    end
    object fdqryTB_ECFECF_ITEM_KG: TIntegerField
      FieldName = 'ECF_ITEM_KG'
      Origin = 'ECF_ITEM_KG'
    end
    object fdqryTB_ECFECF_COPIAS_COZINHA: TIntegerField
      FieldName = 'ECF_COPIAS_COZINHA'
      Origin = 'ECF_COPIAS_COZINHA'
    end
    object fdqryTB_ECFECF_ARQUIVO_PAINEL_SENHA: TStringField
      FieldName = 'ECF_ARQUIVO_PAINEL_SENHA'
      Origin = 'ECF_ARQUIVO_PAINEL_SENHA'
      Size = 255
    end
    object fdqryTB_ECFECF_MOSTRAR_ABAIXO_MINIMO: TStringField
      FieldName = 'ECF_MOSTRAR_ABAIXO_MINIMO'
      Origin = 'ECF_MOSTRAR_ABAIXO_MINIMO'
      Size = 1
    end
    object fdqryTB_ECFECF_PDV_NOVO: TStringField
      FieldName = 'ECF_PDV_NOVO'
      Origin = 'ECF_PDV_NOVO'
      Size = 1
    end
    object fdqryTB_ECFECF_PGTO_TOUCH_LINHA: TIntegerField
      FieldName = 'ECF_PGTO_TOUCH_LINHA'
      Origin = 'ECF_PGTO_TOUCH_LINHA'
    end
    object fdqryTB_ECFECF_PGTO_TOUCH_COLUNA: TIntegerField
      FieldName = 'ECF_PGTO_TOUCH_COLUNA'
      Origin = 'ECF_PGTO_TOUCH_COLUNA'
    end
  end
  object fdqryLISTA_ECF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEcf
    SQL.Strings = (
      'select '
      '    tb_ecf.ecf_empresa,'
      '    tb_ecf.ecf_id,'
      '    tb_ecf.ecf_descricao,'
      '    tb_ecf.ecf_status,'
      '    tb_ecf.ecf_data_cadastro,'
      '    tb_ecf.ecf_modelo_impressao,'
      '    tb_ecf.ecf_orcamento_modelo, '
      '    tb_ecf.ecf_orcamento_imp_bobina, '
      '    tb_ecf.ecf_orcamento_porta, '
      '    tb_ecf.ecf_orcamento_baud, '
      '    tb_ecf.ecf_orcamento_porta_rede, '
      '    tb_ecf.ecf_orcamento_imp_rede,'
      '    tb_ecf.ecf_orcamento_mostrar_preview,'
      '    tb_ecf.ecf_solicita_tipo_movimento,'
      '    tb_ecf.ecf_nfce_serie'
      'from tb_ecf'
      'where '
      '   ('
      '      (tb_ecf.ecf_empresa = :ecf_empresa)'
      '    and'
      '      (coalesce(tb_ecf.ecf_nfce, '#39'N'#39') = '#39'S'#39')'
      '    and'
      '      (coalesce(tb_ecf.ecf_status, '#39'A'#39') <> '#39'I'#39')'
      '   )'
      'order by tb_ecf.ecf_descricao')
    Left = 180
    Top = 57
    ParamData = <
      item
        Name = 'ECF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_ECFECF_EMPRESA: TIntegerField
      FieldName = 'ECF_EMPRESA'
      Origin = 'ECF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ECFECF_ID: TIntegerField
      FieldName = 'ECF_ID'
      Origin = 'ECF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ECFECF_DESCRICAO: TStringField
      FieldName = 'ECF_DESCRICAO'
      Origin = 'ECF_DESCRICAO'
      Size = 50
    end
    object fdqryLISTA_ECFECF_STATUS: TStringField
      FieldName = 'ECF_STATUS'
      Origin = 'ECF_STATUS'
      Size = 1
    end
    object fdqryLISTA_ECFECF_DATA_CADASTRO: TDateField
      FieldName = 'ECF_DATA_CADASTRO'
      Origin = 'ECF_DATA_CADASTRO'
    end
    object fdqryLISTA_ECFECF_MODELO_IMPRESSAO: TStringField
      FieldName = 'ECF_MODELO_IMPRESSAO'
      Origin = 'ECF_MODELO_IMPRESSAO'
      Size = 1
    end
    object fdqryLISTA_ECFECF_ORCAMENTO_MODELO: TStringField
      FieldName = 'ECF_ORCAMENTO_MODELO'
      Origin = 'ECF_ORCAMENTO_MODELO'
    end
    object fdqryLISTA_ECFECF_ORCAMENTO_IMP_BOBINA: TStringField
      FieldName = 'ECF_ORCAMENTO_IMP_BOBINA'
      Origin = 'ECF_ORCAMENTO_IMP_BOBINA'
      Size = 1
    end
    object fdqryLISTA_ECFECF_ORCAMENTO_PORTA: TStringField
      FieldName = 'ECF_ORCAMENTO_PORTA'
      Origin = 'ECF_ORCAMENTO_PORTA'
    end
    object fdqryLISTA_ECFECF_ORCAMENTO_BAUD: TStringField
      FieldName = 'ECF_ORCAMENTO_BAUD'
      Origin = 'ECF_ORCAMENTO_BAUD'
    end
    object fdqryLISTA_ECFECF_ORCAMENTO_PORTA_REDE: TStringField
      FieldName = 'ECF_ORCAMENTO_PORTA_REDE'
      Origin = 'ECF_ORCAMENTO_PORTA_REDE'
      Size = 50
    end
    object fdqryLISTA_ECFECF_ORCAMENTO_IMP_REDE: TStringField
      FieldName = 'ECF_ORCAMENTO_IMP_REDE'
      Origin = 'ECF_ORCAMENTO_IMP_REDE'
      Size = 1
    end
    object fdqryLISTA_ECFECF_ORCAMENTO_MOSTRAR_PREVIEW: TStringField
      FieldName = 'ECF_ORCAMENTO_MOSTRAR_PREVIEW'
      Origin = 'ECF_ORCAMENTO_MOSTRAR_PREVIEW'
      Size = 1
    end
    object fdqryLISTA_ECFECF_SOLICITA_TIPO_MOVIMENTO: TStringField
      FieldName = 'ECF_SOLICITA_TIPO_MOVIMENTO'
      Origin = 'ECF_SOLICITA_TIPO_MOVIMENTO'
      Size = 1
    end
    object fdqryLISTA_ECFECF_NFCE_SERIE: TIntegerField
      FieldName = 'ECF_NFCE_SERIE'
      Origin = 'ECF_NFCE_SERIE'
    end
  end
  object dsLISTA_ECF: TDataSource
    DataSet = fdqryLISTA_ECF
    Left = 180
    Top = 114
  end
  object dsTB_ECF: TDataSource
    DataSet = fdqryTB_ECF
    Left = 180
    Top = 224
  end
  object ECFImpressora: TACBrECF
    QuebraLinhaRodape = False
    Porta = 'COM1'
    MsgAguarde = 'Aguardando a resposta da Impressora: %d segundos'
    MsgTrabalhando = 'Impressora est'#225' trabalhando'
    ExibeMensagem = False
    MsgRelatorio = 'Imprimindo %s  %d'#170' Via '
    MsgPausaRelatorio = 'Destaque a %d'#170' via, <ENTER> proxima, %d seg.'
    PaginaDeCodigo = 0
    MemoParams.Strings = (
      '[Cabecalho]'
      'LIN000=<center><b>Nome da Empresa</b></center>'
      'LIN001=<center>Nome da Rua , 1234  -  Bairro</center>'
      'LIN002=<center>Cidade  -  UF  -  99999-999</center>'
      
        'LIN003=<center>CNPJ: 01.234.567/0001-22    IE: 012.345.678.90</c' +
        'enter>'
      
        'LIN004=<table width=100%><tr><td align=left><code>Data</code> <c' +
        'ode>Hora</code></td><td align=right>COO: <b><code>NumCupom</code' +
        '></b></td></tr></table>'
      'LIN005=<hr>'
      ' '
      '[Cabecalho_Item]'
      'LIN000=ITEM   CODIGO      DESCRICAO'
      'LIN001=QTD         x UNITARIO       Aliq     VALOR (R$)'
      'LIN002=<hr>'
      
        'MascaraItem=III CCCCCCCCCCCCCC DDDDDDDDDDDDDDDDDDDDDDDDDDDDDQQQQ' +
        'QQQQ UU x VVVVVVVVVVVVV AAAAAA TTTTTTTTTTTTT'
      ' '
      '[Rodape]'
      'LIN000=<hr>'
      
        'LIN001=<table width=100%><tr><td align=left><code>Data</code> <c' +
        'ode>Hora</code></td><td align=right>Projeto ACBr: <b><code>ACBR<' +
        '/code></b></td></tr></table>'
      'LIN002=<center>Obrigado Volte Sempre</center>'
      'LIN003=<hr>'
      ' '
      '[Formato]'
      'Colunas=48'
      'HTML=1'
      'HTML_Title_Size=2'
      'HTML_Font=<font size="2" face="Lucida Console">')
    RFD = ECFRFD
    AAC = ECFAAC
    EAD = ECFEAD
    ConfigBarras.MostrarCodigo = True
    ConfigBarras.LarguraLinha = 0
    ConfigBarras.Altura = 0
    ConfigBarras.Margem = 0
    InfoRodapeCupom.Imposto.ModoCompacto = False
    Left = 80
    Top = 114
  end
  object ECFAAC: TACBrAAC
    IdentPAF.Paf.TipoFuncionamento = tpfStandAlone
    IdentPAF.Paf.TipoDesenvolvimento = tpdComercializavel
    IdentPAF.Paf.IntegracaoPAFECF = tpiRetaguarda
    IdentPAF.Paf.RealizaPreVenda = False
    IdentPAF.Paf.RealizaDAVECF = False
    IdentPAF.Paf.RealizaDAVNaoFiscal = False
    IdentPAF.Paf.RealizaDAVOS = False
    IdentPAF.Paf.DAVConfAnexoII = False
    IdentPAF.Paf.RealizaLancamentoMesa = False
    IdentPAF.Paf.IndiceTecnicoProd = False
    IdentPAF.Paf.BarSimilarECFRestaurante = False
    IdentPAF.Paf.BarSimilarECFComum = False
    IdentPAF.Paf.BarSimilarBalanca = False
    IdentPAF.Paf.UsaImpressoraNaoFiscal = False
    IdentPAF.Paf.DAVDiscrFormula = False
    IdentPAF.Paf.ImpedeVendaVlrZero = False
    IdentPAF.Paf.AcumulaVolumeDiario = False
    IdentPAF.Paf.ArmazenaEncerranteIniFinal = False
    IdentPAF.Paf.EmiteContrEncerrAposREDZLEIX = False
    IdentPAF.Paf.IntegradoComBombas = False
    IdentPAF.Paf.CriaAbastDivergEncerrante = False
    IdentPAF.Paf.CadastroPlacaBomba = False
    IdentPAF.Paf.TransportePassageiro = False
    IdentPAF.Paf.TotalizaValoresLista = False
    IdentPAF.Paf.TransfPreVenda = False
    IdentPAF.Paf.TransfDAV = False
    IdentPAF.Paf.RecompoeGT = False
    IdentPAF.Paf.RecompoeNumSerie = False
    IdentPAF.Paf.EmitePED = False
    IdentPAF.Paf.CupomMania = False
    IdentPAF.Paf.MinasLegal = False
    IdentPAF.Paf.NotaLegalDF = False
    IdentPAF.Paf.ParaibaLegal = False
    IdentPAF.Paf.TrocoEmCartao = False
    OnGetChave = ECFAACGetChave
    Left = 80
    Top = 169
  end
  object ECFEAD: TACBrEAD
    OnGetChavePrivada = ECFEADGetChavePrivada
    OnGetChavePublica = ECFEADGetChavePublica
    Left = 80
    Top = 224
  end
  object ECFRFD: TACBrRFD
    ECF = ECFImpressora
    Left = 80
    Top = 281
  end
  object ECFPAF: TACBrPAF
    LinesBuffer = 1000
    Path = 'C:\Program Files (x86)\Embarcadero\RAD Studio\12.0\bin\'
    EAD = ECFEAD
    AAC = ECFAAC
    OnPAFGetKeyRSA = ECFPAFPAFGetKeyRSA
    Left = 80
    Top = 337
  end
  object ECFBalanca: TACBrBAL
    Porta = 'COM1'
    Left = 80
    Top = 400
  end
  object fdqryLISTA_UN_FRACIONADA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEcf
    SQL.Strings = (
      'select '
      '    tb_ecf_un_fracionado.unf_empresa,'
      '    tb_ecf_un_fracionado.unf_ecf,'
      '    tb_ecf_un_fracionado.unf_unidade'
      'from tb_ecf_un_fracionado'
      'where '
      '   ('
      '      (tb_ecf_un_fracionado.unf_empresa = :unf_empresa)'
      '   and '
      '      (tb_ecf_un_fracionado.unf_ecf = :unf_ecf)'
      '   )')
    Left = 649
    Top = 169
    ParamData = <
      item
        Name = 'UNF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'UNF_ECF'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_UN_FRACIONADAUNF_EMPRESA: TIntegerField
      FieldName = 'UNF_EMPRESA'
      Origin = 'UNF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_UN_FRACIONADAUNF_ECF: TIntegerField
      FieldName = 'UNF_ECF'
      Origin = 'UNF_ECF'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_UN_FRACIONADAUNF_UNIDADE: TStringField
      FieldName = 'UNF_UNIDADE'
      Origin = 'UNF_UNIDADE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 3
    end
  end
  object dsLISTA_UN_FRACIONADA: TDataSource
    DataSet = fdqryLISTA_UN_FRACIONADA
    Left = 649
    Top = 224
  end
  object fdqryPESQUISA_UNIDADE_MEDIDA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEcf
    SQL.Strings = (
      'select '
      '    tb_unidade_medida.un_sigla,'
      '    tb_unidade_medida.un_descricao'
      'from tb_unidade_medida'
      'order by tb_unidade_medida.un_sigla desc')
    Left = 649
    Top = 57
    object fdqryPESQUISA_UNIDADE_MEDIDAUN_SIGLA: TStringField
      DisplayLabel = 'Sigla'
      FieldName = 'UN_SIGLA'
      Origin = 'UN_SIGLA'
      Size = 3
    end
    object fdqryPESQUISA_UNIDADE_MEDIDAUN_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'UN_DESCRICAO'
      Origin = 'UN_DESCRICAO'
      Size = 80
    end
  end
  object dsPESQUISA_UNIDADE_MEDIDA: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_UNIDADE_MEDIDA
    Left = 649
    Top = 114
  end
  object fdqryLISTA_ECF_FORMA_PGTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEcf
    SQL.Strings = (
      'select '
      '    tb_ecf_forma_pgto.ecff_empresa,'
      '    tb_ecf_forma_pgto.ecff_ecf,'
      '    tb_ecf_forma_pgto.ecff_id,'
      '    tb_ecf_forma_pgto.ecff_indice,'
      '    tb_ecf_forma_pgto.ecff_descricao,'
      '    tb_ecf_forma_pgto.ecff_tef,'
      '    tb_ecf_forma_pgto.ecff_status,'
      '    tb_ecf_forma_pgto.ecff_padrao,'
      '    tb_ecf_forma_pgto.ecff_parcelar,'
      '    tb_ecf_forma_pgto.ecff_vinculado'
      'from tb_ecf_forma_pgto'
      'where '
      '   ('
      '      (tb_ecf_forma_pgto.ecff_empresa = :ecff_empresa)'
      '   and'
      '      (tb_ecf_forma_pgto.ecff_ecf = :ecff_ecf)'
      '   )'
      'order by tb_ecf_forma_pgto.ecff_indice')
    Left = 315
    Top = 57
    ParamData = <
      item
        Name = 'ECFF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ECFF_ECF'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_ECF_FORMA_PGTOECFF_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'ECFF_EMPRESA'
      Origin = 'ECFF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ECF_FORMA_PGTOECFF_ECF: TIntegerField
      DisplayLabel = 'C'#243'd. ECF'
      FieldName = 'ECFF_ECF'
      Origin = 'ECFF_ECF'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ECF_FORMA_PGTOECFF_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'ECFF_ID'
      Origin = 'ECFF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ECF_FORMA_PGTOECFF_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'ECFF_DESCRICAO'
      Origin = 'ECFF_DESCRICAO'
      Size = 50
    end
    object fdqryLISTA_ECF_FORMA_PGTOECFF_TEF: TStringField
      DisplayLabel = 'TEF'
      FieldName = 'ECFF_TEF'
      Origin = 'ECFF_TEF'
      Size = 1
    end
    object fdqryLISTA_ECF_FORMA_PGTOECFF_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'ECFF_STATUS'
      Origin = 'ECFF_STATUS'
      Size = 1
    end
    object fdqryLISTA_ECF_FORMA_PGTOECFF_PADRAO: TStringField
      DisplayLabel = 'Padr'#227'o'
      FieldName = 'ECFF_PADRAO'
      Origin = 'ECFF_PADRAO'
      Size = 1
    end
    object fdqryLISTA_ECF_FORMA_PGTOECFF_VINCULADO: TStringField
      DisplayLabel = 'Vinculado'
      FieldName = 'ECFF_VINCULADO'
      Origin = 'ECFF_VINCULADO'
      Size = 1
    end
    object fdqryLISTA_ECF_FORMA_PGTOECFF_PARCELAR: TStringField
      DisplayLabel = 'Parcelar'
      FieldName = 'ECFF_PARCELAR'
      Origin = 'ECFF_PARCELAR'
      Size = 1
    end
    object fdqryLISTA_ECF_FORMA_PGTOECFF_INDICE: TStringField
      Alignment = taCenter
      DisplayLabel = #205'ndice'
      FieldName = 'ECFF_INDICE'
      Origin = 'ECFF_INDICE'
      Required = True
      Size = 2
    end
  end
  object dsLISTA_ECF_FORMA_PGTO: TDataSource
    DataSet = fdqryLISTA_ECF_FORMA_PGTO
    Left = 315
    Top = 114
  end
  object fdqryTB_ECF_FORMA_PGTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEcf
    SQL.Strings = (
      'select '
      '    tb_ecf_forma_pgto.ecff_empresa,'
      '    tb_ecf_forma_pgto.ecff_ecf,'
      '    tb_ecf_forma_pgto.ecff_id,'
      '    tb_ecf_forma_pgto.ecff_indice,'
      '    tb_ecf_forma_pgto.ecff_descricao,'
      '    tb_ecf_forma_pgto.ecff_tef,'
      '    tb_ecf_forma_pgto.ecff_status,'
      '    tb_ecf_forma_pgto.ecff_padrao,'
      '    tb_ecf_forma_pgto.ecff_vinculado,'
      '    tb_ecf_forma_pgto.ecff_especie_moeda,'
      '    tb_ecf_forma_pgto.ecff_parcelar,'
      '    tb_ecf_forma_pgto.ecff_max_parcelar'
      'from tb_ecf_forma_pgto'
      'where '
      '   ('
      '      (tb_ecf_forma_pgto.ecff_empresa = :ecff_empresa)'
      '   and'
      '      (tb_ecf_forma_pgto.ecff_ecf = :ecff_ecf)'
      '   and'
      '      (tb_ecf_forma_pgto.ecff_id = :ecff_id)'
      '   )')
    Left = 315
    Top = 169
    ParamData = <
      item
        Name = 'ECFF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ECFF_ECF'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'ECFF_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_ECF_FORMA_PGTOECFF_EMPRESA: TIntegerField
      FieldName = 'ECFF_EMPRESA'
      Origin = 'ECFF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ECF_FORMA_PGTOECFF_ECF: TIntegerField
      FieldName = 'ECFF_ECF'
      Origin = 'ECFF_ECF'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ECF_FORMA_PGTOECFF_ID: TIntegerField
      FieldName = 'ECFF_ID'
      Origin = 'ECFF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ECF_FORMA_PGTOECFF_DESCRICAO: TStringField
      FieldName = 'ECFF_DESCRICAO'
      Origin = 'ECFF_DESCRICAO'
      Size = 50
    end
    object fdqryTB_ECF_FORMA_PGTOECFF_TEF: TStringField
      FieldName = 'ECFF_TEF'
      Origin = 'ECFF_TEF'
      Size = 1
    end
    object fdqryTB_ECF_FORMA_PGTOECFF_STATUS: TStringField
      FieldName = 'ECFF_STATUS'
      Origin = 'ECFF_STATUS'
      Size = 1
    end
    object fdqryTB_ECF_FORMA_PGTOECFF_PADRAO: TStringField
      FieldName = 'ECFF_PADRAO'
      Origin = 'ECFF_PADRAO'
      Size = 1
    end
    object fdqryTB_ECF_FORMA_PGTOECFF_VINCULADO: TStringField
      FieldName = 'ECFF_VINCULADO'
      Origin = 'ECFF_VINCULADO'
      Size = 1
    end
    object fdqryTB_ECF_FORMA_PGTOECFF_ESPECIE_MOEDA: TStringField
      FieldName = 'ECFF_ESPECIE_MOEDA'
      Origin = 'ECFF_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryTB_ECF_FORMA_PGTOECFF_PARCELAR: TStringField
      FieldName = 'ECFF_PARCELAR'
      Origin = 'ECFF_PARCELAR'
      Size = 1
    end
    object fdqryTB_ECF_FORMA_PGTOECFF_MAX_PARCELAR: TIntegerField
      FieldName = 'ECFF_MAX_PARCELAR'
      Origin = 'ECFF_MAX_PARCELAR'
    end
    object fdqryTB_ECF_FORMA_PGTOECFF_INDICE: TStringField
      FieldName = 'ECFF_INDICE'
      Origin = 'ECFF_INDICE'
      Required = True
      Size = 2
    end
  end
  object dsTB_ECF_FORMA_PGTO: TDataSource
    DataSet = fdqryTB_ECF_FORMA_PGTO
    Left = 315
    Top = 224
  end
  object fdqryTB_ECF_TEF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEcf
    SQL.Strings = (
      'select '
      '    tb_ecf_tef.tef_empresa,'
      '    tb_ecf_tef.tef_codigo_loja,'
      '    tb_ecf_tef.tef_endereco_ip,'
      '    tb_ecf_tef.tef_numero_terminal,'
      '    tb_ecf_tef.tef_maximo_cartoes,'
      '    tb_ecf_tef.tef_pin_pad_porta,'
      '    tb_ecf_tef.tef_pin_visor_lin1,'
      '    tb_ecf_tef.tef_pin_visor_lin2'
      'from tb_ecf_tef'
      'where '
      '   ('
      '      (tb_ecf_tef.tef_empresa = :tef_empresa)'
      '   )')
    Left = 315
    Top = 281
    ParamData = <
      item
        Name = 'TEF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_ECF_TEFTEF_EMPRESA: TIntegerField
      FieldName = 'TEF_EMPRESA'
      Origin = 'TEF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ECF_TEFTEF_CODIGO_LOJA: TStringField
      FieldName = 'TEF_CODIGO_LOJA'
      Origin = 'TEF_CODIGO_LOJA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Size = 8
    end
    object fdqryTB_ECF_TEFTEF_ENDERECO_IP: TStringField
      FieldName = 'TEF_ENDERECO_IP'
      Origin = 'TEF_ENDERECO_IP'
      Size = 15
    end
    object fdqryTB_ECF_TEFTEF_NUMERO_TERMINAL: TStringField
      FieldName = 'TEF_NUMERO_TERMINAL'
      Origin = 'TEF_NUMERO_TERMINAL'
    end
    object fdqryTB_ECF_TEFTEF_MAXIMO_CARTOES: TIntegerField
      FieldName = 'TEF_MAXIMO_CARTOES'
      Origin = 'TEF_MAXIMO_CARTOES'
    end
    object fdqryTB_ECF_TEFTEF_PIN_PAD_PORTA: TIntegerField
      FieldName = 'TEF_PIN_PAD_PORTA'
      Origin = 'TEF_PIN_PAD_PORTA'
    end
    object fdqryTB_ECF_TEFTEF_PIN_VISOR_LIN1: TStringField
      FieldName = 'TEF_PIN_VISOR_LIN1'
      Origin = 'TEF_PIN_VISOR_LIN1'
      Size = 16
    end
    object fdqryTB_ECF_TEFTEF_PIN_VISOR_LIN2: TStringField
      FieldName = 'TEF_PIN_VISOR_LIN2'
      Origin = 'TEF_PIN_VISOR_LIN2'
      Size = 16
    end
  end
  object dsTB_ECF_TEF: TDataSource
    DataSet = fdqryTB_ECF_TEF
    Left = 315
    Top = 337
  end
  object fdqryLISTA_ECF_REL_GERENCIAL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEcf
    SQL.Strings = (
      'select '
      '    tb_ecf_rel_gerencial.ecfr_empresa,'
      '    tb_ecf_rel_gerencial.ecfr_ecf,'
      '    tb_ecf_rel_gerencial.ecfr_indice,'
      '    tb_ecf_rel_gerencial.ecfr_descricao'
      'from tb_ecf_rel_gerencial'
      'where '
      '   ('
      '      (tb_ecf_rel_gerencial.ecfr_empresa = :ecfr_empresa)'
      '   and'
      '      (tb_ecf_rel_gerencial.ecfr_ecf = :ecfr_ecf)'
      '   )'
      'order by tb_ecf_rel_gerencial.ecfr_indice')
    Left = 475
    Top = 57
    ParamData = <
      item
        Name = 'ECFR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'ECFR_ECF'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_ECF_REL_GERENCIALECFR_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'ECFR_EMPRESA'
      Origin = 'ECFR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ECF_REL_GERENCIALECFR_ECF: TIntegerField
      DisplayLabel = 'C'#243'd. ECF'
      FieldName = 'ECFR_ECF'
      Origin = 'ECFR_ECF'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ECF_REL_GERENCIALECFR_INDICE: TStringField
      Alignment = taCenter
      DisplayLabel = #205'ndice'
      FieldName = 'ECFR_INDICE'
      Origin = 'ECFR_INDICE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 2
    end
    object fdqryLISTA_ECF_REL_GERENCIALECFR_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'ECFR_DESCRICAO'
      Origin = 'ECFR_DESCRICAO'
      Size = 30
    end
  end
  object dsLISTA_ECF_REL_GERENCIAL: TDataSource
    DataSet = fdqryLISTA_ECF_REL_GERENCIAL
    Left = 475
    Top = 114
  end
  object fdqryTB_ECF_REL_GERENCIAL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEcf
    SQL.Strings = (
      'select '
      '    tb_ecf_rel_gerencial.ecfr_empresa,'
      '    tb_ecf_rel_gerencial.ecfr_ecf,'
      '    tb_ecf_rel_gerencial.ecfr_indice,'
      '    tb_ecf_rel_gerencial.ecfr_descricao'
      'from tb_ecf_rel_gerencial'
      'where '
      '   ('
      '      (tb_ecf_rel_gerencial.ecfr_empresa = :ecfr_empresa)'
      '   and'
      '      (tb_ecf_rel_gerencial.ecfr_ecf = :ecfr_ecf)'
      '   and'
      '      (tb_ecf_rel_gerencial.ecfr_indice = :ecfr_indice)'
      '   )')
    Left = 475
    Top = 169
    ParamData = <
      item
        Name = 'ECFR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'ECFR_ECF'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'ECFR_INDICE'
        DataType = ftString
        ParamType = ptInput
        Size = 2
      end>
    object fdqryTB_ECF_REL_GERENCIALECFR_EMPRESA: TIntegerField
      FieldName = 'ECFR_EMPRESA'
      Origin = 'ECFR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ECF_REL_GERENCIALECFR_ECF: TIntegerField
      FieldName = 'ECFR_ECF'
      Origin = 'ECFR_ECF'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ECF_REL_GERENCIALECFR_INDICE: TStringField
      FieldName = 'ECFR_INDICE'
      Origin = 'ECFR_INDICE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 2
    end
    object fdqryTB_ECF_REL_GERENCIALECFR_DESCRICAO: TStringField
      FieldName = 'ECFR_DESCRICAO'
      Origin = 'ECFR_DESCRICAO'
      Size = 30
    end
  end
  object dsTB_ECF_REL_GERENCIAL: TDataSource
    DataSet = fdqryTB_ECF_REL_GERENCIAL
    Left = 475
    Top = 224
  end
  object fdqryPESQUISA_ECF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEcf
    SQL.Strings = (
      'select '
      '    tb_ecf.ecf_id,'
      '    tb_ecf.ecf_descricao,'
      '    tb_ecf.ecf_numero_cx,'
      '    case tb_ecf.ecf_modelo when '#39'0'#39' then '#39'Nenhum'#39
      '                           when '#39'1'#39' then '#39'NaoFiscal'#39
      '                           when '#39'2'#39' then '#39'Bematech'#39
      '                           when '#39'3'#39' then '#39'Sweda'#39
      '                           when '#39'4'#39' then '#39'Daruma'#39
      '                           when '#39'5'#39' then '#39'Schalter'#39
      '                           when '#39'6'#39' then '#39'Mecaf'#39
      '                           when '#39'7'#39' then '#39'Yanco'#39
      '                           when '#39'8'#39' then '#39'DataRegis'#39
      '                           when '#39'9'#39' then '#39'Urano'#39
      '                           when '#39'10'#39' then '#39'Cash'#39
      '                           when '#39'11'#39' then '#39'Quattro'#39
      '                           when '#39'12'#39' then '#39'FiscNET'#39
      '                           when '#39'13'#39' then '#39'Epson'#39
      '                           when '#39'14'#39' then '#39'NCR'#39
      '                           when '#39'15'#39' then '#39'SwedaSTX'#39
      '    end as ecf_modelo,'
      '    tb_ecf.ecf_numero_serie   '
      'from tb_ecf'
      'where '
      '   ('
      '      (tb_ecf.ecf_empresa = :ecf_empresa)'
      '   )')
    Left = 475
    Top = 281
    ParamData = <
      item
        Name = 'ECF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
    object fdqryPESQUISA_ECFECF_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'ECF_ID'
      Origin = 'ECF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_ECFECF_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'ECF_DESCRICAO'
      Origin = 'ECF_DESCRICAO'
      Size = 50
    end
    object fdqryPESQUISA_ECFECF_NUMERO_CX: TStringField
      DisplayLabel = 'N'#176' Caixa'
      DisplayWidth = 10
      FieldName = 'ECF_NUMERO_CX'
      Origin = 'ECF_NUMERO_CX'
      Size = 3
    end
    object fdqryPESQUISA_ECFECF_MODELO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Modelo'
      DisplayWidth = 20
      FieldName = 'ECF_MODELO'
      Origin = 'ECF_MODELO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 9
    end
    object fdqryPESQUISA_ECFECF_NUMERO_SERIE: TStringField
      DisplayLabel = 'N'#250'mero de S'#233'rie'
      FieldName = 'ECF_NUMERO_SERIE'
      Origin = 'ECF_NUMERO_SERIE'
      Size = 30
    end
  end
end
