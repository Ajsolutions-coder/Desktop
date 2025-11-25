object DMCostureiro: TDMCostureiro
  OldCreateOrder = False
  Height = 291
  Width = 543
  object fdtransCostureiro: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 40
  end
  object fdqryLISTA_COSTUREIRO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtransCostureiro
    SQL.Strings = (
      'select '
      '    tb_costureiro.cost_empresa,'
      '    tb_costureiro.cost_id,'
      '    tb_costureiro.cost_nome,'
      '    tb_costureiro.cost_local'
      ''
      'from tb_costureiro'
      ''
      'where '
      '   ('
      '      (tb_costureiro.cost_empresa = :cost_empresa)'
      '   )'
      'order by tb_costureiro.cost_id desc')
    Left = 80
    Top = 120
    ParamData = <
      item
        Name = 'COST_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_COSTUREIROCOST_EMPRESA: TIntegerField
      FieldName = 'COST_EMPRESA'
      Origin = 'COST_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_COSTUREIROCOST_ID: TIntegerField
      Alignment = taCenter
      FieldName = 'COST_ID'
      Origin = 'COST_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_COSTUREIROCOST_NOME: TStringField
      FieldName = 'COST_NOME'
      Origin = 'COST_NOME'
      Size = 30
    end
    object fdqryLISTA_COSTUREIROCOST_LOCAL: TStringField
      FieldName = 'COST_LOCAL'
      Origin = 'COST_LOCAL'
    end
  end
  object dsLISTA_COSTUREIRO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_COSTUREIRO
    Left = 80
    Top = 200
  end
  object fdqryTB_COSTUREIRO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtransCostureiro
    SQL.Strings = (
      'select '
      '    tb_costureiro.cost_empresa,'
      '    tb_costureiro.cost_id,'
      '    tb_costureiro.cost_nome,'
      '    tb_costureiro.cost_local'
      ''
      'from tb_costureiro'
      ''
      'where '
      ''
      '   ('
      '      (tb_costureiro.cost_id = :cost_id)'
      '   and '
      '      (tb_costureiro.cost_empresa = :cost_empresa)'
      '   )'
      'order by tb_costureiro.cost_id')
    Left = 232
    Top = 120
    ParamData = <
      item
        Name = 'COST_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'COST_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_COSTUREIROCOST_EMPRESA: TIntegerField
      FieldName = 'COST_EMPRESA'
      Origin = 'COST_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_COSTUREIROCOST_ID: TIntegerField
      Alignment = taCenter
      FieldName = 'COST_ID'
      Origin = 'COST_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_COSTUREIROCOST_NOME: TStringField
      FieldName = 'COST_NOME'
      Origin = 'COST_NOME'
      Size = 30
    end
    object fdqryTB_COSTUREIROCOST_LOCAL: TStringField
      FieldName = 'COST_LOCAL'
      Origin = 'COST_LOCAL'
    end
  end
  object dsTB_COSTUREIRO: TDataSource
    DataSet = fdqryTB_COSTUREIRO
    Left = 232
    Top = 200
  end
  object fdqryPESQUISA_COSTUREIRO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtransCostureiro
    SQL.Strings = (
      'select '
      '    tb_costureiro.cost_empresa,'
      '    tb_costureiro.cost_id,'
      '    tb_costureiro.cost_nome'
      'from tb_costureiro'
      ''
      'where '
      '  '
      '   ('
      '      (tb_costureiro.cost_empresa = :cost_empresa)'
      '   )'
      'order by tb_costureiro.cost_nome')
    Left = 408
    Top = 120
    ParamData = <
      item
        Name = 'COST_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_COSTUREIROCOST_EMPRESA: TIntegerField
      FieldName = 'COST_EMPRESA'
      Origin = 'COST_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_COSTUREIROCOST_ID: TIntegerField
      FieldName = 'COST_ID'
      Origin = 'COST_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_COSTUREIROCOST_NOME: TStringField
      FieldName = 'COST_NOME'
      Origin = 'COST_NOME'
      Size = 30
    end
  end
  object dsPESQUISA_COSTUREIRO: TDataSource
    DataSet = fdqryPESQUISA_COSTUREIRO
    Left = 408
    Top = 200
  end
end
