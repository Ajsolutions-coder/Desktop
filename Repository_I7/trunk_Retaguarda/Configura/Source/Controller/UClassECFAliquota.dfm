object DMECFAliquota: TDMECFAliquota
  OldCreateOrder = False
  Height = 452
  Width = 550
  object fdtrnsECFAliquota: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 64
    Top = 57
  end
  object fdqryLISTA_ECF_ALIQUOTA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsECFAliquota
    SQL.Strings = (
      'select '
      '    tb_ecf.ecf_empresa,'
      '    tb_ecf.ecf_id,'
      '    tb_ecf.ecf_descricao,'
      '    tb_ecf.ecf_numero_serie,'
      '    tb_ecf.ecf_modelo,'
      '    tb_ecf.ecf_marca,'
      '    tb_ecf.ecf_numero_cx,'
      '    tb_ecf.ecf_status,'
      '    tb_ecf.ecf_data_cadastro'
      'from tb_ecf'
      'where '
      '   ('
      '      (tb_ecf.ecf_empresa = :ecf_empresa)'
      '   )'
      'order by tb_ecf.ecf_descricao')
    Left = 187
    Top = 57
    ParamData = <
      item
        Name = 'ECF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_ECF_ALIQUOTAECF_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'ECF_EMPRESA'
      Origin = 'ECF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ECF_ALIQUOTAECF_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'ECF_ID'
      Origin = 'ECF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ECF_ALIQUOTAECF_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'ECF_DESCRICAO'
      Origin = 'ECF_DESCRICAO'
      Size = 50
    end
    object fdqryLISTA_ECF_ALIQUOTAECF_NUMERO_SERIE: TStringField
      DisplayLabel = 'N'#250'mero S'#233'rie'
      FieldName = 'ECF_NUMERO_SERIE'
      Origin = 'ECF_NUMERO_SERIE'
      Size = 30
    end
    object fdqryLISTA_ECF_ALIQUOTAECF_MODELO: TIntegerField
      DisplayLabel = 'Modelo'
      FieldName = 'ECF_MODELO'
      Origin = 'ECF_MODELO'
    end
    object fdqryLISTA_ECF_ALIQUOTAECF_MARCA: TStringField
      DisplayLabel = 'Marca'
      FieldName = 'ECF_MARCA'
      Origin = 'ECF_MARCA'
      Size = 30
    end
    object fdqryLISTA_ECF_ALIQUOTAECF_NUMERO_CX: TStringField
      DisplayLabel = 'N'#186' ECF'
      FieldName = 'ECF_NUMERO_CX'
      Origin = 'ECF_NUMERO_CX'
      Size = 3
    end
    object fdqryLISTA_ECF_ALIQUOTAECF_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'ECF_STATUS'
      Origin = 'ECF_STATUS'
      Size = 1
    end
    object fdqryLISTA_ECF_ALIQUOTAECF_DATA_CADASTRO: TDateField
      DisplayLabel = 'Dt. Cadastro'
      FieldName = 'ECF_DATA_CADASTRO'
      Origin = 'ECF_DATA_CADASTRO'
    end
  end
  object dsLISTA_ECF_ALIQUOTA: TDataSource
    DataSet = fdqryLISTA_ECF_ALIQUOTA
    Left = 187
    Top = 113
  end
  object fdqryTB_ECF_ALIQUOTA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsECFAliquota
    SQL.Strings = (
      'select '
      '    tb_ecf.ecf_empresa,'
      '    tb_ecf.ecf_id,'
      '    tb_ecf.ecf_descricao,'
      '    tb_ecf.ecf_numero_serie,'
      '    tb_ecf.ecf_modelo,'
      '    tb_ecf.ecf_porta,'
      '    tb_ecf.ecf_velocidade,'
      '    tb_ecf.ecf_time_out,'
      '    tb_ecf.ecf_intervalo,'
      '    tb_ecf.ecf_md5,'
      '    tb_ecf.ecf_modelo_comercial,'
      '    tb_ecf.ecf_marca,'
      '    tb_ecf.ecf_numero_cx,'
      '    tb_ecf.ecf_status,'
      '    tb_ecf.ecf_data_cadastro,'
      '    tb_ecf.ecf_mensagem_promocional,'
      '    tb_ecf.ecf_soft_house'
      'from tb_ecf'
      'where '
      '   ('
      '      (tb_ecf.ecf_empresa = :ecf_empresa)'
      '   and '
      '      (tb_ecf.ecf_id = :ecf_id)'
      '   )')
    Left = 187
    Top = 169
    ParamData = <
      item
        Name = 'ECF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ECF_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_ECF_ALIQUOTAECF_EMPRESA: TIntegerField
      FieldName = 'ECF_EMPRESA'
      Origin = 'ECF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ECF_ALIQUOTAECF_ID: TIntegerField
      FieldName = 'ECF_ID'
      Origin = 'ECF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ECF_ALIQUOTAECF_DESCRICAO: TStringField
      FieldName = 'ECF_DESCRICAO'
      Origin = 'ECF_DESCRICAO'
      Size = 50
    end
    object fdqryTB_ECF_ALIQUOTAECF_NUMERO_SERIE: TStringField
      FieldName = 'ECF_NUMERO_SERIE'
      Origin = 'ECF_NUMERO_SERIE'
      Size = 30
    end
    object fdqryTB_ECF_ALIQUOTAECF_MODELO: TIntegerField
      FieldName = 'ECF_MODELO'
      Origin = 'ECF_MODELO'
    end
    object fdqryTB_ECF_ALIQUOTAECF_PORTA: TStringField
      FieldName = 'ECF_PORTA'
      Origin = 'ECF_PORTA'
    end
    object fdqryTB_ECF_ALIQUOTAECF_VELOCIDADE: TIntegerField
      FieldName = 'ECF_VELOCIDADE'
      Origin = 'ECF_VELOCIDADE'
    end
    object fdqryTB_ECF_ALIQUOTAECF_TIME_OUT: TIntegerField
      FieldName = 'ECF_TIME_OUT'
      Origin = 'ECF_TIME_OUT'
    end
    object fdqryTB_ECF_ALIQUOTAECF_MD5: TStringField
      FieldName = 'ECF_MD5'
      Origin = 'ECF_MD5'
      Size = 50
    end
    object fdqryTB_ECF_ALIQUOTAECF_MODELO_COMERCIAL: TStringField
      FieldName = 'ECF_MODELO_COMERCIAL'
      Origin = 'ECF_MODELO_COMERCIAL'
      Size = 30
    end
    object fdqryTB_ECF_ALIQUOTAECF_MARCA: TStringField
      FieldName = 'ECF_MARCA'
      Origin = 'ECF_MARCA'
      Size = 30
    end
    object fdqryTB_ECF_ALIQUOTAECF_NUMERO_CX: TStringField
      FieldName = 'ECF_NUMERO_CX'
      Origin = 'ECF_NUMERO_CX'
      Size = 3
    end
    object fdqryTB_ECF_ALIQUOTAECF_STATUS: TStringField
      FieldName = 'ECF_STATUS'
      Origin = 'ECF_STATUS'
      Size = 1
    end
    object fdqryTB_ECF_ALIQUOTAECF_DATA_CADASTRO: TDateField
      FieldName = 'ECF_DATA_CADASTRO'
      Origin = 'ECF_DATA_CADASTRO'
    end
    object fdqryTB_ECF_ALIQUOTAECF_INTERVALO: TIntegerField
      FieldName = 'ECF_INTERVALO'
      Origin = 'ECF_INTERVALO'
    end
    object fdqryTB_ECF_ALIQUOTAECF_MENSAGEM_PROMOCIONAL: TStringField
      FieldName = 'ECF_MENSAGEM_PROMOCIONAL'
      Origin = 'ECF_MENSAGEM_PROMOCIONAL'
      Size = 50
    end
    object fdqryTB_ECF_ALIQUOTAECF_SOFT_HOUSE: TIntegerField
      FieldName = 'ECF_SOFT_HOUSE'
      Origin = 'ECF_SOFT_HOUSE'
    end
  end
  object dsTB_ECF_ALIQUOTA: TDataSource
    DataSet = fdqryTB_ECF_ALIQUOTA
    Left = 187
    Top = 225
  end
end
