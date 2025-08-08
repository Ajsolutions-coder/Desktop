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
      '    tb_colaborador_ocorrencia.coc_colaborador,'
      '    tb_colaborador_ocorrencia.coc_dt_emissao,'
      '    tb_colaborador_ocorrencia.coc_valor,'
      '    tb_colaborador_ocorrencia.coc_observacao,'
      '    tb_colaborador_ocorrencia.coc_status,'
      '    tb_colaborador_ocorrencia.coc_usuario,'
      '    tb_colaborador_ocorrencia.coc_tipo,'
      '    tb_colaborador_ocorrencia.coc_ocorrencia,'
      '    tb_colaborador.col_nome,'
      '    tb_usuario.usu_nome,'
      '    tb_ocorrencia.oco_descricao'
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
      '      (tb_colaborador_ocorrencia.coc_empresa = :pcoc_empresa)'
      '   )'
      'order by tb_colaborador_ocorrencia.coc_id desc')
    Left = 80
    Top = 104
    ParamData = <
      item
        Name = 'PCOC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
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
    object fdqryLISTA_COL_OCORCOC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'COC_DT_EMISSAO'
      Origin = 'COC_DT_EMISSAO'
    end
    object fdqryLISTA_COL_OCORCOC_VALOR: TBCDField
      DisplayLabel = 'Valor R$'
      FieldName = 'COC_VALOR'
      Origin = 'COC_VALOR'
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
    object fdqryLISTA_COL_OCORCOL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Colaborador'
      FieldName = 'COL_NOME'
      Origin = 'COL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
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
    object fdqryLISTA_COL_OCOROCO_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Ocorr'#234'ncia'
      FieldName = 'OCO_DESCRICAO'
      Origin = 'OCO_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryTB_COL_OCOR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsColaboradorOcorrencia
    SQL.Strings = (
      'select '
      '    tb_colaborador_ocorrencia.coc_empresa,'
      '    tb_colaborador_ocorrencia.coc_id,'
      '    tb_colaborador_ocorrencia.coc_colaborador,'
      '    tb_colaborador_ocorrencia.coc_dt_emissao,'
      '    tb_colaborador_ocorrencia.coc_valor,'
      '    tb_colaborador_ocorrencia.coc_observacao,'
      '    tb_colaborador_ocorrencia.coc_status,'
      '    tb_colaborador_ocorrencia.coc_usuario,'
      '    tb_colaborador_ocorrencia.coc_tipo,'
      '    tb_colaborador_ocorrencia.coc_ocorrencia'
      'from tb_colaborador_ocorrencia'
      'where '
      '   ('
      '      (tb_colaborador_ocorrencia.coc_empresa = :pcoc_empresa)'
      '    and'
      '      (tb_colaborador_ocorrencia.coc_id = :pcoc_id)'
      '   )')
    Left = 224
    Top = 104
    ParamData = <
      item
        Name = 'PCOC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PCOC_ID'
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
