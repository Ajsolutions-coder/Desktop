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
      '    tb_tipo_movimento.tipm_descricao,'
      
        '    case when tb_tipo_movimento.tipm_preco_usar = '#39'A'#39' then '#39'ATAC' +
        'ADO'#39
      
        '         when tb_tipo_movimento.tipm_preco_usar = '#39'S'#39' then '#39'SHOP' +
        'PING'#39
      
        '                                                      else '#39'VARE' +
        'JO'#39
      '    end as tipm_preco_usar'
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
    object fdqryLISTA_SETOR_MOVTIPM_PRECO_USAR: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Usar Pre'#231'o'
      FieldName = 'TIPM_PRECO_USAR'
      Origin = 'TIPM_PRECO_USAR'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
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
      '    tb_tipo_movimento.tipm_descricao,'
      '    tb_tipo_movimento.tipm_empresa_copia,'
      '    tb_tipo_movimento.tipm_preco_usar'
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
    object fdqryTB_SETOR_MOVTIPM_EMPRESA_COPIA: TIntegerField
      FieldName = 'TIPM_EMPRESA_COPIA'
      Origin = 'TIPM_EMPRESA_COPIA'
    end
    object fdqryTB_SETOR_MOVTIPM_PRECO_USAR: TStringField
      FieldName = 'TIPM_PRECO_USAR'
      Origin = 'TIPM_PRECO_USAR'
      Size = 1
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
      '    tb_tipo_movimento.tipm_id,'
      '    tb_tipo_movimento.tipm_descricao'
      'from tb_tipo_movimento'
      'where'
      '    (tb_tipo_movimento.tipm_empresa = :tipm_empresa)'
      '  and'
      '    (tb_tipo_movimento.tipm_status = '#39'A'#39')'
      '')
    Left = 379
    Top = 112
    ParamData = <
      item
        Name = 'TIPM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_SETORTIPM_ID: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'C'#243'digo'
      DisplayWidth = 8
      FieldName = 'TIPM_ID'
      Origin = 'TIPM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_SETORTIPM_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 100
      FieldName = 'TIPM_DESCRICAO'
      Origin = 'TIPM_DESCRICAO'
      Size = 255
    end
  end
  object dsPESQUISA_SETOR: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_SETOR
    Left = 379
    Top = 162
  end
  object fdqryPESQUISA_EMPRESA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSetorMov
    SQL.Strings = (
      'select '
      '    tb_empresa.emp_id,'
      '    tb_empresa.emp_fantasia,'
      '    tb_empresa.emp_razao_social,'
      '    tb_empresa.emp_cnpj,'
      '    tb_empresa.emp_ie,'
      '    tb_empresa.emp_endereco,'
      '    tb_empresa.emp_complemento,'
      '    tb_empresa.emp_numero,'
      '    tb_empresa.emp_bairro,'
      '    tb_empresa.emp_cidade,'
      '    tb_empresa.emp_cep,'
      '    tb_empresa.emp_telefone,'
      '    tb_empresa.emp_fax,'
      '    tb_empresa.emp_celular,'
      '    tb_empresa.emp_email,'
      '    tb_empresa.emp_contato,'
      '    tb_empresa.emp_dt_instituicao,'
      '    tb_empresa.emp_observacao'
      'from tb_empresa'
      'where'
      '  (tb_empresa.emp_id <> :emp_id)'
      '  and'
      '  (tb_empresa.emp_tipo = '#39'M'#39')'
      '   order by tb_empresa.emp_fantasia')
    Left = 379
    Top = 215
    ParamData = <
      item
        Name = 'EMP_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_EMPRESAEMP_ID: TIntegerField
      FieldName = 'EMP_ID'
      Origin = 'EMP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_EMPRESAEMP_FANTASIA: TStringField
      FieldName = 'EMP_FANTASIA'
      Origin = 'EMP_FANTASIA'
      Size = 80
    end
    object fdqryPESQUISA_EMPRESAEMP_RAZAO_SOCIAL: TStringField
      FieldName = 'EMP_RAZAO_SOCIAL'
      Origin = 'EMP_RAZAO_SOCIAL'
      Size = 80
    end
    object fdqryPESQUISA_EMPRESAEMP_CNPJ: TStringField
      FieldName = 'EMP_CNPJ'
      Origin = 'EMP_CNPJ'
      Size = 18
    end
    object fdqryPESQUISA_EMPRESAEMP_IE: TStringField
      FieldName = 'EMP_IE'
      Origin = 'EMP_IE'
      Size = 18
    end
    object fdqryPESQUISA_EMPRESAEMP_ENDERECO: TStringField
      FieldName = 'EMP_ENDERECO'
      Origin = 'EMP_ENDERECO'
      Size = 80
    end
    object fdqryPESQUISA_EMPRESAEMP_COMPLEMENTO: TStringField
      FieldName = 'EMP_COMPLEMENTO'
      Origin = 'EMP_COMPLEMENTO'
    end
    object fdqryPESQUISA_EMPRESAEMP_NUMERO: TStringField
      FieldName = 'EMP_NUMERO'
      Origin = 'EMP_NUMERO'
      Size = 10
    end
    object fdqryPESQUISA_EMPRESAEMP_BAIRRO: TStringField
      FieldName = 'EMP_BAIRRO'
      Origin = 'EMP_BAIRRO'
      Size = 50
    end
    object fdqryPESQUISA_EMPRESAEMP_CIDADE: TIntegerField
      FieldName = 'EMP_CIDADE'
      Origin = 'EMP_CIDADE'
    end
    object fdqryPESQUISA_EMPRESAEMP_CEP: TStringField
      FieldName = 'EMP_CEP'
      Origin = 'EMP_CEP'
      Size = 10
    end
    object fdqryPESQUISA_EMPRESAEMP_TELEFONE: TStringField
      FieldName = 'EMP_TELEFONE'
      Origin = 'EMP_TELEFONE'
    end
    object fdqryPESQUISA_EMPRESAEMP_FAX: TStringField
      FieldName = 'EMP_FAX'
      Origin = 'EMP_FAX'
    end
    object fdqryPESQUISA_EMPRESAEMP_CELULAR: TStringField
      FieldName = 'EMP_CELULAR'
      Origin = 'EMP_CELULAR'
    end
    object fdqryPESQUISA_EMPRESAEMP_EMAIL: TStringField
      FieldName = 'EMP_EMAIL'
      Origin = 'EMP_EMAIL'
      Size = 50
    end
    object fdqryPESQUISA_EMPRESAEMP_CONTATO: TStringField
      FieldName = 'EMP_CONTATO'
      Origin = 'EMP_CONTATO'
      Size = 50
    end
    object fdqryPESQUISA_EMPRESAEMP_DT_INSTITUICAO: TDateField
      FieldName = 'EMP_DT_INSTITUICAO'
      Origin = 'EMP_DT_INSTITUICAO'
    end
    object fdqryPESQUISA_EMPRESAEMP_OBSERVACAO: TStringField
      FieldName = 'EMP_OBSERVACAO'
      Origin = 'EMP_OBSERVACAO'
      Size = 100
    end
  end
  object dsPESQUISA_EMPRESA: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_EMPRESA
    Left = 379
    Top = 267
  end
end
