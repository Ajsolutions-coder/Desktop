object DMOcorrencia: TDMOcorrencia
  OldCreateOrder = False
  Height = 515
  Width = 759
  object fdtrnsOcorrencia: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 24
  end
  object fdqryLISTA_OCORRENCIA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOcorrencia
    SQL.Strings = (
      'select '
      '    tb_ocorrencia.oco_empresa,'
      '    tb_ocorrencia.oco_id,'
      '    tb_ocorrencia.oco_status,'
      '    tb_ocorrencia.oco_descricao,'
      '    tb_ocorrencia.oco_tipo,'
      '    tb_ocorrencia.oco_fator,'
      '    tb_ocorrencia.oco_valor'
      'from tb_ocorrencia'
      'where '
      '   ('
      '      (tb_ocorrencia.oco_empresa = :poco_empresa)'
      '   )'
      'order by tb_ocorrencia.oco_descricao desc')
    Left = 80
    Top = 104
    ParamData = <
      item
        Name = 'POCO_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_OCORRENCIAOCO_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'OCO_EMPRESA'
      Origin = 'OCO_EMPRESA'
    end
    object fdqryLISTA_OCORRENCIAOCO_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'OCO_ID'
      Origin = 'OCO_ID'
    end
    object fdqryLISTA_OCORRENCIAOCO_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'OCO_DESCRICAO'
      Origin = 'OCO_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_OCORRENCIAOCO_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'OCO_TIPO'
      Origin = 'OCO_TIPO'
      Size = 1
    end
    object fdqryLISTA_OCORRENCIAOCO_FATOR: TStringField
      DisplayLabel = 'Fator'
      FieldName = 'OCO_FATOR'
      Origin = 'OCO_FATOR'
      Size = 1
    end
    object fdqryLISTA_OCORRENCIAOCO_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'OCO_VALOR'
      Origin = 'OCO_VALOR'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_OCORRENCIAOCO_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'OCO_STATUS'
      Origin = 'OCO_STATUS'
      Size = 1
    end
  end
  object dsLISTA_OCORRENCIA: TDataSource
    DataSet = fdqryLISTA_OCORRENCIA
    Left = 80
    Top = 168
  end
  object dsTB_OCORRENCIA: TDataSource
    DataSet = fdqryTB_OCORRENCIA
    Left = 224
    Top = 168
  end
  object fdqryTB_OCORRENCIA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOcorrencia
    SQL.Strings = (
      'select '
      '    tb_ocorrencia.oco_empresa,'
      '    tb_ocorrencia.oco_id,'
      '    tb_ocorrencia.oco_status,'
      '    tb_ocorrencia.oco_descricao,'
      '    tb_ocorrencia.oco_tipo,'
      '    tb_ocorrencia.oco_fator,'
      '    tb_ocorrencia.oco_valor'
      'from tb_ocorrencia'
      'where '
      '   ('
      '      (tb_ocorrencia.oco_empresa = :poco_empresa)'
      '    and'
      '      (tb_ocorrencia.oco_id = :poco_id)'
      '   )'
      '')
    Left = 224
    Top = 104
    ParamData = <
      item
        Name = 'POCO_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'POCO_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_OCORRENCIAOCO_EMPRESA: TIntegerField
      FieldName = 'OCO_EMPRESA'
      Origin = 'OCO_EMPRESA'
    end
    object fdqryTB_OCORRENCIAOCO_ID: TIntegerField
      FieldName = 'OCO_ID'
      Origin = 'OCO_ID'
    end
    object fdqryTB_OCORRENCIAOCO_DESCRICAO: TStringField
      FieldName = 'OCO_DESCRICAO'
      Origin = 'OCO_DESCRICAO'
      Size = 100
    end
    object fdqryTB_OCORRENCIAOCO_TIPO: TStringField
      FieldName = 'OCO_TIPO'
      Origin = 'OCO_TIPO'
      Size = 1
    end
    object fdqryTB_OCORRENCIAOCO_FATOR: TStringField
      FieldName = 'OCO_FATOR'
      Origin = 'OCO_FATOR'
      Size = 1
    end
    object fdqryTB_OCORRENCIAOCO_VALOR: TBCDField
      FieldName = 'OCO_VALOR'
      Origin = 'OCO_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_OCORRENCIAOCO_STATUS: TStringField
      FieldName = 'OCO_STATUS'
      Origin = 'OCO_STATUS'
      Size = 1
    end
  end
end
