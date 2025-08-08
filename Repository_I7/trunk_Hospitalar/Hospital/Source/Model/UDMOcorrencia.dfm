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
      '      (tb_ocorrencia.oco_empresa = :oco_empresa)'
      '   )'
      'order by tb_ocorrencia.oco_descricao ')
    Left = 80
    Top = 104
    ParamData = <
      item
        Name = 'OCO_EMPRESA'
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
      '    tb_ocorrencia.oco_descricao,'
      '    tb_ocorrencia.oco_tipo,'
      '    tb_ocorrencia.oco_fator,'
      '    tb_ocorrencia.oco_valor,'
      '    tb_ocorrencia.oco_status,'
      '    tb_ocorrencia.oco_repetir_anual,'
      '    tb_ocorrencia.oco_todos_col,'
      '    tb_ocorrencia.oco_janeiro,'
      '    tb_ocorrencia.oco_fevereiro,'
      '    tb_ocorrencia.oco_marco,'
      '    tb_ocorrencia.oco_abril,'
      '    tb_ocorrencia.oco_maio,'
      '    tb_ocorrencia.oco_junho,'
      '    tb_ocorrencia.oco_julho,'
      '    tb_ocorrencia.oco_agosto,'
      '    tb_ocorrencia.oco_setembro,'
      '    tb_ocorrencia.oco_outubro,'
      '    tb_ocorrencia.oco_novembro,'
      '    tb_ocorrencia.oco_dezembro'
      'from tb_ocorrencia'
      'where '
      '   ('
      '      (tb_ocorrencia.oco_empresa = :oco_empresa)'
      '    and'
      '      (tb_ocorrencia.oco_id = :oco_id)'
      '   )'
      '')
    Left = 224
    Top = 104
    ParamData = <
      item
        Name = 'OCO_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OCO_ID'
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
    object fdqryTB_OCORRENCIAOCO_REPETIR_ANUAL: TStringField
      DisplayLabel = 'Repetir Anualmente'
      FieldName = 'OCO_REPETIR_ANUAL'
      Origin = 'OCO_REPETIR_ANUAL'
      Size = 1
    end
    object fdqryTB_OCORRENCIAOCO_TODOS_COL: TStringField
      DisplayLabel = 'Todos Colaboradores'
      FieldName = 'OCO_TODOS_COL'
      Origin = 'OCO_TODOS_COL'
      Size = 1
    end
    object fdqryTB_OCORRENCIAOCO_JANEIRO: TStringField
      DisplayLabel = 'Janeiro'
      FieldName = 'OCO_JANEIRO'
      Origin = 'OCO_JANEIRO'
      Size = 1
    end
    object fdqryTB_OCORRENCIAOCO_FEVEREIRO: TStringField
      DisplayLabel = 'Fevereiro'
      FieldName = 'OCO_FEVEREIRO'
      Origin = 'OCO_FEVEREIRO'
      Size = 1
    end
    object fdqryTB_OCORRENCIAOCO_MARCO: TStringField
      DisplayLabel = 'Mar'#231'o'
      FieldName = 'OCO_MARCO'
      Origin = 'OCO_MARCO'
      Size = 1
    end
    object fdqryTB_OCORRENCIAOCO_ABRIL: TStringField
      DisplayLabel = 'Abril'
      FieldName = 'OCO_ABRIL'
      Origin = 'OCO_ABRIL'
      Size = 1
    end
    object fdqryTB_OCORRENCIAOCO_MAIO: TStringField
      DisplayLabel = 'Maio'
      FieldName = 'OCO_MAIO'
      Origin = 'OCO_MAIO'
      Size = 1
    end
    object fdqryTB_OCORRENCIAOCO_JUNHO: TStringField
      DisplayLabel = 'Junho'
      FieldName = 'OCO_JUNHO'
      Origin = 'OCO_JUNHO'
      Size = 1
    end
    object fdqryTB_OCORRENCIAOCO_JULHO: TStringField
      DisplayLabel = 'Julho'
      FieldName = 'OCO_JULHO'
      Origin = 'OCO_JULHO'
      Size = 1
    end
    object fdqryTB_OCORRENCIAOCO_AGOSTO: TStringField
      DisplayLabel = 'Agosto'
      FieldName = 'OCO_AGOSTO'
      Origin = 'OCO_AGOSTO'
      Size = 1
    end
    object fdqryTB_OCORRENCIAOCO_SETEMBRO: TStringField
      DisplayLabel = 'Setembro'
      FieldName = 'OCO_SETEMBRO'
      Origin = 'OCO_SETEMBRO'
      Size = 1
    end
    object fdqryTB_OCORRENCIAOCO_OUTUBRO: TStringField
      DisplayLabel = 'Outubro'
      FieldName = 'OCO_OUTUBRO'
      Origin = 'OCO_OUTUBRO'
      Size = 1
    end
    object fdqryTB_OCORRENCIAOCO_NOVEMBRO: TStringField
      DisplayLabel = 'Novembro'
      FieldName = 'OCO_NOVEMBRO'
      Origin = 'OCO_NOVEMBRO'
      Size = 1
    end
    object fdqryTB_OCORRENCIAOCO_DEZEMBRO: TStringField
      DisplayLabel = 'Dezembro'
      FieldName = 'OCO_DEZEMBRO'
      Origin = 'OCO_DEZEMBRO'
      Size = 1
    end
  end
  object fdqryPESQUISAR_OCORRENCIA: TFDQuery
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
      '      (tb_ocorrencia.oco_empresa = :oco_empresa)'
      '    and'
      '      (tb_ocorrencia.oco_status = '#39'A'#39')'
      '   )'
      'order by tb_ocorrencia.oco_descricao ')
    Left = 392
    Top = 104
    ParamData = <
      item
        Name = 'OCO_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISAR_OCORRENCIAOCO_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'OCO_ID'
      Origin = 'OCO_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISAR_OCORRENCIAOCO_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'OCO_DESCRICAO'
      Origin = 'OCO_DESCRICAO'
      Size = 100
    end
    object fdqryPESQUISAR_OCORRENCIAOCO_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'OCO_TIPO'
      Origin = 'OCO_TIPO'
      Size = 1
    end
    object fdqryPESQUISAR_OCORRENCIAOCO_FATOR: TStringField
      DisplayLabel = 'Fator'
      FieldName = 'OCO_FATOR'
      Origin = 'OCO_FATOR'
      Size = 1
    end
    object fdqryPESQUISAR_OCORRENCIAOCO_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'OCO_VALOR'
      Origin = 'OCO_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISAR_OCORRENCIAOCO_EMPRESA: TIntegerField
      FieldName = 'OCO_EMPRESA'
      Origin = 'OCO_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
    object fdqryPESQUISAR_OCORRENCIAOCO_STATUS: TStringField
      FieldName = 'OCO_STATUS'
      Origin = 'OCO_STATUS'
      Visible = False
      Size = 1
    end
  end
end
