object DMAgendamento: TDMAgendamento
  OldCreateOrder = False
  Height = 458
  Width = 764
  object fdtrnsAgendamento: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 32
  end
  object fdqryLISTA_AGENDAMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsAgendamento
    SQL.Strings = (
      'select     '
      '    tb_agendamento.agd_empresa,'
      '    (tb_agendamento.agd_id) as agd_id_age,'
      '    tb_agendamento.agd_cliente,'
      '    (tb_cliente.cli_rsocial_nome) as agd_caption,'
      '    ('#39#39') as agd_location,'
      '    tb_agendamento.agd_actualstart,'
      '    tb_agendamento.agd_actualfinish,'
      '    tb_agendamento.agd_resourceid,'
      '    tb_agendamento.agd_parentid,'
      '    tb_agendamento.agd_tempo_estimado,   '
      
        '    cast(tb_agendamento.agd_dt_agendamento || '#39' '#39' || tb_agendame' +
        'nto.agd_hr_agendamento as timestamp) as agd_start_age,'
      
        '    cast(tb_agendamento.agd_dt_agendamento || '#39' '#39' || (tb_agendam' +
        'ento.agd_hr_agendamento + (60 * tb_agendamento.agd_tempo_estimad' +
        'o)) as timestamp) as agd_finish,'
      '    tb_agendamento.agd_state,'
      '    tb_agendamento.agd_eventtype,'
      '    tb_agendamento.agd_labelcolor,'
      '    tb_agendamento.agd_message,'
      '    tb_agendamento.agd_options,'
      '    tb_agendamento.agd_recurrenceindex,'
      '    tb_agendamento.agd_recurrenceinfo,'
      '    tb_agendamento.agd_reminderdate,'
      '    tb_agendamento.agd_reminderminutesbeforestart,'
      '    tb_agendamento.agd_reminderresourcesdata,'
      '    tb_agendamento.agd_taskcompletefield,'
      '    tb_agendamento.agd_taskindexfield,'
      '    tb_agendamento.agd_tasklinksfield,'
      '    tb_agendamento.agd_taskstatusfield,'
      '    tb_agendamento.agd_tipo,'
      '    tb_agendamento.agd_status'
      'from tb_agendamento'
      
        '   left outer join tb_cliente on (tb_agendamento.agd_empresa = t' +
        'b_cliente.cli_empresa) and (tb_agendamento.agd_cliente = tb_clie' +
        'nte.cli_id)'
      'where '
      '   ('
      '      (tb_agendamento.agd_empresa = :agd_empresa)'
      '    and'
      '      (tb_agendamento.agd_status <> '#39'F'#39')'
      '    and'
      
        '      case when (:pTipo <> '#39'P'#39') then (tb_agendamento.agd_usuario' +
        ' = :agd_usuario)'
      '                                else (tb_agendamento.agd_id > 0)'
      '      end'
      '   )'
      'order by tb_agendamento.agd_dt_agendamento')
    Left = 80
    Top = 104
    ParamData = <
      item
        Name = 'AGD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PTIPO'
        ParamType = ptInput
      end
      item
        Name = 'AGD_USUARIO'
        ParamType = ptInput
      end>
    object fdqryLISTA_AGENDAMENTOAGD_EMPRESA: TIntegerField
      FieldName = 'AGD_EMPRESA'
      Origin = 'AGD_EMPRESA'
      Required = True
    end
    object fdqryLISTA_AGENDAMENTOAGD_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'AGD_STATUS'
      Origin = 'AGD_STATUS'
      Size = 1
    end
    object fdqryLISTA_AGENDAMENTOAGD_ID_AGE: TIntegerField
      FieldName = 'AGD_ID_AGE'
      Origin = 'AGD_ID'
      Required = True
    end
    object fdqryLISTA_AGENDAMENTOAGD_CLIENTE: TIntegerField
      FieldName = 'AGD_CLIENTE'
      Origin = 'AGD_CLIENTE'
      Required = True
    end
    object fdqryLISTA_AGENDAMENTOAGD_CAPTION: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'AGD_CAPTION'
      Origin = 'PAC_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 255
    end
    object fdqryLISTA_AGENDAMENTOAGD_LOCATION: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'AGD_LOCATION'
      Origin = 'PRO_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 255
    end
    object fdqryLISTA_AGENDAMENTOAGD_ACTUALSTART: TIntegerField
      FieldName = 'AGD_ACTUALSTART'
      Origin = 'AGD_ACTUALSTART'
    end
    object fdqryLISTA_AGENDAMENTOAGD_ACTUALFINISH: TIntegerField
      FieldName = 'AGD_ACTUALFINISH'
      Origin = 'AGD_ACTUALFINISH'
    end
    object fdqryLISTA_AGENDAMENTOAGD_RESOURCEID: TIntegerField
      FieldName = 'AGD_RESOURCEID'
      Origin = 'AGD_RESOURCEID'
    end
    object fdqryLISTA_AGENDAMENTOAGD_PARENTID: TIntegerField
      FieldName = 'AGD_PARENTID'
      Origin = 'AGD_PARENTID'
    end
    object fdqryLISTA_AGENDAMENTOAGD_TEMPO_ESTIMADO: TIntegerField
      FieldName = 'AGD_TEMPO_ESTIMADO'
      Origin = 'AGD_TEMPO_ESTIMADO'
    end
    object fdqryLISTA_AGENDAMENTOAGD_START_AGE: TSQLTimeStampField
      AutoGenerateValue = arDefault
      FieldName = 'AGD_START_AGE'
      Origin = 'AGD_START_AGE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_AGENDAMENTOAGD_FINISH: TSQLTimeStampField
      AutoGenerateValue = arDefault
      FieldName = 'AGD_FINISH'
      Origin = 'AGD_FINISH'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_AGENDAMENTOAGD_STATE: TIntegerField
      FieldName = 'AGD_STATE'
      Origin = 'AGD_STATE'
    end
    object fdqryLISTA_AGENDAMENTOAGD_EVENTTYPE: TIntegerField
      FieldName = 'AGD_EVENTTYPE'
      Origin = 'AGD_EVENTTYPE'
    end
    object fdqryLISTA_AGENDAMENTOAGD_LABELCOLOR: TIntegerField
      FieldName = 'AGD_LABELCOLOR'
      Origin = 'AGD_LABELCOLOR'
    end
    object fdqryLISTA_AGENDAMENTOAGD_MESSAGE: TStringField
      FieldName = 'AGD_MESSAGE'
      Origin = 'AGD_MESSAGE'
      Size = 255
    end
    object fdqryLISTA_AGENDAMENTOAGD_OPTIONS: TIntegerField
      FieldName = 'AGD_OPTIONS'
      Origin = 'AGD_OPTIONS'
    end
    object fdqryLISTA_AGENDAMENTOAGD_RECURRENCEINDEX: TIntegerField
      FieldName = 'AGD_RECURRENCEINDEX'
      Origin = 'AGD_RECURRENCEINDEX'
    end
    object fdqryLISTA_AGENDAMENTOAGD_RECURRENCEINFO: TBlobField
      FieldName = 'AGD_RECURRENCEINFO'
      Origin = 'AGD_RECURRENCEINFO'
    end
    object fdqryLISTA_AGENDAMENTOAGD_REMINDERDATE: TSQLTimeStampField
      FieldName = 'AGD_REMINDERDATE'
      Origin = 'AGD_REMINDERDATE'
    end
    object fdqryLISTA_AGENDAMENTOAGD_REMINDERMINUTESBEFORESTART: TIntegerField
      FieldName = 'AGD_REMINDERMINUTESBEFORESTART'
      Origin = 'AGD_REMINDERMINUTESBEFORESTART'
    end
    object fdqryLISTA_AGENDAMENTOAGD_REMINDERRESOURCESDATA: TBlobField
      FieldName = 'AGD_REMINDERRESOURCESDATA'
      Origin = 'AGD_REMINDERRESOURCESDATA'
    end
    object fdqryLISTA_AGENDAMENTOAGD_TASKCOMPLETEFIELD: TIntegerField
      FieldName = 'AGD_TASKCOMPLETEFIELD'
      Origin = 'AGD_TASKCOMPLETEFIELD'
    end
    object fdqryLISTA_AGENDAMENTOAGD_TASKINDEXFIELD: TIntegerField
      FieldName = 'AGD_TASKINDEXFIELD'
      Origin = 'AGD_TASKINDEXFIELD'
    end
    object fdqryLISTA_AGENDAMENTOAGD_TASKLINKSFIELD: TBlobField
      FieldName = 'AGD_TASKLINKSFIELD'
      Origin = 'AGD_TASKLINKSFIELD'
    end
    object fdqryLISTA_AGENDAMENTOAGD_TASKSTATUSFIELD: TIntegerField
      FieldName = 'AGD_TASKSTATUSFIELD'
      Origin = 'AGD_TASKSTATUSFIELD'
    end
    object fdqryLISTA_AGENDAMENTOAGD_TIPO: TStringField
      FieldName = 'AGD_TIPO'
      Origin = 'AGD_TIPO'
      Size = 1
    end
  end
  object fdqryTB_AGENDAMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsAgendamento
    SQL.Strings = (
      'select '
      '    tb_agendamento.agd_empresa,'
      '    tb_agendamento.agd_id,'
      '    tb_agendamento.agd_cliente,'
      '    tb_agendamento.agd_resourceid,'
      '    tb_agendamento.agd_parentid,'
      '    tb_agendamento.agd_state,'
      '    tb_agendamento.agd_actualfinish,'
      '    tb_agendamento.agd_actualstart,'
      '    tb_agendamento.agd_eventtype,'
      '    tb_agendamento.agd_labelcolor,'
      '    tb_agendamento.agd_message,'
      '    tb_agendamento.agd_options,'
      '    tb_agendamento.agd_recurrenceindex,'
      '    tb_agendamento.agd_recurrenceinfo,'
      '    tb_agendamento.agd_reminderdate,'
      '    tb_agendamento.agd_reminderminutesbeforestart,'
      '    tb_agendamento.agd_reminderresourcesdata,'
      '    tb_agendamento.agd_taskcompletefield,'
      '    tb_agendamento.agd_taskindexfield,'
      '    tb_agendamento.agd_tasklinksfield,'
      '    tb_agendamento.agd_taskstatusfield,'
      '    tb_agendamento.agd_dt_agendamento,'
      '    tb_agendamento.agd_hr_agendamento,'
      '    tb_agendamento.agd_tempo_estimado,'
      '    tb_agendamento.agd_start_age,'
      '    tb_agendamento.agd_finish,'
      '    tb_agendamento.agd_status,'
      '    tb_agendamento.agd_tipo,'
      '    tb_agendamento.agd_origem_agendamento,'
      '    tb_agendamento.agd_origem_id,'
      '    tb_agendamento.agd_usuario'
      'from tb_agendamento'
      'where'
      '     (tb_agendamento.agd_empresa = :agd_empresa)'
      '   and '
      '     (tb_agendamento.agd_id = :agd_id)'
      '   ')
    Left = 221
    Top = 104
    ParamData = <
      item
        Name = 'AGD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'AGD_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_AGENDAMENTOAGD_EMPRESA: TIntegerField
      FieldName = 'AGD_EMPRESA'
      Origin = 'AGD_EMPRESA'
      Required = True
    end
    object fdqryTB_AGENDAMENTOAGD_ID: TIntegerField
      FieldName = 'AGD_ID'
      Origin = 'AGD_ID'
      Required = True
    end
    object fdqryTB_AGENDAMENTOAGD_CLIENTE: TIntegerField
      FieldName = 'AGD_CLIENTE'
      Origin = 'AGD_CLIENTE'
      Required = True
    end
    object fdqryTB_AGENDAMENTOAGD_RESOURCEID: TIntegerField
      FieldName = 'AGD_RESOURCEID'
      Origin = 'AGD_RESOURCEID'
    end
    object fdqryTB_AGENDAMENTOAGD_PARENTID: TIntegerField
      FieldName = 'AGD_PARENTID'
      Origin = 'AGD_PARENTID'
    end
    object fdqryTB_AGENDAMENTOAGD_STATE: TIntegerField
      FieldName = 'AGD_STATE'
      Origin = 'AGD_STATE'
    end
    object fdqryTB_AGENDAMENTOAGD_ACTUALFINISH: TIntegerField
      FieldName = 'AGD_ACTUALFINISH'
      Origin = 'AGD_ACTUALFINISH'
    end
    object fdqryTB_AGENDAMENTOAGD_ACTUALSTART: TIntegerField
      FieldName = 'AGD_ACTUALSTART'
      Origin = 'AGD_ACTUALSTART'
    end
    object fdqryTB_AGENDAMENTOAGD_EVENTTYPE: TIntegerField
      FieldName = 'AGD_EVENTTYPE'
      Origin = 'AGD_EVENTTYPE'
    end
    object fdqryTB_AGENDAMENTOAGD_LABELCOLOR: TIntegerField
      FieldName = 'AGD_LABELCOLOR'
      Origin = 'AGD_LABELCOLOR'
    end
    object fdqryTB_AGENDAMENTOAGD_MESSAGE: TStringField
      FieldName = 'AGD_MESSAGE'
      Origin = 'AGD_MESSAGE'
      Size = 255
    end
    object fdqryTB_AGENDAMENTOAGD_OPTIONS: TIntegerField
      FieldName = 'AGD_OPTIONS'
      Origin = 'AGD_OPTIONS'
    end
    object fdqryTB_AGENDAMENTOAGD_RECURRENCEINDEX: TIntegerField
      FieldName = 'AGD_RECURRENCEINDEX'
      Origin = 'AGD_RECURRENCEINDEX'
    end
    object fdqryTB_AGENDAMENTOAGD_RECURRENCEINFO: TBlobField
      FieldName = 'AGD_RECURRENCEINFO'
      Origin = 'AGD_RECURRENCEINFO'
    end
    object fdqryTB_AGENDAMENTOAGD_REMINDERDATE: TSQLTimeStampField
      FieldName = 'AGD_REMINDERDATE'
      Origin = 'AGD_REMINDERDATE'
    end
    object fdqryTB_AGENDAMENTOAGD_REMINDERMINUTESBEFORESTART: TIntegerField
      FieldName = 'AGD_REMINDERMINUTESBEFORESTART'
      Origin = 'AGD_REMINDERMINUTESBEFORESTART'
    end
    object fdqryTB_AGENDAMENTOAGD_REMINDERRESOURCESDATA: TBlobField
      FieldName = 'AGD_REMINDERRESOURCESDATA'
      Origin = 'AGD_REMINDERRESOURCESDATA'
    end
    object fdqryTB_AGENDAMENTOAGD_TASKCOMPLETEFIELD: TIntegerField
      FieldName = 'AGD_TASKCOMPLETEFIELD'
      Origin = 'AGD_TASKCOMPLETEFIELD'
    end
    object fdqryTB_AGENDAMENTOAGD_TASKINDEXFIELD: TIntegerField
      FieldName = 'AGD_TASKINDEXFIELD'
      Origin = 'AGD_TASKINDEXFIELD'
    end
    object fdqryTB_AGENDAMENTOAGD_TASKLINKSFIELD: TBlobField
      FieldName = 'AGD_TASKLINKSFIELD'
      Origin = 'AGD_TASKLINKSFIELD'
    end
    object fdqryTB_AGENDAMENTOAGD_TASKSTATUSFIELD: TIntegerField
      FieldName = 'AGD_TASKSTATUSFIELD'
      Origin = 'AGD_TASKSTATUSFIELD'
    end
    object fdqryTB_AGENDAMENTOAGD_DT_AGENDAMENTO: TDateField
      FieldName = 'AGD_DT_AGENDAMENTO'
      Origin = 'AGD_DT_AGENDAMENTO'
    end
    object fdqryTB_AGENDAMENTOAGD_HR_AGENDAMENTO: TTimeField
      FieldName = 'AGD_HR_AGENDAMENTO'
      Origin = 'AGD_HR_AGENDAMENTO'
    end
    object fdqryTB_AGENDAMENTOAGD_TEMPO_ESTIMADO: TIntegerField
      FieldName = 'AGD_TEMPO_ESTIMADO'
      Origin = 'AGD_TEMPO_ESTIMADO'
    end
    object fdqryTB_AGENDAMENTOAGD_TIPO: TStringField
      FieldName = 'AGD_TIPO'
      Origin = 'AGD_TIPO'
      Size = 1
    end
    object fdqryTB_AGENDAMENTOAGD_STATUS: TStringField
      FieldName = 'AGD_STATUS'
      Origin = 'AGD_STATUS'
      Size = 1
    end
    object fdqryTB_AGENDAMENTOAGD_START_AGE: TSQLTimeStampField
      FieldName = 'AGD_START_AGE'
      Origin = 'AGD_START_AGE'
    end
    object fdqryTB_AGENDAMENTOAGD_FINISH: TSQLTimeStampField
      FieldName = 'AGD_FINISH'
      Origin = 'AGD_FINISH'
    end
    object fdqryTB_AGENDAMENTOAGD_ORIGEM_AGENDAMENTO: TStringField
      FieldName = 'AGD_ORIGEM_AGENDAMENTO'
      Origin = 'AGD_ORIGEM_AGENDAMENTO'
      Size = 30
    end
    object fdqryTB_AGENDAMENTOAGD_ORIGEM_ID: TIntegerField
      FieldName = 'AGD_ORIGEM_ID'
      Origin = 'AGD_ORIGEM_ID'
    end
    object fdqryTB_AGENDAMENTOAGD_USUARIO: TIntegerField
      FieldName = 'AGD_USUARIO'
      Origin = 'AGD_USUARIO'
    end
  end
  object dsLISTA_AGENDAMENTO: TDataSource
    DataSet = fdqryLISTA_AGENDAMENTO
    Left = 80
    Top = 152
  end
  object dsTB_AGENDAMENTO: TDataSource
    DataSet = fdqryTB_AGENDAMENTO
    Left = 221
    Top = 152
  end
  object fdqryTB_AGENDAMENTO_CONF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsAgendamento
    SQL.Strings = (
      'select *'
      'from tb_agendamento_config'
      'where'
      '    (tb_agendamento_config.agc_empresa = :agc_empresa)'
      '  and'
      '    (tb_agendamento_config.agc_usuario = :agc_usuario)')
    Left = 379
    Top = 104
    ParamData = <
      item
        Name = 'AGC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'AGC_USUARIO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_AGENDAMENTO_CONFAGC_EMPRESA: TIntegerField
      FieldName = 'AGC_EMPRESA'
      Origin = 'AGC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_AGENDAMENTO_CONFAGC_USUARIO: TIntegerField
      FieldName = 'AGC_USUARIO'
      Origin = 'AGC_USUARIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_AGENDAMENTO_CONFAGC_TIPO: TStringField
      FieldName = 'AGC_TIPO'
      Origin = 'AGC_TIPO'
      Size = 10
    end
    object fdqryTB_AGENDAMENTO_CONFAGC_HORA_INICIAL: TTimeField
      FieldName = 'AGC_HORA_INICIAL'
      Origin = 'AGC_HORA_INICIAL'
    end
    object fdqryTB_AGENDAMENTO_CONFAGC_HORA_FINAL: TTimeField
      FieldName = 'AGC_HORA_FINAL'
      Origin = 'AGC_HORA_FINAL'
    end
    object fdqryTB_AGENDAMENTO_CONFAGC_HORA_INTERVALO: TIntegerField
      FieldName = 'AGC_HORA_INTERVALO'
      Origin = 'AGC_HORA_INTERVALO'
    end
  end
  object dsTB_AGENDAMENTO_CONF: TDataSource
    DataSet = fdqryTB_AGENDAMENTO_CONF
    Left = 379
    Top = 152
  end
  object fdqryLISTA_AGENDA_INI: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsAgendamento
    SQL.Strings = (
      'select     '
      '    tb_agendamento.agd_empresa,'
      '    (tb_agendamento.agd_id) as agd_id_age,'
      '    tb_agendamento.agd_cliente,'
      '    (tb_cliente.cli_rsocial_nome) as agd_caption,'
      '    ('#39#39') as agd_location,'
      '    tb_agendamento.agd_actualstart,'
      '    tb_agendamento.agd_actualfinish,'
      '    tb_agendamento.agd_resourceid,'
      '    tb_agendamento.agd_parentid,'
      '    tb_agendamento.agd_tempo_estimado,   '
      
        '    cast(tb_agendamento.agd_dt_agendamento || '#39' '#39' || tb_agendame' +
        'nto.agd_hr_agendamento as timestamp) as agd_start_age,'
      
        '    cast(tb_agendamento.agd_dt_agendamento || '#39' '#39' || (tb_agendam' +
        'ento.agd_hr_agendamento + (60 * tb_agendamento.agd_tempo_estimad' +
        'o)) as timestamp) as agd_finish,'
      '    tb_agendamento.agd_state,'
      '    tb_agendamento.agd_eventtype,'
      '    tb_agendamento.agd_labelcolor,'
      '    tb_agendamento.agd_message,'
      '    tb_agendamento.agd_options,'
      '    tb_agendamento.agd_recurrenceindex,'
      '    tb_agendamento.agd_recurrenceinfo,'
      '    tb_agendamento.agd_reminderdate,'
      '    tb_agendamento.agd_reminderminutesbeforestart,'
      '    tb_agendamento.agd_reminderresourcesdata,'
      '    tb_agendamento.agd_taskcompletefield,'
      '    tb_agendamento.agd_taskindexfield,'
      '    tb_agendamento.agd_tasklinksfield,'
      '    tb_agendamento.agd_taskstatusfield,'
      '    tb_agendamento.agd_tipo,'
      '    tb_agendamento.agd_status'
      'from tb_agendamento'
      
        '   left outer join tb_cliente on (tb_agendamento.agd_empresa = t' +
        'b_cliente.cli_empresa) and (tb_agendamento.agd_cliente = tb_clie' +
        'nte.cli_id)'
      'where '
      '   ('
      '      (tb_agendamento.agd_empresa = :agd_empresa)'
      '    and'
      '      (tb_agendamento.agd_status <> '#39'F'#39')'
      '    and'
      
        '      case when (:pTipo <> '#39'P'#39') then (tb_agendamento.agd_usuario' +
        ' = :agd_usuario)'
      '                                else (tb_agendamento.agd_id > 0)'
      '      end'
      '   )'
      'order by tb_agendamento.agd_dt_agendamento')
    Left = 80
    Top = 232
    ParamData = <
      item
        Name = 'AGD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PTIPO'
        ParamType = ptInput
      end
      item
        Name = 'AGD_USUARIO'
        ParamType = ptInput
      end>
    object IntegerField1: TIntegerField
      FieldName = 'AGD_EMPRESA'
      Origin = 'AGD_EMPRESA'
      Required = True
    end
    object StringField1: TStringField
      DisplayLabel = 'Status'
      FieldName = 'AGD_STATUS'
      Origin = 'AGD_STATUS'
      Size = 1
    end
    object IntegerField2: TIntegerField
      FieldName = 'AGD_ID_AGE'
      Origin = 'AGD_ID'
      Required = True
    end
    object IntegerField3: TIntegerField
      FieldName = 'AGD_CLIENTE'
      Origin = 'AGD_CLIENTE'
      Required = True
    end
    object StringField2: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'AGD_CAPTION'
      Origin = 'PAC_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 255
    end
    object StringField3: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'AGD_LOCATION'
      Origin = 'PRO_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 255
    end
    object IntegerField4: TIntegerField
      FieldName = 'AGD_ACTUALSTART'
      Origin = 'AGD_ACTUALSTART'
    end
    object IntegerField5: TIntegerField
      FieldName = 'AGD_ACTUALFINISH'
      Origin = 'AGD_ACTUALFINISH'
    end
    object IntegerField6: TIntegerField
      FieldName = 'AGD_RESOURCEID'
      Origin = 'AGD_RESOURCEID'
    end
    object IntegerField7: TIntegerField
      FieldName = 'AGD_PARENTID'
      Origin = 'AGD_PARENTID'
    end
    object IntegerField8: TIntegerField
      FieldName = 'AGD_TEMPO_ESTIMADO'
      Origin = 'AGD_TEMPO_ESTIMADO'
    end
    object SQLTimeStampField1: TSQLTimeStampField
      AutoGenerateValue = arDefault
      FieldName = 'AGD_START_AGE'
      Origin = 'AGD_START_AGE'
      ProviderFlags = []
      ReadOnly = True
    end
    object SQLTimeStampField2: TSQLTimeStampField
      AutoGenerateValue = arDefault
      FieldName = 'AGD_FINISH'
      Origin = 'AGD_FINISH'
      ProviderFlags = []
      ReadOnly = True
    end
    object IntegerField9: TIntegerField
      FieldName = 'AGD_STATE'
      Origin = 'AGD_STATE'
    end
    object IntegerField10: TIntegerField
      FieldName = 'AGD_EVENTTYPE'
      Origin = 'AGD_EVENTTYPE'
    end
    object IntegerField11: TIntegerField
      FieldName = 'AGD_LABELCOLOR'
      Origin = 'AGD_LABELCOLOR'
    end
    object StringField4: TStringField
      FieldName = 'AGD_MESSAGE'
      Origin = 'AGD_MESSAGE'
      Size = 255
    end
    object IntegerField12: TIntegerField
      FieldName = 'AGD_OPTIONS'
      Origin = 'AGD_OPTIONS'
    end
    object IntegerField13: TIntegerField
      FieldName = 'AGD_RECURRENCEINDEX'
      Origin = 'AGD_RECURRENCEINDEX'
    end
    object BlobField1: TBlobField
      FieldName = 'AGD_RECURRENCEINFO'
      Origin = 'AGD_RECURRENCEINFO'
    end
    object SQLTimeStampField3: TSQLTimeStampField
      FieldName = 'AGD_REMINDERDATE'
      Origin = 'AGD_REMINDERDATE'
    end
    object IntegerField14: TIntegerField
      FieldName = 'AGD_REMINDERMINUTESBEFORESTART'
      Origin = 'AGD_REMINDERMINUTESBEFORESTART'
    end
    object BlobField2: TBlobField
      FieldName = 'AGD_REMINDERRESOURCESDATA'
      Origin = 'AGD_REMINDERRESOURCESDATA'
    end
    object IntegerField15: TIntegerField
      FieldName = 'AGD_TASKCOMPLETEFIELD'
      Origin = 'AGD_TASKCOMPLETEFIELD'
    end
    object IntegerField16: TIntegerField
      FieldName = 'AGD_TASKINDEXFIELD'
      Origin = 'AGD_TASKINDEXFIELD'
    end
    object BlobField3: TBlobField
      FieldName = 'AGD_TASKLINKSFIELD'
      Origin = 'AGD_TASKLINKSFIELD'
    end
    object IntegerField17: TIntegerField
      FieldName = 'AGD_TASKSTATUSFIELD'
      Origin = 'AGD_TASKSTATUSFIELD'
    end
    object StringField5: TStringField
      FieldName = 'AGD_TIPO'
      Origin = 'AGD_TIPO'
      Size = 1
    end
  end
  object dsLISTA_AGENDA_INI: TDataSource
    DataSet = fdqryLISTA_AGENDA_INI
    Left = 80
    Top = 280
  end
end
