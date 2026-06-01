object DMEmpresa: TDMEmpresa
  OldCreateOrder = False
  Height = 414
  Width = 728
  object fdtrnsEmpresa: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 64
    Top = 48
  end
  object fdqryTB_EMPRESA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEmpresa
    SQL.Strings = (
      'select '
      '    tb_empresa.emp_id,'
      '    tb_empresa.emp_fantasia,'
      '    tb_empresa.emp_razao_social,'
      '    tb_empresa.emp_cnpj,'
      '    tb_empresa.emp_ie,'
      '    tb_empresa.emp_crt,'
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
      '    tb_empresa.emp_observacao,'
      '    tb_empresa.emp_empresa_matriz,'
      '    tb_empresa.emp_tipo,'
      '    tb_empresa.emp_caminho_doc_fiscais'
      'from tb_empresa'
      '   where (tb_empresa.emp_id  = :emp_id)')
    Left = 195
    Top = 120
    ParamData = <
      item
        Name = 'EMP_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_EMPRESAEMP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'EMP_ID'
      Origin = 'EMP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_EMPRESAEMP_FANTASIA: TStringField
      DisplayLabel = 'Nome Fantasia'
      FieldName = 'EMP_FANTASIA'
      Origin = 'EMP_FANTASIA'
      Size = 80
    end
    object fdqryTB_EMPRESAEMP_RAZAO_SOCIAL: TStringField
      DisplayLabel = 'Raz'#227'o Social'
      FieldName = 'EMP_RAZAO_SOCIAL'
      Origin = 'EMP_RAZAO_SOCIAL'
      Size = 80
    end
    object fdqryTB_EMPRESAEMP_CNPJ: TStringField
      DisplayLabel = 'CNPJ'
      FieldName = 'EMP_CNPJ'
      Origin = 'EMP_CNPJ'
      Size = 18
    end
    object fdqryTB_EMPRESAEMP_IE: TStringField
      DisplayLabel = 'Inscri'#231#227'o Estadual'
      FieldName = 'EMP_IE'
      Origin = 'EMP_IE'
      Size = 18
    end
    object fdqryTB_EMPRESAEMP_ENDERECO: TStringField
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'EMP_ENDERECO'
      Origin = 'EMP_ENDERECO'
      Size = 80
    end
    object fdqryTB_EMPRESAEMP_COMPLEMENTO: TStringField
      DisplayLabel = 'Complemento'
      FieldName = 'EMP_COMPLEMENTO'
      Origin = 'EMP_COMPLEMENTO'
    end
    object fdqryTB_EMPRESAEMP_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'EMP_NUMERO'
      Origin = 'EMP_NUMERO'
      Size = 10
    end
    object fdqryTB_EMPRESAEMP_BAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'EMP_BAIRRO'
      Origin = 'EMP_BAIRRO'
      Size = 50
    end
    object fdqryTB_EMPRESAEMP_CIDADE: TIntegerField
      DisplayLabel = 'Cidade'
      FieldName = 'EMP_CIDADE'
      Origin = 'EMP_CIDADE'
    end
    object fdqryTB_EMPRESAEMP_CEP: TStringField
      DisplayLabel = 'CEP'
      FieldName = 'EMP_CEP'
      Origin = 'EMP_CEP'
      Size = 10
    end
    object fdqryTB_EMPRESAEMP_TELEFONE: TStringField
      DisplayLabel = 'Telefone'
      FieldName = 'EMP_TELEFONE'
      Origin = 'EMP_TELEFONE'
    end
    object fdqryTB_EMPRESAEMP_FAX: TStringField
      DisplayLabel = 'Fax'
      FieldName = 'EMP_FAX'
      Origin = 'EMP_FAX'
    end
    object fdqryTB_EMPRESAEMP_CELULAR: TStringField
      DisplayLabel = 'Celular'
      FieldName = 'EMP_CELULAR'
      Origin = 'EMP_CELULAR'
    end
    object fdqryTB_EMPRESAEMP_EMAIL: TStringField
      DisplayLabel = 'Email'
      FieldName = 'EMP_EMAIL'
      Origin = 'EMP_EMAIL'
      Size = 50
    end
    object fdqryTB_EMPRESAEMP_CONTATO: TStringField
      DisplayLabel = 'Contato'
      FieldName = 'EMP_CONTATO'
      Origin = 'EMP_CONTATO'
      Size = 50
    end
    object fdqryTB_EMPRESAEMP_DT_INSTITUICAO: TDateField
      DisplayLabel = 'Data Institui'#231#227'o'
      FieldName = 'EMP_DT_INSTITUICAO'
      Origin = 'EMP_DT_INSTITUICAO'
    end
    object fdqryTB_EMPRESAEMP_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'EMP_OBSERVACAO'
      Origin = 'EMP_OBSERVACAO'
      Size = 100
    end
    object fdqryTB_EMPRESAEMP_CRT: TIntegerField
      FieldName = 'EMP_CRT'
      Origin = 'EMP_CRT'
    end
    object fdqryTB_EMPRESAEMP_TIPO: TStringField
      FieldName = 'EMP_TIPO'
      Origin = 'EMP_TIPO'
      Size = 1
    end
    object fdqryTB_EMPRESAEMP_EMPRESA_MATRIZ: TIntegerField
      FieldName = 'EMP_EMPRESA_MATRIZ'
      Origin = 'EMP_EMPRESA_MATRIZ'
    end
    object fdqryTB_EMPRESAEMP_CAMINHO_DOC_FISCAIS: TStringField
      DisplayLabel = 'Caminho Documentos Fiscais'
      FieldName = 'EMP_CAMINHO_DOC_FISCAIS'
      Origin = 'EMP_CAMINHO_DOC_FISCAIS'
      Size = 100
    end
  end
  object fdqryLISTA_EMPRESA: TFDQuery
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
      '   order by tb_empresa.emp_razao_social')
    Left = 75
    Top = 120
    object fdqryLISTA_EMPRESAEMP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'EMP_ID'
      Origin = 'EMP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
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
    Left = 195
    Top = 176
  end
  object fdqryTB_EMP_CONF_NFE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEmpresa
    SQL.Strings = (
      'select '
      '    tb_emp_conf_nfe.empn_empresa,'
      '    tb_emp_conf_nfe.empn_geral_forma_emissao,'
      '    tb_emp_conf_nfe.empn_geral_logo,'
      '    tb_emp_conf_nfe.empn_geral_salvar_resposta,'
      '    tb_emp_conf_nfe.empn_geral_arquivos_resposta,'
      '    tb_emp_conf_nfe.empn_geral_arquivos_schema,'
      '    tb_emp_conf_nfe.empn_certificado_caminho,'
      '    tb_emp_conf_nfe.empn_certificado_serial,'
      '    tb_emp_conf_nfe.empn_certificado_senha,'
      '    tb_emp_conf_nfe.empn_ws_uf,'
      '    tb_emp_conf_nfe.empn_ws_ambiente,'
      '    tb_emp_conf_nfe.empn_ws_proxy_host,'
      '    tb_emp_conf_nfe.empn_ws_proxy_porta,'
      '    tb_emp_conf_nfe.empn_ws_proxy_usuario,'
      '    tb_emp_conf_nfe.empn_ws_proxy_senha,'
      '    tb_emp_conf_nfe.empn_dt_hr_cont,'
      '    tb_emp_conf_nfe.empn_motivo_cont    '
      'from tb_emp_conf_nfe'
      'where '
      '   ('
      '      (tb_emp_conf_nfe.empn_empresa = :empn_empresa)'
      '   )')
    Left = 315
    Top = 120
    ParamData = <
      item
        Name = 'EMPN_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_EMP_CONF_NFEEMPN_EMPRESA: TIntegerField
      FieldName = 'EMPN_EMPRESA'
      Origin = 'EMPN_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_EMP_CONF_NFEEMPN_GERAL_FORMA_EMISSAO: TIntegerField
      FieldName = 'EMPN_GERAL_FORMA_EMISSAO'
      Origin = 'EMPN_GERAL_FORMA_EMISSAO'
    end
    object fdqryTB_EMP_CONF_NFEEMPN_GERAL_LOGO: TStringField
      FieldName = 'EMPN_GERAL_LOGO'
      Origin = 'EMPN_GERAL_LOGO'
      Size = 100
    end
    object fdqryTB_EMP_CONF_NFEEMPN_GERAL_SALVAR_RESPOSTA: TStringField
      FieldName = 'EMPN_GERAL_SALVAR_RESPOSTA'
      Origin = 'EMPN_GERAL_SALVAR_RESPOSTA'
      Size = 1
    end
    object fdqryTB_EMP_CONF_NFEEMPN_GERAL_ARQUIVOS_RESPOSTA: TStringField
      FieldName = 'EMPN_GERAL_ARQUIVOS_RESPOSTA'
      Origin = 'EMPN_GERAL_ARQUIVOS_RESPOSTA'
      Size = 100
    end
    object fdqryTB_EMP_CONF_NFEEMPN_GERAL_ARQUIVOS_SCHEMA: TStringField
      FieldName = 'EMPN_GERAL_ARQUIVOS_SCHEMA'
      Origin = 'EMPN_GERAL_ARQUIVOS_SCHEMA'
      Size = 100
    end
    object fdqryTB_EMP_CONF_NFEEMPN_CERTIFICADO_CAMINHO: TStringField
      FieldName = 'EMPN_CERTIFICADO_CAMINHO'
      Origin = 'EMPN_CERTIFICADO_CAMINHO'
      Size = 100
    end
    object fdqryTB_EMP_CONF_NFEEMPN_CERTIFICADO_SERIAL: TStringField
      FieldName = 'EMPN_CERTIFICADO_SERIAL'
      Origin = 'EMPN_CERTIFICADO_SERIAL'
      Size = 80
    end
    object fdqryTB_EMP_CONF_NFEEMPN_CERTIFICADO_SENHA: TStringField
      FieldName = 'EMPN_CERTIFICADO_SENHA'
      Origin = 'EMPN_CERTIFICADO_SENHA'
      Size = 40
    end
    object fdqryTB_EMP_CONF_NFEEMPN_WS_UF: TStringField
      FieldName = 'EMPN_WS_UF'
      Origin = 'EMPN_WS_UF'
      Size = 2
    end
    object fdqryTB_EMP_CONF_NFEEMPN_WS_AMBIENTE: TIntegerField
      FieldName = 'EMPN_WS_AMBIENTE'
      Origin = 'EMPN_WS_AMBIENTE'
    end
    object fdqryTB_EMP_CONF_NFEEMPN_WS_PROXY_HOST: TStringField
      FieldName = 'EMPN_WS_PROXY_HOST'
      Origin = 'EMPN_WS_PROXY_HOST'
      Size = 40
    end
    object fdqryTB_EMP_CONF_NFEEMPN_WS_PROXY_PORTA: TStringField
      FieldName = 'EMPN_WS_PROXY_PORTA'
      Origin = 'EMPN_WS_PROXY_PORTA'
      Size = 40
    end
    object fdqryTB_EMP_CONF_NFEEMPN_WS_PROXY_USUARIO: TStringField
      FieldName = 'EMPN_WS_PROXY_USUARIO'
      Origin = 'EMPN_WS_PROXY_USUARIO'
      Size = 40
    end
    object fdqryTB_EMP_CONF_NFEEMPN_WS_PROXY_SENHA: TStringField
      FieldName = 'EMPN_WS_PROXY_SENHA'
      Origin = 'EMPN_WS_PROXY_SENHA'
      Size = 40
    end
    object fdqryTB_EMP_CONF_NFEEMPN_DT_HR_CONT: TSQLTimeStampField
      FieldName = 'EMPN_DT_HR_CONT'
      Origin = 'EMPN_DT_HR_CONT'
    end
    object fdqryTB_EMP_CONF_NFEEMPN_MOTIVO_CONT: TStringField
      FieldName = 'EMPN_MOTIVO_CONT'
      Origin = 'EMPN_MOTIVO_CONT'
      Size = 255
    end
  end
  object dsTB_EMP_CONF_NFE: TDataSource
    DataSet = fdqryTB_EMP_CONF_NFE
    Left = 315
    Top = 176
  end
  object fdqryTB_EMP_CONTADOR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEmpresa
    SQL.Strings = (
      'select '
      '    tb_emp_contador.econ_empresa,'
      '    tb_emp_contador.econ_nome,'
      '    tb_emp_contador.econ_cpf,'
      '    tb_emp_contador.econ_cnpj,'
      '    tb_emp_contador.econ_crc,'
      '    tb_emp_contador.econ_endereco,'
      '    tb_emp_contador.econ_numero,'
      '    tb_emp_contador.econ_complemento,'
      '    tb_emp_contador.econ_bairro,'
      '    tb_emp_contador.econ_cep,'
      '    tb_emp_contador.econ_telefone,'
      '    tb_emp_contador.econ_fax,'
      '    tb_emp_contador.econ_email,'
      '    tb_emp_contador.econ_cidade'
      'from tb_emp_contador'
      'where '
      '   ('
      '      (tb_emp_contador.econ_empresa = :econ_empresa)'
      '   )')
    Left = 459
    Top = 120
    ParamData = <
      item
        Name = 'ECON_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_EMP_CONTADORECON_EMPRESA: TIntegerField
      FieldName = 'ECON_EMPRESA'
      Origin = 'ECON_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_EMP_CONTADORECON_NOME: TStringField
      FieldName = 'ECON_NOME'
      Origin = 'ECON_NOME'
      Size = 100
    end
    object fdqryTB_EMP_CONTADORECON_CPF: TStringField
      FieldName = 'ECON_CPF'
      Origin = 'ECON_CPF'
      Size = 11
    end
    object fdqryTB_EMP_CONTADORECON_CNPJ: TStringField
      FieldName = 'ECON_CNPJ'
      Origin = 'ECON_CNPJ'
      Size = 14
    end
    object fdqryTB_EMP_CONTADORECON_CRC: TStringField
      FieldName = 'ECON_CRC'
      Origin = 'ECON_CRC'
      Size = 15
    end
    object fdqryTB_EMP_CONTADORECON_ENDERECO: TStringField
      FieldName = 'ECON_ENDERECO'
      Origin = 'ECON_ENDERECO'
      Size = 100
    end
    object fdqryTB_EMP_CONTADORECON_NUMERO: TStringField
      FieldName = 'ECON_NUMERO'
      Origin = 'ECON_NUMERO'
      Size = 10
    end
    object fdqryTB_EMP_CONTADORECON_COMPLEMENTO: TStringField
      FieldName = 'ECON_COMPLEMENTO'
      Origin = 'ECON_COMPLEMENTO'
    end
    object fdqryTB_EMP_CONTADORECON_BAIRRO: TStringField
      FieldName = 'ECON_BAIRRO'
      Origin = 'ECON_BAIRRO'
      Size = 50
    end
    object fdqryTB_EMP_CONTADORECON_TELEFONE: TStringField
      FieldName = 'ECON_TELEFONE'
      Origin = 'ECON_TELEFONE'
    end
    object fdqryTB_EMP_CONTADORECON_FAX: TStringField
      FieldName = 'ECON_FAX'
      Origin = 'ECON_FAX'
    end
    object fdqryTB_EMP_CONTADORECON_EMAIL: TStringField
      FieldName = 'ECON_EMAIL'
      Origin = 'ECON_EMAIL'
      Size = 50
    end
    object fdqryTB_EMP_CONTADORECON_CIDADE: TIntegerField
      FieldName = 'ECON_CIDADE'
      Origin = 'ECON_CIDADE'
    end
    object fdqryTB_EMP_CONTADORECON_CEP: TStringField
      FieldName = 'ECON_CEP'
      Origin = 'ECON_CEP'
      Size = 10
    end
  end
  object dsTB_EMP_CONTADOR: TDataSource
    DataSet = fdqryTB_EMP_CONTADOR
    Left = 459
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
      'where'
      '  (tb_empresa.emp_id <> :emp_id)'
      '  and'
      '  (tb_empresa.emp_tipo = '#39'M'#39')'
      '   order by tb_empresa.emp_fantasia')
    Left = 600
    Top = 119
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
    Left = 600
    Top = 175
  end
  object fdqryTB_EMP_CONF_CADASTROS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEmpresa
    SQL.Strings = (
      'select '
      '    tb_emp_conf_cadastros.empc_empresa,'
      '    tb_emp_conf_cadastros.empc_herda,'
      '    tb_emp_conf_cadastros.empc_empresa_herda,'
      '    tb_emp_conf_cadastros.empc_herda_cliente,'
      '    tb_emp_conf_cadastros.empc_herda_produto,'
      '    tb_emp_conf_cadastros.empc_herda_vendedor,'
      '    tb_emp_conf_cadastros.empc_herda_transportador,'
      '    tb_emp_conf_cadastros.empc_herda_fornecedor,'
      '    tb_emp_conf_cadastros.empc_herda_tabela,'
      '    tb_emp_conf_cadastros.empc_herda_forma_pagto'
      'from tb_emp_conf_cadastros'
      'where '
      '   ('
      '      (tb_emp_conf_cadastros.empc_empresa = :empc_empresa)'
      '   )')
    Left = 75
    Top = 248
    ParamData = <
      item
        Name = 'EMPC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_EMP_CONF_CADASTROSEMPC_EMPRESA: TIntegerField
      FieldName = 'EMPC_EMPRESA'
      Origin = 'EMPC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_HERDA: TStringField
      DisplayLabel = 'Herda Cadastros'
      FieldName = 'EMPC_HERDA'
      Origin = 'EMPC_HERDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Size = 1
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_EMPRESA_HERDA: TIntegerField
      DisplayLabel = 'Empresa que Herda'
      FieldName = 'EMPC_EMPRESA_HERDA'
      Origin = 'EMPC_EMPRESA_HERDA'
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_HERDA_CLIENTE: TStringField
      DisplayLabel = 'Herda Cliente'
      FieldName = 'EMPC_HERDA_CLIENTE'
      Origin = 'EMPC_HERDA_CLIENTE'
      Size = 1
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_HERDA_PRODUTO: TStringField
      DisplayLabel = 'Herda Produtos'
      FieldName = 'EMPC_HERDA_PRODUTO'
      Origin = 'EMPC_HERDA_PRODUTO'
      Size = 1
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_HERDA_VENDEDOR: TStringField
      DisplayLabel = 'Herda Vendedores'
      FieldName = 'EMPC_HERDA_VENDEDOR'
      Origin = 'EMPC_HERDA_VENDEDOR'
      Size = 1
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_HERDA_TRANSPORTADOR: TStringField
      DisplayLabel = 'Herda Transportadores'
      FieldName = 'EMPC_HERDA_TRANSPORTADOR'
      Origin = 'EMPC_HERDA_TRANSPORTADOR'
      Size = 1
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_HERDA_FORNECEDOR: TStringField
      DisplayLabel = 'Herda Fornecedores'
      FieldName = 'EMPC_HERDA_FORNECEDOR'
      Origin = 'EMPC_HERDA_FORNECEDOR'
      Size = 1
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_HERDA_TABELA: TStringField
      DisplayLabel = 'Herda Tabela'
      FieldName = 'EMPC_HERDA_TABELA'
      Origin = 'EMPC_HERDA_TABELA'
      Size = 1
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_HERDA_FORMA_PAGTO: TStringField
      DisplayLabel = 'Herda Forma Pagto'
      FieldName = 'EMPC_HERDA_FORMA_PAGTO'
      Origin = 'EMPC_HERDA_FORMA_PAGTO'
      Size = 1
    end
  end
  object dsTB_EMP_CONF_CADASTROS: TDataSource
    DataSet = fdqryTB_EMP_CONF_CADASTROS
    Left = 75
    Top = 304
  end
  object fdqryEMPRESAS_HERANCA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEmpresa
    SQL.Strings = (
      'select '
      '    tb_emp_conf_cadastros.empc_empresa,'
      '    tb_emp_conf_cadastros.empc_herda,'
      '    tb_emp_conf_cadastros.empc_empresa_herda,'
      '    tb_emp_conf_cadastros.empc_herda_cliente,'
      '    tb_emp_conf_cadastros.empc_herda_produto,'
      '    tb_emp_conf_cadastros.empc_herda_vendedor,'
      '    tb_emp_conf_cadastros.empc_herda_transportador,'
      '    tb_emp_conf_cadastros.empc_herda_fornecedor,'
      '    tb_emp_conf_cadastros.empc_herda_tabela,'
      '    tb_emp_conf_cadastros.empc_herda_forma_pagto'
      'from tb_emp_conf_cadastros'
      'where '
      '   ('
      
        '      (tb_emp_conf_cadastros.empc_empresa_herda = :empc_empresa_' +
        'herda)'
      '   )')
    Left = 320
    Top = 248
    ParamData = <
      item
        Name = 'EMPC_EMPRESA_HERDA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryEMPRESAS_HERANCAEMPC_EMPRESA: TIntegerField
      FieldName = 'EMPC_EMPRESA'
      Origin = 'EMPC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryEMPRESAS_HERANCAEMPC_HERDA: TStringField
      FieldName = 'EMPC_HERDA'
      Origin = 'EMPC_HERDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 1
    end
    object fdqryEMPRESAS_HERANCAEMPC_EMPRESA_HERDA: TIntegerField
      FieldName = 'EMPC_EMPRESA_HERDA'
      Origin = 'EMPC_EMPRESA_HERDA'
    end
    object fdqryEMPRESAS_HERANCAEMPC_HERDA_CLIENTE: TStringField
      FieldName = 'EMPC_HERDA_CLIENTE'
      Origin = 'EMPC_HERDA_CLIENTE'
      Size = 1
    end
    object fdqryEMPRESAS_HERANCAEMPC_HERDA_PRODUTO: TStringField
      FieldName = 'EMPC_HERDA_PRODUTO'
      Origin = 'EMPC_HERDA_PRODUTO'
      Size = 1
    end
    object fdqryEMPRESAS_HERANCAEMPC_HERDA_VENDEDOR: TStringField
      FieldName = 'EMPC_HERDA_VENDEDOR'
      Origin = 'EMPC_HERDA_VENDEDOR'
      Size = 1
    end
    object fdqryEMPRESAS_HERANCAEMPC_HERDA_TRANSPORTADOR: TStringField
      FieldName = 'EMPC_HERDA_TRANSPORTADOR'
      Origin = 'EMPC_HERDA_TRANSPORTADOR'
      Size = 1
    end
    object fdqryEMPRESAS_HERANCAEMPC_HERDA_FORNECEDOR: TStringField
      FieldName = 'EMPC_HERDA_FORNECEDOR'
      Origin = 'EMPC_HERDA_FORNECEDOR'
      Size = 1
    end
    object fdqryEMPRESAS_HERANCAEMPC_HERDA_TABELA: TStringField
      FieldName = 'EMPC_HERDA_TABELA'
      Origin = 'EMPC_HERDA_TABELA'
      Size = 1
    end
    object fdqryEMPRESAS_HERANCAEMPC_HERDA_FORMA_PAGTO: TStringField
      FieldName = 'EMPC_HERDA_FORMA_PAGTO'
      Origin = 'EMPC_HERDA_FORMA_PAGTO'
      Size = 1
    end
  end
  object fdqryREL_EMPRESA: TFDQuery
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
      '   order by tb_empresa.emp_razao_social')
    Left = 315
    Top = 304
    object IntegerField3: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'EMP_ID'
      Origin = 'EMP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object StringField16: TStringField
      DisplayLabel = 'Nome Fantasia'
      FieldName = 'EMP_FANTASIA'
      Origin = 'EMP_FANTASIA'
      Size = 80
    end
    object StringField17: TStringField
      DisplayLabel = 'Raz'#227'o Social'
      FieldName = 'EMP_RAZAO_SOCIAL'
      Origin = 'EMP_RAZAO_SOCIAL'
      Size = 80
    end
    object StringField18: TStringField
      DisplayLabel = 'CNPJ'
      FieldName = 'EMP_CNPJ'
      Origin = 'EMP_CNPJ'
      Size = 18
    end
    object StringField19: TStringField
      DisplayLabel = 'Inscri'#231#227'o Estadual'
      FieldName = 'EMP_IE'
      Origin = 'EMP_IE'
      Size = 18
    end
    object StringField20: TStringField
      FieldName = 'EMP_ENDERECO'
      Origin = 'EMP_ENDERECO'
      Size = 80
    end
    object StringField21: TStringField
      FieldName = 'EMP_COMPLEMENTO'
      Origin = 'EMP_COMPLEMENTO'
    end
    object StringField22: TStringField
      FieldName = 'EMP_NUMERO'
      Origin = 'EMP_NUMERO'
      Size = 10
    end
    object StringField23: TStringField
      FieldName = 'EMP_BAIRRO'
      Origin = 'EMP_BAIRRO'
      Size = 50
    end
    object IntegerField4: TIntegerField
      FieldName = 'EMP_CIDADE'
      Origin = 'EMP_CIDADE'
    end
    object StringField24: TStringField
      FieldName = 'EMP_CEP'
      Origin = 'EMP_CEP'
      Size = 10
    end
    object StringField25: TStringField
      FieldName = 'EMP_TELEFONE'
      Origin = 'EMP_TELEFONE'
    end
    object StringField26: TStringField
      FieldName = 'EMP_FAX'
      Origin = 'EMP_FAX'
    end
    object StringField27: TStringField
      FieldName = 'EMP_CELULAR'
      Origin = 'EMP_CELULAR'
    end
    object StringField28: TStringField
      FieldName = 'EMP_EMAIL'
      Origin = 'EMP_EMAIL'
      Size = 50
    end
    object StringField29: TStringField
      FieldName = 'EMP_CONTATO'
      Origin = 'EMP_CONTATO'
      Size = 50
    end
    object DateField2: TDateField
      FieldName = 'EMP_DT_INSTITUICAO'
      Origin = 'EMP_DT_INSTITUICAO'
    end
    object StringField30: TStringField
      FieldName = 'EMP_OBSERVACAO'
      Origin = 'EMP_OBSERVACAO'
      Size = 100
    end
  end
end
