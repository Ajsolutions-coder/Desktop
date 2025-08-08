object DMDependente: TDMDependente
  OldCreateOrder = False
  Height = 390
  Width = 838
  object fdtrnsDependente: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 104
    Top = 40
  end
  object fdqryLISTA_DEPENDENTE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDependente
    SQL.Strings = (
      'select'
      '     tb_dependente.*,'
      '     tb_cidade.cid_nome,'
      '     tb_estado.est_sigla,'
      '     tb_cliente.cli_rsocial_nome'
      'from tb_dependente'
      
        '   left outer join tb_cliente on (tb_dependente.dep_empresa = tb' +
        '_cliente.cli_empresa) and'
      
        '                                 (tb_dependente.dep_cliente = tb' +
        '_cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_dependente.dep_cidade = tb_c' +
        'idade.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      'where '
      '   ('
      '      (tb_dependente.dep_empresa = :dep_empresa)'
      '   )'
      'order by tb_dependente.dep_nome'
      '')
    Left = 96
    Top = 104
    ParamData = <
      item
        Name = 'DEP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_DEPENDENTEDEP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'DEP_STATUS'
      Origin = 'DEP_STATUS'
      Size = 1
    end
    object fdqryLISTA_DEPENDENTEDEP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'DEP_ID'
      Origin = 'DEP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_DEPENDENTEDEP_NOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'DEP_NOME'
      Origin = 'DEP_NOME'
      Size = 100
    end
    object fdqryLISTA_DEPENDENTEDEP_DT_NASCIMENTO: TDateField
      DisplayLabel = 'Data de Nascimento'
      FieldName = 'DEP_DT_NASCIMENTO'
      Origin = 'DEP_DT_NASCIMENTO'
    end
    object fdqryLISTA_DEPENDENTEDEP_ENDERECO: TStringField
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'DEP_ENDERECO'
      Origin = 'DEP_ENDERECO'
      Size = 100
    end
    object fdqryLISTA_DEPENDENTEDEP_BAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'DEP_BAIRRO'
      Origin = 'DEP_BAIRRO'
      Size = 50
    end
    object fdqryLISTA_DEPENDENTEDEP_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'DEP_NUMERO'
      Origin = 'DEP_NUMERO'
      Size = 10
    end
    object fdqryLISTA_DEPENDENTEDEP_COMPLEMENTO: TStringField
      DisplayLabel = 'Complemento'
      FieldName = 'DEP_COMPLEMENTO'
      Origin = 'DEP_COMPLEMENTO'
      Size = 50
    end
    object fdqryLISTA_DEPENDENTECID_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_DEPENDENTEEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_DEPENDENTEDEP_CEP: TStringField
      DisplayLabel = 'Cep'
      FieldName = 'DEP_CEP'
      Origin = 'DEP_CEP'
      Size = 10
    end
    object fdqryLISTA_DEPENDENTEDEP_CPF: TStringField
      DisplayLabel = 'CPF'
      FieldName = 'DEP_CPF'
      Origin = 'DEP_CPF'
      Size = 11
    end
    object fdqryLISTA_DEPENDENTEDEP_RG: TStringField
      DisplayLabel = 'RG'
      FieldName = 'DEP_RG'
      Origin = 'DEP_RG'
      Size = 10
    end
    object fdqryLISTA_DEPENDENTEDEP_DT_CADASTRO: TDateField
      DisplayLabel = 'Data de Cadastro'
      FieldName = 'DEP_DT_CADASTRO'
      Origin = 'DEP_DT_CADASTRO'
    end
    object fdqryLISTA_DEPENDENTEDEP_SEXO: TStringField
      DisplayLabel = 'Sexo'
      FieldName = 'DEP_SEXO'
      Origin = 'DEP_SEXO'
      Size = 1
    end
    object fdqryLISTA_DEPENDENTEDEP_PARENTESCO: TStringField
      DisplayLabel = 'Parentesco'
      FieldName = 'DEP_PARENTESCO'
      Origin = 'DEP_PARENTESCO'
      Size = 50
    end
    object fdqryLISTA_DEPENDENTEDEP_PROFISSAO: TStringField
      DisplayLabel = 'Profiss'#227'o'
      FieldName = 'DEP_PROFISSAO'
      Origin = 'DEP_PROFISSAO'
      Size = 50
    end
    object fdqryLISTA_DEPENDENTEDEP_EST_CIVIL: TStringField
      DisplayLabel = 'Estado Civil'
      FieldName = 'DEP_EST_CIVIL'
      Origin = 'DEP_EST_CIVIL'
      Size = 50
    end
    object fdqryLISTA_DEPENDENTEDEP_EMITIDA: TStringField
      DisplayLabel = 'Emitida'
      FieldName = 'DEP_EMITIDA'
      Origin = 'DEP_EMITIDA'
      Size = 1
    end
    object fdqryLISTA_DEPENDENTEDEP_CARTEIRA: TStringField
      DisplayLabel = 'N'#186' Carteira'
      FieldName = 'DEP_CARTEIRA'
      Origin = 'DEP_CARTEIRA'
    end
    object fdqryLISTA_DEPENDENTEDEP_NOME_MAE: TStringField
      DisplayLabel = 'Nome da M'#227'e'
      FieldName = 'DEP_NOME_MAE'
      Origin = 'DEP_NOME_MAE'
      Size = 100
    end
    object fdqryLISTA_DEPENDENTEDEP_CARTEIRA_TRABALHO: TStringField
      DisplayLabel = 'N'#186' Cart. Trabalho'
      FieldName = 'DEP_CARTEIRA_TRABALHO'
      Origin = 'DEP_CARTEIRA_TRABALHO'
      Size = 10
    end
    object fdqryLISTA_DEPENDENTEDEP_SERIE: TStringField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'DEP_SERIE'
      Origin = 'DEP_SERIE'
      Size = 10
    end
    object fdqryLISTA_DEPENDENTEDEP_EMAIL: TStringField
      DisplayLabel = 'E-Mail'
      FieldName = 'DEP_EMAIL'
      Origin = 'DEP_EMAIL'
      Size = 100
    end
    object fdqryLISTA_DEPENDENTEDEP_CELULAR: TStringField
      DisplayLabel = 'Celular'
      FieldName = 'DEP_CELULAR'
      Origin = 'DEP_CELULAR'
    end
    object fdqryLISTA_DEPENDENTEDEP_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'DEP_OBSERVACAO'
      Origin = 'DEP_OBSERVACAO'
      Size = 2000
    end
    object fdqryLISTA_DEPENDENTEDEP_CLIENTE: TIntegerField
      FieldName = 'DEP_CLIENTE'
      Origin = 'DEP_CLIENTE'
    end
    object fdqryLISTA_DEPENDENTECLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Titular'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_DEPENDENTE: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_DEPENDENTE
    Left = 96
    Top = 152
  end
  object fdqryPESQUISA_DEPENDENTE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDependente
    SQL.Strings = (
      'select '
      '    tb_dependente.dep_empresa,'
      '    tb_dependente.dep_id,'
      '    tb_dependente.dep_nome,'
      '    tb_dependente.dep_dt_nascimento,'
      '    tb_dependente.dep_endereco,'
      '    tb_dependente.dep_bairro,'
      '    tb_dependente.dep_numero,'
      '    tb_dependente.dep_complemento,'
      '    tb_dependente.dep_cidade,'
      '    tb_dependente.dep_cep,'
      '    tb_dependente.dep_status,'
      '    tb_dependente.dep_cpf,'
      '    tb_dependente.dep_rg,'
      '    tb_dependente.dep_dt_cadastro'
      'from tb_dependente'
      'where '
      '   ('
      '      (tb_dependente.dep_empresa = :dep_empresa)'
      '   and '
      '      (tb_dependente.dep_status = '#39'A'#39' )'
      '   )'
      'order by tb_dependente.dep_nome')
    Left = 104
    Top = 224
    ParamData = <
      item
        Name = 'DEP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_DEPENDENTEDEP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'DEP_ID'
      Origin = 'DEP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_DEPENDENTEDEP_NOME: TStringField
      DisplayLabel = 'Nome'
      DisplayWidth = 60
      FieldName = 'DEP_NOME'
      Origin = 'DEP_NOME'
      Size = 100
    end
    object fdqryPESQUISA_DEPENDENTEDEP_APELIDO: TStringField
      DisplayLabel = 'Apelido'
      DisplayWidth = 40
      FieldName = 'DEP_APELIDO'
      Origin = 'DEP_APELIDO'
      Size = 80
    end
  end
  object dsPESQUISA_DEPENDENTE: TDataSource
    DataSet = fdqryPESQUISA_DEPENDENTE
    Left = 104
    Top = 272
  end
  object fdqryTB_DEPENDENTE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDependente
    SQL.Strings = (
      'select *'
      'from tb_dependente'
      'where '
      '   ('
      '      (tb_dependente.dep_empresa = :dep_empresa)'
      '   and '
      '      (tb_dependente.dep_id = :dep_id)'
      '   )')
    Left = 264
    Top = 104
    ParamData = <
      item
        Name = 'DEP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DEP_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_DEPENDENTEDEP_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'DEP_EMPRESA'
      Origin = 'DEP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_DEPENDENTEDEP_ID: TIntegerField
      DisplayLabel = 'Id'
      FieldName = 'DEP_ID'
      Origin = 'DEP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_DEPENDENTEDEP_NOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'DEP_NOME'
      Origin = 'DEP_NOME'
      Size = 100
    end
    object fdqryTB_DEPENDENTEDEP_DT_NASCIMENTO: TDateField
      DisplayLabel = 'Data de Nascimento'
      FieldName = 'DEP_DT_NASCIMENTO'
      Origin = 'DEP_DT_NASCIMENTO'
    end
    object fdqryTB_DEPENDENTEDEP_ENDERECO: TStringField
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'DEP_ENDERECO'
      Origin = 'DEP_ENDERECO'
      Size = 100
    end
    object fdqryTB_DEPENDENTEDEP_BAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'DEP_BAIRRO'
      Origin = 'DEP_BAIRRO'
      Size = 50
    end
    object fdqryTB_DEPENDENTEDEP_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'DEP_NUMERO'
      Origin = 'DEP_NUMERO'
      Size = 10
    end
    object fdqryTB_DEPENDENTEDEP_COMPLEMENTO: TStringField
      DisplayLabel = 'Complemento'
      FieldName = 'DEP_COMPLEMENTO'
      Origin = 'DEP_COMPLEMENTO'
      Size = 50
    end
    object fdqryTB_DEPENDENTEDEP_CIDADE: TIntegerField
      DisplayLabel = 'Cidade'
      FieldName = 'DEP_CIDADE'
      Origin = 'DEP_CIDADE'
    end
    object fdqryTB_DEPENDENTEDEP_CEP: TStringField
      DisplayLabel = 'Cep'
      FieldName = 'DEP_CEP'
      Origin = 'DEP_CEP'
      Size = 10
    end
    object fdqryTB_DEPENDENTEDEP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'DEP_STATUS'
      Origin = 'DEP_STATUS'
      Size = 1
    end
    object fdqryTB_DEPENDENTEDEP_CPF: TStringField
      DisplayLabel = 'CPF'
      FieldName = 'DEP_CPF'
      Origin = 'DEP_CPF'
      Size = 11
    end
    object fdqryTB_DEPENDENTEDEP_RG: TStringField
      DisplayLabel = 'RG'
      FieldName = 'DEP_RG'
      Origin = 'DEP_RG'
      Size = 10
    end
    object fdqryTB_DEPENDENTEDEP_DT_CADASTRO: TDateField
      DisplayLabel = 'Data Cadastro'
      FieldName = 'DEP_DT_CADASTRO'
      Origin = 'DEP_DT_CADASTRO'
    end
    object fdqryTB_DEPENDENTEDEP_PROFISSAO: TStringField
      FieldName = 'DEP_PROFISSAO'
      Origin = 'DEP_PROFISSAO'
      Size = 50
    end
    object fdqryTB_DEPENDENTEDEP_CARTEIRA: TStringField
      FieldName = 'DEP_CARTEIRA'
      Origin = 'DEP_CARTEIRA'
    end
    object fdqryTB_DEPENDENTEDEP_NOME_MAE: TStringField
      FieldName = 'DEP_NOME_MAE'
      Origin = 'DEP_NOME_MAE'
      Size = 100
    end
    object fdqryTB_DEPENDENTEDEP_CARTEIRA_TRABALHO: TStringField
      FieldName = 'DEP_CARTEIRA_TRABALHO'
      Origin = 'DEP_CARTEIRA_TRABALHO'
      Size = 10
    end
    object fdqryTB_DEPENDENTEDEP_SERIE: TStringField
      FieldName = 'DEP_SERIE'
      Origin = 'DEP_SERIE'
      Size = 10
    end
    object fdqryTB_DEPENDENTEDEP_EMAIL: TStringField
      FieldName = 'DEP_EMAIL'
      Origin = 'DEP_EMAIL'
      Size = 100
    end
    object fdqryTB_DEPENDENTEDEP_OBSERVACAO: TStringField
      FieldName = 'DEP_OBSERVACAO'
      Origin = 'DEP_OBSERVACAO'
      Size = 2000
    end
    object fdqryTB_DEPENDENTEDEP_EST_CIVIL: TStringField
      FieldName = 'DEP_EST_CIVIL'
      Origin = 'DEP_EST_CIVIL'
      Size = 50
    end
    object fdqryTB_DEPENDENTEDEP_PARENTESCO: TStringField
      FieldName = 'DEP_PARENTESCO'
      Origin = 'DEP_PARENTESCO'
      Size = 50
    end
    object fdqryTB_DEPENDENTEDEP_SEXO: TStringField
      FieldName = 'DEP_SEXO'
      Origin = 'DEP_SEXO'
      Size = 1
    end
    object fdqryTB_DEPENDENTEDEP_EMITIDA: TStringField
      FieldName = 'DEP_EMITIDA'
      Origin = 'DEP_EMITIDA'
      Size = 1
    end
    object fdqryTB_DEPENDENTEDEP_CELULAR: TStringField
      FieldName = 'DEP_CELULAR'
      Origin = 'DEP_CELULAR'
    end
    object fdqryTB_DEPENDENTEDEP_CLIENTE: TIntegerField
      FieldName = 'DEP_CLIENTE'
      Origin = 'DEP_CLIENTE'
    end
  end
  object dsTB_DEPENDENTE: TDataSource
    DataSet = fdqryTB_DEPENDENTE
    Left = 264
    Top = 152
  end
end
