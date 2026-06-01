object DMProdutoCusto: TDMProdutoCusto
  Height = 480
  Width = 640
  object fdqryTB_PRODUTO_CUSTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMProduto.fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto_custo.*'
      'from tb_produto_custo'
      'where '
      '   ('
      '      (tb_produto_custo.prdc_empresa = :prdc_empresa)'
      '   and '
      '      (tb_produto_custo.prdc_produto = :prdc_produto)'
      '   and '
      '      (tb_produto_custo.prdc_sequencia = :prdc_sequencia)      '
      '   )')
    Left = 168
    Top = 160
    ParamData = <
      item
        Name = 'PRDC_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDC_PRODUTO'
        DataType = ftLargeint
        ParamType = ptInput
      end
      item
        Name = 'PRDC_SEQUENCIA'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryTB_PRODUTO_CUSTOPRDC_EMPRESA: TIntegerField
      FieldName = 'PRDC_EMPRESA'
      Origin = 'PRDC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_PRODUTO: TIntegerField
      FieldName = 'PRDC_PRODUTO'
      Origin = 'PRDC_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_SEQUENCIA: TIntegerField
      FieldName = 'PRDC_SEQUENCIA'
      Origin = 'PRDC_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_DT_MOVIMENTO: TDateField
      FieldName = 'PRDC_DT_MOVIMENTO'
      Origin = 'PRDC_DT_MOVIMENTO'
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_FORNECEDOR: TIntegerField
      FieldName = 'PRDC_FORNECEDOR'
      Origin = 'PRDC_FORNECEDOR'
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_PRECO_CUSTO: TFMTBCDField
      FieldName = 'PRDC_PRECO_CUSTO'
      Origin = 'PRDC_PRECO_CUSTO'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_CUSTO_ADICIONAL: TFMTBCDField
      FieldName = 'PRDC_CUSTO_ADICIONAL'
      Origin = 'PRDC_CUSTO_ADICIONAL'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_LUCRO: TBCDField
      FieldName = 'PRDC_LUCRO'
      Origin = 'PRDC_LUCRO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_PRECO_VENDA: TFMTBCDField
      FieldName = 'PRDC_PRECO_VENDA'
      Origin = 'PRDC_PRECO_VENDA'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_ORIGEM: TStringField
      FieldName = 'PRDC_ORIGEM'
      Origin = 'PRDC_ORIGEM'
      Size = 10
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_ORIGEM_ID: TIntegerField
      FieldName = 'PRDC_ORIGEM_ID'
      Origin = 'PRDC_ORIGEM_ID'
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_ORIGEM_ITEM: TIntegerField
      FieldName = 'PRDC_ORIGEM_ITEM'
      Origin = 'PRDC_ORIGEM_ITEM'
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_ALTERAR_PRECO: TStringField
      FieldName = 'PRDC_ALTERAR_PRECO'
      Origin = 'PRDC_ALTERAR_PRECO'
      Size = 1
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_SELECIONADO: TStringField
      FieldName = 'PRDC_SELECIONADO'
      Origin = 'PRDC_SELECIONADO'
      Size = 1
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO: TFMTBCDField
      FieldName = 'PRDC_PRECO_VENDA_NOVO'
      Origin = 'PRDC_PRECO_VENDA_NOVO'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO: TFMTBCDField
      FieldName = 'PRDC_PRECO_CUSTO_NOVO'
      Origin = 'PRDC_PRECO_CUSTO_NOVO'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_PRECO_VENDA_SUG: TFMTBCDField
      FieldName = 'PRDC_PRECO_VENDA_SUG'
      Origin = 'PRDC_PRECO_VENDA_SUG'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_LUCRO_NOVO: TBCDField
      FieldName = 'PRDC_LUCRO_NOVO'
      Origin = 'PRDC_LUCRO_NOVO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_PRECO_CUSTO_LIQ: TFMTBCDField
      FieldName = 'PRDC_PRECO_CUSTO_LIQ'
      Origin = 'PRDC_PRECO_CUSTO_LIQ'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_GONDOLA: TStringField
      FieldName = 'PRDC_GONDOLA'
      Origin = 'PRDC_GONDOLA'
      Size = 1
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_PRECO_CUSTO_COMPRA: TFMTBCDField
      FieldName = 'PRDC_PRECO_CUSTO_COMPRA'
      Origin = 'PRDC_PRECO_CUSTO_COMPRA'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_UN_COMPRA: TStringField
      FieldName = 'PRDC_UN_COMPRA'
      Origin = 'PRDC_UN_COMPRA'
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_CUSTO_UN: TFMTBCDField
      FieldName = 'PRDC_CUSTO_UN'
      Origin = 'PRDC_CUSTO_UN'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_VALOR_ST: TBCDField
      FieldName = 'PRDC_VALOR_ST'
      Origin = 'PRDC_VALOR_ST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_BC_ST: TBCDField
      FieldName = 'PRDC_BC_ST'
      Origin = 'PRDC_BC_ST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_BC_FCP_ST: TBCDField
      FieldName = 'PRDC_BC_FCP_ST'
      Origin = 'PRDC_BC_FCP_ST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_VALOR_FCP_ST: TBCDField
      FieldName = 'PRDC_VALOR_FCP_ST'
      Origin = 'PRDC_VALOR_FCP_ST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_BASE_CUSTO: TStringField
      FieldName = 'PRDC_BASE_CUSTO'
      Origin = 'PRDC_BASE_CUSTO'
      Size = 1
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_BASE_CUSTO_VALOR: TFMTBCDField
      FieldName = 'PRDC_BASE_CUSTO_VALOR'
      Origin = 'PRDC_BASE_CUSTO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_TIPO_DESC_CUSTO: TStringField
      FieldName = 'PRDC_TIPO_DESC_CUSTO'
      Origin = 'PRDC_TIPO_DESC_CUSTO'
      Size = 1
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_DESCONTO_CUSTO: TFMTBCDField
      FieldName = 'PRDC_DESCONTO_CUSTO'
      Origin = 'PRDC_DESCONTO_CUSTO'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_DESC_CUSTO_VALOR: TFMTBCDField
      FieldName = 'PRDC_DESC_CUSTO_VALOR'
      Origin = 'PRDC_DESC_CUSTO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_TIPO_DESP_CUSTO: TStringField
      FieldName = 'PRDC_TIPO_DESP_CUSTO'
      Origin = 'PRDC_TIPO_DESP_CUSTO'
      Size = 1
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_DESPESAS_CUSTO: TFMTBCDField
      FieldName = 'PRDC_DESPESAS_CUSTO'
      Origin = 'PRDC_DESPESAS_CUSTO'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_DESP_CUSTO_VALOR: TFMTBCDField
      FieldName = 'PRDC_DESP_CUSTO_VALOR'
      Origin = 'PRDC_DESP_CUSTO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_TIPO_ST_CUSTO: TStringField
      FieldName = 'PRDC_TIPO_ST_CUSTO'
      Origin = 'PRDC_TIPO_ST_CUSTO'
      Size = 1
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_ICMS_ST_CUSTO: TFMTBCDField
      FieldName = 'PRDC_ICMS_ST_CUSTO'
      Origin = 'PRDC_ICMS_ST_CUSTO'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_ICMS_ST_CUSTO_VALOR: TFMTBCDField
      FieldName = 'PRDC_ICMS_ST_CUSTO_VALOR'
      Origin = 'PRDC_ICMS_ST_CUSTO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_TIPO_IPI_CUSTO: TStringField
      FieldName = 'PRDC_TIPO_IPI_CUSTO'
      Origin = 'PRDC_TIPO_IPI_CUSTO'
      Size = 1
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_IPI_CUSTO: TFMTBCDField
      FieldName = 'PRDC_IPI_CUSTO'
      Origin = 'PRDC_IPI_CUSTO'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_IPI_CUSTO_VALOR: TFMTBCDField
      FieldName = 'PRDC_IPI_CUSTO_VALOR'
      Origin = 'PRDC_IPI_CUSTO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_TIPO_FCP_CUSTO: TStringField
      FieldName = 'PRDC_TIPO_FCP_CUSTO'
      Origin = 'PRDC_TIPO_FCP_CUSTO'
      Size = 1
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_FCP_ST_CUSTO: TFMTBCDField
      FieldName = 'PRDC_FCP_ST_CUSTO'
      Origin = 'PRDC_FCP_ST_CUSTO'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_FCP_ST_CUSTO_VALOR: TFMTBCDField
      FieldName = 'PRDC_FCP_ST_CUSTO_VALOR'
      Origin = 'PRDC_FCP_ST_CUSTO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_BASE_PRECO: TStringField
      FieldName = 'PRDC_BASE_PRECO'
      Origin = 'PRDC_BASE_PRECO'
      Size = 1
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_DESCONTO_PRECO: TFMTBCDField
      FieldName = 'PRDC_DESCONTO_PRECO'
      Origin = 'PRDC_DESCONTO_PRECO'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_DESC_PRECO_VALOR: TFMTBCDField
      FieldName = 'PRDC_DESC_PRECO_VALOR'
      Origin = 'PRDC_DESC_PRECO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_IMPOSTOS_PRECO: TFMTBCDField
      FieldName = 'PRDC_IMPOSTOS_PRECO'
      Origin = 'PRDC_IMPOSTOS_PRECO'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_IMPOSTO_PRECO_VALOR: TFMTBCDField
      FieldName = 'PRDC_IMPOSTO_PRECO_VALOR'
      Origin = 'PRDC_IMPOSTO_PRECO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_DESPESAS_PRECO: TFMTBCDField
      FieldName = 'PRDC_DESPESAS_PRECO'
      Origin = 'PRDC_DESPESAS_PRECO'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_DESP_PRECO_VALOR: TFMTBCDField
      FieldName = 'PRDC_DESP_PRECO_VALOR'
      Origin = 'PRDC_DESP_PRECO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_COMISSAO_VENDA: TFMTBCDField
      FieldName = 'PRDC_COMISSAO_VENDA'
      Origin = 'PRDC_COMISSAO_VENDA'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_COMISSAO_VENDA_VALOR: TFMTBCDField
      FieldName = 'PRDC_COMISSAO_VENDA_VALOR'
      Origin = 'PRDC_COMISSAO_VENDA_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_LUCRO_DESEJADO: TFMTBCDField
      FieldName = 'PRDC_LUCRO_DESEJADO'
      Origin = 'PRDC_LUCRO_DESEJADO'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_LUCRO_VALOR: TFMTBCDField
      FieldName = 'PRDC_LUCRO_VALOR'
      Origin = 'PRDC_LUCRO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_TIPO_CALCULO: TStringField
      FieldName = 'PRDC_TIPO_CALCULO'
      Origin = 'PRDC_TIPO_CALCULO'
      Size = 1
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_TIPO_IMPOSTO_CUSTO: TStringField
      FieldName = 'PRDC_TIPO_IMPOSTO_CUSTO'
      Origin = 'PRDC_TIPO_IMPOSTO_CUSTO'
      Size = 1
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_IMPOSTO_CUSTO: TFMTBCDField
      FieldName = 'PRDC_IMPOSTO_CUSTO'
      Origin = 'PRDC_IMPOSTO_CUSTO'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_IMPOSTO_CUSTO_VALOR: TFMTBCDField
      FieldName = 'PRDC_IMPOSTO_CUSTO_VALOR'
      Origin = 'PRDC_IMPOSTO_CUSTO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_ICMS_VENDA: TFMTBCDField
      FieldName = 'PRDC_ICMS_VENDA'
      Origin = 'PRDC_ICMS_VENDA'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_ICMS_VENDA_VALOR: TFMTBCDField
      FieldName = 'PRDC_ICMS_VENDA_VALOR'
      Origin = 'PRDC_ICMS_VENDA_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_CASAS_DECIMAIS: TIntegerField
      FieldName = 'PRDC_CASAS_DECIMAIS'
      Origin = 'PRDC_CASAS_DECIMAIS'
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_MOEDA: TIntegerField
      FieldName = 'PRDC_MOEDA'
      Origin = 'PRDC_MOEDA'
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_VARIACAO: TIntegerField
      FieldName = 'PRDC_VARIACAO'
      Origin = 'PRDC_VARIACAO'
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_ICMS_COMPRA: TFMTBCDField
      FieldName = 'PRDC_ICMS_COMPRA'
      Origin = 'PRDC_ICMS_COMPRA'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_ICMS_COMPRA_VALOR: TFMTBCDField
      FieldName = 'PRDC_ICMS_COMPRA_VALOR'
      Origin = 'PRDC_ICMS_COMPRA_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_PIS_COMPRA: TFMTBCDField
      FieldName = 'PRDC_PIS_COMPRA'
      Origin = 'PRDC_PIS_COMPRA'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_PIS_COMPRA_VALOR: TFMTBCDField
      FieldName = 'PRDC_PIS_COMPRA_VALOR'
      Origin = 'PRDC_PIS_COMPRA_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_PIS_VENDA: TFMTBCDField
      FieldName = 'PRDC_PIS_VENDA'
      Origin = 'PRDC_PIS_VENDA'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_PIS_VENDA_VALOR: TFMTBCDField
      FieldName = 'PRDC_PIS_VENDA_VALOR'
      Origin = 'PRDC_PIS_VENDA_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_COFINS_COMPRA: TFMTBCDField
      FieldName = 'PRDC_COFINS_COMPRA'
      Origin = 'PRDC_COFINS_COMPRA'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_COFINS_COMPRA_VALOR: TFMTBCDField
      FieldName = 'PRDC_COFINS_COMPRA_VALOR'
      Origin = 'PRDC_COFINS_COMPRA_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_COFINS_VENDA: TFMTBCDField
      FieldName = 'PRDC_COFINS_VENDA'
      Origin = 'PRDC_COFINS_VENDA'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_COFINS_VENDA_VALOR: TFMTBCDField
      FieldName = 'PRDC_COFINS_VENDA_VALOR'
      Origin = 'PRDC_COFINS_VENDA_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_TIPO_ICMS_COMPRA: TStringField
      FieldName = 'PRDC_TIPO_ICMS_COMPRA'
      Origin = 'PRDC_TIPO_ICMS_COMPRA'
      Size = 1
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_TIPO_PIS_COMPRA: TStringField
      FieldName = 'PRDC_TIPO_PIS_COMPRA'
      Origin = 'PRDC_TIPO_PIS_COMPRA'
      Size = 1
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_TIPO_COFINS_COMPRA: TStringField
      FieldName = 'PRDC_TIPO_COFINS_COMPRA'
      Origin = 'PRDC_TIPO_COFINS_COMPRA'
      Size = 1
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_PRECO_COMPRA: TFMTBCDField
      FieldName = 'PRDC_PRECO_COMPRA'
      Origin = 'PRDC_PRECO_COMPRA'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_CUSTO_CONTABIL: TFMTBCDField
      FieldName = 'PRDC_CUSTO_CONTABIL'
      Origin = 'PRDC_CUSTO_CONTABIL'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_TOTAL_IMPOSTOS: TFMTBCDField
      FieldName = 'PRDC_TOTAL_IMPOSTOS'
      Origin = 'PRDC_TOTAL_IMPOSTOS'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_BASE_PRECO_VALOR: TFMTBCDField
      FieldName = 'PRDC_BASE_PRECO_VALOR'
      Origin = 'PRDC_BASE_PRECO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_UF_COMPRA: TStringField
      FieldName = 'PRDC_UF_COMPRA'
      Origin = 'PRDC_UF_COMPRA'
      Size = 2
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_ESTADO_COMPRA: TIntegerField
      FieldName = 'PRDC_ESTADO_COMPRA'
      Origin = 'PRDC_ESTADO_COMPRA'
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_ICMS_ALIQ_ENT: TBCDField
      FieldName = 'PRDC_ICMS_ALIQ_ENT'
      Origin = 'PRDC_ICMS_ALIQ_ENT'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_PIS_ALIQ_ENT: TBCDField
      FieldName = 'PRDC_PIS_ALIQ_ENT'
      Origin = 'PRDC_PIS_ALIQ_ENT'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_COFINS_ALIQ_ENT: TBCDField
      FieldName = 'PRDC_COFINS_ALIQ_ENT'
      Origin = 'PRDC_COFINS_ALIQ_ENT'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_TIPO_ICMS_VENDA: TStringField
      FieldName = 'PRDC_TIPO_ICMS_VENDA'
      Origin = 'PRDC_TIPO_ICMS_VENDA'
      Size = 1
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_TIPO_PIS_VENDA: TStringField
      FieldName = 'PRDC_TIPO_PIS_VENDA'
      Origin = 'PRDC_TIPO_PIS_VENDA'
      Size = 1
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_TIPO_COFINS_VENDA: TStringField
      FieldName = 'PRDC_TIPO_COFINS_VENDA'
      Origin = 'PRDC_TIPO_COFINS_VENDA'
      Size = 1
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_TIPO_IMPOSTOS_PRECO: TStringField
      FieldName = 'PRDC_TIPO_IMPOSTOS_PRECO'
      Origin = 'PRDC_TIPO_IMPOSTOS_PRECO'
      Size = 1
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_TIPO_DESPESAS_PRECO: TStringField
      FieldName = 'PRDC_TIPO_DESPESAS_PRECO'
      Origin = 'PRDC_TIPO_DESPESAS_PRECO'
      Size = 1
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_TIPO_COMISSAO_VENDA: TStringField
      FieldName = 'PRDC_TIPO_COMISSAO_VENDA'
      Origin = 'PRDC_TIPO_COMISSAO_VENDA'
      Size = 1
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_TIPO_LUCRO_DESEJADO: TStringField
      FieldName = 'PRDC_TIPO_LUCRO_DESEJADO'
      Origin = 'PRDC_TIPO_LUCRO_DESEJADO'
      Size = 1
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_DESCRICAO_CUSTO_1: TStringField
      FieldName = 'PRDC_DESCRICAO_CUSTO_1'
      Origin = 'PRDC_DESCRICAO_CUSTO_1'
      Size = 50
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_TIPO_CUSTO_1: TStringField
      FieldName = 'PRDC_TIPO_CUSTO_1'
      Origin = 'PRDC_TIPO_CUSTO_1'
      Size = 1
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_VALOR_CUSTO_1: TFMTBCDField
      FieldName = 'PRDC_VALOR_CUSTO_1'
      Origin = 'PRDC_VALOR_CUSTO_1'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_TOTAL_CUSTO_1: TFMTBCDField
      FieldName = 'PRDC_TOTAL_CUSTO_1'
      Origin = 'PRDC_TOTAL_CUSTO_1'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_DESCRICAO_CUSTO_2: TStringField
      FieldName = 'PRDC_DESCRICAO_CUSTO_2'
      Origin = 'PRDC_DESCRICAO_CUSTO_2'
      Size = 50
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_TIPO_CUSTO_2: TStringField
      FieldName = 'PRDC_TIPO_CUSTO_2'
      Origin = 'PRDC_TIPO_CUSTO_2'
      Size = 1
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_VALOR_CUSTO_2: TFMTBCDField
      FieldName = 'PRDC_VALOR_CUSTO_2'
      Origin = 'PRDC_VALOR_CUSTO_2'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_TOTAL_CUSTO_2: TFMTBCDField
      FieldName = 'PRDC_TOTAL_CUSTO_2'
      Origin = 'PRDC_TOTAL_CUSTO_2'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_DESCRICAO_CUSTO_3: TStringField
      FieldName = 'PRDC_DESCRICAO_CUSTO_3'
      Origin = 'PRDC_DESCRICAO_CUSTO_3'
      Size = 50
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_TIPO_CUSTO_3: TStringField
      FieldName = 'PRDC_TIPO_CUSTO_3'
      Origin = 'PRDC_TIPO_CUSTO_3'
      Size = 1
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_VALOR_CUSTO_3: TFMTBCDField
      FieldName = 'PRDC_VALOR_CUSTO_3'
      Origin = 'PRDC_VALOR_CUSTO_3'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_TOTAL_CUSTO_3: TFMTBCDField
      FieldName = 'PRDC_TOTAL_CUSTO_3'
      Origin = 'PRDC_TOTAL_CUSTO_3'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_DESCRICAO_VENDA_1: TStringField
      FieldName = 'PRDC_DESCRICAO_VENDA_1'
      Origin = 'PRDC_DESCRICAO_VENDA_1'
      Size = 50
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_TIPO_VENDA_1: TStringField
      FieldName = 'PRDC_TIPO_VENDA_1'
      Origin = 'PRDC_TIPO_VENDA_1'
      Size = 1
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_VALOR_VENDA_1: TFMTBCDField
      FieldName = 'PRDC_VALOR_VENDA_1'
      Origin = 'PRDC_VALOR_VENDA_1'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_TOTAL_VENDA_1: TFMTBCDField
      FieldName = 'PRDC_TOTAL_VENDA_1'
      Origin = 'PRDC_TOTAL_VENDA_1'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_DESCRICAO_VENDA_2: TStringField
      FieldName = 'PRDC_DESCRICAO_VENDA_2'
      Origin = 'PRDC_DESCRICAO_VENDA_2'
      Size = 50
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_TIPO_VENDA_2: TStringField
      FieldName = 'PRDC_TIPO_VENDA_2'
      Origin = 'PRDC_TIPO_VENDA_2'
      Size = 1
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_VALOR_VENDA_2: TFMTBCDField
      FieldName = 'PRDC_VALOR_VENDA_2'
      Origin = 'PRDC_VALOR_VENDA_2'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_TOTAL_VENDA_2: TFMTBCDField
      FieldName = 'PRDC_TOTAL_VENDA_2'
      Origin = 'PRDC_TOTAL_VENDA_2'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_DESCRICAO_VENDA_3: TStringField
      FieldName = 'PRDC_DESCRICAO_VENDA_3'
      Origin = 'PRDC_DESCRICAO_VENDA_3'
      Size = 50
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_TIPO_VENDA_3: TStringField
      FieldName = 'PRDC_TIPO_VENDA_3'
      Origin = 'PRDC_TIPO_VENDA_3'
      Size = 1
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_VALOR_VENDA_3: TFMTBCDField
      FieldName = 'PRDC_VALOR_VENDA_3'
      Origin = 'PRDC_VALOR_VENDA_3'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_TOTAL_VENDA_3: TFMTBCDField
      FieldName = 'PRDC_TOTAL_VENDA_3'
      Origin = 'PRDC_TOTAL_VENDA_3'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_FORMULA_CUSTO_1: TIntegerField
      FieldName = 'PRDC_FORMULA_CUSTO_1'
      Origin = 'PRDC_FORMULA_CUSTO_1'
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_FORMULA_CUSTO_2: TIntegerField
      FieldName = 'PRDC_FORMULA_CUSTO_2'
      Origin = 'PRDC_FORMULA_CUSTO_2'
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_FORMULA_CUSTO_3: TIntegerField
      FieldName = 'PRDC_FORMULA_CUSTO_3'
      Origin = 'PRDC_FORMULA_CUSTO_3'
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_FORMULA_VENDA_1: TIntegerField
      FieldName = 'PRDC_FORMULA_VENDA_1'
      Origin = 'PRDC_FORMULA_VENDA_1'
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_FORMULA_VENDA_2: TIntegerField
      FieldName = 'PRDC_FORMULA_VENDA_2'
      Origin = 'PRDC_FORMULA_VENDA_2'
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_FORMULA_VENDA_3: TIntegerField
      FieldName = 'PRDC_FORMULA_VENDA_3'
      Origin = 'PRDC_FORMULA_VENDA_3'
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_CUSTO_AQUISICAO: TFMTBCDField
      FieldName = 'PRDC_CUSTO_AQUISICAO'
      Origin = 'PRDC_CUSTO_AQUISICAO'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_TIPO_BCICMS_COMPRA: TStringField
      DisplayLabel = 'Tipo BCICMS Compra'
      FieldName = 'PRDC_TIPO_BCICMS_COMPRA'
      Origin = 'PRDC_TIPO_BCICMS_COMPRA'
      Size = 1
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_FORMULA_BCICMS: TIntegerField
      DisplayLabel = 'F'#243'rmula BCICMS'
      FieldName = 'PRDC_FORMULA_BCICMS'
      Origin = 'PRDC_FORMULA_BCICMS'
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_BCICMS_ENT: TBCDField
      DisplayLabel = 'BC ICMS Entrada'
      FieldName = 'PRDC_BCICMS_ENT'
      Origin = 'PRDC_BCICMS_ENT'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_BCICMS_COMPRA_VALOR: TIntegerField
      DisplayLabel = 'BC ICMS Compra Valor'
      FieldName = 'PRDC_BCICMS_COMPRA_VALOR'
      Origin = 'PRDC_BCICMS_COMPRA_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_MARKUP_NOVO: TBCDField
      DisplayLabel = 'Markup Novo'
      FieldName = 'PRDC_MARKUP_NOVO'
      Origin = 'PRDC_MARKUP_NOVO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_PONTO_EQUILIBRIO: TBCDField
      DisplayLabel = 'Ponto Equil'#237'brio'
      FieldName = 'PRDC_PONTO_EQUILIBRIO'
      Origin = 'PRDC_PONTO_EQUILIBRIO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_CUSTOPRDC_MARGEM_NOVO: TBCDField
      DisplayLabel = 'Margem Nova'
      FieldName = 'PRDC_MARGEM_NOVO'
      Origin = 'PRDC_MARGEM_NOVO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_CUSTOFC_PONTO_EQUILIBRIO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_PONTO_EQUILIBRIO'
    end
  end
  object dsTB_PRODUTO_CUSTO: TDataSource
    DataSet = fdqryTB_PRODUTO_CUSTO
    Left = 168
    Top = 216
  end
  object fdqryLISTA_PRODUTO_CUSTO: TFDQuery
    FieldOptions.AutoCreateMode = acCombineAlways
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = DMProduto.fdtrnsProduto
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_produto_custo.*,'
      '    tb_pessoa .pes_rsocial_nome as for_rsocial_nome,'
      '    tb_moeda.md_descricao'
      'from tb_produto_custo'
      
        '   left outer join tb_moeda on (tb_produto_custo.prdc_moeda = tb' +
        '_moeda.md_id)'
      
        '   left outer join tb_pessoa on (tb_produto_custo.prdc_fornecedo' +
        'r = tb_pessoa.pes_id)'
      'where '
      '   ('
      '      (tb_produto_custo.prdc_empresa = :prdc_empresa)'
      '   and '
      '      (tb_produto_custo.prdc_produto = :prdc_produto)'
      '   )'
      
        'order by tb_produto_custo.prdc_dt_movimento desc, tb_produto_cus' +
        'to.prdc_sequencia desc')
    Left = 360
    Top = 160
    ParamData = <
      item
        Name = 'PRDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDC_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PRODUTO_CUSTOPRDC_EMPRESA: TIntegerField
      FieldName = 'PRDC_EMPRESA'
      Origin = 'PRDC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRODUTO: TIntegerField
      FieldName = 'PRDC_PRODUTO'
      Origin = 'PRDC_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_SEQUENCIA: TIntegerField
      DisplayLabel = 'ID.'
      FieldName = 'PRDC_SEQUENCIA'
      Origin = 'PRDC_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_DT_MOVIMENTO: TDateField
      DisplayLabel = 'Dt. Movimento'
      FieldName = 'PRDC_DT_MOVIMENTO'
      Origin = 'PRDC_DT_MOVIMENTO'
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'PRDC_FORNECEDOR'
      Origin = 'PRDC_FORNECEDOR'
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_LUCRO: TBCDField
      DisplayLabel = 'Lucro Ant.(%)'
      FieldName = 'PRDC_LUCRO'
      Origin = 'PRDC_LUCRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_LUCRO_NOVO: TBCDField
      DisplayLabel = 'Lucro Novo (%)'
      FieldName = 'PRDC_LUCRO_NOVO'
      Origin = 'PRDC_LUCRO_NOVO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'PRDC_ORIGEM'
      Origin = 'PRDC_ORIGEM'
      Size = 10
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_ORIGEM_ID: TIntegerField
      DisplayLabel = 'C'#243'digo Origem'
      FieldName = 'PRDC_ORIGEM_ID'
      Origin = 'PRDC_ORIGEM_ID'
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_ALTERAR_PRECO: TStringField
      DisplayLabel = 'Alterado'
      FieldName = 'PRDC_ALTERAR_PRECO'
      Origin = 'PRDC_ALTERAR_PRECO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_SELECIONADO: TStringField
      FieldName = 'PRDC_SELECIONADO'
      Origin = 'PRDC_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Fornecedor'
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_UN_COMPRA: TStringField
      DisplayLabel = 'UN'
      FieldName = 'PRDC_UN_COMPRA'
      Origin = 'PRDC_UN_COMPRA'
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO: TFMTBCDField
      DisplayLabel = 'Custo Ant.'
      FieldName = 'PRDC_PRECO_CUSTO'
      Origin = 'PRDC_PRECO_CUSTO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA: TFMTBCDField
      DisplayLabel = 'Venda Ant.'
      FieldName = 'PRDC_PRECO_VENDA'
      Origin = 'PRDC_PRECO_VENDA'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_ADICIONAL: TFMTBCDField
      DisplayLabel = 'Custo Adicional'
      FieldName = 'PRDC_CUSTO_ADICIONAL'
      Origin = 'PRDC_CUSTO_ADICIONAL'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_NOVO: TFMTBCDField
      DisplayLabel = 'Venda Novo'
      FieldName = 'PRDC_PRECO_VENDA_NOVO'
      Origin = 'PRDC_PRECO_VENDA_NOVO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_NOVO: TFMTBCDField
      DisplayLabel = 'Custo Novo'
      FieldName = 'PRDC_PRECO_CUSTO_NOVO'
      Origin = 'PRDC_PRECO_CUSTO_NOVO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_VENDA_SUG: TFMTBCDField
      DisplayLabel = 'Venda Sugerido'
      FieldName = 'PRDC_PRECO_VENDA_SUG'
      Origin = 'PRDC_PRECO_VENDA_SUG'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_LIQ: TFMTBCDField
      DisplayLabel = 'Pre'#231'o Compra'
      FieldName = 'PRDC_PRECO_CUSTO_LIQ'
      Origin = 'PRDC_PRECO_CUSTO_LIQ'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_CUSTO_COMPRA: TFMTBCDField
      DisplayLabel = 'Pre'#231'o Compra Unid.'
      FieldName = 'PRDC_PRECO_CUSTO_COMPRA'
      Origin = 'PRDC_PRECO_CUSTO_COMPRA'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_UN: TFMTBCDField
      DisplayLabel = 'Pre'#231'o Custo Unid.'
      FieldName = 'PRDC_CUSTO_UN'
      Origin = 'PRDC_CUSTO_UN'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_ORIGEM_ITEM: TIntegerField
      FieldName = 'PRDC_ORIGEM_ITEM'
      Origin = 'PRDC_ORIGEM_ITEM'
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_GONDOLA: TStringField
      FieldName = 'PRDC_GONDOLA'
      Origin = 'PRDC_GONDOLA'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_VALOR_ST: TBCDField
      DisplayLabel = 'Valor ST'
      FieldName = 'PRDC_VALOR_ST'
      Origin = 'PRDC_VALOR_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_BC_ST: TBCDField
      DisplayLabel = 'Base ST'
      FieldName = 'PRDC_BC_ST'
      Origin = 'PRDC_BC_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_BC_FCP_ST: TBCDField
      DisplayLabel = 'Base FCP ST'
      FieldName = 'PRDC_BC_FCP_ST'
      Origin = 'PRDC_BC_FCP_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_VALOR_FCP_ST: TBCDField
      DisplayLabel = 'Valor FCP ST'
      FieldName = 'PRDC_VALOR_FCP_ST'
      Origin = 'PRDC_VALOR_FCP_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_BASE_CUSTO: TStringField
      DisplayLabel = 'Base Custo'
      FieldName = 'PRDC_BASE_CUSTO'
      Origin = 'PRDC_BASE_CUSTO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_DESC_CUSTO: TStringField
      DisplayLabel = 'Tipo Desconto Custo'
      FieldName = 'PRDC_TIPO_DESC_CUSTO'
      Origin = 'PRDC_TIPO_DESC_CUSTO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_DESCONTO_CUSTO: TFMTBCDField
      DisplayLabel = 'DescontoCusto'
      FieldName = 'PRDC_DESCONTO_CUSTO'
      Origin = 'PRDC_DESCONTO_CUSTO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_DESP_CUSTO: TStringField
      DisplayLabel = 'Tipo Despesas Custo'
      FieldName = 'PRDC_TIPO_DESP_CUSTO'
      Origin = 'PRDC_TIPO_DESP_CUSTO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_DESPESAS_CUSTO: TFMTBCDField
      DisplayLabel = 'Despesas Custo'
      FieldName = 'PRDC_DESPESAS_CUSTO'
      Origin = 'PRDC_DESPESAS_CUSTO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_ST_CUSTO: TStringField
      DisplayLabel = 'Tipo St Custo'
      FieldName = 'PRDC_TIPO_ST_CUSTO'
      Origin = 'PRDC_TIPO_ST_CUSTO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_ICMS_ST_CUSTO: TFMTBCDField
      DisplayLabel = 'ICMS ST Custo'
      FieldName = 'PRDC_ICMS_ST_CUSTO'
      Origin = 'PRDC_ICMS_ST_CUSTO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_IPI_CUSTO: TStringField
      DisplayLabel = 'Tipo IPI'
      FieldName = 'PRDC_TIPO_IPI_CUSTO'
      Origin = 'PRDC_TIPO_IPI_CUSTO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_IPI_CUSTO: TFMTBCDField
      DisplayLabel = 'IPI Custo'
      FieldName = 'PRDC_IPI_CUSTO'
      Origin = 'PRDC_IPI_CUSTO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_FCP_CUSTO: TStringField
      DisplayLabel = 'Tipo FCP Custo'
      FieldName = 'PRDC_TIPO_FCP_CUSTO'
      Origin = 'PRDC_TIPO_FCP_CUSTO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_FCP_ST_CUSTO: TFMTBCDField
      DisplayLabel = 'FCP ST Custo'
      FieldName = 'PRDC_FCP_ST_CUSTO'
      Origin = 'PRDC_FCP_ST_CUSTO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_BASE_PRECO: TStringField
      DisplayLabel = 'Base Pre'#231'o'
      FieldName = 'PRDC_BASE_PRECO'
      Origin = 'PRDC_BASE_PRECO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_DESCONTO_PRECO: TFMTBCDField
      DisplayLabel = 'Desconto Pre'#231'o'
      FieldName = 'PRDC_DESCONTO_PRECO'
      Origin = 'PRDC_DESCONTO_PRECO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_IMPOSTOS_PRECO: TFMTBCDField
      DisplayLabel = 'Impostos Pre'#231'o'
      FieldName = 'PRDC_IMPOSTOS_PRECO'
      Origin = 'PRDC_IMPOSTOS_PRECO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_DESPESAS_PRECO: TFMTBCDField
      DisplayLabel = 'Despesas Pre'#231'o'
      FieldName = 'PRDC_DESPESAS_PRECO'
      Origin = 'PRDC_DESPESAS_PRECO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_COMISSAO_VENDA: TFMTBCDField
      DisplayLabel = 'Comiss'#227'o Venda'
      FieldName = 'PRDC_COMISSAO_VENDA'
      Origin = 'PRDC_COMISSAO_VENDA'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_LUCRO_DESEJADO: TFMTBCDField
      DisplayLabel = 'Lucro desejado'
      FieldName = 'PRDC_LUCRO_DESEJADO'
      Origin = 'PRDC_LUCRO_DESEJADO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_CALCULO: TStringField
      DisplayLabel = 'Tipo C'#225'lculo'
      FieldName = 'PRDC_TIPO_CALCULO'
      Origin = 'PRDC_TIPO_CALCULO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_IMPOSTO_CUSTO: TStringField
      DisplayLabel = 'Tipo Imposto Custo'
      FieldName = 'PRDC_TIPO_IMPOSTO_CUSTO'
      Origin = 'PRDC_TIPO_IMPOSTO_CUSTO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_IMPOSTO_CUSTO: TFMTBCDField
      DisplayLabel = 'Imosto Custo'
      FieldName = 'PRDC_IMPOSTO_CUSTO'
      Origin = 'PRDC_IMPOSTO_CUSTO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_ICMS_VENDA: TFMTBCDField
      DisplayLabel = 'Icms Venda'
      FieldName = 'PRDC_ICMS_VENDA'
      Origin = 'PRDC_ICMS_VENDA'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_CASAS_DECIMAIS: TIntegerField
      DisplayLabel = 'Casas Decimais'
      FieldName = 'PRDC_CASAS_DECIMAIS'
      Origin = 'PRDC_CASAS_DECIMAIS'
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_BASE_CUSTO_VALOR: TFMTBCDField
      DisplayLabel = 'Base Custo Valor'
      FieldName = 'PRDC_BASE_CUSTO_VALOR'
      Origin = 'PRDC_BASE_CUSTO_VALOR'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_DESC_CUSTO_VALOR: TFMTBCDField
      FieldName = 'PRDC_DESC_CUSTO_VALOR'
      Origin = 'PRDC_DESC_CUSTO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_DESP_CUSTO_VALOR: TFMTBCDField
      FieldName = 'PRDC_DESP_CUSTO_VALOR'
      Origin = 'PRDC_DESP_CUSTO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_ICMS_ST_CUSTO_VALOR: TFMTBCDField
      FieldName = 'PRDC_ICMS_ST_CUSTO_VALOR'
      Origin = 'PRDC_ICMS_ST_CUSTO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_IPI_CUSTO_VALOR: TFMTBCDField
      FieldName = 'PRDC_IPI_CUSTO_VALOR'
      Origin = 'PRDC_IPI_CUSTO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_FCP_ST_CUSTO_VALOR: TFMTBCDField
      FieldName = 'PRDC_FCP_ST_CUSTO_VALOR'
      Origin = 'PRDC_FCP_ST_CUSTO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_DESC_PRECO_VALOR: TFMTBCDField
      FieldName = 'PRDC_DESC_PRECO_VALOR'
      Origin = 'PRDC_DESC_PRECO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_IMPOSTO_PRECO_VALOR: TFMTBCDField
      FieldName = 'PRDC_IMPOSTO_PRECO_VALOR'
      Origin = 'PRDC_IMPOSTO_PRECO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_DESP_PRECO_VALOR: TFMTBCDField
      FieldName = 'PRDC_DESP_PRECO_VALOR'
      Origin = 'PRDC_DESP_PRECO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_COMISSAO_VENDA_VALOR: TFMTBCDField
      FieldName = 'PRDC_COMISSAO_VENDA_VALOR'
      Origin = 'PRDC_COMISSAO_VENDA_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_LUCRO_VALOR: TFMTBCDField
      FieldName = 'PRDC_LUCRO_VALOR'
      Origin = 'PRDC_LUCRO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_IMPOSTO_CUSTO_VALOR: TFMTBCDField
      FieldName = 'PRDC_IMPOSTO_CUSTO_VALOR'
      Origin = 'PRDC_IMPOSTO_CUSTO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_ICMS_VENDA_VALOR: TFMTBCDField
      FieldName = 'PRDC_ICMS_VENDA_VALOR'
      Origin = 'PRDC_ICMS_VENDA_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_MOEDA: TIntegerField
      FieldName = 'PRDC_MOEDA'
      Origin = 'PRDC_MOEDA'
    end
    object fdqryLISTA_PRODUTO_CUSTOMD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Moeda'
      FieldName = 'MD_DESCRICAO'
      Origin = 'MD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_VARIACAO: TIntegerField
      FieldName = 'PRDC_VARIACAO'
      Origin = 'PRDC_VARIACAO'
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_ICMS_COMPRA: TFMTBCDField
      FieldName = 'PRDC_ICMS_COMPRA'
      Origin = 'PRDC_ICMS_COMPRA'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_ICMS_COMPRA_VALOR: TFMTBCDField
      FieldName = 'PRDC_ICMS_COMPRA_VALOR'
      Origin = 'PRDC_ICMS_COMPRA_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PIS_COMPRA: TFMTBCDField
      FieldName = 'PRDC_PIS_COMPRA'
      Origin = 'PRDC_PIS_COMPRA'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PIS_COMPRA_VALOR: TFMTBCDField
      FieldName = 'PRDC_PIS_COMPRA_VALOR'
      Origin = 'PRDC_PIS_COMPRA_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PIS_VENDA: TFMTBCDField
      FieldName = 'PRDC_PIS_VENDA'
      Origin = 'PRDC_PIS_VENDA'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PIS_VENDA_VALOR: TFMTBCDField
      FieldName = 'PRDC_PIS_VENDA_VALOR'
      Origin = 'PRDC_PIS_VENDA_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_COFINS_COMPRA: TFMTBCDField
      FieldName = 'PRDC_COFINS_COMPRA'
      Origin = 'PRDC_COFINS_COMPRA'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_COFINS_COMPRA_VALOR: TFMTBCDField
      FieldName = 'PRDC_COFINS_COMPRA_VALOR'
      Origin = 'PRDC_COFINS_COMPRA_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_COFINS_VENDA: TFMTBCDField
      FieldName = 'PRDC_COFINS_VENDA'
      Origin = 'PRDC_COFINS_VENDA'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_COFINS_VENDA_VALOR: TFMTBCDField
      FieldName = 'PRDC_COFINS_VENDA_VALOR'
      Origin = 'PRDC_COFINS_VENDA_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_ICMS_COMPRA: TStringField
      FieldName = 'PRDC_TIPO_ICMS_COMPRA'
      Origin = 'PRDC_TIPO_ICMS_COMPRA'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_AQUISICAO: TFMTBCDField
      DisplayLabel = 'Custo Aquisi'#231#227'o'
      FieldName = 'PRDC_CUSTO_AQUISICAO'
      Origin = 'PRDC_CUSTO_AQUISICAO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_PIS_COMPRA: TStringField
      FieldName = 'PRDC_TIPO_PIS_COMPRA'
      Origin = 'PRDC_TIPO_PIS_COMPRA'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_COFINS_COMPRA: TStringField
      FieldName = 'PRDC_TIPO_COFINS_COMPRA'
      Origin = 'PRDC_TIPO_COFINS_COMPRA'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PRECO_COMPRA: TFMTBCDField
      FieldName = 'PRDC_PRECO_COMPRA'
      Origin = 'PRDC_PRECO_COMPRA'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_CUSTO_CONTABIL: TFMTBCDField
      FieldName = 'PRDC_CUSTO_CONTABIL'
      Origin = 'PRDC_CUSTO_CONTABIL'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TOTAL_IMPOSTOS: TFMTBCDField
      FieldName = 'PRDC_TOTAL_IMPOSTOS'
      Origin = 'PRDC_TOTAL_IMPOSTOS'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_BCICMS_COMPRA: TStringField
      DisplayLabel = 'Tipo BCICMS Compra'
      FieldName = 'PRDC_TIPO_BCICMS_COMPRA'
      Origin = 'PRDC_TIPO_BCICMS_COMPRA'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_FORMULA_BCICMS: TIntegerField
      DisplayLabel = 'F'#243'rmula BCICMS'
      FieldName = 'PRDC_FORMULA_BCICMS'
      Origin = 'PRDC_FORMULA_BCICMS'
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_BCICMS_ENT: TBCDField
      DisplayLabel = 'BC ICMS Entrada'
      FieldName = 'PRDC_BCICMS_ENT'
      Origin = 'PRDC_BCICMS_ENT'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_BCICMS_COMPRA_VALOR: TIntegerField
      DisplayLabel = 'BC ICMS Compra Valor'
      FieldName = 'PRDC_BCICMS_COMPRA_VALOR'
      Origin = 'PRDC_BCICMS_COMPRA_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_BASE_PRECO_VALOR: TFMTBCDField
      FieldName = 'PRDC_BASE_PRECO_VALOR'
      Origin = 'PRDC_BASE_PRECO_VALOR'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_MARKUP_NOVO: TBCDField
      FieldName = 'PRDC_MARKUP_NOVO'
      Origin = 'PRDC_MARKUP_NOVO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_UF_COMPRA: TStringField
      FieldName = 'PRDC_UF_COMPRA'
      Origin = 'PRDC_UF_COMPRA'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_ESTADO_COMPRA: TIntegerField
      FieldName = 'PRDC_ESTADO_COMPRA'
      Origin = 'PRDC_ESTADO_COMPRA'
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_ICMS_ALIQ_ENT: TBCDField
      FieldName = 'PRDC_ICMS_ALIQ_ENT'
      Origin = 'PRDC_ICMS_ALIQ_ENT'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_PIS_ALIQ_ENT: TBCDField
      FieldName = 'PRDC_PIS_ALIQ_ENT'
      Origin = 'PRDC_PIS_ALIQ_ENT'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_COFINS_ALIQ_ENT: TBCDField
      FieldName = 'PRDC_COFINS_ALIQ_ENT'
      Origin = 'PRDC_COFINS_ALIQ_ENT'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_ICMS_VENDA: TStringField
      FieldName = 'PRDC_TIPO_ICMS_VENDA'
      Origin = 'PRDC_TIPO_ICMS_VENDA'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_PIS_VENDA: TStringField
      FieldName = 'PRDC_TIPO_PIS_VENDA'
      Origin = 'PRDC_TIPO_PIS_VENDA'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_COFINS_VENDA: TStringField
      FieldName = 'PRDC_TIPO_COFINS_VENDA'
      Origin = 'PRDC_TIPO_COFINS_VENDA'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_IMPOSTOS_PRECO: TStringField
      FieldName = 'PRDC_TIPO_IMPOSTOS_PRECO'
      Origin = 'PRDC_TIPO_IMPOSTOS_PRECO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_DESPESAS_PRECO: TStringField
      FieldName = 'PRDC_TIPO_DESPESAS_PRECO'
      Origin = 'PRDC_TIPO_DESPESAS_PRECO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_COMISSAO_VENDA: TStringField
      FieldName = 'PRDC_TIPO_COMISSAO_VENDA'
      Origin = 'PRDC_TIPO_COMISSAO_VENDA'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_LUCRO_DESEJADO: TStringField
      FieldName = 'PRDC_TIPO_LUCRO_DESEJADO'
      Origin = 'PRDC_TIPO_LUCRO_DESEJADO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_DESCRICAO_CUSTO_1: TStringField
      FieldName = 'PRDC_DESCRICAO_CUSTO_1'
      Origin = 'PRDC_DESCRICAO_CUSTO_1'
      Size = 50
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_CUSTO_1: TStringField
      FieldName = 'PRDC_TIPO_CUSTO_1'
      Origin = 'PRDC_TIPO_CUSTO_1'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_VALOR_CUSTO_1: TFMTBCDField
      FieldName = 'PRDC_VALOR_CUSTO_1'
      Origin = 'PRDC_VALOR_CUSTO_1'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TOTAL_CUSTO_1: TFMTBCDField
      FieldName = 'PRDC_TOTAL_CUSTO_1'
      Origin = 'PRDC_TOTAL_CUSTO_1'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_DESCRICAO_CUSTO_2: TStringField
      FieldName = 'PRDC_DESCRICAO_CUSTO_2'
      Origin = 'PRDC_DESCRICAO_CUSTO_2'
      Size = 50
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_CUSTO_2: TStringField
      FieldName = 'PRDC_TIPO_CUSTO_2'
      Origin = 'PRDC_TIPO_CUSTO_2'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_VALOR_CUSTO_2: TFMTBCDField
      FieldName = 'PRDC_VALOR_CUSTO_2'
      Origin = 'PRDC_VALOR_CUSTO_2'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TOTAL_CUSTO_2: TFMTBCDField
      FieldName = 'PRDC_TOTAL_CUSTO_2'
      Origin = 'PRDC_TOTAL_CUSTO_2'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_DESCRICAO_CUSTO_3: TStringField
      FieldName = 'PRDC_DESCRICAO_CUSTO_3'
      Origin = 'PRDC_DESCRICAO_CUSTO_3'
      Size = 50
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_CUSTO_3: TStringField
      FieldName = 'PRDC_TIPO_CUSTO_3'
      Origin = 'PRDC_TIPO_CUSTO_3'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_VALOR_CUSTO_3: TFMTBCDField
      FieldName = 'PRDC_VALOR_CUSTO_3'
      Origin = 'PRDC_VALOR_CUSTO_3'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TOTAL_CUSTO_3: TFMTBCDField
      FieldName = 'PRDC_TOTAL_CUSTO_3'
      Origin = 'PRDC_TOTAL_CUSTO_3'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_DESCRICAO_VENDA_1: TStringField
      FieldName = 'PRDC_DESCRICAO_VENDA_1'
      Origin = 'PRDC_DESCRICAO_VENDA_1'
      Size = 50
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_VENDA_1: TStringField
      FieldName = 'PRDC_TIPO_VENDA_1'
      Origin = 'PRDC_TIPO_VENDA_1'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_VALOR_VENDA_1: TFMTBCDField
      FieldName = 'PRDC_VALOR_VENDA_1'
      Origin = 'PRDC_VALOR_VENDA_1'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TOTAL_VENDA_1: TFMTBCDField
      FieldName = 'PRDC_TOTAL_VENDA_1'
      Origin = 'PRDC_TOTAL_VENDA_1'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_DESCRICAO_VENDA_2: TStringField
      FieldName = 'PRDC_DESCRICAO_VENDA_2'
      Origin = 'PRDC_DESCRICAO_VENDA_2'
      Size = 50
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_VENDA_2: TStringField
      FieldName = 'PRDC_TIPO_VENDA_2'
      Origin = 'PRDC_TIPO_VENDA_2'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_VALOR_VENDA_2: TFMTBCDField
      FieldName = 'PRDC_VALOR_VENDA_2'
      Origin = 'PRDC_VALOR_VENDA_2'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TOTAL_VENDA_2: TFMTBCDField
      FieldName = 'PRDC_TOTAL_VENDA_2'
      Origin = 'PRDC_TOTAL_VENDA_2'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_DESCRICAO_VENDA_3: TStringField
      FieldName = 'PRDC_DESCRICAO_VENDA_3'
      Origin = 'PRDC_DESCRICAO_VENDA_3'
      Size = 50
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TIPO_VENDA_3: TStringField
      FieldName = 'PRDC_TIPO_VENDA_3'
      Origin = 'PRDC_TIPO_VENDA_3'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_VALOR_VENDA_3: TFMTBCDField
      FieldName = 'PRDC_VALOR_VENDA_3'
      Origin = 'PRDC_VALOR_VENDA_3'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_TOTAL_VENDA_3: TFMTBCDField
      FieldName = 'PRDC_TOTAL_VENDA_3'
      Origin = 'PRDC_TOTAL_VENDA_3'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_FORMULA_CUSTO_1: TIntegerField
      FieldName = 'PRDC_FORMULA_CUSTO_1'
      Origin = 'PRDC_FORMULA_CUSTO_1'
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_FORMULA_CUSTO_2: TIntegerField
      FieldName = 'PRDC_FORMULA_CUSTO_2'
      Origin = 'PRDC_FORMULA_CUSTO_2'
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_FORMULA_CUSTO_3: TIntegerField
      FieldName = 'PRDC_FORMULA_CUSTO_3'
      Origin = 'PRDC_FORMULA_CUSTO_3'
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_FORMULA_VENDA_1: TIntegerField
      FieldName = 'PRDC_FORMULA_VENDA_1'
      Origin = 'PRDC_FORMULA_VENDA_1'
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_FORMULA_VENDA_2: TIntegerField
      FieldName = 'PRDC_FORMULA_VENDA_2'
      Origin = 'PRDC_FORMULA_VENDA_2'
    end
    object fdqryLISTA_PRODUTO_CUSTOPRDC_FORMULA_VENDA_3: TIntegerField
      FieldName = 'PRDC_FORMULA_VENDA_3'
      Origin = 'PRDC_FORMULA_VENDA_3'
    end
  end
  object dsLISTA_PRODUTO_CUSTO: TDataSource
    DataSet = fdqryLISTA_PRODUTO_CUSTO
    Left = 360
    Top = 216
  end
end
