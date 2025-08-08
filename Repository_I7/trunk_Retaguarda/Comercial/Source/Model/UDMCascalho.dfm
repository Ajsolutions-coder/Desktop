object DMCascalho: TDMCascalho
  OldCreateOrder = False
  Height = 302
  Width = 738
  object fdtrnsCascalho: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 32
  end
  object fdqryLISTA_CASCALHO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCascalho
    SQL.Strings = (
      'select '
      '    tb_cascalho.cas_empresa,'
      '    tb_cascalho.cas_cascalho_id,'
      '    tb_cascalho.cas_descricao,'
      '    tb_cascalho.cas_status'
      'from tb_cascalho'
      ' where'
      '   (tb_cascalho.cas_empresa =:cas_empresa)'
      ' order by tb_cascalho.cas_descricao')
    Left = 80
    Top = 104
    ParamData = <
      item
        Name = 'CAS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CASCALHOCAS_EMPRESA: TIntegerField
      FieldName = 'CAS_EMPRESA'
      Origin = 'CAS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CASCALHOCAS_CASCALHO_ID: TIntegerField
      Alignment = taCenter
      FieldName = 'CAS_CASCALHO_ID'
      Origin = 'CAS_CASCALHO_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CASCALHOCAS_DESCRICAO: TStringField
      FieldName = 'CAS_DESCRICAO'
      Origin = 'CAS_DESCRICAO'
      Size = 30
    end
    object fdqryLISTA_CASCALHOCAS_STATUS: TStringField
      FieldName = 'CAS_STATUS'
      Origin = 'CAS_STATUS'
      Size = 7
    end
  end
  object fdqryTB_CASCALHO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCascalho
    SQL.Strings = (
      'select '
      '    tb_cascalho.cas_empresa,'
      '    tb_cascalho.cas_cascalho_id,'
      '    tb_cascalho.cas_descricao,'
      '    tb_cascalho.cas_status'
      'from tb_cascalho'
      'where '
      '   ('
      '      (tb_cascalho.cas_empresa = :cas_empresa)'
      '   and '
      '      (tb_cascalho.cas_cascalho_id = :cas_cascalho_id)'
      '   )'
      'order by tb_cascalho.cas_descricao')
    Left = 224
    Top = 104
    ParamData = <
      item
        Name = 'CAS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CAS_CASCALHO_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CASCALHOCAS_EMPRESA: TIntegerField
      FieldName = 'CAS_EMPRESA'
      Origin = 'CAS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CASCALHOCAS_CASCALHO_ID: TIntegerField
      FieldName = 'CAS_CASCALHO_ID'
      Origin = 'CAS_CASCALHO_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CASCALHOCAS_DESCRICAO: TStringField
      FieldName = 'CAS_DESCRICAO'
      Origin = 'CAS_DESCRICAO'
      Size = 30
    end
    object fdqryTB_CASCALHOCAS_STATUS: TStringField
      FieldName = 'CAS_STATUS'
      Origin = 'CAS_STATUS'
      Size = 7
    end
  end
  object dsLISTA_CASCALHO: TDataSource
    DataSet = fdqryLISTA_CASCALHO
    Left = 80
    Top = 168
  end
  object dsTB_CASCALHO: TDataSource
    DataSet = fdqryTB_CASCALHO
    Left = 224
    Top = 168
  end
  object fdqryPESQUISA_CASCALHO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCascalho
    SQL.Strings = (
      'select '
      '   '
      '    tb_cascalho.cas_cascalho_id,'
      '    tb_cascalho.cas_descricao'
      '    '
      'from tb_cascalho'
      'where '
      '   ('
      '      (tb_cascalho.cas_empresa = :cas_empresa)   '
      '   )'
      'order by tb_cascalho.cas_descricao')
    Left = 356
    Top = 103
    ParamData = <
      item
        Name = 'CAS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_CASCALHOCAS_CASCALHO_ID: TIntegerField
      FieldName = 'CAS_CASCALHO_ID'
      Origin = 'CAS_CASCALHO_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CASCALHOCAS_DESCRICAO: TStringField
      FieldName = 'CAS_DESCRICAO'
      Origin = 'CAS_DESCRICAO'
      Size = 30
    end
  end
  object dsPESQUISA_CASCALHO: TDataSource
    DataSet = fdqryPESQUISA_CASCALHO
    Left = 356
    Top = 167
  end
end
