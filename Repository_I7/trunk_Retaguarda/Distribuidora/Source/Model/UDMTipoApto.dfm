object DMTipoApto: TDMTipoApto
  OldCreateOrder = False
  Height = 500
  Width = 707
  object fdtrnsTipoApartamento: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 76
    Top = 32
  end
  object fdqryLISTA_TIPO_APTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsTipoApartamento
    SQL.Strings = (
      'select'
      '   tb_tipo_ap.tap_empresa,'
      '   tb_tipo_ap.tap_id,'
      '   tb_tipo_ap.tap_descricao,'
      '   tb_tipo_ap.tap_abrev'
      'from tb_tipo_ap'
      'where'
      '   (tb_tipo_ap.tap_empresa = :tap_empresa)'
      'order by tap_descricao')
    Left = 76
    Top = 104
    ParamData = <
      item
        Name = 'TAP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_TIPO_APTOTAP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'TAP_ID'
      Origin = 'TAP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_TIPO_APTOTAP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'TAP_DESCRICAO'
      Origin = 'TAP_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_TIPO_APTOTAP_ABREV: TStringField
      DisplayLabel = 'Abreviatura'
      FieldName = 'TAP_ABREV'
      Origin = 'TAP_ABREV'
    end
  end
  object fdqryTB_TIPO_APTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsTipoApartamento
    SQL.Strings = (
      'select'
      '   tb_tipo_ap.tap_empresa,'
      '   tb_tipo_ap.tap_id,'
      '   tb_tipo_ap.tap_descricao,'
      '   tb_tipo_ap.tap_abrev'
      'from tb_tipo_ap'
      'where'
      '   ('
      '     (tb_tipo_ap.tap_empresa = :tap_empresa)'
      '   and '
      '     (tb_tipo_ap.tap_id = :tap_id)'
      '   )')
    Left = 224
    Top = 104
    ParamData = <
      item
        Name = 'TAP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'TAP_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_TIPO_APTOTAP_EMPRESA: TIntegerField
      FieldName = 'TAP_EMPRESA'
      Origin = 'TAP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_TIPO_APTOTAP_ID: TIntegerField
      FieldName = 'TAP_ID'
      Origin = 'TAP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_TIPO_APTOTAP_DESCRICAO: TStringField
      FieldName = 'TAP_DESCRICAO'
      Origin = 'TAP_DESCRICAO'
      Size = 100
    end
    object fdqryTB_TIPO_APTOTAP_ABREV: TStringField
      FieldName = 'TAP_ABREV'
      Origin = 'TAP_ABREV'
    end
  end
  object dsLISTA_TIPO_APTO: TDataSource
    DataSet = fdqryLISTA_TIPO_APTO
    Left = 76
    Top = 168
  end
  object dsTB_TIPO_APTO: TDataSource
    DataSet = fdqryTB_TIPO_APTO
    Left = 224
    Top = 168
  end
  object fdqryPESQUISA_TIPO_APTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsTipoApartamento
    SQL.Strings = (
      'select'
      '   tb_tipo_ap.tap_empresa,'
      '   tb_tipo_ap.tap_id,'
      '   tb_tipo_ap.tap_descricao,'
      '   tb_tipo_ap.tap_abrev'
      'from tb_tipo_ap'
      'where'
      '   (tb_tipo_ap.tap_empresa = :tap_empresa)'
      'order by tap_descricao')
    Left = 396
    Top = 104
    ParamData = <
      item
        Name = 'TAP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_TIPO_APTOTAP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'TAP_ID'
      Origin = 'TAP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_TIPO_APTOTAP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'TAP_DESCRICAO'
      Origin = 'TAP_DESCRICAO'
      Size = 100
    end
    object fdqryPESQUISA_TIPO_APTOTAP_ABREV: TStringField
      DisplayLabel = 'Abreviatura'
      FieldName = 'TAP_ABREV'
      Origin = 'TAP_ABREV'
    end
  end
  object dsPESQUISA_TIPO_APTO: TDataSource
    DataSet = fdqryPESQUISA_TIPO_APTO
    Left = 396
    Top = 168
  end
end
