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
    Top = 159
  end
  object fdtrnsNCM: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 63
    Top = 24
  end
  object fdqryLISTA_NCM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNCM
    SQL.Strings = (
      'select'
      '    tb_ncm.ncm_codigo,'
      '    tb_ncm.ncm_descricao,'
      '    tb_ncm.ncm_status,'
      '    tb_ncm.ncm_tipo,'
      '    tb_ncm.ncm_aliq_nac,'
      '    tb_ncm.ncm_aliq_imp,'
      '    tb_ncm.ncm_aliq_est,'
      '    tb_ncm.ncm_aliq_mun'
      'from tb_ncm'
      'order by tb_ncm.ncm_codigo')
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
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NCMNCM_ALIQ_IMP: TBCDField
      DisplayLabel = 'Aliq. Importada'
      FieldName = 'NCM_ALIQ_IMP'
      Origin = 'NCM_ALIQ_IMP'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NCMNCM_ALIQ_EST: TBCDField
      DisplayLabel = 'Aliq. Estadual'
      FieldName = 'NCM_ALIQ_EST'
      Origin = 'NCM_ALIQ_EST'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NCMNCM_ALIQ_MUN: TBCDField
      DisplayLabel = 'Aliq. Municipal'
      FieldName = 'NCM_ALIQ_MUN'
      Origin = 'NCM_ALIQ_MUN'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NCMNCM_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'NCM_STATUS'
      Origin = 'NCM_STATUS'
      Size = 1
    end
  end
  object fdqryTB_NCM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNCM
    SQL.Strings = (
      'select '
      '    tb_ncm.ncm_codigo,'
      '    tb_ncm.ncm_descricao,'
      '    tb_ncm.ncm_status,'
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
    object fdqryTB_NCMNCM_STATUS: TStringField
      FieldName = 'NCM_STATUS'
      Origin = 'NCM_STATUS'
      Size = 1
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
    Top = 24
  end
  object fdqryLISTA_NCM_USADOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNCM
    SQL.Strings = (
      '    select'
      '        count(*) as prd_qtde,'
      '        tb_produto.prd_ncm,'
      '        tb_ncm.ncm_status,'
      '        tb_ncm.ncm_descricao'
      '    from tb_produto'
      
        '       left outer join tb_ncm on (tb_produto.prd_ncm = tb_ncm.nc' +
        'm_codigo)'
      '    where'
      '       ('
      '          (tb_produto.prd_empresa = :prd_empresa)'
      '        and'
      '          (tb_produto.prd_status <> '#39'I'#39')'
      '       )'
      'group by tb_produto.prd_ncm,'
      '         tb_ncm.ncm_status,'
      '         tb_ncm.ncm_descricao'
      ''
      'order by prd_qtde desc, tb_ncm.ncm_descricao')
    Left = 63
    Top = 224
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_NCM_USADOSPRD_QTDE: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Qtde'
      FieldName = 'PRD_QTDE'
      Origin = 'PRD_QTDE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NCM_USADOSPRD_NCM: TStringField
      DisplayLabel = 'C'#243'd. NCM'
      FieldName = 'PRD_NCM'
      Origin = 'PRD_NCM'
      Size = 8
    end
    object fdqryLISTA_NCM_USADOSNCM_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      FieldName = 'NCM_STATUS'
      Origin = 'NCM_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NCM_USADOSNCM_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'NCM_DESCRICAO'
      Origin = 'NCM_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_NCM_USADOS: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_NCM_USADOS
    Left = 63
    Top = 279
  end
end
