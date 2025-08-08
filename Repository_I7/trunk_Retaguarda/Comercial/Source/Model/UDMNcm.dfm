object DMNCM: TDMNCM
  OldCreateOrder = False
  Height = 379
  Width = 543
  object dsLISTA_NCM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_NCM
    Left = 63
    Top = 159
  end
  object dsTB_NCM: TDataSource
    DataSet = fdqryTB_NCM
    Left = 223
    Top = 159
  end
  object dsPESQUISA_NCM: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_NCM
    Left = 379
    Top = 158
  end
  object fdtrnsNCM: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 40
    Top = 24
  end
  object fdqryLISTA_NCM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNCM
    SQL.Strings = (
      'select '
      '    tb_ncm.ncm_codigo,'
      '    tb_ncm.ncm_descricao,'
      '    tb_ncm.ncm_tipo,'
      '    tb_ncm.ncm_aliq_nac,'
      '    tb_ncm.ncm_aliq_imp,'
      '    tb_ncm.ncm_aliq_est,'
      '    tb_ncm.ncm_aliq_mun'
      'from tb_ncm'
      '    order by tb_ncm.ncm_codigo ')
    Left = 63
    Top = 104
    object fdqryLISTA_NCMNCM_CODIGO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'NCM_CODIGO'
      Origin = 'NCM_CODIGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 8
    end
    object fdqryLISTA_NCMNCM_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'NCM_DESCRICAO'
      Origin = 'NCM_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_NCMNCM_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'NCM_TIPO'
      Origin = 'NCM_TIPO'
      Size = 1
    end
    object fdqryLISTA_NCMNCM_ALIQ_NAC: TBCDField
      DisplayLabel = 'Aliq. Nacional'
      FieldName = 'NCM_ALIQ_NAC'
      Origin = 'NCM_ALIQ_NAC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NCMNCM_ALIQ_IMP: TBCDField
      DisplayLabel = 'Aliq. Importada'
      FieldName = 'NCM_ALIQ_IMP'
      Origin = 'NCM_ALIQ_IMP'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NCMNCM_ALIQ_EST: TBCDField
      DisplayLabel = 'Aliq. Estadual'
      FieldName = 'NCM_ALIQ_EST'
      Origin = 'NCM_ALIQ_EST'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NCMNCM_ALIQ_MUN: TBCDField
      DisplayLabel = 'Aliq. Municipal'
      FieldName = 'NCM_ALIQ_MUN'
      Origin = 'NCM_ALIQ_MUN'
      Precision = 18
      Size = 2
    end
  end
  object fdqryTB_NCM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNCM
    SQL.Strings = (
      'select '
      '    tb_ncm.ncm_codigo,'
      '    tb_ncm.ncm_descricao,'
      '    tb_ncm.ncm_tipo,'
      '    tb_ncm.ncm_genero,'
      '    tb_ncm.ncm_aliq_nac,'
      '    tb_ncm.ncm_aliq_imp,'
      '    tb_ncm.ncm_aliq_est,'
      '    tb_ncm.ncm_aliq_mun'
      'from tb_ncm'
      'where '
      '   ('
      '      (tb_ncm.ncm_codigo = :ncm_codigo)'
      '   )')
    Left = 223
    Top = 104
    ParamData = <
      item
        Name = 'NCM_CODIGO'
        DataType = ftString
        ParamType = ptInput
        Size = 8
        Value = Null
      end>
    object fdqryTB_NCMNCM_CODIGO: TStringField
      FieldName = 'NCM_CODIGO'
      Origin = 'NCM_CODIGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 8
    end
    object fdqryTB_NCMNCM_DESCRICAO: TStringField
      FieldName = 'NCM_DESCRICAO'
      Origin = 'NCM_DESCRICAO'
      Size = 100
    end
    object fdqryTB_NCMNCM_TIPO: TStringField
      FieldName = 'NCM_TIPO'
      Origin = 'NCM_TIPO'
      Size = 1
    end
    object fdqryTB_NCMNCM_ALIQ_NAC: TBCDField
      FieldName = 'NCM_ALIQ_NAC'
      Origin = 'NCM_ALIQ_NAC'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NCMNCM_ALIQ_IMP: TBCDField
      FieldName = 'NCM_ALIQ_IMP'
      Origin = 'NCM_ALIQ_IMP'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NCMNCM_GENERO: TStringField
      FieldName = 'NCM_GENERO'
      Origin = 'NCM_GENERO'
      Size = 2
    end
    object fdqryTB_NCMNCM_ALIQ_EST: TBCDField
      FieldName = 'NCM_ALIQ_EST'
      Origin = 'NCM_ALIQ_EST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NCMNCM_ALIQ_MUN: TBCDField
      FieldName = 'NCM_ALIQ_MUN'
      Origin = 'NCM_ALIQ_MUN'
      Precision = 18
      Size = 2
    end
  end
  object fdqryPESQUISA_NCM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNCM
    SQL.Strings = (
      'select '
      '    tb_ncm.ncm_codigo,'
      '    tb_ncm.ncm_descricao,'
      '    tb_ncm.ncm_tipo,'
      '    tb_ncm.ncm_aliq_nac,'
      '    tb_ncm.ncm_aliq_imp'
      'from tb_ncm')
    Left = 379
    Top = 104
    object fdqryPESQUISA_NCMNCM_CODIGO: TStringField
      DisplayLabel = 'NCM'
      DisplayWidth = 10
      FieldName = 'NCM_CODIGO'
      Origin = 'NCM_CODIGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 8
    end
    object fdqryPESQUISA_NCMNCM_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 80
      FieldName = 'NCM_DESCRICAO'
      Origin = 'NCM_DESCRICAO'
      Size = 100
    end
  end
  object AcBrIBPT: TACBrIBPTax
    ProxyPort = '8080'
    Left = 223
    Top = 32
  end
end
