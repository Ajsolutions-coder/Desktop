object DMLote: TDMLote
  OldCreateOrder = False
  Height = 395
  Width = 655
  object fdtrnsLote: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 48
    Top = 32
  end
  object fdqryLISTA_LOTE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsLote
    SQL.Strings = (
      'select *    '
      'from tb_lote'
      'where'
      '    (tb_lote.lot_empresa = :lot_empresa)'
      'order by tb_lote.lot_dt_validade desc')
    Left = 80
    Top = 104
    ParamData = <
      item
        Name = 'LOT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_LOTELOT_EMPRESA: TIntegerField
      FieldName = 'LOT_EMPRESA'
      Origin = 'LOT_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_LOTELOT_PRODUTO: TIntegerField
      FieldName = 'LOT_PRODUTO'
      Origin = 'LOT_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_LOTELOT_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero do Lote'
      FieldName = 'LOT_NUMERO'
      Origin = 'LOT_NUMERO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_LOTELOT_DT_FABRICACAO: TDateField
      DisplayLabel = 'Dt. Fabrica'#231#227'o'
      FieldName = 'LOT_DT_FABRICACAO'
      Origin = 'LOT_DT_FABRICACAO'
    end
    object fdqryLISTA_LOTELOT_DT_VALIDADE: TDateField
      DisplayLabel = 'Dt. Validade'
      FieldName = 'LOT_DT_VALIDADE'
      Origin = 'LOT_DT_VALIDADE'
    end
    object fdqryLISTA_LOTELOT_COD_AGREGACAO: TIntegerField
      DisplayLabel = 'C'#243'd. Agrega'#231#227'o'
      FieldName = 'LOT_COD_AGREGACAO'
      Origin = 'LOT_COD_AGREGACAO'
    end
    object fdqryLISTA_LOTELOT_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'LOT_QUANTIDADE'
      Origin = 'LOT_QUANTIDADE'
      Precision = 18
      Size = 2
    end
  end
  object fdqryTB_LOTE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsLote
    SQL.Strings = (
      'select *    '
      'from tb_lote'
      'where'
      '    (tb_lote.lot_empresa = :lot_empresa)'
      '  and'
      '    (tb_lote.lot_produto = :lot_produto)'
      '  and'
      '    (tb_lote.lot_numero = :lot_numero)'
      ''
      ''
      '')
    Left = 214
    Top = 104
    ParamData = <
      item
        Name = 'LOT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'LOT_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'LOT_NUMERO'
        DataType = ftString
        ParamType = ptInput
        Size = 20
      end>
    object fdqryTB_LOTELOT_EMPRESA: TIntegerField
      FieldName = 'LOT_EMPRESA'
      Origin = 'LOT_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_LOTELOT_PRODUTO: TIntegerField
      FieldName = 'LOT_PRODUTO'
      Origin = 'LOT_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_LOTELOT_NUMERO: TStringField
      FieldName = 'LOT_NUMERO'
      Origin = 'LOT_NUMERO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_LOTELOT_DT_FABRICACAO: TDateField
      FieldName = 'LOT_DT_FABRICACAO'
      Origin = 'LOT_DT_FABRICACAO'
    end
    object fdqryTB_LOTELOT_DT_VALIDADE: TDateField
      FieldName = 'LOT_DT_VALIDADE'
      Origin = 'LOT_DT_VALIDADE'
    end
    object fdqryTB_LOTELOT_COD_AGREGACAO: TIntegerField
      FieldName = 'LOT_COD_AGREGACAO'
      Origin = 'LOT_COD_AGREGACAO'
    end
    object fdqryTB_LOTELOT_QUANTIDADE: TBCDField
      FieldName = 'LOT_QUANTIDADE'
      Origin = 'LOT_QUANTIDADE'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_LOTE: TDataSource
    DataSet = fdqryLISTA_LOTE
    Left = 80
    Top = 168
  end
  object dsTB_LOTE: TDataSource
    DataSet = fdqryTB_LOTE
    Left = 214
    Top = 168
  end
  object fdqryPESQUISA_LOTE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsLote
    SQL.Strings = (
      'select'
      '     LOT_NUMERO,'
      '     LOT_DT_FABRICACAO,'
      '     LOT_DT_VALIDADE,'
      '     LOT_COD_AGREGACAO,'
      '     LOT_QUANTIDADE'
      'from TB_LOTE'
      'where'
      '    (LOT_EMPRESA = :lot_empresa)'
      '  and'
      '    (LOT_PRODUTO = :lot_produto)'
      'order by tb_lote.lot_dt_validade desc'
      ''
      ''
      '')
    Left = 348
    Top = 104
    ParamData = <
      item
        Name = 'LOT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'LOT_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_LOTELOT_NUMERO: TStringField
      Alignment = taCenter
      DisplayLabel = 'N'#250'mero do lote'
      FieldName = 'LOT_NUMERO'
      Origin = 'LOT_NUMERO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_LOTELOT_DT_FABRICACAO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Fabr.'
      FieldName = 'LOT_DT_FABRICACAO'
      Origin = 'LOT_DT_FABRICACAO'
    end
    object fdqryPESQUISA_LOTELOT_DT_VALIDADE: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Valid.'
      FieldName = 'LOT_DT_VALIDADE'
      Origin = 'LOT_DT_VALIDADE'
    end
    object fdqryPESQUISA_LOTELOT_COD_AGREGACAO: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'C'#243'd. Agreg.'
      FieldName = 'LOT_COD_AGREGACAO'
      Origin = 'LOT_COD_AGREGACAO'
    end
    object fdqryPESQUISA_LOTELOT_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'LOT_QUANTIDADE'
      Origin = 'LOT_QUANTIDADE'
      Precision = 18
      Size = 2
    end
  end
  object dsPESQUISA_LOTE: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_LOTE
    Left = 343
    Top = 168
  end
end
