object DMComplemento: TDMComplemento
  OldCreateOrder = False
  Height = 244
  Width = 655
  object fdtrnsComplemento: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 64
    Top = 32
  end
  object fdqryLISTA_COMPLEMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsComplemento
    SQL.Strings = (
      'select '
      '    tb_complemento.com_empresa,'
      '    tb_complemento.com_id,'
      '    tb_complemento.com_descricao,'
      '    tb_complemento.com_valor,'
      '    tb_complemento.com_status,'
      '    tb_complemento.com_foto'
      'from tb_complemento'
      'where '
      '   ('
      '      (tb_complemento.com_empresa = :com_empresa) '
      '   )'
      'order by tb_complemento.com_descricao')
    Left = 80
    Top = 104
    ParamData = <
      item
        Name = 'COM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_COMPLEMENTOCOM_EMPRESA: TIntegerField
      FieldName = 'COM_EMPRESA'
      Origin = 'COM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_COMPLEMENTOCOM_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'COM_ID'
      Origin = 'COM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_COMPLEMENTOCOM_DESCRICAO: TStringField
      DisplayLabel = 'Decri'#231#227'o'
      FieldName = 'COM_DESCRICAO'
      Origin = 'COM_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_COMPLEMENTOCOM_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'COM_STATUS'
      Origin = 'COM_STATUS'
      Size = 1
    end
    object fdqryLISTA_COMPLEMENTOCOM_VALOR: TBCDField
      DisplayLabel = 'Valor Padr'#227'o'
      FieldName = 'COM_VALOR'
      Origin = 'COM_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_COMPLEMENTOCOM_FOTO: TStringField
      FieldName = 'COM_FOTO'
      Origin = 'COM_FOTO'
      Size = 500
    end
  end
  object dsLISTA_COMPLEMENTO: TDataSource
    DataSet = fdqryLISTA_COMPLEMENTO
    Left = 80
    Top = 152
  end
  object fdqryTB_COMPLEMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsComplemento
    SQL.Strings = (
      'select '
      '    tb_complemento.com_empresa,'
      '    tb_complemento.com_id,'
      '    tb_complemento.com_descricao,'
      '    tb_complemento.com_valor,'
      '    tb_complemento.com_status,'
      '    tb_complemento.com_foto'
      'from tb_complemento'
      'where '
      '   ('
      '      (tb_complemento.com_empresa = :com_empresa)'
      '   and '
      '      (tb_complemento.com_id = :com_id)'
      '   )')
    Left = 248
    Top = 104
    ParamData = <
      item
        Name = 'COM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'COM_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_COMPLEMENTOCOM_EMPRESA: TIntegerField
      FieldName = 'COM_EMPRESA'
      Origin = 'COM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_COMPLEMENTOCOM_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'COM_ID'
      Origin = 'COM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_COMPLEMENTOCOM_DESCRICAO: TStringField
      DisplayLabel = 'Decri'#231#227'o'
      FieldName = 'COM_DESCRICAO'
      Origin = 'COM_DESCRICAO'
      Size = 100
    end
    object fdqryTB_COMPLEMENTOCOM_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'COM_STATUS'
      Origin = 'COM_STATUS'
      Size = 1
    end
    object fdqryTB_COMPLEMENTOCOM_VALOR: TBCDField
      DisplayLabel = 'Valor Padr'#227'o'
      FieldName = 'COM_VALOR'
      Origin = 'COM_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_COMPLEMENTOCOM_FOTO: TStringField
      FieldName = 'COM_FOTO'
      Origin = 'COM_FOTO'
      Size = 500
    end
  end
  object dsTB_COMPLEMENTO: TDataSource
    DataSet = fdqryTB_COMPLEMENTO
    Left = 248
    Top = 152
  end
  object fdqryPESQUISA_COMPLEMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsComplemento
    SQL.Strings = (
      'select '
      '    tb_complemento.com_empresa,'
      '    tb_complemento.com_id,'
      '    tb_complemento.com_descricao,'
      '    tb_complemento.com_valor,'
      '    tb_complemento.com_status,'
      '    tb_complemento.com_foto,'
      '    case tb_complemento.com_status when '#39'A'#39' then '#39'ADICIONAR'#39
      '                                   when '#39'R'#39' then '#39'RETIRAR'#39
      '                                   when '#39'T'#39' then '#39'TODOS'#39
      '    end as Status'
      'from tb_complemento'
      'where '
      '   ('
      '      (tb_complemento.com_empresa = :com_empresa) '
      '     and'
      '      (tb_complemento.com_status <> '#39'I'#39') '
      '   )'
      'order by tb_complemento.com_descricao')
    Left = 440
    Top = 104
    ParamData = <
      item
        Name = 'COM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_COMPLEMENTOCOM_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'COM_ID'
      Origin = 'COM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_COMPLEMENTOCOM_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 40
      FieldName = 'COM_DESCRICAO'
      Origin = 'COM_DESCRICAO'
      Size = 100
    end
    object fdqryPESQUISA_COMPLEMENTOCOM_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'COM_VALOR'
      Origin = 'COM_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryPESQUISA_COMPLEMENTOSTATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      DisplayWidth = 15
      FieldName = 'STATUS'
      Origin = 'STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 9
    end
    object fdqryPESQUISA_COMPLEMENTOCOM_EMPRESA: TIntegerField
      FieldName = 'COM_EMPRESA'
      Origin = 'COM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
  end
  object dsPESQUISA_COMPLEMENTO: TDataSource
    DataSet = fdqryPESQUISA_COMPLEMENTO
    Left = 440
    Top = 152
  end
end
