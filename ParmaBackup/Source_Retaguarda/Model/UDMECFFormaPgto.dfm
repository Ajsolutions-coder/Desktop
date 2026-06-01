object DMECFFormaPgto: TDMECFFormaPgto
  OldCreateOrder = False
  Height = 440
  Width = 588
  object fdtrnsEcfFormaPgto: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 57
  end
  object fdqryLISTA_ECF_FORMA_PGTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEcfFormaPgto
    SQL.Strings = (
      'select '
      '    tb_ecf_forma_pgto.ecff_empresa,'
      '    tb_ecf_forma_pgto.ecff_ecf,'
      '    tb_ecf_forma_pgto.ecff_id,'
      '    tb_ecf_forma_pgto.ecff_indice,'
      '    tb_ecf_forma_pgto.ecff_descricao,'
      '    tb_ecf_forma_pgto.ecff_tef,'
      '    tb_ecf_forma_pgto.ecff_status,'
      '    tb_ecf_forma_pgto.ecff_padrao,'
      '    tb_ecf_forma_pgto.ecff_prazo,'
      '    tb_ecf_forma_pgto.ecff_vinculado'
      'from tb_ecf_forma_pgto'
      'where '
      '   ('
      '      (tb_ecf_forma_pgto.ecff_empresa = :ecff_empresa)'
      '   and'
      '      (tb_ecf_forma_pgto.ecff_ecf = :ecff_ecf)'
      '   )'
      'order by tb_ecf_forma_pgto.ecff_indice')
    Left = 235
    Top = 57
    ParamData = <
      item
        Name = 'ECFF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ECFF_ECF'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_ECF_FORMA_PGTOECFF_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'ECFF_EMPRESA'
      Origin = 'ECFF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ECF_FORMA_PGTOECFF_ECF: TIntegerField
      DisplayLabel = 'C'#243'd. ECF'
      FieldName = 'ECFF_ECF'
      Origin = 'ECFF_ECF'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ECF_FORMA_PGTOECFF_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'ECFF_ID'
      Origin = 'ECFF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ECF_FORMA_PGTOECFF_INDICE: TIntegerField
      DisplayLabel = #205'ndice'
      FieldName = 'ECFF_INDICE'
      Origin = 'ECFF_INDICE'
    end
    object fdqryLISTA_ECF_FORMA_PGTOECFF_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'ECFF_DESCRICAO'
      Origin = 'ECFF_DESCRICAO'
      Size = 50
    end
    object fdqryLISTA_ECF_FORMA_PGTOECFF_TEF: TStringField
      DisplayLabel = 'TEF'
      FieldName = 'ECFF_TEF'
      Origin = 'ECFF_TEF'
      Size = 1
    end
    object fdqryLISTA_ECF_FORMA_PGTOECFF_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'ECFF_STATUS'
      Origin = 'ECFF_STATUS'
      Size = 1
    end
    object fdqryLISTA_ECF_FORMA_PGTOECFF_PADRAO: TStringField
      DisplayLabel = 'Padr'#227'o'
      FieldName = 'ECFF_PADRAO'
      Origin = 'ECFF_PADRAO'
      Size = 1
    end
    object fdqryLISTA_ECF_FORMA_PGTOECFF_PRAZO: TStringField
      DisplayLabel = 'Prazo'
      FieldName = 'ECFF_PRAZO'
      Origin = 'ECFF_PRAZO'
      Size = 1
    end
    object fdqryLISTA_ECF_FORMA_PGTOECFF_VINCULADO: TStringField
      DisplayLabel = 'Vinculado'
      FieldName = 'ECFF_VINCULADO'
      Origin = 'ECFF_VINCULADO'
      Size = 1
    end
  end
  object dsLISTA_ECF_FORMA_PGTO: TDataSource
    DataSet = fdqryLISTA_ECF_FORMA_PGTO
    Left = 235
    Top = 113
  end
  object fdqryTB_ECF_FORMA_PGTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEcfFormaPgto
    SQL.Strings = (
      'select '
      '    tb_ecf_forma_pgto.ecff_empresa,'
      '    tb_ecf_forma_pgto.ecff_ecf,'
      '    tb_ecf_forma_pgto.ecff_id,'
      '    tb_ecf_forma_pgto.ecff_indice,'
      '    tb_ecf_forma_pgto.ecff_descricao,'
      '    tb_ecf_forma_pgto.ecff_tef,'
      '    tb_ecf_forma_pgto.ecff_status,'
      '    tb_ecf_forma_pgto.ecff_padrao,'
      '    tb_ecf_forma_pgto.ecff_prazo,'
      '    tb_ecf_forma_pgto.ecff_vinculado'
      'from tb_ecf_forma_pgto'
      'where '
      '   ('
      '      (tb_ecf_forma_pgto.ecff_empresa = :ecff_empresa)'
      '   and'
      '      (tb_ecf_forma_pgto.ecff_ecf = :ecff_ecf)'
      '   and'
      '      (tb_ecf_forma_pgto.ecff_id = :ecff_id)'
      '   )')
    Left = 235
    Top = 169
    ParamData = <
      item
        Name = 'ECFF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ECFF_ECF'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'ECFF_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_ECF_FORMA_PGTOECFF_EMPRESA: TIntegerField
      FieldName = 'ECFF_EMPRESA'
      Origin = 'ECFF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ECF_FORMA_PGTOECFF_ECF: TIntegerField
      FieldName = 'ECFF_ECF'
      Origin = 'ECFF_ECF'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ECF_FORMA_PGTOECFF_ID: TIntegerField
      FieldName = 'ECFF_ID'
      Origin = 'ECFF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ECF_FORMA_PGTOECFF_INDICE: TIntegerField
      FieldName = 'ECFF_INDICE'
      Origin = 'ECFF_INDICE'
    end
    object fdqryTB_ECF_FORMA_PGTOECFF_DESCRICAO: TStringField
      FieldName = 'ECFF_DESCRICAO'
      Origin = 'ECFF_DESCRICAO'
      Size = 50
    end
    object fdqryTB_ECF_FORMA_PGTOECFF_TEF: TStringField
      FieldName = 'ECFF_TEF'
      Origin = 'ECFF_TEF'
      Size = 1
    end
    object fdqryTB_ECF_FORMA_PGTOECFF_STATUS: TStringField
      FieldName = 'ECFF_STATUS'
      Origin = 'ECFF_STATUS'
      Size = 1
    end
    object fdqryTB_ECF_FORMA_PGTOECFF_PADRAO: TStringField
      FieldName = 'ECFF_PADRAO'
      Origin = 'ECFF_PADRAO'
      Size = 1
    end
    object fdqryTB_ECF_FORMA_PGTOECFF_PRAZO: TStringField
      FieldName = 'ECFF_PRAZO'
      Origin = 'ECFF_PRAZO'
      Size = 1
    end
    object fdqryTB_ECF_FORMA_PGTOECFF_VINCULADO: TStringField
      FieldName = 'ECFF_VINCULADO'
      Origin = 'ECFF_VINCULADO'
      Size = 1
    end
  end
  object dsTB_ECF_FORMA_PGTO: TDataSource
    DataSet = fdqryTB_ECF_FORMA_PGTO
    Left = 235
    Top = 225
  end
end
