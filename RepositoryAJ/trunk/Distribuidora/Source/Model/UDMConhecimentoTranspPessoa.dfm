object DMConhecimentoTranspPessoa: TDMConhecimentoTranspPessoa
  OldCreateOrder = False
  Height = 300
  Width = 794
  object fdtrnsConhecimentoTranspPessoa: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 160
    Top = 48
  end
  object fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsConhecimentoTranspPessoa
    SQL.Strings = (
      'select '
      '    tb_conhecimento_transp_pessoas.ctp_id,'
      '    tb_conhecimento_transp_pessoas.ctp_cnpj_cpf,'
      '    tb_conhecimento_transp_pessoas.ctp_nome,'
      '    tb_conhecimento_transp_pessoas.ctp_fantasia,'
      '    tb_conhecimento_transp_pessoas.ctp_ie,'
      '    tb_conhecimento_transp_pessoas.ctp_telefone,'
      '    tb_conhecimento_transp_pessoas.ctp_isuf,'
      '    tb_conhecimento_transp_pessoas.ctp_endereco,'
      '    tb_conhecimento_transp_pessoas.ctp_numero,'
      '    tb_conhecimento_transp_pessoas.ctp_complemento,'
      '    tb_conhecimento_transp_pessoas.ctp_bairro,'
      '    tb_conhecimento_transp_pessoas.ctp_cod_municipio,'
      '    tb_conhecimento_transp_pessoas.ctp_cidade,'
      '    tb_conhecimento_transp_pessoas.ctp_cidade_nome,'
      '    tb_conhecimento_transp_pessoas.ctp_cep,'
      '    tb_conhecimento_transp_pessoas.ctp_uf,'
      '    tb_conhecimento_transp_pessoas.ctp_cod_pais,'
      '    tb_conhecimento_transp_pessoas.ctp_nome_pais,'
      '    tb_conhecimento_transp_pessoas.ctp_email'
      'from tb_conhecimento_transp_pessoas'
      'order by tb_conhecimento_transp_pessoas.ctp_nome')
    Left = 160
    Top = 120
    object fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOACTP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CTP_ID'
      Origin = 'CTP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOACTP_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ / CPF'
      FieldName = 'CTP_CNPJ_CPF'
      Origin = 'CTP_CNPJ_CPF'
      Size = 14
    end
    object fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOACTP_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CTP_NOME'
      Origin = 'CTP_NOME'
      Size = 60
    end
    object fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOACTP_FANTASIA: TStringField
      DisplayLabel = 'Nome Fantasia'
      FieldName = 'CTP_FANTASIA'
      Origin = 'CTP_FANTASIA'
      Size = 60
    end
    object fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOACTP_IE: TStringField
      DisplayLabel = 'Inscri'#231#227'o Estadual'
      FieldName = 'CTP_IE'
      Origin = 'CTP_IE'
      Size = 18
    end
    object fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOACTP_ISUF: TStringField
      DisplayLabel = 'Inscri'#231#227'o Suframa'
      FieldName = 'CTP_ISUF'
      Origin = 'CTP_ISUF'
      Size = 10
    end
    object fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOACTP_ENDERECO: TStringField
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'CTP_ENDERECO'
      Origin = 'CTP_ENDERECO'
      Size = 100
    end
    object fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOACTP_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'CTP_NUMERO'
      Origin = 'CTP_NUMERO'
      Size = 10
    end
    object fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOACTP_COMPLEMENTO: TStringField
      DisplayLabel = 'Complemento'
      FieldName = 'CTP_COMPLEMENTO'
      Origin = 'CTP_COMPLEMENTO'
      Size = 60
    end
    object fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOACTP_BAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'CTP_BAIRRO'
      Origin = 'CTP_BAIRRO'
      Size = 60
    end
    object fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOACTP_COD_MUNICIPIO: TIntegerField
      DisplayLabel = 'C'#243'digo Munic'#237'pio'
      FieldName = 'CTP_COD_MUNICIPIO'
      Origin = 'CTP_COD_MUNICIPIO'
    end
    object fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOACTP_CEP: TStringField
      DisplayLabel = 'CEP'
      FieldName = 'CTP_CEP'
      Origin = 'CTP_CEP'
      Size = 10
    end
    object fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOACTP_UF: TStringField
      DisplayLabel = 'UF'
      FieldName = 'CTP_UF'
      Origin = 'CTP_UF'
      Size = 2
    end
    object fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOACTP_COD_PAIS: TIntegerField
      DisplayLabel = 'C'#243'digo Pa'#237's'
      FieldName = 'CTP_COD_PAIS'
      Origin = 'CTP_COD_PAIS'
    end
    object fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOACTP_NOME_PAIS: TStringField
      DisplayLabel = 'Nome Pa'#237's'
      FieldName = 'CTP_NOME_PAIS'
      Origin = 'CTP_NOME_PAIS'
      Size = 60
    end
    object fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOACTP_EMAIL: TStringField
      DisplayLabel = 'Email'
      FieldName = 'CTP_EMAIL'
      Origin = 'CTP_EMAIL'
      Size = 60
    end
    object fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOACTP_TELEFONE: TStringField
      DisplayLabel = 'Telefone'
      FieldName = 'CTP_TELEFONE'
      Origin = 'CTP_TELEFONE'
      Size = 14
    end
    object fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOACTP_CIDADE: TIntegerField
      DisplayLabel = 'Cidade'
      FieldName = 'CTP_CIDADE'
      Origin = 'CTP_CIDADE'
    end
    object fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOACTP_CIDADE_NOME: TStringField
      DisplayLabel = 'Cidade'
      FieldName = 'CTP_CIDADE_NOME'
      Origin = 'CTP_CIDADE_NOME'
      Size = 60
    end
  end
  object dsPESQUISA_CONHECIMENTO_TRANSP_PESSOA: TDataSource
    DataSet = fdqryPESQUISA_CONHECIMENTO_TRANSP_PESSOA
    Left = 160
    Top = 176
  end
  object fdqryTB_CONHECIMENTO_TRANSP_PESSOA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsConhecimentoTranspPessoa
    SQL.Strings = (
      'select '
      '    tb_conhecimento_transp_pessoas.ctp_id,'
      '    tb_conhecimento_transp_pessoas.ctp_cnpj_cpf,'
      '    tb_conhecimento_transp_pessoas.ctp_nome,'
      '    tb_conhecimento_transp_pessoas.ctp_fantasia,'
      '    tb_conhecimento_transp_pessoas.ctp_ie,'
      '    tb_conhecimento_transp_pessoas.ctp_telefone,'
      '    tb_conhecimento_transp_pessoas.ctp_isuf,'
      '    tb_conhecimento_transp_pessoas.ctp_endereco,'
      '    tb_conhecimento_transp_pessoas.ctp_numero,'
      '    tb_conhecimento_transp_pessoas.ctp_complemento,'
      '    tb_conhecimento_transp_pessoas.ctp_bairro,'
      '    tb_conhecimento_transp_pessoas.ctp_cod_municipio,'
      '    tb_conhecimento_transp_pessoas.ctp_cidade,'
      '    tb_conhecimento_transp_pessoas.ctp_cidade_nome,'
      '    tb_conhecimento_transp_pessoas.ctp_cep,'
      '    tb_conhecimento_transp_pessoas.ctp_uf,'
      '    tb_conhecimento_transp_pessoas.ctp_cod_pais,'
      '    tb_conhecimento_transp_pessoas.ctp_nome_pais,'
      '    tb_conhecimento_transp_pessoas.ctp_email'
      'from tb_conhecimento_transp_pessoas'
      'where'
      '   (tb_conhecimento_transp_pessoas.ctp_id = :ctp_id)')
    Left = 432
    Top = 120
    ParamData = <
      item
        Name = 'CTP_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CTP_ID'
      Origin = 'CTP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ / CPF'
      FieldName = 'CTP_CNPJ_CPF'
      Origin = 'CTP_CNPJ_CPF'
      Size = 14
    end
    object fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CTP_NOME'
      Origin = 'CTP_NOME'
      Size = 60
    end
    object fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_FANTASIA: TStringField
      DisplayLabel = 'Nome Fantasia'
      FieldName = 'CTP_FANTASIA'
      Origin = 'CTP_FANTASIA'
      Size = 60
    end
    object fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_IE: TStringField
      DisplayLabel = 'Inscri'#231#227'o Estadual'
      FieldName = 'CTP_IE'
      Origin = 'CTP_IE'
      Size = 18
    end
    object fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_ISUF: TStringField
      DisplayLabel = 'Inscri'#231#227'o Suframa'
      FieldName = 'CTP_ISUF'
      Origin = 'CTP_ISUF'
      Size = 10
    end
    object fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_ENDERECO: TStringField
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'CTP_ENDERECO'
      Origin = 'CTP_ENDERECO'
      Size = 100
    end
    object fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'CTP_NUMERO'
      Origin = 'CTP_NUMERO'
      Size = 10
    end
    object fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_COMPLEMENTO: TStringField
      DisplayLabel = 'Complemento'
      FieldName = 'CTP_COMPLEMENTO'
      Origin = 'CTP_COMPLEMENTO'
      Size = 60
    end
    object fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_BAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'CTP_BAIRRO'
      Origin = 'CTP_BAIRRO'
      Size = 60
    end
    object fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_COD_MUNICIPIO: TIntegerField
      DisplayLabel = 'C'#243'digo Munic'#237'pio'
      FieldName = 'CTP_COD_MUNICIPIO'
      Origin = 'CTP_COD_MUNICIPIO'
    end
    object fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CEP: TStringField
      DisplayLabel = 'CEP'
      FieldName = 'CTP_CEP'
      Origin = 'CTP_CEP'
      Size = 10
    end
    object fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_UF: TStringField
      DisplayLabel = 'UF'
      FieldName = 'CTP_UF'
      Origin = 'CTP_UF'
      Size = 2
    end
    object fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_COD_PAIS: TIntegerField
      DisplayLabel = 'C'#243'digo Pa'#237's'
      FieldName = 'CTP_COD_PAIS'
      Origin = 'CTP_COD_PAIS'
    end
    object fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_NOME_PAIS: TStringField
      DisplayLabel = 'Nome Pa'#237's'
      FieldName = 'CTP_NOME_PAIS'
      Origin = 'CTP_NOME_PAIS'
      Size = 60
    end
    object fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_EMAIL: TStringField
      DisplayLabel = 'Email'
      FieldName = 'CTP_EMAIL'
      Origin = 'CTP_EMAIL'
      Size = 60
    end
    object fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_TELEFONE: TStringField
      DisplayLabel = 'Telefone'
      FieldName = 'CTP_TELEFONE'
      Origin = 'CTP_TELEFONE'
      Size = 14
    end
    object fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CIDADE: TIntegerField
      DisplayLabel = 'Cidade'
      FieldName = 'CTP_CIDADE'
      Origin = 'CTP_CIDADE'
    end
    object fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CIDADE_NOME: TStringField
      DisplayLabel = 'Nome Cidade'
      FieldName = 'CTP_CIDADE_NOME'
      Origin = 'CTP_CIDADE_NOME'
      Size = 60
    end
  end
  object dsTB_CONHECIMENTO_TRANSP_PESSOA: TDataSource
    DataSet = fdqryTB_CONHECIMENTO_TRANSP_PESSOA
    Left = 432
    Top = 176
  end
end
