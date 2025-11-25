object DMColaboradorOcorrencia: TDMColaboradorOcorrencia
  OldCreateOrder = False
  Height = 411
  Width = 658
  object fdtrnsColaboradorOcorrencia: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 24
  end
  object fdqryLISTA_COL_OCOR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsColaboradorOcorrencia
    SQL.Strings = (
      'select '
      '    tb_colaborador_ocorrencia.coc_empresa,'
      '    tb_colaborador_ocorrencia.coc_id,'
      '    tb_colaborador_ocorrencia.coc_descricao,'
      '    tb_colaborador_ocorrencia.coc_colaborador,'
      '    tb_colaborador_ocorrencia.coc_dt_emissao,'
      '    tb_colaborador_ocorrencia.coc_fator,'
      '    tb_colaborador_ocorrencia.coc_valor,'
      '    tb_colaborador_ocorrencia.coc_observacao,'
      '    tb_colaborador_ocorrencia.coc_status,'
      '    tb_colaborador_ocorrencia.coc_usuario,'
      '    tb_colaborador_ocorrencia.coc_tipo,'
      '    tb_colaborador_ocorrencia.coc_ocorrencia,'
      '    tb_colaborador_ocorrencia.coc_janeiro,'
      '    tb_colaborador_ocorrencia.coc_fevereiro,'
      '    tb_colaborador_ocorrencia.coc_marco,'
      '    tb_colaborador_ocorrencia.coc_abril,'
      '    tb_colaborador_ocorrencia.coc_maio,'
      '    tb_colaborador_ocorrencia.coc_junho,'
      '    tb_colaborador_ocorrencia.coc_julho,'
      '    tb_colaborador_ocorrencia.coc_agosto,'
      '    tb_colaborador_ocorrencia.coc_setembro,'
      '    tb_colaborador_ocorrencia.coc_outubro,'
      '    tb_colaborador_ocorrencia.coc_novembro,'
      '    tb_colaborador_ocorrencia.coc_dezembro,'
      '    tb_colaborador_ocorrencia.coc_repetir_anual,'
      '    tb_colaborador.col_nome,'
      '    tb_usuario.usu_nome'
      'from tb_colaborador_ocorrencia'
      
        '   left outer join tb_colaborador on (tb_colaborador_ocorrencia.' +
        'coc_empresa = tb_colaborador.col_empresa) and (tb_colaborador_oc' +
        'orrencia.coc_colaborador = tb_colaborador.col_id)'
      
        '   left outer join tb_ocorrencia on (tb_colaborador_ocorrencia.c' +
        'oc_empresa = tb_ocorrencia.oco_empresa) and (tb_colaborador_ocor' +
        'rencia.coc_ocorrencia = tb_ocorrencia.oco_id)'
      
        '   left outer join tb_usuario on (tb_colaborador_ocorrencia.coc_' +
        'usuario = tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_colaborador_ocorrencia.coc_empresa = :coc_empresa)'
      '     and '
      '      (tb_colaborador_ocorrencia.coc_status = '#39'A'#39')'
      '   )'
      'order by tb_colaborador_ocorrencia.coc_id desc')
    Left = 80
    Top = 104
    ParamData = <
      item
        Name = 'COC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_COL_OCORCOC_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'COC_EMPRESA'
      Origin = 'COC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_COL_OCORCOC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'COC_ID'
      Origin = 'COC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_COL_OCORCOC_COLABORADOR: TIntegerField
      DisplayLabel = 'Colaborador'
      FieldName = 'COC_COLABORADOR'
      Origin = 'COC_COLABORADOR'
    end
    object fdqryLISTA_COL_OCORCOL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Colaborador'
      FieldName = 'COL_NOME'
      Origin = 'COL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_COL_OCORCOC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'COC_DT_EMISSAO'
      Origin = 'COC_DT_EMISSAO'
    end
    object fdqryLISTA_COL_OCORCOC_VALOR: TBCDField
      DisplayLabel = 'Valor '
      FieldName = 'COC_VALOR'
      Origin = 'COC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_COL_OCORCOC_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'COC_OBSERVACAO'
      Origin = 'COC_OBSERVACAO'
    end
    object fdqryLISTA_COL_OCORCOC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'COC_STATUS'
      Origin = 'COC_STATUS'
      Size = 1
    end
    object fdqryLISTA_COL_OCORCOC_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'COC_USUARIO'
      Origin = 'COC_USUARIO'
    end
    object fdqryLISTA_COL_OCORUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_COL_OCORCOC_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'COC_TIPO'
      Origin = 'COC_TIPO'
      Size = 1
    end
    object fdqryLISTA_COL_OCORCOC_OCORRENCIA: TIntegerField
      DisplayLabel = 'Ocorr'#234'ncia'
      FieldName = 'COC_OCORRENCIA'
      Origin = 'COC_OCORRENCIA'
    end
    object fdqryLISTA_COL_OCORCOC_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'COC_DESCRICAO'
      Origin = 'COC_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_COL_OCORCOC_FATOR: TStringField
      DisplayLabel = 'Fator'
      FieldName = 'COC_FATOR'
      Origin = 'COC_FATOR'
      Size = 10
    end
    object fdqryLISTA_COL_OCORCOC_JANEIRO: TStringField
      DisplayLabel = 'Janeiro'
      FieldName = 'COC_JANEIRO'
      Origin = 'COC_JANEIRO'
      Size = 1
    end
    object fdqryLISTA_COL_OCORCOC_FEVEREIRO: TStringField
      DisplayLabel = 'Fevereiro'
      FieldName = 'COC_FEVEREIRO'
      Origin = 'COC_FEVEREIRO'
      Size = 1
    end
    object fdqryLISTA_COL_OCORCOC_MARCO: TStringField
      DisplayLabel = 'Mar'#231'o'
      FieldName = 'COC_MARCO'
      Origin = 'COC_MARCO'
      Size = 1
    end
    object fdqryLISTA_COL_OCORCOC_ABRIL: TStringField
      DisplayLabel = 'Abril'
      FieldName = 'COC_ABRIL'
      Origin = 'COC_ABRIL'
      Size = 1
    end
    object fdqryLISTA_COL_OCORCOC_MAIO: TStringField
      DisplayLabel = 'Maio'
      FieldName = 'COC_MAIO'
      Origin = 'COC_MAIO'
      Size = 1
    end
    object fdqryLISTA_COL_OCORCOC_JUNHO: TStringField
      DisplayLabel = 'Junho'
      FieldName = 'COC_JUNHO'
      Origin = 'COC_JUNHO'
      Size = 1
    end
    object fdqryLISTA_COL_OCORCOC_JULHO: TStringField
      DisplayLabel = 'Julho'
      FieldName = 'COC_JULHO'
      Origin = 'COC_JULHO'
      Size = 1
    end
    object fdqryLISTA_COL_OCORCOC_AGOSTO: TStringField
      DisplayLabel = 'Agosto'
      FieldName = 'COC_AGOSTO'
      Origin = 'COC_AGOSTO'
      Size = 1
    end
    object fdqryLISTA_COL_OCORCOC_SETEMBRO: TStringField
      DisplayLabel = 'Setembro'
      FieldName = 'COC_SETEMBRO'
      Origin = 'COC_SETEMBRO'
      Size = 1
    end
    object fdqryLISTA_COL_OCORCOC_OUTUBRO: TStringField
      DisplayLabel = 'Outubro'
      FieldName = 'COC_OUTUBRO'
      Origin = 'COC_OUTUBRO'
      Size = 1
    end
    object fdqryLISTA_COL_OCORCOC_NOVEMBRO: TStringField
      DisplayLabel = 'Novembro'
      FieldName = 'COC_NOVEMBRO'
      Origin = 'COC_NOVEMBRO'
      Size = 1
    end
    object fdqryLISTA_COL_OCORCOC_DEZEMBRO: TStringField
      DisplayLabel = 'Dezembro'
      FieldName = 'COC_DEZEMBRO'
      Origin = 'COC_DEZEMBRO'
      Size = 1
    end
    object fdqryLISTA_COL_OCORCOC_REPETIR_ANUAL: TStringField
      DisplayLabel = 'Repetir Anualmente'
      FieldName = 'COC_REPETIR_ANUAL'
      Origin = 'COC_REPETIR_ANUAL'
      Size = 1
    end
  end
  object fdqryTB_COL_OCOR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsColaboradorOcorrencia
    SQL.Strings = (
      'select '
      '    tb_colaborador_ocorrencia.coc_empresa,'
      '    tb_colaborador_ocorrencia.coc_id,'
      '    tb_colaborador_ocorrencia.coc_descricao,'
      '    tb_colaborador_ocorrencia.coc_colaborador,'
      '    tb_colaborador_ocorrencia.coc_dt_emissao,'
      '    tb_colaborador_ocorrencia.coc_fator,'
      '    tb_colaborador_ocorrencia.coc_valor,'
      '    tb_colaborador_ocorrencia.coc_observacao,'
      '    tb_colaborador_ocorrencia.coc_status,'
      '    tb_colaborador_ocorrencia.coc_usuario,'
      '    tb_colaborador_ocorrencia.coc_tipo,'
      '    tb_colaborador_ocorrencia.coc_ocorrencia,'
      '    tb_colaborador_ocorrencia.coc_janeiro,'
      '    tb_colaborador_ocorrencia.coc_fevereiro,'
      '    tb_colaborador_ocorrencia.coc_marco,'
      '    tb_colaborador_ocorrencia.coc_abril,'
      '    tb_colaborador_ocorrencia.coc_maio,'
      '    tb_colaborador_ocorrencia.coc_junho,'
      '    tb_colaborador_ocorrencia.coc_julho,'
      '    tb_colaborador_ocorrencia.coc_agosto,'
      '    tb_colaborador_ocorrencia.coc_setembro,'
      '    tb_colaborador_ocorrencia.coc_outubro,'
      '    tb_colaborador_ocorrencia.coc_novembro,'
      '    tb_colaborador_ocorrencia.coc_dezembro,'
      '    tb_colaborador_ocorrencia.coc_repetir_anual'
      'from tb_colaborador_ocorrencia'
      'where '
      '   ('
      '      (tb_colaborador_ocorrencia.coc_empresa = :coc_empresa)'
      '    and'
      '      (tb_colaborador_ocorrencia.coc_id = :coc_id)'
      '   )')
    Left = 224
    Top = 104
    ParamData = <
      item
        Name = 'COC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'COC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_COL_OCORCOC_EMPRESA: TIntegerField
      FieldName = 'COC_EMPRESA'
      Origin = 'COC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_COL_OCORCOC_ID: TIntegerField
      FieldName = 'COC_ID'
      Origin = 'COC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_COL_OCORCOC_COLABORADOR: TIntegerField
      FieldName = 'COC_COLABORADOR'
      Origin = 'COC_COLABORADOR'
    end
    object fdqryTB_COL_OCORCOC_DT_EMISSAO: TDateField
      FieldName = 'COC_DT_EMISSAO'
      Origin = 'COC_DT_EMISSAO'
    end
    object fdqryTB_COL_OCORCOC_VALOR: TBCDField
      FieldName = 'COC_VALOR'
      Origin = 'COC_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_COL_OCORCOC_OBSERVACAO: TBlobField
      FieldName = 'COC_OBSERVACAO'
      Origin = 'COC_OBSERVACAO'
    end
    object fdqryTB_COL_OCORCOC_STATUS: TStringField
      FieldName = 'COC_STATUS'
      Origin = 'COC_STATUS'
      Size = 1
    end
    object fdqryTB_COL_OCORCOC_USUARIO: TIntegerField
      FieldName = 'COC_USUARIO'
      Origin = 'COC_USUARIO'
    end
    object fdqryTB_COL_OCORCOC_TIPO: TStringField
      FieldName = 'COC_TIPO'
      Origin = 'COC_TIPO'
      Size = 1
    end
    object fdqryTB_COL_OCORCOC_OCORRENCIA: TIntegerField
      FieldName = 'COC_OCORRENCIA'
      Origin = 'COC_OCORRENCIA'
    end
    object fdqryTB_COL_OCORCOC_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'COC_DESCRICAO'
      Origin = 'COC_DESCRICAO'
      Size = 100
    end
    object fdqryTB_COL_OCORCOC_FATOR: TStringField
      DisplayLabel = 'Fator'
      FieldName = 'COC_FATOR'
      Origin = 'COC_FATOR'
      Size = 10
    end
    object fdqryTB_COL_OCORCOC_JANEIRO: TStringField
      DisplayLabel = 'Janeiro'
      FieldName = 'COC_JANEIRO'
      Origin = 'COC_JANEIRO'
      Size = 1
    end
    object fdqryTB_COL_OCORCOC_FEVEREIRO: TStringField
      DisplayLabel = 'Fevereiro'
      FieldName = 'COC_FEVEREIRO'
      Origin = 'COC_FEVEREIRO'
      Size = 1
    end
    object fdqryTB_COL_OCORCOC_MARCO: TStringField
      DisplayLabel = 'Mar'#231'o'
      FieldName = 'COC_MARCO'
      Origin = 'COC_MARCO'
      Size = 1
    end
    object fdqryTB_COL_OCORCOC_ABRIL: TStringField
      DisplayLabel = 'Abril'
      FieldName = 'COC_ABRIL'
      Origin = 'COC_ABRIL'
      Size = 1
    end
    object fdqryTB_COL_OCORCOC_MAIO: TStringField
      FieldName = 'COC_MAIO'
      Origin = 'COC_MAIO'
      Size = 1
    end
    object fdqryTB_COL_OCORCOC_JUNHO: TStringField
      FieldName = 'COC_JUNHO'
      Origin = 'COC_JUNHO'
      Size = 1
    end
    object fdqryTB_COL_OCORCOC_JULHO: TStringField
      FieldName = 'COC_JULHO'
      Origin = 'COC_JULHO'
      Size = 1
    end
    object fdqryTB_COL_OCORCOC_AGOSTO: TStringField
      FieldName = 'COC_AGOSTO'
      Origin = 'COC_AGOSTO'
      Size = 1
    end
    object fdqryTB_COL_OCORCOC_SETEMBRO: TStringField
      FieldName = 'COC_SETEMBRO'
      Origin = 'COC_SETEMBRO'
      Size = 1
    end
    object fdqryTB_COL_OCORCOC_OUTUBRO: TStringField
      FieldName = 'COC_OUTUBRO'
      Origin = 'COC_OUTUBRO'
      Size = 1
    end
    object fdqryTB_COL_OCORCOC_NOVEMBRO: TStringField
      FieldName = 'COC_NOVEMBRO'
      Origin = 'COC_NOVEMBRO'
      Size = 1
    end
    object fdqryTB_COL_OCORCOC_DEZEMBRO: TStringField
      FieldName = 'COC_DEZEMBRO'
      Origin = 'COC_DEZEMBRO'
      Size = 1
    end
    object fdqryTB_COL_OCORCOC_REPETIR_ANUAL: TStringField
      FieldName = 'COC_REPETIR_ANUAL'
      Origin = 'COC_REPETIR_ANUAL'
      Size = 1
    end
  end
  object dsLISTA_COL_OCOR: TDataSource
    DataSet = fdqryLISTA_COL_OCOR
    Left = 80
    Top = 168
  end
  object dsTB_COL_OCOR: TDataSource
    DataSet = fdqryTB_COL_OCOR
    Left = 224
    Top = 168
  end
end
