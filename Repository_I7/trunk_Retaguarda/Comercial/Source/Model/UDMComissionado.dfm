object DMComissionado: TDMComissionado
  OldCreateOrder = False
  Height = 336
  Width = 815
  object fdtrnsComissionado: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 88
    Top = 24
  end
  object fdqryLISTA_COMISSIONADO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsComissionado
    SQL.Strings = (
      'select '
      '    tb_comissionado.com_empresa,'
      '    tb_comissionado.com_id,'
      '    tb_comissionado.com_nome_desc'
      'from tb_comissionado'
      'where '
      '   ('
      '      (tb_comissionado.com_empresa = :com_empresa)'
      '   )'
      'order by tb_comissionado.com_id desc')
    Left = 80
    Top = 112
    ParamData = <
      item
        Name = 'COM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_COMISSIONADOCOM_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'COM_EMPRESA'
      Origin = 'COM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_COMISSIONADOCOM_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'COM_ID'
      Origin = 'COM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_COMISSIONADOCOM_NOME_DESC: TStringField
      DisplayLabel = 'Nome / Descri'#231#227'o'
      FieldName = 'COM_NOME_DESC'
      Origin = 'COM_NOME_DESC'
      Size = 60
    end
  end
  object fdqryTB_COMISSIONADO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsComissionado
    SQL.Strings = (
      'select '
      '    tb_comissionado.com_empresa,'
      '    tb_comissionado.com_id,'
      '    tb_comissionado.com_nome_desc'
      'from tb_comissionado'
      'where '
      '   ('
      '      (tb_comissionado.com_empresa = :com_empresa)'
      '   and '
      '      (tb_comissionado.com_id = :com_id)'
      '   )'
      'order by tb_comissionado.com_id desc')
    Left = 224
    Top = 112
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
    object fdqryTB_COMISSIONADOCOM_EMPRESA: TIntegerField
      FieldName = 'COM_EMPRESA'
      Origin = 'COM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_COMISSIONADOCOM_ID: TIntegerField
      FieldName = 'COM_ID'
      Origin = 'COM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_COMISSIONADOCOM_NOME_DESC: TStringField
      FieldName = 'COM_NOME_DESC'
      Origin = 'COM_NOME_DESC'
      Size = 60
    end
  end
  object dsLISTA_COMISSIONADO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_COMISSIONADO
    Left = 80
    Top = 172
  end
  object dsTB_COMISSIONADO: TDataSource
    DataSet = fdqryTB_COMISSIONADO
    Left = 224
    Top = 176
  end
  object fdqryPESQUISA_COMISSIONADO: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_comissionado.com_empresa,'
      '    tb_comissionado.com_id,'
      '    tb_comissionado.com_nome_desc'
      'from tb_comissionado'
      'where '
      '   ('
      '      (tb_comissionado.com_empresa = :com_empresa)'
      '   )'
      'order by tb_comissionado.com_id desc')
    Left = 400
    Top = 116
    ParamData = <
      item
        Name = 'COM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_COMISSIONADOCOM_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'COM_ID'
      Origin = 'COM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_COMISSIONADOCOM_NOME_DESC: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'COM_NOME_DESC'
      Origin = 'COM_NOME_DESC'
      Size = 60
    end
    object fdqryPESQUISA_COMISSIONADOCOM_EMPRESA: TIntegerField
      FieldName = 'COM_EMPRESA'
      Origin = 'COM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
  end
  object dsPESQUISA_COMISSIONADO: TDataSource
    DataSet = fdqryPESQUISA_COMISSIONADO
    Left = 400
    Top = 180
  end
  object fdqryRelComissionado: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_comissionado.com_empresa,'
      '    tb_comissionado.com_id,'
      '    tb_comissionado.com_nome_desc,'
      '    count (tb_orcamento.orc_id) AS QTD_ORCAMENTO,'
      '    sum (tb_orcamento.orc_valor_total) AS VALOR_ORCAMENTO'
      'from tb_comissionado'
      
        '   left outer join tb_orcamento on (tb_comissionado.com_id = tb_' +
        'orcamento.orc_comissionado) and (tb_comissionado.com_empresa = t' +
        'b_orcamento.orc_empresa)'
      'where '
      '   ('
      '      (tb_comissionado.com_empresa = :com_empresa)'
      '   and '
      
        '      (tb_orcamento.orc_dt_faturamento between :data_inicial and' +
        ' :data_final)'
      '   and '
      '      (tb_orcamento.orc_status = '#39'F'#39')'
      '   )'
      
        'group by tb_comissionado.com_empresa, tb_comissionado.com_id, tb' +
        '_comissionado.com_nome_desc'
      'order by qtd_orcamento desc')
    Left = 400
    Top = 36
    ParamData = <
      item
        Name = 'COM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryRelComissionadoCOM_EMPRESA: TIntegerField
      FieldName = 'COM_EMPRESA'
      Origin = 'COM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRelComissionadoCOM_ID: TIntegerField
      FieldName = 'COM_ID'
      Origin = 'COM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRelComissionadoCOM_NOME_DESC: TStringField
      FieldName = 'COM_NOME_DESC'
      Origin = 'COM_NOME_DESC'
      Size = 60
    end
    object fdqryRelComissionadoQTD_ORCAMENTO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'QTD_ORCAMENTO'
      Origin = 'QTD_ORCAMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRelComissionadoVALOR_ORCAMENTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_ORCAMENTO'
      Origin = 'VALOR_ORCAMENTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
end
