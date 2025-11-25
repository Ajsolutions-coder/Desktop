object DMTabelaPreco: TDMTabelaPreco
  OldCreateOrder = False
  Height = 277
  Width = 589
  object fdqryLISTA_TABELA_PRECO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsctnTABELA_PRECO
    SQL.Strings = (
      'select '
      '    tb_tabela_preco.tbp_empresa,'
      '    tb_tabela_preco.tbp_id,'
      '    tb_tabela_preco.tbp_status,'
      '    tb_tabela_preco.tbp_descricao,'
      '    tb_tabela_preco.tbp_tipo,'
      '    tb_tabela_preco.tbp_desconto_acrescimo'
      'from tb_tabela_preco'
      'where '
      '   ('
      '      (tb_tabela_preco.tbp_empresa = :tbp_empresa)'
      '   )'
      'order by tb_tabela_preco.tbp_descricao')
    Left = 112
    Top = 112
    ParamData = <
      item
        Name = 'TBP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_TABELA_PRECOTBP_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'TBP_EMPRESA'
      Origin = 'TBP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_TABELA_PRECOTBP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'TBP_ID'
      Origin = 'TBP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_TABELA_PRECOTBP_STATUS: TStringField
      Alignment = taCenter
      DisplayLabel = 'Status'
      FieldName = 'TBP_STATUS'
      Origin = 'TBP_STATUS'
      Size = 1
    end
    object fdqryLISTA_TABELA_PRECOTBP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'TBP_DESCRICAO'
      Origin = 'TBP_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_TABELA_PRECOTBP_TIPO: TStringField
      DisplayLabel = 'Tipo Tabela'
      FieldName = 'TBP_TIPO'
      Origin = 'TBP_TIPO'
      Size = 1
    end
    object bcdfldLISTA_TABELA_PRECOTBP_DESCONTO_ACRESCIMO: TBCDField
      DisplayLabel = 'Valor (%)'
      FieldName = 'TBP_DESCONTO_ACRESCIMO'
      Origin = 'TBP_DESCONTO_ACRESCIMO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object fdqryTB_TABELA_PRECO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsctnTABELA_PRECO
    SQL.Strings = (
      'select '
      '    tb_tabela_preco.tbp_empresa,'
      '    tb_tabela_preco.tbp_id,'
      '    tb_tabela_preco.tbp_status,'
      '    tb_tabela_preco.tbp_descricao,'
      '    tb_tabela_preco.tbp_tipo,'
      '    tb_tabela_preco.tbp_desconto_acrescimo'
      'from tb_tabela_preco'
      'where '
      '   ('
      '      (tb_tabela_preco.tbp_empresa = :tbp_empresa)'
      '   and'
      '      (tb_tabela_preco.tbp_id = :tbp_id)'
      '   )')
    Left = 288
    Top = 112
    ParamData = <
      item
        Name = 'TBP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TBP_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_TABELA_PRECOTBP_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'TBP_EMPRESA'
      Origin = 'TBP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_TABELA_PRECOTBP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'TBP_ID'
      Origin = 'TBP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_TABELA_PRECOTBP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'TBP_STATUS'
      Origin = 'TBP_STATUS'
      Size = 1
    end
    object fdqryTB_TABELA_PRECOTBP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'TBP_DESCRICAO'
      Origin = 'TBP_DESCRICAO'
      Size = 100
    end
    object fdqryTB_TABELA_PRECOTBP_TIPO: TStringField
      DisplayLabel = 'Tipo Tabela'
      FieldName = 'TBP_TIPO'
      Origin = 'TBP_TIPO'
      Size = 1
    end
    object bcdfldTB_TABELA_PRECOTBP_DESCONTO_ACRESCIMO: TBCDField
      DisplayLabel = 'Valor (%)'
      FieldName = 'TBP_DESCONTO_ACRESCIMO'
      Origin = 'TBP_DESCONTO_ACRESCIMO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object fdtrnsctnTABELA_PRECO: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 120
    Top = 32
  end
  object dsLISTA_TABELA_PRECO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_TABELA_PRECO
    Left = 112
    Top = 168
  end
  object dsTB_TABELA_PRECO: TDataSource
    DataSet = fdqryTB_TABELA_PRECO
    Left = 288
    Top = 176
  end
  object fdqryPESQUISA_TABELA_PRECO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsctnTABELA_PRECO
    SQL.Strings = (
      'select '
      '    tb_tabela_preco.tbp_id,    '
      '    tb_tabela_preco.tbp_descricao,'
      '    case tb_tabela_preco.tbp_tipo when '#39'A'#39' then '#39'ACRESCIMO'#39
      '                                  when '#39'D'#39' then '#39'DESCONTO'#39
      '    end as tbp_tipo,'
      '    tb_tabela_preco.tbp_desconto_acrescimo'
      'from tb_tabela_preco'
      'where '
      '   ('
      '      (tb_tabela_preco.tbp_empresa = :tbp_empresa)'
      '   and '
      '      (tb_tabela_preco.tbp_status <> '#39'I'#39')'
      '   )'
      'order by tb_tabela_preco.tbp_descricao')
    Left = 456
    Top = 112
    ParamData = <
      item
        Name = 'TBP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_TABELA_PRECOTBP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'TBP_ID'
      Origin = 'TBP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_TABELA_PRECOTBP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'TBP_DESCRICAO'
      Origin = 'TBP_DESCRICAO'
      Size = 100
    end
    object fdqryPESQUISA_TABELA_PRECOTBP_TIPO: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo Tabela'
      DisplayWidth = 12
      FieldName = 'TBP_TIPO'
      Origin = 'TBP_TIPO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 9
    end
    object fdqryPESQUISA_TABELA_PRECOTBP_DESCONTO_ACRESCIMO: TBCDField
      DisplayLabel = 'Valor (%)'
      DisplayWidth = 11
      FieldName = 'TBP_DESCONTO_ACRESCIMO'
      Origin = 'TBP_DESCONTO_ACRESCIMO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsPESQUISA_TABELA_PRECO: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_TABELA_PRECO
    Left = 456
    Top = 184
  end
end
