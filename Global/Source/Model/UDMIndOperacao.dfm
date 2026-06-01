object DMIndOperacao: TDMIndOperacao
  Height = 480
  Width = 640
  object fdtrnsIndOperacao: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 72
    Top = 40
  end
  object fdqryLISTA_IND_OPERACAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsIndOperacao
    SQL.Strings = (
      'select * from tb_ind_operacao'
      'order by tb_ind_operacao.ind_codigo')
    Left = 104
    Top = 160
    object fdqryLISTA_IND_OPERACAOIND_CODIGO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IND_CODIGO'
      Origin = 'IND_CODIGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 6
    end
    object fdqryLISTA_IND_OPERACAOIND_NOME: TStringField
      DisplayLabel = 'Nome Opera'#231#227'o'
      FieldName = 'IND_NOME'
      Origin = 'IND_NOME'
      Size = 1000
    end
    object fdqryLISTA_IND_OPERACAOIND_DISP_LEGAL: TStringField
      DisplayLabel = 'Disposi'#231#227'o Legal'
      FieldName = 'IND_DISP_LEGAL'
      Origin = 'IND_DISP_LEGAL'
      Size = 10
    end
    object fdqryLISTA_IND_OPERACAOIND_LOCAL_OPERACAO: TStringField
      DisplayLabel = 'Local Opera'#231#227'o'
      FieldName = 'IND_LOCAL_OPERACAO'
      Origin = 'IND_LOCAL_OPERACAO'
      Size = 1000
    end
    object fdqryLISTA_IND_OPERACAOIND_LOCAL_FORNEC: TStringField
      DisplayLabel = 'Local Fornecedor'
      FieldName = 'IND_LOCAL_FORNEC'
      Origin = 'IND_LOCAL_FORNEC'
      Size = 1000
    end
    object fdqryLISTA_IND_OPERACAOIND_CARACT_FORNEC: TStringField
      DisplayLabel = 'Caracter'#237'stica Fornecimento'
      FieldName = 'IND_CARACT_FORNEC'
      Origin = 'IND_CARACT_FORNEC'
      Size = 1000
    end
    object fdqryLISTA_IND_OPERACAOIND_DT_PUBLICACAO: TSQLTimeStampField
      DisplayLabel = 'Data Publica'#231#227'o'
      FieldName = 'IND_DT_PUBLICACAO'
      Origin = 'IND_DT_PUBLICACAO'
    end
    object fdqryLISTA_IND_OPERACAOIND_DT_INICIO: TSQLTimeStampField
      DisplayLabel = 'In'#237'cio '
      FieldName = 'IND_DT_INICIO'
      Origin = 'IND_DT_INICIO'
    end
    object fdqryLISTA_IND_OPERACAOIND_DT_FIM: TSQLTimeStampField
      DisplayLabel = 'Fim'
      FieldName = 'IND_DT_FIM'
      Origin = 'IND_DT_FIM'
    end
    object fdqryLISTA_IND_OPERACAOIND_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'IND_STATUS'
      Origin = 'IND_STATUS'
      Size = 1
    end
  end
  object dsLISTA_IND_OPERACAO: TDataSource
    DataSet = fdqryLISTA_IND_OPERACAO
    Left = 104
    Top = 216
  end
  object fdqryTB_IND_OPERACAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsIndOperacao
    SQL.Strings = (
      'select * from tb_ind_operacao'
      'where'
      '   tb_ind_operacao.ind_codigo = :ind_codigo')
    Left = 280
    Top = 160
    ParamData = <
      item
        Name = 'IND_CODIGO'
        DataType = ftString
        ParamType = ptInput
        Size = 6
        Value = Null
      end>
    object fdqryTB_IND_OPERACAOIND_CODIGO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IND_CODIGO'
      Origin = 'IND_CODIGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 6
    end
    object fdqryTB_IND_OPERACAOIND_NOME: TStringField
      DisplayLabel = 'Nome Opera'#231#227'o'
      FieldName = 'IND_NOME'
      Origin = 'IND_NOME'
      Size = 1000
    end
    object fdqryTB_IND_OPERACAOIND_DISP_LEGAL: TStringField
      DisplayLabel = 'Disposi'#231#227'o Legal'
      FieldName = 'IND_DISP_LEGAL'
      Origin = 'IND_DISP_LEGAL'
      Size = 10
    end
    object fdqryTB_IND_OPERACAOIND_LOCAL_OPERACAO: TStringField
      DisplayLabel = 'Local Opera'#231#227'o'
      FieldName = 'IND_LOCAL_OPERACAO'
      Origin = 'IND_LOCAL_OPERACAO'
      Size = 1000
    end
    object fdqryTB_IND_OPERACAOIND_LOCAL_FORNEC: TStringField
      DisplayLabel = 'Local Fornecedor'
      FieldName = 'IND_LOCAL_FORNEC'
      Origin = 'IND_LOCAL_FORNEC'
      Size = 1000
    end
    object fdqryTB_IND_OPERACAOIND_CARACT_FORNEC: TStringField
      DisplayLabel = 'Caracter'#237'stica Fornecimento'
      FieldName = 'IND_CARACT_FORNEC'
      Origin = 'IND_CARACT_FORNEC'
      Size = 1000
    end
    object fdqryTB_IND_OPERACAOIND_DT_PUBLICACAO: TSQLTimeStampField
      DisplayLabel = 'Data Publica'#231#227'o'
      FieldName = 'IND_DT_PUBLICACAO'
      Origin = 'IND_DT_PUBLICACAO'
    end
    object fdqryTB_IND_OPERACAOIND_DT_INICIO: TSQLTimeStampField
      DisplayLabel = 'In'#237'cio '
      FieldName = 'IND_DT_INICIO'
      Origin = 'IND_DT_INICIO'
    end
    object fdqryTB_IND_OPERACAOIND_DT_FIM: TSQLTimeStampField
      DisplayLabel = 'Fim'
      FieldName = 'IND_DT_FIM'
      Origin = 'IND_DT_FIM'
    end
    object fdqryTB_IND_OPERACAOIND_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'IND_STATUS'
      Origin = 'IND_STATUS'
      Size = 1
    end
  end
  object dsTB_IND_OPERACAO: TDataSource
    DataSet = fdqryTB_IND_OPERACAO
    Left = 280
    Top = 216
  end
  object dsPESQUISAR_IND_OPERACAO: TDataSource
    Left = 104
    Top = 332
  end
  object fdqryPESQUISAR_IND_OPERACAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsIndOperacao
    SQL.Strings = (
      'select * from tb_ind_operacao'
      'where '
      '  tb_ind_operacao.ind_status = '#39'A'#39
      'order by tb_ind_operacao.ind_codigo')
    Left = 104
    Top = 280
    object fdqryPESQUISAR_IND_OPERACAOIND_CODIGO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IND_CODIGO'
      Origin = 'IND_CODIGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 6
    end
    object fdqryPESQUISAR_IND_OPERACAOIND_NOME: TStringField
      DisplayLabel = 'Nome Opera'#231#227'o'
      DisplayWidth = 200
      FieldName = 'IND_NOME'
      Origin = 'IND_NOME'
      Size = 1000
    end
    object fdqryPESQUISAR_IND_OPERACAOIND_DISP_LEGAL: TStringField
      DisplayLabel = 'Disposi'#231#227'o Legal'
      FieldName = 'IND_DISP_LEGAL'
      Origin = 'IND_DISP_LEGAL'
      Size = 10
    end
    object fdqryPESQUISAR_IND_OPERACAOIND_LOCAL_OPERACAO: TStringField
      DisplayLabel = 'Local Opera'#231#227'o'
      DisplayWidth = 200
      FieldName = 'IND_LOCAL_OPERACAO'
      Origin = 'IND_LOCAL_OPERACAO'
      Size = 1000
    end
    object fdqryPESQUISAR_IND_OPERACAOIND_LOCAL_FORNEC: TStringField
      DisplayLabel = 'Local Fornecedor'
      DisplayWidth = 200
      FieldName = 'IND_LOCAL_FORNEC'
      Origin = 'IND_LOCAL_FORNEC'
      Size = 1000
    end
    object fdqryPESQUISAR_IND_OPERACAOIND_CARACT_FORNEC: TStringField
      DisplayLabel = 'Caracter'#237'stica Fornecimento'
      DisplayWidth = 200
      FieldName = 'IND_CARACT_FORNEC'
      Origin = 'IND_CARACT_FORNEC'
      Size = 1000
    end
    object fdqryPESQUISAR_IND_OPERACAOIND_DT_PUBLICACAO: TSQLTimeStampField
      DisplayLabel = 'Data Publica'#231#227'o'
      FieldName = 'IND_DT_PUBLICACAO'
      Origin = 'IND_DT_PUBLICACAO'
    end
    object fdqryPESQUISAR_IND_OPERACAOIND_DT_INICIO: TSQLTimeStampField
      DisplayLabel = 'In'#237'cio '
      FieldName = 'IND_DT_INICIO'
      Origin = 'IND_DT_INICIO'
    end
    object fdqryPESQUISAR_IND_OPERACAOIND_DT_FIM: TSQLTimeStampField
      DisplayLabel = 'Fim'
      FieldName = 'IND_DT_FIM'
      Origin = 'IND_DT_FIM'
    end
  end
end
