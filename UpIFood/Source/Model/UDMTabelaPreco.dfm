object DMTabelaPreco: TDMTabelaPreco
  OldCreateOrder = False
  Height = 456
  Width = 589
  object fdtrnsctnTABELA_PRECO: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 120
    Top = 32
  end
  object fdqryPESQUISA_TABELA_PRECO: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsctnTABELA_PRECO
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_tabela_preco.tbp_status,'
      '    tb_tabela_preco.tbp_id,    '
      '    tb_tabela_preco.tbp_descricao,'
      '    case tb_tabela_preco.tbp_tipo when '#39'A'#39' then '#39'ACRESCIMO'#39
      '                                  when '#39'D'#39' then '#39'DESCONTO'#39
      '    end as tbp_tipo,'
      '    tb_tabela_preco.tbp_desconto_acrescimo'
      'from tb_tabela_preco'
      'order by tb_tabela_preco.tbp_descricao')
    Left = 456
    Top = 112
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
    object fdqryPESQUISA_TABELA_PRECOTBP_STATUS: TStringField
      FieldName = 'TBP_STATUS'
      Origin = 'TBP_STATUS'
      Visible = False
      Size = 1
    end
  end
  object dsPESQUISA_TABELA_PRECO: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_TABELA_PRECO
    Left = 456
    Top = 184
  end
end
