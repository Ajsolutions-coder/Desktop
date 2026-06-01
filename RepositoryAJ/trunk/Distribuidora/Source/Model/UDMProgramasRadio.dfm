object DMProgramasRadio: TDMProgramasRadio
  Height = 480
  Width = 640
  object fdtrnsProgamasRadio: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 88
    Top = 24
  end
  object fdqryLISTA_PROGRAMAS_RADIO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProgamasRadio
    SQL.Strings = (
      'SELECT'
      '    gr.*,'
      '    c.col_nome'
      'FROM'
      '    tb_grade_radio gr'
      'LEFT OUTER JOIN'
      '    tb_colaborador c ON (c.col_empresa = gr.grr_empresa)'
      '                      AND (c.col_id = gr.grr_responsavel)'
      'WHERE'
      '    gr.grr_empresa = :grr_empresa')
    Left = 80
    Top = 112
    ParamData = <
      item
        Name = 'GRR_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_PROGRAMAS_RADIOGRR_EMPRESA: TIntegerField
      FieldName = 'GRR_EMPRESA'
      Origin = 'GRR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PROGRAMAS_RADIOGRR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'GRR_ID'
      Origin = 'GRR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PROGRAMAS_RADIOGRR_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'GRR_DESCRICAO'
      Origin = 'GRR_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PROGRAMAS_RADIOGRR_HOR_INI: TTimeField
      DisplayLabel = 'Hora In'#237'cio'
      FieldName = 'GRR_HOR_INI'
      Origin = 'GRR_HOR_INI'
    end
    object fdqryLISTA_PROGRAMAS_RADIOGRR_HOR_FIN: TTimeField
      DisplayLabel = 'Hora Fim'
      FieldName = 'GRR_HOR_FIN'
      Origin = 'GRR_HOR_FIN'
    end
    object fdqryLISTA_PROGRAMAS_RADIOGRR_RESPONSAVEL: TIntegerField
      DisplayLabel = 'Respons'#225'vel'
      FieldName = 'GRR_RESPONSAVEL'
      Origin = 'GRR_RESPONSAVEL'
    end
    object fdqryLISTA_PROGRAMAS_RADIOGRR_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'GRR_STATUS'
      Origin = 'GRR_STATUS'
      Size = 1
    end
    object fdqryLISTA_PROGRAMAS_RADIOGRR_SEGUNDA_FEIRA: TIntegerField
      DisplayLabel = 'Segunda-Feira'
      FieldName = 'GRR_SEGUNDA_FEIRA'
      Origin = 'GRR_SEGUNDA_FEIRA'
    end
    object fdqryLISTA_PROGRAMAS_RADIOGRR_TERCA_FEIRA: TIntegerField
      DisplayLabel = 'Ter'#231'a-Feira'
      FieldName = 'GRR_TERCA_FEIRA'
      Origin = 'GRR_TERCA_FEIRA'
    end
    object fdqryLISTA_PROGRAMAS_RADIOGRR_QUARTA_FEIRA: TIntegerField
      DisplayLabel = 'Quarta-Feira'
      FieldName = 'GRR_QUARTA_FEIRA'
      Origin = 'GRR_QUARTA_FEIRA'
    end
    object fdqryLISTA_PROGRAMAS_RADIOGRR_QUINTA_FEIRA: TIntegerField
      DisplayLabel = 'Quinta-Feira'
      FieldName = 'GRR_QUINTA_FEIRA'
      Origin = 'GRR_QUINTA_FEIRA'
    end
    object fdqryLISTA_PROGRAMAS_RADIOGRR_SEXTA_FEIRA: TIntegerField
      DisplayLabel = 'Sexta-Feira'
      FieldName = 'GRR_SEXTA_FEIRA'
      Origin = 'GRR_SEXTA_FEIRA'
    end
    object fdqryLISTA_PROGRAMAS_RADIOGRR_SABADO: TIntegerField
      DisplayLabel = 'S'#225'bado'
      FieldName = 'GRR_SABADO'
      Origin = 'GRR_SABADO'
    end
    object fdqryLISTA_PROGRAMAS_RADIOGRR_DOMINGO: TIntegerField
      DisplayLabel = 'Domingo'
      FieldName = 'GRR_DOMINGO'
      Origin = 'GRR_DOMINGO'
    end
    object fdqryLISTA_PROGRAMAS_RADIOCOL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome do Apresentador'
      FieldName = 'COL_NOME'
      Origin = 'COL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryTB_PROGRAMAS_RADIO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProgamasRadio
    SQL.Strings = (
      'select *'
      'from tb_grade_radio'
      'where '
      '   ('
      '      (tb_grade_radio.grr_empresa = :grr_empresa)'
      '   and '
      '      (tb_grade_radio.grr_id = :grr_id)'
      '   )')
    Left = 272
    Top = 112
    ParamData = <
      item
        Name = 'GRR_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
      end
      item
        Name = 'GRR_ID'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryTB_PROGRAMAS_RADIOGRR_EMPRESA: TIntegerField
      FieldName = 'GRR_EMPRESA'
      Origin = 'GRR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PROGRAMAS_RADIOGRR_ID: TIntegerField
      FieldName = 'GRR_ID'
      Origin = 'GRR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PROGRAMAS_RADIOGRR_DESCRICAO: TStringField
      FieldName = 'GRR_DESCRICAO'
      Origin = 'GRR_DESCRICAO'
      Size = 100
    end
    object fdqryTB_PROGRAMAS_RADIOGRR_HOR_INI: TTimeField
      FieldName = 'GRR_HOR_INI'
      Origin = 'GRR_HOR_INI'
    end
    object fdqryTB_PROGRAMAS_RADIOGRR_HOR_FIN: TTimeField
      FieldName = 'GRR_HOR_FIN'
      Origin = 'GRR_HOR_FIN'
    end
    object fdqryTB_PROGRAMAS_RADIOGRR_RESPONSAVEL: TIntegerField
      FieldName = 'GRR_RESPONSAVEL'
      Origin = 'GRR_RESPONSAVEL'
    end
    object fdqryTB_PROGRAMAS_RADIOGRR_LOGOMARCA: TBlobField
      FieldName = 'GRR_LOGOMARCA'
      Origin = 'GRR_LOGOMARCA'
    end
    object fdqryTB_PROGRAMAS_RADIOGRR_STATUS: TStringField
      FieldName = 'GRR_STATUS'
      Origin = 'GRR_STATUS'
      Size = 1
    end
    object fdqryTB_PROGRAMAS_RADIOGRR_SEGUNDA_FEIRA: TIntegerField
      FieldName = 'GRR_SEGUNDA_FEIRA'
      Origin = 'GRR_SEGUNDA_FEIRA'
    end
    object fdqryTB_PROGRAMAS_RADIOGRR_TERCA_FEIRA: TIntegerField
      FieldName = 'GRR_TERCA_FEIRA'
      Origin = 'GRR_TERCA_FEIRA'
    end
    object fdqryTB_PROGRAMAS_RADIOGRR_QUARTA_FEIRA: TIntegerField
      FieldName = 'GRR_QUARTA_FEIRA'
      Origin = 'GRR_QUARTA_FEIRA'
    end
    object fdqryTB_PROGRAMAS_RADIOGRR_QUINTA_FEIRA: TIntegerField
      FieldName = 'GRR_QUINTA_FEIRA'
      Origin = 'GRR_QUINTA_FEIRA'
    end
    object fdqryTB_PROGRAMAS_RADIOGRR_SEXTA_FEIRA: TIntegerField
      FieldName = 'GRR_SEXTA_FEIRA'
      Origin = 'GRR_SEXTA_FEIRA'
    end
    object fdqryTB_PROGRAMAS_RADIOGRR_SABADO: TIntegerField
      FieldName = 'GRR_SABADO'
      Origin = 'GRR_SABADO'
    end
    object fdqryTB_PROGRAMAS_RADIOGRR_DOMINGO: TIntegerField
      FieldName = 'GRR_DOMINGO'
      Origin = 'GRR_DOMINGO'
    end
  end
  object dsLISTA_PROGRAMAS_RADIO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PROGRAMAS_RADIO
    Left = 80
    Top = 172
  end
  object dsTB_PROGRAMAS_GRADE: TDataSource
    DataSet = fdqryTB_PROGRAMAS_RADIO
    Left = 272
    Top = 176
  end
  object fdqryPESQUISA_PROGRAMAS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProgamasRadio
    SQL.Strings = (
      'select '
      '    tb_grade_radio.grr_id,'
      '    tb_grade_radio.grr_descricao,'
      '    tb_grade_radio.grr_hor_ini,'
      '    tb_grade_radio.grr_hor_fin,'
      '    tb_grade_radio.grr_responsavel'
      'from tb_grade_radio'
      'where '
      '   ('
      '      (tb_grade_radio.grr_empresa = :grr_empresa)'
      '   and'
      '      (tb_grade_radio.grr_status = '#39'A'#39' )'
      '   )'
      'order by tb_grade_radio.grr_hor_ini, tb_grade_radio.grr_hor_fin')
    Left = 452
    Top = 115
    ParamData = <
      item
        Name = 'GRR_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryPESQUISA_PROGRAMASGRR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'GRR_ID'
      Origin = 'GRR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_PROGRAMASGRR_DESCRICAO: TStringField
      DisplayLabel = 'Nome Programa'
      FieldName = 'GRR_DESCRICAO'
      Origin = 'GRR_DESCRICAO'
      Size = 100
    end
    object fdqryPESQUISA_PROGRAMASGRR_HOR_INI: TTimeField
      DisplayLabel = 'Inicio'
      FieldName = 'GRR_HOR_INI'
      Origin = 'GRR_HOR_INI'
    end
    object fdqryPESQUISA_PROGRAMASGRR_HOR_FIN: TTimeField
      DisplayLabel = 'Fim'
      FieldName = 'GRR_HOR_FIN'
      Origin = 'GRR_HOR_FIN'
    end
    object fdqryPESQUISA_PROGRAMASGRR_RESPONSAVEL: TIntegerField
      DisplayLabel = 'Apresentador'
      FieldName = 'GRR_RESPONSAVEL'
      Origin = 'GRR_RESPONSAVEL'
    end
  end
  object dsPESQUISA_PROGRAMAS: TDataSource
    DataSet = fdqryPESQUISA_PROGRAMAS
    Left = 452
    Top = 168
  end
end
