object DMFeriado: TDMFeriado
  OldCreateOrder = False
  Height = 508
  Width = 788
  object fdtrnsFeriado: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 72
    Top = 32
  end
  object fdqryLISTA_FERIADOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFeriado
    SQL.Strings = (
      'select '
      '    tb_feriados.fer_id,'
      '    tb_feriados.fer_dia,'
      '    tb_feriados.fer_mes,'
      '    tb_feriados.fer_ano,'
      '    tb_feriados.fer_descricao,'
      '    tb_feriados.fer_repetir_anos,'
      '    tb_feriados.fer_tipo'
      'from tb_feriados'
      'order by tb_feriados.fer_descricao')
    Left = 80
    Top = 112
    object fdqryLISTA_FERIADOSFER_ID: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'C'#243'digo'
      FieldName = 'FER_ID'
      Origin = 'FER_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FERIADOSFER_DIA: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'Dia'
      FieldName = 'FER_DIA'
      Origin = 'FER_DIA'
    end
    object fdqryLISTA_FERIADOSFER_MES: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'M'#234's'
      FieldName = 'FER_MES'
      Origin = 'FER_MES'
    end
    object fdqryLISTA_FERIADOSFER_ANO: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'Ano'
      FieldName = 'FER_ANO'
      Origin = 'FER_ANO'
    end
    object fdqryLISTA_FERIADOSFER_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'FER_DESCRICAO'
      Origin = 'FER_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_FERIADOSFER_REPETIR_ANOS: TStringField
      DisplayLabel = 'Repetir'
      FieldName = 'FER_REPETIR_ANOS'
      Origin = 'FER_REPETIR_ANOS'
      Size = 1
    end
    object fdqryLISTA_FERIADOSFER_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'FER_TIPO'
      Origin = 'FER_TIPO'
      Size = 1
    end
  end
  object dsLISTA_FERIADOS: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_FERIADOS
    Left = 80
    Top = 176
  end
  object dsTB_FERIADOS: TDataSource
    DataSet = fdqryTB_FERIADOS
    Left = 224
    Top = 174
  end
  object fdqryTB_FERIADOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFeriado
    SQL.Strings = (
      'select '
      '    tb_feriados.fer_id,'
      '    tb_feriados.fer_dia,'
      '    tb_feriados.fer_mes,'
      '    tb_feriados.fer_ano,'
      '    tb_feriados.fer_descricao,'
      '    tb_feriados.fer_repetir_anos,'
      '    tb_feriados.fer_tipo'
      'from tb_feriados'
      'where'
      '  ('
      '     (tb_feriados.fer_id = :pfer_id)'
      '  )')
    Left = 224
    Top = 110
    ParamData = <
      item
        Name = 'PFER_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_FERIADOSFER_ID: TIntegerField
      FieldName = 'FER_ID'
      Origin = 'FER_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FERIADOSFER_DIA: TIntegerField
      FieldName = 'FER_DIA'
      Origin = 'FER_DIA'
    end
    object fdqryTB_FERIADOSFER_MES: TIntegerField
      FieldName = 'FER_MES'
      Origin = 'FER_MES'
    end
    object fdqryTB_FERIADOSFER_ANO: TIntegerField
      FieldName = 'FER_ANO'
      Origin = 'FER_ANO'
    end
    object fdqryTB_FERIADOSFER_DESCRICAO: TStringField
      FieldName = 'FER_DESCRICAO'
      Origin = 'FER_DESCRICAO'
      Size = 100
    end
    object fdqryTB_FERIADOSFER_REPETIR_ANOS: TStringField
      FieldName = 'FER_REPETIR_ANOS'
      Origin = 'FER_REPETIR_ANOS'
      Size = 1
    end
    object fdqryTB_FERIADOSFER_TIPO: TStringField
      FieldName = 'FER_TIPO'
      Origin = 'FER_TIPO'
      Size = 1
    end
  end
end
