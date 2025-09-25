object DMImpressora: TDMImpressora
  Height = 286
  Width = 520
  object fdtrnsImpressora: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMBase.fdconBase
    Left = 64
    Top = 32
  end
  object fdqryTB_IMPRESSORA: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsImpressora
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_impressora.*'
      'from tb_impressora'
      'where '
      '   ('
      '      (tb_impressora.imp_id = :imp_id)'
      '   )')
    Left = 248
    Top = 96
    ParamData = <
      item
        Name = 'IMP_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_IMPRESSORAIMP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IMP_ID'
      Origin = 'IMP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_IMPRESSORAIMP_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'IMP_EMPRESA'
      Origin = 'IMP_EMPRESA'
    end
    object fdqryTB_IMPRESSORAIMP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'IMP_DESCRICAO'
      Origin = 'IMP_DESCRICAO'
      Size = 50
    end
    object fdqryTB_IMPRESSORAIMP_CAMINHO: TStringField
      DisplayLabel = 'Caminho'
      FieldName = 'IMP_CAMINHO'
      Origin = 'IMP_CAMINHO'
      Size = 300
    end
    object fdqryTB_IMPRESSORAIMP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'IMP_STATUS'
      Origin = 'IMP_STATUS'
      Size = 1
    end
  end
  object dsTB_IMPRESSORA: TDataSource
    DataSet = fdqryTB_IMPRESSORA
    Left = 248
    Top = 144
  end
  object fdqryPESQUISA_IMPRESSORA: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsImpressora
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_impressora.*'
      'from tb_impressora'
      'order by tb_impressora.imp_descricao')
    Left = 392
    Top = 96
    object fdqryPESQUISA_IMPRESSORAIMP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IMP_ID'
      Origin = 'IMP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_IMPRESSORAIMP_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'IMP_EMPRESA'
      Origin = 'IMP_EMPRESA'
    end
    object fdqryPESQUISA_IMPRESSORAIMP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'IMP_DESCRICAO'
      Origin = 'IMP_DESCRICAO'
      Size = 50
    end
    object fdqryPESQUISA_IMPRESSORAIMP_CAMINHO: TStringField
      DisplayLabel = 'Caminho'
      FieldName = 'IMP_CAMINHO'
      Origin = 'IMP_CAMINHO'
      Size = 300
    end
    object fdqryPESQUISA_IMPRESSORAIMP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'IMP_STATUS'
      Origin = 'IMP_STATUS'
      Size = 1
    end
  end
  object dsPESQUISA_IMPRESSORA: TDataSource
    DataSet = fdqryPESQUISA_IMPRESSORA
    Left = 392
    Top = 144
  end
  object fdqryLISTA_IMPRESSORA: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsImpressora
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_impressora.*'
      'from tb_impressora'
      'order by tb_impressora.imp_descricao')
    Left = 96
    Top = 96
    object fdqryLISTA_IMPRESSORAIMP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IMP_ID'
      Origin = 'IMP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_IMPRESSORAIMP_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'IMP_EMPRESA'
      Origin = 'IMP_EMPRESA'
    end
    object fdqryLISTA_IMPRESSORAIMP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'IMP_DESCRICAO'
      Origin = 'IMP_DESCRICAO'
      Size = 50
    end
    object fdqryLISTA_IMPRESSORAIMP_CAMINHO: TStringField
      DisplayLabel = 'Caminho'
      FieldName = 'IMP_CAMINHO'
      Origin = 'IMP_CAMINHO'
      Size = 300
    end
    object fdqryLISTA_IMPRESSORAIMP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'IMP_STATUS'
      Origin = 'IMP_STATUS'
      Size = 1
    end
  end
  object dsLISTA_IMPRESSORA: TDataSource
    DataSet = fdqryLISTA_IMPRESSORA
    Left = 96
    Top = 144
  end
end
