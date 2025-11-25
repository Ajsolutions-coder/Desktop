object DMGrade: TDMGrade
  OldCreateOrder = False
  Height = 261
  Width = 477
  object fdqryPESQUISA_GRADE: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_grade.gra_empresa,'
      '    tb_grade.gra_id,'
      '    tb_grade.gra_descricao    '
      'from tb_grade'
      'where '
      '   ('
      '      (tb_grade.gra_empresa = :gra_empresa)'
      '   and'
      '      (tb_grade.gra_id = :gra_id)'
      '   )'
      'order by tb_grade.gra_id desc')
    Left = 312
    Top = 120
    ParamData = <
      item
        Name = 'GRA_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'GRA_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryGRA_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'GRA_ID'
      Origin = 'GRA_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryGRA_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      Size = 80
    end
    object fdqryGRA_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'GRA_EMPRESA'
      Origin = 'GRA_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
  end
  object dsPESQUISA_GRADE: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_GRADE
    Left = 312
    Top = 184
  end
  object fdtrnsGrade: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 48
    Top = 48
  end
  object fdqryLISTA_GRADE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGrade
    SQL.Strings = (
      'select '
      '    tb_grade.gra_empresa,'
      '    tb_grade.gra_id,'
      '    tb_grade.gra_descricao    '
      'from tb_grade'
      'where '
      '   ('
      '      (tb_grade.gra_empresa = :gra_empresa)'
      '   )'
      'order by tb_grade.gra_id desc')
    Left = 48
    Top = 120
    ParamData = <
      item
        Name = 'GRA_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_GRADEGRA_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'GRA_ID'
      Origin = 'GRA_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_GRADEGRA_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      Size = 80
    end
    object fdqryLISTA_GRADEGRA_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'GRA_EMPRESA'
      Origin = 'GRA_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
  end
  object fdqryTB_GRADE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGrade
    SQL.Strings = (
      'select '
      '    tb_grade.gra_empresa,'
      '    tb_grade.gra_id,'
      '    tb_grade.gra_descricao    '
      'from tb_grade'
      'where '
      '   ('
      '      (tb_grade.gra_empresa = :gra_empresa)'
      '   and'
      '      (tb_grade.gra_id = :gra_id)'
      '   )'
      '   ')
    Left = 184
    Top = 120
    ParamData = <
      item
        Name = 'GRA_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'GRA_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_GRADEGRA_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'GRA_EMPRESA'
      Origin = 'GRA_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_GRADEGRA_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'GRA_ID'
      Origin = 'GRA_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_GRADEGRA_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      Size = 80
    end
  end
  object dsLISTA_GRADE: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_GRADE
    Left = 48
    Top = 184
  end
  object dsTB_GRADE: TDataSource
    DataSet = fdqryTB_GRADE
    Left = 184
    Top = 184
  end
end
