object DMProdGrupo: TDMProdGrupo
  OldCreateOrder = False
  Height = 272
  Width = 557
  object fdtrnsProdGrupo: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 88
    Top = 24
  end
  object fdqryLISTA_GRUPO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProdGrupo
    SQL.Strings = (
      'select '
      '    tb_prod_grupo.pgru_empresa,'
      '    tb_prod_grupo.pgru_id,'
      '    tb_prod_grupo.pgru_descricao'
      'from tb_prod_grupo'
      'where '
      '   ('
      '      (tb_prod_grupo.pgru_empresa = :pgru_empresa)'
      ''
      '   )'
      ' order by tb_prod_grupo.pgru_descricao')
    Left = 80
    Top = 112
    ParamData = <
      item
        Name = 'PGRU_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_GRUPOPGRU_ID: TIntegerField
      DisplayLabel = 'C'#243'digo '
      FieldName = 'PGRU_ID'
      Origin = 'PGRU_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_GRUPOPGRU_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_GRUPOPGRU_EMPRESA: TIntegerField
      FieldName = 'PGRU_EMPRESA'
      Origin = 'PGRU_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
  end
  object fdqryTB_GRUPO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProdGrupo
    SQL.Strings = (
      'select '
      '    tb_prod_grupo.pgru_empresa,'
      '    tb_prod_grupo.pgru_id,'
      '    tb_prod_grupo.pgru_descricao'
      'from tb_prod_grupo'
      'where '
      '   ('
      '      (tb_prod_grupo.pgru_empresa = :pgru_empresa)'
      '   and '
      '      (tb_prod_grupo.pgru_id = :pgru_id)'
      '   )')
    Left = 224
    Top = 112
    ParamData = <
      item
        Name = 'PGRU_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PGRU_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_GRUPOPGRU_EMPRESA: TIntegerField
      FieldName = 'PGRU_EMPRESA'
      Origin = 'PGRU_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_GRUPOPGRU_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PGRU_ID'
      Origin = 'PGRU_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_GRUPOPGRU_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      Size = 100
    end
  end
  object dsLISTA_GRUPO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_GRUPO
    Left = 80
    Top = 172
  end
  object dsTB_GRUPO: TDataSource
    DataSet = fdqryTB_GRUPO
    Left = 224
    Top = 176
  end
end
