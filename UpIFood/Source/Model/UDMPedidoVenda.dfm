object DMPedidoVenda: TDMPedidoVenda
  OldCreateOrder = False
  Height = 609
  Width = 1072
  object fdqryTB_PEDIDO_VENDA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select * from TB_PEDIDO_VENDA'
      'where '
      'tb_pedido_venda.pev_empresa = :empresa'
      'and'
      'tb_pedido_venda.pev_id = :id')
    Left = 332
    Top = 184
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ID'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryTB_PEDIDO_VENDAPEV_EMPRESA: TIntegerField
      FieldName = 'PEV_EMPRESA'
      Origin = 'PEV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PEDIDO_VENDAPEV_ID: TIntegerField
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_EMISSAO: TDateField
      FieldName = 'PEV_DT_EMISSAO'
      Origin = 'PEV_DT_EMISSAO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_CLIENTE: TIntegerField
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
    end
    object fdqryTB_PEDIDO_VENDAPEV_VENDEDOR: TIntegerField
      FieldName = 'PEV_VENDEDOR'
      Origin = 'PEV_VENDEDOR'
    end
    object fdqryTB_PEDIDO_VENDAPEV_OBSERVACAO: TStringField
      FieldName = 'PEV_OBSERVACAO'
      Origin = 'PEV_OBSERVACAO'
      Size = 2000
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'PEV_DT_LANCAMENTO'
      Origin = 'PEV_DT_LANCAMENTO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_USUARIO: TIntegerField
      FieldName = 'PEV_USUARIO'
      Origin = 'PEV_USUARIO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_SUB_TOTAL: TBCDField
      FieldName = 'PEV_SUB_TOTAL'
      Origin = 'PEV_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL: TBCDField
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_DESCONTO: TBCDField
      FieldName = 'PEV_VALOR_DESCONTO'
      Origin = 'PEV_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_ACRESCIMO: TBCDField
      FieldName = 'PEV_VALOR_ACRESCIMO'
      Origin = 'PEV_VALOR_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_STATUS: TStringField
      FieldName = 'PEV_STATUS'
      Origin = 'PEV_STATUS'
      Required = True
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO: TIntegerField
      FieldName = 'PEV_FORMA_PAGAMENTO'
      Origin = 'PEV_FORMA_PAGAMENTO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_QTDE_ITENS: TIntegerField
      FieldName = 'PEV_QTDE_ITENS'
      Origin = 'PEV_QTDE_ITENS'
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_COMISSAO: TBCDField
      FieldName = 'PEV_VALOR_COMISSAO'
      Origin = 'PEV_VALOR_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_COD_PED_CLIENTE: TStringField
      FieldName = 'PEV_COD_PED_CLIENTE'
      Origin = 'PEV_COD_PED_CLIENTE'
    end
    object fdqryTB_PEDIDO_VENDAPEV_COD_PED_VENDEDOR: TStringField
      FieldName = 'PEV_COD_PED_VENDEDOR'
      Origin = 'PEV_COD_PED_VENDEDOR'
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_FATURAMENTO: TDateField
      FieldName = 'PEV_DT_FATURAMENTO'
      Origin = 'PEV_DT_FATURAMENTO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_ENTREGA: TDateField
      FieldName = 'PEV_DT_ENTREGA'
      Origin = 'PEV_DT_ENTREGA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_AJUSTE: TBCDField
      FieldName = 'PEV_AJUSTE'
      Origin = 'PEV_AJUSTE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_COMISSAO: TBCDField
      FieldName = 'PEV_COMISSAO'
      Origin = 'PEV_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_TIPO_FRETE: TIntegerField
      FieldName = 'PEV_TIPO_FRETE'
      Origin = 'PEV_TIPO_FRETE'
    end
    object fdqryTB_PEDIDO_VENDAPEV_TRANSPORTADOR: TIntegerField
      FieldName = 'PEV_TRANSPORTADOR'
      Origin = 'PEV_TRANSPORTADOR'
    end
    object fdqryTB_PEDIDO_VENDAPEV_VEICULO: TIntegerField
      FieldName = 'PEV_VEICULO'
      Origin = 'PEV_VEICULO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_MENSAGEM_ALERTA: TBlobField
      FieldName = 'PEV_MENSAGEM_ALERTA'
      Origin = 'PEV_MENSAGEM_ALERTA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_LIMITE_CREDITO: TBCDField
      FieldName = 'PEV_LIMITE_CREDITO'
      Origin = 'PEV_LIMITE_CREDITO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_LIMITE_DISPONIVEL: TBCDField
      FieldName = 'PEV_LIMITE_DISPONIVEL'
      Origin = 'PEV_LIMITE_DISPONIVEL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_LIMITE_UTILIZADO: TBCDField
      FieldName = 'PEV_LIMITE_UTILIZADO'
      Origin = 'PEV_LIMITE_UTILIZADO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_SAIDA: TDateField
      FieldName = 'PEV_DT_SAIDA'
      Origin = 'PEV_DT_SAIDA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_VOLUME: TIntegerField
      FieldName = 'PEV_VOLUME'
      Origin = 'PEV_VOLUME'
    end
    object fdqryTB_PEDIDO_VENDAPEV_TOTAL_NOTA: TBCDField
      FieldName = 'PEV_TOTAL_NOTA'
      Origin = 'PEV_TOTAL_NOTA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL: TIntegerField
      FieldName = 'PEV_NOTA_FISCAL'
      Origin = 'PEV_NOTA_FISCAL'
    end
    object fdqryTB_PEDIDO_VENDAPEV_RECEPCAO_PEDIDO: TIntegerField
      FieldName = 'PEV_RECEPCAO_PEDIDO'
      Origin = 'PEV_RECEPCAO_PEDIDO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBER_AVISTA: TBCDField
      FieldName = 'PEV_VALOR_RECEBER_AVISTA'
      Origin = 'PEV_VALOR_RECEBER_AVISTA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBER_APRAZO: TBCDField
      FieldName = 'PEV_VALOR_RECEBER_APRAZO'
      Origin = 'PEV_VALOR_RECEBER_APRAZO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CHEQUE: TBCDField
      FieldName = 'PEV_VALOR_RECEBIDO_CHEQUE'
      Origin = 'PEV_VALOR_RECEBIDO_CHEQUE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBIDO: TBCDField
      FieldName = 'PEV_VALOR_TOTAL_RECEBIDO'
      Origin = 'PEV_VALOR_TOTAL_RECEBIDO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO: TIntegerField
      FieldName = 'PEV_NATUREZA_OPERACAO'
      Origin = 'PEV_NATUREZA_OPERACAO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_IMPOSTO: TBCDField
      FieldName = 'PEV_VALOR_IMPOSTO'
      Origin = 'PEV_VALOR_IMPOSTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO: TIntegerField
      FieldName = 'PEV_TABELA_PRECO'
      Origin = 'PEV_TABELA_PRECO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_PESO_LIQUIDO: TBCDField
      FieldName = 'PEV_PESO_LIQUIDO'
      Origin = 'PEV_PESO_LIQUIDO'
      Precision = 18
      Size = 3
    end
    object fdqryTB_PEDIDO_VENDAPEV_PESO_BRUTO: TBCDField
      FieldName = 'PEV_PESO_BRUTO'
      Origin = 'PEV_PESO_BRUTO'
      Precision = 18
      Size = 3
    end
    object fdqryTB_PEDIDO_VENDAPEV_METRAGEM_CUBICA: TBCDField
      FieldName = 'PEV_METRAGEM_CUBICA'
      Origin = 'PEV_METRAGEM_CUBICA'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDAPEV_ACRESC_DESC_NF: TStringField
      FieldName = 'PEV_ACRESC_DESC_NF'
      Origin = 'PEV_ACRESC_DESC_NF'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_TIPO_DESCONTO: TStringField
      FieldName = 'PEV_TIPO_DESCONTO'
      Origin = 'PEV_TIPO_DESCONTO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_DESCONTO: TBCDField
      FieldName = 'PEV_DESCONTO'
      Origin = 'PEV_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_DESC_RAT: TBCDField
      FieldName = 'PEV_VALOR_DESC_RAT'
      Origin = 'PEV_VALOR_DESC_RAT'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_CONFERENTE: TIntegerField
      FieldName = 'PEV_CONFERENTE'
      Origin = 'PEV_CONFERENTE'
    end
    object fdqryTB_PEDIDO_VENDAPEV_EMBALADOR: TIntegerField
      FieldName = 'PEV_EMBALADOR'
      Origin = 'PEV_EMBALADOR'
    end
    object fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET: TIntegerField
      FieldName = 'PEV_PEDIDO_TABLET'
      Origin = 'PEV_PEDIDO_TABLET'
    end
    object fdqryTB_PEDIDO_VENDAPEV_CARGA: TIntegerField
      FieldName = 'PEV_CARGA'
      Origin = 'PEV_CARGA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_PLACA: TStringField
      FieldName = 'PEV_PLACA'
      Origin = 'PEV_PLACA'
      Size = 8
    end
    object fdqryTB_PEDIDO_VENDAPEV_PLACA_UF: TStringField
      FieldName = 'PEV_PLACA_UF'
      Origin = 'PEV_PLACA_UF'
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_DESTACAR_TRANSP: TStringField
      FieldName = 'PEV_DESTACAR_TRANSP'
      Origin = 'PEV_DESTACAR_TRANSP'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_CARGA_ORDEM: TIntegerField
      FieldName = 'PEV_CARGA_ORDEM'
      Origin = 'PEV_CARGA_ORDEM'
    end
    object fdqryTB_PEDIDO_VENDAPEV_SELECIONADO: TStringField
      FieldName = 'PEV_SELECIONADO'
      Origin = 'PEV_SELECIONADO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_SEL_IMPRESSAO: TStringField
      FieldName = 'PEV_SEL_IMPRESSAO'
      Origin = 'PEV_SEL_IMPRESSAO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_CAIXA: TIntegerField
      FieldName = 'PEV_CAIXA'
      Origin = 'PEV_CAIXA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_ORDEM_SERVICO: TIntegerField
      FieldName = 'PEV_ORDEM_SERVICO'
      Origin = 'PEV_ORDEM_SERVICO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_USUARIO_LIBERACAO: TIntegerField
      FieldName = 'PEV_USUARIO_LIBERACAO'
      Origin = 'PEV_USUARIO_LIBERACAO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_LIBERACAO: TSQLTimeStampField
      FieldName = 'PEV_DT_LIBERACAO'
      Origin = 'PEV_DT_LIBERACAO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_SENHA_LIBERACAO: TIntegerField
      FieldName = 'PEV_SENHA_LIBERACAO'
      Origin = 'PEV_SENHA_LIBERACAO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_CANCELAMENTO: TDateField
      FieldName = 'PEV_DT_CANCELAMENTO'
      Origin = 'PEV_DT_CANCELAMENTO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_DESP_ACESSORIA: TBCDField
      FieldName = 'PEV_DESP_ACESSORIA'
      Origin = 'PEV_DESP_ACESSORIA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_TIPO_ACRESCIMO: TStringField
      FieldName = 'PEV_TIPO_ACRESCIMO'
      Origin = 'PEV_TIPO_ACRESCIMO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_ACRESCIMO: TBCDField
      FieldName = 'PEV_ACRESCIMO'
      Origin = 'PEV_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_CUSTO_MEDIO: TBCDField
      FieldName = 'PEV_VALOR_CUSTO_MEDIO'
      Origin = 'PEV_VALOR_CUSTO_MEDIO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_SALDO_FLEX: TBCDField
      FieldName = 'PEV_SALDO_FLEX'
      Origin = 'PEV_SALDO_FLEX'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_RNTRC: TStringField
      FieldName = 'PEV_RNTRC'
      Origin = 'PEV_RNTRC'
    end
    object fdqryTB_PEDIDO_VENDAPEV_PRECO_VENDA_CUSTO: TStringField
      FieldName = 'PEV_PRECO_VENDA_CUSTO'
      Origin = 'PEV_PRECO_VENDA_CUSTO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_TIPO_FORMA_PAGTO: TStringField
      FieldName = 'PEV_TIPO_FORMA_PAGTO'
      Origin = 'PEV_TIPO_FORMA_PAGTO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGTO_DESC_ACRES: TBCDField
      FieldName = 'PEV_FORMA_PAGTO_DESC_ACRES'
      Origin = 'PEV_FORMA_PAGTO_DESC_ACRES'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBER: TBCDField
      FieldName = 'PEV_VALOR_TOTAL_RECEBER'
      Origin = 'PEV_VALOR_TOTAL_RECEBER'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL_PARCELADO: TBCDField
      FieldName = 'PEV_VALOR_TOTAL_PARCELADO'
      Origin = 'PEV_VALOR_TOTAL_PARCELADO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_DIFERENCA: TBCDField
      FieldName = 'PEV_VALOR_DIFERENCA'
      Origin = 'PEV_VALOR_DIFERENCA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_TIPO_TABELA_PRECO: TStringField
      FieldName = 'PEV_TIPO_TABELA_PRECO'
      Origin = 'PEV_TIPO_TABELA_PRECO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_TABELA_DESC_ACRES: TBCDField
      FieldName = 'PEV_TABELA_DESC_ACRES'
      Origin = 'PEV_TABELA_DESC_ACRES'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_GERA_FINANCEIRO: TStringField
      FieldName = 'PEV_GERA_FINANCEIRO'
      Origin = 'PEV_GERA_FINANCEIRO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_TIPO_TELA: TStringField
      FieldName = 'PEV_TIPO_TELA'
      Origin = 'PEV_TIPO_TELA'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_PLANO_CONTAS: TIntegerField
      FieldName = 'PEV_PLANO_CONTAS'
      Origin = 'PEV_PLANO_CONTAS'
    end
    object fdqryTB_PEDIDO_VENDAPEV_CLASSIFICACAO: TIntegerField
      FieldName = 'PEV_CLASSIFICACAO'
      Origin = 'PEV_CLASSIFICACAO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_ALTERAR_VOLUME: TStringField
      FieldName = 'PEV_ALTERAR_VOLUME'
      Origin = 'PEV_ALTERAR_VOLUME'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_TRIBUTA_IPI: TStringField
      FieldName = 'PEV_TRIBUTA_IPI'
      Origin = 'PEV_TRIBUTA_IPI'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_TRIBUTA_ICMS: TStringField
      FieldName = 'PEV_TRIBUTA_ICMS'
      Origin = 'PEV_TRIBUTA_ICMS'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_OBS_NOTA: TBlobField
      FieldName = 'PEV_OBS_NOTA'
      Origin = 'PEV_OBS_NOTA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_REDESPACHO: TIntegerField
      FieldName = 'PEV_REDESPACHO'
      Origin = 'PEV_REDESPACHO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_TIPO_FRETE_RED: TIntegerField
      FieldName = 'PEV_TIPO_FRETE_RED'
      Origin = 'PEV_TIPO_FRETE_RED'
    end
    object fdqryTB_PEDIDO_VENDAPEV_ENDERECO_ENTREGA: TIntegerField
      FieldName = 'PEV_ENDERECO_ENTREGA'
      Origin = 'PEV_ENDERECO_ENTREGA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_NR_PARCELAS: TIntegerField
      FieldName = 'PEV_NR_PARCELAS'
      Origin = 'PEV_NR_PARCELAS'
    end
    object fdqryTB_PEDIDO_VENDAPEV_IND_PRESENCA: TIntegerField
      FieldName = 'PEV_IND_PRESENCA'
      Origin = 'PEV_IND_PRESENCA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_EMAIL_NF: TStringField
      FieldName = 'PEV_EMAIL_NF'
      Origin = 'PEV_EMAIL_NF'
      Size = 1000
    end
    object fdqryTB_PEDIDO_VENDAPEV_MOV_ESTOQUE: TStringField
      FieldName = 'PEV_MOV_ESTOQUE'
      Origin = 'PEV_MOV_ESTOQUE'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_SUPERVISOR: TIntegerField
      FieldName = 'PEV_SUPERVISOR'
      Origin = 'PEV_SUPERVISOR'
    end
    object fdqryTB_PEDIDO_VENDAPEV_COMISSAO_SUPERVISOR: TBCDField
      FieldName = 'PEV_COMISSAO_SUPERVISOR'
      Origin = 'PEV_COMISSAO_SUPERVISOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_COMISSAO_SUPERVISOR: TBCDField
      FieldName = 'PEV_VALOR_COMISSAO_SUPERVISOR'
      Origin = 'PEV_VALOR_COMISSAO_SUPERVISOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_PEDIDOS_CLIENTE: TStringField
      FieldName = 'PEV_PEDIDOS_CLIENTE'
      Origin = 'PEV_PEDIDOS_CLIENTE'
      Size = 200
    end
    object fdqryTB_PEDIDO_VENDAPEV_PEDIDOS_VENDEDOR: TStringField
      FieldName = 'PEV_PEDIDOS_VENDEDOR'
      Origin = 'PEV_PEDIDOS_VENDEDOR'
      Size = 200
    end
    object fdqryTB_PEDIDO_VENDAPEV_PEDIDO_UNIFICADO: TIntegerField
      FieldName = 'PEV_PEDIDO_UNIFICADO'
      Origin = 'PEV_PEDIDO_UNIFICADO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_TIPO_TROCO: TStringField
      FieldName = 'PEV_TIPO_TROCO'
      Origin = 'PEV_TIPO_TROCO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_SUBST_NF: TStringField
      FieldName = 'PEV_SUBST_NF'
      Origin = 'PEV_SUBST_NF'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_FECHAMENTO: TIntegerField
      FieldName = 'PEV_FECHAMENTO'
      Origin = 'PEV_FECHAMENTO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_LOTE_PRODUCAO: TIntegerField
      FieldName = 'PEV_LOTE_PRODUCAO'
      Origin = 'PEV_LOTE_PRODUCAO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_GERAR_OP: TStringField
      FieldName = 'PEV_GERAR_OP'
      Origin = 'PEV_GERAR_OP'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_DESCARTE: TBCDField
      FieldName = 'PEV_VALOR_DESCARTE'
      Origin = 'PEV_VALOR_DESCARTE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_NOME: TStringField
      FieldName = 'PEV_NOME'
      Origin = 'PEV_NOME'
      Size = 100
    end
    object fdqryTB_PEDIDO_VENDAPEV_CPF_CNPJ: TStringField
      FieldName = 'PEV_CPF_CNPJ'
      Origin = 'PEV_CPF_CNPJ'
      Size = 14
    end
    object fdqryTB_PEDIDO_VENDAPEV_CLIENTE_NAO_REG: TStringField
      FieldName = 'PEV_CLIENTE_NAO_REG'
      Origin = 'PEV_CLIENTE_NAO_REG'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_MESA: TIntegerField
      FieldName = 'PEV_MESA'
      Origin = 'PEV_MESA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_COMANDA: TStringField
      FieldName = 'PEV_COMANDA'
      Origin = 'PEV_COMANDA'
      Size = 10
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_HR_ATEDIMENTO: TSQLTimeStampField
      FieldName = 'PEV_DT_HR_ATEDIMENTO'
      Origin = 'PEV_DT_HR_ATEDIMENTO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_DELIVERY: TStringField
      FieldName = 'PEV_DELIVERY'
      Origin = 'PEV_DELIVERY'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_STATUS_DELIVERY: TStringField
      FieldName = 'PEV_STATUS_DELIVERY'
      Origin = 'PEV_STATUS_DELIVERY'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_TIPO_ENTREGA: TStringField
      FieldName = 'PEV_TIPO_ENTREGA'
      Origin = 'PEV_TIPO_ENTREGA'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_HR_PRONTO: TSQLTimeStampField
      FieldName = 'PEV_DT_HR_PRONTO'
      Origin = 'PEV_DT_HR_PRONTO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_HR_ENTREGA: TSQLTimeStampField
      FieldName = 'PEV_DT_HR_ENTREGA'
      Origin = 'PEV_DT_HR_ENTREGA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_HR_ENTREGUE: TSQLTimeStampField
      FieldName = 'PEV_DT_HR_ENTREGUE'
      Origin = 'PEV_DT_HR_ENTREGUE'
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_HR_FINALIZADO: TSQLTimeStampField
      FieldName = 'PEV_DT_HR_FINALIZADO'
      Origin = 'PEV_DT_HR_FINALIZADO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_AGUARDANDO: TStringField
      FieldName = 'PEV_AGUARDANDO'
      Origin = 'PEV_AGUARDANDO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_VENDEDOR_ATIVO: TIntegerField
      FieldName = 'PEV_VENDEDOR_ATIVO'
      Origin = 'PEV_VENDEDOR_ATIVO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_COMPL_ADD: TBCDField
      FieldName = 'PEV_VALOR_COMPL_ADD'
      Origin = 'PEV_VALOR_COMPL_ADD'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_COMPL_RET: TBCDField
      FieldName = 'PEV_VALOR_COMPL_RET'
      Origin = 'PEV_VALOR_COMPL_RET'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_COMPRADOR: TIntegerField
      FieldName = 'PEV_COMPRADOR'
      Origin = 'PEV_COMPRADOR'
    end
    object fdqryTB_PEDIDO_VENDAPEV_MOTIVO_CANCELAMENTO: TIntegerField
      FieldName = 'PEV_MOTIVO_CANCELAMENTO'
      Origin = 'PEV_MOTIVO_CANCELAMENTO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_DESCRICAO_CANCELAMENTO: TStringField
      FieldName = 'PEV_DESCRICAO_CANCELAMENTO'
      Origin = 'PEV_DESCRICAO_CANCELAMENTO'
      Size = 100
    end
    object fdqryTB_PEDIDO_VENDAPEV_VENDER_CREDITO: TStringField
      FieldName = 'PEV_VENDER_CREDITO'
      Origin = 'PEV_VENDER_CREDITO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_TX_SERV: TBCDField
      FieldName = 'PEV_VALOR_TX_SERV'
      Origin = 'PEV_VALOR_TX_SERV'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_TIPO_VALOR_SERV: TStringField
      FieldName = 'PEV_TIPO_VALOR_SERV'
      Origin = 'PEV_TIPO_VALOR_SERV'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_TOTAL_TX_SERV: TBCDField
      FieldName = 'PEV_TOTAL_TX_SERV'
      Origin = 'PEV_TOTAL_TX_SERV'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_DESPESAS_FRETE: TBCDField
      FieldName = 'PEV_DESPESAS_FRETE'
      Origin = 'PEV_DESPESAS_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_DESP_FRETE: TBCDField
      FieldName = 'PEV_VALOR_DESP_FRETE'
      Origin = 'PEV_VALOR_DESP_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_BORDERO_COMISSAO: TIntegerField
      FieldName = 'PEV_BORDERO_COMISSAO'
      Origin = 'PEV_BORDERO_COMISSAO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_CAMINHO_JSON: TStringField
      FieldName = 'PEV_CAMINHO_JSON'
      Origin = 'PEV_CAMINHO_JSON'
      Size = 255
    end
    object fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGTO_APP: TIntegerField
      FieldName = 'PEV_FORMA_PAGTO_APP'
      Origin = 'PEV_FORMA_PAGTO_APP'
    end
    object fdqryTB_PEDIDO_VENDAPEV_TROCO_APP: TBCDField
      FieldName = 'PEV_TROCO_APP'
      Origin = 'PEV_TROCO_APP'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_TIPO_PAGTO_APP: TStringField
      FieldName = 'PEV_TIPO_PAGTO_APP'
      Origin = 'PEV_TIPO_PAGTO_APP'
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_ENDERECO_APP: TStringField
      FieldName = 'PEV_ENDERECO_APP'
      Origin = 'PEV_ENDERECO_APP'
      Size = 2000
    end
    object fdqryTB_PEDIDO_VENDAPEV_CONSIGNADO: TIntegerField
      FieldName = 'PEV_CONSIGNADO'
      Origin = 'PEV_CONSIGNADO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_TIPO_CANCELAMENTO: TStringField
      FieldName = 'PEV_TIPO_CANCELAMENTO'
      Origin = 'PEV_TIPO_CANCELAMENTO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_NUMERACAO: TStringField
      FieldName = 'PEV_NUMERACAO'
      Origin = 'PEV_NUMERACAO'
      Size = 60
    end
    object fdqryTB_PEDIDO_VENDAPEV_ESPECIE: TStringField
      FieldName = 'PEV_ESPECIE'
      Origin = 'PEV_ESPECIE'
      Size = 60
    end
    object fdqryTB_PEDIDO_VENDAPEV_MARCA: TStringField
      FieldName = 'PEV_MARCA'
      Origin = 'PEV_MARCA'
      Size = 60
    end
    object fdqryTB_PEDIDO_VENDAPEV_LOCAL_ESTOQUE: TIntegerField
      FieldName = 'PEV_LOCAL_ESTOQUE'
      Origin = 'PEV_LOCAL_ESTOQUE'
    end
    object fdqryTB_PEDIDO_VENDAPEV_HOSPEDAGEM: TIntegerField
      FieldName = 'PEV_HOSPEDAGEM'
      Origin = 'PEV_HOSPEDAGEM'
    end
    object fdqryTB_PEDIDO_VENDAPEV_QTDE_PESSOAS: TIntegerField
      FieldName = 'PEV_QTDE_PESSOAS'
      Origin = 'PEV_QTDE_PESSOAS'
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_PESSOA: TBCDField
      FieldName = 'PEV_VALOR_PESSOA'
      Origin = 'PEV_VALOR_PESSOA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_DURACAO_PEDIDO: TIntegerField
      FieldName = 'PEV_DURACAO_PEDIDO'
      Origin = 'PEV_DURACAO_PEDIDO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_TURNO: TIntegerField
      FieldName = 'PEV_TURNO'
      Origin = 'PEV_TURNO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_MAXIMO: TBCDField
      FieldName = 'PEV_VALOR_MAXIMO'
      Origin = 'PEV_VALOR_MAXIMO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_MAX_ITENS: TIntegerField
      FieldName = 'PEV_MAX_ITENS'
      Origin = 'PEV_MAX_ITENS'
    end
    object fdqryTB_PEDIDO_VENDAPEV_TIPO_BLOQUEIO: TStringField
      FieldName = 'PEV_TIPO_BLOQUEIO'
      Origin = 'PEV_TIPO_BLOQUEIO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_BALCAO: TStringField
      FieldName = 'PEV_BALCAO'
      Origin = 'PEV_BALCAO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_ABERTO: TStringField
      FieldName = 'PEV_ABERTO'
      Origin = 'PEV_ABERTO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_IFOOD: TStringField
      FieldName = 'PEV_IFOOD'
      Origin = 'PEV_IFOOD'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_EMP_TRANSF: TIntegerField
      FieldName = 'PEV_EMP_TRANSF'
      Origin = 'PEV_EMP_TRANSF'
    end
    object fdqryTB_PEDIDO_VENDAPEV_ID_EMP_TRANSF: TIntegerField
      FieldName = 'PEV_ID_EMP_TRANSF'
      Origin = 'PEV_ID_EMP_TRANSF'
    end
    object fdqryTB_PEDIDO_VENDAPEV_ALTERAR_TABELA: TStringField
      FieldName = 'PEV_ALTERAR_TABELA'
      Origin = 'PEV_ALTERAR_TABELA'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_IPI: TBCDField
      FieldName = 'PEV_VALOR_IPI'
      Origin = 'PEV_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_ST: TBCDField
      FieldName = 'PEV_VALOR_ST'
      Origin = 'PEV_VALOR_ST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_TIPO_COVER: TStringField
      FieldName = 'PEV_TIPO_COVER'
      Origin = 'PEV_TIPO_COVER'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_COVER: TBCDField
      FieldName = 'PEV_VALOR_COVER'
      Origin = 'PEV_VALOR_COVER'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_TOTAL_COVER: TBCDField
      FieldName = 'PEV_TOTAL_COVER'
      Origin = 'PEV_TOTAL_COVER'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_INGRESSO: TIntegerField
      FieldName = 'PEV_INGRESSO'
      Origin = 'PEV_INGRESSO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_CALCULAR_IMPOSTO: TStringField
      FieldName = 'PEV_CALCULAR_IMPOSTO'
      Origin = 'PEV_CALCULAR_IMPOSTO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_PEDIDO: TBCDField
      FieldName = 'PEV_VALOR_PEDIDO'
      Origin = 'PEV_VALOR_PEDIDO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_PEDIDO_ENTREGA: TIntegerField
      FieldName = 'PEV_PEDIDO_ENTREGA'
      Origin = 'PEV_PEDIDO_ENTREGA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_STATUS_ENTREGA: TStringField
      FieldName = 'PEV_STATUS_ENTREGA'
      Origin = 'PEV_STATUS_ENTREGA'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_BASE_FIN: TDateField
      FieldName = 'PEV_DT_BASE_FIN'
      Origin = 'PEV_DT_BASE_FIN'
    end
    object fdqryTB_PEDIDO_VENDAPEV_ENTREGA_FUTURA: TStringField
      FieldName = 'PEV_ENTREGA_FUTURA'
      Origin = 'PEV_ENTREGA_FUTURA'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_HR_ENTREGA: TTimeField
      FieldName = 'PEV_HR_ENTREGA'
      Origin = 'PEV_HR_ENTREGA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_TABELA_NF: TIntegerField
      FieldName = 'PEV_TABELA_NF'
      Origin = 'PEV_TABELA_NF'
    end
    object fdqryTB_PEDIDO_VENDAPEV_INGRESSO_COMANDA: TStringField
      FieldName = 'PEV_INGRESSO_COMANDA'
      Origin = 'PEV_INGRESSO_COMANDA'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_LATITUDE: TFMTBCDField
      FieldName = 'PEV_LATITUDE'
      Origin = 'PEV_LATITUDE'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDAPEV_LONGITUDE: TFMTBCDField
      FieldName = 'PEV_LONGITUDE'
      Origin = 'PEV_LONGITUDE'
      Precision = 18
    end
    object fdqryTB_PEDIDO_VENDAPEV_LOCALIZACAO: TStringField
      FieldName = 'PEV_LOCALIZACAO'
      Origin = 'PEV_LOCALIZACAO'
      Size = 500
    end
    object fdqryTB_PEDIDO_VENDAPEV_ICMS_DESON_TOTAL: TStringField
      FieldName = 'PEV_ICMS_DESON_TOTAL'
      Origin = 'PEV_ICMS_DESON_TOTAL'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_ICMS_DESON: TBCDField
      FieldName = 'PEV_VALOR_ICMS_DESON'
      Origin = 'PEV_VALOR_ICMS_DESON'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_FOTO_CLIENTE: TIntegerField
      FieldName = 'PEV_FOTO_CLIENTE'
      Origin = 'PEV_FOTO_CLIENTE'
    end
    object fdqryTB_PEDIDO_VENDAPEV_TIPO_PAGTO_CAIXA: TIntegerField
      FieldName = 'PEV_TIPO_PAGTO_CAIXA'
      Origin = 'PEV_TIPO_PAGTO_CAIXA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_PEDIDO_VINCULADO: TIntegerField
      FieldName = 'PEV_PEDIDO_VINCULADO'
      Origin = 'PEV_PEDIDO_VINCULADO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_GUID: TStringField
      FieldName = 'PEV_GUID'
      Origin = 'PEV_GUID'
      Size = 50
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_VENCIMENTO_ORCAMENTO: TDateField
      FieldName = 'PEV_DT_VENCIMENTO_ORCAMENTO'
      Origin = 'PEV_DT_VENCIMENTO_ORCAMENTO'
    end
    object fdqryTB_PEDIDO_VENDAFC_VALOR_IMPOSTO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_IMPOSTO'
    end
    object fdqryTB_PEDIDO_VENDAFC_VALOR_COVER: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_COVER'
    end
    object fdqryTB_PEDIDO_VENDAFC_VALOR_FRETE: TCurrencyField
      DisplayLabel = 'Valor Frete'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PEDIDO_VENDAFC_VALOR_PRAZO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_PRAZO'
    end
    object fdqryTB_PEDIDO_VENDAFC_VALOR_TX_SERV: TCurrencyField
      DisplayLabel = 'Valor Tx Servi'#231'o'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TX_SERV'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PEDIDO_VENDAFC_VALOR_COMPL_RET: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_COMPL_RET'
    end
    object fdqryTB_PEDIDO_VENDAFC_VALOR_COMPL_ADD: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_COMPL_ADD'
    end
    object fdqryTB_PEDIDO_VENDAFC_VALOR_DESCARTE: TCurrencyField
      DisplayLabel = 'Valor Descarte'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_DESCARTE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PEDIDO_VENDAFC_DESCONTO_MAX_USU: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_DESCONTO_MAX_USU'
    end
    object fdqryTB_PEDIDO_VENDAFC_ACRESCIMO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_ACRESCIMO'
    end
    object fdqryTB_PEDIDO_VENDAFC_DESCONTO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_DESCONTO'
    end
    object fdqryTB_PEDIDO_VENDAFC_CREDITO_UTILIZADO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_CREDITO_UTILIZADO'
    end
    object fdqryTB_PEDIDO_VENDAFC_PEDIDO_COMISSAO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_PEDIDO_COMISSAO'
    end
    object fdqryTB_PEDIDO_VENDAFC_PEDIDO_SUBTOTAL: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_PEDIDO_SUBTOTAL'
    end
    object fdqryTB_PEDIDO_VENDAFC_PEDIDO_DESCONTO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_PEDIDO_DESCONTO'
    end
    object fdqryTB_PEDIDO_VENDAFC_PEDIDO_ACRESCIMO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_PEDIDO_ACRESCIMO'
    end
    object fdqryTB_PEDIDO_VENDAFC_PEDIDO_TOTAL: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_PEDIDO_TOTAL'
    end
    object fdqryTB_PEDIDO_VENDAFC_TOTAL_NOTA: TCurrencyField
      DisplayLabel = 'Total Nota Fiscal'
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_NOTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PEDIDO_VENDAFC_VALOR_RECEBER_RESTANTE: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_RECEBER_RESTANTE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      currency = True
    end
    object fdqryTB_PEDIDO_VENDAFC_VALOR_DESC_RAT: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_DESC_RAT'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PEDIDO_VENDAFC_VALOR_ACRES_RAT: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ACRES_RAT'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PEDIDO_VENDAFC_VOLUME: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VOLUME'
      DisplayFormat = ',0.00'
    end
    object fdqryTB_PEDIDO_VENDAFC_PESO_BRUTO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_PESO_BRUTO'
      DisplayFormat = ',0.000'
    end
    object fdqryTB_PEDIDO_VENDAFC_PESO_LIQUIDO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_PESO_LIQUIDO'
      DisplayFormat = ',0.000'
    end
    object fdqryTB_PEDIDO_VENDAFC_TOTAL_FINANCEIRO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_FINANCEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PEDIDO_VENDAFC_VALOR_SISTEMA_N: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_SISTEMA_N'
    end
    object fdqryTB_PEDIDO_VENDAFC_VALOR_SISTEMA_S: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_SISTEMA_S'
    end
    object fdqryTB_PEDIDO_VENDAFC_METRAGEM_CUBICA: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_METRAGEM_CUBICA'
    end
    object fdqryTB_PEDIDO_VENDAFC_VALOR_TOTAL_RECEBIDO: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TOTAL_RECEBIDO'
      DisplayFormat = ',0.00'
      currency = True
    end
    object fdqryTB_PEDIDO_VENDAFC_VALOR_TOTAL_PARCELADO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TOTAL_PARCELADO'
    end
    object fdqryTB_PEDIDO_VENDAFC_TOTAL_RECEBER: TCurrencyField
      DisplayLabel = 'Total '#224' Receber'
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_RECEBER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PEDIDO_VENDAFC_SALDO_FLEX: TCurrencyField
      DisplayLabel = 'Saldo Flex'
      FieldKind = fkInternalCalc
      FieldName = 'FC_SALDO_FLEX'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PEDIDO_VENDAPEV_DESC_COND: TBCDField
      FieldName = 'PEV_DESC_COND'
      Origin = 'PEV_DESC_COND'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_LIMITE_DESC_COND: TBCDField
      FieldName = 'PEV_LIMITE_DESC_COND'
      Origin = 'PEV_LIMITE_DESC_COND'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_BASE_DESC_COND: TBCDField
      FieldName = 'PEV_BASE_DESC_COND'
      Origin = 'PEV_BASE_DESC_COND'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_TIPO_DESC_COND: TStringField
      FieldName = 'PEV_TIPO_DESC_COND'
      Origin = 'PEV_TIPO_DESC_COND'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_DESC_COND: TBCDField
      FieldName = 'PEV_VALOR_DESC_COND'
      Origin = 'PEV_VALOR_DESC_COND'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_MOTIVO_DESCONTO: TIntegerField
      FieldName = 'PEV_MOTIVO_DESCONTO'
      Origin = 'PEV_MOTIVO_DESCONTO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_MOTIVO_DESCONTO_DESCRICAO: TStringField
      FieldName = 'PEV_MOTIVO_DESCONTO_DESCRICAO'
      Origin = 'PEV_MOTIVO_DESCONTO_DESCRICAO'
      Size = 100
    end
    object fdqryTB_PEDIDO_VENDAPEV_NUMERO_DAV: TIntegerField
      FieldName = 'PEV_NUMERO_DAV'
      Origin = 'PEV_NUMERO_DAV'
    end
    object fdqryTB_PEDIDO_VENDAPEV_DAV: TStringField
      FieldName = 'PEV_DAV'
      Origin = 'PEV_DAV'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_NUMERO_RE: TIntegerField
      FieldName = 'PEV_NUMERO_RE'
      Origin = 'PEV_NUMERO_RE'
    end
  end
  object fdqryTB_PEDIDO_VENDA_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select * from TB_PEDIDO_VENDA_ITEM'
      'where '
      '  TB_PEDIDO_VENDA_ITEM.PEVI_EMPRESA = :empresa'
      'and'
      '  TB_PEDIDO_VENDA_ITEM.PEVI_PEDIDO_VENDA = :pedido')
    Left = 322
    Top = 248
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PEDIDO'
        DataType = ftLargeint
        ParamType = ptInput
      end>
  end
  object fdqryTB_PEDIDO_VENDA_ITEM_COMP: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select * from TB_PEDIDO_VENDA_ITEM_COMP'
      'where'
      '  TB_PEDIDO_VENDA_ITEM_COMP.PEVC_EMPRESA = :empresa'
      'and'
      '  TB_PEDIDO_VENDA_ITEM_COMP.PEVC_PEDIDO_VENDA = :pedido'
      'and'
      '  TB_PEDIDO_VENDA_ITEM_COMP.PEVC_ITEM = :item')
    Left = 322
    Top = 312
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PEDIDO'
        DataType = ftLargeint
        ParamType = ptInput
      end
      item
        Name = 'ITEM'
        DataType = ftLargeint
        ParamType = ptInput
      end>
  end
  object TB_PESSOA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    SQL.Strings = (
      'select * from TB_PESSOA'
      'where tb_pessoa.pes_id = :pes_id')
    Left = 332
    Top = 136
    ParamData = <
      item
        Name = 'PES_ID'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end>
    object TB_PESSOAPES_ID: TIntegerField
      FieldName = 'PES_ID'
      Origin = 'PES_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object TB_PESSOAPES_TIPO_PESSOA: TStringField
      FieldName = 'PES_TIPO_PESSOA'
      Origin = 'PES_TIPO_PESSOA'
      Size = 1
    end
    object TB_PESSOAPES_RSOCIAL_NOME: TStringField
      FieldName = 'PES_RSOCIAL_NOME'
      Origin = 'PES_RSOCIAL_NOME'
      Size = 100
    end
    object TB_PESSOAPES_FANTASIA_APELIDO: TStringField
      FieldName = 'PES_FANTASIA_APELIDO'
      Origin = 'PES_FANTASIA_APELIDO'
      Size = 100
    end
    object TB_PESSOAPES_CNPJ_CPF: TStringField
      FieldName = 'PES_CNPJ_CPF'
      Origin = 'PES_CNPJ_CPF'
      Size = 14
    end
    object TB_PESSOAPES_IE_RG: TStringField
      FieldName = 'PES_IE_RG'
      Origin = 'PES_IE_RG'
      Size = 18
    end
    object TB_PESSOAPES_END: TIntegerField
      FieldName = 'PES_END'
      Origin = 'PES_END'
    end
    object TB_PESSOAPES_ENDERECO: TStringField
      FieldName = 'PES_ENDERECO'
      Origin = 'PES_ENDERECO'
      Size = 100
    end
    object TB_PESSOAPES_COMPLEMENTO: TStringField
      FieldName = 'PES_COMPLEMENTO'
      Origin = 'PES_COMPLEMENTO'
    end
    object TB_PESSOAPES_REFERENCIA: TStringField
      FieldName = 'PES_REFERENCIA'
      Origin = 'PES_REFERENCIA'
      Size = 100
    end
    object TB_PESSOAPES_NUMERO: TStringField
      FieldName = 'PES_NUMERO'
      Origin = 'PES_NUMERO'
      Size = 10
    end
    object TB_PESSOAPES_BAIRRO: TStringField
      FieldName = 'PES_BAIRRO'
      Origin = 'PES_BAIRRO'
      Size = 50
    end
    object TB_PESSOAPES_CIDADE: TIntegerField
      FieldName = 'PES_CIDADE'
      Origin = 'PES_CIDADE'
    end
    object TB_PESSOAPES_CEP: TStringField
      FieldName = 'PES_CEP'
      Origin = 'PES_CEP'
      Size = 10
    end
    object TB_PESSOAPES_TELEFONE: TStringField
      FieldName = 'PES_TELEFONE'
      Origin = 'PES_TELEFONE'
    end
    object TB_PESSOAPES_FAX: TStringField
      FieldName = 'PES_FAX'
      Origin = 'PES_FAX'
    end
    object TB_PESSOAPES_CELULAR: TStringField
      FieldName = 'PES_CELULAR'
      Origin = 'PES_CELULAR'
    end
    object TB_PESSOAPES_EMAIL: TStringField
      FieldName = 'PES_EMAIL'
      Origin = 'PES_EMAIL'
      Size = 1000
    end
    object TB_PESSOAPES_CONTATO: TStringField
      FieldName = 'PES_CONTATO'
      Origin = 'PES_CONTATO'
      Size = 50
    end
    object TB_PESSOAPES_OBSERVACAO: TStringField
      FieldName = 'PES_OBSERVACAO'
      Origin = 'PES_OBSERVACAO'
      Size = 2000
    end
    object TB_PESSOAPES_DT_CADASTRO: TDateField
      FieldName = 'PES_DT_CADASTRO'
      Origin = 'PES_DT_CADASTRO'
    end
    object TB_PESSOAPES_DT_NASCIMENTO: TDateField
      FieldName = 'PES_DT_NASCIMENTO'
      Origin = 'PES_DT_NASCIMENTO'
    end
    object TB_PESSOAPES_STATUS: TStringField
      FieldName = 'PES_STATUS'
      Origin = 'PES_STATUS'
      Size = 1
    end
    object TB_PESSOAPES_CLIENTE: TStringField
      FieldName = 'PES_CLIENTE'
      Origin = 'PES_CLIENTE'
      Size = 1
    end
    object TB_PESSOAPES_FORNECEDOR: TStringField
      FieldName = 'PES_FORNECEDOR'
      Origin = 'PES_FORNECEDOR'
      Size = 1
    end
    object TB_PESSOAPES_VENDEDOR: TStringField
      FieldName = 'PES_VENDEDOR'
      Origin = 'PES_VENDEDOR'
      Size = 1
    end
    object TB_PESSOAPES_COLABORADOR: TStringField
      FieldName = 'PES_COLABORADOR'
      Origin = 'PES_COLABORADOR'
      Size = 1
    end
    object TB_PESSOAPES_TRANSPORTADOR: TStringField
      FieldName = 'PES_TRANSPORTADOR'
      Origin = 'PES_TRANSPORTADOR'
      Size = 1
    end
    object TB_PESSOAPES_TECNICO: TStringField
      FieldName = 'PES_TECNICO'
      Origin = 'PES_TECNICO'
      Size = 1
    end
    object TB_PESSOAPES_CONTA_RECEBER: TIntegerField
      FieldName = 'PES_CONTA_RECEBER'
      Origin = 'PES_CONTA_RECEBER'
    end
    object TB_PESSOAPES_CONTA_PAGAR: TIntegerField
      FieldName = 'PES_CONTA_PAGAR'
      Origin = 'PES_CONTA_PAGAR'
    end
    object TB_PESSOAPES_CONTA_CHEQUES_REC: TIntegerField
      FieldName = 'PES_CONTA_CHEQUES_REC'
      Origin = 'PES_CONTA_CHEQUES_REC'
    end
    object TB_PESSOAPES_CONTA_CREDITO_REC: TIntegerField
      FieldName = 'PES_CONTA_CREDITO_REC'
      Origin = 'PES_CONTA_CREDITO_REC'
    end
    object TB_PESSOAPES_CONTA_CREDITO_PAG: TIntegerField
      FieldName = 'PES_CONTA_CREDITO_PAG'
      Origin = 'PES_CONTA_CREDITO_PAG'
    end
    object TB_PESSOAPES_SELECIONADO: TStringField
      FieldName = 'PES_SELECIONADO'
      Origin = 'PES_SELECIONADO'
      Size = 1
    end
    object TB_PESSOAPES_FOTO: TBlobField
      FieldName = 'PES_FOTO'
      Origin = 'PES_FOTO'
    end
    object TB_PESSOAPES_CODIGO_INTERNO: TStringField
      FieldName = 'PES_CODIGO_INTERNO'
      Origin = 'PES_CODIGO_INTERNO'
      Size = 10
    end
    object TB_PESSOAPES_DIGITAL1: TBlobField
      FieldName = 'PES_DIGITAL1'
      Origin = 'PES_DIGITAL1'
    end
    object TB_PESSOAPES_DIGITAL2: TBlobField
      FieldName = 'PES_DIGITAL2'
      Origin = 'PES_DIGITAL2'
    end
    object TB_PESSOAPES_DIGITAL3: TBlobField
      FieldName = 'PES_DIGITAL3'
      Origin = 'PES_DIGITAL3'
    end
    object TB_PESSOAPES_DATA_INICIO: TDateField
      FieldName = 'PES_DATA_INICIO'
      Origin = 'PES_DATA_INICIO'
    end
    object TB_PESSOAPES_HORA_INICIO: TTimeField
      FieldName = 'PES_HORA_INICIO'
      Origin = 'PES_HORA_INICIO'
    end
    object TB_PESSOAPES_DATA_FIM: TDateField
      FieldName = 'PES_DATA_FIM'
      Origin = 'PES_DATA_FIM'
    end
    object TB_PESSOAPES_HORA_FIM: TTimeField
      FieldName = 'PES_HORA_FIM'
      Origin = 'PES_HORA_FIM'
    end
    object TB_PESSOAPES_STATUS_ACESSO: TStringField
      FieldName = 'PES_STATUS_ACESSO'
      Origin = 'PES_STATUS_ACESSO'
      Size = 1
    end
    object TB_PESSOAPES_QUANTIDADE_ACESSO: TIntegerField
      FieldName = 'PES_QUANTIDADE_ACESSO'
      Origin = 'PES_QUANTIDADE_ACESSO'
    end
    object TB_PESSOAPES_DEPENDENTE: TStringField
      FieldName = 'PES_DEPENDENTE'
      Origin = 'PES_DEPENDENTE'
      Size = 1
    end
    object TB_PESSOAPES_DATA_CANCELAMENTO: TDateField
      FieldName = 'PES_DATA_CANCELAMENTO'
      Origin = 'PES_DATA_CANCELAMENTO'
    end
    object TB_PESSOAPES_MOTIVO: TStringField
      FieldName = 'PES_MOTIVO'
      Origin = 'PES_MOTIVO'
      Size = 100
    end
    object TB_PESSOAPES_SEXO: TStringField
      FieldName = 'PES_SEXO'
      Origin = 'PES_SEXO'
      Size = 1
    end
    object TB_PESSOAPES_PROFISSAO: TStringField
      FieldName = 'PES_PROFISSAO'
      Origin = 'PES_PROFISSAO'
      Size = 50
    end
    object TB_PESSOAPES_COMPRADOR: TStringField
      FieldName = 'PES_COMPRADOR'
      Origin = 'PES_COMPRADOR'
      Size = 1
    end
    object TB_PESSOAPES_CONTA_DESPESAS: TIntegerField
      FieldName = 'PES_CONTA_DESPESAS'
      Origin = 'PES_CONTA_DESPESAS'
    end
    object TB_PESSOAPES_CONTA_RECEITAS: TIntegerField
      FieldName = 'PES_CONTA_RECEITAS'
      Origin = 'PES_CONTA_RECEITAS'
    end
    object TB_PESSOAPES_DOC_EXTERIOR: TStringField
      FieldName = 'PES_DOC_EXTERIOR'
      Origin = 'PES_DOC_EXTERIOR'
    end
    object TB_PESSOAPES_EXTERIOR: TStringField
      FieldName = 'PES_EXTERIOR'
      Origin = 'PES_EXTERIOR'
      Size = 1
    end
    object TB_PESSOAPES_CODIGO_ACESSO: TStringField
      FieldName = 'PES_CODIGO_ACESSO'
      Origin = 'PES_CODIGO_ACESSO'
      Size = 30
    end
  end
  object fdtrnsPedidoVenda: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 56
    Top = 40
  end
  object fdqryPEDIDO_VENDA_CONFIG: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select *'
      'from tb_pedido_venda_config'
      'where '
      '   ('
      '      (tb_pedido_venda_config.pvc_empresa = :pvc_empresa)'
      '   )')
    Left = 88
    Top = 120
    ParamData = <
      item
        Name = 'PVC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPEDIDO_VENDA_CONFIGPVC_EMPRESA: TIntegerField
      FieldName = 'PVC_EMPRESA'
      Origin = 'PVC_EMPRESA'
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ID: TIntegerField
      FieldName = 'PVC_ID'
      Origin = 'PVC_ID'
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_PERCENTUAL_AJUSTE: TBCDField
      FieldName = 'PVC_PERCENTUAL_AJUSTE'
      Origin = 'PVC_PERCENTUAL_AJUSTE'
      Precision = 18
      Size = 2
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_FRETE: TStringField
      FieldName = 'PVC_TIPO_FRETE'
      Origin = 'PVC_TIPO_FRETE'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ENVIA_DESCONTO_NOTA: TStringField
      FieldName = 'PVC_ENVIA_DESCONTO_NOTA'
      Origin = 'PVC_ENVIA_DESCONTO_NOTA'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_DESTACA_TRANSPORTADOR_NF: TStringField
      FieldName = 'PVC_DESTACA_TRANSPORTADOR_NF'
      Origin = 'PVC_DESTACA_TRANSPORTADOR_NF'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ALTERA_VALOR_ITEM: TStringField
      FieldName = 'PVC_ALTERA_VALOR_ITEM'
      Origin = 'PVC_ALTERA_VALOR_ITEM'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ALTERA_DESCRICAO_ITEM: TStringField
      FieldName = 'PVC_ALTERA_DESCRICAO_ITEM'
      Origin = 'PVC_ALTERA_DESCRICAO_ITEM'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_DESCONTO_ITEM: TStringField
      FieldName = 'PVC_TIPO_DESCONTO_ITEM'
      Origin = 'PVC_TIPO_DESCONTO_ITEM'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_ACRESCIMO_ITEM: TStringField
      FieldName = 'PVC_TIPO_ACRESCIMO_ITEM'
      Origin = 'PVC_TIPO_ACRESCIMO_ITEM'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_BLOQUEAR_FINANCEIRO: TStringField
      DisplayLabel = 'Bloquear Financeiro'
      FieldName = 'PVC_BLOQUEAR_FINANCEIRO'
      Origin = 'PVC_BLOQUEAR_FINANCEIRO'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_BLOQUEAR_ESTOQUE: TStringField
      DisplayLabel = 'Bloquear Estoque'
      FieldName = 'PVC_BLOQUEAR_ESTOQUE'
      Origin = 'PVC_BLOQUEAR_ESTOQUE'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_MODELO_ETIQUETA: TStringField
      FieldName = 'PVC_MODELO_ETIQUETA'
      Origin = 'PVC_MODELO_ETIQUETA'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_IMPRESSAO: TStringField
      FieldName = 'PVC_TIPO_IMPRESSAO'
      Origin = 'PVC_TIPO_IMPRESSAO'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_IMPRESSAO: TStringField
      FieldName = 'PVC_ARQUIVO_IMPRESSAO'
      Origin = 'PVC_ARQUIVO_IMPRESSAO'
      Size = 255
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_TELA: TStringField
      DisplayLabel = 'Tipo Tela'
      FieldName = 'PVC_TIPO_TELA'
      Origin = 'PVC_TIPO_TELA'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_CONSUMIDOR_FINAL: TIntegerField
      DisplayLabel = 'Consumidor Final'
      FieldName = 'PVC_CONSUMIDOR_FINAL'
      Origin = 'PVC_CONSUMIDOR_FINAL'
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_MOSTRAR_CABECALHO: TStringField
      DisplayLabel = 'Mostrar Cabe'#231'alho PDV'
      FieldName = 'PVC_MOSTRAR_CABECALHO'
      Origin = 'PVC_MOSTRAR_CABECALHO'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_GRAVAR_PDV_ABERTO: TStringField
      DisplayLabel = 'Gravar PDV em Aberto'
      FieldName = 'PVC_GRAVAR_PDV_ABERTO'
      Origin = 'PVC_GRAVAR_PDV_ABERTO'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ABRIR_TELA_NF: TStringField
      DisplayLabel = 'Abrir tela de transmiss'#227'o de nota fiscal ao finalizar venda'
      FieldName = 'PVC_ABRIR_TELA_NF'
      Origin = 'PVC_ABRIR_TELA_NF'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_OBRIGAR_CLIENTE: TStringField
      DisplayLabel = 'Obrigar informar Cliente'
      FieldName = 'PVC_OBRIGAR_CLIENTE'
      Origin = 'PVC_OBRIGAR_CLIENTE'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_OBRIGAR_VENDEDOR: TStringField
      DisplayLabel = 'Obrigar Informar Vendedor'
      FieldName = 'PVC_OBRIGAR_VENDEDOR'
      Origin = 'PVC_OBRIGAR_VENDEDOR'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_SENHA_CANCELAR_PDV: TStringField
      DisplayLabel = 'Pedir senha para cancelar venda'
      FieldName = 'PVC_SENHA_CANCELAR_PDV'
      Origin = 'PVC_SENHA_CANCELAR_PDV'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_SENHA_EXCLUIR_ITEM: TStringField
      DisplayLabel = 'Pedir senha para excluir item da venda'
      FieldName = 'PVC_SENHA_EXCLUIR_ITEM'
      Origin = 'PVC_SENHA_EXCLUIR_ITEM'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_SENHA_ALT_TAB_PRECO: TStringField
      DisplayLabel = 'Pedir senha para alterar tabela de pre'#231'o'
      FieldName = 'PVC_SENHA_ALT_TAB_PRECO'
      Origin = 'PVC_SENHA_ALT_TAB_PRECO'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_SENHA_ALT_PRECO: TStringField
      DisplayLabel = 'Pedir senha para alterar pre'#231'o do produto'
      FieldName = 'PVC_SENHA_ALT_PRECO'
      Origin = 'PVC_SENHA_ALT_PRECO'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_PDV: TStringField
      DisplayLabel = 'Arquivo PDV'
      FieldName = 'PVC_ARQUIVO_PDV'
      Origin = 'PVC_ARQUIVO_PDV'
      Size = 255
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_VISUALIZAR_IMPRESSAO: TStringField
      DisplayLabel = 'Visualizar Impress'#227'o'
      FieldName = 'PVC_VISUALIZAR_IMPRESSAO'
      Origin = 'PVC_VISUALIZAR_IMPRESSAO'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_VISUALIZAR_IMP_PDV: TStringField
      DisplayLabel = 'Visualizar Impress'#227'o PDV'
      FieldName = 'PVC_VISUALIZAR_IMP_PDV'
      Origin = 'PVC_VISUALIZAR_IMP_PDV'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_IMPRIMIR_GRAVAR_PDV: TStringField
      DisplayLabel = 'Imprimir Ao Gravar Venda'
      FieldName = 'PVC_IMPRIMIR_GRAVAR_PDV'
      Origin = 'PVC_IMPRIMIR_GRAVAR_PDV'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_MODELO_GAVETA: TIntegerField
      DisplayLabel = 'Modelo Gaveta'
      FieldName = 'PVC_MODELO_GAVETA'
      Origin = 'PVC_MODELO_GAVETA'
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_PORTA_GAVETA: TStringField
      DisplayLabel = 'Porta Gaveta'
      FieldName = 'PVC_PORTA_GAVETA'
      Origin = 'PVC_PORTA_GAVETA'
      Size = 10
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ABRIR_GAVETA: TStringField
      DisplayLabel = 'Abrir Gaveta'
      FieldName = 'PVC_ABRIR_GAVETA'
      Origin = 'PVC_ABRIR_GAVETA'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_COMANDO_GAVETA: TStringField
      DisplayLabel = 'Comando Gaveta'
      FieldName = 'PVC_COMANDO_GAVETA'
      Origin = 'PVC_COMANDO_GAVETA'
      Size = 100
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_AGRUPAR_ITENS: TStringField
      DisplayLabel = 'Agrupar Produtos'
      FieldName = 'PVC_AGRUPAR_ITENS'
      Origin = 'PVC_AGRUPAR_ITENS'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ALTERAR_PRECO_INCLUIR: TStringField
      DisplayLabel = 'Alterar Pre'#231'o ao Incluir'
      FieldName = 'PVC_ALTERAR_PRECO_INCLUIR'
      Origin = 'PVC_ALTERAR_PRECO_INCLUIR'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ALERTAR_ESTOQUE: TStringField
      DisplayLabel = 'Alertar estoque insuficiente '
      FieldName = 'PVC_ALERTAR_ESTOQUE'
      Origin = 'PVC_ALERTAR_ESTOQUE'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_NAT_OP_PDV: TIntegerField
      DisplayLabel = 'Natureza Opera'#231#227'o Padr'#227'o PDV'
      FieldName = 'PVC_NAT_OP_PDV'
      Origin = 'PVC_NAT_OP_PDV'
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_BAL_CODIGO: TIntegerField
      DisplayLabel = 'Balan'#231'a Etq C'#243'digo'
      FieldName = 'PVC_BAL_CODIGO'
      Origin = 'PVC_BAL_CODIGO'
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_BAL_INICIO: TIntegerField
      DisplayLabel = 'Balan'#231'a Etq Inicio'
      FieldName = 'PVC_BAL_INICIO'
      Origin = 'PVC_BAL_INICIO'
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_BAL_TAMANHO: TIntegerField
      DisplayLabel = 'Balan'#231'a Etq Tamanho'
      FieldName = 'PVC_BAL_TAMANHO'
      Origin = 'PVC_BAL_TAMANHO'
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_IMP_PDV: TStringField
      DisplayLabel = 'Impress'#227'o PDV'
      FieldName = 'PVC_ARQUIVO_IMP_PDV'
      Origin = 'PVC_ARQUIVO_IMP_PDV'
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_IMP_PEDIDO: TStringField
      DisplayLabel = 'Impress'#227'o Pedido Venda'
      FieldName = 'PVC_ARQUIVO_IMP_PEDIDO'
      Origin = 'PVC_ARQUIVO_IMP_PEDIDO'
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_TRANSMISSAO_ASSINCRONA: TStringField
      DisplayLabel = 'PDV com transmiss'#227'o ass'#237'ncrona'
      FieldName = 'PVC_TRANSMISSAO_ASSINCRONA'
      Origin = 'PVC_TRANSMISSAO_ASSINCRONA'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_OFFLINE_AUTOMATICA: TStringField
      DisplayLabel = 'Passar automaticamente para contig'#234'ncia OFFLINE'
      FieldName = 'PVC_OFFLINE_AUTOMATICA'
      Origin = 'PVC_OFFLINE_AUTOMATICA'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_TROCO: TStringField
      DisplayLabel = 'Tipo Troco'
      FieldName = 'PVC_TIPO_TROCO'
      Origin = 'PVC_TIPO_TROCO'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_VERIFICAR_SEFAZ: TStringField
      DisplayLabel = 'Verificar Disponibilidade Sefaz quando estiver em contig'#234'ncia'
      FieldName = 'PVC_VERIFICAR_SEFAZ'
      Origin = 'PVC_VERIFICAR_SEFAZ'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_VERIFICAR_SEFAZ_MIN: TIntegerField
      DisplayLabel = 
        'Minutos para verificar a disponibilidade do Sefaz quando entiver' +
        ' em Contig'#234'ncia'
      FieldName = 'PVC_VERIFICAR_SEFAZ_MIN'
      Origin = 'PVC_VERIFICAR_SEFAZ_MIN'
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_SENHA_ACRESC: TStringField
      DisplayLabel = 'Pedir senha para acr'#233'scimo'
      FieldName = 'PVC_SENHA_ACRESC'
      Origin = 'PVC_SENHA_ACRESC'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_SENHA_DESC: TStringField
      DisplayLabel = 'Pedir senha para desconto'
      FieldName = 'PVC_SENHA_DESC'
      Origin = 'PVC_SENHA_DESC'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_BUSCAR_TABELA_CLIENTE: TStringField
      DisplayLabel = 'Buscar Tabela no Cadastro do Cliente'
      FieldName = 'PVC_BUSCAR_TABELA_CLIENTE'
      Origin = 'PVC_BUSCAR_TABELA_CLIENTE'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_BUSCAR_VENDEDOR_CLIENTE: TStringField
      DisplayLabel = 'Buscar Vendedor no Cadastro do Cliente'
      FieldName = 'PVC_BUSCAR_VENDEDOR_CLIENTE'
      Origin = 'PVC_BUSCAR_VENDEDOR_CLIENTE'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_BUSCAR_TRANSP_CLIENTE: TStringField
      DisplayLabel = 'Buscar Transportador no Cadastro do Cliente'
      FieldName = 'PVC_BUSCAR_TRANSP_CLIENTE'
      Origin = 'PVC_BUSCAR_TRANSP_CLIENTE'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_BUSCAR_FORMA_PAGTO_CLIENTE: TStringField
      DisplayLabel = 'Buscar Forma Pagamento no Cadastro do Cliente'
      FieldName = 'PVC_BUSCAR_FORMA_PAGTO_CLIENTE'
      Origin = 'PVC_BUSCAR_FORMA_PAGTO_CLIENTE'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_OBRIGAR_TABELA: TStringField
      DisplayLabel = 'Obrigar Tabela Pre'#231'o'
      FieldName = 'PVC_OBRIGAR_TABELA'
      Origin = 'PVC_OBRIGAR_TABELA'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_IMP_SANGRIA: TStringField
      DisplayLabel = 'Impress'#227'o Sangria'
      FieldName = 'PVC_IMP_SANGRIA'
      Origin = 'PVC_IMP_SANGRIA'
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_IMP_SUPRIMENTO: TStringField
      DisplayLabel = 'Impress'#227'o Suprimento'
      FieldName = 'PVC_IMP_SUPRIMENTO'
      Origin = 'PVC_IMP_SUPRIMENTO'
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_DESCARTE_MAX: TBCDField
      DisplayLabel = 'Descarte M'#225'ximo'
      FieldName = 'PVC_DESCARTE_MAX'
      Origin = 'PVC_DESCARTE_MAX'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_TROCAR_TABELA_VALOR: TStringField
      DisplayLabel = 'Trocar Tabela de acordo com Valor'
      FieldName = 'PVC_TROCAR_TABELA_VALOR'
      Origin = 'PVC_TROCAR_TABELA_VALOR'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_PERMITIR_REC_PARCIAL: TStringField
      DisplayLabel = 'Permitir recebimento parcial'
      FieldName = 'PVC_PERMITIR_REC_PARCIAL'
      Origin = 'PVC_PERMITIR_REC_PARCIAL'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_SENHA_DES_MAX_ITEM: TStringField
      DisplayLabel = 'Senha para desconto m'#225'x usu'#225'rio no item'
      FieldName = 'PVC_SENHA_DES_MAX_ITEM'
      Origin = 'PVC_SENHA_DES_MAX_ITEM'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_MOTIVO_CANCELAMENTO: TStringField
      DisplayLabel = 'Informar motivo cancelamento'
      FieldName = 'PVC_MOTIVO_CANCELAMENTO'
      Origin = 'PVC_MOTIVO_CANCELAMENTO'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_NAT_CREDITO: TIntegerField
      DisplayLabel = 'Natureza Venda Cr'#233'dito'
      FieldName = 'PVC_NAT_CREDITO'
      Origin = 'PVC_NAT_CREDITO'
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_TELA_QTDE_PRODUTO: TStringField
      DisplayLabel = 'Tela grade produtos mesmo c'#243'digo'
      FieldName = 'PVC_TELA_QTDE_PRODUTO'
      Origin = 'PVC_TELA_QTDE_PRODUTO'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ALERTA_EST_MINIMO: TStringField
      DisplayLabel = 'Alertar estoque m'#237'nimo '
      FieldName = 'PVC_ALERTA_EST_MINIMO'
      Origin = 'PVC_ALERTA_EST_MINIMO'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ALERTA_EST_MINIMO_CONTABIL: TStringField
      DisplayLabel = 'Alerta estoque m'#237'nimo cont'#225'bil'
      FieldName = 'PVC_ALERTA_EST_MINIMO_CONTABIL'
      Origin = 'PVC_ALERTA_EST_MINIMO_CONTABIL'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ALTERA_CLIENTE: TStringField
      DisplayLabel = 'Quando Altera Cliente'
      FieldName = 'PVC_ALTERA_CLIENTE'
      Origin = 'PVC_ALTERA_CLIENTE'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_SENHA_DESCRICAO: TStringField
      DisplayLabel = 'Senha alterar descri'#231#227'o item'
      FieldName = 'PVC_SENHA_DESCRICAO'
      Origin = 'PVC_SENHA_DESCRICAO'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_MOSTRAR_BOTOES: TStringField
      DisplayLabel = 'Mostrar bot'#245'es PDV'
      FieldName = 'PVC_MOSTRAR_BOTOES'
      Origin = 'PVC_MOSTRAR_BOTOES'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ERRO_PROXIMA: TStringField
      FieldName = 'PVC_ERRO_PROXIMA'
      Origin = 'PVC_ERRO_PROXIMA'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_BLOQUEAR_EST_CONTABIL: TStringField
      DisplayLabel = 'Bloquear Estoque Cont'#225'bil'
      FieldName = 'PVC_BLOQUEAR_EST_CONTABIL'
      Origin = 'PVC_BLOQUEAR_EST_CONTABIL'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_COD_REF_INF_NF: TStringField
      FieldName = 'PVC_COD_REF_INF_NF'
      Origin = 'PVC_COD_REF_INF_NF'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_TX_SERVICO_NF: TStringField
      DisplayLabel = 'Taxa de servi'#231'o na nota fiscal'
      FieldName = 'PVC_TX_SERVICO_NF'
      Origin = 'PVC_TX_SERVICO_NF'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_NAO_PERMITIR_CANC: TStringField
      DisplayLabel = 'N'#227'o permite cancelar pedido faturado'
      FieldName = 'PVC_NAO_PERMITIR_CANC'
      Origin = 'PVC_NAO_PERMITIR_CANC'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_CANC_PEDIDO_FAT: TStringField
      DisplayLabel = 'O que acontece qdo cancela pedido faturado'
      FieldName = 'PVC_CANC_PEDIDO_FAT'
      Origin = 'PVC_CANC_PEDIDO_FAT'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_IMP_VARIOS_PEDIDOS: TStringField
      DisplayLabel = 'Impress'#227'o V'#225'rios Pedidos'
      FieldName = 'PVC_IMP_VARIOS_PEDIDOS'
      Origin = 'PVC_IMP_VARIOS_PEDIDOS'
    end
  end
  object fdqryLISTA_PEDIDO_ENTREGAR: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_pedido_venda.*,'
      '    tb_forma_pagto.fpg_descricao,'
      '    vendedor.pes_rsocial_nome as vdr_rsocial_nome,'
      '    tb_natureza_operacao.nop_descricao,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_nota_fiscal.nf_status,'
      '    tb_nota_fiscal_nfe.nfe_forma_emissao,'
      '    tb_nota_fiscal_nfe.nfe_cod_retorno,'
      '    tb_nota_fiscal_nfe.nfe_msg_retorno,  '
      '    transp.pes_rsocial_nome as transp_nome, '
      '    cliente.pes_rsocial_nome as pes_rsocial_nome,'
      '    cliente.pes_email as pes_email,'
      
        '    (tb_pedido_venda.pev_transportador || '#39' - '#39' || transp.pes_rs' +
        'ocial_nome) as transportador,'
      
        '    (cliente.pes_endereco || '#39', '#39' || cliente.pes_numero || '#39', '#39' ' +
        '|| cliente.pes_bairro) as endereco,   '
      '    comprador.pes_rsocial_nome as comp_rsocial_nome,'
      
        '    coalesce(tb_pedido_venda.pev_dt_hr_atedimento, tb_pedido_ven' +
        'da.pev_dt_lancamento) as pev_dt_hr_atedimento,'
      '    tb_classificacao.cla_descricao,'
      '    tb_especie_moeda.esp_descricao,'
      '    tb_mesa.msa_codigo,'
      '    tb_regiao.reg_id,'
      '    tb_regiao.reg_descricao,'
      '    tb_tabela_preco.tbp_descricao,'
      '    tb_pedido_ifood.*'
      'from tb_pedido_ifood'
      
        '   left outer join tb_pedido_venda on (tb_pedido_venda.pev_empre' +
        'sa = tb_pedido_ifood.pfd_empresa) and (tb_pedido_venda.pev_id = ' +
        'tb_pedido_ifood.pfd_pedido)'
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_cliente = ' +
        'tb_cliente.cli_pessoa)'
      
        '   left outer join tb_pessoa cliente on (tb_cliente.cli_pessoa =' +
        ' cliente.pes_id)'
      
        '   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regi' +
        'ao.reg_id)'
      
        '   left outer join tb_pessoa vendedor on (tb_pedido_venda.pev_ve' +
        'ndedor = vendedor.pes_id)'
      
        '   left outer join tb_pessoa comprador on (tb_pedido_venda.pev_c' +
        'omprador = comprador.pes_id)'
      
        '   left outer join tb_forma_pagto on (tb_pedido_venda.pev_empres' +
        'a = tb_forma_pagto.fpg_empresa) and (tb_pedido_venda.pev_forma_p' +
        'agamento = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_natureza_operacao on (tb_pedido_venda.pev_' +
        'empresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_venda' +
        '.pev_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_nota_fiscal on (tb_pedido_venda.pev_empres' +
        'a = tb_nota_fiscal.nf_empresa) and (tb_pedido_venda.pev_nota_fis' +
        'cal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empr' +
        'esa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id ' +
        '= tb_nota_fiscal_nfe.nfe_notafiscal)'
      
        '   left outer join tb_classificacao on (tb_pedido_venda.pev_clas' +
        'sificacao = tb_classificacao.cla_id)'
      
        '   left outer join tb_mesa on (tb_pedido_venda.pev_id = tb_mesa.' +
        'msa_id)'
      
        '   left outer join tb_pessoa transp on (tb_pedido_venda.pev_tran' +
        'sportador = transp.pes_id)'
      
        '   left outer join tb_especie_moeda on (tb_pedido_venda.pev_form' +
        'a_pagto_app = tb_especie_moeda.esp_id)'
      
        '   left outer join tb_tabela_preco on (tb_pedido_venda.pev_tabel' +
        'a_preco = tb_tabela_preco.tbp_id)'
      '  '
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '     and'
      '      (tb_pedido_venda.pev_ifood = '#39'S'#39')'
      '   )'
      'order by tb_pedido_venda.pev_id desc'
      '')
    Left = 568
    Top = 136
    ParamData = <
      item
        Name = 'PEV_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_PEDIDO_ENTREGARENDERECO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Endere'#231'o Entrega'
      FieldName = 'ENDERECO'
      Origin = 'ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 164
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_ENTREGARTRANSPORTADOR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSPORTADOR'
      Origin = 'TRANSPORTADOR'
      ProviderFlags = []
      ReadOnly = True
      Size = 114
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_AGUARDANDO: TStringField
      DisplayLabel = 'Cliente Aguardando'
      FieldName = 'PEV_AGUARDANDO'
      Origin = 'PEV_AGUARDANDO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField: TIntegerField
      FieldName = 'PEV_EMPRESA'
      Origin = 'PEV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PEV_STATUS'
      Origin = 'PEV_STATUS'
      Required = True
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_FORMA_PAGTO_APP: TIntegerField
      DisplayLabel = 'Forma Pagamento App'
      FieldName = 'PEV_FORMA_PAGTO_APP'
      Origin = 'PEV_FORMA_PAGTO_APP'
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_TROCO_APP: TBCDField
      DisplayLabel = 'Troco App'
      FieldName = 'PEV_TROCO_APP'
      Origin = 'PEV_TROCO_APP'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_TIPO_PAGTO_APP: TStringField
      DisplayLabel = 'Tipo Pagamento App'
      FieldName = 'PEV_TIPO_PAGTO_APP'
      Origin = 'PEV_TIPO_PAGTO_APP'
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_ENDERECO_APP: TStringField
      DisplayLabel = 'Endere'#231'o Entrega App'
      FieldName = 'PEV_ENDERECO_APP'
      Origin = 'PEV_ENDERECO_APP'
      Size = 2000
    end
    object fdqryLISTA_PEDIDO_ENTREGARDateField: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'PEV_DT_EMISSAO'
      Origin = 'PEV_DT_EMISSAO'
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField3: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField4: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'PEV_VENDEDOR'
      Origin = 'PEV_VENDEDOR'
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField2: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'PEV_OBSERVACAO'
      Origin = 'PEV_OBSERVACAO'
      Size = 2000
    end
    object fdqryLISTA_PEDIDO_ENTREGARSQLTimeStampField: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'PEV_DT_LANCAMENTO'
      Origin = 'PEV_DT_LANCAMENTO'
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField5: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'PEV_USUARIO'
      Origin = 'PEV_USUARIO'
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'PEV_SUB_TOTAL'
      Origin = 'PEV_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField2: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField3: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'PEV_VALOR_DESCONTO'
      Origin = 'PEV_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField3: TStringField
      DisplayLabel = 'Venda Cr'#233'dito'
      FieldName = 'PEV_VENDER_CREDITO'
      Origin = 'PEV_VENDER_CREDITO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField6: TIntegerField
      DisplayLabel = 'Mesa'
      FieldName = 'PEV_MESA'
      Origin = 'PEV_MESA'
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField4: TStringField
      DisplayLabel = 'Comanda'
      FieldName = 'PEV_COMANDA'
      Origin = 'PEV_COMANDA'
      Size = 10
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField4: TBCDField
      DisplayLabel = 'Valor Acr'#233'scimo'
      FieldName = 'PEV_VALOR_ACRESCIMO'
      Origin = 'PEV_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField7: TIntegerField
      DisplayLabel = 'Forma Pagto'
      FieldName = 'PEV_FORMA_PAGAMENTO'
      Origin = 'PEV_FORMA_PAGAMENTO'
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField8: TIntegerField
      DisplayLabel = 'Qtde Itens'
      FieldName = 'PEV_QTDE_ITENS'
      Origin = 'PEV_QTDE_ITENS'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField5: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'PEV_VALOR_COMISSAO'
      Origin = 'PEV_VALOR_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField5: TStringField
      DisplayLabel = 'C'#243'd. Pedido Cliente'
      FieldName = 'PEV_COD_PED_CLIENTE'
      Origin = 'PEV_COD_PED_CLIENTE'
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField6: TStringField
      DisplayLabel = 'C'#243'd. Pedido Vendedor'
      FieldName = 'PEV_COD_PED_VENDEDOR'
      Origin = 'PEV_COD_PED_VENDEDOR'
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField7: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Forma Pagamento'
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField17: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Regi'#227'o'
      FieldName = 'REG_ID'
      Origin = 'REG_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField8: TStringField
      AutoGenerateValue = arDefault
      ConstraintErrorMessage = 'Vendedor.pes_rsocial_nome'
      DisplayLabel = 'Raz'#227'o Social / Nome Vendedor'
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField9: TIntegerField
      DisplayLabel = 'Nat.Op'
      FieldName = 'PEV_NATUREZA_OPERACAO'
      Origin = 'PEV_NATUREZA_OPERACAO'
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField9: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Natureza Opera'#231#227'o'
      FieldName = 'NOP_DESCRICAO'
      Origin = 'NOP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_NOTA_FISCAL: TIntegerField
      DisplayLabel = 'Nota Fiscal'
      FieldName = 'PEV_NOTA_FISCAL'
      Origin = 'PEV_NOTA_FISCAL'
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField11: TIntegerField
      FieldName = 'PEV_CONFERENTE'
      Origin = 'PEV_CONFERENTE'
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField12: TIntegerField
      FieldName = 'PEV_EMBALADOR'
      Origin = 'PEV_EMBALADOR'
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField13: TIntegerField
      DisplayLabel = 'Pedido Tablet'
      FieldName = 'PEV_PEDIDO_TABLET'
      Origin = 'PEV_PEDIDO_TABLET'
    end
    object fdqryLISTA_PEDIDO_ENTREGARDateField2: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Entrega'
      FieldName = 'PEV_DT_ENTREGA'
      Origin = 'PEV_DT_ENTREGA'
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField14: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nr Nota Fiscal'
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_PEDIDO_ENTREGARDateField3: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Faturamento'
      FieldName = 'PEV_DT_FATURAMENTO'
      Origin = 'PEV_DT_FATURAMENTO'
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField15: TIntegerField
      DisplayLabel = 'Caixa'
      FieldName = 'PEV_CAIXA'
      Origin = 'PEV_CAIXA'
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField16: TIntegerField
      DisplayLabel = 'Carga'
      FieldName = 'PEV_CARGA'
      Origin = 'PEV_CARGA'
    end
    object fdqryLISTA_PEDIDO_ENTREGARDateField4: TDateField
      DisplayLabel = 'Dt. Cancelamento'
      FieldName = 'PEV_DT_CANCELAMENTO'
      Origin = 'PEV_DT_CANCELAMENTO'
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField10: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Regi'#227'o'
      FieldName = 'REG_DESCRICAO'
      Origin = 'REG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField11: TStringField
      DisplayLabel = 'Tipo de Acr'#233'scimo'
      FieldName = 'PEV_TIPO_ACRESCIMO'
      Origin = 'PEV_TIPO_ACRESCIMO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField6: TBCDField
      DisplayLabel = 'Acr'#233'scimo'
      FieldName = 'PEV_ACRESCIMO'
      Origin = 'PEV_ACRESCIMO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField7: TBCDField
      DisplayLabel = 'Saldo Flex'
      FieldName = 'PEV_SALDO_FLEX'
      Origin = 'PEV_SALDO_FLEX'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField8: TBCDField
      DisplayLabel = 'Desp. Acess'#243'ria'
      FieldName = 'PEV_DESP_ACESSORIA'
      Origin = 'PEV_DESP_ACESSORIA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField12: TStringField
      DisplayLabel = 'Tipo Tela'
      FieldName = 'PEV_TIPO_TELA'
      Origin = 'PEV_TIPO_TELA'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField18: TIntegerField
      DisplayLabel = 'Pedido Unificado'
      FieldName = 'PEV_PEDIDO_UNIFICADO'
      Origin = 'PEV_PEDIDO_UNIFICADO'
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField13: TStringField
      DisplayLabel = 'Pedidos Vendedor'
      FieldName = 'PEV_PEDIDOS_VENDEDOR'
      Origin = 'PEV_PEDIDOS_VENDEDOR'
      Size = 200
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField14: TStringField
      DisplayLabel = 'Pedidos Cliente'
      FieldName = 'PEV_PEDIDOS_CLIENTE'
      Origin = 'PEV_PEDIDOS_CLIENTE'
      Size = 200
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField9: TBCDField
      DisplayLabel = 'Valor Adicionais'
      FieldName = 'PEV_VALOR_COMPL_ADD'
      Origin = 'PEV_VALOR_COMPL_ADD'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField10: TBCDField
      DisplayLabel = 'Valor Retiradas'
      FieldName = 'PEV_VALOR_COMPL_RET'
      Origin = 'PEV_VALOR_COMPL_RET'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField11: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o Sup'
      FieldName = 'PEV_VALOR_COMISSAO_SUPERVISOR'
      Origin = 'PEV_VALOR_COMISSAO_SUPERVISOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField12: TBCDField
      DisplayLabel = 'Comiss'#227'o Supervisor'
      FieldName = 'PEV_COMISSAO_SUPERVISOR'
      Origin = 'PEV_COMISSAO_SUPERVISOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField19: TIntegerField
      DisplayLabel = 'Supervisor'
      FieldName = 'PEV_SUPERVISOR'
      Origin = 'PEV_SUPERVISOR'
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField20: TIntegerField
      DisplayLabel = 'Fechamento'
      FieldName = 'PEV_FECHAMENTO'
      Origin = 'PEV_FECHAMENTO'
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField15: TStringField
      DisplayLabel = 'Substituiu NF'
      FieldName = 'PEV_SUBST_NF'
      Origin = 'PEV_SUBST_NF'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField16: TStringField
      DisplayLabel = 'Tributa ICMS'
      FieldName = 'PEV_TRIBUTA_ICMS'
      Origin = 'PEV_TRIBUTA_ICMS'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField17: TStringField
      DisplayLabel = 'Tributa IPI'
      FieldName = 'PEV_TRIBUTA_IPI'
      Origin = 'PEV_TRIBUTA_IPI'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField18: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status NF'
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField21: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Forma de Emiss'#227'o'
      FieldName = 'NFE_FORMA_EMISSAO'
      Origin = 'NFE_FORMA_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField22: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Retorno'
      FieldName = 'NFE_COD_RETORNO'
      Origin = 'NFE_COD_RETORNO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField19: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Mensagem Retorno'
      FieldName = 'NFE_MSG_RETORNO'
      Origin = 'NFE_MSG_RETORNO'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField20: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Modelo'
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField23: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'S'#233'rie'
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField24: TIntegerField
      DisplayLabel = 'Lote Produ'#231#227'o'
      FieldName = 'PEV_LOTE_PRODUCAO'
      Origin = 'PEV_LOTE_PRODUCAO'
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField25: TIntegerField
      DisplayLabel = 'Classifica'#231#227'o'
      FieldName = 'PEV_CLASSIFICACAO'
      Origin = 'PEV_CLASSIFICACAO'
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField21: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Classifica'#231#227'o'
      FieldName = 'CLA_DESCRICAO'
      Origin = 'CLA_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField13: TBCDField
      DisplayLabel = 'Valor Descarte'
      FieldName = 'PEV_VALOR_DESCARTE'
      Origin = 'PEV_VALOR_DESCARTE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField22: TStringField
      AutoGenerateValue = arDefault
      ConstraintErrorMessage = 'cliente.pes_rsocial_nome'
      DisplayLabel = 'Raz'#227'o Social / Nome do Cliente'
      FieldName = 'PES_RSOCIAL_NOME'
      Origin = 'PES_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField14: TBCDField
      FieldName = 'PEV_AJUSTE'
      Origin = 'PEV_AJUSTE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField15: TBCDField
      FieldName = 'PEV_COMISSAO'
      Origin = 'PEV_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField26: TIntegerField
      FieldName = 'PEV_TIPO_FRETE'
      Origin = 'PEV_TIPO_FRETE'
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField27: TIntegerField
      DisplayLabel = 'Transportador'
      FieldName = 'PEV_TRANSPORTADOR'
      Origin = 'PEV_TRANSPORTADOR'
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField28: TIntegerField
      FieldName = 'PEV_VEICULO'
      Origin = 'PEV_VEICULO'
    end
    object fdqryLISTA_PEDIDO_ENTREGARBlobField: TBlobField
      FieldName = 'PEV_MENSAGEM_ALERTA'
      Origin = 'PEV_MENSAGEM_ALERTA'
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField16: TBCDField
      FieldName = 'PEV_LIMITE_CREDITO'
      Origin = 'PEV_LIMITE_CREDITO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField17: TBCDField
      FieldName = 'PEV_LIMITE_DISPONIVEL'
      Origin = 'PEV_LIMITE_DISPONIVEL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField18: TBCDField
      FieldName = 'PEV_LIMITE_UTILIZADO'
      Origin = 'PEV_LIMITE_UTILIZADO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARDateField5: TDateField
      FieldName = 'PEV_DT_SAIDA'
      Origin = 'PEV_DT_SAIDA'
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField29: TIntegerField
      FieldName = 'PEV_VOLUME'
      Origin = 'PEV_VOLUME'
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField19: TBCDField
      FieldName = 'PEV_TOTAL_NOTA'
      Origin = 'PEV_TOTAL_NOTA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField30: TIntegerField
      FieldName = 'PEV_RECEPCAO_PEDIDO'
      Origin = 'PEV_RECEPCAO_PEDIDO'
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField20: TBCDField
      FieldName = 'PEV_VALOR_RECEBER_AVISTA'
      Origin = 'PEV_VALOR_RECEBER_AVISTA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField21: TBCDField
      FieldName = 'PEV_VALOR_RECEBER_APRAZO'
      Origin = 'PEV_VALOR_RECEBER_APRAZO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField22: TBCDField
      FieldName = 'PEV_VALOR_RECEBIDO_CHEQUE'
      Origin = 'PEV_VALOR_RECEBIDO_CHEQUE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField23: TBCDField
      FieldName = 'PEV_VALOR_TOTAL_RECEBIDO'
      Origin = 'PEV_VALOR_TOTAL_RECEBIDO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField24: TBCDField
      FieldName = 'PEV_VALOR_IMPOSTO'
      Origin = 'PEV_VALOR_IMPOSTO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField31: TIntegerField
      FieldName = 'PEV_TABELA_PRECO'
      Origin = 'PEV_TABELA_PRECO'
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField25: TBCDField
      FieldName = 'PEV_PESO_LIQUIDO'
      Origin = 'PEV_PESO_LIQUIDO'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField26: TBCDField
      FieldName = 'PEV_PESO_BRUTO'
      Origin = 'PEV_PESO_BRUTO'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField27: TBCDField
      FieldName = 'PEV_METRAGEM_CUBICA'
      Origin = 'PEV_METRAGEM_CUBICA'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField23: TStringField
      FieldName = 'PEV_ACRESC_DESC_NF'
      Origin = 'PEV_ACRESC_DESC_NF'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField24: TStringField
      FieldName = 'PEV_TIPO_DESCONTO'
      Origin = 'PEV_TIPO_DESCONTO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField28: TBCDField
      FieldName = 'PEV_DESCONTO'
      Origin = 'PEV_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField29: TBCDField
      FieldName = 'PEV_VALOR_DESC_RAT'
      Origin = 'PEV_VALOR_DESC_RAT'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField25: TStringField
      FieldName = 'PEV_PLACA'
      Origin = 'PEV_PLACA'
      Size = 8
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField26: TStringField
      FieldName = 'PEV_PLACA_UF'
      Origin = 'PEV_PLACA_UF'
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField27: TStringField
      FieldName = 'PEV_DESTACAR_TRANSP'
      Origin = 'PEV_DESTACAR_TRANSP'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField32: TIntegerField
      FieldName = 'PEV_CARGA_ORDEM'
      Origin = 'PEV_CARGA_ORDEM'
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField29: TStringField
      FieldName = 'PEV_SEL_IMPRESSAO'
      Origin = 'PEV_SEL_IMPRESSAO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField33: TIntegerField
      FieldName = 'PEV_ORDEM_SERVICO'
      Origin = 'PEV_ORDEM_SERVICO'
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField34: TIntegerField
      FieldName = 'PEV_USUARIO_LIBERACAO'
      Origin = 'PEV_USUARIO_LIBERACAO'
    end
    object fdqryLISTA_PEDIDO_ENTREGARSQLTimeStampField2: TSQLTimeStampField
      FieldName = 'PEV_DT_LIBERACAO'
      Origin = 'PEV_DT_LIBERACAO'
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField35: TIntegerField
      FieldName = 'PEV_SENHA_LIBERACAO'
      Origin = 'PEV_SENHA_LIBERACAO'
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField30: TBCDField
      FieldName = 'PEV_VALOR_CUSTO_MEDIO'
      Origin = 'PEV_VALOR_CUSTO_MEDIO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField30: TStringField
      FieldName = 'PEV_RNTRC'
      Origin = 'PEV_RNTRC'
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField31: TStringField
      FieldName = 'PEV_PRECO_VENDA_CUSTO'
      Origin = 'PEV_PRECO_VENDA_CUSTO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField32: TStringField
      FieldName = 'PEV_TIPO_FORMA_PAGTO'
      Origin = 'PEV_TIPO_FORMA_PAGTO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField31: TBCDField
      FieldName = 'PEV_FORMA_PAGTO_DESC_ACRES'
      Origin = 'PEV_FORMA_PAGTO_DESC_ACRES'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField32: TBCDField
      FieldName = 'PEV_VALOR_TOTAL_RECEBER'
      Origin = 'PEV_VALOR_TOTAL_RECEBER'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField33: TBCDField
      FieldName = 'PEV_VALOR_TOTAL_PARCELADO'
      Origin = 'PEV_VALOR_TOTAL_PARCELADO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField34: TBCDField
      FieldName = 'PEV_VALOR_DIFERENCA'
      Origin = 'PEV_VALOR_DIFERENCA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField33: TStringField
      FieldName = 'PEV_TIPO_TABELA_PRECO'
      Origin = 'PEV_TIPO_TABELA_PRECO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARBCDField35: TBCDField
      FieldName = 'PEV_TABELA_DESC_ACRES'
      Origin = 'PEV_TABELA_DESC_ACRES'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField34: TStringField
      FieldName = 'PEV_GERA_FINANCEIRO'
      Origin = 'PEV_GERA_FINANCEIRO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField36: TIntegerField
      FieldName = 'PEV_PLANO_CONTAS'
      Origin = 'PEV_PLANO_CONTAS'
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField35: TStringField
      FieldName = 'PEV_ALTERAR_VOLUME'
      Origin = 'PEV_ALTERAR_VOLUME'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARBlobField2: TBlobField
      FieldName = 'PEV_OBS_NOTA'
      Origin = 'PEV_OBS_NOTA'
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField37: TIntegerField
      FieldName = 'PEV_REDESPACHO'
      Origin = 'PEV_REDESPACHO'
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField38: TIntegerField
      FieldName = 'PEV_TIPO_FRETE_RED'
      Origin = 'PEV_TIPO_FRETE_RED'
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField39: TIntegerField
      FieldName = 'PEV_ENDERECO_ENTREGA'
      Origin = 'PEV_ENDERECO_ENTREGA'
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField40: TIntegerField
      FieldName = 'PEV_NR_PARCELAS'
      Origin = 'PEV_NR_PARCELAS'
    end
    object fdqryLISTA_PEDIDO_ENTREGARIntegerField41: TIntegerField
      FieldName = 'PEV_IND_PRESENCA'
      Origin = 'PEV_IND_PRESENCA'
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField36: TStringField
      FieldName = 'PEV_EMAIL_NF'
      Origin = 'PEV_EMAIL_NF'
      Size = 100
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField37: TStringField
      FieldName = 'PEV_MOV_ESTOQUE'
      Origin = 'PEV_MOV_ESTOQUE'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField38: TStringField
      FieldName = 'PEV_TIPO_TROCO'
      Origin = 'PEV_TIPO_TROCO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField39: TStringField
      FieldName = 'PEV_GERAR_OP'
      Origin = 'PEV_GERAR_OP'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField40: TStringField
      DisplayLabel = 'Nome Cliente n'#227'o registrado'
      FieldName = 'PEV_NOME'
      Origin = 'PEV_NOME'
      Size = 100
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField41: TStringField
      DisplayLabel = 'CPF/CPNJ N'#227'o Registrado'
      FieldName = 'PEV_CPF_CNPJ'
      Origin = 'PEV_CPF_CNPJ'
      Size = 14
    end
    object fdqryLISTA_PEDIDO_ENTREGARSQLTimeStampField3: TSQLTimeStampField
      DisplayLabel = 'Hora atendimento'
      FieldName = 'PEV_DT_HR_ATEDIMENTO'
      Origin = 'PEV_DT_HR_ATEDIMENTO'
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField42: TStringField
      DisplayLabel = 'Delivery'
      FieldName = 'PEV_DELIVERY'
      Origin = 'PEV_DELIVERY'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField43: TStringField
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'PEV_STATUS_DELIVERY'
      Origin = 'PEV_STATUS_DELIVERY'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARSQLTimeStampField4: TSQLTimeStampField
      DisplayLabel = 'Data e hora pronto'
      FieldName = 'PEV_DT_HR_PRONTO'
      Origin = 'PEV_DT_HR_PRONTO'
    end
    object fdqryLISTA_PEDIDO_ENTREGARSQLTimeStampField5: TSQLTimeStampField
      DisplayLabel = 'Data e hora entrega'
      FieldName = 'PEV_DT_HR_ENTREGA'
      Origin = 'PEV_DT_HR_ENTREGA'
    end
    object fdqryLISTA_PEDIDO_ENTREGARSQLTimeStampField6: TSQLTimeStampField
      DisplayLabel = 'Data e hora entregue'
      FieldName = 'PEV_DT_HR_ENTREGUE'
      Origin = 'PEV_DT_HR_ENTREGUE'
    end
    object fdqryLISTA_PEDIDO_ENTREGARSQLTimeStampField7: TSQLTimeStampField
      DisplayLabel = 'Data e hora finalizado'
      FieldName = 'PEV_DT_HR_FINALIZADO'
      Origin = 'PEV_DT_HR_FINALIZADO'
    end
    object fdqryLISTA_PEDIDO_ENTREGARStringField44: TStringField
      DisplayLabel = 'Tipo entrega'
      FieldName = 'PEV_TIPO_ENTREGA'
      Origin = 'PEV_TIPO_ENTREGA'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARTRANSP_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Transportador'
      FieldName = 'TRANSP_NOME'
      Origin = 'PES_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_SELECIONADO: TStringField
      FieldName = 'PEV_SELECIONADO'
      Origin = 'PEV_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_CLIENTE_NAO_REG: TStringField
      FieldName = 'PEV_CLIENTE_NAO_REG'
      Origin = 'PEV_CLIENTE_NAO_REG'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_VENDEDOR_ATIVO: TIntegerField
      FieldName = 'PEV_VENDEDOR_ATIVO'
      Origin = 'PEV_VENDEDOR_ATIVO'
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_COMPRADOR: TIntegerField
      FieldName = 'PEV_COMPRADOR'
      Origin = 'PEV_COMPRADOR'
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_MOTIVO_CANCELAMENTO: TIntegerField
      FieldName = 'PEV_MOTIVO_CANCELAMENTO'
      Origin = 'PEV_MOTIVO_CANCELAMENTO'
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_DESCRICAO_CANCELAMENTO: TStringField
      FieldName = 'PEV_DESCRICAO_CANCELAMENTO'
      Origin = 'PEV_DESCRICAO_CANCELAMENTO'
      Size = 100
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_VALOR_TX_SERV: TBCDField
      DisplayLabel = 'Valor Tx. Servi'#231'o'
      FieldName = 'PEV_VALOR_TX_SERV'
      Origin = 'PEV_VALOR_TX_SERV'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_TIPO_VALOR_SERV: TStringField
      DisplayLabel = 'Tipo Servi'#231'o'
      FieldName = 'PEV_TIPO_VALOR_SERV'
      Origin = 'PEV_TIPO_VALOR_SERV'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_TOTAL_TX_SERV: TBCDField
      DisplayLabel = 'Total Servi'#231'o'
      FieldName = 'PEV_TOTAL_TX_SERV'
      Origin = 'PEV_TOTAL_TX_SERV'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_DESPESAS_FRETE: TBCDField
      DisplayLabel = 'Despesas Frete'
      FieldName = 'PEV_DESPESAS_FRETE'
      Origin = 'PEV_DESPESAS_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_VALOR_DESP_FRETE: TBCDField
      DisplayLabel = 'Valor Frete'
      FieldName = 'PEV_VALOR_DESP_FRETE'
      Origin = 'PEV_VALOR_DESP_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_BORDERO_COMISSAO: TIntegerField
      FieldName = 'PEV_BORDERO_COMISSAO'
      Origin = 'PEV_BORDERO_COMISSAO'
    end
    object fdqryLISTA_PEDIDO_ENTREGARESP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Forma Pagamento App'
      FieldName = 'ESP_DESCRICAO'
      Origin = 'ESP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_CAMINHO_JSON: TStringField
      FieldName = 'PEV_CAMINHO_JSON'
      Origin = 'PEV_CAMINHO_JSON'
      Size = 255
    end
    object fdqryLISTA_PEDIDO_ENTREGARPES_EMAIL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PES_EMAIL'
      Origin = 'PES_EMAIL'
      ProviderFlags = []
      ReadOnly = True
      Size = 1000
    end
    object fdqryLISTA_PEDIDO_ENTREGARCOMP_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'COMP_RSOCIAL_NOME'
      Origin = 'PES_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_DT_HR_ATEDIMENTO_1: TSQLTimeStampField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_DT_HR_ATEDIMENTO_1'
      Origin = 'PEV_DT_HR_ATEDIMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PEDIDO_ENTREGARMSA_CODIGO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'MSA_CODIGO'
      Origin = 'MSA_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_CONSIGNADO: TIntegerField
      FieldName = 'PEV_CONSIGNADO'
      Origin = 'PEV_CONSIGNADO'
    end
    object fdqryLISTA_PEDIDO_ENTREGARTBP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Tabela Pre'#231'o'
      FieldName = 'TBP_DESCRICAO'
      Origin = 'TBP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_TIPO_CANCELAMENTO: TStringField
      FieldName = 'PEV_TIPO_CANCELAMENTO'
      Origin = 'PEV_TIPO_CANCELAMENTO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_NUMERACAO: TStringField
      FieldName = 'PEV_NUMERACAO'
      Origin = 'PEV_NUMERACAO'
      Size = 60
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_ESPECIE: TStringField
      FieldName = 'PEV_ESPECIE'
      Origin = 'PEV_ESPECIE'
      Size = 60
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_MARCA: TStringField
      FieldName = 'PEV_MARCA'
      Origin = 'PEV_MARCA'
      Size = 60
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_LOCAL_ESTOQUE: TIntegerField
      FieldName = 'PEV_LOCAL_ESTOQUE'
      Origin = 'PEV_LOCAL_ESTOQUE'
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_HOSPEDAGEM: TIntegerField
      FieldName = 'PEV_HOSPEDAGEM'
      Origin = 'PEV_HOSPEDAGEM'
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_QTDE_PESSOAS: TIntegerField
      FieldName = 'PEV_QTDE_PESSOAS'
      Origin = 'PEV_QTDE_PESSOAS'
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_VALOR_PESSOA: TBCDField
      FieldName = 'PEV_VALOR_PESSOA'
      Origin = 'PEV_VALOR_PESSOA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_DURACAO_PEDIDO: TIntegerField
      FieldName = 'PEV_DURACAO_PEDIDO'
      Origin = 'PEV_DURACAO_PEDIDO'
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_TURNO: TIntegerField
      FieldName = 'PEV_TURNO'
      Origin = 'PEV_TURNO'
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_VALOR_MAXIMO: TBCDField
      FieldName = 'PEV_VALOR_MAXIMO'
      Origin = 'PEV_VALOR_MAXIMO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_MAX_ITENS: TIntegerField
      FieldName = 'PEV_MAX_ITENS'
      Origin = 'PEV_MAX_ITENS'
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_TIPO_BLOQUEIO: TStringField
      FieldName = 'PEV_TIPO_BLOQUEIO'
      Origin = 'PEV_TIPO_BLOQUEIO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_BALCAO: TStringField
      FieldName = 'PEV_BALCAO'
      Origin = 'PEV_BALCAO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_ABERTO: TStringField
      FieldName = 'PEV_ABERTO'
      Origin = 'PEV_ABERTO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_IFOOD: TStringField
      FieldName = 'PEV_IFOOD'
      Origin = 'PEV_IFOOD'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARPFD_ID: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PFD_ID'
      Origin = 'PFD_ID'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_ENTREGARPFD_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PFD_EMPRESA'
      Origin = 'PFD_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PEDIDO_ENTREGARPFD_CODE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PFD_CODE'
      Origin = 'PFD_CODE'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_PEDIDO_ENTREGARPFD_CORRELATIORID: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo IFood'
      FieldName = 'PFD_CORRELATIORID'
      Origin = 'PFD_CORRELATIORID'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_ENTREGARPFD_CREATEDAT: TSQLTimeStampField
      AutoGenerateValue = arDefault
      FieldName = 'PFD_CREATEDAT'
      Origin = 'PFD_CREATEDAT'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PEDIDO_ENTREGARPFD_METADATA: TBlobField
      AutoGenerateValue = arDefault
      FieldName = 'PFD_METADATA'
      Origin = 'PFD_METADATA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PEDIDO_ENTREGARPFD_PEDIDO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PFD_PEDIDO'
      Origin = 'PFD_PEDIDO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PEDIDO_ENTREGARPFD_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Situa'#231#227'o IFood'
      FieldName = 'PFD_STATUS'
      Origin = 'PFD_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_EMP_TRANSF: TIntegerField
      FieldName = 'PEV_EMP_TRANSF'
      Origin = 'PEV_EMP_TRANSF'
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_ID_EMP_TRANSF: TIntegerField
      FieldName = 'PEV_ID_EMP_TRANSF'
      Origin = 'PEV_ID_EMP_TRANSF'
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_ALTERAR_TABELA: TStringField
      FieldName = 'PEV_ALTERAR_TABELA'
      Origin = 'PEV_ALTERAR_TABELA'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_VALOR_IPI: TBCDField
      FieldName = 'PEV_VALOR_IPI'
      Origin = 'PEV_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_VALOR_ST: TBCDField
      FieldName = 'PEV_VALOR_ST'
      Origin = 'PEV_VALOR_ST'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_TIPO_COVER: TStringField
      FieldName = 'PEV_TIPO_COVER'
      Origin = 'PEV_TIPO_COVER'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_VALOR_COVER: TBCDField
      FieldName = 'PEV_VALOR_COVER'
      Origin = 'PEV_VALOR_COVER'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_TOTAL_COVER: TBCDField
      FieldName = 'PEV_TOTAL_COVER'
      Origin = 'PEV_TOTAL_COVER'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_INGRESSO: TIntegerField
      FieldName = 'PEV_INGRESSO'
      Origin = 'PEV_INGRESSO'
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_CALCULAR_IMPOSTO: TStringField
      FieldName = 'PEV_CALCULAR_IMPOSTO'
      Origin = 'PEV_CALCULAR_IMPOSTO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_VALOR_PEDIDO: TBCDField
      FieldName = 'PEV_VALOR_PEDIDO'
      Origin = 'PEV_VALOR_PEDIDO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_PEDIDO_ENTREGA: TIntegerField
      FieldName = 'PEV_PEDIDO_ENTREGA'
      Origin = 'PEV_PEDIDO_ENTREGA'
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_STATUS_ENTREGA: TStringField
      FieldName = 'PEV_STATUS_ENTREGA'
      Origin = 'PEV_STATUS_ENTREGA'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_DT_BASE_FIN: TDateField
      FieldName = 'PEV_DT_BASE_FIN'
      Origin = 'PEV_DT_BASE_FIN'
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_ENTREGA_FUTURA: TStringField
      FieldName = 'PEV_ENTREGA_FUTURA'
      Origin = 'PEV_ENTREGA_FUTURA'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_HR_ENTREGA: TTimeField
      FieldName = 'PEV_HR_ENTREGA'
      Origin = 'PEV_HR_ENTREGA'
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_TABELA_NF: TIntegerField
      FieldName = 'PEV_TABELA_NF'
      Origin = 'PEV_TABELA_NF'
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_INGRESSO_COMANDA: TStringField
      FieldName = 'PEV_INGRESSO_COMANDA'
      Origin = 'PEV_INGRESSO_COMANDA'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_LATITUDE: TFMTBCDField
      FieldName = 'PEV_LATITUDE'
      Origin = 'PEV_LATITUDE'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_LONGITUDE: TFMTBCDField
      FieldName = 'PEV_LONGITUDE'
      Origin = 'PEV_LONGITUDE'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_LOCALIZACAO: TStringField
      FieldName = 'PEV_LOCALIZACAO'
      Origin = 'PEV_LOCALIZACAO'
      Size = 500
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_ICMS_DESON_TOTAL: TStringField
      FieldName = 'PEV_ICMS_DESON_TOTAL'
      Origin = 'PEV_ICMS_DESON_TOTAL'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_VALOR_ICMS_DESON: TBCDField
      FieldName = 'PEV_VALOR_ICMS_DESON'
      Origin = 'PEV_VALOR_ICMS_DESON'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_FOTO_CLIENTE: TIntegerField
      FieldName = 'PEV_FOTO_CLIENTE'
      Origin = 'PEV_FOTO_CLIENTE'
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_TIPO_PAGTO_CAIXA: TIntegerField
      FieldName = 'PEV_TIPO_PAGTO_CAIXA'
      Origin = 'PEV_TIPO_PAGTO_CAIXA'
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_PEDIDO_VINCULADO: TIntegerField
      FieldName = 'PEV_PEDIDO_VINCULADO'
      Origin = 'PEV_PEDIDO_VINCULADO'
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_GUID: TStringField
      FieldName = 'PEV_GUID'
      Origin = 'PEV_GUID'
      Size = 50
    end
    object fdqryLISTA_PEDIDO_ENTREGARPEV_DT_VENCIMENTO_ORCAMENTO: TDateField
      FieldName = 'PEV_DT_VENCIMENTO_ORCAMENTO'
      Origin = 'PEV_DT_VENCIMENTO_ORCAMENTO'
    end
    object fdqryLISTA_PEDIDO_ENTREGARPFD_ORDER_TIMING: TStringField
      DisplayLabel = 'Momento'
      FieldName = 'PFD_ORDER_TIMING'
      Origin = 'PFD_ORDER_TIMING'
    end
    object fdqryLISTA_PEDIDO_ENTREGARPFD_ORDER_TYPE: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'PFD_ORDER_TYPE'
      Origin = 'PFD_ORDER_TYPE'
    end
    object fdqryLISTA_PEDIDO_ENTREGARPFD_QTDE_PEDIDOS: TIntegerField
      DisplayLabel = 'Qtde Pedidos'
      FieldName = 'PFD_QTDE_PEDIDOS'
      Origin = 'PFD_QTDE_PEDIDOS'
    end
    object fdqryLISTA_PEDIDO_ENTREGARPFD_DESC_IFOOD: TBCDField
      DisplayLabel = 'Desconto IFOOD'
      FieldName = 'PFD_DESC_IFOOD'
      Origin = 'PFD_DESC_IFOOD'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARPFD_DESC_LOJA: TBCDField
      DisplayLabel = 'Desconto Loja'
      FieldName = 'PFD_DESC_LOJA'
      Origin = 'PFD_DESC_LOJA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_ENTREGARPFD_INICIO_AGEND: TSQLTimeStampField
      DisplayLabel = 'In'#237'cio agendamento'
      FieldName = 'PFD_INICIO_AGEND'
      Origin = 'PFD_INICIO_AGEND'
    end
    object fdqryLISTA_PEDIDO_ENTREGARPFD_FIM_AGEND: TSQLTimeStampField
      DisplayLabel = 'Fim Agendamento'
      FieldName = 'PFD_FIM_AGEND'
      Origin = 'PFD_FIM_AGEND'
    end
    object fdqryLISTA_PEDIDO_ENTREGARPFD_DISPLAY_ID: TStringField
      DisplayLabel = 'C'#243'digo IFood'
      FieldName = 'PFD_DISPLAY_ID'
      Origin = 'PFD_DISPLAY_ID'
    end
  end
  object dsLISTA_PEDIDO_ENTREGAR: TDataSource
    DataSet = fdqryLISTA_PEDIDO_ENTREGAR
    Left = 568
    Top = 184
  end
  object fdmtbDELIVERY: TFDMemTable
    FieldOptions.UpdatePersistent = True
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 561
    Top = 247
    object fdmtbDELIVERYPEV_TRANSPORTADOR: TIntegerField
      DisplayLabel = 'Transportador'
      FieldName = 'PEV_TRANSPORTADOR'
      Origin = 'PEV_TRANSPORTADOR'
    end
    object fdmtbDELIVERYPEV_DT_HR_ATEDIMENTO: TSQLTimeStampField
      DisplayLabel = 'Hora atendimento'
      FieldName = 'PEV_DT_HR_ATEDIMENTO'
      Origin = 'PEV_DT_HR_ATEDIMENTO'
    end
    object fdmtbDELIVERYPEV_DELIVERY: TStringField
      DisplayLabel = 'Delivery'
      FieldName = 'PEV_DELIVERY'
      Origin = 'PEV_DELIVERY'
      Size = 1
    end
    object fdmtbDELIVERYPEV_STATUS_DELIVERY: TStringField
      DisplayLabel = 'Status Delivery'
      FieldName = 'PEV_STATUS_DELIVERY'
      Origin = 'PEV_STATUS_DELIVERY'
      Size = 1
    end
    object fdmtbDELIVERYPEV_IND_PRESENCA: TIntegerField
      DisplayLabel = 'Indica'#231#227'o presenca do comprador'
      FieldName = 'PEV_IND_PRESENCA'
      Origin = 'PEV_IND_PRESENCA'
    end
    object fdmtbDELIVERYPEV_TIPO_ENTREGA: TStringField
      DisplayLabel = 'Tipo entrega'
      FieldName = 'PEV_TIPO_ENTREGA'
      Origin = 'PEV_TIPO_ENTREGA'
      Size = 1
    end
  end
  object dsDELIVERY: TDataSource
    DataSet = fdmtbDELIVERY
    Left = 561
    Top = 295
  end
  object fdqryTB_MESA_CONF: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_mesa_conf.*'
      'from tb_mesa_conf'
      'where'
      '  (tb_mesa_conf.msc_empresa = :msc_empresa)')
    Left = 560
    Top = 352
    ParamData = <
      item
        Name = 'MSC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_MESA_CONFMSC_EMPRESA: TIntegerField
      FieldName = 'MSC_EMPRESA'
      Origin = 'MSC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_MESA_CONFMSC_COLUNAS: TIntegerField
      DisplayLabel = 'Colunas'
      FieldName = 'MSC_COLUNAS'
      Origin = 'MSC_COLUNAS'
    end
    object fdqryTB_MESA_CONFMSC_LINHAS: TIntegerField
      DisplayLabel = 'Linhas'
      FieldName = 'MSC_LINHAS'
      Origin = 'MSC_LINHAS'
    end
    object fdqryTB_MESA_CONFMSC_IMG_MESA_VAZIA: TBlobField
      DisplayLabel = 'Imagem Mesa Vazia'
      FieldName = 'MSC_IMG_MESA_VAZIA'
      Origin = 'MSC_IMG_MESA_VAZIA'
    end
    object fdqryTB_MESA_CONFMSC_IMG_MESA_OCUP: TBlobField
      DisplayLabel = 'Imagem Mesa Ocupada'
      FieldName = 'MSC_IMG_MESA_OCUP'
      Origin = 'MSC_IMG_MESA_OCUP'
    end
    object fdqryTB_MESA_CONFMSC_VARIAS_VENDAS_MESA: TStringField
      DisplayLabel = 'V'#225'rias Vendas por Mesa'
      FieldName = 'MSC_VARIAS_VENDAS_MESA'
      Origin = 'MSC_VARIAS_VENDAS_MESA'
      Size = 1
    end
    object fdqryTB_MESA_CONFMSC_USAR_COMANDA: TStringField
      DisplayLabel = 'Usar Comanda'
      FieldName = 'MSC_USAR_COMANDA'
      Origin = 'MSC_USAR_COMANDA'
      Size = 1
    end
    object fdqryTB_MESA_CONFMSC_USAR_MESA: TStringField
      DisplayLabel = 'Usar Mesa'
      FieldName = 'MSC_USAR_MESA'
      Origin = 'MSC_USAR_MESA'
      Size = 1
    end
    object fdqryTB_MESA_CONFMSC_USAR_DELIVERY: TStringField
      DisplayLabel = 'Usar Delivery'
      FieldName = 'MSC_USAR_DELIVERY'
      Origin = 'MSC_USAR_DELIVERY'
      Size = 1
    end
    object fdqryTB_MESA_CONFMSC_INFORMAR_VENDEDOR: TStringField
      DisplayLabel = 'Informar Vendedor'
      FieldName = 'MSC_INFORMAR_VENDEDOR'
      Origin = 'MSC_INFORMAR_VENDEDOR'
      Size = 1
    end
    object fdqryTB_MESA_CONFMSC_TEMPO_ATUALIZAR: TIntegerField
      DisplayLabel = 'Tempo pra Atualizar'
      FieldName = 'MSC_TEMPO_ATUALIZAR'
      Origin = 'MSC_TEMPO_ATUALIZAR'
    end
    object fdqryTB_MESA_CONFMSC_TEMPO_FECHAR_VENDA: TIntegerField
      DisplayLabel = 'Tempo fechar tela venda'
      FieldName = 'MSC_TEMPO_FECHAR_VENDA'
      Origin = 'MSC_TEMPO_FECHAR_VENDA'
    end
    object fdqryTB_MESA_CONFMSC_TEMPO_OCIOSO: TIntegerField
      DisplayLabel = 'Tempo Ocioso'
      FieldName = 'MSC_TEMPO_OCIOSO'
      Origin = 'MSC_TEMPO_OCIOSO'
    end
    object fdqryTB_MESA_CONFMSC_TEMPO_CRITICO: TIntegerField
      DisplayLabel = 'Tempo Cr'#237'tico'
      FieldName = 'MSC_TEMPO_CRITICO'
      Origin = 'MSC_TEMPO_CRITICO'
    end
    object fdqryTB_MESA_CONFMSC_TIPO_ENTREGA: TStringField
      DisplayLabel = 'Tipo Entrega Padr'#227'o'
      FieldName = 'MSC_TIPO_ENTREGA'
      Origin = 'MSC_TIPO_ENTREGA'
      Size = 1
    end
    object fdqryTB_MESA_CONFMSC_ENTREGADOR: TIntegerField
      DisplayLabel = 'Entregador Padr'#227'o'
      FieldName = 'MSC_ENTREGADOR'
      Origin = 'MSC_ENTREGADOR'
    end
    object fdqryTB_MESA_CONFMSC_IND_PRESENCA_ENT: TIntegerField
      DisplayLabel = 'Indica'#231#227'o Presen'#231'a Entregar'
      FieldName = 'MSC_IND_PRESENCA_ENT'
      Origin = 'MSC_IND_PRESENCA_ENT'
    end
    object fdqryTB_MESA_CONFMSC_ABRIR_CLIENTE_TEL: TStringField
      DisplayLabel = 'Buscar Cliente Telefone'
      FieldName = 'MSC_ABRIR_CLIENTE_TEL'
      Origin = 'MSC_ABRIR_CLIENTE_TEL'
      Size = 1
    end
    object fdqryTB_MESA_CONFMSC_IND_PRESENCA_REC: TIntegerField
      DisplayLabel = 'Indica'#231#227'o Presen'#231'a Recolher'
      FieldName = 'MSC_IND_PRESENCA_REC'
      Origin = 'MSC_IND_PRESENCA_REC'
    end
    object fdqryTB_MESA_CONFMSC_TIPO_ATENDIMENTO: TStringField
      DisplayLabel = 'Tipo Atendimento'
      FieldName = 'MSC_TIPO_ATENDIMENTO'
      Origin = 'MSC_TIPO_ATENDIMENTO'
      Size = 1
    end
    object fdqryTB_MESA_CONFMSC_VALOR_ATENDIMENTO: TBCDField
      DisplayLabel = 'Valor Atendimento'
      FieldName = 'MSC_VALOR_ATENDIMENTO'
      Origin = 'MSC_VALOR_ATENDIMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_MESA_CONFMSC_SERVICO_ADD: TIntegerField
      DisplayLabel = 'Servi'#231'o Adicional Padr'#227'o'
      FieldName = 'MSC_SERVICO_ADD'
      Origin = 'MSC_SERVICO_ADD'
    end
    object fdqryTB_MESA_CONFMSC_ESCONDER_PRODUTOS: TStringField
      DisplayLabel = 'Esconder Grupos e Produtos'
      FieldName = 'MSC_ESCONDER_PRODUTOS'
      Origin = 'MSC_ESCONDER_PRODUTOS'
      Size = 1
    end
    object fdqryTB_MESA_CONFMSC_WHATSAPP_ENTREGADOR: TStringField
      DisplayLabel = 'Enviar Whatsapp Entregador'
      FieldName = 'MSC_WHATSAPP_ENTREGADOR'
      Origin = 'MSC_WHATSAPP_ENTREGADOR'
      Size = 1
    end
    object fdqryTB_MESA_CONFMSC_VERIFICAR_LIGACOES: TStringField
      DisplayLabel = 'Verificar Liga'#231#245'es'
      FieldName = 'MSC_VERIFICAR_LIGACOES'
      Origin = 'MSC_VERIFICAR_LIGACOES'
      Size = 1
    end
    object fdqryTB_MESA_CONFMSC_WHATSAPP_CLIENTE: TStringField
      DisplayLabel = 'Enviar Whatsapp Cliente ENTREGAR'
      FieldName = 'MSC_WHATSAPP_CLIENTE'
      Origin = 'MSC_WHATSAPP_CLIENTE'
      Size = 1
    end
    object fdqryTB_MESA_CONFMSC_WHATSAPP_CLI_PRONTO: TStringField
      DisplayLabel = 'Enviar Whatsapp Cliente PRONTO'
      FieldName = 'MSC_WHATSAPP_CLI_PRONTO'
      Origin = 'MSC_WHATSAPP_CLI_PRONTO'
      Size = 1
    end
    object fdqryTB_MESA_CONFMSC_WHATSAPP_CLI_ENTREGUE: TStringField
      DisplayLabel = 'Enviar Whatsapp Cliente ENTREGUE'
      FieldName = 'MSC_WHATSAPP_CLI_ENTREGUE'
      Origin = 'MSC_WHATSAPP_CLI_ENTREGUE'
      Size = 1
    end
    object fdqryTB_MESA_CONFMSC_WHATSAPP_CLI_FINALIZADO: TStringField
      DisplayLabel = 'Enviar Whatsapp Cliente FINALIZADO'
      FieldName = 'MSC_WHATSAPP_CLI_FINALIZADO'
      Origin = 'MSC_WHATSAPP_CLI_FINALIZADO'
      Size = 1
    end
    object fdqryTB_MESA_CONFMSC_TIPO_TX_ENTREGA: TStringField
      DisplayLabel = 'Tipo Taxa Entrega'
      FieldName = 'MSC_TIPO_TX_ENTREGA'
      Origin = 'MSC_TIPO_TX_ENTREGA'
      Size = 1
    end
    object fdqryTB_MESA_CONFMSC_TX_ENTREGA: TBCDField
      FieldName = 'MSC_TX_ENTREGA'
      Origin = 'MSC_TX_ENTREGA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_MESA_CONFMSC_ORDENAR: TStringField
      DisplayLabel = 'Ordenar'
      FieldName = 'MSC_ORDENAR'
      Origin = 'MSC_ORDENAR'
      Size = 1
    end
    object fdqryTB_MESA_CONFMSC_TURNOS: TStringField
      DisplayLabel = 'Utilizar Turnos'
      FieldName = 'MSC_TURNOS'
      Origin = 'MSC_TURNOS'
      Size = 1
    end
    object fdqryTB_MESA_CONFMSC_SENHA_MESA: TStringField
      DisplayLabel = 'Senha trocar mesa/comanda'
      FieldName = 'MSC_SENHA_MESA'
      Origin = 'MSC_SENHA_MESA'
      Size = 1
    end
  end
  object dsTB_MESA_CONF: TDataSource
    DataSet = fdqryTB_MESA_CONF
    Left = 560
    Top = 400
  end
  object fdqryPEDIDO_IFOOD: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_pedido_ifood.*'
      'from tb_pedido_ifood'
      'where '
      '   ('
      '      (tb_pedido_ifood.pfd_empresa = :pfd_empresa)'
      '   and '
      '      (coalesce(tb_pedido_ifood.pfd_pedido, 0) = :pfd_pedido)'
      '   )')
    Left = 320
    Top = 384
    ParamData = <
      item
        Name = 'PFD_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PFD_PEDIDO'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryPEDIDO_IFOODPFD_ID: TStringField
      DisplayLabel = 'Id'
      FieldName = 'PFD_ID'
      Origin = 'PFD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 100
    end
    object fdqryPEDIDO_IFOODPFD_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'PFD_EMPRESA'
      Origin = 'PFD_EMPRESA'
    end
    object fdqryPEDIDO_IFOODPFD_CODE: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PFD_CODE'
      Origin = 'PFD_CODE'
      Size = 50
    end
    object fdqryPEDIDO_IFOODPFD_CORRELATIORID: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PFD_CORRELATIORID'
      Origin = 'PFD_CORRELATIORID'
      Size = 100
    end
    object fdqryPEDIDO_IFOODPFD_CREATEDAT: TSQLTimeStampField
      DisplayLabel = 'Data hora'
      FieldName = 'PFD_CREATEDAT'
      Origin = 'PFD_CREATEDAT'
    end
    object fdqryPEDIDO_IFOODPFD_METADATA: TBlobField
      DisplayLabel = 'Metadata'
      FieldName = 'PFD_METADATA'
      Origin = 'PFD_METADATA'
    end
    object fdqryPEDIDO_IFOODPFD_PEDIDO: TIntegerField
      DisplayLabel = 'Pedido'
      FieldName = 'PFD_PEDIDO'
      Origin = 'PFD_PEDIDO'
    end
  end
  object fdqryLISTA_PEDIDO_VENDA_ITEM: TFDQuery
    FieldOptions.AutoCreateMode = acCombineAlways
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPedidoVenda
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select'
      '    tb_pedido_venda_item.*,'
      
        '    ROW_NUMBER() OVER(ORDER BY tb_pedido_venda_item.pevi_sequenc' +
        'ia) AS SEQUENCIA,'
      
        '     iif((tb_pedido_venda_item.pevi_quantidade > 0), (tb_pedido_' +
        'venda_item.pevi_valor_total / tb_pedido_venda_item.pevi_quantida' +
        'de), 0) as total_unitario,'
      '    vendedor.pes_rsocial_nome as vdr_rsocial_nome,'
      '    vendedor.pes_fantasia_apelido as vdr_apelido ,'
      
        '    (tb_pedido_venda_item.pevi_peso_bruto * tb_pedido_venda_item' +
        '.pevi_quantidade) as peso_bruto_item,'
      
        '    (tb_pedido_venda_item.pevi_peso_liquido * tb_pedido_venda_it' +
        'em.pevi_quantidade) as peso_liquido_item,'
      
        '    (tb_pedido_venda_item.pevi_metragem * tb_pedido_venda_item.p' +
        'evi_quantidade) as metragem_item,'
      '    tb_produto.*,'
      '    tb_prod_marca.pmar_descricao,'
      '    tb_prod_grupo.pgru_descricao,'
      '   (select coalesce(sum(tb_produto_estoque.prde_estoque_nf), 0)'
      '        from tb_produto_estoque'
      '        where'
      
        '        tb_produto_estoque.prde_empresa = tb_pedido_venda_item.p' +
        'evi_empresa'
      '        and'
      
        '        tb_produto_estoque.prde_produto = tb_pedido_venda_item.p' +
        'evi_produto) as estoque_nf,'
      '    (select coalesce(sum(tb_produto_estoque.prde_estoque), 0)'
      '        from tb_produto_estoque'
      '        where'
      
        '        tb_produto_estoque.prde_empresa = tb_pedido_venda_item.p' +
        'evi_empresa'
      '        and'
      
        '        tb_produto_estoque.prde_produto = tb_pedido_venda_item.p' +
        'evi_produto ) as estoque_produto'
      'from tb_pedido_venda_item'
      
        '   left outer join tb_produto on (tb_pedido_venda_item.pevi_prod' +
        'uto = tb_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_marca = tb_p' +
        'rod_marca.pmar_id)'
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_p' +
        'rod_grupo.pgru_id)'
      
        '   left outer join tb_pessoa vendedor on (tb_pedido_venda_item.p' +
        'evi_vendedor = vendedor.pes_id)'
      'where'
      '  ('
      '      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)'
      '   and'
      
        '      (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_ven' +
        'da)'
      '   )'
      'order by tb_pedido_venda_item.pevi_dt_lancamento desc')
    Left = 320
    Top = 448
    ParamData = <
      item
        Name = 'PEVI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PEVI_PEDIDO_VENDA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SISTEMA: TStringField
      DisplayLabel = 'Sistema'
      FieldName = 'PEVI_SISTEMA'
      Origin = 'PEVI_SISTEMA'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'PEVI_EMPRESA'
      Origin = 'PEVI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA: TIntegerField
      DisplayLabel = 'Pedido de Venda'
      FieldName = 'PEVI_PEDIDO_VENDA'
      Origin = 'PEVI_PEDIDO_VENDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA: TIntegerField
      DisplayLabel = 'ID'
      FieldName = 'PEVI_SEQUENCIA'
      Origin = 'PEVI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PEVI_PRODUTO'
      Origin = 'PEVI_PRODUTO'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'PEVI_QUANTIDADE'
      Origin = 'PEVI_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_UN_VENDA: TStringField
      DisplayLabel = 'Unid.'
      DisplayWidth = 6
      FieldName = 'PEVI_UN_VENDA'
      Origin = 'PEVI_UN_VENDA'
      Size = 6
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'PEVI_VALOR_DESCONTO'
      Origin = 'PEVI_VALOR_DESCONTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_FRETE: TBCDField
      DisplayLabel = 'Valo Frete'
      FieldName = 'PEVI_VALOR_FRETE'
      Origin = 'PEVI_VALOR_FRETE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO: TFMTBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'PEVI_VALOR_UNITARIO'
      Origin = 'PEVI_VALOR_UNITARIO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'PEVI_VALOR_TOTAL'
      Origin = 'PEVI_VALOR_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCARTE: TBCDField
      DisplayLabel = 'Valor Descarte'
      FieldName = 'PEVI_VALOR_DESCARTE'
      Origin = 'PEVI_VALOR_DESCARTE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE: TFMTBCDField
      DisplayLabel = 'Qtde Mov. Estoque'
      FieldName = 'PEVI_QTDE_ESTOQUE'
      Origin = 'PEVI_QTDE_ESTOQUE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_FATOR_VOLUME: TStringField
      DisplayLabel = 'Fator Volume'
      FieldName = 'PEVI_FATOR_VOLUME'
      Origin = 'PEVI_FATOR_VOLUME'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VOLUME: TIntegerField
      DisplayLabel = 'Volume'
      FieldName = 'PEVI_VOLUME'
      Origin = 'PEVI_VOLUME'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VOLUME_ITEM: TIntegerField
      DisplayLabel = 'Volume Item'
      FieldName = 'PEVI_VOLUME_ITEM'
      Origin = 'PEVI_VOLUME_ITEM'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_GRADE: TIntegerField
      DisplayLabel = 'Grade'
      FieldName = 'PEVI_GRADE'
      Origin = 'PEVI_GRADE'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'PEVI_SUB_TOTAL'
      Origin = 'PEVI_SUB_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_COMISSAO: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'PEVI_VALOR_COMISSAO'
      Origin = 'PEVI_VALOR_COMISSAO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o do Item'
      FieldName = 'PEVI_DESCRICAO'
      Origin = 'PEVI_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'PEVI_DESCONTO'
      Origin = 'PEVI_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo'
      FieldName = 'PEVI_ACRESCIMO'
      Origin = 'PEVI_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_FRETE: TBCDField
      DisplayLabel = 'Frete(%)'
      FieldName = 'PEVI_FRETE'
      Origin = 'PEVI_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Valor Acr'#233'scimo'
      FieldName = 'PEVI_VALOR_ACRESCIMO'
      Origin = 'PEVI_VALOR_ACRESCIMO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_COMISSAO: TBCDField
      DisplayLabel = 'Comiss'#227'o(%)'
      FieldName = 'PEVI_COMISSAO'
      Origin = 'PEVI_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO: TStringField
      DisplayLabel = 'Fator Convers'#227'o'
      FieldName = 'PEVI_FATOR_CONVERSAO'
      Origin = 'PEVI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO: TBCDField
      DisplayLabel = 'Qtde Convers'#227'o'
      FieldName = 'PEVI_QTDE_CONVERSAO'
      Origin = 'PEVI_QTDE_CONVERSAO'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'PEVI_TIPO_PRODUTO'
      Origin = 'PEVI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'PEVI_SELECIONADO'
      Origin = 'PEVI_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_DESC_RATEADO: TBCDField
      DisplayLabel = 'Desc Rat'
      FieldName = 'PEVI_DESC_RATEADO'
      Origin = 'PEVI_DESC_RATEADO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_ACRESC_RATEADO: TBCDField
      DisplayLabel = 'Acr'#233's Rat'
      FieldName = 'PEVI_ACRESC_RATEADO'
      Origin = 'PEVI_ACRESC_RATEADO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPMAR_DESCRICAO: TStringField
      DisplayLabel = 'Marca'
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPGRU_DESCRICAO: TStringField
      DisplayLabel = 'Grupo'
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_DESP_ACESSORIA: TBCDField
      DisplayLabel = 'Despesa Acess'#243'ria'
      FieldName = 'PEVI_DESP_ACESSORIA'
      Origin = 'PEVI_DESP_ACESSORIA'
      DisplayFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_UNITARIO_FLEX: TBCDField
      DisplayLabel = 'Unit'#225'rio Flex'
      FieldName = 'PEVI_UNITARIO_FLEX'
      Origin = 'PEVI_UNITARIO_FLEX'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_TX_SERVICO: TBCDField
      DisplayLabel = 'Valor Taxa Servi'#231'o'
      FieldName = 'PEVI_VALOR_TX_SERVICO'
      Origin = 'PEVI_VALOR_TX_SERVICO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_TOTAL_FLEX: TBCDField
      DisplayLabel = 'Total Flex'
      FieldName = 'PEVI_TOTAL_FLEX'
      Origin = 'PEVI_TOTAL_FLEX'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SALDO_FLEX: TBCDField
      DisplayLabel = 'Saldo Flex'
      FieldName = 'PEVI_SALDO_FLEX'
      Origin = 'PEVI_SALDO_FLEX'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_CODIGO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRD_CODIGO'
      Origin = 'PRD_CODIGO'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_IMPOSTOS_NF: TBCDField
      DisplayLabel = 'Impostos NF'
      FieldName = 'PEVI_IMPOSTOS_NF'
      Origin = 'PEVI_IMPOSTOS_NF'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_COD_DIGITADO: TStringField
      DisplayLabel = 'C'#243'digo digitado'
      FieldName = 'PEVI_COD_DIGITADO'
      Origin = 'PEVI_COD_DIGITADO'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_ORIGEM_CODIGO: TStringField
      DisplayLabel = 'Origem C'#243'digo'
      FieldName = 'PEVI_ORIGEM_CODIGO'
      Origin = 'PEVI_ORIGEM_CODIGO'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_STATUS_VALOR: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PEVI_STATUS_VALOR'
      Origin = 'PEVI_STATUS_VALOR'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VOLUME_MANUAL: TStringField
      DisplayLabel = 'Alterar Volume'
      FieldName = 'PEVI_VOLUME_MANUAL'
      Origin = 'PEVI_VOLUME_MANUAL'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPESO_BRUTO_ITEM: TFMTBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'PESO_BRUTO_ITEM'
      Origin = 'PESO_BRUTO_ITEM'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPESO_LIQUIDO_ITEM: TFMTBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'PESO_LIQUIDO_ITEM'
      Origin = 'PESO_LIQUIDO_ITEM'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMMETRAGEM_ITEM: TFMTBCDField
      DisplayLabel = 'Mt. C'#250'bica'
      FieldName = 'METRAGEM_ITEM'
      Origin = 'METRAGEM_ITEM'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_VOLUME: TFMTBCDField
      DisplayLabel = 'Valor Volume'
      FieldName = 'PEVI_VALOR_VOLUME'
      Origin = 'PEVI_VALOR_VOLUME'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_APLICA_DESCONTO: TStringField
      DisplayLabel = 'Aplica Desconto'
      FieldName = 'PEVI_APLICA_DESCONTO'
      Origin = 'PEVI_APLICA_DESCONTO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO: TStringField
      DisplayLabel = 'Tipo Desconto'
      FieldName = 'PEVI_TIPO_DESCONTO'
      Origin = 'PEVI_TIPO_DESCONTO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO: TStringField
      DisplayLabel = 'Tipo Acr'#233'scimo'
      FieldName = 'PEVI_TIPO_ACRESCIMO'
      Origin = 'PEVI_TIPO_ACRESCIMO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO: TIntegerField
      DisplayLabel = 'Tabela Pre'#231'o'
      FieldName = 'PEVI_TABELA_PRECO'
      Origin = 'PEVI_TABELA_PRECO'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO_NF: TFMTBCDField
      DisplayLabel = 'Valor Unit'#225'rio NF'
      FieldName = 'PEVI_VALOR_UNITARIO_NF'
      Origin = 'PEVI_VALOR_UNITARIO_NF'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_TIPO_TABELA_PRECO: TStringField
      DisplayLabel = 'Tipo Tabela'
      FieldName = 'PEVI_TIPO_TABELA_PRECO'
      Origin = 'PEVI_TIPO_TABELA_PRECO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_TABELA_PRECO_DESC_ACRE: TBCDField
      DisplayLabel = 'Acresc/Desc Tabela'
      FieldName = 'PEVI_TABELA_PRECO_DESC_ACRE'
      Origin = 'PEVI_TABELA_PRECO_DESC_ACRE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_ICMS_DESON: TBCDField
      DisplayLabel = 'Valor ICMS Desonerado'
      FieldName = 'PEVI_VALOR_ICMS_DESON'
      Origin = 'PEVI_VALOR_ICMS_DESON'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_METRAGEM: TBCDField
      DisplayLabel = 'Mt.C'#250'bico'
      FieldName = 'PEVI_METRAGEM'
      Origin = 'PEVI_METRAGEM'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'PEVI_PESO_BRUTO'
      Origin = 'PEVI_PESO_BRUTO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'PEVI_PESO_LIQUIDO'
      Origin = 'PEVI_PESO_LIQUIDO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE_ENTREGUE: TFMTBCDField
      FieldName = 'PEVI_QUANTIDADE_ENTREGUE'
      Origin = 'PEVI_QUANTIDADE_ENTREGUE'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_OBSERVACAO: TStringField
      FieldName = 'PEVI_OBSERVACAO'
      Origin = 'PEVI_OBSERVACAO'
      Size = 2000
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL_NF: TBCDField
      DisplayLabel = 'Total Item NF'
      FieldName = 'PEVI_VALOR_TOTAL_NF'
      Origin = 'PEVI_VALOR_TOTAL_NF'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMESTOQUE_PRODUTO: TFMTBCDField
      DisplayLabel = 'Estoque Invent'#225'rio'
      FieldName = 'ESTOQUE_PRODUTO'
      Origin = 'ESTOQUE_PRODUTO'
      DisplayFormat = ',0.0000##'
      EditFormat = ',0.0000##'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMESTOQUE_NF: TFMTBCDField
      DisplayLabel = 'Estoque Cont'#225'bil'
      FieldName = 'ESTOQUE_NF'
      Origin = 'ESTOQUE_NF'
      DisplayFormat = ',0.0000##'
      EditFormat = ',0.0000##'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE_NF: TFMTBCDField
      DisplayLabel = 'Qtde Cont'#225'bil'
      FieldName = 'PEVI_QUANTIDADE_NF'
      Origin = 'PEVI_QUANTIDADE_NF'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'PEVI_DT_LANCAMENTO'
      Origin = 'PEVI_DT_LANCAMENTO'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_INFORMAR_TOTAL: TStringField
      DisplayLabel = 'Informar Total'
      FieldName = 'PEVI_INFORMAR_TOTAL'
      Origin = 'PEVI_INFORMAR_TOTAL'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_COMISSAO_SUPERVISOR: TBCDField
      FieldName = 'PEVI_COMISSAO_SUPERVISOR'
      Origin = 'PEVI_COMISSAO_SUPERVISOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_COMISSAO_SUPERVISOR: TBCDField
      FieldName = 'PEVI_VALOR_COMISSAO_SUPERVISOR'
      Origin = 'PEVI_VALOR_COMISSAO_SUPERVISOR'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PEDIDO_CLIENTE: TStringField
      DisplayLabel = 'Pedido do Cliente'
      FieldName = 'PEVI_PEDIDO_CLIENTE'
      Origin = 'PEVI_PEDIDO_CLIENTE'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDEDOR: TStringField
      DisplayLabel = 'Pedido do Vendedor'
      FieldName = 'PEVI_PEDIDO_VENDEDOR'
      Origin = 'PEVI_PEDIDO_VENDEDOR'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PEDIDO_ORIGEM: TIntegerField
      DisplayLabel = 'Pedido Origem'
      FieldName = 'PEVI_PEDIDO_ORIGEM'
      Origin = 'PEVI_PEDIDO_ORIGEM'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'PEVI_VENDEDOR'
      Origin = 'PEVI_VENDEDOR'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_STATUS_PREPARO: TStringField
      DisplayLabel = 'Status Preparo'
      FieldName = 'PEVI_STATUS_PREPARO'
      Origin = 'PEVI_STATUS_PREPARO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_IMPRESSO: TStringField
      DisplayLabel = 'Impresso'
      FieldName = 'PEVI_IMPRESSO'
      Origin = 'PEVI_IMPRESSO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_REFERENCIA: TStringField
      DisplayLabel = 'Refer'#234'ncia'
      FieldName = 'PRD_REFERENCIA'
      Origin = 'PRD_REFERENCIA'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMVDR_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Nome Vendedor'
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_MODO_PREPARO: TIntegerField
      DisplayLabel = 'Modo Preparo'
      FieldName = 'PEVI_MODO_PREPARO'
      Origin = 'PEVI_MODO_PREPARO'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PRODUTO_NF: TIntegerField
      DisplayLabel = 'Produto Cont'#225'bil'
      FieldName = 'PEVI_PRODUTO_NF'
      Origin = 'PEVI_PRODUTO_NF'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_UN_NF: TStringField
      DisplayLabel = 'Unid. Cont'#225'bil'
      FieldName = 'PEVI_UN_NF'
      Origin = 'PEVI_UN_NF'
      Size = 6
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_COMPL_ADD: TBCDField
      DisplayLabel = 'Valor Adicionais'
      FieldName = 'PEVI_VALOR_COMPL_ADD'
      Origin = 'PEVI_VALOR_COMPL_ADD'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_COMPL_RET: TBCDField
      DisplayLabel = 'Valor Retiradas'
      FieldName = 'PEVI_VALOR_COMPL_RET'
      Origin = 'PEVI_VALOR_COMPL_RET'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_RECENTE: TStringField
      DisplayLabel = 'Recente'
      FieldName = 'PEVI_RECENTE'
      Origin = 'PEVI_RECENTE'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMTOTAL_UNITARIO: TFMTBCDField
      DisplayLabel = 'Total por Unidade'
      FieldName = 'TOTAL_UNITARIO'
      Origin = 'TOTAL_UNITARIO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_ENTREGUE: TStringField
      DisplayLabel = 'Entregue'
      FieldName = 'PEVI_ENTREGUE'
      Origin = 'PEVI_ENTREGUE'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMVDR_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Apelido'
      FieldName = 'VDR_APELIDO'
      Origin = 'PES_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PEDIDO_CLIENTE_ITEM: TIntegerField
      DisplayLabel = 'Item Pedido Cliente'
      FieldName = 'PEVI_PEDIDO_CLIENTE_ITEM'
      Origin = 'PEVI_PEDIDO_CLIENTE_ITEM'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_KIT: TIntegerField
      FieldName = 'PEVI_KIT'
      Origin = 'PEVI_KIT'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SEQ_PED_COMPRA: TIntegerField
      FieldName = 'PEVI_SEQ_PED_COMPRA'
      Origin = 'PEVI_SEQ_PED_COMPRA'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_COD_PED_COMPRA: TStringField
      FieldName = 'PEVI_COD_PED_COMPRA'
      Origin = 'PEVI_COD_PED_COMPRA'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_DESC_PED_COMPRA: TStringField
      FieldName = 'PEVI_DESC_PED_COMPRA'
      Origin = 'PEVI_DESC_PED_COMPRA'
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_QTDE_PED_COMPRA: TFMTBCDField
      FieldName = 'PEVI_QTDE_PED_COMPRA'
      Origin = 'PEVI_QTDE_PED_COMPRA'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_UN_PED_COMPRA: TStringField
      FieldName = 'PEVI_UN_PED_COMPRA'
      Origin = 'PEVI_UN_PED_COMPRA'
      Size = 6
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_TURNO: TIntegerField
      FieldName = 'PEVI_TURNO'
      Origin = 'PEVI_TURNO'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_STATUS_FLEX: TStringField
      FieldName = 'PEVI_STATUS_FLEX'
      Origin = 'PEVI_STATUS_FLEX'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_IPI: TBCDField
      DisplayLabel = 'Valor IPI'
      FieldName = 'PEVI_VALOR_IPI'
      Origin = 'PEVI_VALOR_IPI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_ST: TBCDField
      DisplayLabel = 'Valor St'
      FieldName = 'PEVI_VALOR_ST'
      Origin = 'PEVI_VALOR_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_VALOR_COVER: TBCDField
      DisplayLabel = 'Valor Cover'
      FieldName = 'PEVI_VALOR_COVER'
      Origin = 'PEVI_VALOR_COVER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_GRUPO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_GRUPO'
      Origin = 'PRD_GRUPO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_SUBGRUPO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_SUBGRUPO'
      Origin = 'PRD_SUBGRUPO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_EMPRESA'
      Origin = 'PRD_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_MARCA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_MARCA'
      Origin = 'PRD_MARCA'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_UN_COMPRA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_UN_COMPRA'
      Origin = 'PRD_UN_COMPRA'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 6
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_PRECO_CUSTO: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_UN_VENDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 6
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_LUCRO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_LUCRO'
      Origin = 'PRD_LUCRO'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_PRECO_VENDA: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_FOTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_FOTO'
      Origin = 'PRD_FOTO'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 500
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_NCM: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_NCM'
      Origin = 'PRD_NCM'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 10
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_LIGACAO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_LIGACAO'
      Origin = 'PRD_LIGACAO'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_PESO_LIQUIDO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PESO_LIQUIDO'
      Origin = 'PRD_PESO_LIQUIDO'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_PESO_BRUTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PESO_BRUTO'
      Origin = 'PRD_PESO_BRUTO'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_CONTROLA_ESTOQUE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_CONTROLA_ESTOQUE'
      Origin = 'PRD_CONTROLA_ESTOQUE'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_ESTOQUE_MINIMO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_ESTOQUE_MINIMO'
      Origin = 'PRD_ESTOQUE_MINIMO'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_TIPO_PRODUTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_LOCAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_LOCAL'
      Origin = 'PRD_LOCAL'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 30
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_COMISSAO_PERC: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_COMISSAO_PERC'
      Origin = 'PRD_COMISSAO_PERC'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_CALCULA_COMISSAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_CALCULA_COMISSAO'
      Origin = 'PRD_CALCULA_COMISSAO'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_EDITADO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_EDITADO'
      Origin = 'PRD_EDITADO'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_APLICA_DESCONTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_APLICA_DESCONTO'
      Origin = 'PRD_APLICA_DESCONTO'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 10
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_COD_FILIAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_COD_FILIAL'
      Origin = 'PRD_COD_FILIAL'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_COD_BARRAS_CAIXA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_COD_BARRAS_CAIXA'
      Origin = 'PRD_COD_BARRAS_CAIXA'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_COD_ATACADO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_COD_ATACADO'
      Origin = 'PRD_COD_ATACADO'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_EXPORTAR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_EXPORTAR'
      Origin = 'PRD_EXPORTAR'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_ESTOQUE_MINIMO_NF: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_ESTOQUE_MINIMO_NF'
      Origin = 'PRD_ESTOQUE_MINIMO_NF'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_DT_CADASTRO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DT_CADASTRO'
      Origin = 'PRD_DT_CADASTRO'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_DT_ULTIMO_LANCAMENTO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DT_ULTIMO_LANCAMENTO'
      Origin = 'PRD_DT_ULTIMO_LANCAMENTO'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_OBSERVACAO: TBlobField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_OBSERVACAO'
      Origin = 'PRD_OBSERVACAO'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_METRAGEM_CUBICA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_METRAGEM_CUBICA'
      Origin = 'PRD_METRAGEM_CUBICA'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_DT_INI_PROM: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DT_INI_PROM'
      Origin = 'PRD_DT_INI_PROM'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_DT_FIM_PROM: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DT_FIM_PROM'
      Origin = 'PRD_DT_FIM_PROM'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_VALOR_PROM: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_VALOR_PROM'
      Origin = 'PRD_VALOR_PROM'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_BALANCA_TECLA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_BALANCA_TECLA'
      Origin = 'PRD_BALANCA_TECLA'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_BALANCA_VALIDADE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_BALANCA_VALIDADE'
      Origin = 'PRD_BALANCA_VALIDADE'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_BALANCA_TIPO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_BALANCA_TIPO'
      Origin = 'PRD_BALANCA_TIPO'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_BALANCA_CODIGO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_BALANCA_CODIGO'
      Origin = 'PRD_BALANCA_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_PRECO_CUSTO_LIQ: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PRECO_CUSTO_LIQ'
      Origin = 'PRD_PRECO_CUSTO_LIQ'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_SELECIONADO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_SELECIONADO'
      Origin = 'PRD_SELECIONADO'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_FRACIONADO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_FRACIONADO'
      Origin = 'PRD_FRACIONADO'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_FATOR_VOLUME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_FATOR_VOLUME'
      Origin = 'PRD_FATOR_VOLUME'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_VOLUME: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_VOLUME'
      Origin = 'PRD_VOLUME'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_IMAGEM: TBlobField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_IMAGEM'
      Origin = 'PRD_IMAGEM'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_GERENCIAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_GERENCIAL'
      Origin = 'PRD_GERENCIAL'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_INFORMAR_TOTAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_INFORMAR_TOTAL'
      Origin = 'PRD_INFORMAR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_SISTEMA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_SISTEMA'
      Origin = 'PRD_SISTEMA'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_SETOR: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_SETOR'
      Origin = 'PRD_SETOR'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_IMPRIMIR_RESTAURANTE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_IMPRIMIR_RESTAURANTE'
      Origin = 'PRD_IMPRIMIR_RESTAURANTE'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_STATUS_RESTAURANTE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_STATUS_RESTAURANTE'
      Origin = 'PRD_STATUS_RESTAURANTE'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_INCLUSAO_MASSA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_INCLUSAO_MASSA'
      Origin = 'PRD_INCLUSAO_MASSA'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_FORNECEDOR: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_FORNECEDOR'
      Origin = 'PRD_FORNECEDOR'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_ATUAL_FORN: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_ATUAL_FORN'
      Origin = 'PRD_ATUAL_FORN'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_OBS_RESUMIDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_OBS_RESUMIDA'
      Origin = 'PRD_OBS_RESUMIDA'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 200
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_ALTERAR_PRECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_ALTERAR_PRECO'
      Origin = 'PRD_ALTERAR_PRECO'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_CONTROLA_LOTE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_CONTROLA_LOTE'
      Origin = 'PRD_CONTROLA_LOTE'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_OBRIGAR_VALIDADE_LOTE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_OBRIGAR_VALIDADE_LOTE'
      Origin = 'PRD_OBRIGAR_VALIDADE_LOTE'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_VALIDAR_QTDE_LOTE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_VALIDAR_QTDE_LOTE'
      Origin = 'PRD_VALIDAR_QTDE_LOTE'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_USAR_LIGACAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_USAR_LIGACAO'
      Origin = 'PRD_USAR_LIGACAO'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_PRODUTO_NF: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PRODUTO_NF'
      Origin = 'PRD_PRODUTO_NF'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_VASILHAME: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_VASILHAME'
      Origin = 'PRD_VASILHAME'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_STATUS_VASILHAME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_STATUS_VASILHAME'
      Origin = 'PRD_STATUS_VASILHAME'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_MOEDA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_MOEDA'
      Origin = 'PRD_MOEDA'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_IFOOD: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_IFOOD'
      Origin = 'PRD_IFOOD'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_WORDPRESS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_WORDPRESS'
      Origin = 'PRD_WORDPRESS'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_PRECO_MINIMO: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PRECO_MINIMO'
      Origin = 'PRD_PRECO_MINIMO'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_FAVORITO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_FAVORITO'
      Origin = 'PRD_FAVORITO'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_TIPO_VALIDADE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_TIPO_VALIDADE'
      Origin = 'PRD_TIPO_VALIDADE'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPRD_VALOR_VALIDADE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_VALOR_VALIDADE'
      Origin = 'PRD_VALOR_VALIDADE'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_FOTO_CLIENTE: TIntegerField
      DisplayLabel = 'Foto Cliente'
      FieldName = 'PEVI_FOTO_CLIENTE'
      Origin = 'PEVI_FOTO_CLIENTE'
    end
    object fdqryLISTA_PEDIDO_VENDA_ITEMSEQUENCIA: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Seq.'
      FieldName = 'SEQUENCIA'
      Origin = 'SEQUENCIA'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdmtbMOTIVOS: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 800
    Top = 200
    object fdmtbMOTIVOSCODIGO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODIGO'
      Size = 10
    end
    object fdmtbMOTIVOSDESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 100
    end
  end
  object dsMOTIVOS: TDataSource
    DataSet = fdmtbMOTIVOS
    Left = 800
    Top = 248
  end
end
