object DMFornecedor: TDMFornecedor
  OldCreateOrder = False
  Height = 452
  Width = 782
  object fdtrnsFornecedor: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 48
  end
  object fdqryLISTA_FORNECEDOR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFornecedor
    SQL.Strings = (
      'select '
      '    tb_fornecedor.for_empresa,'
      '    tb_fornecedor.for_id,'
      '    tb_fornecedor.for_tipo_pessoa,'
      '    tb_fornecedor.for_rsocial_nome,'
      '    tb_fornecedor.for_fantasia_apelido,'
      '    tb_fornecedor.for_cnpj_cpf,'
      '    tb_fornecedor.for_ie_rg,'
      '    tb_fornecedor.for_endereco,'
      '    tb_fornecedor.for_complemento,'
      '    tb_fornecedor.for_numero,'
      '    tb_fornecedor.for_bairro,'
      '    tb_fornecedor.for_cidade,'
      '    tb_fornecedor.for_cep,'
      '    tb_fornecedor.for_telefone,'
      '    tb_fornecedor.for_fax,'
      '    tb_fornecedor.for_celular,'
      '    tb_fornecedor.for_email,'
      '    tb_fornecedor.for_contato,'
      '    tb_fornecedor.for_observacao,'
      '    tb_fornecedor.for_dt_cadastro,'
      '    tb_fornecedor.for_dt_nascimento,'
      '    tb_fornecedor.for_status,'
      '    tb_fornecedor.for_mensagem_alerta,'
      '    tb_cidade.cid_nome'
      'from tb_fornecedor'
      
        '   left outer join tb_cidade on (tb_fornecedor.for_cidade = tb_c' +
        'idade.cid_id)'
      'order by tb_fornecedor.for_id desc')
    Left = 80
    Top = 128
    object fdqryLISTA_FORNECEDORFOR_EMPRESA: TIntegerField
      FieldName = 'FOR_EMPRESA'
      Origin = 'FOR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FORNECEDORFOR_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'FOR_STATUS'
      Origin = 'FOR_STATUS'
      Size = 1
    end
    object fdqryLISTA_FORNECEDORFOR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'FOR_ID'
      Origin = 'FOR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FORNECEDORFOR_TIPO_PESSOA: TStringField
      DisplayLabel = 'Tipo Pessoa'
      FieldName = 'FOR_TIPO_PESSOA'
      Origin = 'FOR_TIPO_PESSOA'
      Size = 1
    end
    object fdqryLISTA_FORNECEDORFOR_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryLISTA_FORNECEDORFOR_FANTASIA_APELIDO: TStringField
      DisplayLabel = 'Nome Fantasia / Apelido'
      FieldName = 'FOR_FANTASIA_APELIDO'
      Origin = 'FOR_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryLISTA_FORNECEDORFOR_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ / CPF'
      FieldName = 'FOR_CNPJ_CPF'
      Origin = 'FOR_CNPJ_CPF'
      Size = 14
    end
    object fdqryLISTA_FORNECEDORFOR_IE_RG: TStringField
      FieldName = 'FOR_IE_RG'
      Origin = 'FOR_IE_RG'
      Size = 18
    end
    object fdqryLISTA_FORNECEDORFOR_ENDERECO: TStringField
      FieldName = 'FOR_ENDERECO'
      Origin = 'FOR_ENDERECO'
      Size = 100
    end
    object fdqryLISTA_FORNECEDORFOR_COMPLEMENTO: TStringField
      FieldName = 'FOR_COMPLEMENTO'
      Origin = 'FOR_COMPLEMENTO'
    end
    object fdqryLISTA_FORNECEDORFOR_NUMERO: TStringField
      FieldName = 'FOR_NUMERO'
      Origin = 'FOR_NUMERO'
      Size = 10
    end
    object fdqryLISTA_FORNECEDORFOR_BAIRRO: TStringField
      FieldName = 'FOR_BAIRRO'
      Origin = 'FOR_BAIRRO'
      Size = 50
    end
    object fdqryLISTA_FORNECEDORFOR_CIDADE: TIntegerField
      FieldName = 'FOR_CIDADE'
      Origin = 'FOR_CIDADE'
    end
    object fdqryLISTA_FORNECEDORFOR_CEP: TStringField
      FieldName = 'FOR_CEP'
      Origin = 'FOR_CEP'
      Size = 10
    end
    object fdqryLISTA_FORNECEDORFOR_TELEFONE: TStringField
      FieldName = 'FOR_TELEFONE'
      Origin = 'FOR_TELEFONE'
    end
    object fdqryLISTA_FORNECEDORFOR_FAX: TStringField
      FieldName = 'FOR_FAX'
      Origin = 'FOR_FAX'
    end
    object fdqryLISTA_FORNECEDORFOR_CELULAR: TStringField
      FieldName = 'FOR_CELULAR'
      Origin = 'FOR_CELULAR'
    end
    object fdqryLISTA_FORNECEDORFOR_EMAIL: TStringField
      FieldName = 'FOR_EMAIL'
      Origin = 'FOR_EMAIL'
      Size = 50
    end
    object fdqryLISTA_FORNECEDORFOR_CONTATO: TStringField
      FieldName = 'FOR_CONTATO'
      Origin = 'FOR_CONTATO'
      Size = 50
    end
    object fdqryLISTA_FORNECEDORFOR_DT_CADASTRO: TDateField
      FieldName = 'FOR_DT_CADASTRO'
      Origin = 'FOR_DT_CADASTRO'
    end
    object fdqryLISTA_FORNECEDORFOR_DT_NASCIMENTO: TDateField
      FieldName = 'FOR_DT_NASCIMENTO'
      Origin = 'FOR_DT_NASCIMENTO'
    end
    object fdqryLISTA_FORNECEDORFOR_OBSERVACAO: TStringField
      FieldName = 'FOR_OBSERVACAO'
      Origin = 'FOR_OBSERVACAO'
      Size = 2000
    end
    object fdqryLISTA_FORNECEDORCID_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_FORNECEDORFOR_MENSAGEM_ALERTA: TStringField
      FieldName = 'FOR_MENSAGEM_ALERTA'
      Origin = 'FOR_MENSAGEM_ALERTA'
      Size = 2000
    end
  end
  object fdqryTB_FORNECEDOR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFornecedor
    SQL.Strings = (
      'select '
      '    tb_fornecedor.for_empresa,'
      '    tb_fornecedor.for_id,'
      '    tb_fornecedor.for_tipo_pessoa,'
      '    tb_fornecedor.for_rsocial_nome,'
      '    tb_fornecedor.for_fantasia_apelido,'
      '    tb_fornecedor.for_cnpj_cpf,'
      '    tb_fornecedor.for_ie_rg,'
      '    tb_fornecedor.for_endereco,'
      '    tb_fornecedor.for_complemento,'
      '    tb_fornecedor.for_numero,'
      '    tb_fornecedor.for_bairro,'
      '    tb_fornecedor.for_cidade,'
      '    tb_fornecedor.for_cep,'
      '    tb_fornecedor.for_telefone,'
      '    tb_fornecedor.for_fax,'
      '    tb_fornecedor.for_celular,'
      '    tb_fornecedor.for_email,'
      '    tb_fornecedor.for_contato,'
      '    tb_fornecedor.for_observacao,'
      '    tb_fornecedor.for_dt_cadastro,'
      '    tb_fornecedor.for_dt_nascimento,'
      '    tb_fornecedor.for_status,'
      '    tb_fornecedor.for_regime,'
      '    tb_fornecedor.for_doc_exterior,'
      '    tb_fornecedor.for_exterior,'
      '    tb_fornecedor.for_plano_contas,'
      '    tb_fornecedor.for_plano_contas_desp,'
      '    tb_fornecedor.for_mensagem_alerta,'
      '    tb_fornecedor.for_cliente'
      'from tb_fornecedor'
      'where '
      '   ('
      '      (tb_fornecedor.for_id = :for_id)'
      '   )')
    Left = 264
    Top = 128
    ParamData = <
      item
        Name = 'FOR_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_FORNECEDORFOR_EMPRESA: TIntegerField
      FieldName = 'FOR_EMPRESA'
      Origin = 'FOR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FORNECEDORFOR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'FOR_ID'
      Origin = 'FOR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FORNECEDORFOR_TIPO_PESSOA: TStringField
      DisplayLabel = 'Tipo Pessoa'
      FieldName = 'FOR_TIPO_PESSOA'
      Origin = 'FOR_TIPO_PESSOA'
      Size = 1
    end
    object fdqryTB_FORNECEDORFOR_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryTB_FORNECEDORFOR_FANTASIA_APELIDO: TStringField
      DisplayLabel = 'Nome Fantasia / Apelido'
      FieldName = 'FOR_FANTASIA_APELIDO'
      Origin = 'FOR_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryTB_FORNECEDORFOR_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ / CPF'
      FieldName = 'FOR_CNPJ_CPF'
      Origin = 'FOR_CNPJ_CPF'
      Size = 14
    end
    object fdqryTB_FORNECEDORFOR_IE_RG: TStringField
      DisplayLabel = 'IE / RG'
      FieldName = 'FOR_IE_RG'
      Origin = 'FOR_IE_RG'
      Size = 18
    end
    object fdqryTB_FORNECEDORFOR_ENDERECO: TStringField
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'FOR_ENDERECO'
      Origin = 'FOR_ENDERECO'
      Size = 100
    end
    object fdqryTB_FORNECEDORFOR_COMPLEMENTO: TStringField
      DisplayLabel = 'Complemento'
      FieldName = 'FOR_COMPLEMENTO'
      Origin = 'FOR_COMPLEMENTO'
    end
    object fdqryTB_FORNECEDORFOR_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'FOR_NUMERO'
      Origin = 'FOR_NUMERO'
      Size = 10
    end
    object fdqryTB_FORNECEDORFOR_BAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'FOR_BAIRRO'
      Origin = 'FOR_BAIRRO'
      Size = 50
    end
    object fdqryTB_FORNECEDORFOR_CIDADE: TIntegerField
      DisplayLabel = 'Cidade'
      FieldName = 'FOR_CIDADE'
      Origin = 'FOR_CIDADE'
    end
    object fdqryTB_FORNECEDORFOR_CEP: TStringField
      DisplayLabel = 'Cep'
      FieldName = 'FOR_CEP'
      Origin = 'FOR_CEP'
      Size = 10
    end
    object fdqryTB_FORNECEDORFOR_TELEFONE: TStringField
      DisplayLabel = 'Telefone'
      FieldName = 'FOR_TELEFONE'
      Origin = 'FOR_TELEFONE'
    end
    object fdqryTB_FORNECEDORFOR_FAX: TStringField
      DisplayLabel = 'Fax'
      FieldName = 'FOR_FAX'
      Origin = 'FOR_FAX'
    end
    object fdqryTB_FORNECEDORFOR_CELULAR: TStringField
      DisplayLabel = 'Celular'
      FieldName = 'FOR_CELULAR'
      Origin = 'FOR_CELULAR'
    end
    object fdqryTB_FORNECEDORFOR_EMAIL: TStringField
      DisplayLabel = 'Email'
      FieldName = 'FOR_EMAIL'
      Origin = 'FOR_EMAIL'
      Size = 50
    end
    object fdqryTB_FORNECEDORFOR_CONTATO: TStringField
      DisplayLabel = 'Contato'
      FieldName = 'FOR_CONTATO'
      Origin = 'FOR_CONTATO'
      Size = 50
    end
    object fdqryTB_FORNECEDORFOR_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'FOR_OBSERVACAO'
      Origin = 'FOR_OBSERVACAO'
      Size = 2000
    end
    object fdqryTB_FORNECEDORFOR_DT_CADASTRO: TDateField
      DisplayLabel = 'Data Cadastro'
      FieldName = 'FOR_DT_CADASTRO'
      Origin = 'FOR_DT_CADASTRO'
    end
    object fdqryTB_FORNECEDORFOR_DT_NASCIMENTO: TDateField
      DisplayLabel = 'Data Nascimento / Institui'#231#227'o'
      FieldName = 'FOR_DT_NASCIMENTO'
      Origin = 'FOR_DT_NASCIMENTO'
    end
    object fdqryTB_FORNECEDORFOR_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'FOR_STATUS'
      Origin = 'FOR_STATUS'
      Size = 1
    end
    object fdqryTB_FORNECEDORFOR_REGIME: TStringField
      FieldName = 'FOR_REGIME'
      Origin = 'FOR_REGIME'
      Size = 1
    end
    object fdqryTB_FORNECEDORFOR_PLANO_CONTAS: TIntegerField
      DisplayLabel = 'Plano de Contas'
      FieldName = 'FOR_PLANO_CONTAS'
      Origin = 'FOR_PLANO_CONTAS'
    end
    object fdqryTB_FORNECEDORFOR_DOC_EXTERIOR: TStringField
      DisplayLabel = 'Doc. Exterior'
      FieldName = 'FOR_DOC_EXTERIOR'
      Origin = 'FOR_DOC_EXTERIOR'
    end
    object fdqryTB_FORNECEDORFOR_EXTERIOR: TStringField
      DisplayLabel = 'Exterior'
      FieldName = 'FOR_EXTERIOR'
      Origin = 'FOR_EXTERIOR'
      Size = 1
    end
    object fdqryTB_FORNECEDORFOR_CLIENTE: TStringField
      DisplayLabel = 'Cliente'
      FieldName = 'FOR_CLIENTE'
      Origin = 'FOR_CLIENTE'
      Size = 1
    end
    object fdqryTB_FORNECEDORFOR_MENSAGEM_ALERTA: TStringField
      FieldName = 'FOR_MENSAGEM_ALERTA'
      Origin = 'FOR_MENSAGEM_ALERTA'
      Size = 2000
    end
    object fdqryTB_FORNECEDORFOR_PLANO_CONTAS_DESP: TIntegerField
      DisplayLabel = 'Conta Despesa'
      FieldName = 'FOR_PLANO_CONTAS_DESP'
      Origin = 'FOR_PLANO_CONTAS_DESP'
    end
  end
  object dsLISTA_FORNECEDOR: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_FORNECEDOR
    Left = 80
    Top = 200
  end
  object dsTB_FORNECEDOR: TDataSource
    DataSet = fdqryTB_FORNECEDOR
    Left = 272
    Top = 192
  end
  object fdqryPESQUISA_FORNECEDOR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFornecedor
    SQL.Strings = (
      'select '
      '    tb_fornecedor.for_id,'
      '    tb_fornecedor.for_rsocial_nome,'
      '    tb_fornecedor.for_fantasia_apelido,'
      '    tb_fornecedor.for_cnpj_cpf, '
      '    tb_fornecedor.for_ie_rg,'
      '    tb_cidade.cid_nome'
      'from tb_fornecedor'
      
        'left outer join tb_cidade on (tb_fornecedor.for_cidade = tb_cida' +
        'de.cid_id)'
      'where '
      '   ('
      '      (tb_fornecedor.for_status = '#39'A'#39' )'
      '    '
      '   )'
      'order by tb_fornecedor.for_rsocial_nome')
    Left = 424
    Top = 128
    object fdqryPESQUISA_FORNECEDORFOR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'FOR_ID'
      Origin = 'FOR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_FORNECEDORFOR_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social / Nome'
      DisplayWidth = 40
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryPESQUISA_FORNECEDORFOR_FANTASIA_APELIDO: TStringField
      DisplayLabel = 'Nome Fantasia / Apelido'
      DisplayWidth = 40
      FieldName = 'FOR_FANTASIA_APELIDO'
      Origin = 'FOR_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryPESQUISA_FORNECEDORCID_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Cidade'
      DisplayWidth = 25
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryPESQUISA_FORNECEDORFOR_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ / CPF'
      DisplayWidth = 20
      FieldName = 'FOR_CNPJ_CPF'
      Origin = 'FOR_CNPJ_CPF'
      Size = 14
    end
    object fdqryPESQUISA_FORNECEDORFOR_IE_RG: TStringField
      DisplayLabel = 'Insc. Est. / RG'
      DisplayWidth = 20
      FieldName = 'FOR_IE_RG'
      Origin = 'FOR_IE_RG'
      Size = 18
    end
  end
  object dsPESQUISA_FORNECEDOR: TDataSource
    DataSet = fdqryPESQUISA_FORNECEDOR
    Left = 424
    Top = 200
  end
  object fdqryLISTA_PAG_ABERTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFornecedor
    SQL.Strings = (
      'select '
      '    tb_pagamento.pag_id,'
      '    tb_pagamento.pag_empresa,'
      '    tb_pagamento.pag_tipo,'
      '    tb_pagamento.pag_status,'
      '    tb_pagamento.pag_dt_emissao,'
      '    tb_pagamento.pag_dt_vencimento,'
      '    tb_pagamento.pag_documento,'
      
        '    ( coalesce(tb_pagamento.pag_valor, 0)  - coalesce(tb_pagamen' +
        'to.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acre' +
        'scimo, 0) ) as VALOR_DOCUMENTO,'
      
        '    (select coalesce(valor_aberto, 0) from sp_pagamento_aberto(t' +
        'b_pagamento.pag_empresa, tb_pagamento.pag_id, current_date)) as ' +
        'VALOR_ABERTO'
      'from tb_pagamento'
      '   where'
      '   ('
      '      (tb_pagamento.pag_empresa = :pag_empresa)'
      '   and '
      
        '      ((tb_pagamento.pag_status = '#39'AB'#39') or (tb_pagamento.pag_sta' +
        'tus = '#39'PB'#39'))'
      '   and '
      '      (tb_pagamento.pag_fornecedor = :pag_fornecedor)'
      '   )'
      'order by tb_pagamento.pag_id desc')
    Left = 88
    Top = 288
    ParamData = <
      item
        Name = 'PAG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PAG_FORNECEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PAG_ABERTOPAG_EMPRESA: TIntegerField
      FieldName = 'PAG_EMPRESA'
      Origin = 'PAG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PAG_ABERTOPAG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PAG_ID'
      Origin = 'PAG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PAG_ABERTOPAG_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'PAG_TIPO'
      Origin = 'PAG_TIPO'
      Size = 2
    end
    object fdqryLISTA_PAG_ABERTOPAG_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PAG_STATUS'
      Origin = 'PAG_STATUS'
      Size = 2
    end
    object fdqryLISTA_PAG_ABERTOPAG_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'PAG_DT_EMISSAO'
      Origin = 'PAG_DT_EMISSAO'
    end
    object fdqryLISTA_PAG_ABERTOPAG_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Dt. Vencto'
      FieldName = 'PAG_DT_VENCIMENTO'
      Origin = 'PAG_DT_VENCIMENTO'
    end
    object fdqryLISTA_PAG_ABERTOPAG_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'PAG_DOCUMENTO'
      Origin = 'PAG_DOCUMENTO'
    end
    object fdqryLISTA_PAG_ABERTOVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Total'
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PAG_ABERTOVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Aberto'
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_PAG_ABERTO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PAG_ABERTO
    Left = 88
    Top = 336
  end
  object fdqryLISTA_PAG_BAIXADO: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_pagamento.pag_id,'
      '    tb_pagamento.pag_empresa,'
      '    tb_pagamento.pag_tipo,'
      '    tb_pagamento.pag_status,'
      '    tb_pagamento.pag_dt_emissao,'
      '    tb_pagamento.pag_dt_vencimento,'
      '    tb_pagamento.pag_documento,'
      
        '    ( coalesce(tb_pagamento.pag_valor, 0)  - coalesce(tb_pagamen' +
        'to.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acre' +
        'scimo, 0) ) as VALOR_DOCUMENTO,'
      
        '    ((coalesce(tb_pagamento.pag_valor, 0)  - coalesce(tb_pagamen' +
        'to.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acre' +
        'scimo, 0)'
      
        '     - (select coalesce(valor_aberto, 0) from sp_pagamento_abert' +
        'o(tb_pagamento.pag_empresa, tb_pagamento.pag_id, current_date)))' +
        ') as VALOR_PAGO'
      'from tb_pagamento'
      '   where'
      '   ('
      '      (tb_pagamento.pag_empresa = :pag_empresa)'
      '   and '
      
        '      ((tb_pagamento.pag_status = '#39'BX'#39') or (tb_pagamento.pag_sta' +
        'tus = '#39'PB'#39'))'
      '   and '
      '      (tb_pagamento.pag_fornecedor = :pag_fornecedor)'
      '   )'
      'order by tb_pagamento.pag_id desc')
    Left = 248
    Top = 288
    ParamData = <
      item
        Name = 'PAG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PAG_FORNECEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PAG_BAIXADOPAG_EMPRESA: TIntegerField
      FieldName = 'PAG_EMPRESA'
      Origin = 'PAG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PAG_BAIXADOPAG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PAG_ID'
      Origin = 'PAG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PAG_BAIXADOPAG_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'PAG_TIPO'
      Origin = 'PAG_TIPO'
      Size = 2
    end
    object fdqryLISTA_PAG_BAIXADOPAG_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PAG_STATUS'
      Origin = 'PAG_STATUS'
      Size = 2
    end
    object fdqryLISTA_PAG_BAIXADOPAG_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'PAG_DT_EMISSAO'
      Origin = 'PAG_DT_EMISSAO'
    end
    object fdqryLISTA_PAG_BAIXADOPAG_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Dt. Vencto'
      FieldName = 'PAG_DT_VENCIMENTO'
      Origin = 'PAG_DT_VENCIMENTO'
    end
    object fdqryLISTA_PAG_BAIXADOPAG_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'PAG_DOCUMENTO'
      Origin = 'PAG_DOCUMENTO'
    end
    object fdqryLISTA_PAG_BAIXADOVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Total'
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PAG_BAIXADOVALOR_PAGO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Pago'
      FieldName = 'VALOR_PAGO'
      Origin = 'VALOR_PAGO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_PAG_BAIXADO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PAG_BAIXADO
    Left = 248
    Top = 336
  end
  object fdqryLISTA_CHEQUE_EMITIDO: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_cheque_emitido.che_empresa,'
      '    tb_cheque_emitido.che_id,'
      '    tb_cheque_emitido.che_status,'
      '    tb_cheque_emitido.che_situacao,'
      '    tb_cheque_emitido.che_numero_cheque,'
      '    tb_cheque_emitido.che_conta_bancaria,'
      '    tb_cheque_emitido.che_valor_cheque,'
      '    tb_cheque_emitido.che_dt_emissao,'
      '    tb_cheque_emitido.che_dt_vencimento, '
      '    tb_banco.bco_nome_banco,'
      '    tb_cheque_emitido.che_banco,'
      '    tb_cheque_emitido.che_banco_agencia'
      'from tb_cheque_emitido'
      
        '   left outer join tb_banco on (tb_cheque_emitido.che_banco = tb' +
        '_banco.bco_codigo_banco)'
      'where '
      '   ('
      '      (tb_cheque_emitido.che_empresa = :che_empresa)'
      '    and'
      '      (tb_cheque_emitido.che_fornecedor = :che_fornecedor)'
      '   )'
      'order by tb_cheque_emitido.che_id desc')
    Left = 416
    Top = 288
    ParamData = <
      item
        Name = 'CHE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CHE_FORNECEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CHEQUE_EMITIDOCHE_EMPRESA: TIntegerField
      FieldName = 'CHE_EMPRESA'
      Origin = 'CHE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CHE_ID'
      Origin = 'CHE_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CHE_STATUS'
      Origin = 'CHE_STATUS'
      Size = 2
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_SITUACAO: TStringField
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'CHE_SITUACAO'
      Origin = 'CHE_SITUACAO'
      Size = 2
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_NUMERO_CHEQUE: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'CHE_NUMERO_CHEQUE'
      Origin = 'CHE_NUMERO_CHEQUE'
      Size = 15
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_CONTA_BANCARIA: TStringField
      DisplayLabel = 'Conta'
      FieldName = 'CHE_CONTA_BANCARIA'
      Origin = 'CHE_CONTA_BANCARIA'
      Size = 15
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_VALOR_CHEQUE: TBCDField
      DisplayLabel = 'Valor Cheque'
      FieldName = 'CHE_VALOR_CHEQUE'
      Origin = 'CHE_VALOR_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'CHE_DT_EMISSAO'
      Origin = 'CHE_DT_EMISSAO'
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Dt. Vencto'
      FieldName = 'CHE_DT_VENCIMENTO'
      Origin = 'CHE_DT_VENCIMENTO'
    end
    object fdqryLISTA_CHEQUE_EMITIDOBCO_NOME_BANCO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome do Banco'
      FieldName = 'BCO_NOME_BANCO'
      Origin = 'BCO_NOME_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_BANCO: TStringField
      DisplayLabel = 'Banco'
      FieldName = 'CHE_BANCO'
      Origin = 'CHE_BANCO'
      Size = 10
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_BANCO_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'CHE_BANCO_AGENCIA'
      Origin = 'CHE_BANCO_AGENCIA'
      Size = 15
    end
  end
  object dsLISTA_CHEQUE_EMITIDO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CHEQUE_EMITIDO
    Left = 417
    Top = 336
  end
  object fdqryLISTA_CONTATO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFornecedor
    SQL.Strings = (
      'select '
      '    tb_contato.con_empresa,'
      '    tb_contato.con_id,'
      '    tb_contato.con_nome,'
      '    tb_contato.con_apelido,'
      '    tb_contato.con_cpf,'
      '    tb_contato.con_rg,'
      '    tb_contato.con_endereco,'
      '    tb_contato.con_complemento,'
      '    tb_contato.con_numero,'
      '    tb_contato.con_bairro,'
      '    tb_contato.con_cidade,'
      '    tb_contato.con_cep,'
      '    tb_contato.con_telefone,'
      '    tb_contato.con_celular,'
      '    tb_contato.con_email,'
      '    tb_contato.con_observacao,'
      '    tb_contato.con_dt_cadastro,'
      '    tb_contato.con_dt_nascimento,'
      '    tb_contato.con_status,'
      '    tb_contato.con_cargo,'
      '    tb_contato.con_cliente,'
      '    tb_contato.con_fornecedor'
      'from tb_contato'
      'where '
      '   ('
      '      (tb_contato.con_fornecedor = :con_fornecedor)'
      '       '
      '   )'
      'order by tb_contato.con_id desc')
    Left = 576
    Top = 288
    ParamData = <
      item
        Name = 'CON_FORNECEDOR'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_CONTATOCON_EMPRESA: TIntegerField
      FieldName = 'CON_EMPRESA'
      Origin = 'CON_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONTATOCON_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CON_STATUS'
      Origin = 'CON_STATUS'
      Size = 1
    end
    object fdqryLISTA_CONTATOCON_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CON_ID'
      Origin = 'CON_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONTATOCON_NOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'CON_NOME'
      Origin = 'CON_NOME'
      Size = 100
    end
    object fdqryLISTA_CONTATOCON_APELIDO: TStringField
      DisplayLabel = 'Apelido'
      FieldName = 'CON_APELIDO'
      Origin = 'CON_APELIDO'
      Size = 100
    end
    object fdqryLISTA_CONTATOCON_CPF: TStringField
      DisplayLabel = 'CPF'
      FieldName = 'CON_CPF'
      Origin = 'CON_CPF'
      Size = 11
    end
    object fdqryLISTA_CONTATOCON_RG: TStringField
      DisplayLabel = 'RG'
      FieldName = 'CON_RG'
      Origin = 'CON_RG'
      Size = 18
    end
    object fdqryLISTA_CONTATOCON_ENDERECO: TStringField
      FieldName = 'CON_ENDERECO'
      Origin = 'CON_ENDERECO'
      Size = 100
    end
    object fdqryLISTA_CONTATOCON_COMPLEMENTO: TStringField
      FieldName = 'CON_COMPLEMENTO'
      Origin = 'CON_COMPLEMENTO'
    end
    object fdqryLISTA_CONTATOCON_NUMERO: TStringField
      FieldName = 'CON_NUMERO'
      Origin = 'CON_NUMERO'
      Size = 10
    end
    object fdqryLISTA_CONTATOCON_BAIRRO: TStringField
      FieldName = 'CON_BAIRRO'
      Origin = 'CON_BAIRRO'
      Size = 50
    end
    object fdqryLISTA_CONTATOCON_CIDADE: TIntegerField
      FieldName = 'CON_CIDADE'
      Origin = 'CON_CIDADE'
    end
    object fdqryLISTA_CONTATOCON_CEP: TStringField
      FieldName = 'CON_CEP'
      Origin = 'CON_CEP'
      Size = 10
    end
    object fdqryLISTA_CONTATOCON_TELEFONE: TStringField
      FieldName = 'CON_TELEFONE'
      Origin = 'CON_TELEFONE'
    end
    object fdqryLISTA_CONTATOCON_CELULAR: TStringField
      FieldName = 'CON_CELULAR'
      Origin = 'CON_CELULAR'
    end
    object fdqryLISTA_CONTATOCON_EMAIL: TStringField
      DisplayLabel = 'E-Mail'
      FieldName = 'CON_EMAIL'
      Origin = 'CON_EMAIL'
      Size = 50
    end
    object fdqryLISTA_CONTATOCON_OBSERVACAO: TBlobField
      FieldName = 'CON_OBSERVACAO'
      Origin = 'CON_OBSERVACAO'
    end
    object fdqryLISTA_CONTATOCON_DT_CADASTRO: TDateField
      FieldName = 'CON_DT_CADASTRO'
      Origin = 'CON_DT_CADASTRO'
    end
    object fdqryLISTA_CONTATOCON_DT_NASCIMENTO: TDateField
      FieldName = 'CON_DT_NASCIMENTO'
      Origin = 'CON_DT_NASCIMENTO'
    end
    object fdqryLISTA_CONTATOCON_CARGO: TStringField
      DisplayLabel = 'Cargo'
      FieldName = 'CON_CARGO'
      Origin = 'CON_CARGO'
      Size = 50
    end
    object fdqryLISTA_CONTATOCON_CLIENTE: TIntegerField
      FieldName = 'CON_CLIENTE'
      Origin = 'CON_CLIENTE'
    end
    object fdqryLISTA_CONTATOCON_FORNECEDOR: TIntegerField
      FieldName = 'CON_FORNECEDOR'
      Origin = 'CON_FORNECEDOR'
    end
  end
  object dsLISTA_CONTATO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CONTATO
    Left = 576
    Top = 352
  end
  object fdqry1: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFornecedor
    SQL.Strings = (
      'select '
      '    tb_fornecedor.for_id,'
      '    tb_fornecedor.for_rsocial_nome,'
      '    tb_fornecedor.for_fantasia_apelido,'
      '    tb_fornecedor.for_cnpj_cpf, '
      '    tb_fornecedor.for_ie_rg,'
      '    tb_cidade.cid_nome'
      'from tb_fornecedor'
      
        'left outer join tb_cidade on (tb_fornecedor.for_cidade = tb_cida' +
        'de.cid_id)'
      'where '
      '   ('
      '      (tb_fornecedor.for_status = '#39'A'#39' )'
      '    '
      '   )'
      'order by tb_fornecedor.for_rsocial_nome')
    Left = 560
    Top = 136
    object fdqry2: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'FOR_ID'
      Origin = 'FOR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqry3: TStringField
      DisplayLabel = 'Raz'#227'o Social / Nome'
      DisplayWidth = 40
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      Size = 100
    end
    object fdqry4: TStringField
      DisplayLabel = 'Nome Fantasia / Apelido'
      DisplayWidth = 40
      FieldName = 'FOR_FANTASIA_APELIDO'
      Origin = 'FOR_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqry5: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Cidade'
      DisplayWidth = 25
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqry6: TStringField
      DisplayLabel = 'CNPJ / CPF'
      DisplayWidth = 20
      FieldName = 'FOR_CNPJ_CPF'
      Origin = 'FOR_CNPJ_CPF'
      Size = 14
    end
    object fdqry7: TStringField
      DisplayLabel = 'Insc. Est. / RG'
      DisplayWidth = 20
      FieldName = 'FOR_IE_RG'
      Origin = 'FOR_IE_RG'
      Size = 18
    end
  end
  object ds1: TDataSource
    DataSet = fdqry1
    Left = 560
    Top = 208
  end
end
