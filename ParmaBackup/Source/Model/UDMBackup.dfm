object DMBackup: TDMBackup
  OldCreateOrder = False
  Height = 438
  Width = 849
  object fdtrnsBackup: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 42
    Top = 24
  end
  object fdqryTB_CONFIGURA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBackup
    SQL.Strings = (
      'select *'
      'from tb_configuracao'
      'where'
      '    (tb_configuracao.con_empresa = :con_empresa)')
    Left = 151
    Top = 24
    ParamData = <
      item
        Name = 'CON_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CONFIGURACON_EMPRESA: TIntegerField
      FieldName = 'CON_EMPRESA'
      Origin = 'CON_EMPRESA'
    end
    object fdqryTB_CONFIGURACON_SERVER: TStringField
      FieldName = 'CON_SERVER'
      Origin = 'CON_SERVER'
      Size = 100
    end
    object fdqryTB_CONFIGURACON_USER_NAME: TStringField
      FieldName = 'CON_USER_NAME'
      Origin = 'CON_USER_NAME'
      Size = 100
    end
    object fdqryTB_CONFIGURACON_PASSWORD: TStringField
      FieldName = 'CON_PASSWORD'
      Origin = 'CON_PASSWORD'
      Size = 100
    end
    object fdqryTB_CONFIGURACON_PORTA: TIntegerField
      FieldName = 'CON_PORTA'
      Origin = 'CON_PORTA'
    end
    object fdqryTB_CONFIGURACON_DIAS_ARMAZENAR: TIntegerField
      FieldName = 'CON_DIAS_ARMAZENAR'
      Origin = 'CON_DIAS_ARMAZENAR'
    end
    object fdqryTB_CONFIGURACON_DATABASE: TStringField
      FieldName = 'CON_DATABASE'
      Origin = 'CON_DATABASE'
      Size = 5000
    end
    object fdqryTB_CONFIGURACON_BACKUP: TStringField
      FieldName = 'CON_BACKUP'
      Origin = 'CON_BACKUP'
      Size = 5000
    end
    object fdqryTB_CONFIGURACON_CLOUD: TStringField
      FieldName = 'CON_CLOUD'
      Origin = 'CON_CLOUD'
      Size = 1
    end
    object fdqryTB_CONFIGURACON_BUCKET: TStringField
      FieldName = 'CON_BUCKET'
      Origin = 'CON_BUCKET'
      Size = 100
    end
    object fdqryTB_CONFIGURACON_BUCKET_PASTA: TStringField
      FieldName = 'CON_BUCKET_PASTA'
      Origin = 'CON_BUCKET_PASTA'
      Size = 100
    end
    object fdqryTB_CONFIGURACON_INICIAR_WINDOWS: TStringField
      FieldName = 'CON_INICIAR_WINDOWS'
      Origin = 'CON_INICIAR_WINDOWS'
      Size = 1
    end
    object fdqryTB_CONFIGURACON_PROTOCOLO: TStringField
      FieldName = 'CON_PROTOCOLO'
      Origin = 'CON_PROTOCOLO'
      Size = 6
    end
    object fdqryTB_CONFIGURACON_ULTIMO_BACKUP: TSQLTimeStampField
      FieldName = 'CON_ULTIMO_BACKUP'
      Origin = 'CON_ULTIMO_BACKUP'
    end
    object fdqryTB_CONFIGURACON_DLL: TStringField
      FieldName = 'CON_DLL'
      Origin = 'CON_DLL'
      Size = 5000
    end
  end
  object dsTB_CONFIGURA: TDataSource
    DataSet = fdqryTB_CONFIGURA
    Left = 151
    Top = 73
  end
  object fdqryTB_AGENDA_DIA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBackup
    SQL.Strings = (
      'select *'
      'from tb_agendamento'
      
        'where                                                           ' +
        '                       '
      ' (tb_agendamento.age_empresa = :age_empresa)')
    Left = 286
    Top = 24
    ParamData = <
      item
        Name = 'AGE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_AGENDA_DIAAGE_EMPRESA: TIntegerField
      FieldName = 'AGE_EMPRESA'
      Origin = 'AGE_EMPRESA'
    end
    object fdqryTB_AGENDA_DIAAGE_SEGUNDA: TStringField
      FieldName = 'AGE_SEGUNDA'
      Origin = 'AGE_SEGUNDA'
      Size = 1
    end
    object fdqryTB_AGENDA_DIAAGE_TERCA: TStringField
      FieldName = 'AGE_TERCA'
      Origin = 'AGE_TERCA'
      Size = 1
    end
    object fdqryTB_AGENDA_DIAAGE_QUARTA: TStringField
      FieldName = 'AGE_QUARTA'
      Origin = 'AGE_QUARTA'
      Size = 1
    end
    object fdqryTB_AGENDA_DIAAGE_QUINTA: TStringField
      FieldName = 'AGE_QUINTA'
      Origin = 'AGE_QUINTA'
      Size = 1
    end
    object fdqryTB_AGENDA_DIAAGE_SEXTA: TStringField
      FieldName = 'AGE_SEXTA'
      Origin = 'AGE_SEXTA'
      Size = 1
    end
    object fdqryTB_AGENDA_DIAAGE_SABADO: TStringField
      FieldName = 'AGE_SABADO'
      Origin = 'AGE_SABADO'
      Size = 1
    end
    object fdqryTB_AGENDA_DIAAGE_DOMINGO: TStringField
      FieldName = 'AGE_DOMINGO'
      Origin = 'AGE_DOMINGO'
      Size = 1
    end
  end
  object dsTB_AGENDA_DIA: TDataSource
    DataSet = fdqryTB_AGENDA_DIA
    Left = 286
    Top = 73
  end
  object fdqryLISTA_AGENDA_HORA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBackup
    SQL.Strings = (
      'select '
      '    tb_horario.hor_empresa,'
      '    tb_horario.hor_hora'
      'from tb_horario'
      
        'where                                                           ' +
        '      '
      '    (tb_horario.hor_empresa = :hor_empresa)')
    Left = 425
    Top = 24
    ParamData = <
      item
        Name = 'HOR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_AGENDA_HORAHOR_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'HOR_EMPRESA'
      Origin = 'HOR_EMPRESA'
    end
    object fdqryLISTA_AGENDA_HORAHOR_HORA: TTimeField
      Alignment = taCenter
      DisplayLabel = 'Hora Backup'
      FieldName = 'HOR_HORA'
      Origin = 'HOR_HORA'
      DisplayFormat = 'HH:MM'
    end
  end
  object dsLISTA_AGENDA_HORA: TDataSource
    DataSet = fdqryLISTA_AGENDA_HORA
    Left = 425
    Top = 73
  end
  object fdqryLISTA_EMAIL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBackup
    SQL.Strings = (
      'select '
      '    tb_email.ema_email'
      'from tb_email'
      
        'where                                                           ' +
        '      '
      '    (tb_email.ema_empresa = :ema_empresa)')
    Left = 566
    Top = 24
    ParamData = <
      item
        Name = 'EMA_EMPRESA'
        ParamType = ptInput
      end>
    object fdqryLISTA_EMAILEMA_EMAIL: TStringField
      DisplayLabel = 'Destinat'#225'rio'
      FieldName = 'EMA_EMAIL'
      Origin = 'EMA_EMAIL'
      Size = 5000
    end
  end
  object dsLISTA_EMAIL: TDataSource
    DataSet = fdqryLISTA_EMAIL
    Left = 565
    Top = 73
  end
  object fdqryLISTA_AUDITORIA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBackup
    SQL.Strings = (
      'select *'
      'from tb_auditoria'
      'where'
      '    (tb_auditoria.aud_empresa = :aud_empresa)'
      '  and'
      '    (tb_auditoria.aud_data = current_date)'
      'order by tb_auditoria.aud_hora desc')
    Left = 151
    Top = 134
    ParamData = <
      item
        Name = 'AUD_EMPRESA'
        ParamType = ptInput
      end>
    object fdqryLISTA_AUDITORIAAUD_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'AUD_EMPRESA'
      Origin = 'AUD_EMPRESA'
    end
    object fdqryLISTA_AUDITORIAAUD_ID: TIntegerField
      DisplayLabel = 'Id.'
      FieldName = 'AUD_ID'
      Origin = 'AUD_ID'
    end
    object fdqryLISTA_AUDITORIAAUD_DATA: TDateField
      Alignment = taCenter
      DisplayLabel = 'Data'
      FieldName = 'AUD_DATA'
      Origin = 'AUD_DATA'
    end
    object fdqryLISTA_AUDITORIAAUD_HORA: TTimeField
      DisplayLabel = 'Hora Backup'
      FieldName = 'AUD_HORA'
      Origin = 'AUD_HORA'
    end
    object fdqryLISTA_AUDITORIAAUD_REALIZADO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Realizado'
      FieldName = 'AUD_REALIZADO'
      Origin = 'AUD_REALIZADO'
      Size = 1
    end
    object fdqryLISTA_AUDITORIAAUD_UPLOAD: TStringField
      Alignment = taCenter
      DisplayLabel = 'Upload'
      FieldName = 'AUD_UPLOAD'
      Origin = 'AUD_UPLOAD'
      Size = 1
    end
    object fdqryLISTA_AUDITORIAAUD_EMAIL: TStringField
      Alignment = taCenter
      DisplayLabel = 'E-Mail'
      FieldName = 'AUD_EMAIL'
      Origin = 'AUD_EMAIL'
      Size = 1
    end
    object fdqryLISTA_AUDITORIAAUD_CAMINHO_BACKUP: TStringField
      DisplayLabel = 'Caminho arquivo compactado'
      FieldName = 'AUD_CAMINHO_BACKUP'
      Origin = 'AUD_CAMINHO_BACKUP'
      Size = 5000
    end
  end
  object dsLISTA_AUDITORIA: TDataSource
    DataSet = fdqryLISTA_AUDITORIA
    Left = 150
    Top = 183
  end
end
