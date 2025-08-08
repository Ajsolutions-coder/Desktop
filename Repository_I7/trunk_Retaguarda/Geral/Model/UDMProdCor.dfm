object DMProdCor: TDMProdCor
  OldCreateOrder = False
  Height = 241
  Width = 408
  object fdtrnsProdCor: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 56
    Top = 32
  end
  object fdqryLISTA_COR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProdCor
    SQL.Strings = (
      'select '
      '    tb_prod_cor.pcor_empresa,'
      '    tb_prod_cor.pcor_id,'
      '    tb_prod_cor.pcor_descricao,'
      '    tb_prod_cor.pcor_status'
      'from tb_prod_cor'
      'where '
      '   ('
      '      (tb_prod_cor.pcor_empresa = :pcor_empresa)'
      '   )'
      'order by tb_prod_cor.pcor_id desc')
    Left = 56
    Top = 104
    ParamData = <
      item
        Name = 'PCOR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_CORPCOR_EMPRESA: TIntegerField
      FieldName = 'PCOR_EMPRESA'
      Origin = 'PCOR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
    object fdqryLISTA_CORPCOR_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PCOR_STATUS'
      Origin = 'PCOR_STATUS'
      Size = 1
    end
    object fdqryLISTA_CORPCOR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PCOR_ID'
      Origin = 'PCOR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CORPCOR_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PCOR_DESCRICAO'
      Origin = 'PCOR_DESCRICAO'
      Size = 30
    end
  end
  object fdqryTB_COR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProdCor
    SQL.Strings = (
      'select '
      '    tb_prod_cor.pcor_empresa,'
      '    tb_prod_cor.pcor_id,'
      '    tb_prod_cor.pcor_descricao,'
      '    tb_prod_cor.pcor_status'
      'from tb_prod_cor'
      'where '
      '   ('
      '      (tb_prod_cor.pcor_empresa = :pcor_empresa)'
      '    and'
      '      (tb_prod_cor.pcor_id = :pcor_id)'
      '   )')
    Left = 165
    Top = 104
    ParamData = <
      item
        Name = 'PCOR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PCOR_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CORPCOR_EMPRESA: TIntegerField
      FieldName = 'PCOR_EMPRESA'
      Origin = 'PCOR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CORPCOR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PCOR_ID'
      Origin = 'PCOR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CORPCOR_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PCOR_DESCRICAO'
      Origin = 'PCOR_DESCRICAO'
      Size = 30
    end
    object fdqryTB_CORPCOR_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PCOR_STATUS'
      Origin = 'PCOR_STATUS'
      Size = 1
    end
  end
  object dsLISTA_COR: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_COR
    Left = 56
    Top = 168
  end
  object dsTB_COR: TDataSource
    DataSet = fdqryTB_COR
    Left = 165
    Top = 167
  end
  object fdqryPESQUISA_COR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProdCor
    SQL.Strings = (
      'select '
      '    tb_prod_cor.pcor_empresa,'
      '    tb_prod_cor.pcor_id,'
      '    tb_prod_cor.pcor_descricao'
      'from tb_prod_cor'
      'where '
      '   ('
      '      (tb_prod_cor.pcor_empresa = :pcor_empresa)'
      '    and'
      '      (tb_prod_cor.pcor_status = '#39'A'#39')'
      '   )'
      'order by tb_prod_cor.pcor_descricao')
    Left = 288
    Top = 96
    ParamData = <
      item
        Name = 'PCOR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_CORPCOR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PCOR_ID'
      Origin = 'PCOR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CORPCOR_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PCOR_DESCRICAO'
      Origin = 'PCOR_DESCRICAO'
      Size = 30
    end
  end
  object dsPESQUISA_COR: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_COR
    Left = 288
    Top = 168
  end
end
