object DMRegraTributaria: TDMRegraTributaria
  Height = 569
  Width = 603
  object fdtransRegra: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 56
    Top = 24
  end
  object fdqryLISTA_REGRA_TRIBUTARIA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtransRegra
    SQL.Strings = (
      'select '
      '  TB_REGRA_TRIBUTARIA.*,'
      '  TB_CLASS_TRIB.ctrb_anexo'
      'from TB_REGRA_TRIBUTARIA'
      
        'left outer join TB_CLASS_TRIB on (TB_CLASS_TRIB.ctrb_codigo = TB' +
        '_REGRA_TRIBUTARIA.RTB_CLASS_TRIB)'
      'where '
      'Coalesce(TB_REGRA_TRIBUTARIA.RTB_REGRA_TRIBUTARIA, 0) = 0')
    Left = 176
    Top = 56
    object fdqryLISTA_REGRA_TRIBUTARIARTB_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'RTB_ID'
      Origin = 'RTB_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'RTB_DESCRICAO'
      Origin = 'RTB_DESCRICAO'
      Size = 1000
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'RTB_EMPRESA'
      Origin = 'RTB_EMPRESA'
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_ULTIMA_ALTERACAO: TSQLTimeStampField
      DisplayLabel = #218'ltima Altera'#231#227'o'
      FieldName = 'RTB_ULTIMA_ALTERACAO'
      Origin = 'RTB_ULTIMA_ALTERACAO'
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_CST_CBS_IBS: TStringField
      DisplayLabel = 'CST CBS IBS'
      FieldName = 'RTB_CST_CBS_IBS'
      Origin = 'RTB_CST_CBS_IBS'
      Size = 3
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_IBS_UF_ALIQ: TBCDField
      DisplayLabel = 'IBS UF (%)'
      FieldName = 'RTB_IBS_UF_ALIQ'
      Origin = 'RTB_IBS_UF_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_IBS_UF_DIF: TBCDField
      DisplayLabel = 'IBS UF Dif (%)'
      FieldName = 'RTB_IBS_UF_DIF'
      Origin = 'RTB_IBS_UF_DIF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_IBS_UF_RED: TBCDField
      DisplayLabel = 'IBS UF Red (%)'
      FieldName = 'RTB_IBS_UF_RED'
      Origin = 'RTB_IBS_UF_RED'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_IBS_UF_DESON: TBCDField
      DisplayLabel = 'IBS UF Deson (%)'
      FieldName = 'RTB_IBS_UF_DESON'
      Origin = 'RTB_IBS_UF_DESON'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_IBS_MUN_ALIQ: TBCDField
      DisplayLabel = 'IBS Mun (%)'
      FieldName = 'RTB_IBS_MUN_ALIQ'
      Origin = 'RTB_IBS_MUN_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_IBS_MUN_DIF: TBCDField
      DisplayLabel = 'IBS Mun Dif (%)'
      FieldName = 'RTB_IBS_MUN_DIF'
      Origin = 'RTB_IBS_MUN_DIF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'RTB_STATUS'
      Origin = 'RTB_STATUS'
      Size = 1
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_IBS_MUN_RED: TBCDField
      DisplayLabel = 'IBS Mun Red (%)'
      FieldName = 'RTB_IBS_MUN_RED'
      Origin = 'RTB_IBS_MUN_RED'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_IBS_MUN_DESON: TBCDField
      DisplayLabel = 'IBS Mun Deson (%)'
      FieldName = 'RTB_IBS_MUN_DESON'
      Origin = 'RTB_IBS_MUN_DESON'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_CBS_ALIQ: TBCDField
      DisplayLabel = 'CBS (%)'
      FieldName = 'RTB_CBS_ALIQ'
      Origin = 'RTB_CBS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_CBS_DIF: TBCDField
      DisplayLabel = 'CBS Dif (%)'
      FieldName = 'RTB_CBS_DIF'
      Origin = 'RTB_CBS_DIF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_CBS_RED: TBCDField
      DisplayLabel = 'CBS Red (%)'
      FieldName = 'RTB_CBS_RED'
      Origin = 'RTB_CBS_RED'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_CPRES_COD: TIntegerField
      DisplayLabel = 'C'#243'digo Cr'#233'dito Presumido'
      FieldName = 'RTB_CPRES_COD'
      Origin = 'RTB_CPRES_COD'
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_CBS_DESON: TBCDField
      DisplayLabel = 'CBS Deson (%)'
      FieldName = 'RTB_CBS_DESON'
      Origin = 'RTB_CBS_DESON'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_CBS_CPRES_ALIQ: TBCDField
      DisplayLabel = 'CBS Cred Pres (%)'
      FieldName = 'RTB_CBS_CPRES_ALIQ'
      Origin = 'RTB_CBS_CPRES_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_MONO_CBS_ALIQ: TBCDField
      DisplayLabel = 'CBS Mono (%)'
      FieldName = 'RTB_MONO_CBS_ALIQ'
      Origin = 'RTB_MONO_CBS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_IBS_CPRES_ALIQ: TBCDField
      DisplayLabel = 'IBS Cred Pres (%)'
      FieldName = 'RTB_IBS_CPRES_ALIQ'
      Origin = 'RTB_IBS_CPRES_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_MONO_IBS_ALIQ: TBCDField
      DisplayLabel = 'IBS Mono (%)'
      FieldName = 'RTB_MONO_IBS_ALIQ'
      Origin = 'RTB_MONO_IBS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_MONO_CBS_RETEN: TBCDField
      DisplayLabel = 'CBS Mono Reten'#231'ao (%)'
      FieldName = 'RTB_MONO_CBS_RETEN'
      Origin = 'RTB_MONO_CBS_RETEN'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_MONO_IBS_RETEN: TBCDField
      DisplayLabel = 'IBS Mono Reten'#231#227'o (%)'
      FieldName = 'RTB_MONO_IBS_RETEN'
      Origin = 'RTB_MONO_IBS_RETEN'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_MONO_CBS_RET: TBCDField
      DisplayLabel = 'CBS Mono Retido (%)'
      FieldName = 'RTB_MONO_CBS_RET'
      Origin = 'RTB_MONO_CBS_RET'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_MONO_IBS_RET: TBCDField
      DisplayLabel = 'IBS Mono Retido (%)'
      FieldName = 'RTB_MONO_IBS_RET'
      Origin = 'RTB_MONO_IBS_RET'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_MONO_CBS_DIF: TBCDField
      DisplayLabel = 'CBS Mono Dif (%)'
      FieldName = 'RTB_MONO_CBS_DIF'
      Origin = 'RTB_MONO_CBS_DIF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_MONO_IBS_DIF: TBCDField
      DisplayLabel = 'IBS Mono Dif (%)'
      FieldName = 'RTB_MONO_IBS_DIF'
      Origin = 'RTB_MONO_IBS_DIF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_REG_CLASS_TRIB: TStringField
      DisplayLabel = 'cClassTrib Trib. Regular'
      FieldName = 'RTB_REG_CLASS_TRIB'
      Origin = 'RTB_REG_CLASS_TRIB'
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_REG_CST: TStringField
      DisplayLabel = 'CST Trib. Regular '
      FieldName = 'RTB_REG_CST'
      Origin = 'RTB_REG_CST'
      Size = 3
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_REG_IBS_UF_ALIQ: TBCDField
      DisplayLabel = 'Trib. Regular IBS UF (%)'
      FieldName = 'RTB_REG_IBS_UF_ALIQ'
      Origin = 'RTB_REG_IBS_UF_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_REG_IBS_MUN_ALIQ: TBCDField
      DisplayLabel = 'Trib. Regular IBS Mun (%)'
      FieldName = 'RTB_REG_IBS_MUN_ALIQ'
      Origin = 'RTB_REG_IBS_MUN_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_REG_CBS_ALIQ: TBCDField
      DisplayLabel = 'Trib. Regular CBS (%)'
      FieldName = 'RTB_REG_CBS_ALIQ'
      Origin = 'RTB_REG_CBS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_IS_CST: TStringField
      DisplayLabel = 'CST IS'
      FieldName = 'RTB_IS_CST'
      Origin = 'RTB_IS_CST'
      Size = 3
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_IS_CLASS_TRIB: TStringField
      DisplayLabel = 'cClassTrib IS'
      FieldName = 'RTB_IS_CLASS_TRIB'
      Origin = 'RTB_IS_CLASS_TRIB'
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_IS_ALIQ: TBCDField
      DisplayLabel = 'IS (%)'
      FieldName = 'RTB_IS_ALIQ'
      Origin = 'RTB_IS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_IS_ESP_ALIQ: TBCDField
      DisplayLabel = 'IS por unid. (%)'
      FieldName = 'RTB_IS_ESP_ALIQ'
      Origin = 'RTB_IS_ESP_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRA_TRIBUTARIARTB_CLASS_TRIB: TStringField
      DisplayLabel = 'CClassTrib'
      FieldName = 'RTB_CLASS_TRIB'
      Origin = 'RTB_CLASS_TRIB'
    end
    object fdqryLISTA_REGRA_TRIBUTARIACTRB_ANEXO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Anexo'
      FieldName = 'CTRB_ANEXO'
      Origin = 'CTRB_ANEXO'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsLISTA_REGRA_TRIBUTARIA: TDataSource
    DataSet = fdqryLISTA_REGRA_TRIBUTARIA
    Left = 176
    Top = 120
  end
  object fdqryTB_REGRA_TRIBUTARIA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtransRegra
    SQL.Strings = (
      'select '
      '  TB_REGRA_TRIBUTARIA.*'
      'from TB_REGRA_TRIBUTARIA'
      'where TB_REGRA_TRIBUTARIA.RTB_ID = :RTB_ID')
    Left = 376
    Top = 56
    ParamData = <
      item
        Name = 'RTB_ID'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_REGRA_TRIBUTARIARTB_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'RTB_ID'
      Origin = 'RTB_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'RTB_DESCRICAO'
      Origin = 'RTB_DESCRICAO'
      Size = 1000
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'RTB_EMPRESA'
      Origin = 'RTB_EMPRESA'
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_ULTIMA_ALTERACAO: TSQLTimeStampField
      DisplayLabel = #218'ltima Altera'#231#227'o'
      FieldName = 'RTB_ULTIMA_ALTERACAO'
      Origin = 'RTB_ULTIMA_ALTERACAO'
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_CST_CBS_IBS: TStringField
      DisplayLabel = 'CST CBS IBS'
      FieldName = 'RTB_CST_CBS_IBS'
      Origin = 'RTB_CST_CBS_IBS'
      Size = 3
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_IBS_UF_ALIQ: TBCDField
      DisplayLabel = 'IBS UF (%)'
      FieldName = 'RTB_IBS_UF_ALIQ'
      Origin = 'RTB_IBS_UF_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_IBS_UF_DIF: TBCDField
      DisplayLabel = 'IBS UF Dif (%)'
      FieldName = 'RTB_IBS_UF_DIF'
      Origin = 'RTB_IBS_UF_DIF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_IBS_UF_RED: TBCDField
      DisplayLabel = 'IBS UF Red (%)'
      FieldName = 'RTB_IBS_UF_RED'
      Origin = 'RTB_IBS_UF_RED'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_IBS_UF_DESON: TBCDField
      DisplayLabel = 'IBS UF Deson (%)'
      FieldName = 'RTB_IBS_UF_DESON'
      Origin = 'RTB_IBS_UF_DESON'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_IBS_MUN_ALIQ: TBCDField
      DisplayLabel = 'IBS Mun (%)'
      FieldName = 'RTB_IBS_MUN_ALIQ'
      Origin = 'RTB_IBS_MUN_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_IBS_MUN_DIF: TBCDField
      DisplayLabel = 'IBS Mun Dif (%)'
      FieldName = 'RTB_IBS_MUN_DIF'
      Origin = 'RTB_IBS_MUN_DIF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_IBS_MUN_RED: TBCDField
      DisplayLabel = 'IBS Mun Red (%)'
      FieldName = 'RTB_IBS_MUN_RED'
      Origin = 'RTB_IBS_MUN_RED'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_IBS_MUN_DESON: TBCDField
      DisplayLabel = 'IBS Mun Deson (%)'
      FieldName = 'RTB_IBS_MUN_DESON'
      Origin = 'RTB_IBS_MUN_DESON'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_IBS_CPRES_ALIQ: TBCDField
      DisplayLabel = 'IBS Cred Pres (%)'
      FieldName = 'RTB_IBS_CPRES_ALIQ'
      Origin = 'RTB_IBS_CPRES_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_CBS_ALIQ: TBCDField
      DisplayLabel = 'CBS (%)'
      FieldName = 'RTB_CBS_ALIQ'
      Origin = 'RTB_CBS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_CBS_DIF: TBCDField
      DisplayLabel = 'CBS Dif (%)'
      FieldName = 'RTB_CBS_DIF'
      Origin = 'RTB_CBS_DIF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_CBS_RED: TBCDField
      DisplayLabel = 'CBS Red (%)'
      FieldName = 'RTB_CBS_RED'
      Origin = 'RTB_CBS_RED'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_CBS_DESON: TBCDField
      DisplayLabel = 'CBS Deson (%)'
      FieldName = 'RTB_CBS_DESON'
      Origin = 'RTB_CBS_DESON'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_CBS_CPRES_ALIQ: TBCDField
      DisplayLabel = 'CBS Cred Pres (%)'
      FieldName = 'RTB_CBS_CPRES_ALIQ'
      Origin = 'RTB_CBS_CPRES_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_MONO_CBS_ALIQ: TBCDField
      DisplayLabel = 'CBS Mono (%)'
      FieldName = 'RTB_MONO_CBS_ALIQ'
      Origin = 'RTB_MONO_CBS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_MONO_IBS_ALIQ: TBCDField
      DisplayLabel = 'IBS Mono (%)'
      FieldName = 'RTB_MONO_IBS_ALIQ'
      Origin = 'RTB_MONO_IBS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_MONO_CBS_RETEN: TBCDField
      DisplayLabel = 'CBS Mono Reten'#231'ao (%)'
      FieldName = 'RTB_MONO_CBS_RETEN'
      Origin = 'RTB_MONO_CBS_RETEN'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_MONO_IBS_RETEN: TBCDField
      DisplayLabel = 'IBS Mono Reten'#231#227'o (%)'
      FieldName = 'RTB_MONO_IBS_RETEN'
      Origin = 'RTB_MONO_IBS_RETEN'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_MONO_CBS_RET: TBCDField
      DisplayLabel = 'CBS Mono Retido (%)'
      FieldName = 'RTB_MONO_CBS_RET'
      Origin = 'RTB_MONO_CBS_RET'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_CLASS_TRIB: TStringField
      DisplayLabel = 'CClassTrib'
      FieldName = 'RTB_CLASS_TRIB'
      Origin = 'RTB_CLASS_TRIB'
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_MONO_IBS_RET: TBCDField
      DisplayLabel = 'IBS Mono Retido (%)'
      FieldName = 'RTB_MONO_IBS_RET'
      Origin = 'RTB_MONO_IBS_RET'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_MONO_CBS_DIF: TBCDField
      DisplayLabel = 'CBS Mono Dif (%)'
      FieldName = 'RTB_MONO_CBS_DIF'
      Origin = 'RTB_MONO_CBS_DIF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_MONO_IBS_DIF: TBCDField
      DisplayLabel = 'IBS Mono Dif (%)'
      FieldName = 'RTB_MONO_IBS_DIF'
      Origin = 'RTB_MONO_IBS_DIF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_REG_CST: TStringField
      DisplayLabel = 'CST Trib. Regular '
      FieldName = 'RTB_REG_CST'
      Origin = 'RTB_REG_CST'
      Size = 3
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_REG_IBS_UF_ALIQ: TBCDField
      DisplayLabel = 'Trib. Regular IBS UF (%)'
      FieldName = 'RTB_REG_IBS_UF_ALIQ'
      Origin = 'RTB_REG_IBS_UF_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_REG_IBS_MUN_ALIQ: TBCDField
      DisplayLabel = 'Trib. Regular IBS Mun (%)'
      FieldName = 'RTB_REG_IBS_MUN_ALIQ'
      Origin = 'RTB_REG_IBS_MUN_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_REG_CBS_ALIQ: TBCDField
      DisplayLabel = 'Trib. Regular CBS (%)'
      FieldName = 'RTB_REG_CBS_ALIQ'
      Origin = 'RTB_REG_CBS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_REG_CLASS_TRIB: TStringField
      DisplayLabel = 'cClassTrib Trib. Regular'
      FieldName = 'RTB_REG_CLASS_TRIB'
      Origin = 'RTB_REG_CLASS_TRIB'
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_IS_CST: TStringField
      DisplayLabel = 'CST IS'
      FieldName = 'RTB_IS_CST'
      Origin = 'RTB_IS_CST'
      Size = 3
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_IS_CLASS_TRIB: TStringField
      DisplayLabel = 'cClassTrib IS'
      FieldName = 'RTB_IS_CLASS_TRIB'
      Origin = 'RTB_IS_CLASS_TRIB'
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_IS_ALIQ: TBCDField
      DisplayLabel = 'IS (%)'
      FieldName = 'RTB_IS_ALIQ'
      Origin = 'RTB_IS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_IS_ESP_ALIQ: TBCDField
      DisplayLabel = 'IS por unid. (%)'
      FieldName = 'RTB_IS_ESP_ALIQ'
      Origin = 'RTB_IS_ESP_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_REGRA_TRIBUTARIA: TIntegerField
      DisplayLabel = 'Regra Pai'
      FieldName = 'RTB_REGRA_TRIBUTARIA'
      Origin = 'RTB_REGRA_TRIBUTARIA'
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_NATUREZA_OPERACAO: TIntegerField
      DisplayLabel = 'Natureza Opera'#231#227'o'
      FieldName = 'RTB_NATUREZA_OPERACAO'
      Origin = 'RTB_NATUREZA_OPERACAO'
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_ESTADO: TIntegerField
      DisplayLabel = 'Estado'
      FieldName = 'RTB_ESTADO'
      Origin = 'RTB_ESTADO'
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_REGIME_DEST: TStringField
      DisplayLabel = 'Regime Destinat'#225'rio'
      FieldName = 'RTB_REGIME_DEST'
      Origin = 'RTB_REGIME_DEST'
      Size = 2
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_ZONA_FRANCA: TStringField
      DisplayLabel = 'Zona Franca Manaus'
      FieldName = 'RTB_ZONA_FRANCA'
      Origin = 'RTB_ZONA_FRANCA'
      Size = 1
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'RTB_STATUS'
      Origin = 'RTB_STATUS'
      Size = 1
    end
    object fdqryTB_REGRA_TRIBUTARIARTB_CPRES_COD: TIntegerField
      DisplayLabel = 'C'#243'digo Cr'#233'dito Presumido'
      FieldName = 'RTB_CPRES_COD'
      Origin = 'RTB_CPRES_COD'
    end
  end
  object fdqryPESQUISA_REGRA_TRIBUTARIA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtransRegra
    SQL.Strings = (
      ''
      'select'
      
        '    TB_CST.CST_CODIGO || '#39' - '#39' || TB_CST.CST_DESCRICAO AS SITUAC' +
        'AO,'
      '    tb_regra_tributaria.rtb_class_trib,'
      '    tb_regra_tributaria.rtb_id,'
      '    tb_regra_tributaria.rtb_descricao,'
      '    tb_class_trib.ctrb_descricao'
      'from tb_regra_tributaria'
      
        '   inner join tb_cst on (tb_regra_tributaria.rtb_cst_cbs_ibs = t' +
        'b_cst.cst_codigo)'
      
        '   inner join tb_class_trib on (tb_regra_tributaria.rtb_class_tr' +
        'ib = tb_class_trib.ctrb_codigo)'
      'where'
      '  tb_regra_tributaria.rtb_status = '#39'A'#39
      '  and'
      '  Coalesce(TB_REGRA_TRIBUTARIA.RTB_REGRA_TRIBUTARIA, 0) = 0'
      
        'order by TB_CLASS_TRIB.CTRB_CST, TB_CLASS_TRIB.CTRB_CODIGO, tb_r' +
        'egra_tributaria.rtb_id')
    Left = 176
    Top = 184
    object fdqryPESQUISA_REGRA_TRIBUTARIARTB_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'RTB_ID'
      Origin = 'RTB_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_REGRA_TRIBUTARIARTB_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 100
      FieldName = 'RTB_DESCRICAO'
      Origin = 'RTB_DESCRICAO'
      Size = 1000
    end
    object fdqryPESQUISA_REGRA_TRIBUTARIARTB_CLASS_TRIB: TStringField
      DisplayLabel = 'CClassTrib'
      FieldName = 'RTB_CLASS_TRIB'
      Origin = 'RTB_CLASS_TRIB'
    end
    object fdqryPESQUISA_REGRA_TRIBUTARIACTRB_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o ClassTrib'
      DisplayWidth = 200
      FieldName = 'CTRB_DESCRICAO'
      Origin = 'CTRB_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1000
    end
    object fdqryPESQUISA_REGRA_TRIBUTARIASITUACAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Situa'#231#227'o Tribut'#225'ria'
      FieldName = 'SITUACAO'
      Origin = 'SITUACAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 506
    end
  end
  object dsPESQUISA_REGRA_TRIBUTARIA: TDataSource
    DataSet = fdqryPESQUISA_REGRA_TRIBUTARIA
    Left = 176
    Top = 240
  end
  object fdqryLISTA_REGRAS_ESPECIFICAS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtransRegra
    SQL.Strings = (
      'select '
      '  TB_REGRA_TRIBUTARIA.*,'
      '  est.EST_SIGLA,'
      '  est.EST_NOME,'
      '  nat.NOP_DESCRICAO'
      'from TB_REGRA_TRIBUTARIA'
      
        'left outer join tb_natureza_operacao nat on (TB_REGRA_TRIBUTARIA' +
        '.RTB_NATUREZA_OPERACAO = nat.NOP_ID)'
      
        'left outer join tb_estado est on (TB_REGRA_TRIBUTARIA.RTB_ESTADO' +
        ' = est.EST_ID)'
      'where'
      '  RTB_REGRA_TRIBUTARIA = :RTB_REGRA_TRIBUTARIA ')
    Left = 376
    Top = 120
    ParamData = <
      item
        Name = 'RTB_REGRA_TRIBUTARIA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'RTB_ID'
      Origin = 'RTB_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'RTB_DESCRICAO'
      Origin = 'RTB_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'RTB_EMPRESA'
      Origin = 'RTB_EMPRESA'
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_ULTIMA_ALTERACAO: TSQLTimeStampField
      DisplayLabel = #218'ltima Altera'#231#227'o'
      FieldName = 'RTB_ULTIMA_ALTERACAO'
      Origin = 'RTB_ULTIMA_ALTERACAO'
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_CST_CBS_IBS: TStringField
      DisplayLabel = 'CST CBS IBS'
      FieldName = 'RTB_CST_CBS_IBS'
      Origin = 'RTB_CST_CBS_IBS'
      Size = 3
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_IBS_UF_ALIQ: TBCDField
      DisplayLabel = 'IBS UF (%)'
      FieldName = 'RTB_IBS_UF_ALIQ'
      Origin = 'RTB_IBS_UF_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_IBS_UF_DIF: TBCDField
      DisplayLabel = 'IBS UF Dif (%)'
      FieldName = 'RTB_IBS_UF_DIF'
      Origin = 'RTB_IBS_UF_DIF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_IBS_UF_RED: TBCDField
      DisplayLabel = 'IBS UF Red (%)'
      FieldName = 'RTB_IBS_UF_RED'
      Origin = 'RTB_IBS_UF_RED'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_IBS_UF_DESON: TBCDField
      DisplayLabel = 'IBS UF Deson (%)'
      FieldName = 'RTB_IBS_UF_DESON'
      Origin = 'RTB_IBS_UF_DESON'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_IBS_MUN_ALIQ: TBCDField
      DisplayLabel = 'IBS Mun (%)'
      FieldName = 'RTB_IBS_MUN_ALIQ'
      Origin = 'RTB_IBS_MUN_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_IBS_MUN_DIF: TBCDField
      DisplayLabel = 'IBS Mun Dif (%)'
      FieldName = 'RTB_IBS_MUN_DIF'
      Origin = 'RTB_IBS_MUN_DIF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_IBS_MUN_RED: TBCDField
      DisplayLabel = 'IBS Mun Red (%)'
      FieldName = 'RTB_IBS_MUN_RED'
      Origin = 'RTB_IBS_MUN_RED'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_IBS_MUN_DESON: TBCDField
      DisplayLabel = 'IBS Mun Deson (%)'
      FieldName = 'RTB_IBS_MUN_DESON'
      Origin = 'RTB_IBS_MUN_DESON'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_CBS_ALIQ: TBCDField
      DisplayLabel = 'CBS (%)'
      FieldName = 'RTB_CBS_ALIQ'
      Origin = 'RTB_CBS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_CBS_DIF: TBCDField
      DisplayLabel = 'CBS Dif (%)'
      FieldName = 'RTB_CBS_DIF'
      Origin = 'RTB_CBS_DIF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_CBS_RED: TBCDField
      DisplayLabel = 'CBS Red (%)'
      FieldName = 'RTB_CBS_RED'
      Origin = 'RTB_CBS_RED'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_CBS_DESON: TBCDField
      DisplayLabel = 'CBS Deson (%)'
      FieldName = 'RTB_CBS_DESON'
      Origin = 'RTB_CBS_DESON'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_CPRES_COD: TIntegerField
      DisplayLabel = 'C'#243'digo Cr'#233'dito Presumido'
      FieldName = 'RTB_CPRES_COD'
      Origin = 'RTB_CPRES_COD'
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_IBS_CPRES_ALIQ: TBCDField
      DisplayLabel = 'IBS Cred Pres (%)'
      FieldName = 'RTB_IBS_CPRES_ALIQ'
      Origin = 'RTB_IBS_CPRES_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_CBS_CPRES_ALIQ: TBCDField
      DisplayLabel = 'CBS Cred Pres (%)'
      FieldName = 'RTB_CBS_CPRES_ALIQ'
      Origin = 'RTB_CBS_CPRES_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_MONO_CBS_ALIQ: TBCDField
      DisplayLabel = 'CBS Mono (%)'
      FieldName = 'RTB_MONO_CBS_ALIQ'
      Origin = 'RTB_MONO_CBS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_MONO_IBS_ALIQ: TBCDField
      DisplayLabel = 'IBS Mono (%)'
      FieldName = 'RTB_MONO_IBS_ALIQ'
      Origin = 'RTB_MONO_IBS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_MONO_CBS_RETEN: TBCDField
      DisplayLabel = 'CBS Mono Reten'#231'ao (%)'
      FieldName = 'RTB_MONO_CBS_RETEN'
      Origin = 'RTB_MONO_CBS_RETEN'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_MONO_IBS_RETEN: TBCDField
      DisplayLabel = 'IBS Mono Reten'#231#227'o (%)'
      FieldName = 'RTB_MONO_IBS_RETEN'
      Origin = 'RTB_MONO_IBS_RETEN'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_MONO_CBS_RET: TBCDField
      DisplayLabel = 'CBS Mono Retido (%)'
      FieldName = 'RTB_MONO_CBS_RET'
      Origin = 'RTB_MONO_CBS_RET'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_MONO_IBS_RET: TBCDField
      DisplayLabel = 'IBS Mono Retido (%)'
      FieldName = 'RTB_MONO_IBS_RET'
      Origin = 'RTB_MONO_IBS_RET'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_MONO_CBS_DIF: TBCDField
      DisplayLabel = 'CBS Mono Dif (%)'
      FieldName = 'RTB_MONO_CBS_DIF'
      Origin = 'RTB_MONO_CBS_DIF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_MONO_IBS_DIF: TBCDField
      DisplayLabel = 'IBS Mono Dif (%)'
      FieldName = 'RTB_MONO_IBS_DIF'
      Origin = 'RTB_MONO_IBS_DIF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_REG_CLASS_TRIB: TStringField
      DisplayLabel = 'cClassTrib Trib. Regular'
      FieldName = 'RTB_REG_CLASS_TRIB'
      Origin = 'RTB_REG_CLASS_TRIB'
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_REG_CST: TStringField
      DisplayLabel = 'CST Trib. Regular '
      FieldName = 'RTB_REG_CST'
      Origin = 'RTB_REG_CST'
      Size = 3
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_REG_IBS_UF_ALIQ: TBCDField
      DisplayLabel = 'Trib. Regular IBS UF (%)'
      FieldName = 'RTB_REG_IBS_UF_ALIQ'
      Origin = 'RTB_REG_IBS_UF_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_REG_IBS_MUN_ALIQ: TBCDField
      DisplayLabel = 'Trib. Regular IBS Mun (%)'
      FieldName = 'RTB_REG_IBS_MUN_ALIQ'
      Origin = 'RTB_REG_IBS_MUN_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_REG_CBS_ALIQ: TBCDField
      DisplayLabel = 'Trib. Regular CBS (%)'
      FieldName = 'RTB_REG_CBS_ALIQ'
      Origin = 'RTB_REG_CBS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_IS_CST: TStringField
      DisplayLabel = 'CST IS'
      FieldName = 'RTB_IS_CST'
      Origin = 'RTB_IS_CST'
      Size = 3
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_IS_CLASS_TRIB: TStringField
      DisplayLabel = 'cClassTrib IS'
      FieldName = 'RTB_IS_CLASS_TRIB'
      Origin = 'RTB_IS_CLASS_TRIB'
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_IS_ALIQ: TBCDField
      DisplayLabel = 'IS (%)'
      FieldName = 'RTB_IS_ALIQ'
      Origin = 'RTB_IS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_IS_ESP_ALIQ: TBCDField
      DisplayLabel = 'IS por unid. (%)'
      FieldName = 'RTB_IS_ESP_ALIQ'
      Origin = 'RTB_IS_ESP_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_CLASS_TRIB: TStringField
      DisplayLabel = 'CClassTrib'
      FieldName = 'RTB_CLASS_TRIB'
      Origin = 'RTB_CLASS_TRIB'
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_REGRA_TRIBUTARIA: TIntegerField
      FieldName = 'RTB_REGRA_TRIBUTARIA'
      Origin = 'RTB_REGRA_TRIBUTARIA'
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_NATUREZA_OPERACAO: TIntegerField
      DisplayLabel = 'Nat. Op'
      FieldName = 'RTB_NATUREZA_OPERACAO'
      Origin = 'RTB_NATUREZA_OPERACAO'
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_ESTADO: TIntegerField
      DisplayLabel = 'Estado'
      FieldName = 'RTB_ESTADO'
      Origin = 'RTB_ESTADO'
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_REGIME_DEST: TStringField
      DisplayLabel = 'Regime Destinat'#225'rio'
      FieldName = 'RTB_REGIME_DEST'
      Origin = 'RTB_REGIME_DEST'
      Size = 2
    end
    object fdqryLISTA_REGRAS_ESPECIFICASRTB_ZONA_FRANCA: TStringField
      DisplayLabel = 'Zona Franca'
      FieldName = 'RTB_ZONA_FRANCA'
      Origin = 'RTB_ZONA_FRANCA'
      Size = 1
    end
    object fdqryLISTA_REGRAS_ESPECIFICASEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_REGRAS_ESPECIFICASEST_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome UF'
      FieldName = 'EST_NOME'
      Origin = 'EST_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_REGRAS_ESPECIFICASNOP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Natureza Opera'#231#227'o'
      FieldName = 'NOP_DESCRICAO'
      Origin = 'NOP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
end
