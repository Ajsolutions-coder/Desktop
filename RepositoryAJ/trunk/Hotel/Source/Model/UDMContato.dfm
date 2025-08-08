object DMContato: TDMContato
  OldCreateOrder = False
  Height = 259
  Width = 884
  object fdtrnsContato: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 24
  end
  object fdqryLISTA_CONTATO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsContato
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
      '      (tb_contato.con_empresa = :con_empresa)'
      '   )'
      'order by tb_contato.con_id desc')
    Left = 80
    Top = 96
    ParamData = <
      item
        Name = 'CON_EMPRESA'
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
  object fdqryTB_CONTATO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsContato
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
      '      (tb_contato.con_empresa = :con_empresa)'
      '   and '
      '      (tb_contato.con_id = :con_id)'
      '   )')
    Left = 216
    Top = 96
    ParamData = <
      item
        Name = 'CON_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CON_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CONTATOCON_EMPRESA: TIntegerField
      FieldName = 'CON_EMPRESA'
      Origin = 'CON_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CONTATOCON_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CON_ID'
      Origin = 'CON_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CONTATOCON_NOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'CON_NOME'
      Origin = 'CON_NOME'
      Size = 100
    end
    object fdqryTB_CONTATOCON_APELIDO: TStringField
      DisplayLabel = 'Apelido'
      FieldName = 'CON_APELIDO'
      Origin = 'CON_APELIDO'
      Size = 100
    end
    object fdqryTB_CONTATOCON_CPF: TStringField
      DisplayLabel = 'CPF'
      FieldName = 'CON_CPF'
      Origin = 'CON_CPF'
      Size = 11
    end
    object fdqryTB_CONTATOCON_RG: TStringField
      DisplayLabel = 'RG'
      FieldName = 'CON_RG'
      Origin = 'CON_RG'
      Size = 18
    end
    object fdqryTB_CONTATOCON_ENDERECO: TStringField
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'CON_ENDERECO'
      Origin = 'CON_ENDERECO'
      Size = 100
    end
    object fdqryTB_CONTATOCON_COMPLEMENTO: TStringField
      DisplayLabel = 'Complemento'
      FieldName = 'CON_COMPLEMENTO'
      Origin = 'CON_COMPLEMENTO'
    end
    object fdqryTB_CONTATOCON_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'CON_NUMERO'
      Origin = 'CON_NUMERO'
      Size = 10
    end
    object fdqryTB_CONTATOCON_BAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'CON_BAIRRO'
      Origin = 'CON_BAIRRO'
      Size = 50
    end
    object fdqryTB_CONTATOCON_CIDADE: TIntegerField
      DisplayLabel = 'Cidade'
      FieldName = 'CON_CIDADE'
      Origin = 'CON_CIDADE'
    end
    object fdqryTB_CONTATOCON_CEP: TStringField
      DisplayLabel = 'CEP'
      FieldName = 'CON_CEP'
      Origin = 'CON_CEP'
      Size = 10
    end
    object fdqryTB_CONTATOCON_TELEFONE: TStringField
      DisplayLabel = 'Telefone'
      FieldName = 'CON_TELEFONE'
      Origin = 'CON_TELEFONE'
    end
    object fdqryTB_CONTATOCON_CELULAR: TStringField
      DisplayLabel = 'Celular'
      FieldName = 'CON_CELULAR'
      Origin = 'CON_CELULAR'
    end
    object fdqryTB_CONTATOCON_EMAIL: TStringField
      DisplayLabel = 'E-mail'
      FieldName = 'CON_EMAIL'
      Origin = 'CON_EMAIL'
      Size = 50
    end
    object fdqryTB_CONTATOCON_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'CON_OBSERVACAO'
      Origin = 'CON_OBSERVACAO'
    end
    object fdqryTB_CONTATOCON_DT_CADASTRO: TDateField
      DisplayLabel = 'Dt. Cadastro'
      FieldName = 'CON_DT_CADASTRO'
      Origin = 'CON_DT_CADASTRO'
    end
    object fdqryTB_CONTATOCON_DT_NASCIMENTO: TDateField
      DisplayLabel = 'Dt. Nascimento'
      FieldName = 'CON_DT_NASCIMENTO'
      Origin = 'CON_DT_NASCIMENTO'
    end
    object fdqryTB_CONTATOCON_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CON_STATUS'
      Origin = 'CON_STATUS'
      Size = 1
    end
    object fdqryTB_CONTATOCON_CARGO: TStringField
      DisplayLabel = 'Cargo'
      FieldName = 'CON_CARGO'
      Origin = 'CON_CARGO'
      Size = 50
    end
    object fdqryTB_CONTATOCON_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'CON_CLIENTE'
      Origin = 'CON_CLIENTE'
    end
    object fdqryTB_CONTATOCON_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'CON_FORNECEDOR'
      Origin = 'CON_FORNECEDOR'
    end
  end
  object dsLISTA_CONTATO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CONTATO
    Left = 80
    Top = 160
  end
  object dsTB_CONTATO: TDataSource
    DataSet = fdqryTB_CONTATO
    Left = 216
    Top = 160
  end
  object fdqryPESQUISAR_CONTATO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsContato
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
      '      (tb_contato.con_empresa = :con_empresa)'
      '    and'
      '      (tb_contato.con_status <> '#39'I'#39')'
      '   )'
      'order by tb_contato.con_id desc')
    Left = 456
    Top = 96
    ParamData = <
      item
        Name = 'CON_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISAR_CONTATOCON_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CON_ID'
      Origin = 'CON_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISAR_CONTATOCON_NOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'CON_NOME'
      Origin = 'CON_NOME'
      Size = 100
    end
    object fdqryPESQUISAR_CONTATOCON_APELIDO: TStringField
      DisplayLabel = 'Apelido'
      FieldName = 'CON_APELIDO'
      Origin = 'CON_APELIDO'
      Size = 100
    end
    object fdqryPESQUISAR_CONTATOCON_CEP: TStringField
      FieldName = 'CON_CEP'
      Origin = 'CON_CEP'
      Size = 10
    end
    object fdqryPESQUISAR_CONTATOCON_TELEFONE: TStringField
      DisplayLabel = 'Telefone'
      FieldName = 'CON_TELEFONE'
      Origin = 'CON_TELEFONE'
    end
    object fdqryPESQUISAR_CONTATOCON_EMPRESA: TIntegerField
      FieldName = 'CON_EMPRESA'
      Origin = 'CON_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
  end
end
