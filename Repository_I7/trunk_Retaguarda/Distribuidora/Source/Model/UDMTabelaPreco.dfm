object DMTabelaPreco: TDMTabelaPreco
  OldCreateOrder = False
  Height = 520
  Width = 759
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
      '    tb_tabela_preco.tbp_desconto_acrescimo,'
      '    tb_tabela_preco.tbp_forma_pagto,'
      '    tb_tabela_preco.tbp_altera_forma_pagto,'
      '    tb_tabela_preco.tbp_comissao,'
      '    tb_tabela_preco.tbp_comissao_supervisor,'
      '    tb_tabela_preco.tbp_valor_excedente'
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
    object fdqryLISTA_TABELA_PRECOTBP_FORMA_PAGTO: TIntegerField
      DisplayLabel = 'Forna Pagto'
      FieldName = 'TBP_FORMA_PAGTO'
      Origin = 'TBP_FORMA_PAGTO'
    end
    object fdqryLISTA_TABELA_PRECOTBP_ALTERA_FORMA_PAGTO: TStringField
      DisplayLabel = 'Altera Forma Pagto'
      FieldName = 'TBP_ALTERA_FORMA_PAGTO'
      Origin = 'TBP_ALTERA_FORMA_PAGTO'
      Size = 1
    end
    object fdqryLISTA_TABELA_PRECOTBP_COMISSAO: TBCDField
      DisplayLabel = 'Comiss'#227'o'
      FieldName = 'TBP_COMISSAO'
      Origin = 'TBP_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_TABELA_PRECOTBP_VALOR_EXCEDENTE: TBCDField
      DisplayLabel = '% Excedente'
      FieldName = 'TBP_VALOR_EXCEDENTE'
      Origin = 'TBP_VALOR_EXCEDENTE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_TABELA_PRECOTBP_COMISSAO_SUPERVISOR: TBCDField
      DisplayLabel = 'Comiss'#227'o Sup.'
      FieldName = 'TBP_COMISSAO_SUPERVISOR'
      Origin = 'TBP_COMISSAO_SUPERVISOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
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
      '    tb_tabela_preco.tbp_desconto_acrescimo,'
      '    tb_tabela_preco.tbp_forma_pagto,'
      '    tb_tabela_preco.tbp_altera_forma_pagto,'
      '    tb_tabela_preco.tbp_comissao,'
      '    tb_tabela_preco.tbp_comissao_supervisor,'
      '    tb_tabela_preco.tbp_valor_excedente'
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
    object fdqryTB_TABELA_PRECOTBP_FORMA_PAGTO: TIntegerField
      DisplayLabel = 'Forma Pagto'
      FieldName = 'TBP_FORMA_PAGTO'
      Origin = 'TBP_FORMA_PAGTO'
    end
    object fdqryTB_TABELA_PRECOTBP_ALTERA_FORMA_PAGTO: TStringField
      DisplayLabel = 'Altera Forma Pagto'
      FieldName = 'TBP_ALTERA_FORMA_PAGTO'
      Origin = 'TBP_ALTERA_FORMA_PAGTO'
      Size = 1
    end
    object fdqryTB_TABELA_PRECOTBP_COMISSAO: TBCDField
      FieldName = 'TBP_COMISSAO'
      Origin = 'TBP_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_TABELA_PRECOTBP_VALOR_EXCEDENTE: TBCDField
      FieldName = 'TBP_VALOR_EXCEDENTE'
      Origin = 'TBP_VALOR_EXCEDENTE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_TABELA_PRECOTBP_COMISSAO_SUPERVISOR: TBCDField
      FieldName = 'TBP_COMISSAO_SUPERVISOR'
      Origin = 'TBP_COMISSAO_SUPERVISOR'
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
    Top = 168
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
    Top = 168
  end
  object fdqryTB_TABELA_PRECO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsctnTABELA_PRECO
    SQL.Strings = (
      'select'
      '    tb_tabela_preco_item.tbp_empresa, '
      '    tb_tabela_preco_item.tbp_tabela_preco,'
      '    tb_tabela_preco_item.tbp_sequencia,'
      '    tb_tabela_preco_item.tbp_produto,'
      '    tb_tabela_preco_item.tbp_preco_venda'
      'from tb_tabela_preco_item   '
      'where '
      '   ('
      '      (tb_tabela_preco_item.tbp_empresa = :tbp_empresa)'
      '     and'
      
        '      (tb_tabela_preco_item.tbp_tabela_preco = :tbp_tabela_preco' +
        ')'
      '     and'
      '      (tb_tabela_preco_item.tbp_sequencia = :tbp_sequencia)'
      '   )')
    Left = 288
    Top = 248
    ParamData = <
      item
        Name = 'TBP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TBP_TABELA_PRECO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TBP_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_TABELA_PRECO_ITEMTBP_EMPRESA: TIntegerField
      FieldName = 'TBP_EMPRESA'
      Origin = 'TBP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_TABELA_PRECO_ITEMTBP_TABELA_PRECO: TIntegerField
      FieldName = 'TBP_TABELA_PRECO'
      Origin = 'TBP_TABELA_PRECO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_TABELA_PRECO_ITEMTBP_PRODUTO: TIntegerField
      FieldName = 'TBP_PRODUTO'
      Origin = 'TBP_PRODUTO'
      Required = True
    end
    object fdqryTB_TABELA_PRECO_ITEMTBP_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o Tabela'
      FieldName = 'TBP_PRECO_VENDA'
      Origin = 'TBP_PRECO_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_TABELA_PRECO_ITEMTBP_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'TBP_SEQUENCIA'
      Origin = 'TBP_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
  end
  object dsTB_TABELA_PRECO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryTB_TABELA_PRECO_ITEM
    Left = 288
    Top = 304
  end
  object fdqryLISTA_TABELA_PRECO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsctnTABELA_PRECO
    SQL.Strings = (
      'select '
      '    tb_tabela_preco_item.tbp_empresa,'
      '    tb_tabela_preco_item.tbp_tabela_preco,'
      '    tb_tabela_preco_item.tbp_sequencia,'
      '    tb_tabela_preco_item.tbp_produto,'
      '    tb_tabela_preco_item.tbp_preco_venda,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_preco_venda,'
      
        '    round(((tb_tabela_preco_item.tbp_preco_venda - tb_produto.pr' +
        'd_preco_custo) / tb_tabela_preco_item.tbp_preco_venda * 100), 2)' +
        ' as markup'
      'from tb_tabela_preco_item'
      
        '   left outer join tb_produto on (tb_tabela_preco_item.tbp_empre' +
        'sa = tb_produto.prd_empresa) and (tb_tabela_preco_item.tbp_produ' +
        'to = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_tabela_preco_item.tbp_empresa = :tbp_empresa)'
      '     and'
      
        '      (tb_tabela_preco_item.tbp_tabela_preco = :tbp_tabela_preco' +
        ')'
      '   )'
      'order by tb_produto.prd_descricao')
    Left = 112
    Top = 248
    ParamData = <
      item
        Name = 'TBP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TBP_TABELA_PRECO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_TABELA_PRECO_ITEMTBP_TABELA_PRECO: TIntegerField
      FieldName = 'TBP_TABELA_PRECO'
      Origin = 'TBP_TABELA_PRECO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_TABELA_PRECO_ITEMTBP_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'TBP_PRODUTO'
      Origin = 'TBP_PRODUTO'
      Required = True
    end
    object fdqryLISTA_TABELA_PRECO_ITEMTBP_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o Tabela'
      FieldName = 'TBP_PRECO_VENDA'
      Origin = 'TBP_PRECO_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_TABELA_PRECO_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_TABELA_PRECO_ITEMPRD_PRECO_VENDA: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pre'#231'o Produto'
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_TABELA_PRECO_ITEMTBP_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'TBP_SEQUENCIA'
      Origin = 'TBP_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_TABELA_PRECO_ITEMMARKUP: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Markup(%)'
      FieldName = 'MARKUP'
      Origin = 'MARKUP'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_TABELA_PRECO_ITEMTBP_EMPRESA: TIntegerField
      FieldName = 'TBP_EMPRESA'
      Origin = 'TBP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
  end
  object dsTABELA_PRECO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_TABELA_PRECO_ITEM
    Left = 112
    Top = 304
  end
end
