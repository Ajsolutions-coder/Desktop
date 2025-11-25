object DMProdModoPreparo: TDMProdModoPreparo
  OldCreateOrder = False
  Height = 323
  Width = 524
  object fdtrnsProdModoPreparo: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 85
    Top = 32
  end
  object fdqryLISTA_MODO_PREPARO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProdModoPreparo
    SQL.Strings = (
      'select '
      '    tb_produto_modo_preparo.prmp_empresa,'
      '    tb_produto_modo_preparo.prmp_produto,'
      '    tb_produto_modo_preparo.prmp_modo_preparo,'
      '    tb_modo_preparado.mdp_descricao'
      'from tb_produto_modo_preparo'
      
        '   left outer join tb_modo_preparado on (tb_produto_modo_preparo' +
        '.prmp_empresa = tb_modo_preparado.mdp_empresa) and (tb_produto_m' +
        'odo_preparo.prmp_modo_preparo = tb_modo_preparado.mdp_id)'
      'where'
      '   ('
      '      (tb_produto_modo_preparo.prmp_empresa = :prmp_empresa)'
      '   and '
      '      (tb_produto_modo_preparo.prmp_produto = :prmp_produto)'
      '   )'
      'order by tb_modo_preparado.mdp_descricao')
    Left = 85
    Top = 104
    ParamData = <
      item
        Name = 'PRMP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRMP_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_MODO_PREPAROPRMP_EMPRESA: TIntegerField
      FieldName = 'PRMP_EMPRESA'
      Origin = 'PRMP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MODO_PREPAROPRMP_PRODUTO: TIntegerField
      FieldName = 'PRMP_PRODUTO'
      Origin = 'PRMP_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MODO_PREPAROPRMP_MODO_PREPARO: TIntegerField
      FieldName = 'PRMP_MODO_PREPARO'
      Origin = 'PRMP_MODO_PREPARO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MODO_PREPAROMDP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'MDP_DESCRICAO'
      Origin = 'MDP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryTB_MODO_PREPARO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProdModoPreparo
    SQL.Strings = (
      'select '
      '    tb_produto_modo_preparo.prmp_empresa,'
      '    tb_produto_modo_preparo.prmp_produto,'
      '    tb_produto_modo_preparo.prmp_modo_preparo'
      'from tb_produto_modo_preparo'
      'where '
      '   ('
      '      (tb_produto_modo_preparo.prmp_empresa = :prmp_empresa)'
      '   and '
      '      (tb_produto_modo_preparo.prmp_produto = :prmp_produto)'
      '   and '
      
        '      (tb_produto_modo_preparo.prmp_modo_preparo = :prmp_modo_pr' +
        'eparo)'
      '   )')
    Left = 246
    Top = 104
    ParamData = <
      item
        Name = 'PRMP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PRMP_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PRMP_MODO_PREPARO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_MODO_PREPAROPRMP_EMPRESA: TIntegerField
      FieldName = 'PRMP_EMPRESA'
      Origin = 'PRMP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_MODO_PREPAROPRMP_PRODUTO: TIntegerField
      FieldName = 'PRMP_PRODUTO'
      Origin = 'PRMP_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_MODO_PREPAROPRMP_MODO_PREPARO: TIntegerField
      FieldName = 'PRMP_MODO_PREPARO'
      Origin = 'PRMP_MODO_PREPARO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
  end
  object dsLISTA_MODO_PREPARO: TDataSource
    DataSet = fdqryLISTA_MODO_PREPARO
    Left = 85
    Top = 168
  end
  object dsTB_MODO_PREPARO: TDataSource
    DataSet = fdqryTB_MODO_PREPARO
    Left = 246
    Top = 168
  end
end
