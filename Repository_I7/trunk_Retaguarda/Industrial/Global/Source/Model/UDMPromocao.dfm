object DMPromocao: TDMPromocao
  OldCreateOrder = False
  Height = 607
  Width = 869
  object fdqryLISTA_PRODUTO_PROMOCAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMProduto.fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto_promocao.prdm_empresa,'
      '    tb_produto_promocao.prdm_produto,'
      '    tb_produto_promocao.prdm_sequencia,'
      '    tb_produto_promocao.prdm_qtde_ini,'
      '    tb_produto_promocao.prdm_qtde_fim,'
      '    tb_produto_promocao.prdm_valor_prom'
      'from tb_produto_promocao'
      'where '
      '   ('
      '      (tb_produto_promocao.prdm_empresa = :prdm_empresa)'
      '   and '
      '      (tb_produto_promocao.prdm_produto = :prdm_produto)'
      '   )'
      '   order by tb_produto_promocao.prdm_qtde_ini')
    Left = 157
    Top = 61
    ParamData = <
      item
        Name = 'PRDM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDM_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PRODUTO_PROMOCAOPRDM_EMPRESA: TIntegerField
      FieldName = 'PRDM_EMPRESA'
      Origin = 'PRDM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_PROMOCAOPRDM_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PRDM_PRODUTO'
      Origin = 'PRDM_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_PROMOCAOPRDM_SEQUENCIA: TSmallintField
      DisplayLabel = 'Seq.'
      FieldName = 'PRDM_SEQUENCIA'
      Origin = 'PRDM_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_PROMOCAOPRDM_QTDE_INI: TBCDField
      DisplayLabel = 'Qtde Inicial'
      FieldName = 'PRDM_QTDE_INI'
      Origin = 'PRDM_QTDE_INI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_PROMOCAOPRDM_QTDE_FIM: TBCDField
      DisplayLabel = 'Qtde Final'
      FieldName = 'PRDM_QTDE_FIM'
      Origin = 'PRDM_QTDE_FIM'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_PROMOCAOPRDM_VALOR_PROM: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'PRDM_VALOR_PROM'
      Origin = 'PRDM_VALOR_PROM'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
  end
  object dsLISTA_PRODUTO_PROMOCAO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PRODUTO_PROMOCAO
    Left = 157
    Top = 108
  end
  object dsTB_PRODUTO_PROMOCAO: TDataSource
    DataSet = fdqryTB_PRODUTO_PROMOCAO
    Left = 160
    Top = 204
  end
  object fdqryTB_PRODUTO_PROMOCAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMProduto.fdtrnsProduto
    SQL.Strings = (
      'select '
      '    tb_produto_promocao.prdm_empresa,'
      '    tb_produto_promocao.prdm_produto,'
      '    tb_produto_promocao.prdm_sequencia,'
      '    tb_produto_promocao.prdm_qtde_ini,'
      '    tb_produto_promocao.prdm_qtde_fim,'
      '    tb_produto_promocao.prdm_valor_prom'
      'from tb_produto_promocao'
      'where '
      '   ('
      '      (tb_produto_promocao.prdm_empresa = :prdm_empresa)'
      '   and '
      '      (tb_produto_promocao.prdm_produto = :prdm_produto)'
      '   and '
      '      (tb_produto_promocao.prdm_sequencia = :prdm_sequencia)'
      '   )'
      '')
    Left = 160
    Top = 157
    ParamData = <
      item
        Name = 'PRDM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDM_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PRDM_SEQUENCIA'
        DataType = ftSmallint
        ParamType = ptInput
      end>
    object fdqryTB_PRODUTO_PROMOCAOPRDM_EMPRESA: TIntegerField
      FieldName = 'PRDM_EMPRESA'
      Origin = 'PRDM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_PROMOCAOPRDM_PRODUTO: TIntegerField
      FieldName = 'PRDM_PRODUTO'
      Origin = 'PRDM_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_PROMOCAOPRDM_SEQUENCIA: TSmallintField
      FieldName = 'PRDM_SEQUENCIA'
      Origin = 'PRDM_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_PROMOCAOPRDM_QTDE_INI: TBCDField
      FieldName = 'PRDM_QTDE_INI'
      Origin = 'PRDM_QTDE_INI'
      Precision = 18
    end
    object fdqryTB_PRODUTO_PROMOCAOPRDM_QTDE_FIM: TBCDField
      FieldName = 'PRDM_QTDE_FIM'
      Origin = 'PRDM_QTDE_FIM'
      Precision = 18
    end
    object fdqryTB_PRODUTO_PROMOCAOPRDM_VALOR_PROM: TBCDField
      FieldName = 'PRDM_VALOR_PROM'
      Origin = 'PRDM_VALOR_PROM'
      Precision = 18
    end
  end
  object fdqryLISTA_PROMO_DIA_SEMANA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMProduto.fdtrnsProduto
    SQL.Strings = (
      'select'
      '    ps.*'
      'from tb_promocao_semana ps'
      'where '
      '   ('
      '      (ps.pros_empresa = :pros_empresa)'
      '   and '
      '      (ps.pros_produto = :pros_produto)'
      '   )'
      '   order by ps.pros_dia_semana')
    Left = 389
    Top = 69
    ParamData = <
      item
        Name = 'PROS_EMPRESA'
        ParamType = ptInput
      end
      item
        Name = 'PROS_PRODUTO'
        ParamType = ptInput
      end>
    object fdqryLISTA_PROMO_DIA_SEMANAPROS_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'PROS_EMPRESA'
      Origin = 'PROS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PROMO_DIA_SEMANAPROS_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PROS_PRODUTO'
      Origin = 'PROS_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PROMO_DIA_SEMANAPROS_SEQUENCIA: TSmallintField
      DisplayLabel = 'Seq.]'
      FieldName = 'PROS_SEQUENCIA'
      Origin = 'PROS_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PROMO_DIA_SEMANAPROS_HR_INICIAL: TTimeField
      DisplayLabel = 'Hr. Inicial'
      FieldName = 'PROS_HR_INICIAL'
      Origin = 'PROS_HR_INICIAL'
    end
    object fdqryLISTA_PROMO_DIA_SEMANAPROS_HR_FINAL: TTimeField
      DisplayLabel = 'Hr. Final'
      FieldName = 'PROS_HR_FINAL'
      Origin = 'PROS_HR_FINAL'
    end
    object fdqryLISTA_PROMO_DIA_SEMANAPROS_DIA_SEMANA: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Dia da Semana'
      FieldName = 'PROS_DIA_SEMANA'
      Origin = 'PROS_DIA_SEMANA'
    end
    object fdqryLISTA_PROMO_DIA_SEMANAPROS_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o de Venda'
      FieldName = 'PROS_PRECO_VENDA'
      Origin = 'PROS_PRECO_VENDA'
      Precision = 18
    end
    object fdqryLISTA_PROMO_DIA_SEMANAPROS_TIPO_PRECO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'PROS_TIPO_PRECO'
      Origin = 'PROS_TIPO_PRECO'
      Size = 1
    end
  end
  object dsLISTA_PROMO_DIA_SEMANA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PROMO_DIA_SEMANA
    Left = 389
    Top = 116
  end
  object fdqryTB_PROMO_DIA_SEMANA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMProduto.fdtrnsProduto
    SQL.Strings = (
      'select '
      '    ps.*'
      'from tb_promocao_semana ps'
      'where '
      '   ('
      '      (ps.pros_empresa = :pros_empresa)'
      '   and '
      '      (ps.pros_produto = :pros_produto)'
      '   and '
      '      (ps.pros_sequencia = :pros_sequencia)'
      '   )'
      '')
    Left = 400
    Top = 165
    ParamData = <
      item
        Name = 'PROS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PROS_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PROS_SEQUENCIA'
        DataType = ftSmallint
        ParamType = ptInput
      end>
    object fdqryTB_PROMO_DIA_SEMANAPROS_EMPRESA: TIntegerField
      FieldName = 'PROS_EMPRESA'
      Origin = 'PROS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PROMO_DIA_SEMANAPROS_PRODUTO: TIntegerField
      FieldName = 'PROS_PRODUTO'
      Origin = 'PROS_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PROMO_DIA_SEMANAPROS_SEQUENCIA: TSmallintField
      FieldName = 'PROS_SEQUENCIA'
      Origin = 'PROS_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PROMO_DIA_SEMANAPROS_HR_INICIAL: TTimeField
      FieldName = 'PROS_HR_INICIAL'
      Origin = 'PROS_HR_INICIAL'
    end
    object fdqryTB_PROMO_DIA_SEMANAPROS_HR_FINAL: TTimeField
      FieldName = 'PROS_HR_FINAL'
      Origin = 'PROS_HR_FINAL'
    end
    object fdqryTB_PROMO_DIA_SEMANAPROS_DIA_SEMANA: TIntegerField
      FieldName = 'PROS_DIA_SEMANA'
      Origin = 'PROS_DIA_SEMANA'
    end
    object fdqryTB_PROMO_DIA_SEMANAPROS_PRECO_VENDA: TBCDField
      FieldName = 'PROS_PRECO_VENDA'
      Origin = 'PROS_PRECO_VENDA'
      Precision = 18
    end
    object fdqryTB_PROMO_DIA_SEMANAPROS_TIPO_PRECO: TStringField
      FieldName = 'PROS_TIPO_PRECO'
      Origin = 'PROS_TIPO_PRECO'
      Size = 1
    end
  end
  object dsTB_PROMO_DIA_SEMANA: TDataSource
    DataSet = fdqryTB_PROMO_DIA_SEMANA
    Left = 392
    Top = 212
  end
end
