object DMTabelaPrecoApto: TDMTabelaPrecoApto
  OldCreateOrder = False
  Height = 477
  Width = 748
  object fdtrnsTabPrecoApto: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 83
    Top = 32
  end
  object fdqryLISTA_TABELA_APTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsTabPrecoApto
    SQL.Strings = (
      'select'
      '    tb_tabela_preco_apto.tpa_empresa,'
      '    tb_tabela_preco_apto.tpa_id,'
      '    tb_tabela_preco_apto.tpa_descricao,'
      '    tb_tabela_preco_apto.tpa_qtde_hospedes,'
      '    tb_tabela_preco_apto.tpa_valor,'
      '    tb_tabela_preco_apto.tpa_tipo_ap,'
      '    tb_tipo_ap.tap_descricao'
      'from tb_tabela_preco_apto'
      
        '   left outer join tb_tipo_ap on (tb_tabela_preco_apto.tpa_empre' +
        'sa = tb_tipo_ap.tap_empresa) and (tb_tabela_preco_apto.tpa_tipo_' +
        'ap = tb_tipo_ap.tap_id)'
      'where '
      '   ('
      '      (tb_tabela_preco_apto.tpa_empresa = :tpa_empresa)'
      '   )'
      
        'order by tb_tabela_preco_apto.tpa_descricao, tb_tabela_preco_apt' +
        'o.tpa_qtde_hospedes')
    Left = 83
    Top = 104
    ParamData = <
      item
        Name = 'TPA_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_TABELA_APTOTPA_EMPRESA: TIntegerField
      FieldName = 'TPA_EMPRESA'
      Origin = 'TPA_EMPRESA'
      Required = True
      Visible = False
    end
    object fdqryLISTA_TABELA_APTOTPA_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'TPA_ID'
      Origin = 'TPA_ID'
      Required = True
    end
    object fdqryLISTA_TABELA_APTOTPA_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'TPA_DESCRICAO'
      Origin = 'TPA_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_TABELA_APTOTPA_QTDE_HOSPEDES: TIntegerField
      DisplayLabel = 'Qtde hosp.'
      FieldName = 'TPA_QTDE_HOSPEDES'
      Origin = 'TPA_QTDE_HOSPEDES'
    end
    object fdqryLISTA_TABELA_APTOTPA_VALOR: TBCDField
      DisplayLabel = 'Valor (R$)'
      FieldName = 'TPA_VALOR'
      Origin = 'TPA_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_TABELA_APTOTPA_TIPO_AP: TIntegerField
      DisplayLabel = 'C'#243'd. Tipo'
      FieldName = 'TPA_TIPO_AP'
      Origin = 'TPA_TIPO_AP'
    end
    object fdqryLISTA_TABELA_APTOTAP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Tipo'
      FieldName = 'TAP_DESCRICAO'
      Origin = 'TAP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_TABELA_APTO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_TABELA_APTO
    Left = 83
    Top = 168
  end
  object dsTB_TABELA_APTO: TDataSource
    DataSet = fdqryTB_TABELA_APTO
    Left = 224
    Top = 168
  end
  object fdqryTB_TABELA_APTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsTabPrecoApto
    SQL.Strings = (
      'select '
      '    tb_tabela_preco_apto.tpa_empresa,'
      '    tb_tabela_preco_apto.tpa_qtde_hospedes,'
      '    tb_tabela_preco_apto.tpa_valor,'
      '    tb_tabela_preco_apto.tpa_tipo_ap,'
      '    tb_tabela_preco_apto.tpa_id,'
      '    tb_tabela_preco_apto.tpa_descricao'
      'from tb_tabela_preco_apto'
      'where '
      '   ('
      '      (tb_tabela_preco_apto.tpa_empresa = :tpa_empresa)'
      '   and '
      '      (tb_tabela_preco_apto.tpa_id = :tpa_id)'
      '   )'
      '')
    Left = 224
    Top = 104
    ParamData = <
      item
        Name = 'TPA_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'TPA_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_TABELA_APTOTPA_EMPRESA: TIntegerField
      FieldName = 'TPA_EMPRESA'
      Origin = 'TPA_EMPRESA'
      Required = True
    end
    object fdqryTB_TABELA_APTOTPA_QTDE_HOSPEDES: TIntegerField
      FieldName = 'TPA_QTDE_HOSPEDES'
      Origin = 'TPA_QTDE_HOSPEDES'
    end
    object fdqryTB_TABELA_APTOTPA_VALOR: TBCDField
      FieldName = 'TPA_VALOR'
      Origin = 'TPA_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_TABELA_APTOTPA_TIPO_AP: TIntegerField
      FieldName = 'TPA_TIPO_AP'
      Origin = 'TPA_TIPO_AP'
    end
    object fdqryTB_TABELA_APTOTPA_ID: TIntegerField
      FieldName = 'TPA_ID'
      Origin = 'TPA_ID'
      Required = True
    end
    object fdqryTB_TABELA_APTOTPA_DESCRICAO: TStringField
      FieldName = 'TPA_DESCRICAO'
      Origin = 'TPA_DESCRICAO'
      Size = 100
    end
  end
  object fdqryPESQUISA_TAB_PRECO: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select'
      '    tb_tabela_preco_apto.tpa_empresa,'
      '    tb_tabela_preco_apto.tpa_id,'
      '    tb_tabela_preco_apto.tpa_descricao,'
      '    tb_tabela_preco_apto.tpa_qtde_hospedes,'
      '    tb_tabela_preco_apto.tpa_valor,'
      '    tb_tabela_preco_apto.tpa_tipo_ap,'
      '    tb_tipo_ap.tap_descricao'
      'from tb_tabela_preco_apto'
      
        '   left outer join tb_tipo_ap on (tb_tabela_preco_apto.tpa_empre' +
        'sa = tb_tipo_ap.tap_empresa) and (tb_tabela_preco_apto.tpa_tipo_' +
        'ap = tb_tipo_ap.tap_id)'
      'where '
      '   ('
      '      (tb_tabela_preco_apto.tpa_empresa = :tpa_empresa)'
      '    and'
      '      (tb_tabela_preco_apto.tpa_tipo_ap = :tpa_tipo_ap)'
      '    and'
      '      (tb_tabela_preco_apto.tpa_qtde_hospedes = :tpa_qtde)'
      '   )'
      
        'order by tb_tabela_preco_apto.tpa_descricao, tb_tabela_preco_apt' +
        'o.tpa_qtde_hospedes')
    Left = 388
    Top = 104
    ParamData = <
      item
        Name = 'TPA_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'TPA_TIPO_AP'
        ParamType = ptInput
      end
      item
        Name = 'TPA_QTDE'
        ParamType = ptInput
      end>
    object fdqryPESQUISA_TAB_PRECOTPA_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      DisplayWidth = 10
      FieldName = 'TPA_ID'
      Origin = 'TPA_ID'
      Required = True
    end
    object fdqryPESQUISA_TAB_PRECOTPA_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 60
      FieldName = 'TPA_DESCRICAO'
      Origin = 'TPA_DESCRICAO'
      Size = 100
    end
    object fdqryPESQUISA_TAB_PRECOTPA_QTDE_HOSPEDES: TIntegerField
      DisplayLabel = 'Qtde H'#243'sp.'
      DisplayWidth = 10
      FieldName = 'TPA_QTDE_HOSPEDES'
      Origin = 'TPA_QTDE_HOSPEDES'
    end
    object fdqryPESQUISA_TAB_PRECOTPA_VALOR: TBCDField
      DisplayLabel = 'Valor (R$)'
      DisplayWidth = 10
      FieldName = 'TPA_VALOR'
      Origin = 'TPA_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_TAB_PRECOTPA_TIPO_AP: TIntegerField
      DisplayLabel = 'C'#243'd. Tipo'
      FieldName = 'TPA_TIPO_AP'
      Origin = 'TPA_TIPO_AP'
    end
    object fdqryPESQUISA_TAB_PRECOTAP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Tipo'
      DisplayWidth = 34
      FieldName = 'TAP_DESCRICAO'
      Origin = 'TAP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsPESQUISA_TAB_PRECO: TDataSource
    DataSet = fdqryPESQUISA_TAB_PRECO
    Left = 388
    Top = 168
  end
end
