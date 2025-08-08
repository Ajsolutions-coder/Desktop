object DMComanda: TDMComanda
  OldCreateOrder = False
  Height = 384
  Width = 696
  object fdtrnsComanda: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 64
    Top = 32
  end
  object fdqryLISTA_COMANDA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsComanda
    SQL.Strings = (
      'select '
      '    tb_comanda.com_empresa,'
      '    tb_comanda.com_id,'
      '    tb_comanda.com_numero,'
      '    tb_comanda.com_pedido,'
      '    tb_comanda.com_status,'
      '    tb_orcamento.orc_id,'
      '    tb_orcamento.orc_valor_total,'
      '    tb_vendedor.vdr_rsocial_nome'
      'from tb_comanda'
      
        '   left outer join tb_orcamento on (tb_comanda.com_empresa = tb_' +
        'orcamento.orc_empresa) and (tb_comanda.com_id = tb_orcamento.orc' +
        '_comanda) and (tb_orcamento.orc_status = '#39'D'#39')'
      
        '   left outer join tb_vendedor on (tb_orcamento.orc_empresa = tb' +
        '_vendedor.vdr_empresa) and (tb_orcamento.orc_vendedor = tb_vende' +
        'dor.vdr_id)'
      'where '
      '   ('
      '      (tb_comanda.com_empresa = :com_empresa)'
      '   )'
      'order by tb_comanda.com_numero')
    Left = 192
    Top = 104
    ParamData = <
      item
        Name = 'COM_EMPRESA'
        ParamType = ptInput
      end>
    object fdqryLISTA_COMANDACOM_EMPRESA: TIntegerField
      FieldName = 'COM_EMPRESA'
      Origin = 'COM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_COMANDACOM_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'COM_ID'
      Origin = 'COM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_COMANDACOM_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'COM_NUMERO'
      Origin = 'COM_NUMERO'
    end
    object fdqryLISTA_COMANDACOM_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'COM_STATUS'
      Origin = 'COM_STATUS'
      Size = 1
    end
    object fdqryLISTA_COMANDAORC_ID: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pedido'
      FieldName = 'ORC_ID'
      Origin = 'ORC_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_COMANDAORC_VALOR_TOTAL: TBCDField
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
    object fdqryLISTA_COMANDAVDR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Gar'#231'on Atendendo'
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_COMANDA: TDataSource
    DataSet = fdqryLISTA_COMANDA
    Left = 192
    Top = 152
  end
  object fdqryTB_COMANDA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsComanda
    SQL.Strings = (
      'select '
      '    tb_comanda.com_empresa,'
      '    tb_comanda.com_id,'
      '    tb_comanda.com_numero,'
      '    tb_comanda.com_pedido,'
      '    tb_comanda.com_status'
      'from tb_comanda'
      'where '
      '   ('
      '      (tb_comanda.com_empresa = :com_empresa)'
      '   and '
      '      (tb_comanda.com_id = :com_id)'
      '   )')
    Left = 80
    Top = 104
    ParamData = <
      item
        Name = 'COM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'COM_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_COMANDACOM_EMPRESA: TIntegerField
      FieldName = 'COM_EMPRESA'
      Origin = 'COM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_COMANDACOM_ID: TIntegerField
      FieldName = 'COM_ID'
      Origin = 'COM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_COMANDACOM_NUMERO: TIntegerField
      FieldName = 'COM_NUMERO'
      Origin = 'COM_NUMERO'
    end
    object fdqryTB_COMANDACOM_PEDIDO: TIntegerField
      FieldName = 'COM_PEDIDO'
      Origin = 'COM_PEDIDO'
    end
    object fdqryTB_COMANDACOM_STATUS: TStringField
      FieldName = 'COM_STATUS'
      Origin = 'COM_STATUS'
      Size = 1
    end
  end
  object dsTB_COMANDA: TDataSource
    DataSet = fdqryTB_COMANDA
    Left = 80
    Top = 152
  end
end
