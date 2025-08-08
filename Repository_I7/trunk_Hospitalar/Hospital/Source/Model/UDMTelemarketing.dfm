object DMTelemarketing: TDMTelemarketing
  OldCreateOrder = False
  Height = 323
  Width = 624
  object fdtrnsTelemarketing: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 56
    Top = 24
  end
  object fdqryTB_TELEMARKETING: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsTelemarketing
    SQL.Strings = (
      'select '
      '    tb_telemarketing.tmk_empresa,'
      '    tb_telemarketing.tmk_id,'
      '    tb_telemarketing.tmk_usuario,'
      '    tb_telemarketing.tmk_emissao,'
      '    tb_telemarketing.tmk_hora,'
      '    tb_telemarketing.tmk_cliente,'
      '    tb_telemarketing.tmk_observacao,'
      '    tb_telemarketing.tmk_mensagem_alerta'
      'from tb_telemarketing'
      'where '
      '   ('
      '      (tb_telemarketing.tmk_empresa = :tmk_empresa)'
      '   and '
      '      (tb_telemarketing.tmk_id = :tmk_id)'
      '   )  '
      ''
      '   order by tb_telemarketing.tmk_id desc')
    Left = 112
    Top = 96
    ParamData = <
      item
        Name = 'TMK_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TMK_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_TELEMARKETINGTMK_EMPRESA: TIntegerField
      FieldName = 'TMK_EMPRESA'
      Origin = 'TMK_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_TELEMARKETINGTMK_ID: TIntegerField
      Alignment = taCenter
      FieldName = 'TMK_ID'
      Origin = 'TMK_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_TELEMARKETINGTMK_USUARIO: TIntegerField
      FieldName = 'TMK_USUARIO'
      Origin = 'TMK_USUARIO'
    end
    object fdqryTB_TELEMARKETINGTMK_EMISSAO: TDateField
      Alignment = taCenter
      FieldName = 'TMK_EMISSAO'
      Origin = 'TMK_EMISSAO'
    end
    object fdqryTB_TELEMARKETINGTMK_HORA: TTimeField
      Alignment = taCenter
      FieldName = 'TMK_HORA'
      Origin = 'TMK_HORA'
    end
    object fdqryTB_TELEMARKETINGTMK_CLIENTE: TIntegerField
      FieldName = 'TMK_CLIENTE'
      Origin = 'TMK_CLIENTE'
    end
    object fdqryTB_TELEMARKETINGTMK_OBSERVACAO: TStringField
      DisplayWidth = 300
      FieldName = 'TMK_OBSERVACAO'
      Origin = 'TMK_OBSERVACAO'
      Size = 400
    end
    object fdqryTB_TELEMARKETINGTMK_MENSAGEM_ALERTA: TStringField
      DisplayWidth = 300
      FieldName = 'TMK_MENSAGEM_ALERTA'
      Origin = 'TMK_MENSAGEM_ALERTA'
      Size = 400
    end
  end
  object fdqryLISTA_TELEMARKETING: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsTelemarketing
    SQL.Strings = (
      'select '
      '    tb_telemarketing.tmk_empresa,'
      '    tb_telemarketing.tmk_id,'
      '    tb_telemarketing.tmk_usuario,'
      '    tb_telemarketing.tmk_emissao,'
      '    tb_telemarketing.tmk_hora,'
      '    tb_telemarketing.tmk_cliente,'
      '    tb_telemarketing.tmk_observacao,'
      '    tb_telemarketing.tmk_mensagem_alerta,'
      '    tb_cliente.cli_fantasia_apelido'
      ''
      'from tb_telemarketing'
      ''
      
        '   left outer join tb_cliente on (tb_telemarketing.tmk_empresa =' +
        ' tb_cliente.cli_empresa) and (tb_telemarketing.tmk_cliente = tb_' +
        'cliente.cli_id)'
      ''
      'where '
      '   ('
      '      (tb_telemarketing.tmk_empresa = :tmk_empresa)'
      '  '
      ')'
      '   order by tb_telemarketing.tmk_id desc'
      ''
      ''
      ''
      ''
      '')
    Left = 296
    Top = 96
    ParamData = <
      item
        Name = 'TMK_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_TELEMARKETINGTMK_EMPRESA: TIntegerField
      FieldName = 'TMK_EMPRESA'
      Origin = 'TMK_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_TELEMARKETINGTMK_ID: TIntegerField
      FieldName = 'TMK_ID'
      Origin = 'TMK_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_TELEMARKETINGTMK_USUARIO: TIntegerField
      FieldName = 'TMK_USUARIO'
      Origin = 'TMK_USUARIO'
    end
    object fdqryLISTA_TELEMARKETINGTMK_EMISSAO: TDateField
      FieldName = 'TMK_EMISSAO'
      Origin = 'TMK_EMISSAO'
    end
    object fdqryLISTA_TELEMARKETINGTMK_HORA: TTimeField
      FieldName = 'TMK_HORA'
      Origin = 'TMK_HORA'
    end
    object fdqryLISTA_TELEMARKETINGTMK_CLIENTE: TIntegerField
      FieldName = 'TMK_CLIENTE'
      Origin = 'TMK_CLIENTE'
    end
    object fdqryLISTA_TELEMARKETINGCLI_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayWidth = 231
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_TELEMARKETINGTMK_OBSERVACAO: TStringField
      DisplayWidth = 300
      FieldName = 'TMK_OBSERVACAO'
      Origin = 'TMK_OBSERVACAO'
      Size = 400
    end
    object fdqryLISTA_TELEMARKETINGTMK_MENSAGEM_ALERTA: TStringField
      DisplayWidth = 300
      FieldName = 'TMK_MENSAGEM_ALERTA'
      Origin = 'TMK_MENSAGEM_ALERTA'
      Size = 400
    end
  end
  object dsTB_TELEMARKETING: TDataSource
    DataSet = fdqryTB_TELEMARKETING
    Left = 112
    Top = 152
  end
  object dsLISTA_TELEMARKETING: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_TELEMARKETING
    Left = 296
    Top = 152
  end
end
