object DMProdMarca: TDMProdMarca
  Height = 287
  Width = 591
  object fdtrnsProdMarca: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 48
    Top = 32
  end
  object fdqryLISTA_MARCA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProdMarca
    SQL.Strings = (
      'select '
      '    tb_prod_marca.pmar_empresa,'
      '    tb_prod_marca.pmar_id,'
      '    tb_prod_marca.pmar_descricao'
      'from tb_prod_marca'
      ' where'
      '   (tb_prod_marca.pmar_empresa =:pmar_empresa)'
      ' order by tb_prod_marca.pmar_descricao')
    Left = 80
    Top = 104
    ParamData = <
      item
        Name = 'PMAR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_MARCAPMAR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PMAR_ID'
      Origin = 'PMAR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MARCAPMAR_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_MARCAPMAR_EMPRESA: TIntegerField
      FieldName = 'PMAR_EMPRESA'
      Origin = 'PMAR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
  end
  object fdqryTB_MARCA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProdMarca
    SQL.Strings = (
      'select '
      '    tb_prod_marca.pmar_empresa,'
      '    tb_prod_marca.pmar_id,'
      '    tb_prod_marca.pmar_descricao'
      'from tb_prod_marca'
      'where '
      '   ('
      '      (tb_prod_marca.pmar_empresa = :pmar_empresa)'
      '   and '
      '      (tb_prod_marca.pmar_id = :pmar_id)'
      '   )'
      'order by tb_prod_marca.pmar_descricao')
    Left = 224
    Top = 104
    ParamData = <
      item
        Name = 'PMAR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PMAR_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_MARCAPMAR_EMPRESA: TIntegerField
      FieldName = 'PMAR_EMPRESA'
      Origin = 'PMAR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_MARCAPMAR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PMAR_ID'
      Origin = 'PMAR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_MARCAPMAR_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      Size = 100
    end
  end
  object dsLISTA_MARCA: TDataSource
    DataSet = fdqryLISTA_MARCA
    Left = 80
    Top = 168
  end
  object dsTB_MARCA: TDataSource
    DataSet = fdqryTB_MARCA
    Left = 224
    Top = 168
  end
  object fdqryPESQUISAR_MARCA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProdMarca
    SQL.Strings = (
      'select '
      '    tb_prod_marca.pmar_empresa,'
      '    tb_prod_marca.pmar_id,'
      '    tb_prod_marca.pmar_descricao'
      'from tb_prod_marca'
      'where'
      '  (tb_prod_marca.pmar_empresa = :pmar_empresa)'
      ' order by tb_prod_marca.pmar_descricao')
    Left = 360
    Top = 104
    ParamData = <
      item
        Name = 'PMAR_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISAR_MARCAPMAR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PMAR_ID'
      Origin = 'PMAR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISAR_MARCAPMAR_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      Size = 100
    end
    object fdqryPESQUISAR_MARCAPMAR_EMPRESA: TIntegerField
      FieldName = 'PMAR_EMPRESA'
      Origin = 'PMAR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
  end
  object dsPESQUISAR_MARCA: TDataSource
    DataSet = fdqryPESQUISAR_MARCA
    Left = 360
    Top = 168
  end
end
