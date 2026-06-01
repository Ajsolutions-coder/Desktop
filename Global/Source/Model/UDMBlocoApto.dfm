object DMBlocoApto: TDMBlocoApto
  Height = 480
  Width = 640
  object fdtrnsBlocoApto: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 72
    Top = 24
  end
  object fdqryLISTA_BLOCO_APTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBlocoApto
    SQL.Strings = (
      'SELECT'
      '  B.*'
      'FROM TB_BLOCO_APTO B'
      'WHERE'
      '    (B.BAP_EMPRESA = :BAP_EMPRESA)'
      'ORDER BY B.BAP_BLOCO')
    Left = 72
    Top = 76
    ParamData = <
      item
        Name = 'BAP_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryLISTA_BLOCO_APTOBAP_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'BAP_EMPRESA'
      Origin = 'BAP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BLOCO_APTOBAP_BLOCO: TIntegerField
      DisplayLabel = 'Bloco'
      FieldName = 'BAP_BLOCO'
      Origin = 'BAP_BLOCO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BLOCO_APTOBAP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'BAP_DESCRICAO'
      Origin = 'BAP_DESCRICAO'
      Size = 50
    end
  end
  object dsLISTA_BLOCO_APTO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BLOCO_APTO
    Left = 72
    Top = 127
  end
  object fdqryTB_BLOCO_APTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBlocoApto
    SQL.Strings = (
      'SELECT'
      '  B.*'
      'FROM TB_BLOCO_APTO B'
      'WHERE'
      '    (B.BAP_EMPRESA = :BAP_EMPRESA)'
      '  AND'
      '    (B.BAP_BLOCO = :BAP_BLOCO)')
    Left = 221
    Top = 76
    ParamData = <
      item
        Name = 'BAP_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
      end
      item
        Name = 'BAP_BLOCO'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryTB_BLOCO_APTOBAP_EMPRESA: TIntegerField
      FieldName = 'BAP_EMPRESA'
      Origin = 'BAP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BLOCO_APTOBAP_BLOCO: TIntegerField
      FieldName = 'BAP_BLOCO'
      Origin = 'BAP_BLOCO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BLOCO_APTOBAP_DESCRICAO: TStringField
      FieldName = 'BAP_DESCRICAO'
      Origin = 'BAP_DESCRICAO'
      Size = 50
    end
  end
  object dsTB_BLOCO_APTO: TDataSource
    AutoEdit = False
    DataSet = fdqryTB_BLOCO_APTO
    Left = 221
    Top = 127
  end
  object dsPESQUISAR_BLOCO: TDataSource
    DataSet = fdqryPESQUISAR_BLOCO
    Left = 366
    Top = 128
  end
  object fdqryPESQUISAR_BLOCO: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'SELECT'
      '  B.BAP_BLOCO,'
      '  B.BAP_DESCRICAO'
      'FROM TB_BLOCO_APTO B'
      'WHERE'
      '    (B.BAP_EMPRESA = :BAP_EMPRESA)'
      'ORDER BY B.BAP_BLOCO')
    Left = 366
    Top = 76
    ParamData = <
      item
        Name = 'BAP_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryPESQUISAR_BLOCOBAP_BLOCO: TIntegerField
      DisplayLabel = 'Bloco'
      FieldName = 'BAP_BLOCO'
      Origin = 'BAP_BLOCO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISAR_BLOCOBAP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'BAP_DESCRICAO'
      Origin = 'BAP_DESCRICAO'
      Size = 50
    end
  end
end
