object DMMsgFiscal: TDMMsgFiscal
  Height = 422
  Width = 562
  object fdtrnsMsgFiscal: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMBase.fdconBase
    Left = 80
    Top = 32
  end
  object fdqryTB_MSG_FISCAL: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsMsgFiscal
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_msg_fiscal.msg_id,'
      '    tb_msg_fiscal.msg_descricao'
      'from tb_msg_fiscal'
      'where '
      '   ('
      '      (tb_msg_fiscal.msg_id = :msg_id)'
      '   )')
    Left = 80
    Top = 96
    ParamData = <
      item
        Name = 'MSG_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_MSG_FISCALMSG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'MSG_ID'
      Origin = 'MSG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_MSG_FISCALMSG_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'MSG_DESCRICAO'
      Origin = 'MSG_DESCRICAO'
      Size = 2000
    end
  end
  object dsTB_MSG_FISCAL: TDataSource
    DataSet = fdqryTB_MSG_FISCAL
    Left = 80
    Top = 160
  end
  object fdqryPESQUISA_MSG_FISCAL: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsMsgFiscal
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_msg_fiscal.msg_id,'
      '    tb_msg_fiscal.msg_descricao'
      'from tb_msg_fiscal'
      'order by tb_msg_fiscal.msg_descricao')
    Left = 272
    Top = 96
    object fdqryPESQUISA_MSG_FISCALMSG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'MSG_ID'
      Origin = 'MSG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_MSG_FISCALMSG_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'MSG_DESCRICAO'
      Origin = 'MSG_DESCRICAO'
      Size = 2000
    end
  end
end
