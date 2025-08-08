object DMECFAliquota: TDMECFAliquota
  OldCreateOrder = False
  Height = 465
  Width = 579
  object fdtrnsEcfAliquota: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 57
  end
  object fdqryLISTA_ECF_ALIQUOTA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEcfAliquota
    SQL.Strings = (
      'select '
      '    tb_ecf_aliquota.ecfa_empresa,'
      '    tb_ecf_aliquota.ecfa_ecf,'
      '    tb_ecf_aliquota.ecfa_id,'
      '    tb_ecf_aliquota.ecfa_indice,'
      '    tb_ecf_aliquota.ecfa_descricao,'
      '    tb_ecf_aliquota.ecfa_status,'
      '    tb_ecf_aliquota.ecfa_icms_iss,'
      '    tb_ecf_aliquota.ecfa_tipo_aliquota'
      'from tb_ecf_aliquota'
      'where '
      '   ('
      '      (tb_ecf_aliquota.ecfa_empresa = :ecfa_empresa)'
      '   and'
      '      (tb_ecf_aliquota.ecfa_ecf = :ecfa_ecf)'
      '   )'
      'order by tb_ecf_aliquota.ecfa_indice')
    Left = 203
    Top = 57
    ParamData = <
      item
        Name = 'ECFA_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ECFA_ECF'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_ECF_ALIQUOTAECFA_ECF: TIntegerField
      DisplayLabel = 'C'#243'd. ECF'
      FieldName = 'ECFA_ECF'
      Origin = 'ECFA_ECF'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ECF_ALIQUOTAECFA_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'ECFA_ID'
      Origin = 'ECFA_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ECF_ALIQUOTAECFA_INDICE: TIntegerField
      DisplayLabel = #205'ndice'
      FieldName = 'ECFA_INDICE'
      Origin = 'ECFA_INDICE'
    end
    object fdqryLISTA_ECF_ALIQUOTAECFA_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'ECFA_DESCRICAO'
      Origin = 'ECFA_DESCRICAO'
      Size = 50
    end
    object fdqryLISTA_ECF_ALIQUOTAECFA_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'ECFA_STATUS'
      Origin = 'ECFA_STATUS'
      Size = 1
    end
    object fdqryLISTA_ECF_ALIQUOTAECFA_ICMS_ISS: TCurrencyField
      DisplayLabel = 'Al'#237'quota'
      FieldName = 'ECFA_ICMS_ISS'
      Origin = 'ECFA_ICMS_ISS'
    end
    object fdqryLISTA_ECF_ALIQUOTAECFA_TIPO_ALIQUOTA: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'ECFA_TIPO_ALIQUOTA'
      Origin = 'ECFA_TIPO_ALIQUOTA'
      Size = 2
    end
    object fdqryLISTA_ECF_ALIQUOTAECFA_EMPRESA: TIntegerField
      FieldName = 'ECFA_EMPRESA'
      Origin = 'ECFA_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
  end
  object dsLISTA_ECF_ALIQUOTA: TDataSource
    DataSet = fdqryLISTA_ECF_ALIQUOTA
    Left = 203
    Top = 113
  end
  object fdqryTB_ECF_ALIQUOTA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEcfAliquota
    SQL.Strings = (
      'select '
      '    tb_ecf_aliquota.ecfa_empresa,'
      '    tb_ecf_aliquota.ecfa_ecf,'
      '    tb_ecf_aliquota.ecfa_id,'
      '    tb_ecf_aliquota.ecfa_indice,'
      '    tb_ecf_aliquota.ecfa_descricao,'
      '    tb_ecf_aliquota.ecfa_status,'
      '    tb_ecf_aliquota.ecfa_icms_iss,'
      '    tb_ecf_aliquota.ecfa_icms_cst,'
      '    tb_ecf_aliquota.ecfa_tipo_aliquota'
      'from tb_ecf_aliquota'
      'where '
      '   ('
      '      (tb_ecf_aliquota.ecfa_empresa = :ecfa_empresa)'
      '   and'
      '      (tb_ecf_aliquota.ecfa_ecf = :ecfa_ecf)'
      '   and'
      '      (tb_ecf_aliquota.ecfa_id = :ecfa_id)'
      '   )')
    Left = 203
    Top = 169
    ParamData = <
      item
        Name = 'ECFA_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ECFA_ECF'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'ECFA_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_ECF_ALIQUOTAECFA_ECF: TIntegerField
      FieldName = 'ECFA_ECF'
      Origin = 'ECFA_ECF'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ECF_ALIQUOTAECFA_ID: TIntegerField
      FieldName = 'ECFA_ID'
      Origin = 'ECFA_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ECF_ALIQUOTAECFA_INDICE: TIntegerField
      FieldName = 'ECFA_INDICE'
      Origin = 'ECFA_INDICE'
    end
    object fdqryTB_ECF_ALIQUOTAECFA_DESCRICAO: TStringField
      FieldName = 'ECFA_DESCRICAO'
      Origin = 'ECFA_DESCRICAO'
      Size = 50
    end
    object fdqryTB_ECF_ALIQUOTAECFA_STATUS: TStringField
      FieldName = 'ECFA_STATUS'
      Origin = 'ECFA_STATUS'
      Size = 1
    end
    object fdqryTB_ECF_ALIQUOTAECFA_ICMS_ISS: TCurrencyField
      FieldName = 'ECFA_ICMS_ISS'
      Origin = 'ECFA_ICMS_ISS'
    end
    object fdqryTB_ECF_ALIQUOTAECFA_TIPO_ALIQUOTA: TStringField
      FieldName = 'ECFA_TIPO_ALIQUOTA'
      Origin = 'ECFA_TIPO_ALIQUOTA'
      Size = 2
    end
    object fdqryTB_ECF_ALIQUOTAECFA_ICMS_CST: TStringField
      FieldName = 'ECFA_ICMS_CST'
      Origin = 'ECFA_ICMS_CST'
      Size = 2
    end
    object fdqryTB_ECF_ALIQUOTAECFA_EMPRESA: TIntegerField
      FieldName = 'ECFA_EMPRESA'
      Origin = 'ECFA_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
  end
  object dsTB_ECF_ALIQUOTA: TDataSource
    DataSet = fdqryTB_ECF_ALIQUOTA
    Left = 203
    Top = 225
  end
end
