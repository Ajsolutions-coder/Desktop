object DMCotacao: TDMCotacao
  OldCreateOrder = False
  Height = 515
  Width = 809
  object fdtrnsCotacao: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 48
  end
  object fdqryLISTA_COTACAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCotacao
    SQL.Strings = (
      'select * from tb_cotacao'
      'order by tb_cotacao.ctc_data desc, tb_cotacao.ctc_id desc')
    Left = 248
    Top = 112
    object fdqryLISTA_COTACAOCTC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CTC_ID'
      Origin = 'CTC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_COTACAOCTC_DATA: TDateField
      DisplayLabel = 'Data'
      FieldName = 'CTC_DATA'
      Origin = 'CTC_DATA'
    end
    object fdqryLISTA_COTACAOCTC_VALOR: TBCDField
      DisplayLabel = 'Valor Cota'#231#227'o'
      FieldName = 'CTC_VALOR'
      Origin = 'CTC_VALOR'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
  end
  object dsLISTA_COTACAO: TDataSource
    DataSet = fdqryLISTA_COTACAO
    Left = 248
    Top = 160
  end
  object fdqryTB_COTACAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCotacao
    SQL.Strings = (
      'select * from tb_cotacao'
      'where'
      '  tb_cotacao.ctc_id = :ctc_id'
      'order by tb_cotacao.ctc_data desc, tb_cotacao.ctc_id desc')
    Left = 96
    Top = 112
    ParamData = <
      item
        Name = 'CTC_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_COTACAOCTC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CTC_ID'
      Origin = 'CTC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_COTACAOCTC_DATA: TDateField
      DisplayLabel = 'Data'
      FieldName = 'CTC_DATA'
      Origin = 'CTC_DATA'
    end
    object fdqryTB_COTACAOCTC_VALOR: TBCDField
      DisplayLabel = 'Valor Cota'#231#227'o'
      FieldName = 'CTC_VALOR'
      Origin = 'CTC_VALOR'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
  end
  object dsTB_COTACAO: TDataSource
    DataSet = fdqryTB_COTACAO
    Left = 96
    Top = 160
  end
end
