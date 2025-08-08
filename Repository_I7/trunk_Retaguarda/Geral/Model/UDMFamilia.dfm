object DMFamilia: TDMFamilia
  OldCreateOrder = False
  Height = 390
  Width = 418
  object fdtrnsFamilia: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 88
    Top = 24
  end
  object fdqryTB_FAMILIA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFamilia
    SQL.Strings = (
      'select '
      '    tb_familia.fam_empresa,'
      '    tb_familia.fam_id,'
      '    tb_familia.fam_descricao'
      'from tb_familia'
      'where '
      '   ('
      '      (tb_familia.fam_empresa = :fam_empresa)'
      '   and '
      '      (tb_familia.fam_id = :fam_id)'
      '   )')
    Left = 87
    Top = 89
    ParamData = <
      item
        Name = 'FAM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FAM_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_FAMILIAFAM_EMPRESA: TIntegerField
      FieldName = 'FAM_EMPRESA'
      Origin = 'FAM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FAMILIAFAM_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'FAM_ID'
      Origin = 'FAM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FAMILIAFAM_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'FAM_DESCRICAO'
      Origin = 'FAM_DESCRICAO'
      Size = 100
    end
  end
  object dsTB_FAMILIA: TDataSource
    AutoEdit = False
    DataSet = fdqryTB_FAMILIA
    Left = 87
    Top = 135
  end
  object fdqryTB_FAMILIA_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFamilia
    SQL.Strings = (
      'select '
      '    tb_familia_item.fami_empresa,'
      '    tb_familia_item.fami_familia,'
      '    tb_familia_item.fami_sequencia,'
      '    tb_familia_item.fami_produto,'
      '    tb_familia_item.fami_ajuste'
      'from tb_familia_item'
      'where '
      '   ('
      '      (tb_familia_item.fami_empresa = :fami_empresa)'
      '   and '
      '      (tb_familia_item.fami_familia = :fami_familia)'
      '   and '
      '      (tb_familia_item.fami_sequencia = :fami_sequencia)'
      '   )')
    Left = 87
    Top = 193
    ParamData = <
      item
        Name = 'FAMI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FAMI_FAMILIA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'FAMI_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_FAMILIA_ITEMFAMI_EMPRESA: TIntegerField
      FieldName = 'FAMI_EMPRESA'
      Origin = 'FAMI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FAMILIA_ITEMFAMI_FAMILIA: TIntegerField
      DisplayLabel = 'Familia'
      FieldName = 'FAMI_FAMILIA'
      Origin = 'FAMI_FAMILIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FAMILIA_ITEMFAMI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'FAMI_SEQUENCIA'
      Origin = 'FAMI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FAMILIA_ITEMFAMI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'FAMI_PRODUTO'
      Origin = 'FAMI_PRODUTO'
      Required = True
    end
    object fdqryTB_FAMILIA_ITEMFAMI_AJUSTE: TBCDField
      DisplayLabel = 'Ajuste'
      FieldName = 'FAMI_AJUSTE'
      Origin = 'FAMI_AJUSTE'
      Required = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsTB_FAMILIA_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryTB_FAMILIA_ITEM
    Left = 87
    Top = 237
  end
  object fdqryLISTA_FAMILIA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFamilia
    SQL.Strings = (
      'select '
      '    tb_familia.fam_empresa,'
      '    tb_familia.fam_id,'
      '    tb_familia.fam_descricao'
      'from tb_familia'
      'where '
      '   ('
      '      (tb_familia.fam_empresa = :fam_empresa)'
      '   )'
      'order by tb_familia.fam_descricao')
    Left = 255
    Top = 89
    ParamData = <
      item
        Name = 'FAM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_FAMILIAFAM_EMPRESA: TIntegerField
      FieldName = 'FAM_EMPRESA'
      Origin = 'FAM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FAMILIAFAM_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'FAM_ID'
      Origin = 'FAM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FAMILIAFAM_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'FAM_DESCRICAO'
      Origin = 'FAM_DESCRICAO'
      Size = 100
    end
  end
  object dsLISTA_FAMILIA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_FAMILIA
    Left = 255
    Top = 135
  end
  object fdqryLISTA_FAMILIA_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFamilia
    SQL.Strings = (
      'select '
      '    tb_familia_item.fami_empresa,'
      '    tb_familia_item.fami_familia,'
      '    tb_familia_item.fami_sequencia,'
      '    tb_familia_item.fami_produto,'
      '    tb_familia_item.fami_ajuste,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_un_venda,'
      '    tb_produto.prd_preco_venda'
      'from tb_familia_item'
      
        '   left outer join tb_produto on (tb_familia_item.fami_empresa =' +
        ' tb_produto.prd_empresa) and (tb_familia_item.fami_produto = tb_' +
        'produto.prd_id)'
      'where '
      '   ('
      '      (tb_familia_item.fami_empresa = :fami_empresa)'
      '   and '
      '      (tb_familia_item.fami_familia = :fami_familia)'
      '   )'
      'order by tb_familia_item.fami_ajuste')
    Left = 255
    Top = 193
    ParamData = <
      item
        Name = 'FAMI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FAMI_FAMILIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_FAMILIA_ITEMFAMI_EMPRESA: TIntegerField
      FieldName = 'FAMI_EMPRESA'
      Origin = 'FAMI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FAMILIA_ITEMFAMI_FAMILIA: TIntegerField
      DisplayLabel = 'Familia'
      FieldName = 'FAMI_FAMILIA'
      Origin = 'FAMI_FAMILIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FAMILIA_ITEMFAMI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'FAMI_SEQUENCIA'
      Origin = 'FAMI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FAMILIA_ITEMFAMI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'FAMI_PRODUTO'
      Origin = 'FAMI_PRODUTO'
      Required = True
    end
    object fdqryLISTA_FAMILIA_ITEMFAMI_AJUSTE: TBCDField
      DisplayLabel = 'Ajuste'
      FieldName = 'FAMI_AJUSTE'
      Origin = 'FAMI_AJUSTE'
      Required = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FAMILIA_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_FAMILIA_ITEMPRD_UN_VENDA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UN'
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 3
    end
    object fdqryLISTA_FAMILIA_ITEMPRD_PRECO_VENDA: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
  end
  object dsLISTA_FAMILIA_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_FAMILIA_ITEM
    Left = 255
    Top = 237
  end
end
