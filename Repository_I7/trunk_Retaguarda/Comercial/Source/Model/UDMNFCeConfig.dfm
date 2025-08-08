object DMNFCeConfig: TDMNFCeConfig
  OldCreateOrder = False
  Height = 486
  Width = 889
  object fdtrnsNFCeConfig: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 65
    Top = 24
  end
  object fdqryLISTA_NFCE_CONF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNFCeConfig
    SQL.Strings = (
      'select '
      '    tb_nfce_conf.nfcec_empresa,'
      '    tb_nfce_conf.nfcec_id,'
      '    tb_nfce_conf.nfcec_serie,'
      '    tb_nfce_conf.nfcec_descricao,'
      '    tb_nfce_conf.nfcec_status,'
      '    tb_nfce_conf.nfcec_data_cadastro'
      'from tb_nfce_conf'
      'where '
      '   ('
      '      (tb_nfce_conf.nfcec_empresa = :nfcec_empresa)'
      '   )'
      'order by nfcec_id')
    Left = 65
    Top = 78
    ParamData = <
      item
        Name = 'NFCEC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_NFCE_CONFNFCEC_STATUS: TStringField
      Alignment = taCenter
      DisplayLabel = 'Status'
      FieldName = 'NFCEC_STATUS'
      Origin = 'NFCEC_STATUS'
      Size = 10
    end
    object fdqryLISTA_NFCE_CONFNFCEC_ID: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'C'#243'digo'
      FieldName = 'NFCEC_ID'
      Origin = 'NFCEC_ID'
      Required = True
    end
    object fdqryLISTA_NFCE_CONFNFCEC_SERIE: TStringField
      Alignment = taCenter
      DisplayLabel = 'S'#233'rie'
      FieldName = 'NFCEC_SERIE'
      Origin = 'NFCEC_SERIE'
      Size = 10
    end
    object fdqryLISTA_NFCE_CONFNFCEC_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'NFCEC_DESCRICAO'
      Origin = 'NFCEC_DESCRICAO'
      Size = 50
    end
    object fdqryLISTA_NFCE_CONFNFCEC_DATA_CADASTRO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Cadastro'
      FieldName = 'NFCEC_DATA_CADASTRO'
      Origin = 'NFCEC_DATA_CADASTRO'
    end
  end
  object dsLISTA_NFCE_CONF: TDataSource
    DataSet = fdqryLISTA_NFCE_CONF
    Left = 65
    Top = 126
  end
  object dsTB_NFCE_CONF: TDataSource
    DataSet = fdqryTB_NFCE_CONF
    Left = 65
    Top = 223
  end
  object fdqryTB_NFCE_CONF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNFCeConfig
    SQL.Strings = (
      'select '
      '    tb_nfce_conf.nfcec_empresa,'
      '    tb_nfce_conf.nfcec_id,'
      '    tb_nfce_conf.nfcec_serie,'
      '    tb_nfce_conf.nfcec_descricao,'
      '    tb_nfce_conf.nfcec_status,'
      '    tb_nfce_conf.nfcec_data_cadastro'
      'from tb_nfce_conf'
      'where '
      '   ('
      '      (tb_nfce_conf.nfcec_empresa = :nfcec_empresa)'
      '   and '
      '      (tb_nfce_conf.nfcec_id = :nfcec_id)'
      '   )')
    Left = 65
    Top = 174
    ParamData = <
      item
        Name = 'NFCEC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'NFCEC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_NFCE_CONFNFCEC_EMPRESA: TIntegerField
      FieldName = 'NFCEC_EMPRESA'
      Origin = 'NFCEC_EMPRESA'
      Required = True
    end
    object fdqryTB_NFCE_CONFNFCEC_ID: TIntegerField
      FieldName = 'NFCEC_ID'
      Origin = 'NFCEC_ID'
      Required = True
    end
    object fdqryTB_NFCE_CONFNFCEC_SERIE: TStringField
      FieldName = 'NFCEC_SERIE'
      Origin = 'NFCEC_SERIE'
      Size = 10
    end
    object fdqryTB_NFCE_CONFNFCEC_DESCRICAO: TStringField
      FieldName = 'NFCEC_DESCRICAO'
      Origin = 'NFCEC_DESCRICAO'
      Size = 50
    end
    object fdqryTB_NFCE_CONFNFCEC_STATUS: TStringField
      FieldName = 'NFCEC_STATUS'
      Origin = 'NFCEC_STATUS'
      Size = 10
    end
    object fdqryTB_NFCE_CONFNFCEC_DATA_CADASTRO: TDateField
      FieldName = 'NFCEC_DATA_CADASTRO'
      Origin = 'NFCEC_DATA_CADASTRO'
    end
  end
end
