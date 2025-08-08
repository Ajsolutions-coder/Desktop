object DMTransportador: TDMTransportador
  Height = 811
  Width = 1068
  object fdtransTransportador: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 40
  end
  object fdqryLISTA_TRANSPORTADOR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtransTransportador
    SQL.Strings = (
      'select '
      '    tb_transportador.transp_empresa,'
      '    tb_transportador.transp_id,'
      '    tb_transportador.transp_rsocial_nome,'
      '    tb_transportador.transp_fantasia,'
      '    tb_transportador.transp_cpf_cnpj,'
      '    tb_transportador.transp_ie_rg,'
      '    tb_transportador.transp_dt_cadastro,'
      '    tb_transportador.transp_email,'
      '    tb_transportador.transp_endereco,'
      '    tb_transportador.transp_telefone,'
      '    tb_transportador.transp_celular,'
      '    tb_transportador.transp_fax,'
      '    tb_transportador.transp_contato,'
      '    tb_transportador.transp_cidade,'
      '    tb_transportador.transp_obs,'
      '    tb_transportador.transp_tipo_pessoa,'
      '    tb_transportador.transp_placa,'
      '    tb_transportador.transp_status,'
      '    tb_transportador.transp_cep,'
      '    tb_transportador.transp_numero,'
      '    tb_transportador.transp_complemento,'
      '    tb_transportador.transp_bairro'
      'from tb_transportador'
      'where '
      '   ('
      '      (tb_transportador.transp_empresa = :transp_empresa)'
      '   )'
      'order by tb_transportador.transp_id desc')
    Left = 80
    Top = 120
    ParamData = <
      item
        Name = 'TRANSP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_TRANSPORTADORTRANSP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'TRANSP_ID'
      Origin = 'TRANSP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_TRANSPORTADORTRANSP_EMPRESA: TIntegerField
      DisplayLabel = 'EMPRESA'
      FieldName = 'TRANSP_EMPRESA'
      Origin = 'TRANSP_EMPRESA'
      Required = True
    end
    object fdqryLISTA_TRANSPORTADORTRANSP_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'TRANSP_RSOCIAL_NOME'
      Origin = 'TRANSP_RSOCIAL_NOME'
      Size = 150
    end
    object fdqryLISTA_TRANSPORTADORTRANSP_FANTASIA: TStringField
      DisplayLabel = 'Nome Fantasia / Apelido'
      FieldName = 'TRANSP_FANTASIA'
      Origin = 'TRANSP_FANTASIA'
      Size = 150
    end
    object fdqryLISTA_TRANSPORTADORTRANSP_CPF_CNPJ: TStringField
      DisplayLabel = 'CNPJ / CPF'
      FieldName = 'TRANSP_CPF_CNPJ'
      Origin = 'TRANSP_CPF_CNPJ'
      Size = 14
    end
    object fdqryLISTA_TRANSPORTADORTRANSP_IE_RG: TStringField
      DisplayLabel = 'INSCRI'#199#195'O / RG'
      FieldName = 'TRANSP_IE_RG'
      Origin = 'TRANSP_IE_RG'
      Size = 18
    end
    object fdqryLISTA_TRANSPORTADORTRANSP_DT_CADASTRO: TDateField
      DisplayLabel = 'DATA DE CADASTRO'
      FieldName = 'TRANSP_DT_CADASTRO'
      Origin = 'TRANSP_DT_CADASTRO'
    end
    object fdqryLISTA_TRANSPORTADORTRANSP_EMAIL: TStringField
      DisplayLabel = 'E-MAIL'
      FieldName = 'TRANSP_EMAIL'
      Origin = 'TRANSP_EMAIL'
      Size = 50
    end
    object fdqryLISTA_TRANSPORTADORTRANSP_ENDERECO: TStringField
      DisplayLabel = 'ENDERE'#199'O'
      FieldName = 'TRANSP_ENDERECO'
      Origin = 'TRANSP_ENDERECO'
      Size = 200
    end
    object fdqryLISTA_TRANSPORTADORTRANSP_FAX: TStringField
      DisplayLabel = 'FAX'
      FieldName = 'TRANSP_FAX'
      Origin = 'TRANSP_FAX'
      Size = 10
    end
    object fdqryLISTA_TRANSPORTADORTRANSP_CIDADE: TIntegerField
      DisplayLabel = 'CIDADE'
      FieldName = 'TRANSP_CIDADE'
      Origin = 'TRANSP_CIDADE'
    end
    object fdqryLISTA_TRANSPORTADORTRANSP_OBS: TStringField
      DisplayLabel = 'OBSERVA'#199#195'O'
      FieldName = 'TRANSP_OBS'
      Origin = 'TRANSP_OBS'
      Size = 200
    end
    object fdqryLISTA_TRANSPORTADORTRANSP_TIPO_PESSOA: TStringField
      DisplayLabel = 'TIPO PESSOA'
      FieldName = 'TRANSP_TIPO_PESSOA'
      Origin = 'TRANSP_TIPO_PESSOA'
      FixedChar = True
      Size = 1
    end
    object fdqryLISTA_TRANSPORTADORTRANSP_PLACA: TStringField
      DisplayLabel = 'PLACA'
      FieldName = 'TRANSP_PLACA'
      Origin = 'TRANSP_PLACA'
      FixedChar = True
      Size = 7
    end
    object fdqryLISTA_TRANSPORTADORTRANSP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'TRANSP_STATUS'
      Origin = 'TRANSP_STATUS'
      FixedChar = True
      Size = 1
    end
    object fdqryLISTA_TRANSPORTADORTRANSP_CEP: TStringField
      FieldName = 'TRANSP_CEP'
      Origin = 'TRANSP_CEP'
      FixedChar = True
      Size = 8
    end
    object fdqryLISTA_TRANSPORTADORTRANSP_NUMERO: TStringField
      FieldName = 'TRANSP_NUMERO'
      Origin = 'TRANSP_NUMERO'
      Size = 10
    end
    object fdqryLISTA_TRANSPORTADORTRANSP_COMPLEMENTO: TStringField
      FieldName = 'TRANSP_COMPLEMENTO'
      Origin = 'TRANSP_COMPLEMENTO'
      Size = 40
    end
    object fdqryLISTA_TRANSPORTADORTRANSP_BAIRRO: TStringField
      FieldName = 'TRANSP_BAIRRO'
      Origin = 'TRANSP_BAIRRO'
      Size = 40
    end
    object fdqryLISTA_TRANSPORTADORTRANSP_CONTATO: TStringField
      FieldName = 'TRANSP_CONTATO'
      Origin = 'TRANSP_CONTATO'
      Size = 60
    end
    object fdqryLISTA_TRANSPORTADORTRANSP_TELEFONE: TStringField
      FieldName = 'TRANSP_TELEFONE'
      Origin = 'TRANSP_TELEFONE'
    end
    object fdqryLISTA_TRANSPORTADORTRANSP_CELULAR: TStringField
      FieldName = 'TRANSP_CELULAR'
      Origin = 'TRANSP_CELULAR'
    end
  end
  object dtsLISTA_TRANSPORTADOR: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_TRANSPORTADOR
    Left = 80
    Top = 200
  end
  object fdqryTB_TRANSPORTADOR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtransTransportador
    SQL.Strings = (
      'select '
      '    tb_transportador.transp_empresa,'
      '    tb_transportador.transp_id,'
      '    tb_transportador.transp_rsocial_nome,'
      '    tb_transportador.transp_fantasia,'
      '    tb_transportador.transp_cpf_cnpj,'
      '    tb_transportador.transp_ie_rg,'
      '    tb_transportador.transp_dt_cadastro,'
      '    tb_transportador.transp_email,'
      '    tb_transportador.transp_endereco,'
      '    tb_transportador.transp_telefone,'
      '    tb_transportador.transp_celular,'
      '    tb_transportador.transp_fax,'
      '    tb_transportador.transp_contato,'
      '    tb_transportador.transp_cidade,'
      '    tb_transportador.transp_obs,'
      '    tb_transportador.transp_tipo_pessoa,'
      '    tb_transportador.transp_placa,'
      '    tb_transportador.transp_placa_uf,'
      '    tb_transportador.transp_status,'
      '    tb_transportador.transp_cep,'
      '    tb_transportador.transp_numero,'
      '    tb_transportador.transp_complemento,'
      '    tb_transportador.transp_bairro'
      'from tb_transportador'
      'where '
      '   ('
      '      (tb_transportador.transp_id = :transp_id)'
      '   and '
      '      (tb_transportador.transp_empresa = :transp_empresa)'
      '   )'
      'order by tb_transportador.transp_id')
    Left = 232
    Top = 120
    ParamData = <
      item
        Name = 'TRANSP_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TRANSP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_TRANSPORTADORTRANSP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'TRANSP_ID'
      Origin = 'TRANSP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_TRANSPORTADORTRANSP_EMPRESA: TIntegerField
      DisplayLabel = 'EMPRESA'
      FieldName = 'TRANSP_EMPRESA'
      Origin = 'TRANSP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_TRANSPORTADORTRANSP_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'TRANSP_RSOCIAL_NOME'
      Origin = 'TRANSP_RSOCIAL_NOME'
      Size = 150
    end
    object fdqryTB_TRANSPORTADORTRANSP_FANTASIA: TStringField
      DisplayLabel = 'Nome Fantasia / Apelido'
      FieldName = 'TRANSP_FANTASIA'
      Origin = 'TRANSP_FANTASIA'
      Size = 150
    end
    object fdqryTB_TRANSPORTADORTRANSP_CPF_CNPJ: TStringField
      DisplayLabel = 'CNPJ / CPF'
      FieldName = 'TRANSP_CPF_CNPJ'
      Origin = 'TRANSP_CPF_CNPJ'
      Size = 14
    end
    object fdqryTB_TRANSPORTADORTRANSP_IE_RG: TStringField
      DisplayLabel = 'IE / RG'
      FieldName = 'TRANSP_IE_RG'
      Origin = 'TRANSP_IE_RG'
      Size = 18
    end
    object fdqryTB_TRANSPORTADORTRANSP_DT_CADASTRO: TDateField
      DisplayLabel = 'Data de Cadastro'
      FieldName = 'TRANSP_DT_CADASTRO'
      Origin = 'TRANSP_DT_CADASTRO'
    end
    object fdqryTB_TRANSPORTADORTRANSP_EMAIL: TStringField
      DisplayLabel = 'E-Mail'
      FieldName = 'TRANSP_EMAIL'
      Origin = 'TRANSP_EMAIL'
      Size = 50
    end
    object fdqryTB_TRANSPORTADORTRANSP_ENDERECO: TStringField
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'TRANSP_ENDERECO'
      Origin = 'TRANSP_ENDERECO'
      Size = 200
    end
    object fdqryTB_TRANSPORTADORTRANSP_FAX: TStringField
      DisplayLabel = 'Fax'
      FieldName = 'TRANSP_FAX'
      Origin = 'TRANSP_FAX'
      Size = 10
    end
    object fdqryTB_TRANSPORTADORTRANSP_CIDADE: TIntegerField
      DisplayLabel = 'Cidade'
      FieldName = 'TRANSP_CIDADE'
      Origin = 'TRANSP_CIDADE'
    end
    object fdqryTB_TRANSPORTADORTRANSP_OBS: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'TRANSP_OBS'
      Origin = 'TRANSP_OBS'
      Size = 200
    end
    object fdqryTB_TRANSPORTADORTRANSP_TIPO_PESSOA: TStringField
      DisplayLabel = 'Tipo Pessoa'
      FieldName = 'TRANSP_TIPO_PESSOA'
      Origin = 'TRANSP_TIPO_PESSOA'
      FixedChar = True
      Size = 1
    end
    object fdqryTB_TRANSPORTADORTRANSP_PLACA: TStringField
      DisplayLabel = 'Placa'
      FieldName = 'TRANSP_PLACA'
      Origin = 'TRANSP_PLACA'
      FixedChar = True
      Size = 7
    end
    object fdqryTB_TRANSPORTADORTRANSP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'TRANSP_STATUS'
      Origin = 'TRANSP_STATUS'
      FixedChar = True
      Size = 1
    end
    object fdqryTB_TRANSPORTADORTRANSP_PLACA_UF: TStringField
      DisplayLabel = 'UF Placa'
      FieldName = 'TRANSP_PLACA_UF'
      Origin = 'TRANSP_PLACA_UF'
      Size = 2
    end
    object fdqryTB_TRANSPORTADORTRANSP_CEP: TStringField
      DisplayLabel = 'Cep'
      FieldName = 'TRANSP_CEP'
      Origin = 'TRANSP_CEP'
      FixedChar = True
      Size = 8
    end
    object fdqryTB_TRANSPORTADORTRANSP_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'TRANSP_NUMERO'
      Origin = 'TRANSP_NUMERO'
      Size = 10
    end
    object fdqryTB_TRANSPORTADORTRANSP_COMPLEMENTO: TStringField
      DisplayLabel = 'Complemento'
      FieldName = 'TRANSP_COMPLEMENTO'
      Origin = 'TRANSP_COMPLEMENTO'
      Size = 40
    end
    object fdqryTB_TRANSPORTADORTRANSP_BAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'TRANSP_BAIRRO'
      Origin = 'TRANSP_BAIRRO'
      Size = 40
    end
    object fdqryTB_TRANSPORTADORTRANSP_CONTATO: TStringField
      DisplayLabel = 'Contato'
      FieldName = 'TRANSP_CONTATO'
      Origin = 'TRANSP_CONTATO'
      Size = 60
    end
    object fdqryTB_TRANSPORTADORTRANSP_TELEFONE: TStringField
      DisplayLabel = 'Telefone'
      FieldName = 'TRANSP_TELEFONE'
      Origin = 'TRANSP_TELEFONE'
    end
    object fdqryTB_TRANSPORTADORTRANSP_CELULAR: TStringField
      DisplayLabel = 'Celular'
      FieldName = 'TRANSP_CELULAR'
      Origin = 'TRANSP_CELULAR'
    end
  end
  object dtsTB_TRANSPORTADOR: TDataSource
    DataSet = fdqryTB_TRANSPORTADOR
    Left = 232
    Top = 200
  end
  object fdqryPESQUISA_TRANSPORTADOR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtransTransportador
    SQL.Strings = (
      'select '
      '    tb_transportador.transp_id,'
      '    tb_transportador.transp_empresa,'
      '    tb_transportador.transp_rsocial_nome,'
      '    tb_transportador.transp_fantasia,'
      '    tb_transportador.transp_cpf_cnpj,'
      '    tb_transportador.transp_ie_rg,'
      '    tb_transportador.transp_dt_cadastro,'
      '    tb_transportador.transp_email,'
      '    tb_transportador.transp_endereco,'
      '    tb_transportador.transp_telefone,'
      '    tb_transportador.transp_fax,'
      '    tb_transportador.transp_cidade,'
      '    tb_transportador.transp_obs,'
      '    tb_transportador.transp_tipo_pessoa,'
      '    tb_transportador.transp_placa,'
      '    tb_transportador.transp_status,'
      '    tb_transportador.transp_cep,'
      '    tb_transportador.transp_numero,'
      '    tb_transportador.transp_complemento,'
      '    tb_transportador.transp_bairro,'
      '    tb_transportador.transp_contato'
      'from tb_transportador'
      'where '
      '   ('
      '      (tb_transportador.transp_empresa = :transp_empresa)'
      '   )'
      'order by tb_transportador.transp_rsocial_nome')
    Left = 408
    Top = 120
    ParamData = <
      item
        Name = 'TRANSP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_TRANSPORTADORTRANSP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'TRANSP_ID'
      Origin = 'TRANSP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_TRANSPORTADORTRANSP_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social / Nome'
      DisplayWidth = 60
      FieldName = 'TRANSP_RSOCIAL_NOME'
      Origin = 'TRANSP_RSOCIAL_NOME'
      Size = 150
    end
    object fdqryPESQUISA_TRANSPORTADORTRANSP_FANTASIA: TStringField
      DisplayLabel = 'Nome Fantasia'
      DisplayWidth = 40
      FieldName = 'TRANSP_FANTASIA'
      Origin = 'TRANSP_FANTASIA'
      Size = 150
    end
    object fdqryPESQUISA_TRANSPORTADORTRANSP_CPF_CNPJ: TStringField
      DisplayLabel = 'CNPJ / CPF'
      DisplayWidth = 15
      FieldName = 'TRANSP_CPF_CNPJ'
      Origin = 'TRANSP_CPF_CNPJ'
      Size = 14
    end
    object fdqryPESQUISA_TRANSPORTADORTRANSP_PLACA: TStringField
      DisplayLabel = 'Placa'
      DisplayWidth = 9
      FieldName = 'TRANSP_PLACA'
      Origin = 'TRANSP_PLACA'
      FixedChar = True
      Size = 7
    end
  end
  object dtsPESQUISA_TRANSPORTADOR: TDataSource
    DataSet = fdqryPESQUISA_TRANSPORTADOR
    Left = 408
    Top = 200
  end
  object fdqryTRANSPORTADOR_CONFIG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtransTransportador
    SQL.Strings = (
      'select *'
      'from tb_transportador_config'
      'where '
      '   ('
      '      (tb_transportador_config.trac_empresa = :trac_empresa)'
      '   )')
    Left = 608
    Top = 120
    ParamData = <
      item
        Name = 'TRAC_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTRANSPORTADOR_CONFIGTRAC_EMPRESA: TIntegerField
      FieldName = 'TRAC_EMPRESA'
      Origin = 'TRAC_EMPRESA'
    end
    object fdqryTRANSPORTADOR_CONFIGTRAC_VALIDAR_CAMPOS: TStringField
      FieldName = 'TRAC_VALIDAR_CAMPOS'
      Origin = 'TRAC_VALIDAR_CAMPOS'
      Size = 1
    end
  end
  object dsTRANSPORTADOR_CONFIG: TDataSource
    AutoEdit = False
    DataSet = fdqryTRANSPORTADOR_CONFIG
    Left = 608
    Top = 200
  end
end
