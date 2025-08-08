object DMProdSubGrupo: TDMProdSubGrupo
  OldCreateOrder = False
  Height = 268
  Width = 529
  object fdtrnsProdSubGrupo: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 64
    Top = 40
  end
  object fdqryLISTA_SUB_GRUPO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProdSubGrupo
    SQL.Strings = (
      'select '
      '    tb_prod_sub_grupo.psgr_empresa,'
      '    tb_prod_sub_grupo.psgr_id,'
      '    tb_prod_sub_grupo.psgr_descricao,'
      '    tb_prod_sub_grupo.psgr_grupo,'
      '    tb_prod_grupo.pgru_descricao'
      'from tb_prod_sub_grupo'
      
        '   left outer join tb_prod_grupo on (tb_prod_sub_grupo.psgr_empr' +
        'esa = tb_prod_grupo.pgru_empresa) and (tb_prod_sub_grupo.psgr_gr' +
        'upo = tb_prod_grupo.pgru_id)'
      'where '
      '   ('
      '      (tb_prod_sub_grupo.psgr_empresa = :psgr_empresa)'
      '    )'
      'order by tb_prod_sub_grupo.psgr_descricao')
    Left = 64
    Top = 112
    ParamData = <
      item
        Name = 'PSGR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_SUB_GRUPOPSGR_EMPRESA: TIntegerField
      FieldName = 'PSGR_EMPRESA'
      Origin = 'PSGR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
    object fdqryLISTA_SUB_GRUPOPSGR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PSGR_ID'
      Origin = 'PSGR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_SUB_GRUPOPSGR_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 40
      FieldName = 'PSGR_DESCRICAO'
      Origin = 'PSGR_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_SUB_GRUPOPSGR_GRUPO: TIntegerField
      DisplayLabel = 'Grupo'
      FieldName = 'PSGR_GRUPO'
      Origin = 'PSGR_GRUPO'
    end
    object fdqryLISTA_SUB_GRUPOPGRU_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Grupo Descri'#231#227'o'
      DisplayWidth = 40
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryTB_SUB_GRUPO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProdSubGrupo
    SQL.Strings = (
      'select '
      '    tb_prod_sub_grupo.psgr_empresa,'
      '    tb_prod_sub_grupo.psgr_id,'
      '    tb_prod_sub_grupo.psgr_descricao,'
      '    tb_prod_sub_grupo.psgr_grupo'
      'from tb_prod_sub_grupo'
      'where '
      '   ('
      '      (tb_prod_sub_grupo.psgr_empresa = :psgr_empresa)'
      '   and '
      '      (tb_prod_sub_grupo.psgr_id = :psgr_id)'
      '   )')
    Left = 224
    Top = 112
    ParamData = <
      item
        Name = 'PSGR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PSGR_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_SUB_GRUPOPSGR_EMPRESA: TIntegerField
      FieldName = 'PSGR_EMPRESA'
      Origin = 'PSGR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_SUB_GRUPOPSGR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PSGR_ID'
      Origin = 'PSGR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_SUB_GRUPOPSGR_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PSGR_DESCRICAO'
      Origin = 'PSGR_DESCRICAO'
      Size = 100
    end
    object fdqryTB_SUB_GRUPOPSGR_GRUPO: TIntegerField
      DisplayLabel = 'Grupo'
      FieldName = 'PSGR_GRUPO'
      Origin = 'PSGR_GRUPO'
    end
  end
  object dsLISTA_SUB_GRUPO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_SUB_GRUPO
    Left = 64
    Top = 176
  end
  object dsTB_SUB_GRUPO: TDataSource
    DataSet = fdqryTB_SUB_GRUPO
    Left = 224
    Top = 176
  end
  object fdqryPESQUISA_SUB_GRUPO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProdSubGrupo
    SQL.Strings = (
      'select '
      '    tb_prod_sub_grupo.psgr_empresa,'
      '    tb_prod_sub_grupo.psgr_id,'
      '    tb_prod_sub_grupo.psgr_descricao,'
      '    tb_prod_sub_grupo.psgr_grupo'
      'from tb_prod_sub_grupo'
      'where '
      '   ('
      '      (tb_prod_sub_grupo.psgr_empresa = :psgr_empresa)'
      '   and '
      '      (tb_prod_sub_grupo.psgr_grupo= :psgr_grupo)'
      '   )'
      'order by tb_prod_sub_grupo.psgr_descricao')
    Left = 368
    Top = 112
    ParamData = <
      item
        Name = 'PSGR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PSGR_GRUPO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object IntegerField2: TIntegerField
      DisplayLabel = 'C'#243'digo'
      DisplayWidth = 15
      FieldName = 'PSGR_ID'
      Origin = 'PSGR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqry2: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 40
      FieldName = 'PSGR_DESCRICAO'
      Origin = 'PSGR_DESCRICAO'
      Size = 100
    end
    object IntegerField1: TIntegerField
      FieldName = 'PSGR_EMPRESA'
      Origin = 'PSGR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
  end
  object dsPESQUISA_SUB_GRUPO: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_SUB_GRUPO
    Left = 368
    Top = 176
  end
end
