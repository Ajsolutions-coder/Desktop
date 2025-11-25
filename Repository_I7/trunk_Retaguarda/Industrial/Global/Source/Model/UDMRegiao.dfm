object DMRegiao: TDMRegiao
  OldCreateOrder = False
  Height = 299
  Width = 571
  object fdtrnsRegiao: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 88
    Top = 24
  end
  object fdqryLISTA_REGIAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRegiao
    SQL.Strings = (
      'select '
      '    tb_regiao.reg_id,'
      '    tb_regiao.reg_descricao'
      'from tb_regiao'
      ' order by tb_regiao.reg_descricao ')
    Left = 80
    Top = 112
    object fdqryLISTA_REGIAOREG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'REG_ID'
      Origin = 'REG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REGIAOREG_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'REG_DESCRICAO'
      Origin = 'REG_DESCRICAO'
      Required = True
      Size = 100
    end
  end
  object fdqryTB_REGIAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRegiao
    SQL.Strings = (
      'select '
      '    tb_regiao.reg_id,'
      '    tb_regiao.reg_descricao'
      'from tb_regiao'
      'where '
      '   ('
      '      (tb_regiao.reg_id = :reg_id)'
      '   )')
    Left = 224
    Top = 112
    ParamData = <
      item
        Name = 'REG_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_REGIAOREG_ID: TIntegerField
      FieldName = 'REG_ID'
      Origin = 'REG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_REGIAOREG_DESCRICAO: TStringField
      FieldName = 'REG_DESCRICAO'
      Origin = 'REG_DESCRICAO'
      Required = True
      Size = 100
    end
  end
  object dsLISTA_REGIAO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_REGIAO
    Left = 80
    Top = 172
  end
  object dsTB_REGIAO: TDataSource
    DataSet = fdqryTB_REGIAO
    Left = 224
    Top = 176
  end
  object fdqryPESQUISA_REGIAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRegiao
    SQL.Strings = (
      'select '
      '    tb_regiao.reg_id,'
      '    tb_regiao.reg_descricao'
      'from tb_regiao'
      ' order by tb_regiao.reg_descricao ')
    Left = 381
    Top = 112
    object fdqryPESQUISA_REGIAOREG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'REG_ID'
      Origin = 'REG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_REGIAOREG_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'REG_DESCRICAO'
      Origin = 'REG_DESCRICAO'
      Required = True
      Size = 100
    end
  end
  object dsPESQUISA_REGIAO: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_REGIAO
    Left = 381
    Top = 176
  end
end
