object DMProdutoPreco: TDMProdutoPreco
  Height = 480
  Width = 640
  object fdqryTB_PRODUTO_PRECO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMProduto.fdtrnsProduto
    SQL.Strings = (
      'select * from tb_produto_preco'
      'where '
      'tb_produto_preco.prdp_produto = :prdp_produto'
      'and'
      'tb_produto_preco.prdp_empresa = :prdp_empresa')
    Left = 152
    Top = 88
    ParamData = <
      item
        Name = 'PRDP_PRODUTO'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDP_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryTB_PRODUTO_PRECOPRDP_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PRDP_PRODUTO'
      Origin = 'PRDP_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_PRECOPRDP_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'PRDP_EMPRESA'
      Origin = 'PRDP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_PRECOPRDP_CUSTO_AQUISICAO: TFMTBCDField
      DisplayLabel = 'Custo Aquisi'#231#227'o'
      FieldName = 'PRDP_CUSTO_AQUISICAO'
      Origin = 'PRDP_CUSTO_AQUISICAO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECOPRDP_CUSTO_CONTABIL: TFMTBCDField
      DisplayLabel = 'Custo Cont'#225'bil'
      FieldName = 'PRDP_CUSTO_CONTABIL'
      Origin = 'PRDP_CUSTO_CONTABIL'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECOPRDP_CUSTO_TOTAL: TFMTBCDField
      DisplayLabel = 'Custo Atual'
      FieldName = 'PRDP_CUSTO_TOTAL'
      Origin = 'PRDP_CUSTO_TOTAL'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECOPRDP_VALOR_LUCRO: TFMTBCDField
      DisplayLabel = 'Valor Lucro'
      FieldName = 'PRDP_VALOR_LUCRO'
      Origin = 'PRDP_VALOR_LUCRO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECOPRDP_PRECO_COMPRA: TFMTBCDField
      DisplayLabel = 'Pre'#231'o Compra'
      FieldName = 'PRDP_PRECO_COMPRA'
      Origin = 'PRDP_PRECO_COMPRA'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECOPRDP_PRECO_VENDA: TFMTBCDField
      DisplayLabel = 'Pre'#231'o de Venda'
      FieldName = 'PRDP_PRECO_VENDA'
      Origin = 'PRDP_PRECO_VENDA'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECOPRDP_MARKUP: TBCDField
      DisplayLabel = 'Markup'
      FieldName = 'PRDP_MARKUP'
      Origin = 'PRDP_MARKUP'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_PRECOPRDP_PRECO_MINIMO: TFMTBCDField
      DisplayLabel = 'Pre'#231'o M'#237'nimo'
      FieldName = 'PRDP_PRECO_MINIMO'
      Origin = 'PRDP_PRECO_MINIMO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECOPRDP_MARGEM_CONTRIBUICAO: TFMTBCDField
      DisplayLabel = 'Margem Contribui'#231#227'o'
      FieldName = 'PRDP_MARGEM_CONTRIBUICAO'
      Origin = 'PRDP_MARGEM_CONTRIBUICAO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECOPRDP_PRECO_MINIMO_PERC: TFMTBCDField
      DisplayLabel = 'Pre'#231'o M'#237'nimo (%)'
      FieldName = 'PRDP_PRECO_MINIMO_PERC'
      Origin = 'PRDP_PRECO_MINIMO_PERC'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
  end
  object dsTB_PRODUTO_PRECO: TDataSource
    DataSet = fdqryTB_PRODUTO_PRECO
    Left = 152
    Top = 144
  end
  object fdqryLISTA_PRODUTO_PRECO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMProduto.fdtrnsProduto
    SQL.Strings = (
      'select'
      'tb_produto_preco.prdp_produto,'
      'tb_produto_preco.prdp_empresa,'
      'tb_produto_preco.prdp_custo_aquisicao,'
      'tb_produto_preco.prdp_custo_contabil,'
      'tb_produto_preco.prdp_custo_total,'
      'tb_produto_preco.prdp_valor_lucro,'
      'tb_produto_preco.prdp_preco_compra,'
      'tb_produto_preco.prdp_preco_venda,'
      'tb_produto_preco.prdp_markup,'
      'tb_produto_preco.prdp_preco_minimo,'
      'tb_produto_preco.prdp_margem_contribuicao,'
      'tb_produto_preco.prdp_preco_minimo_perc,'
      'tb_empresa.emp_fantasia,'
      'tb_empresa.emp_razao_social'
      'from tb_produto_preco'
      
        'inner join tb_empresa on tb_empresa.emp_id = tb_produto_preco.pr' +
        'dp_empresa'
      
        'inner join tb_produto_conf on tb_produto_conf.pc_empresa = tb_pr' +
        'oduto_preco.prdp_empresa'
      'where '
      'tb_produto_preco.prdp_produto = :prdp_produto'
      'and'
      'tb_produto_preco.prdp_empresa <> :prdp_empresa'
      'and'
      'tb_produto_conf.pc_preco_por_empresa = '#39'S'#39
      '')
    Left = 336
    Top = 88
    ParamData = <
      item
        Name = 'PRDP_PRODUTO'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDP_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryLISTA_PRODUTO_PRECOPRDP_PRODUTO: TIntegerField
      FieldName = 'PRDP_PRODUTO'
      Origin = 'PRDP_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_PRECOPRDP_EMPRESA: TIntegerField
      FieldName = 'PRDP_EMPRESA'
      Origin = 'PRDP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_PRECOPRDP_CUSTO_AQUISICAO: TFMTBCDField
      FieldName = 'PRDP_CUSTO_AQUISICAO'
      Origin = 'PRDP_CUSTO_AQUISICAO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_PRECOPRDP_CUSTO_CONTABIL: TFMTBCDField
      FieldName = 'PRDP_CUSTO_CONTABIL'
      Origin = 'PRDP_CUSTO_CONTABIL'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_PRECOPRDP_CUSTO_TOTAL: TFMTBCDField
      FieldName = 'PRDP_CUSTO_TOTAL'
      Origin = 'PRDP_CUSTO_TOTAL'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_PRECOPRDP_VALOR_LUCRO: TFMTBCDField
      FieldName = 'PRDP_VALOR_LUCRO'
      Origin = 'PRDP_VALOR_LUCRO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_PRECOPRDP_PRECO_COMPRA: TFMTBCDField
      FieldName = 'PRDP_PRECO_COMPRA'
      Origin = 'PRDP_PRECO_COMPRA'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_PRECOPRDP_PRECO_VENDA: TFMTBCDField
      FieldName = 'PRDP_PRECO_VENDA'
      Origin = 'PRDP_PRECO_VENDA'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_PRECOPRDP_MARKUP: TBCDField
      FieldName = 'PRDP_MARKUP'
      Origin = 'PRDP_MARKUP'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_PRECOPRDP_PRECO_MINIMO: TFMTBCDField
      FieldName = 'PRDP_PRECO_MINIMO'
      Origin = 'PRDP_PRECO_MINIMO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_PRECOPRDP_MARGEM_CONTRIBUICAO: TFMTBCDField
      FieldName = 'PRDP_MARGEM_CONTRIBUICAO'
      Origin = 'PRDP_MARGEM_CONTRIBUICAO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_PRECOPRDP_PRECO_MINIMO_PERC: TFMTBCDField
      FieldName = 'PRDP_PRECO_MINIMO_PERC'
      Origin = 'PRDP_PRECO_MINIMO_PERC'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PRODUTO_PRECOEMP_FANTASIA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_FANTASIA'
      Origin = 'EMP_FANTASIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_PRODUTO_PRECOEMP_RAZAO_SOCIAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_RAZAO_SOCIAL'
      Origin = 'EMP_RAZAO_SOCIAL'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_PRODUTO_PRECOFC_PRECO_VENDA: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'FC_PRECO_VENDA'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_PRODUTO_PRECOFC_MARKUP: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_MARKUP'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
  end
  object dsLISTA_PRODUTO_PRECO: TDataSource
    DataSet = fdqryLISTA_PRODUTO_PRECO
    Left = 336
    Top = 144
  end
end
