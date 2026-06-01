object DMEmpresa: TDMEmpresa
  OldCreateOrder = False
  Height = 442
  Width = 1075
  object fdtrnsEmpresa: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 64
    Top = 48
  end
  object fdqryTB_EMPRESA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEmpresa
    SQL.Strings = (
      'select'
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
      '    tb_empresa.emp_cpf_responsavel,'
      '    tb_empresa.emp_dt_instituicao,'
      '    tb_empresa.emp_observacao,'
      '    tb_empresa.emp_serial,'
      '    tb_empresa.emp_validar_licenca,'
      '    tb_empresa.emp_status,'
      '    tb_empresa.emp_tipo_pessoa'
      'from tb_empresa'
      '')
    Left = 233
    Top = 120
    object fdqryTB_EMPRESAEMP_ID: TIntegerField
      FieldName = 'EMP_ID'
      Origin = 'EMP_ID'
      Required = True
    end
    object fdqryTB_EMPRESAEMP_FANTASIA: TStringField
      FieldName = 'EMP_FANTASIA'
      Origin = 'EMP_FANTASIA'
      Size = 80
    end
    object fdqryTB_EMPRESAEMP_RAZAO_SOCIAL: TStringField
      FieldName = 'EMP_RAZAO_SOCIAL'
      Origin = 'EMP_RAZAO_SOCIAL'
      Size = 80
    end
    object fdqryTB_EMPRESAEMP_CNPJ: TStringField
      FieldName = 'EMP_CNPJ'
      Origin = 'EMP_CNPJ'
      Size = 18
    end
    object fdqryTB_EMPRESAEMP_IE: TStringField
      FieldName = 'EMP_IE'
      Origin = 'EMP_IE'
      Size = 18
    end
    object fdqryTB_EMPRESAEMP_ENDERECO: TStringField
      FieldName = 'EMP_ENDERECO'
      Origin = 'EMP_ENDERECO'
      Size = 80
    end
    object fdqryTB_EMPRESAEMP_COMPLEMENTO: TStringField
      FieldName = 'EMP_COMPLEMENTO'
      Origin = 'EMP_COMPLEMENTO'
    end
    object fdqryTB_EMPRESAEMP_NUMERO: TStringField
      FieldName = 'EMP_NUMERO'
      Origin = 'EMP_NUMERO'
      Size = 10
    end
    object fdqryTB_EMPRESAEMP_BAIRRO: TStringField
      FieldName = 'EMP_BAIRRO'
      Origin = 'EMP_BAIRRO'
      Size = 50
    end
    object fdqryTB_EMPRESAEMP_CIDADE: TIntegerField
      FieldName = 'EMP_CIDADE'
      Origin = 'EMP_CIDADE'
    end
    object fdqryTB_EMPRESAEMP_CEP: TStringField
      FieldName = 'EMP_CEP'
      Origin = 'EMP_CEP'
      Size = 10
    end
    object fdqryTB_EMPRESAEMP_TELEFONE: TStringField
      FieldName = 'EMP_TELEFONE'
      Origin = 'EMP_TELEFONE'
    end
    object fdqryTB_EMPRESAEMP_FAX: TStringField
      FieldName = 'EMP_FAX'
      Origin = 'EMP_FAX'
    end
    object fdqryTB_EMPRESAEMP_CELULAR: TStringField
      FieldName = 'EMP_CELULAR'
      Origin = 'EMP_CELULAR'
    end
    object fdqryTB_EMPRESAEMP_EMAIL: TStringField
      FieldName = 'EMP_EMAIL'
      Origin = 'EMP_EMAIL'
      Size = 50
    end
    object fdqryTB_EMPRESAEMP_CONTATO: TStringField
      FieldName = 'EMP_CONTATO'
      Origin = 'EMP_CONTATO'
      Size = 50
    end
    object fdqryTB_EMPRESAEMP_CPF_RESPONSAVEL: TStringField
      FieldName = 'EMP_CPF_RESPONSAVEL'
      Origin = 'EMP_CPF_RESPONSAVEL'
      Size = 14
    end
    object fdqryTB_EMPRESAEMP_DT_INSTITUICAO: TDateField
      FieldName = 'EMP_DT_INSTITUICAO'
      Origin = 'EMP_DT_INSTITUICAO'
    end
    object fdqryTB_EMPRESAEMP_OBSERVACAO: TStringField
      FieldName = 'EMP_OBSERVACAO'
      Origin = 'EMP_OBSERVACAO'
      Size = 100
    end
    object fdqryTB_EMPRESAEMP_SERIAL: TStringField
      FieldName = 'EMP_SERIAL'
      Origin = 'EMP_SERIAL'
      Size = 100
    end
    object fdqryTB_EMPRESAEMP_VALIDAR_LICENCA: TStringField
      FieldName = 'EMP_VALIDAR_LICENCA'
      Origin = 'EMP_VALIDAR_LICENCA'
      Size = 1
    end
    object fdqryTB_EMPRESAEMP_STATUS: TStringField
      FieldName = 'EMP_STATUS'
      Origin = 'EMP_STATUS'
      Size = 1
    end
    object fdqryTB_EMPRESAEMP_TIPO_PESSOA: TStringField
      FieldName = 'EMP_TIPO_PESSOA'
      Origin = 'EMP_TIPO_PESSOA'
      Size = 1
    end
  end
  object fdqryLISTA_EMPRESA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEmpresa
    SQL.Strings = (
      'select '
      '    tb_empresa.emp_id,'
      '    coalesce(tb_empresa.emp_status, '#39'A'#39') as emp_status,'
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
      '   order by tb_empresa.emp_razao_social')
    Left = 75
    Top = 118
    object fdqryLISTA_EMPRESAEMP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'EMP_ID'
      Origin = 'EMP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_EMPRESAEMP_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      FieldName = 'EMP_STATUS'
      Origin = 'EMP_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_EMPRESAEMP_FANTASIA: TStringField
      DisplayLabel = 'Nome Fantasia'
      FieldName = 'EMP_FANTASIA'
      Origin = 'EMP_FANTASIA'
      Size = 80
    end
    object fdqryLISTA_EMPRESAEMP_RAZAO_SOCIAL: TStringField
      DisplayLabel = 'Raz'#227'o Social'
      FieldName = 'EMP_RAZAO_SOCIAL'
      Origin = 'EMP_RAZAO_SOCIAL'
      Size = 80
    end
    object fdqryLISTA_EMPRESAEMP_CNPJ: TStringField
      DisplayLabel = 'CNPJ'
      FieldName = 'EMP_CNPJ'
      Origin = 'EMP_CNPJ'
      Size = 18
    end
    object fdqryLISTA_EMPRESAEMP_IE: TStringField
      DisplayLabel = 'Inscri'#231#227'o Estadual'
      FieldName = 'EMP_IE'
      Origin = 'EMP_IE'
      Size = 18
    end
    object fdqryLISTA_EMPRESAEMP_ENDERECO: TStringField
      FieldName = 'EMP_ENDERECO'
      Origin = 'EMP_ENDERECO'
      Size = 80
    end
    object fdqryLISTA_EMPRESAEMP_COMPLEMENTO: TStringField
      FieldName = 'EMP_COMPLEMENTO'
      Origin = 'EMP_COMPLEMENTO'
    end
    object fdqryLISTA_EMPRESAEMP_NUMERO: TStringField
      FieldName = 'EMP_NUMERO'
      Origin = 'EMP_NUMERO'
      Size = 10
    end
    object fdqryLISTA_EMPRESAEMP_BAIRRO: TStringField
      FieldName = 'EMP_BAIRRO'
      Origin = 'EMP_BAIRRO'
      Size = 50
    end
    object fdqryLISTA_EMPRESAEMP_CIDADE: TIntegerField
      FieldName = 'EMP_CIDADE'
      Origin = 'EMP_CIDADE'
    end
    object fdqryLISTA_EMPRESAEMP_CEP: TStringField
      FieldName = 'EMP_CEP'
      Origin = 'EMP_CEP'
      Size = 10
    end
    object fdqryLISTA_EMPRESAEMP_TELEFONE: TStringField
      FieldName = 'EMP_TELEFONE'
      Origin = 'EMP_TELEFONE'
    end
    object fdqryLISTA_EMPRESAEMP_FAX: TStringField
      FieldName = 'EMP_FAX'
      Origin = 'EMP_FAX'
    end
    object fdqryLISTA_EMPRESAEMP_CELULAR: TStringField
      FieldName = 'EMP_CELULAR'
      Origin = 'EMP_CELULAR'
    end
    object fdqryLISTA_EMPRESAEMP_EMAIL: TStringField
      FieldName = 'EMP_EMAIL'
      Origin = 'EMP_EMAIL'
      Size = 50
    end
    object fdqryLISTA_EMPRESAEMP_CONTATO: TStringField
      FieldName = 'EMP_CONTATO'
      Origin = 'EMP_CONTATO'
      Size = 50
    end
    object fdqryLISTA_EMPRESAEMP_DT_INSTITUICAO: TDateField
      FieldName = 'EMP_DT_INSTITUICAO'
      Origin = 'EMP_DT_INSTITUICAO'
    end
    object fdqryLISTA_EMPRESAEMP_OBSERVACAO: TStringField
      FieldName = 'EMP_OBSERVACAO'
      Origin = 'EMP_OBSERVACAO'
      Size = 100
    end
  end
  object dsLISTA_EMPRESA: TDataSource
    DataSet = fdqryLISTA_EMPRESA
    Left = 75
    Top = 176
  end
  object dsTB_EMPRESA: TDataSource
    DataSet = fdqryTB_EMPRESA
    Left = 233
    Top = 176
  end
  object fdqryPESQUISA_EMPRESA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEmpresa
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
      'order by tb_empresa.emp_fantasia')
    Left = 397
    Top = 121
    object fdqryPESQUISA_EMPRESAEMP_ID: TIntegerField
      FieldName = 'EMP_ID'
      Origin = 'EMP_ID'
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
    Left = 397
    Top = 177
  end
end
