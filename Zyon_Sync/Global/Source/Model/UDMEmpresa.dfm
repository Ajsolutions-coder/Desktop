object DMEmpresa: TDMEmpresa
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
      'select *'
      'from tb_empresa'
      '   where (tb_empresa.emp_id  = :emp_id)')
    Left = 233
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
    object fdqryTB_EMPRESAEMP_TIPO_EMPRESA: TStringField
      DisplayLabel = 'Tipo Empresa'
      FieldName = 'EMP_TIPO_EMPRESA'
      Origin = 'EMP_TIPO_EMPRESA'
      Size = 1
    end
    object fdqryTB_EMPRESAEMP_VALOR_SALARIO: TBCDField
      DisplayLabel = 'Valor Sal'#225'rio M'#237'nimo'
      FieldName = 'EMP_VALOR_SALARIO'
      Origin = 'EMP_VALOR_SALARIO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_EMPRESAEMP_DEMO: TStringField
      DisplayLabel = 'Demo'
      FieldName = 'EMP_DEMO'
      Origin = 'EMP_DEMO'
      Size = 1
    end
    object fdqryTB_EMPRESAEMP_SERIAL: TStringField
      DisplayLabel = 'Serial'
      FieldName = 'EMP_SERIAL'
      Origin = 'EMP_SERIAL'
      Size = 100
    end
    object fdqryTB_EMPRESAEMP_GERAR_61R: TStringField
      FieldName = 'EMP_GERAR_61R'
      Origin = 'EMP_GERAR_61R'
      Size = 1
    end
    object fdqryTB_EMPRESAEMP_CPF_RESPONSAVEL: TStringField
      DisplayLabel = 'CPF Respons'#225'vel'
      FieldName = 'EMP_CPF_RESPONSAVEL'
      Origin = 'EMP_CPF_RESPONSAVEL'
      Size = 14
    end
    object fdqryTB_EMPRESAEMP_GERAR_CST_CSON: TStringField
      FieldName = 'EMP_GERAR_CST_CSON'
      Origin = 'EMP_GERAR_CST_CSON'
      Size = 4
    end
    object fdqryTB_EMPRESAEMP_CLASSIFICACAO_IPI: TStringField
      FieldName = 'EMP_CLASSIFICACAO_IPI'
      Origin = 'EMP_CLASSIFICACAO_IPI'
      Size = 2
    end
    object fdqryTB_EMPRESAEMP_VALIDAR_LICENCA: TStringField
      FieldName = 'EMP_VALIDAR_LICENCA'
      Origin = 'EMP_VALIDAR_LICENCA'
      Size = 1
    end
    object fdqryTB_EMPRESAEMP_HORA_INICIAL: TTimeField
      FieldName = 'EMP_HORA_INICIAL'
      Origin = 'EMP_HORA_INICIAL'
    end
    object fdqryTB_EMPRESAEMP_HORA_FINAL: TTimeField
      FieldName = 'EMP_HORA_FINAL'
      Origin = 'EMP_HORA_FINAL'
    end
    object fdqryTB_EMPRESAEMP_HORA_INTERVALO: TIntegerField
      Alignment = taCenter
      FieldName = 'EMP_HORA_INTERVALO'
      Origin = 'EMP_HORA_INTERVALO'
    end
    object fdqryTB_EMPRESAEMP_STATUS: TStringField
      FieldName = 'EMP_STATUS'
      Origin = 'EMP_STATUS'
      Size = 1
    end
    object fdqryTB_EMPRESAEMP_EMITE_CUPOM_FISCAL: TStringField
      FieldName = 'EMP_EMITE_CUPOM_FISCAL'
      Origin = 'EMP_EMITE_CUPOM_FISCAL'
      Size = 1
    end
    object fdqryTB_EMPRESAEMP_VERSAO_IBPT: TStringField
      FieldName = 'EMP_VERSAO_IBPT'
      Origin = 'EMP_VERSAO_IBPT'
      Size = 50
    end
    object fdqryTB_EMPRESAEMP_CNAE: TStringField
      FieldName = 'EMP_CNAE'
      Origin = 'EMP_CNAE'
      Size = 10
    end
    object fdqryTB_EMPRESAEMP_LOGO: TBlobField
      FieldName = 'EMP_LOGO'
      Origin = 'EMP_LOGO'
    end
    object fdqryTB_EMPRESAEMP_MENSAGEM_DANFE: TStringField
      FieldName = 'EMP_MENSAGEM_DANFE'
      Origin = 'EMP_MENSAGEM_DANFE'
      Size = 100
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
      '    tb_empresa.emp_demo,'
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
    object fdqryLISTA_EMPRESAEMP_DEMO: TStringField
      DisplayLabel = 'Demo'
      FieldName = 'EMP_DEMO'
      Origin = 'EMP_DEMO'
      Size = 1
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
  object fdqryTB_EMP_CONF_NFE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEmpresa
    SQL.Strings = (
      'select *'
      'from tb_emp_conf_nfe'
      'where '
      '   ('
      '      (tb_emp_conf_nfe.empn_empresa = :empn_empresa)'
      '   )')
    Left = 369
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
    object fdqryTB_EMP_CONF_NFEEMPN_CAMINHO_XML_RECEBIDO: TStringField
      DisplayLabel = 'Caminho XMLs Recebidos'
      FieldName = 'EMPN_CAMINHO_XML_RECEBIDO'
      Origin = 'EMPN_CAMINHO_XML_RECEBIDO'
      Size = 200
    end
    object fdqryTB_EMP_CONF_NFEEMPN_GERAL_FORMA_EMISSAO_MDFE: TIntegerField
      FieldName = 'EMPN_GERAL_FORMA_EMISSAO_MDFE'
      Origin = 'EMPN_GERAL_FORMA_EMISSAO_MDFE'
    end
    object fdqryTB_EMP_CONF_NFEEMPN_MOTIVO_CONT_MDFE: TStringField
      FieldName = 'EMPN_MOTIVO_CONT_MDFE'
      Origin = 'EMPN_MOTIVO_CONT_MDFE'
      Size = 255
    end
    object fdqryTB_EMP_CONF_NFEEMPN_GERAL_SALVAR_RESPOSTA_MDFE: TStringField
      FieldName = 'EMPN_GERAL_SALVAR_RESPOSTA_MDFE'
      Origin = 'EMPN_GERAL_SALVAR_RESPOSTA_MDFE'
      Size = 1
    end
    object fdqryTB_EMP_CONF_NFEEMPN_GERAL_ARQ_RESPOSTA_MDFE: TStringField
      FieldName = 'EMPN_GERAL_ARQ_RESPOSTA_MDFE'
      Origin = 'EMPN_GERAL_ARQ_RESPOSTA_MDFE'
      Size = 100
    end
    object fdqryTB_EMP_CONF_NFEEMPN_MODELO_MDFE: TIntegerField
      FieldName = 'EMPN_MODELO_MDFE'
      Origin = 'EMPN_MODELO_MDFE'
    end
    object fdqryTB_EMP_CONF_NFEEMPN_SERIE_MDFE: TIntegerField
      FieldName = 'EMPN_SERIE_MDFE'
      Origin = 'EMPN_SERIE_MDFE'
    end
    object fdqryTB_EMP_CONF_NFEEMPN_ICMS_PARTILHA_UF_DEST: TBCDField
      DisplayLabel = 'Part. ICMS UF Origem'
      FieldName = 'EMPN_ICMS_PARTILHA_UF_DEST'
      Origin = 'EMPN_ICMS_PARTILHA_UF_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_EMP_CONF_NFEEMPN_GERAL_FORMA_EMISSAO_CTE: TIntegerField
      DisplayLabel = 'Forma de Emiss'#227'o CT-e'
      FieldName = 'EMPN_GERAL_FORMA_EMISSAO_CTE'
      Origin = 'EMPN_GERAL_FORMA_EMISSAO_CTE'
    end
    object fdqryTB_EMP_CONF_NFEEMPN_MOTIVO_CONT_CTE: TStringField
      DisplayLabel = 'Motivo Contig'#234'ncia CT-e'
      FieldName = 'EMPN_MOTIVO_CONT_CTE'
      Origin = 'EMPN_MOTIVO_CONT_CTE'
      Size = 255
    end
    object fdqryTB_EMP_CONF_NFEEMPN_ARQ_RESPOSTA_CTE: TStringField
      DisplayLabel = 'Diret'#243'rio Arquivos Respostas CT-e'
      FieldName = 'EMPN_ARQ_RESPOSTA_CTE'
      Origin = 'EMPN_ARQ_RESPOSTA_CTE'
      Size = 100
    end
    object fdqryTB_EMP_CONF_NFEEMPN_MODELO_CTE: TIntegerField
      DisplayLabel = 'Modelo CT-e'
      FieldName = 'EMPN_MODELO_CTE'
      Origin = 'EMPN_MODELO_CTE'
    end
    object fdqryTB_EMP_CONF_NFEEMPN_SERIE_CTE: TIntegerField
      DisplayLabel = 'S'#233'rie CT-e'
      FieldName = 'EMPN_SERIE_CTE'
      Origin = 'EMPN_SERIE_CTE'
    end
    object fdqryTB_EMP_CONF_NFEEMPN_GERAL_SALVAR_RESPOSTA_CTE: TStringField
      DisplayLabel = 'Salvar Respostas CT-e'
      FieldName = 'EMPN_GERAL_SALVAR_RESPOSTA_CTE'
      Origin = 'EMPN_GERAL_SALVAR_RESPOSTA_CTE'
      Size = 1
    end
    object fdqryTB_EMP_CONF_NFEEMPN_CIOT_MDFE: TStringField
      DisplayLabel = 'CIOT'
      FieldName = 'EMPN_CIOT_MDFE'
      Origin = 'EMPN_CIOT_MDFE'
      Size = 12
    end
    object fdqryTB_EMP_CONF_NFEEMPN_RNTRC_MDFE: TStringField
      DisplayLabel = 'RNTRC'
      FieldName = 'EMPN_RNTRC_MDFE'
      Origin = 'EMPN_RNTRC_MDFE'
    end
    object fdqryTB_EMP_CONF_NFEEMPN_TIPO_EMITENTE_MDFE: TIntegerField
      DisplayLabel = 'Tipo Emitente'
      FieldName = 'EMPN_TIPO_EMITENTE_MDFE'
      Origin = 'EMPN_TIPO_EMITENTE_MDFE'
    end
    object fdqryTB_EMP_CONF_NFEEMPN_NFE_NR_VIAS: TIntegerField
      DisplayLabel = 'Nr Vias'
      FieldName = 'EMPN_NFE_NR_VIAS'
      Origin = 'EMPN_NFE_NR_VIAS'
    end
    object fdqryTB_EMP_CONF_NFEEMPN_NFE_PREVIEW: TStringField
      DisplayLabel = 'Preview impress'#227'o NF-e'
      FieldName = 'EMPN_NFE_PREVIEW'
      Origin = 'EMPN_NFE_PREVIEW'
      Size = 1
    end
    object fdqryTB_EMP_CONF_NFEEMPN_EMAIL_HOST: TStringField
      DisplayLabel = 'Host e-mail'
      FieldName = 'EMPN_EMAIL_HOST'
      Origin = 'EMPN_EMAIL_HOST'
      Size = 100
    end
    object fdqryTB_EMP_CONF_NFEEMPN_EMAIL_PORTA: TStringField
      DisplayLabel = 'Porta e-mail'
      FieldName = 'EMPN_EMAIL_PORTA'
      Origin = 'EMPN_EMAIL_PORTA'
      Size = 10
    end
    object fdqryTB_EMP_CONF_NFEEMPN_EMAIL_USUARIO: TStringField
      DisplayLabel = 'Usu'#225'rio e-mail'
      FieldName = 'EMPN_EMAIL_USUARIO'
      Origin = 'EMPN_EMAIL_USUARIO'
      Size = 100
    end
    object fdqryTB_EMP_CONF_NFEEMPN_EMAIL_SENHA: TStringField
      DisplayLabel = 'Senha e-mail'
      FieldName = 'EMPN_EMAIL_SENHA'
      Origin = 'EMPN_EMAIL_SENHA'
      Size = 40
    end
    object fdqryTB_EMP_CONF_NFEEMPN_EMAIL_ASSUNTO: TStringField
      DisplayLabel = 'Assunto e-mail'
      FieldName = 'EMPN_EMAIL_ASSUNTO'
      Origin = 'EMPN_EMAIL_ASSUNTO'
      Size = 200
    end
    object fdqryTB_EMP_CONF_NFEEMPN_EMAIL_SSL: TStringField
      DisplayLabel = 'SSL e-mail'
      FieldName = 'EMPN_EMAIL_SSL'
      Origin = 'EMPN_EMAIL_SSL'
      Size = 1
    end
    object fdqryTB_EMP_CONF_NFEEMPN_TIPO_CARGA_MDFE: TIntegerField
      DisplayLabel = 'Tipo Carga MDF-e'
      FieldName = 'EMPN_TIPO_CARGA_MDFE'
      Origin = 'EMPN_TIPO_CARGA_MDFE'
    end
    object fdqryTB_EMP_CONF_NFEEMPN_EMAIL_TSL: TStringField
      DisplayLabel = 'TSL e-mail'
      FieldName = 'EMPN_EMAIL_TSL'
      Origin = 'EMPN_EMAIL_TSL'
      Size = 1
    end
    object fdqryTB_EMP_CONF_NFEEMPN_EMAIL_CONFIRMA: TStringField
      DisplayLabel = 'Confirma e-mail'
      FieldName = 'EMPN_EMAIL_CONFIRMA'
      Origin = 'EMPN_EMAIL_CONFIRMA'
      Size = 1
    end
    object fdqryTB_EMP_CONF_NFEEMPN_EMAIL_THREAD: TStringField
      DisplayLabel = 'Thread e-mail'
      FieldName = 'EMPN_EMAIL_THREAD'
      Origin = 'EMPN_EMAIL_THREAD'
      Size = 1
    end
    object fdqryTB_EMP_CONF_NFEEMPN_WS_SSL_TYPE: TStringField
      DisplayLabel = 'WS SSL TYPE'
      FieldName = 'EMPN_WS_SSL_TYPE'
      Origin = 'EMPN_WS_SSL_TYPE'
    end
    object fdqryTB_EMP_CONF_NFEEMPN_CAMPOS_FAT_OBRIG: TStringField
      DisplayLabel = 'Campos Fat. Obrigat'#243'rio'
      FieldName = 'EMPN_CAMPOS_FAT_OBRIG'
      Origin = 'EMPN_CAMPOS_FAT_OBRIG'
      Size = 1
    end
    object fdqryTB_EMP_CONF_NFEEMPN_GERAL_FORMA_EMISSAO_NFCE: TIntegerField
      Alignment = taCenter
      FieldName = 'EMPN_GERAL_FORMA_EMISSAO_NFCE'
      Origin = 'EMPN_GERAL_FORMA_EMISSAO_NFCE'
    end
    object fdqryTB_EMP_CONF_NFEEMPN_MOTIVO_CONT_NFCE: TStringField
      FieldName = 'EMPN_MOTIVO_CONT_NFCE'
      Origin = 'EMPN_MOTIVO_CONT_NFCE'
      Size = 255
    end
    object fdqryTB_EMP_CONF_NFEEMPN_GERAL_SALVAR_RESPOSTA_NFCE: TStringField
      FieldName = 'EMPN_GERAL_SALVAR_RESPOSTA_NFCE'
      Origin = 'EMPN_GERAL_SALVAR_RESPOSTA_NFCE'
      Size = 1
    end
    object fdqryTB_EMP_CONF_NFEEMPN_GERAL_ARQ_RESPOSTA_NFCE: TStringField
      FieldName = 'EMPN_GERAL_ARQ_RESPOSTA_NFCE'
      Origin = 'EMPN_GERAL_ARQ_RESPOSTA_NFCE'
      Size = 100
    end
    object fdqryTB_EMP_CONF_NFEEMPN_MODELO_NFCE: TIntegerField
      FieldName = 'EMPN_MODELO_NFCE'
      Origin = 'EMPN_MODELO_NFCE'
    end
    object fdqryTB_EMP_CONF_NFEEMPN_WS_UF_NFCE: TStringField
      FieldName = 'EMPN_WS_UF_NFCE'
      Origin = 'EMPN_WS_UF_NFCE'
      Size = 2
    end
    object fdqryTB_EMP_CONF_NFEEMPN_WS_AMBIENTE_NFCE: TIntegerField
      FieldName = 'EMPN_WS_AMBIENTE_NFCE'
      Origin = 'EMPN_WS_AMBIENTE_NFCE'
    end
    object fdqryTB_EMP_CONF_NFEEMPN_WS_SSL_TYPE_NFCE: TStringField
      FieldName = 'EMPN_WS_SSL_TYPE_NFCE'
      Origin = 'EMPN_WS_SSL_TYPE_NFCE'
    end
    object fdqryTB_EMP_CONF_NFEEMPN_CSC_NFCE: TStringField
      Alignment = taCenter
      FieldName = 'EMPN_CSC_NFCE'
      Origin = 'EMPN_CSC_NFCE'
      Size = 40
    end
    object fdqryTB_EMP_CONF_NFEEMPN_ID_CSC_NFCE: TStringField
      Alignment = taCenter
      FieldName = 'EMPN_ID_CSC_NFCE'
      Origin = 'EMPN_ID_CSC_NFCE'
    end
    object fdqryTB_EMP_CONF_NFEEMPN_ULTIMO_NSU: TStringField
      FieldName = 'EMPN_ULTIMO_NSU'
      Origin = 'EMPN_ULTIMO_NSU'
      Size = 40
    end
    object fdqryTB_EMP_CONF_NFEEMPN_GERAR_TAG_REPASSE_ICMS: TStringField
      DisplayLabel = 'Gerar Tags Grupo Repasse ICMS'
      FieldName = 'EMPN_GERAR_TAG_REPASSE_ICMS'
      Origin = 'EMPN_GERAR_TAG_REPASSE_ICMS'
      Size = 1
    end
    object fdqryTB_EMP_CONF_NFEEMPN_LOTE_CTE: TIntegerField
      FieldName = 'EMPN_LOTE_CTE'
      Origin = 'EMPN_LOTE_CTE'
    end
    object fdqryTB_EMP_CONF_NFEEMPN_CAMPOS_FAT_OBRIG_NFCE: TStringField
      FieldName = 'EMPN_CAMPOS_FAT_OBRIG_NFCE'
      Origin = 'EMPN_CAMPOS_FAT_OBRIG_NFCE'
      Size = 1
    end
    object fdqryTB_EMP_CONF_NFEEMPN_NFCE_PREVIEW: TStringField
      FieldName = 'EMPN_NFCE_PREVIEW'
      Origin = 'EMPN_NFCE_PREVIEW'
      Size = 1
    end
    object fdqryTB_EMP_CONF_NFEEMPN_COD_NAT_OPER_NFCE: TIntegerField
      FieldName = 'EMPN_COD_NAT_OPER_NFCE'
      Origin = 'EMPN_COD_NAT_OPER_NFCE'
    end
    object fdqryTB_EMP_CONF_NFEEMPN_NFCE_ESCOLHER_IMPRESSORA: TStringField
      FieldName = 'EMPN_NFCE_ESCOLHER_IMPRESSORA'
      Origin = 'EMPN_NFCE_ESCOLHER_IMPRESSORA'
      Size = 1
    end
    object fdqryTB_EMP_CONF_NFEEMPN_NFE_ESCOLHER_IMPRESSORA: TStringField
      FieldName = 'EMPN_NFE_ESCOLHER_IMPRESSORA'
      Origin = 'EMPN_NFE_ESCOLHER_IMPRESSORA'
      Size = 1
    end
    object fdqryTB_EMP_CONF_NFEEMPN_SERIE_NFE: TIntegerField
      FieldName = 'EMPN_SERIE_NFE'
      Origin = 'EMPN_SERIE_NFE'
    end
    object fdqryTB_EMP_CONF_NFEEMPN_NFCE_CALC_PIS_COFINS: TStringField
      FieldName = 'EMPN_NFCE_CALC_PIS_COFINS'
      Origin = 'EMPN_NFCE_CALC_PIS_COFINS'
      Size = 1
    end
    object fdqryTB_EMP_CONF_NFEEMPN_NFCE_PIS_COFINS_PADRAO: TStringField
      FieldName = 'EMPN_NFCE_PIS_COFINS_PADRAO'
      Origin = 'EMPN_NFCE_PIS_COFINS_PADRAO'
      Size = 2
    end
    object fdqryTB_EMP_CONF_NFEEMPN_VENDER_ESTOQUE_NEGATIVO: TStringField
      FieldName = 'EMPN_VENDER_ESTOQUE_NEGATIVO'
      Origin = 'EMPN_VENDER_ESTOQUE_NEGATIVO'
      Size = 1
    end
    object fdqryTB_EMP_CONF_NFEEMPN_CERTIFICADO_SSLLIB: TIntegerField
      FieldName = 'EMPN_CERTIFICADO_SSLLIB'
      Origin = 'EMPN_CERTIFICADO_SSLLIB'
    end
    object fdqryTB_EMP_CONF_NFEEMPN_CERTIFICADO_SSLCRYPTLIB: TIntegerField
      FieldName = 'EMPN_CERTIFICADO_SSLCRYPTLIB'
      Origin = 'EMPN_CERTIFICADO_SSLCRYPTLIB'
    end
    object fdqryTB_EMP_CONF_NFEEMPN_CERTIFICADO_SSLHTTPLIB: TIntegerField
      FieldName = 'EMPN_CERTIFICADO_SSLHTTPLIB'
      Origin = 'EMPN_CERTIFICADO_SSLHTTPLIB'
    end
    object fdqryTB_EMP_CONF_NFEEMPN_CERTIFICADO_SSLXMLSIGNLIB: TIntegerField
      FieldName = 'EMPN_CERTIFICADO_SSLXMLSIGNLIB'
      Origin = 'EMPN_CERTIFICADO_SSLXMLSIGNLIB'
    end
    object fdqryTB_EMP_CONF_NFEEMPN_CERTIFICADO_TIMEOUT: TIntegerField
      FieldName = 'EMPN_CERTIFICADO_TIMEOUT'
      Origin = 'EMPN_CERTIFICADO_TIMEOUT'
    end
    object fdqryTB_EMP_CONF_NFEEMPN_INTERVALO_INUTILIZACAO: TIntegerField
      FieldName = 'EMPN_INTERVALO_INUTILIZACAO'
      Origin = 'EMPN_INTERVALO_INUTILIZACAO'
    end
    object fdqryTB_EMP_CONF_NFEEMPN_ASSINCRONO_SINCRONO: TStringField
      FieldName = 'EMPN_ASSINCRONO_SINCRONO'
      Origin = 'EMPN_ASSINCRONO_SINCRONO'
      Size = 1
    end
    object fdqryTB_EMP_CONF_NFEEMPN_NFCE_IMPRIMIR_GRAVAR: TStringField
      FieldName = 'EMPN_NFCE_IMPRIMIR_GRAVAR'
      Origin = 'EMPN_NFCE_IMPRIMIR_GRAVAR'
      Size = 1
    end
    object fdqryTB_EMP_CONF_NFEEMPN_LOTE_NFE: TIntegerField
      FieldName = 'EMPN_LOTE_NFE'
      Origin = 'EMPN_LOTE_NFE'
    end
    object fdqryTB_EMP_CONF_NFEEMPN_VERSAO_QRCODE: TStringField
      FieldName = 'EMPN_VERSAO_QRCODE'
      Origin = 'EMPN_VERSAO_QRCODE'
      Size = 10
    end
    object fdqryTB_EMP_CONF_NFEEMPN_VERSAO_NFCE: TStringField
      FieldName = 'EMPN_VERSAO_NFCE'
      Origin = 'EMPN_VERSAO_NFCE'
      Size = 10
    end
    object fdqryTB_EMP_CONF_NFEEMPN_VERSAO_NFE: TStringField
      FieldName = 'EMPN_VERSAO_NFE'
      Origin = 'EMPN_VERSAO_NFE'
      Size = 10
    end
    object fdqryTB_EMP_CONF_NFEEMPN_EMAIL_REPLAY: TStringField
      FieldName = 'EMPN_EMAIL_REPLAY'
      Origin = 'EMPN_EMAIL_REPLAY'
      Size = 100
    end
    object fdqryTB_EMP_CONF_NFEEMPN_EMAIL_REPLAY_NOME: TStringField
      FieldName = 'EMPN_EMAIL_REPLAY_NOME'
      Origin = 'EMPN_EMAIL_REPLAY_NOME'
      Size = 100
    end
    object fdqryTB_EMP_CONF_NFEEMPN_CERTIFICADO_VCTO: TDateField
      FieldName = 'EMPN_CERTIFICADO_VCTO'
      Origin = 'EMPN_CERTIFICADO_VCTO'
    end
  end
  object dsTB_EMP_CONF_NFE: TDataSource
    DataSet = fdqryTB_EMP_CONF_NFE
    Left = 369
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
      '    tb_emp_contador.econ_cidade,'
      '    tb_emp_contador.econ_aut_xml'
      'from tb_emp_contador'
      'where '
      '   ('
      '      (tb_emp_contador.econ_empresa = :econ_empresa)'
      '   )')
    Left = 518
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
    object fdqryTB_EMP_CONTADORECON_AUT_XML: TStringField
      FieldName = 'ECON_AUT_XML'
      Origin = 'ECON_AUT_XML'
      Size = 1
    end
  end
  object dsTB_EMP_CONTADOR: TDataSource
    DataSet = fdqryTB_EMP_CONTADOR
    Left = 518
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
    Left = 673
    Top = 121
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
    Left = 673
    Top = 177
  end
  object fdqryTB_EMP_CONF_CADASTROS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEmpresa
    SQL.Strings = (
      'select *'
      'from tb_emp_conf_cadastros'
      'where '
      '   ('
      '      (tb_emp_conf_cadastros.empc_empresa = :empc_empresa)'
      '   )')
    Left = 75
    Top = 229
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
    object fdqryTB_EMP_CONF_CADASTROSEMPC_AUMENTO_TABLET: TBCDField
      DisplayLabel = 'Aumento Tablet (%)'
      FieldName = 'EMPC_AUMENTO_TABLET'
      Origin = 'EMPC_AUMENTO_TABLET'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_REC_PLANO_CONTAS: TIntegerField
      DisplayLabel = 'Plano Contas Recebimentos'
      FieldName = 'EMPC_REC_PLANO_CONTAS'
      Origin = 'EMPC_REC_PLANO_CONTAS'
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_REC_CAIXA: TIntegerField
      DisplayLabel = 'Caixa Recebimentos'
      FieldName = 'EMPC_REC_CAIXA'
      Origin = 'EMPC_REC_CAIXA'
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_PAG_PLANO_CONTAS: TIntegerField
      DisplayLabel = 'Plano de Contas Pagamentos'
      FieldName = 'EMPC_PAG_PLANO_CONTAS'
      Origin = 'EMPC_PAG_PLANO_CONTAS'
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_PAG_CAIXA: TIntegerField
      DisplayLabel = 'Caixa Pagamentos'
      FieldName = 'EMPC_PAG_CAIXA'
      Origin = 'EMPC_PAG_CAIXA'
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_ESTOQUE_LOJA: TStringField
      DisplayLabel = 'Estoque Loja'
      FieldName = 'EMPC_ESTOQUE_LOJA'
      Origin = 'EMPC_ESTOQUE_LOJA'
      Size = 1
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_ESTOQUE_DEPOSITO: TStringField
      DisplayLabel = 'Estoque Dep'#243'sito'
      FieldName = 'EMPC_ESTOQUE_DEPOSITO'
      Origin = 'EMPC_ESTOQUE_DEPOSITO'
      Size = 1
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_VALIDAR_DADOS_FISCAIS: TStringField
      DisplayLabel = 'Validar Dados Fiscais'
      FieldName = 'EMPC_VALIDAR_DADOS_FISCAIS'
      Origin = 'EMPC_VALIDAR_DADOS_FISCAIS'
      Size = 1
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_PIS_CST_SAI: TStringField
      DisplayLabel = 'PIS CST Sa'#237'da'
      FieldName = 'EMPC_PIS_CST_SAI'
      Origin = 'EMPC_PIS_CST_SAI'
      Size = 2
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_PIS_CST_ENT: TStringField
      DisplayLabel = 'PIS CST Ent'
      FieldName = 'EMPC_PIS_CST_ENT'
      Origin = 'EMPC_PIS_CST_ENT'
      Size = 2
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_COFINS_CST_SAI: TStringField
      DisplayLabel = 'COFINS CST Sa'#237'da'
      FieldName = 'EMPC_COFINS_CST_SAI'
      Origin = 'EMPC_COFINS_CST_SAI'
      Size = 2
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_COFINS_CST_ENT: TStringField
      DisplayLabel = 'COFINS CST Ent'
      FieldName = 'EMPC_COFINS_CST_ENT'
      Origin = 'EMPC_COFINS_CST_ENT'
      Size = 2
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_PIS_ALIQ_SAI: TBCDField
      DisplayLabel = 'PIS Aliq. Sa'#237'da'
      FieldName = 'EMPC_PIS_ALIQ_SAI'
      Origin = 'EMPC_PIS_ALIQ_SAI'
      Precision = 18
      Size = 2
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_PIS_ALIQ_ENT: TBCDField
      DisplayLabel = 'PIS Aliq. Ent'
      FieldName = 'EMPC_PIS_ALIQ_ENT'
      Origin = 'EMPC_PIS_ALIQ_ENT'
      Precision = 18
      Size = 2
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_COFINS_ALIQ_SAI: TBCDField
      DisplayLabel = 'COFINS Aliq. Sa'#237'da'
      FieldName = 'EMPC_COFINS_ALIQ_SAI'
      Origin = 'EMPC_COFINS_ALIQ_SAI'
      Precision = 18
      Size = 2
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_COFINS_ALIQ_ENT: TBCDField
      DisplayLabel = 'COFINS Aliq. Ent'
      FieldName = 'EMPC_COFINS_ALIQ_ENT'
      Origin = 'EMPC_COFINS_ALIQ_ENT'
      Precision = 18
      Size = 2
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_IPI_CST: TStringField
      DisplayLabel = 'IPI CST'
      FieldName = 'EMPC_IPI_CST'
      Origin = 'EMPC_IPI_CST'
      Size = 2
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_IPI_ALIQ: TBCDField
      DisplayLabel = 'IPI Aliq.'
      FieldName = 'EMPC_IPI_ALIQ'
      Origin = 'EMPC_IPI_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_REC_JUROS: TBCDField
      DisplayLabel = 'Juros por dia de Atraso (%)'
      FieldName = 'EMPC_REC_JUROS'
      Origin = 'EMPC_REC_JUROS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_MARKUP_MAXIMO: TBCDField
      DisplayLabel = 'Markup M'#225'ximo'
      FieldName = 'EMPC_MARKUP_MAXIMO'
      Origin = 'EMPC_MARKUP_MAXIMO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_MARKUP_MINIMO: TBCDField
      DisplayLabel = 'Markup M'#237'nimo'
      FieldName = 'EMPC_MARKUP_MINIMO'
      Origin = 'EMPC_MARKUP_MINIMO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_REC_MULTA: TBCDField
      DisplayLabel = 'Multa por Atraso (%)'
      FieldName = 'EMPC_REC_MULTA'
      Origin = 'EMPC_REC_MULTA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_VALIDAR_CAIXA: TStringField
      DisplayLabel = 'Validar Caixa'
      FieldName = 'EMPC_VALIDAR_CAIXA'
      Origin = 'EMPC_VALIDAR_CAIXA'
      Size = 1
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_CAIXA_PADRAO: TIntegerField
      DisplayLabel = 'Caixa Padr'#227'o'
      FieldName = 'EMPC_CAIXA_PADRAO'
      Origin = 'EMPC_CAIXA_PADRAO'
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_EST_LOJA: TIntegerField
      DisplayLabel = 'Conta Estoque Loja'
      FieldName = 'EMPC_CONTA_EST_LOJA'
      Origin = 'EMPC_CONTA_EST_LOJA'
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_EST_DEP: TIntegerField
      DisplayLabel = 'Conta Estoque Dep'#243'sito'
      FieldName = 'EMPC_CONTA_EST_DEP'
      Origin = 'EMPC_CONTA_EST_DEP'
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CUSTO_LOJA: TIntegerField
      DisplayLabel = 'Conta Custo Loja'
      FieldName = 'EMPC_CONTA_CUSTO_LOJA'
      Origin = 'EMPC_CONTA_CUSTO_LOJA'
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CUSTO_DEP: TIntegerField
      DisplayLabel = 'Conta Custo Dep'#243'sito'
      FieldName = 'EMPC_CONTA_CUSTO_DEP'
      Origin = 'EMPC_CONTA_CUSTO_DEP'
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_MORA_JUROS: TIntegerField
      DisplayLabel = 'Conta Mora Juros Recebidos'
      FieldName = 'EMPC_CONTA_MORA_JUROS'
      Origin = 'EMPC_CONTA_MORA_JUROS'
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CHEQUE_REC: TIntegerField
      DisplayLabel = 'Conta Cheques Recebidos'
      FieldName = 'EMPC_CONTA_CHEQUE_REC'
      Origin = 'EMPC_CONTA_CHEQUE_REC'
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CREDITO_CLI: TIntegerField
      DisplayLabel = 'Conta Cr'#233'dito Cliente'
      FieldName = 'EMPC_CONTA_CREDITO_CLI'
      Origin = 'EMPC_CONTA_CREDITO_CLI'
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_MORA_JUROS_PG: TIntegerField
      DisplayLabel = 'Conta Mora / Juros Pagos'
      FieldName = 'EMPC_CONTA_MORA_JUROS_PG'
      Origin = 'EMPC_CONTA_MORA_JUROS_PG'
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CHEQUE_EMIT: TIntegerField
      DisplayLabel = 'Conta Cheque Emitido'
      FieldName = 'EMPC_CONTA_CHEQUE_EMIT'
      Origin = 'EMPC_CONTA_CHEQUE_EMIT'
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_CREDITO_FORN: TIntegerField
      DisplayLabel = 'Conta Cr'#233'dito Fornecedor'
      FieldName = 'EMPC_CONTA_CREDITO_FORN'
      Origin = 'EMPC_CONTA_CREDITO_FORN'
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_DESC_REC: TIntegerField
      DisplayLabel = 'Conta Desc. Recebido'
      FieldName = 'EMPC_CONTA_DESC_REC'
      Origin = 'EMPC_CONTA_DESC_REC'
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_DESC_CONCEDIDO: TIntegerField
      DisplayLabel = 'Conta Desc. Concedido'
      FieldName = 'EMPC_CONTA_DESC_CONCEDIDO'
      Origin = 'EMPC_CONTA_DESC_CONCEDIDO'
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_RESIDUO_REC: TIntegerField
      DisplayLabel = 'Conta Res'#237'duo Recebido'
      FieldName = 'EMPC_CONTA_RESIDUO_REC'
      Origin = 'EMPC_CONTA_RESIDUO_REC'
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_RESIDUO_PAG: TIntegerField
      DisplayLabel = 'Conta Res'#237'duo Pago'
      FieldName = 'EMPC_CONTA_RESIDUO_PAG'
      Origin = 'EMPC_CONTA_RESIDUO_PAG'
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_CONTA_DESP_BANCARIA: TIntegerField
      DisplayLabel = 'Conta Desp. Banc'#225'ria'
      FieldName = 'EMPC_CONTA_DESP_BANCARIA'
      Origin = 'EMPC_CONTA_DESP_BANCARIA'
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_CAMINHO_FOTOS_PROD: TStringField
      DisplayLabel = 'Caminho Fotos'
      FieldName = 'EMPC_CAMINHO_FOTOS_PROD'
      Origin = 'EMPC_CAMINHO_FOTOS_PROD'
      Size = 500
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_INFORMAR_COD_PRODUTO: TStringField
      DisplayLabel = 'Informar C'#243'digo Produto'
      FieldName = 'EMPC_INFORMAR_COD_PRODUTO'
      Origin = 'EMPC_INFORMAR_COD_PRODUTO'
      Size = 1
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_VALOR_DOLLAR: TBCDField
      DisplayLabel = 'Valor Dollar'
      FieldName = 'EMPC_VALOR_DOLLAR'
      Origin = 'EMPC_VALOR_DOLLAR'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_CLI_FOR_UNIFICADOS: TStringField
      DisplayLabel = 'Unificados'
      FieldName = 'EMPC_CLI_FOR_UNIFICADOS'
      Origin = 'EMPC_CLI_FOR_UNIFICADOS'
      Size = 1
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_OBRIGAR_PLANO_CONTAS: TStringField
      DisplayLabel = 'Obrigar Plano de Contas'
      FieldName = 'EMPC_OBRIGAR_PLANO_CONTAS'
      Origin = 'EMPC_OBRIGAR_PLANO_CONTAS'
      Size = 1
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_TIPO_PLANO_CONTAS: TStringField
      FieldName = 'EMPC_TIPO_PLANO_CONTAS'
      Origin = 'EMPC_TIPO_PLANO_CONTAS'
      Size = 1
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_EXLCUIR_ICMS_BC: TStringField
      FieldName = 'EMPC_EXLCUIR_ICMS_BC'
      Origin = 'EMPC_EXLCUIR_ICMS_BC'
      Size = 1
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_PERC_ATACADO_SEMIJOIAS: TBCDField
      FieldName = 'EMPC_PERC_ATACADO_SEMIJOIAS'
      Origin = 'EMPC_PERC_ATACADO_SEMIJOIAS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_PERC_VAREJO_SEMIJOIAS: TBCDField
      FieldName = 'EMPC_PERC_VAREJO_SEMIJOIAS'
      Origin = 'EMPC_PERC_VAREJO_SEMIJOIAS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_EXP_EMPRESA: TIntegerField
      FieldName = 'EMPC_EXP_EMPRESA'
      Origin = 'EMPC_EXP_EMPRESA'
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_EXP_CLIENTE: TIntegerField
      FieldName = 'EMPC_EXP_CLIENTE'
      Origin = 'EMPC_EXP_CLIENTE'
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_EXP_NAT_OPER: TIntegerField
      FieldName = 'EMPC_EXP_NAT_OPER'
      Origin = 'EMPC_EXP_NAT_OPER'
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_EXP_VENDEDOR: TIntegerField
      FieldName = 'EMPC_EXP_VENDEDOR'
      Origin = 'EMPC_EXP_VENDEDOR'
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_EXP_CONFERENTE: TIntegerField
      FieldName = 'EMPC_EXP_CONFERENTE'
      Origin = 'EMPC_EXP_CONFERENTE'
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_EXP_CAMINHO_EMP_ANTIGA: TStringField
      FieldName = 'EMPC_EXP_CAMINHO_EMP_ANTIGA'
      Origin = 'EMPC_EXP_CAMINHO_EMP_ANTIGA'
      Size = 255
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_EXP_CAMINHO_EMP_NOVA: TStringField
      FieldName = 'EMPC_EXP_CAMINHO_EMP_NOVA'
      Origin = 'EMPC_EXP_CAMINHO_EMP_NOVA'
      Size = 255
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_DESC_ICMS_CUSTO_MEDIO: TStringField
      FieldName = 'EMPC_DESC_ICMS_CUSTO_MEDIO'
      Origin = 'EMPC_DESC_ICMS_CUSTO_MEDIO'
      Size = 1
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_PERC_SHOP_SEMIJOIAS: TBCDField
      FieldName = 'EMPC_PERC_SHOP_SEMIJOIAS'
      Origin = 'EMPC_PERC_SHOP_SEMIJOIAS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_USAR_PRECO_PRAZO: TStringField
      FieldName = 'EMPC_USAR_PRECO_PRAZO'
      Origin = 'EMPC_USAR_PRECO_PRAZO'
      Size = 1
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_INICIO_RET: TDateField
      FieldName = 'EMPC_INICIO_RET'
      Origin = 'EMPC_INICIO_RET'
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_BASE_CUSTO_MEDIO_RET: TIntegerField
      FieldName = 'EMPC_BASE_CUSTO_MEDIO_RET'
      Origin = 'EMPC_BASE_CUSTO_MEDIO_RET'
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_USA_RET: TStringField
      FieldName = 'EMPC_USA_RET'
      Origin = 'EMPC_USA_RET'
      Size = 1
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_QUAL_PRECO_RET: TStringField
      FieldName = 'EMPC_QUAL_PRECO_RET'
      Origin = 'EMPC_QUAL_PRECO_RET'
      Size = 1
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_BUSCA_CEP: TIntegerField
      FieldName = 'EMPC_BUSCA_CEP'
      Origin = 'EMPC_BUSCA_CEP'
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_WHATSUP_IP: TStringField
      FieldName = 'EMPC_WHATSUP_IP'
      Origin = 'EMPC_WHATSUP_IP'
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_WHATSUP_PASTA: TStringField
      FieldName = 'EMPC_WHATSUP_PASTA'
      Origin = 'EMPC_WHATSUP_PASTA'
      Size = 500
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_WHATSUP_PORTA: TStringField
      FieldName = 'EMPC_WHATSUP_PORTA'
      Origin = 'EMPC_WHATSUP_PORTA'
      Size = 10
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_WHATSUP_TIPO: TStringField
      FieldName = 'EMPC_WHATSUP_TIPO'
      Origin = 'EMPC_WHATSUP_TIPO'
      Size = 1
    end
    object fdqryTB_EMP_CONF_CADASTROSEMPC_TOKEN_HUBDEV: TStringField
      FieldName = 'EMPC_TOKEN_HUBDEV'
      Origin = 'EMPC_TOKEN_HUBDEV'
      Size = 100
    end
  end
  object dsTB_EMP_CONF_CADASTROS: TDataSource
    DataSet = fdqryTB_EMP_CONF_CADASTROS
    Left = 75
    Top = 285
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
    Left = 233
    Top = 229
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
    Left = 233
    Top = 285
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
  object fdqryTB_CONFIG_TABLET: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEmpresa
    SQL.Strings = (
      'select '
      '    tb_config_tablet.ctb_empresa,'
      '    tb_config_tablet.ctb_desconto_max,'
      '    tb_config_tablet.ctb_acrescimo_max,'
      '    tb_config_tablet.ctb_pedido_min,'
      '    tb_config_tablet.ctb_limite_sinc,'
      '    tb_config_tablet.ctb_bloquear_pedido'
      'from tb_config_tablet'
      'where '
      '   ('
      '      (tb_config_tablet.ctb_empresa = :ctb_empresa)'
      '   )')
    Left = 369
    Top = 229
    ParamData = <
      item
        Name = 'CTB_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_CONFIG_TABLETCTB_EMPRESA: TIntegerField
      FieldName = 'CTB_EMPRESA'
      Origin = 'CTB_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CONFIG_TABLETCTB_DESCONTO_MAX: TBCDField
      FieldName = 'CTB_DESCONTO_MAX'
      Origin = 'CTB_DESCONTO_MAX'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONFIG_TABLETCTB_ACRESCIMO_MAX: TBCDField
      FieldName = 'CTB_ACRESCIMO_MAX'
      Origin = 'CTB_ACRESCIMO_MAX'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONFIG_TABLETCTB_PEDIDO_MIN: TBCDField
      FieldName = 'CTB_PEDIDO_MIN'
      Origin = 'CTB_PEDIDO_MIN'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONFIG_TABLETCTB_BLOQUEAR_PEDIDO: TStringField
      DisplayLabel = 'Bloquear Pedido'
      FieldName = 'CTB_BLOQUEAR_PEDIDO'
      Origin = 'CTB_BLOQUEAR_PEDIDO'
      Size = 1
    end
    object fdqryTB_CONFIG_TABLETCTB_LIMITE_SINC: TIntegerField
      DisplayLabel = 'Dias Limite Sincronizar Tablet'
      FieldName = 'CTB_LIMITE_SINC'
      Origin = 'CTB_LIMITE_SINC'
    end
  end
  object dsTB_CONFIG_TABLET: TDataSource
    DataSet = fdqryTB_CONFIG_TABLET
    Left = 369
    Top = 285
  end
  object ACBrNFe: TACBrNFe
    Configuracoes.Geral.SSLLib = libCustom
    Configuracoes.Geral.SSLCryptLib = cryWinCrypt
    Configuracoes.Geral.SSLHttpLib = httpWinHttp
    Configuracoes.Geral.SSLXmlSignLib = xsNone
    Configuracoes.Geral.FormatoAlerta = 'TAG:%TAGNIVEL% ID:%ID%/%TAG%(%DESCRICAO%) - %MSG%.'
    Configuracoes.Geral.VersaoQRCode = veqr000
    Configuracoes.Arquivos.OrdenacaoPath = <>
    Configuracoes.WebServices.UF = 'SP'
    Configuracoes.WebServices.AguardarConsultaRet = 0
    Configuracoes.WebServices.QuebradeLinha = '|'
    Configuracoes.RespTec.IdCSRT = 0
    Left = 160
    Top = 48
  end
  object fdqryTB_EMP_RESP_TECNICO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEmpresa
    SQL.Strings = (
      'select *'
      'from tb_emp_resp_tecnico'
      'where '
      '   ('
      '      (tb_emp_resp_tecnico.emrt_empresa = :emrt_empresa)'
      '   )')
    Left = 518
    Top = 229
    ParamData = <
      item
        Name = 'EMRT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_EMP_RESP_TECNICOEMRT_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'EMRT_EMPRESA'
      Origin = 'EMRT_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_EMP_RESP_TECNICOEMRT_CNPJ: TStringField
      DisplayLabel = 'CNPJ Respons'#225'vel T'#233'cnico'
      FieldName = 'EMRT_CNPJ'
      Origin = 'EMRT_CNPJ'
      Size = 14
    end
    object fdqryTB_EMP_RESP_TECNICOEMRT_NOME: TStringField
      DisplayLabel = 'Nome Respons'#225'vel T'#233'cnico'
      FieldName = 'EMRT_NOME'
      Origin = 'EMRT_NOME'
      Size = 60
    end
    object fdqryTB_EMP_RESP_TECNICOEMRT_EMAIL: TStringField
      DisplayLabel = 'E-mail Respons'#225'vel T'#233'cnico'
      FieldName = 'EMRT_EMAIL'
      Origin = 'EMRT_EMAIL'
      Size = 60
    end
    object fdqryTB_EMP_RESP_TECNICOEMRT_TELEFONE: TStringField
      DisplayLabel = 'Telefone Respons'#225'vel T'#233'cnico'
      FieldName = 'EMRT_TELEFONE'
      Origin = 'EMRT_TELEFONE'
      Size = 14
    end
    object fdqryTB_EMP_RESP_TECNICOEMRT_ID_CSRT: TIntegerField
      DisplayLabel = 'Id. CSRT'
      FieldName = 'EMRT_ID_CSRT'
      Origin = 'EMRT_ID_CSRT'
    end
    object fdqryTB_EMP_RESP_TECNICOEMRT_CSRT: TStringField
      DisplayLabel = 'CSRT'
      FieldName = 'EMRT_CSRT'
      Origin = 'EMRT_CSRT'
      Size = 100
    end
  end
  object dsTB_EMP_RESP_TECNICO: TDataSource
    DataSet = fdqryTB_EMP_RESP_TECNICO
    Left = 518
    Top = 285
  end
  object fdqryTB_EMP_SERVIDOR_REMOTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEmpresa
    SQL.Strings = (
      'select '
      '    tb_emp_servidor_remoto.emsr_empresa,'
      '    tb_emp_servidor_remoto.emsr_endereco_acesso,'
      '    tb_emp_servidor_remoto.emsr_porta_acesso,'
      '    tb_emp_servidor_remoto.emsr_sinc_dados_produto,'
      '    tb_emp_servidor_remoto.emsr_sinc_preco_custo,'
      '    tb_emp_servidor_remoto.emsr_sinc_preco_venda'
      'from tb_emp_servidor_remoto'
      'where '
      '   ('
      '      (tb_emp_servidor_remoto.emsr_empresa = :emsr_empresa)'
      '   )')
    Left = 843
    Top = 121
    ParamData = <
      item
        Name = 'EMSR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_EMP_SERVIDOR_REMOTOEMSR_EMPRESA: TIntegerField
      FieldName = 'EMSR_EMPRESA'
      Origin = 'EMSR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_EMP_SERVIDOR_REMOTOEMSR_ENDERECO_ACESSO: TStringField
      FieldName = 'EMSR_ENDERECO_ACESSO'
      Origin = 'EMSR_ENDERECO_ACESSO'
      Size = 200
    end
    object fdqryTB_EMP_SERVIDOR_REMOTOEMSR_PORTA_ACESSO: TStringField
      FieldName = 'EMSR_PORTA_ACESSO'
      Origin = 'EMSR_PORTA_ACESSO'
      Size = 10
    end
    object fdqryTB_EMP_SERVIDOR_REMOTOEMSR_SINC_DADOS_PRODUTO: TStringField
      FieldName = 'EMSR_SINC_DADOS_PRODUTO'
      Origin = 'EMSR_SINC_DADOS_PRODUTO'
      Size = 10
    end
    object fdqryTB_EMP_SERVIDOR_REMOTOEMSR_SINC_PRECO_CUSTO: TStringField
      FieldName = 'EMSR_SINC_PRECO_CUSTO'
      Origin = 'EMSR_SINC_PRECO_CUSTO'
      Size = 10
    end
    object fdqryTB_EMP_SERVIDOR_REMOTOEMSR_SINC_PRECO_VENDA: TStringField
      FieldName = 'EMSR_SINC_PRECO_VENDA'
      Origin = 'EMSR_SINC_PRECO_VENDA'
      Size = 10
    end
  end
  object dsTB_EMP_SERVIDOR_REMOTO: TDataSource
    DataSet = fdqryTB_EMP_SERVIDOR_REMOTO
    Left = 843
    Top = 177
  end
  object fdqryLISTA_IE_ST: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEmpresa
    SQL.Strings = (
      'select '
      '    tb_ie_substituto.ies_empresa,'
      '    tb_ie_substituto.ies_estado,'
      '    tb_ie_substituto.ies_ie_st'
      'from tb_ie_substituto'
      'where'
      '    (tb_ie_substituto.ies_empresa = :ies_empresa)'
      'order by tb_ie_substituto.ies_estado')
    Left = 673
    Top = 230
    ParamData = <
      item
        Name = 'IES_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_IE_STIES_ESTADO: TStringField
      DisplayLabel = 'Estado'
      FieldName = 'IES_ESTADO'
      Origin = 'IES_ESTADO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 2
    end
    object fdqryLISTA_IE_STIES_IE_ST: TStringField
      DisplayLabel = 'Inscri'#231#227'o Estadual do Substituto'
      FieldName = 'IES_IE_ST'
      Origin = 'IES_IE_ST'
      Required = True
      Size = 18
    end
  end
  object dsLISTA_IE_ST: TDataSource
    DataSet = fdqryLISTA_IE_ST
    Left = 673
    Top = 286
  end
  object fdqryTB_EMP_CONF_IMENDES: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEmpresa
    SQL.Strings = (
      'select '
      '    tb_emp_conf_imendes.*'
      'from tb_emp_conf_imendes'
      'where '
      '   ('
      '      (tb_emp_conf_imendes.empi_empresa = :empi_empresa)'
      '   )')
    Left = 832
    Top = 242
    ParamData = <
      item
        Name = 'EMPI_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_EMP_CONF_IMENDESEMPI_EMPRESA: TIntegerField
      FieldName = 'EMPI_EMPRESA'
      Origin = 'EMPI_EMPRESA'
      Required = True
    end
    object fdqryTB_EMP_CONF_IMENDESEMPI_CNPJ: TStringField
      FieldName = 'EMPI_CNPJ'
      Origin = 'EMPI_CNPJ'
      Size = 14
    end
    object fdqryTB_EMP_CONF_IMENDESEMPI_LOGIN: TStringField
      FieldName = 'EMPI_LOGIN'
      Origin = 'EMPI_LOGIN'
      Size = 14
    end
    object fdqryTB_EMP_CONF_IMENDESEMPI_SENHA: TStringField
      FieldName = 'EMPI_SENHA'
      Origin = 'EMPI_SENHA'
      Size = 30
    end
    object fdqryTB_EMP_CONF_IMENDESEMPI_AMBIENTE: TIntegerField
      FieldName = 'EMPI_AMBIENTE'
      Origin = 'EMPI_AMBIENTE'
    end
    object fdqryTB_EMP_CONF_IMENDESEMPI_QTDE_REG: TIntegerField
      FieldName = 'EMPI_QTDE_REG'
      Origin = 'EMPI_QTDE_REG'
    end
    object fdqryTB_EMP_CONF_IMENDESEMPI_TOKEN: TStringField
      FieldName = 'EMPI_TOKEN'
      Origin = 'EMPI_TOKEN'
      Size = 255
    end
    object fdqryTB_EMP_CONF_IMENDESEMPI_ATIVAR: TStringField
      FieldName = 'EMPI_ATIVAR'
      Origin = 'EMPI_ATIVAR'
      Size = 1
    end
    object fdqryTB_EMP_CONF_IMENDESEMPI_ULT_CONSULTA: TDateField
      FieldName = 'EMPI_ULT_CONSULTA'
      Origin = 'EMPI_ULT_CONSULTA'
    end
    object fdqryTB_EMP_CONF_IMENDESEMPI_REGIME_ESPECIAL: TStringField
      FieldName = 'EMPI_REGIME_ESPECIAL'
      Origin = 'EMPI_REGIME_ESPECIAL'
      Size = 30
    end
    object fdqryTB_EMP_CONF_IMENDESEMPI_TIPO_REGIME_NORMAL: TIntegerField
      FieldName = 'EMPI_TIPO_REGIME_NORMAL'
      Origin = 'EMPI_TIPO_REGIME_NORMAL'
    end
  end
  object dsTB_EMP_CONF_IMENDES: TDataSource
    DataSet = fdqryTB_EMP_CONF_IMENDES
    Left = 832
    Top = 298
  end
end
