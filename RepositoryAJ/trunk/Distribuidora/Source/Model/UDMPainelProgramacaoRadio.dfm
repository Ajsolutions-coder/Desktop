object DMPainelProgramacaoRadio: TDMPainelProgramacaoRadio
  Height = 480
  Width = 640
  object fdtrnsPainelProgramacao: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 88
    Top = 24
  end
  object fdqryLISTA_PAINEL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPainelProgramacao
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
    Left = 104
    Top = 112
    ParamData = <
      item
        Name = 'GRR_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_PAINELGRR_EMPRESA: TIntegerField
      FieldName = 'GRR_EMPRESA'
      Origin = 'GRR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PAINELGRR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'GRR_ID'
      Origin = 'GRR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PAINELGRR_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'GRR_DESCRICAO'
      Origin = 'GRR_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PAINELGRR_HOR_INI: TTimeField
      DisplayLabel = 'Hora In'#237'cio'
      FieldName = 'GRR_HOR_INI'
      Origin = 'GRR_HOR_INI'
    end
    object fdqryLISTA_PAINELGRR_HOR_FIN: TTimeField
      DisplayLabel = 'Hora Fim'
      FieldName = 'GRR_HOR_FIN'
      Origin = 'GRR_HOR_FIN'
    end
    object fdqryLISTA_PAINELGRR_RESPONSAVEL: TIntegerField
      DisplayLabel = 'Respons'#225'vel'
      FieldName = 'GRR_RESPONSAVEL'
      Origin = 'GRR_RESPONSAVEL'
    end
    object fdqryLISTA_PAINELGRR_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'GRR_STATUS'
      Origin = 'GRR_STATUS'
      Size = 1
    end
    object fdqryLISTA_PAINELGRR_SEGUNDA_FEIRA: TIntegerField
      DisplayLabel = 'Segunda-Feira'
      FieldName = 'GRR_SEGUNDA_FEIRA'
      Origin = 'GRR_SEGUNDA_FEIRA'
    end
    object fdqryLISTA_PAINELGRR_TERCA_FEIRA: TIntegerField
      DisplayLabel = 'Ter'#231'a-Feira'
      FieldName = 'GRR_TERCA_FEIRA'
      Origin = 'GRR_TERCA_FEIRA'
    end
    object fdqryLISTA_PAINELGRR_QUARTA_FEIRA: TIntegerField
      DisplayLabel = 'Quarta-Feira'
      FieldName = 'GRR_QUARTA_FEIRA'
      Origin = 'GRR_QUARTA_FEIRA'
    end
    object fdqryLISTA_PAINELGRR_QUINTA_FEIRA: TIntegerField
      DisplayLabel = 'Quinta-Feira'
      FieldName = 'GRR_QUINTA_FEIRA'
      Origin = 'GRR_QUINTA_FEIRA'
    end
    object fdqryLISTA_PAINELGRR_SEXTA_FEIRA: TIntegerField
      DisplayLabel = 'Sexta-Feira'
      FieldName = 'GRR_SEXTA_FEIRA'
      Origin = 'GRR_SEXTA_FEIRA'
    end
    object fdqryLISTA_PAINELGRR_SABADO: TIntegerField
      DisplayLabel = 'S'#225'bado'
      FieldName = 'GRR_SABADO'
      Origin = 'GRR_SABADO'
    end
    object fdqryLISTA_PAINELGRR_DOMINGO: TIntegerField
      DisplayLabel = 'Domingo'
      FieldName = 'GRR_DOMINGO'
      Origin = 'GRR_DOMINGO'
    end
    object fdqryLISTA_PAINELCOL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome do Apresentador'
      FieldName = 'COL_NOME'
      Origin = 'COL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_PAINEL: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PAINEL
    Left = 104
    Top = 172
  end
  object dsLISTA_GRADE: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_GRADE
    Left = 296
    Top = 180
  end
  object fdqryLISTA_GRADE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPainelProgramacao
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
    Left = 296
    Top = 120
    ParamData = <
      item
        Name = 'GRR_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end>
    object IntegerField1: TIntegerField
      FieldName = 'GRR_EMPRESA'
      Origin = 'GRR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object IntegerField2: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'GRR_ID'
      Origin = 'GRR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object StringField1: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'GRR_DESCRICAO'
      Origin = 'GRR_DESCRICAO'
      Size = 100
    end
    object TimeField1: TTimeField
      DisplayLabel = 'Hora In'#237'cio'
      FieldName = 'GRR_HOR_INI'
      Origin = 'GRR_HOR_INI'
    end
    object TimeField2: TTimeField
      DisplayLabel = 'Hora Fim'
      FieldName = 'GRR_HOR_FIN'
      Origin = 'GRR_HOR_FIN'
    end
    object IntegerField3: TIntegerField
      DisplayLabel = 'Respons'#225'vel'
      FieldName = 'GRR_RESPONSAVEL'
      Origin = 'GRR_RESPONSAVEL'
    end
    object StringField2: TStringField
      DisplayLabel = 'Status'
      FieldName = 'GRR_STATUS'
      Origin = 'GRR_STATUS'
      Size = 1
    end
    object IntegerField4: TIntegerField
      DisplayLabel = 'Segunda-Feira'
      FieldName = 'GRR_SEGUNDA_FEIRA'
      Origin = 'GRR_SEGUNDA_FEIRA'
    end
    object IntegerField5: TIntegerField
      DisplayLabel = 'Ter'#231'a-Feira'
      FieldName = 'GRR_TERCA_FEIRA'
      Origin = 'GRR_TERCA_FEIRA'
    end
    object IntegerField6: TIntegerField
      DisplayLabel = 'Quarta-Feira'
      FieldName = 'GRR_QUARTA_FEIRA'
      Origin = 'GRR_QUARTA_FEIRA'
    end
    object IntegerField7: TIntegerField
      DisplayLabel = 'Quinta-Feira'
      FieldName = 'GRR_QUINTA_FEIRA'
      Origin = 'GRR_QUINTA_FEIRA'
    end
    object IntegerField8: TIntegerField
      DisplayLabel = 'Sexta-Feira'
      FieldName = 'GRR_SEXTA_FEIRA'
      Origin = 'GRR_SEXTA_FEIRA'
    end
    object IntegerField9: TIntegerField
      DisplayLabel = 'S'#225'bado'
      FieldName = 'GRR_SABADO'
      Origin = 'GRR_SABADO'
    end
    object IntegerField10: TIntegerField
      DisplayLabel = 'Domingo'
      FieldName = 'GRR_DOMINGO'
      Origin = 'GRR_DOMINGO'
    end
    object StringField3: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome do Apresentador'
      FieldName = 'COL_NOME'
      Origin = 'COL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
end
