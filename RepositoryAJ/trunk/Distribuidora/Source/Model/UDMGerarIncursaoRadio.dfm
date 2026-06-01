object DMGerarIncursaoRadio: TDMGerarIncursaoRadio
  Height = 480
  Width = 640
  object fdqryLISTA_INCURSAO_RADIO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMProgramasRadio.fdtrnsProgamasRadio
    SQL.Strings = (
      'SELECT'
      '    case'
      '        when grm.grm_tipo = 0 then '#39'JINGLE'#39
      '                              else '#39'LER'#39
      '    end as grm_tipo,'
      ''
      '    case extract(weekday from grm.grm_data_exec)'
      '        when 0 then '#39'DOMINGO'#39
      '        when 1 then '#39'SEGUNDA-FEIRA'#39
      '        when 2 then '#39'TER'#199'A-FEIRA'#39
      '        when 3 then '#39'QUARTA-FEIRA'#39
      '        when 4 then '#39'QUINTA-FEIRA'#39
      '        when 5 then '#39'SEXTA-FEIRA'#39
      '        when 6 then '#39'S'#193'BADO'#39
      '    end as grm_dia_semana,'
      '    grm.*,'
      '    c.cli_rsocial_nome,'
      '    gr.grr_descricao'
      'FROM tb_grade_radio_montagem grm'
      'LEFT JOIN tb_grade_radio gr'
      '       ON (gr.grr_empresa = grm.grm_empresa)'
      '      AND (gr.grr_id = grm.grm_id_programa)'
      'LEFT JOIN tb_cliente c'
      '       ON (c.cli_empresa = grm.grm_empresa)'
      '      AND (c.cli_id = grm.grm_cliente)'
      'WHERE'
      '      grm.grm_empresa = :grm_empresa'
      '  AND grm.grm_id = :grm_id'
      'ORDER BY'
      '    grm.grm_data_exec,'
      '    grm.grm_hora_exec')
    Left = 80
    Top = 112
    ParamData = <
      item
        Name = 'GRM_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
      end
      item
        Name = 'GRM_ID'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryLISTA_INCURSAO_RADIOGRM_TIPO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'GRM_TIPO'
      Origin = 'GRM_TIPO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 6
    end
    object fdqryLISTA_INCURSAO_RADIOGRM_EMPRESA: TIntegerField
      FieldName = 'GRM_EMPRESA'
      Origin = 'GRM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_INCURSAO_RADIOGRM_ID: TIntegerField
      FieldName = 'GRM_ID'
      Origin = 'GRM_ID'
      Required = True
    end
    object fdqryLISTA_INCURSAO_RADIOGRM_ID_PROGRAMA: TIntegerField
      FieldName = 'GRM_ID_PROGRAMA'
      Origin = 'GRM_ID_PROGRAMA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_INCURSAO_RADIOGRM_INTERVALO: TIntegerField
      FieldName = 'GRM_INTERVALO'
      Origin = 'GRM_INTERVALO'
    end
    object fdqryLISTA_INCURSAO_RADIOGRM_DIAS: TIntegerField
      FieldName = 'GRM_DIAS'
      Origin = 'GRM_DIAS'
    end
    object fdqryLISTA_INCURSAO_RADIOGRM_DT_MONTAGEM: TSQLTimeStampField
      FieldName = 'GRM_DT_MONTAGEM'
      Origin = 'GRM_DT_MONTAGEM'
    end
    object fdqryLISTA_INCURSAO_RADIOGRM_USUARIO: TIntegerField
      FieldName = 'GRM_USUARIO'
      Origin = 'GRM_USUARIO'
    end
    object fdqryLISTA_INCURSAO_RADIOGRM_CLIENTE: TIntegerField
      FieldName = 'GRM_CLIENTE'
      Origin = 'GRM_CLIENTE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_INCURSAO_RADIOGRM_TIPO_1: TStringField
      FieldName = 'GRM_TIPO_1'
      Origin = 'GRM_TIPO'
      Size = 10
    end
    object fdqryLISTA_INCURSAO_RADIOGRM_JINGLE: TIntegerField
      FieldName = 'GRM_JINGLE'
      Origin = 'GRM_JINGLE'
    end
    object fdqryLISTA_INCURSAO_RADIOGRM_DATA_EXEC: TDateField
      FieldName = 'GRM_DATA_EXEC'
      Origin = 'GRM_DATA_EXEC'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_INCURSAO_RADIOGRM_HORA_EXEC: TTimeField
      FieldName = 'GRM_HORA_EXEC'
      Origin = 'GRM_HORA_EXEC'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_INCURSAO_RADIOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_INCURSAO_RADIOGRR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'GRR_DESCRICAO'
      Origin = 'GRR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_INCURSAO_RADIOGRM_DIA_SEMANA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dia da Semana'
      FieldName = 'GRM_DIA_SEMANA'
      Origin = 'GRM_DIA_SEMANA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 13
    end
  end
  object dsLISTA_INCURSAO_RADIO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_INCURSAO_RADIO
    Left = 80
    Top = 172
  end
end
