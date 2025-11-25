object DMColaborador: TDMColaborador
  OldCreateOrder = False
  Height = 301
  Width = 626
  object transColaborador: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 104
    Top = 40
  end
  object fdqryLISTA_COLABORADOR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = transColaborador
    SQL.Strings = (
      'select '
      '    tb_colaborador.col_empresa,'
      '    tb_colaborador.col_id,'
      '    tb_colaborador.col_nome,'
      '    tb_colaborador.col_apelido,'
      '    tb_colaborador.col_dt_nascimento,'
      '    tb_colaborador.col_endereco,'
      '    tb_colaborador.col_bairro,'
      '    tb_colaborador.col_numero,'
      '    tb_colaborador.col_complemento,'
      '    tb_colaborador.col_cidade,'
      '    tb_colaborador.col_cep,'
      '    tb_colaborador.col_funcao,    '
      '    tb_colaborador.col_status,'
      '    tb_colaborador.col_profissao,'
      '    tb_colaborador.col_cpf,'
      '    tb_colaborador.col_rg,'
      '    tb_colaborador.col_estado_civil,'
      '    tb_colaborador.col_dt_cadastro,'
      '    tb_colaborador.col_editado,'
      '    tb_colaborador.col_carteira_trabalho,'
      '    tb_colaborador.col_serie,'
      '    tb_colaborador.col_titulo_eleitor,'
      '    tb_colaborador.col_titulo_zona,'
      '    tb_colaborador.col_titulo_secao,'
      '    tb_colaborador.col_pis,'
      '    tb_colaborador.col_data_admissao,'
      '    tb_colaborador.col_data_afastamento,'
      '    tb_colaborador.col_horario_entrada,'
      '    tb_colaborador.col_intervalo_inciail,'
      '    tb_colaborador.col_intervalo_final,'
      '    tb_colaborador.col_horario_saida,'
      '    tb_colaborador.col_razao_social_registrada,'
      '    tb_colaborador.col_cartao_ponto,'
      '    tb_colaborador.col_salario,'
      '    tb_colaborador.col_salario_valor'
      'from tb_colaborador'
      'where '
      '   ('
      '      (tb_colaborador.col_empresa = :col_empresa)'
      '   )'
      'order by tb_colaborador.col_id desc')
    Left = 104
    Top = 104
    ParamData = <
      item
        Name = 'COL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_COLABORADORCOL_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'COL_EMPRESA'
      Origin = 'COL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_COLABORADORCOL_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'COL_ID'
      Origin = 'COL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_COLABORADORCOL_NOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'COL_NOME'
      Origin = 'COL_NOME'
      Size = 100
    end
    object fdqryLISTA_COLABORADORCOL_APELIDO: TStringField
      DisplayLabel = 'Apelido'
      FieldName = 'COL_APELIDO'
      Origin = 'COL_APELIDO'
      Size = 80
    end
    object fdqryLISTA_COLABORADORCOL_DT_NASCIMENTO: TDateField
      DisplayLabel = 'Data de Nascimento'
      FieldName = 'COL_DT_NASCIMENTO'
      Origin = 'COL_DT_NASCIMENTO'
    end
    object fdqryLISTA_COLABORADORCOL_ENDERECO: TStringField
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'COL_ENDERECO'
      Origin = 'COL_ENDERECO'
      Size = 100
    end
    object fdqryLISTA_COLABORADORCOL_BAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'COL_BAIRRO'
      Origin = 'COL_BAIRRO'
      Size = 50
    end
    object fdqryLISTA_COLABORADORCOL_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'COL_NUMERO'
      Origin = 'COL_NUMERO'
      Size = 10
    end
    object fdqryLISTA_COLABORADORCOL_COMPLEMENTO: TStringField
      DisplayLabel = 'Complemento'
      FieldName = 'COL_COMPLEMENTO'
      Origin = 'COL_COMPLEMENTO'
      Size = 50
    end
    object fdqryLISTA_COLABORADORCOL_CIDADE: TIntegerField
      DisplayLabel = 'Cidade'
      FieldName = 'COL_CIDADE'
      Origin = 'COL_CIDADE'
    end
    object fdqryLISTA_COLABORADORCOL_CEP: TStringField
      DisplayLabel = 'Cep'
      FieldName = 'COL_CEP'
      Origin = 'COL_CEP'
      Size = 10
    end
    object fdqryLISTA_COLABORADORCOL_SALARIO: TBCDField
      DisplayLabel = 'Sal'#225'rio'
      FieldName = 'COL_SALARIO'
      Origin = 'COL_SALARIO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_COLABORADORCOL_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'COL_STATUS'
      Origin = 'COL_STATUS'
      Size = 1
    end
    object fdqryLISTA_COLABORADORCOL_PROFISSAO: TStringField
      DisplayLabel = 'Profiss'#227'o'
      FieldName = 'COL_PROFISSAO'
      Origin = 'COL_PROFISSAO'
      Size = 50
    end
    object fdqryLISTA_COLABORADORCOL_CPF: TStringField
      DisplayLabel = 'CPF'
      FieldName = 'COL_CPF'
      Origin = 'COL_CPF'
      Size = 11
    end
    object fdqryLISTA_COLABORADORCOL_RG: TStringField
      DisplayLabel = 'RG'
      FieldName = 'COL_RG'
      Origin = 'COL_RG'
      Size = 10
    end
    object fdqryLISTA_COLABORADORCOL_ESTADO_CIVIL: TStringField
      DisplayLabel = 'Estado Civil'
      FieldName = 'COL_ESTADO_CIVIL'
      Origin = 'COL_ESTADO_CIVIL'
    end
    object fdqryLISTA_COLABORADORCOL_DT_CADASTRO: TDateField
      DisplayLabel = 'Data de Cadastro'
      FieldName = 'COL_DT_CADASTRO'
      Origin = 'COL_DT_CADASTRO'
    end
    object fdqryLISTA_COLABORADORCOL_EDITADO: TStringField
      DisplayLabel = 'Editado'
      FieldName = 'COL_EDITADO'
      Origin = 'COL_EDITADO'
      Size = 1
    end
    object fdqryLISTA_COLABORADORCOL_FUNCAO: TStringField
      DisplayLabel = 'Fun'#231#227'o'
      FieldName = 'COL_FUNCAO'
      Origin = 'COL_FUNCAO'
      Size = 1
    end
    object fdqryLISTA_COLABORADORCOL_SERIE: TStringField
      FieldName = 'COL_SERIE'
      Origin = 'COL_SERIE'
      Size = 10
    end
    object fdqryLISTA_COLABORADORCOL_TITULO_ELEITOR: TStringField
      FieldName = 'COL_TITULO_ELEITOR'
      Origin = 'COL_TITULO_ELEITOR'
      Size = 15
    end
    object fdqryLISTA_COLABORADORCOL_TITULO_ZONA: TStringField
      FieldName = 'COL_TITULO_ZONA'
      Origin = 'COL_TITULO_ZONA'
      Size = 5
    end
    object fdqryLISTA_COLABORADORCOL_TITULO_SECAO: TStringField
      FieldName = 'COL_TITULO_SECAO'
      Origin = 'COL_TITULO_SECAO'
    end
    object fdqryLISTA_COLABORADORCOL_PIS: TStringField
      FieldName = 'COL_PIS'
      Origin = 'COL_PIS'
      Size = 15
    end
    object fdqryLISTA_COLABORADORCOL_DATA_ADMISSAO: TDateField
      FieldName = 'COL_DATA_ADMISSAO'
      Origin = 'COL_DATA_ADMISSAO'
    end
    object fdqryLISTA_COLABORADORCOL_DATA_AFASTAMENTO: TDateField
      FieldName = 'COL_DATA_AFASTAMENTO'
      Origin = 'COL_DATA_AFASTAMENTO'
    end
    object fdqryLISTA_COLABORADORCOL_HORARIO_ENTRADA: TTimeField
      FieldName = 'COL_HORARIO_ENTRADA'
      Origin = 'COL_HORARIO_ENTRADA'
    end
    object fdqryLISTA_COLABORADORCOL_INTERVALO_INCIAIL: TTimeField
      FieldName = 'COL_INTERVALO_INCIAIL'
      Origin = 'COL_INTERVALO_INCIAIL'
    end
    object fdqryLISTA_COLABORADORCOL_INTERVALO_FINAL: TTimeField
      FieldName = 'COL_INTERVALO_FINAL'
      Origin = 'COL_INTERVALO_FINAL'
    end
    object fdqryLISTA_COLABORADORCOL_HORARIO_SAIDA: TTimeField
      FieldName = 'COL_HORARIO_SAIDA'
      Origin = 'COL_HORARIO_SAIDA'
    end
    object fdqryLISTA_COLABORADORCOL_RAZAO_SOCIAL_REGISTRADA: TStringField
      FieldName = 'COL_RAZAO_SOCIAL_REGISTRADA'
      Origin = 'COL_RAZAO_SOCIAL_REGISTRADA'
      Size = 80
    end
    object fdqryLISTA_COLABORADORCOL_CARTAO_PONTO: TStringField
      FieldName = 'COL_CARTAO_PONTO'
      Origin = 'COL_CARTAO_PONTO'
      Size = 10
    end
    object fdqryLISTA_COLABORADORCOL_CARTEIRA_TRABALHO: TStringField
      FieldName = 'COL_CARTEIRA_TRABALHO'
      Origin = 'COL_CARTEIRA_TRABALHO'
      Size = 10
    end
    object fdqryLISTA_COLABORADORCOL_SALARIO_VALOR: TBCDField
      FieldName = 'COL_SALARIO_VALOR'
      Origin = 'COL_SALARIO_VALOR'
      Precision = 18
      Size = 2
    end
  end
  object dtsLISTA_COLABORADOR: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_COLABORADOR
    Left = 104
    Top = 160
  end
  object dtsTB_COLABORADOR: TDataSource
    DataSet = fdqryTB_COLABORADOR
    Left = 264
    Top = 160
  end
  object fdqryPESQUISA_COLABORADOR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = transColaborador
    SQL.Strings = (
      'select '
      '    tb_colaborador.col_empresa,'
      '    tb_colaborador.col_id,'
      '    tb_colaborador.col_nome,'
      '    tb_colaborador.col_apelido,'
      '    tb_colaborador.col_dt_nascimento,'
      '    tb_colaborador.col_endereco,'
      '    tb_colaborador.col_bairro,'
      '    tb_colaborador.col_numero,'
      '    tb_colaborador.col_complemento,'
      '    tb_colaborador.col_cidade,'
      '    tb_colaborador.col_cep,'
      '    tb_colaborador.col_funcao,'
      '    tb_colaborador.col_salario,'
      '    tb_colaborador.col_status,'
      '    tb_colaborador.col_profissao,'
      '    tb_colaborador.col_cpf,'
      '    tb_colaborador.col_rg,'
      '    tb_colaborador.col_estado_civil,'
      '    tb_colaborador.col_dt_cadastro,'
      '    tb_colaborador.col_editado,'
      '    tb_colaborador.col_carteira_trabalho,'
      '    tb_colaborador.col_serie,'
      '    tb_colaborador.col_titulo_eleitor,'
      '    tb_colaborador.col_titulo_zona,'
      '    tb_colaborador.col_titulo_secao,'
      '    tb_colaborador.col_pis,'
      '    tb_colaborador.col_data_admissao,'
      '    tb_colaborador.col_data_afastamento,'
      '    tb_colaborador.col_horario_entrada,'
      '    tb_colaborador.col_intervalo_inciail,'
      '    tb_colaborador.col_intervalo_final,'
      '    tb_colaborador.col_horario_saida,'
      '    tb_colaborador.col_razao_social_registrada,'
      '    tb_colaborador.col_cartao_ponto'
      'from tb_colaborador'
      'where '
      '   ('
      '      (tb_colaborador.col_empresa = :col_empresa)'
      '   and '
      '      (tb_colaborador.col_status = '#39'A'#39' )'
      '   )'
      'order by tb_colaborador.col_nome')
    Left = 424
    Top = 104
    ParamData = <
      item
        Name = 'COL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_COLABORADORCOL_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'COL_ID'
      Origin = 'COL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_COLABORADORCOL_NOME: TStringField
      DisplayLabel = 'Nome'
      DisplayWidth = 60
      FieldName = 'COL_NOME'
      Origin = 'COL_NOME'
      Size = 100
    end
    object fdqryPESQUISA_COLABORADORCOL_APELIDO: TStringField
      DisplayLabel = 'Apelido'
      DisplayWidth = 40
      FieldName = 'COL_APELIDO'
      Origin = 'COL_APELIDO'
      Size = 80
    end
  end
  object dtsPESQUISA_COLABORADOR: TDataSource
    DataSet = fdqryPESQUISA_COLABORADOR
    Left = 424
    Top = 160
  end
  object fdqryTB_COLABORADOR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = transColaborador
    SQL.Strings = (
      'select '
      '    tb_colaborador.col_empresa,'
      '    tb_colaborador.col_id,'
      '    tb_colaborador.col_nome,'
      '    tb_colaborador.col_apelido,'
      '    tb_colaborador.col_dt_nascimento,'
      '    tb_colaborador.col_endereco,'
      '    tb_colaborador.col_bairro,'
      '    tb_colaborador.col_numero,'
      '    tb_colaborador.col_complemento,'
      '    tb_colaborador.col_cidade,'
      '    tb_colaborador.col_cep,'
      '    tb_colaborador.col_funcao,    '
      '    tb_colaborador.col_status,'
      '    tb_colaborador.col_profissao,'
      '    tb_colaborador.col_cpf,'
      '    tb_colaborador.col_rg,'
      '    tb_colaborador.col_estado_civil,'
      '    tb_colaborador.col_dt_cadastro,'
      '    tb_colaborador.col_editado,'
      '    tb_colaborador.col_carteira_trabalho,'
      '    tb_colaborador.col_serie,'
      '    tb_colaborador.col_titulo_eleitor,'
      '    tb_colaborador.col_titulo_zona,'
      '    tb_colaborador.col_titulo_secao,'
      '    tb_colaborador.col_pis,'
      '    tb_colaborador.col_data_admissao,'
      '    tb_colaborador.col_data_afastamento,'
      '    tb_colaborador.col_horario_entrada,'
      '    tb_colaborador.col_intervalo_inciail,'
      '    tb_colaborador.col_intervalo_final,'
      '    tb_colaborador.col_horario_saida,'
      '    tb_colaborador.col_razao_social_registrada,'
      '    tb_colaborador.col_cartao_ponto,'
      '    tb_colaborador.col_salario,'
      '    tb_colaborador.col_salario_valor'
      'from tb_colaborador'
      'where '
      '   ('
      '      (tb_colaborador.col_empresa = :col_empresa)'
      '   and '
      '      (tb_colaborador.col_id = :col_id)'
      '   )')
    Left = 264
    Top = 104
    ParamData = <
      item
        Name = 'COL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'COL_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_COLABORADORCOL_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'COL_EMPRESA'
      Origin = 'COL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_COLABORADORCOL_ID: TIntegerField
      DisplayLabel = 'Id'
      FieldName = 'COL_ID'
      Origin = 'COL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_COLABORADORCOL_NOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'COL_NOME'
      Origin = 'COL_NOME'
      Size = 100
    end
    object fdqryTB_COLABORADORCOL_APELIDO: TStringField
      DisplayLabel = 'Apelido'
      FieldName = 'COL_APELIDO'
      Origin = 'COL_APELIDO'
      Size = 80
    end
    object fdqryTB_COLABORADORCOL_DT_NASCIMENTO: TDateField
      DisplayLabel = 'Data de Nascimento'
      FieldName = 'COL_DT_NASCIMENTO'
      Origin = 'COL_DT_NASCIMENTO'
    end
    object fdqryTB_COLABORADORCOL_ENDERECO: TStringField
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'COL_ENDERECO'
      Origin = 'COL_ENDERECO'
      Size = 100
    end
    object fdqryTB_COLABORADORCOL_BAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'COL_BAIRRO'
      Origin = 'COL_BAIRRO'
      Size = 50
    end
    object fdqryTB_COLABORADORCOL_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'COL_NUMERO'
      Origin = 'COL_NUMERO'
      Size = 10
    end
    object fdqryTB_COLABORADORCOL_COMPLEMENTO: TStringField
      DisplayLabel = 'Complemento'
      FieldName = 'COL_COMPLEMENTO'
      Origin = 'COL_COMPLEMENTO'
      Size = 50
    end
    object fdqryTB_COLABORADORCOL_CIDADE: TIntegerField
      DisplayLabel = 'Cidade'
      FieldName = 'COL_CIDADE'
      Origin = 'COL_CIDADE'
    end
    object fdqryTB_COLABORADORCOL_CEP: TStringField
      DisplayLabel = 'Cep'
      FieldName = 'COL_CEP'
      Origin = 'COL_CEP'
      Size = 10
    end
    object fdqryTB_COLABORADORCOL_SALARIO: TBCDField
      DisplayLabel = 'Sal'#225'rio'
      FieldName = 'COL_SALARIO'
      Origin = 'COL_SALARIO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_COLABORADORCOL_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'COL_STATUS'
      Origin = 'COL_STATUS'
      Size = 1
    end
    object fdqryTB_COLABORADORCOL_PROFISSAO: TStringField
      DisplayLabel = 'Profiss'#227'o'
      FieldName = 'COL_PROFISSAO'
      Origin = 'COL_PROFISSAO'
      Size = 50
    end
    object fdqryTB_COLABORADORCOL_CPF: TStringField
      DisplayLabel = 'CPF'
      FieldName = 'COL_CPF'
      Origin = 'COL_CPF'
      Size = 11
    end
    object fdqryTB_COLABORADORCOL_RG: TStringField
      DisplayLabel = 'RG'
      FieldName = 'COL_RG'
      Origin = 'COL_RG'
      Size = 10
    end
    object fdqryTB_COLABORADORCOL_ESTADO_CIVIL: TStringField
      DisplayLabel = 'Estado Civil'
      FieldName = 'COL_ESTADO_CIVIL'
      Origin = 'COL_ESTADO_CIVIL'
    end
    object fdqryTB_COLABORADORCOL_DT_CADASTRO: TDateField
      DisplayLabel = 'Data Cadastro'
      FieldName = 'COL_DT_CADASTRO'
      Origin = 'COL_DT_CADASTRO'
    end
    object fdqryTB_COLABORADORCOL_EDITADO: TStringField
      DisplayLabel = 'Editado'
      FieldName = 'COL_EDITADO'
      Origin = 'COL_EDITADO'
      Size = 1
    end
    object fdqryTB_COLABORADORCOL_FUNCAO: TStringField
      DisplayLabel = 'Fun'#231#227'o'
      FieldName = 'COL_FUNCAO'
      Origin = 'COL_FUNCAO'
      Size = 1
    end
    object fdqryTB_COLABORADORCOL_SERIE: TStringField
      FieldName = 'COL_SERIE'
      Origin = 'COL_SERIE'
      Size = 10
    end
    object fdqryTB_COLABORADORCOL_TITULO_ELEITOR: TStringField
      FieldName = 'COL_TITULO_ELEITOR'
      Origin = 'COL_TITULO_ELEITOR'
      Size = 15
    end
    object fdqryTB_COLABORADORCOL_TITULO_ZONA: TStringField
      FieldName = 'COL_TITULO_ZONA'
      Origin = 'COL_TITULO_ZONA'
      Size = 5
    end
    object fdqryTB_COLABORADORCOL_TITULO_SECAO: TStringField
      FieldName = 'COL_TITULO_SECAO'
      Origin = 'COL_TITULO_SECAO'
    end
    object fdqryTB_COLABORADORCOL_PIS: TStringField
      FieldName = 'COL_PIS'
      Origin = 'COL_PIS'
      Size = 15
    end
    object fdqryTB_COLABORADORCOL_DATA_ADMISSAO: TDateField
      FieldName = 'COL_DATA_ADMISSAO'
      Origin = 'COL_DATA_ADMISSAO'
    end
    object fdqryTB_COLABORADORCOL_DATA_AFASTAMENTO: TDateField
      FieldName = 'COL_DATA_AFASTAMENTO'
      Origin = 'COL_DATA_AFASTAMENTO'
    end
    object fdqryTB_COLABORADORCOL_HORARIO_ENTRADA: TTimeField
      FieldName = 'COL_HORARIO_ENTRADA'
      Origin = 'COL_HORARIO_ENTRADA'
    end
    object fdqryTB_COLABORADORCOL_INTERVALO_INCIAIL: TTimeField
      FieldName = 'COL_INTERVALO_INCIAIL'
      Origin = 'COL_INTERVALO_INCIAIL'
    end
    object fdqryTB_COLABORADORCOL_INTERVALO_FINAL: TTimeField
      FieldName = 'COL_INTERVALO_FINAL'
      Origin = 'COL_INTERVALO_FINAL'
    end
    object fdqryTB_COLABORADORCOL_HORARIO_SAIDA: TTimeField
      FieldName = 'COL_HORARIO_SAIDA'
      Origin = 'COL_HORARIO_SAIDA'
    end
    object fdqryTB_COLABORADORCOL_RAZAO_SOCIAL_REGISTRADA: TStringField
      FieldName = 'COL_RAZAO_SOCIAL_REGISTRADA'
      Origin = 'COL_RAZAO_SOCIAL_REGISTRADA'
      Size = 80
    end
    object fdqryTB_COLABORADORCOL_CARTAO_PONTO: TStringField
      FieldName = 'COL_CARTAO_PONTO'
      Origin = 'COL_CARTAO_PONTO'
      Size = 10
    end
    object fdqryTB_COLABORADORCOL_CARTEIRA_TRABALHO: TStringField
      FieldName = 'COL_CARTEIRA_TRABALHO'
      Origin = 'COL_CARTEIRA_TRABALHO'
      Size = 10
    end
    object fdqryTB_COLABORADORCOL_SALARIO_VALOR: TBCDField
      FieldName = 'COL_SALARIO_VALOR'
      Origin = 'COL_SALARIO_VALOR'
      Precision = 18
      Size = 2
    end
  end
end
