object DMSetorMov: TDMSetorMov
  OldCreateOrder = False
  Height = 404
  Width = 559
  object fdtrnsSetorMov: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 88
    Top = 24
  end
  object fdqryLISTA_SETOR_MOV: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSetorMov
    SQL.Strings = (
      'select '
      '    tb_tipo_movimento.tipm_empresa,'
      '    tb_tipo_movimento.tipm_id,'
      '    tb_tipo_movimento.tipm_status,'
      '    tb_tipo_movimento.tipm_descricao'
      'from tb_tipo_movimento'
      'where'
      '   (tb_tipo_movimento.tipm_empresa = :tipm_empresa)'
      ' and'
      '   (tb_tipo_movimento.tipm_status = '#39'A'#39')'
      'order by tb_tipo_movimento.tipm_descricao')
    Left = 80
    Top = 112
    ParamData = <
      item
        Name = 'TIPM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_SETOR_MOVTIPM_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'TIPM_STATUS'
      Origin = 'TIPM_STATUS'
      Size = 1
    end
    object fdqryLISTA_SETOR_MOVTIPM_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'TIPM_ID'
      Origin = 'TIPM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_SETOR_MOVTIPM_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'TIPM_DESCRICAO'
      Origin = 'TIPM_DESCRICAO'
      Size = 255
    end
  end
  object fdqryTB_SETOR_MOV: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSetorMov
    SQL.Strings = (
      'select '
      '    tb_tipo_movimento.tipm_empresa,'
      '    tb_tipo_movimento.tipm_id,'
      '    tb_tipo_movimento.tipm_status,'
      '    tb_tipo_movimento.tipm_descricao'
      'from tb_tipo_movimento'
      'where'
      '   (tb_tipo_movimento.tipm_empresa = :tipm_empresa)'
      ' and'
      '   (tb_tipo_movimento.tipm_id = :tipm_id)')
    Left = 224
    Top = 112
    ParamData = <
      item
        Name = 'TIPM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'TIPM_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_SETOR_MOVTIPM_EMPRESA: TIntegerField
      FieldName = 'TIPM_EMPRESA'
      Origin = 'TIPM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_SETOR_MOVTIPM_ID: TIntegerField
      FieldName = 'TIPM_ID'
      Origin = 'TIPM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_SETOR_MOVTIPM_STATUS: TStringField
      FieldName = 'TIPM_STATUS'
      Origin = 'TIPM_STATUS'
      Size = 1
    end
    object fdqryTB_SETOR_MOVTIPM_DESCRICAO: TStringField
      FieldName = 'TIPM_DESCRICAO'
      Origin = 'TIPM_DESCRICAO'
      Size = 255
    end
  end
  object dsLISTA_SETOR_MOV: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_SETOR_MOV
    Left = 80
    Top = 162
  end
  object dsTB_SETOR_MOV: TDataSource
    DataSet = fdqryTB_SETOR_MOV
    Left = 224
    Top = 162
  end
  object fdqryPESQUISA_SETOR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSetorMov
    SQL.Strings = (
      'select '
      '    tb_ncm.ncm_codigo,'
      '    tb_ncm.ncm_descricao,'
      '    tb_ncm.ncm_tipo,'
      '    tb_ncm.ncm_aliq_nac,'
      '    tb_ncm.ncm_aliq_imp'
      'from tb_ncm')
    Left = 379
    Top = 112
    object fdqryPESQUISA_SETORNCM_CODIGO: TStringField
      DisplayLabel = 'NCM'
      DisplayWidth = 10
      FieldName = 'NCM_CODIGO'
      Origin = 'NCM_CODIGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 8
    end
    object fdqryPESQUISA_SETORNCM_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 80
      FieldName = 'NCM_DESCRICAO'
      Origin = 'NCM_DESCRICAO'
      Size = 100
    end
  end
  object dsPESQUISA_SETOR: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_SETOR
    Left = 379
    Top = 162
  end
end
