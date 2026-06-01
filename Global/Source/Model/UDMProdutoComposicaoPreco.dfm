object DMProdutoComposicaoPreco: TDMProdutoComposicaoPreco
  Height = 342
  Width = 831
  object fdqryTB_PRODUTO_COMP_PRECO: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = DMProduto.fdtrnsProduto
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select *'
      'from tb_produto_comp_preco'
      'where '
      '   ('
      '      (tb_produto_comp_preco.prdp_produto = :prdp_produto)'
      '      and'
      '      (tb_produto_comp_preco.prdp_empresa = :prdp_empresa)'
      '   )')
    Left = 104
    Top = 40
    ParamData = <
      item
        Name = 'PRDP_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDP_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_PRODUTO: TIntegerField
      FieldName = 'PRDP_PRODUTO'
      Origin = 'PRDP_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_EMPRESA: TIntegerField
      FieldName = 'PRDP_EMPRESA'
      Origin = 'PRDP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_BASE_CUSTO: TStringField
      DisplayLabel = 'Base Custo'
      FieldName = 'PRDP_BASE_CUSTO'
      Origin = 'PRDP_BASE_CUSTO'
      Size = 1
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_DESC_CUSTO: TStringField
      DisplayLabel = 'Tipo Desconto Custo'
      FieldName = 'PRDP_TIPO_DESC_CUSTO'
      Origin = 'PRDP_TIPO_DESC_CUSTO'
      Size = 1
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_DESCONTO_CUSTO: TFMTBCDField
      DisplayLabel = 'Desconto Custo'
      FieldName = 'PRDP_DESCONTO_CUSTO'
      Origin = 'PRDP_DESCONTO_CUSTO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_DESP_CUSTO: TStringField
      DisplayLabel = 'Tipo Despesas Custo'
      FieldName = 'PRDP_TIPO_DESP_CUSTO'
      Origin = 'PRDP_TIPO_DESP_CUSTO'
      Size = 1
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_DESPESAS_CUSTO: TFMTBCDField
      DisplayLabel = 'Frete - Outras Despesas Custo'
      FieldName = 'PRDP_DESPESAS_CUSTO'
      Origin = 'PRDP_DESPESAS_CUSTO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_ST_CUSTO: TStringField
      DisplayLabel = 'Tipo ICMS ST'
      FieldName = 'PRDP_TIPO_ST_CUSTO'
      Origin = 'PRDP_TIPO_ST_CUSTO'
      Size = 1
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_ICMS_ST_CUSTO: TFMTBCDField
      DisplayLabel = 'ICMS ST'
      FieldName = 'PRDP_ICMS_ST_CUSTO'
      Origin = 'PRDP_ICMS_ST_CUSTO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_IPI_CUSTO: TStringField
      DisplayLabel = 'Tipo IPI Custo'
      FieldName = 'PRDP_TIPO_IPI_CUSTO'
      Origin = 'PRDP_TIPO_IPI_CUSTO'
      Size = 1
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_IPI_CUSTO: TFMTBCDField
      DisplayLabel = 'IPI Custo'
      FieldName = 'PRDP_IPI_CUSTO'
      Origin = 'PRDP_IPI_CUSTO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_FCP_CUSTO: TStringField
      DisplayLabel = 'Tipo FCP Custo'
      FieldName = 'PRDP_TIPO_FCP_CUSTO'
      Origin = 'PRDP_TIPO_FCP_CUSTO'
      Size = 1
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_FCP_ST_CUSTO: TFMTBCDField
      DisplayLabel = 'FCP ST Custo'
      FieldName = 'PRDP_FCP_ST_CUSTO'
      Origin = 'PRDP_FCP_ST_CUSTO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_BASE_PRECO: TStringField
      DisplayLabel = 'Base Pre'#231'o'
      FieldName = 'PRDP_BASE_PRECO'
      Origin = 'PRDP_BASE_PRECO'
      Size = 1
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_DESCONTO_PRECO: TFMTBCDField
      DisplayLabel = 'Desconto Pre'#231'o'
      FieldName = 'PRDP_DESCONTO_PRECO'
      Origin = 'PRDP_DESCONTO_PRECO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_IMPOSTOS_PRECO: TFMTBCDField
      DisplayLabel = 'Outros Impostos Venda'
      FieldName = 'PRDP_IMPOSTOS_PRECO'
      Origin = 'PRDP_IMPOSTOS_PRECO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_DESPESAS_PRECO: TFMTBCDField
      DisplayLabel = 'Outras Despesas Venda'
      FieldName = 'PRDP_DESPESAS_PRECO'
      Origin = 'PRDP_DESPESAS_PRECO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_COMISSAO_VENDA: TFMTBCDField
      DisplayLabel = 'Comiss'#227'o Venda'
      FieldName = 'PRDP_COMISSAO_VENDA'
      Origin = 'PRDP_COMISSAO_VENDA'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_LUCRO_DESEJADO: TFMTBCDField
      DisplayLabel = 'Lucro Desejado'
      FieldName = 'PRDP_LUCRO_DESEJADO'
      Origin = 'PRDP_LUCRO_DESEJADO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_CALCULO: TStringField
      DisplayLabel = 'Tipo C'#225'lculo  Pre'#231'o Venda'
      FieldName = 'PRDP_TIPO_CALCULO'
      Origin = 'PRDP_TIPO_CALCULO'
      Size = 1
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_IMPOSTO_CUSTO: TStringField
      DisplayLabel = 'Tipo Imposto Custo'
      FieldName = 'PRDP_TIPO_IMPOSTO_CUSTO'
      Origin = 'PRDP_TIPO_IMPOSTO_CUSTO'
      Size = 1
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_IMPOSTO_CUSTO: TFMTBCDField
      DisplayLabel = 'Imposto Custo'
      FieldName = 'PRDP_IMPOSTO_CUSTO'
      Origin = 'PRDP_IMPOSTO_CUSTO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_ICMS_VENDA: TFMTBCDField
      DisplayLabel = 'ICMS'
      FieldName = 'PRDP_ICMS_VENDA'
      Origin = 'PRDP_ICMS_VENDA'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_CASAS_DECIMAIS: TIntegerField
      DisplayLabel = 'Casas d'#233'cimais'
      FieldName = 'PRDP_CASAS_DECIMAIS'
      Origin = 'PRDP_CASAS_DECIMAIS'
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_ICMS_COMPRA: TFMTBCDField
      DisplayLabel = 'ICMS '#224' recuperar'
      FieldName = 'PRDP_ICMS_COMPRA'
      Origin = 'PRDP_ICMS_COMPRA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_PIS_VENDA: TFMTBCDField
      DisplayLabel = 'PIS Venda'
      FieldName = 'PRDP_PIS_VENDA'
      Origin = 'PRDP_PIS_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_COFINS_VENDA: TFMTBCDField
      DisplayLabel = 'COFINS Venda'
      FieldName = 'PRDP_COFINS_VENDA'
      Origin = 'PRDP_COFINS_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_PIS_COMPRA: TFMTBCDField
      DisplayLabel = 'PIS '#224' recuperar'
      FieldName = 'PRDP_PIS_COMPRA'
      Origin = 'PRDP_PIS_COMPRA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_COFINS_COMPRA: TFMTBCDField
      DisplayLabel = 'COFINS '#224' recuperar'
      FieldName = 'PRDP_COFINS_COMPRA'
      Origin = 'PRDP_COFINS_COMPRA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_ICMS_COMPRA: TStringField
      DisplayLabel = 'Tipo ICMS Compra'
      FieldName = 'PRDP_TIPO_ICMS_COMPRA'
      Origin = 'PRDP_TIPO_ICMS_COMPRA'
      Size = 1
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_PIS_COMPRA: TStringField
      DisplayLabel = 'Tipo PIS Compra'
      FieldName = 'PRDP_TIPO_PIS_COMPRA'
      Origin = 'PRDP_TIPO_PIS_COMPRA'
      Size = 1
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_COFINS_COMPRA: TStringField
      DisplayLabel = 'Tipo Cofins Compra'
      FieldName = 'PRDP_TIPO_COFINS_COMPRA'
      Origin = 'PRDP_TIPO_COFINS_COMPRA'
      Size = 1
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_ICMS_VENDA: TStringField
      FieldName = 'PRDP_TIPO_ICMS_VENDA'
      Origin = 'PRDP_TIPO_ICMS_VENDA'
      Size = 1
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_PIS_VENDA: TStringField
      FieldName = 'PRDP_TIPO_PIS_VENDA'
      Origin = 'PRDP_TIPO_PIS_VENDA'
      Size = 1
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_COFINS_VENDA: TStringField
      FieldName = 'PRDP_TIPO_COFINS_VENDA'
      Origin = 'PRDP_TIPO_COFINS_VENDA'
      Size = 1
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_IMPOSTOS_PRECO: TStringField
      FieldName = 'PRDP_TIPO_IMPOSTOS_PRECO'
      Origin = 'PRDP_TIPO_IMPOSTOS_PRECO'
      Size = 1
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_DESPESAS_PRECO: TStringField
      FieldName = 'PRDP_TIPO_DESPESAS_PRECO'
      Origin = 'PRDP_TIPO_DESPESAS_PRECO'
      Size = 1
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_COMISSAO_VENDA: TStringField
      FieldName = 'PRDP_TIPO_COMISSAO_VENDA'
      Origin = 'PRDP_TIPO_COMISSAO_VENDA'
      Size = 1
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_LUCRO_DESEJADO: TStringField
      FieldName = 'PRDP_TIPO_LUCRO_DESEJADO'
      Origin = 'PRDP_TIPO_LUCRO_DESEJADO'
      Size = 1
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_DESCRICAO_CUSTO_1: TStringField
      FieldName = 'PRDP_DESCRICAO_CUSTO_1'
      Origin = 'PRDP_DESCRICAO_CUSTO_1'
      Size = 50
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_CUSTO_1: TStringField
      FieldName = 'PRDP_TIPO_CUSTO_1'
      Origin = 'PRDP_TIPO_CUSTO_1'
      Size = 1
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_VALOR_CUSTO_1: TFMTBCDField
      FieldName = 'PRDP_VALOR_CUSTO_1'
      Origin = 'PRDP_VALOR_CUSTO_1'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_DESCRICAO_CUSTO_2: TStringField
      FieldName = 'PRDP_DESCRICAO_CUSTO_2'
      Origin = 'PRDP_DESCRICAO_CUSTO_2'
      Size = 50
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_CUSTO_2: TStringField
      FieldName = 'PRDP_TIPO_CUSTO_2'
      Origin = 'PRDP_TIPO_CUSTO_2'
      Size = 1
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_VALOR_CUSTO_2: TFMTBCDField
      FieldName = 'PRDP_VALOR_CUSTO_2'
      Origin = 'PRDP_VALOR_CUSTO_2'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_DESCRICAO_CUSTO_3: TStringField
      FieldName = 'PRDP_DESCRICAO_CUSTO_3'
      Origin = 'PRDP_DESCRICAO_CUSTO_3'
      Size = 50
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_CUSTO_3: TStringField
      FieldName = 'PRDP_TIPO_CUSTO_3'
      Origin = 'PRDP_TIPO_CUSTO_3'
      Size = 1
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_VALOR_CUSTO_3: TFMTBCDField
      FieldName = 'PRDP_VALOR_CUSTO_3'
      Origin = 'PRDP_VALOR_CUSTO_3'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_DESCRICAO_VENDA_1: TStringField
      FieldName = 'PRDP_DESCRICAO_VENDA_1'
      Origin = 'PRDP_DESCRICAO_VENDA_1'
      Size = 50
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_VENDA_1: TStringField
      FieldName = 'PRDP_TIPO_VENDA_1'
      Origin = 'PRDP_TIPO_VENDA_1'
      Size = 1
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_VALOR_VENDA_1: TFMTBCDField
      FieldName = 'PRDP_VALOR_VENDA_1'
      Origin = 'PRDP_VALOR_VENDA_1'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_DESCRICAO_VENDA_2: TStringField
      FieldName = 'PRDP_DESCRICAO_VENDA_2'
      Origin = 'PRDP_DESCRICAO_VENDA_2'
      Size = 50
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_VENDA_2: TStringField
      FieldName = 'PRDP_TIPO_VENDA_2'
      Origin = 'PRDP_TIPO_VENDA_2'
      Size = 1
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_VALOR_VENDA_2: TFMTBCDField
      FieldName = 'PRDP_VALOR_VENDA_2'
      Origin = 'PRDP_VALOR_VENDA_2'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_DESCRICAO_VENDA_3: TStringField
      FieldName = 'PRDP_DESCRICAO_VENDA_3'
      Origin = 'PRDP_DESCRICAO_VENDA_3'
      Size = 50
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_VENDA_3: TStringField
      FieldName = 'PRDP_TIPO_VENDA_3'
      Origin = 'PRDP_TIPO_VENDA_3'
      Size = 1
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_VALOR_VENDA_3: TFMTBCDField
      FieldName = 'PRDP_VALOR_VENDA_3'
      Origin = 'PRDP_VALOR_VENDA_3'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_BUSCAR_COMPOSICAO_PRECO: TStringField
      FieldName = 'PRDP_BUSCAR_COMPOSICAO_PRECO'
      Origin = 'PRDP_BUSCAR_COMPOSICAO_PRECO'
      Size = 1
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_FORMULA_CUSTO_1: TIntegerField
      FieldName = 'PRDP_FORMULA_CUSTO_1'
      Origin = 'PRDP_FORMULA_CUSTO_1'
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_FORMULA_CUSTO_2: TIntegerField
      FieldName = 'PRDP_FORMULA_CUSTO_2'
      Origin = 'PRDP_FORMULA_CUSTO_2'
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_FORMULA_CUSTO_3: TIntegerField
      FieldName = 'PRDP_FORMULA_CUSTO_3'
      Origin = 'PRDP_FORMULA_CUSTO_3'
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_FORMULA_VENDA_1: TIntegerField
      FieldName = 'PRDP_FORMULA_VENDA_1'
      Origin = 'PRDP_FORMULA_VENDA_1'
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_FORMULA_VENDA_2: TIntegerField
      FieldName = 'PRDP_FORMULA_VENDA_2'
      Origin = 'PRDP_FORMULA_VENDA_2'
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_FORMULA_VENDA_3: TIntegerField
      FieldName = 'PRDP_FORMULA_VENDA_3'
      Origin = 'PRDP_FORMULA_VENDA_3'
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_TIPO_BCICMS_COMPRA: TStringField
      DisplayLabel = 'Tipo BC ICMS'
      FieldName = 'PRDP_TIPO_BCICMS_COMPRA'
      Origin = 'PRDP_TIPO_BCICMS_COMPRA'
      Size = 1
    end
    object fdqryTB_PRODUTO_COMP_PRECOPRDP_FORMULA_BCICMS: TIntegerField
      DisplayLabel = 'F'#243'rmula BC ICMS'
      FieldName = 'PRDP_FORMULA_BCICMS'
      Origin = 'PRDP_FORMULA_BCICMS'
    end
  end
  object dsTB_PRODUTO_COMP_PRECO: TDataSource
    DataSet = fdqryTB_PRODUTO_COMP_PRECO
    Left = 104
    Top = 112
  end
  object fdmtbPROD_COMP_PRECO_ALTERAR: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 400
    Top = 152
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_PRODUTO: TIntegerField
      FieldName = 'PRDP_PRODUTO'
      Origin = 'PRDP_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_EMPRESA: TIntegerField
      FieldName = 'PRDP_EMPRESA'
      Origin = 'PRDP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_BASE_CUSTO: TStringField
      DisplayLabel = 'Base Custo'
      FieldName = 'PRDP_BASE_CUSTO'
      Origin = 'PRDP_BASE_CUSTO'
      Size = 1
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_DESC_CUSTO: TStringField
      DisplayLabel = 'Tipo Desconto Custo'
      FieldName = 'PRDP_TIPO_DESC_CUSTO'
      Origin = 'PRDP_TIPO_DESC_CUSTO'
      Size = 1
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_DESCONTO_CUSTO: TFMTBCDField
      DisplayLabel = 'Desconto Custo'
      FieldName = 'PRDP_DESCONTO_CUSTO'
      Origin = 'PRDP_DESCONTO_CUSTO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_DESP_CUSTO: TStringField
      DisplayLabel = 'Tipo Despesas Custo'
      FieldName = 'PRDP_TIPO_DESP_CUSTO'
      Origin = 'PRDP_TIPO_DESP_CUSTO'
      Size = 1
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_DESPESAS_CUSTO: TFMTBCDField
      DisplayLabel = 'Frete - Outras Despesas Custo'
      FieldName = 'PRDP_DESPESAS_CUSTO'
      Origin = 'PRDP_DESPESAS_CUSTO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_ST_CUSTO: TStringField
      DisplayLabel = 'Tipo ICMS ST'
      FieldName = 'PRDP_TIPO_ST_CUSTO'
      Origin = 'PRDP_TIPO_ST_CUSTO'
      Size = 1
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_ICMS_ST_CUSTO: TFMTBCDField
      DisplayLabel = 'ICMS ST'
      FieldName = 'PRDP_ICMS_ST_CUSTO'
      Origin = 'PRDP_ICMS_ST_CUSTO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_IPI_CUSTO: TStringField
      DisplayLabel = 'Tipo IPI Custo'
      FieldName = 'PRDP_TIPO_IPI_CUSTO'
      Origin = 'PRDP_TIPO_IPI_CUSTO'
      Size = 1
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_IPI_CUSTO: TFMTBCDField
      DisplayLabel = 'IPI Custo'
      FieldName = 'PRDP_IPI_CUSTO'
      Origin = 'PRDP_IPI_CUSTO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_FCP_CUSTO: TStringField
      DisplayLabel = 'Tipo FCP Custo'
      FieldName = 'PRDP_TIPO_FCP_CUSTO'
      Origin = 'PRDP_TIPO_FCP_CUSTO'
      Size = 1
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_FCP_ST_CUSTO: TFMTBCDField
      DisplayLabel = 'FCP ST Custo'
      FieldName = 'PRDP_FCP_ST_CUSTO'
      Origin = 'PRDP_FCP_ST_CUSTO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_BASE_PRECO: TStringField
      DisplayLabel = 'Base Pre'#231'o'
      FieldName = 'PRDP_BASE_PRECO'
      Origin = 'PRDP_BASE_PRECO'
      Size = 1
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_DESCONTO_PRECO: TFMTBCDField
      DisplayLabel = 'Desconto Pre'#231'o'
      FieldName = 'PRDP_DESCONTO_PRECO'
      Origin = 'PRDP_DESCONTO_PRECO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_IMPOSTOS_PRECO: TFMTBCDField
      DisplayLabel = 'Outros Impostos Venda'
      FieldName = 'PRDP_IMPOSTOS_PRECO'
      Origin = 'PRDP_IMPOSTOS_PRECO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_DESPESAS_PRECO: TFMTBCDField
      DisplayLabel = 'Outras Despesas Venda'
      FieldName = 'PRDP_DESPESAS_PRECO'
      Origin = 'PRDP_DESPESAS_PRECO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_COMISSAO_VENDA: TFMTBCDField
      DisplayLabel = 'Comiss'#227'o Venda'
      FieldName = 'PRDP_COMISSAO_VENDA'
      Origin = 'PRDP_COMISSAO_VENDA'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_LUCRO_DESEJADO: TFMTBCDField
      DisplayLabel = 'Lucro Desejado'
      FieldName = 'PRDP_LUCRO_DESEJADO'
      Origin = 'PRDP_LUCRO_DESEJADO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_CALCULO: TStringField
      DisplayLabel = 'Tipo C'#225'lculo  Pre'#231'o Venda'
      FieldName = 'PRDP_TIPO_CALCULO'
      Origin = 'PRDP_TIPO_CALCULO'
      Size = 1
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_IMPOSTO_CUSTO: TStringField
      DisplayLabel = 'Tipo Imposto Custo'
      FieldName = 'PRDP_TIPO_IMPOSTO_CUSTO'
      Origin = 'PRDP_TIPO_IMPOSTO_CUSTO'
      Size = 1
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_IMPOSTO_CUSTO: TFMTBCDField
      DisplayLabel = 'Imposto Custo'
      FieldName = 'PRDP_IMPOSTO_CUSTO'
      Origin = 'PRDP_IMPOSTO_CUSTO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_ICMS_VENDA: TFMTBCDField
      DisplayLabel = 'ICMS'
      FieldName = 'PRDP_ICMS_VENDA'
      Origin = 'PRDP_ICMS_VENDA'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_CASAS_DECIMAIS: TIntegerField
      DisplayLabel = 'Casas d'#233'cimais'
      FieldName = 'PRDP_CASAS_DECIMAIS'
      Origin = 'PRDP_CASAS_DECIMAIS'
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_ICMS_COMPRA: TFMTBCDField
      DisplayLabel = 'ICMS '#224' recuperar'
      FieldName = 'PRDP_ICMS_COMPRA'
      Origin = 'PRDP_ICMS_COMPRA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 6
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_PIS_VENDA: TFMTBCDField
      DisplayLabel = 'PIS Venda'
      FieldName = 'PRDP_PIS_VENDA'
      Origin = 'PRDP_PIS_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 6
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_COFINS_VENDA: TFMTBCDField
      DisplayLabel = 'COFINS Venda'
      FieldName = 'PRDP_COFINS_VENDA'
      Origin = 'PRDP_COFINS_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 6
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_PIS_COMPRA: TFMTBCDField
      DisplayLabel = 'PIS '#224' recuperar'
      FieldName = 'PRDP_PIS_COMPRA'
      Origin = 'PRDP_PIS_COMPRA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 6
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_COFINS_COMPRA: TFMTBCDField
      DisplayLabel = 'COFINS '#224' recuperar'
      FieldName = 'PRDP_COFINS_COMPRA'
      Origin = 'PRDP_COFINS_COMPRA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 6
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_ICMS_COMPRA: TStringField
      DisplayLabel = 'Tipo ICMS Compra'
      FieldName = 'PRDP_TIPO_ICMS_COMPRA'
      Origin = 'PRDP_TIPO_ICMS_COMPRA'
      Size = 1
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_PIS_COMPRA: TStringField
      DisplayLabel = 'Tipo PIS Compra'
      FieldName = 'PRDP_TIPO_PIS_COMPRA'
      Origin = 'PRDP_TIPO_PIS_COMPRA'
      Size = 1
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_COFINS_COMPRA: TStringField
      DisplayLabel = 'Tipo Cofins Compra'
      FieldName = 'PRDP_TIPO_COFINS_COMPRA'
      Origin = 'PRDP_TIPO_COFINS_COMPRA'
      Size = 1
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_ICMS_VENDA: TStringField
      FieldName = 'PRDP_TIPO_ICMS_VENDA'
      Origin = 'PRDP_TIPO_ICMS_VENDA'
      Size = 1
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_PIS_VENDA: TStringField
      FieldName = 'PRDP_TIPO_PIS_VENDA'
      Origin = 'PRDP_TIPO_PIS_VENDA'
      Size = 1
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_COFINS_VENDA: TStringField
      FieldName = 'PRDP_TIPO_COFINS_VENDA'
      Origin = 'PRDP_TIPO_COFINS_VENDA'
      Size = 1
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_IMPOSTOS_PRECO: TStringField
      FieldName = 'PRDP_TIPO_IMPOSTOS_PRECO'
      Origin = 'PRDP_TIPO_IMPOSTOS_PRECO'
      Size = 1
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_DESPESAS_PRECO: TStringField
      FieldName = 'PRDP_TIPO_DESPESAS_PRECO'
      Origin = 'PRDP_TIPO_DESPESAS_PRECO'
      Size = 1
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_COMISSAO_VENDA: TStringField
      FieldName = 'PRDP_TIPO_COMISSAO_VENDA'
      Origin = 'PRDP_TIPO_COMISSAO_VENDA'
      Size = 1
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_LUCRO_DESEJADO: TStringField
      FieldName = 'PRDP_TIPO_LUCRO_DESEJADO'
      Origin = 'PRDP_TIPO_LUCRO_DESEJADO'
      Size = 1
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_DESCRICAO_CUSTO_1: TStringField
      FieldName = 'PRDP_DESCRICAO_CUSTO_1'
      Origin = 'PRDP_DESCRICAO_CUSTO_1'
      Size = 50
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_CUSTO_1: TStringField
      FieldName = 'PRDP_TIPO_CUSTO_1'
      Origin = 'PRDP_TIPO_CUSTO_1'
      Size = 1
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_VALOR_CUSTO_1: TFMTBCDField
      FieldName = 'PRDP_VALOR_CUSTO_1'
      Origin = 'PRDP_VALOR_CUSTO_1'
      Precision = 18
      Size = 6
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_DESCRICAO_CUSTO_2: TStringField
      FieldName = 'PRDP_DESCRICAO_CUSTO_2'
      Origin = 'PRDP_DESCRICAO_CUSTO_2'
      Size = 50
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_CUSTO_2: TStringField
      FieldName = 'PRDP_TIPO_CUSTO_2'
      Origin = 'PRDP_TIPO_CUSTO_2'
      Size = 1
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_VALOR_CUSTO_2: TFMTBCDField
      FieldName = 'PRDP_VALOR_CUSTO_2'
      Origin = 'PRDP_VALOR_CUSTO_2'
      Precision = 18
      Size = 6
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_DESCRICAO_CUSTO_3: TStringField
      FieldName = 'PRDP_DESCRICAO_CUSTO_3'
      Origin = 'PRDP_DESCRICAO_CUSTO_3'
      Size = 50
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_CUSTO_3: TStringField
      FieldName = 'PRDP_TIPO_CUSTO_3'
      Origin = 'PRDP_TIPO_CUSTO_3'
      Size = 1
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_VALOR_CUSTO_3: TFMTBCDField
      FieldName = 'PRDP_VALOR_CUSTO_3'
      Origin = 'PRDP_VALOR_CUSTO_3'
      Precision = 18
      Size = 6
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_DESCRICAO_VENDA_1: TStringField
      FieldName = 'PRDP_DESCRICAO_VENDA_1'
      Origin = 'PRDP_DESCRICAO_VENDA_1'
      Size = 50
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_VENDA_1: TStringField
      FieldName = 'PRDP_TIPO_VENDA_1'
      Origin = 'PRDP_TIPO_VENDA_1'
      Size = 1
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_VALOR_VENDA_1: TFMTBCDField
      FieldName = 'PRDP_VALOR_VENDA_1'
      Origin = 'PRDP_VALOR_VENDA_1'
      Precision = 18
      Size = 6
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_DESCRICAO_VENDA_2: TStringField
      FieldName = 'PRDP_DESCRICAO_VENDA_2'
      Origin = 'PRDP_DESCRICAO_VENDA_2'
      Size = 50
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_VENDA_2: TStringField
      FieldName = 'PRDP_TIPO_VENDA_2'
      Origin = 'PRDP_TIPO_VENDA_2'
      Size = 1
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_VALOR_VENDA_2: TFMTBCDField
      FieldName = 'PRDP_VALOR_VENDA_2'
      Origin = 'PRDP_VALOR_VENDA_2'
      Precision = 18
      Size = 6
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_DESCRICAO_VENDA_3: TStringField
      FieldName = 'PRDP_DESCRICAO_VENDA_3'
      Origin = 'PRDP_DESCRICAO_VENDA_3'
      Size = 50
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_VENDA_3: TStringField
      FieldName = 'PRDP_TIPO_VENDA_3'
      Origin = 'PRDP_TIPO_VENDA_3'
      Size = 1
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_VALOR_VENDA_3: TFMTBCDField
      FieldName = 'PRDP_VALOR_VENDA_3'
      Origin = 'PRDP_VALOR_VENDA_3'
      Precision = 18
      Size = 6
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_BUSCAR_COMPOSICAO_PRECO: TStringField
      FieldName = 'PRDP_BUSCAR_COMPOSICAO_PRECO'
      Origin = 'PRDP_BUSCAR_COMPOSICAO_PRECO'
      Size = 1
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_FORMULA_CUSTO_1: TIntegerField
      FieldName = 'PRDP_FORMULA_CUSTO_1'
      Origin = 'PRDP_FORMULA_CUSTO_1'
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_FORMULA_CUSTO_2: TIntegerField
      FieldName = 'PRDP_FORMULA_CUSTO_2'
      Origin = 'PRDP_FORMULA_CUSTO_2'
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_FORMULA_CUSTO_3: TIntegerField
      FieldName = 'PRDP_FORMULA_CUSTO_3'
      Origin = 'PRDP_FORMULA_CUSTO_3'
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_FORMULA_VENDA_1: TIntegerField
      FieldName = 'PRDP_FORMULA_VENDA_1'
      Origin = 'PRDP_FORMULA_VENDA_1'
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_FORMULA_VENDA_2: TIntegerField
      FieldName = 'PRDP_FORMULA_VENDA_2'
      Origin = 'PRDP_FORMULA_VENDA_2'
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_FORMULA_VENDA_3: TIntegerField
      FieldName = 'PRDP_FORMULA_VENDA_3'
      Origin = 'PRDP_FORMULA_VENDA_3'
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_TIPO_BCICMS_COMPRA: TStringField
      DisplayLabel = 'Tipo BC ICMS'
      FieldName = 'PRDP_TIPO_BCICMS_COMPRA'
      Origin = 'PRDP_TIPO_BCICMS_COMPRA'
      Size = 1
    end
    object fdmtbPROD_COMP_PRECO_ALTERARPRDP_FORMULA_BCICMS: TIntegerField
      DisplayLabel = 'F'#243'rmula BC ICMS'
      FieldName = 'PRDP_FORMULA_BCICMS'
      Origin = 'PRDP_FORMULA_BCICMS'
    end
  end
end
