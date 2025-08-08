object DMMesa: TDMMesa
  OldCreateOrder = False
  Height = 372
  Width = 686
  object fdtrnsMesa: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 64
    Top = 32
  end
  object fdqryLISTA_MESA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsMesa
    SQL.Strings = (
      'select '
      '    tb_mesa.mes_empresa,'
      '    tb_mesa.mes_id,'
      '    tb_mesa.mes_numero,'
      '    tb_mesa.mes_pedido,'
      '    tb_mesa.mes_status,'
      '    tb_orcamento.orc_id,'
      '    tb_orcamento.orc_valor_total,'
      '    tb_vendedor.vdr_rsocial_nome'
      'from tb_mesa'
      
        '   left outer join tb_orcamento on (tb_mesa.mes_empresa = tb_orc' +
        'amento.orc_empresa) and (tb_mesa.mes_id = tb_orcamento.orc_mesa)' +
        ' and (tb_orcamento.orc_status = '#39'D'#39')'
      
        '   left outer join tb_vendedor on (tb_orcamento.orc_empresa = tb' +
        '_vendedor.vdr_empresa) and (tb_orcamento.orc_vendedor = tb_vende' +
        'dor.vdr_id)'
      'where '
      '   ('
      '      (tb_mesa.mes_empresa = :mes_empresa)'
      '   )'
      'order by tb_mesa.mes_numero')
    Left = 64
    Top = 96
    ParamData = <
      item
        Name = 'MES_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_MESAMES_EMPRESA: TIntegerField
      FieldName = 'MES_EMPRESA'
      Origin = 'MES_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MESAMES_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'MES_ID'
      Origin = 'MES_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MESAMES_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'MES_NUMERO'
      Origin = 'MES_NUMERO'
    end
    object fdqryLISTA_MESAMES_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'MES_STATUS'
      Origin = 'MES_STATUS'
      Size = 1
    end
    object fdqryLISTA_MESAORC_ID: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pedido'
      FieldName = 'ORC_ID'
      Origin = 'ORC_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_MESAORC_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Total'
      FieldName = 'ORC_VALOR_TOTAL'
      Origin = 'ORC_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MESAVDR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Gar'#231'on Atendendo'
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_MESA: TDataSource
    DataSet = fdqryLISTA_MESA
    Left = 64
    Top = 144
  end
  object fdqryTB_MESA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsMesa
    SQL.Strings = (
      'select '
      '    tb_mesa.mes_empresa,'
      '    tb_mesa.mes_id,'
      '    tb_mesa.mes_numero,'
      '    tb_mesa.mes_pedido,'
      '    tb_mesa.mes_status'
      'from tb_mesa'
      'where '
      '   ('
      '      (tb_mesa.mes_empresa = :mes_empresa)'
      '   and '
      '      (tb_mesa.mes_id = :mes_id)'
      '   )')
    Left = 160
    Top = 96
    ParamData = <
      item
        Name = 'MES_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MES_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_MESAMES_EMPRESA: TIntegerField
      FieldName = 'MES_EMPRESA'
      Origin = 'MES_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_MESAMES_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'MES_ID'
      Origin = 'MES_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_MESAMES_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'MES_NUMERO'
      Origin = 'MES_NUMERO'
    end
    object fdqryTB_MESAMES_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'MES_STATUS'
      Origin = 'MES_STATUS'
      Size = 1
    end
  end
  object dsTB_MESA: TDataSource
    DataSet = fdqryTB_MESA
    Left = 160
    Top = 144
  end
end
