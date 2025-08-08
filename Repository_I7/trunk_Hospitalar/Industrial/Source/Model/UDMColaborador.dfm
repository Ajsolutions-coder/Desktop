object DMColaborador: TDMColaborador
  OldCreateOrder = False
  Height = 390
  Width = 838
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
      'order by tb_colaborador.col_id desc')
    Left = 96
    Top = 104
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
    Left = 96
    Top = 152
  end
  object dtsTB_COLABORADOR: TDataSource
    DataSet = fdqryTB_COLABORADOR
    Left = 264
    Top = 152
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
      '      (tb_colaborador.col_status = '#39'A'#39' )'
      '   )'
      'order by tb_colaborador.col_nome')
    Left = 104
    Top = 224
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
    Left = 104
    Top = 272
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
      '    tb_colaborador.col_salario_valor,'
      '    tb_colaborador.col_banco,'
      '    tb_colaborador.col_agencia,'
      '    tb_colaborador.col_agencia_dig,'
      '    tb_colaborador.col_conta,'
      '    tb_colaborador.col_conta_dig,'
      '    tb_colaborador.col_cc_ag_dig,'
      '    tb_colaborador.col_descanso_domingo,'
      '    tb_colaborador.col_descanso_segunda,'
      '    tb_colaborador.col_descanso_terca,'
      '    tb_colaborador.col_descanso_quarta,'
      '    tb_colaborador.col_descanso_quinta,'
      '    tb_colaborador.col_descanso_sexta,'
      '    tb_colaborador.col_descanso_sabado'
      'from tb_colaborador'
      'where '
      '   ('
      '      (tb_colaborador.col_id = :col_id)'
      '   )')
    Left = 264
    Top = 104
    ParamData = <
      item
        Name = 'COL_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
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
    object fdqryTB_COLABORADORCOL_BANCO: TStringField
      DisplayLabel = 'Banco'
      FieldName = 'COL_BANCO'
      Origin = 'COL_BANCO'
      Size = 10
    end
    object fdqryTB_COLABORADORCOL_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'COL_AGENCIA'
      Origin = 'COL_AGENCIA'
      Size = 15
    end
    object fdqryTB_COLABORADORCOL_AGENCIA_DIG: TStringField
      DisplayLabel = 'Ag. Dig'
      FieldName = 'COL_AGENCIA_DIG'
      Origin = 'COL_AGENCIA_DIG'
      Size = 1
    end
    object fdqryTB_COLABORADORCOL_CONTA: TStringField
      DisplayLabel = 'Conta'
      FieldName = 'COL_CONTA'
      Origin = 'COL_CONTA'
      Size = 15
    end
    object fdqryTB_COLABORADORCOL_CONTA_DIG: TStringField
      DisplayLabel = 'Conta Dig'
      FieldName = 'COL_CONTA_DIG'
      Origin = 'COL_CONTA_DIG'
      Size = 1
    end
    object fdqryTB_COLABORADORCOL_CC_AG_DIG: TStringField
      DisplayLabel = 'CC Ag Dig'
      FieldName = 'COL_CC_AG_DIG'
      Origin = 'COL_CC_AG_DIG'
      Size = 1
    end
    object fdqryTB_COLABORADORCOL_DESCANSO_DOMINGO: TStringField
      FieldName = 'COL_DESCANSO_DOMINGO'
      Origin = 'COL_DESCANSO_DOMINGO'
      Size = 1
    end
    object fdqryTB_COLABORADORCOL_DESCANSO_SEGUNDA: TStringField
      FieldName = 'COL_DESCANSO_SEGUNDA'
      Origin = 'COL_DESCANSO_SEGUNDA'
      Size = 1
    end
    object fdqryTB_COLABORADORCOL_DESCANSO_TERCA: TStringField
      FieldName = 'COL_DESCANSO_TERCA'
      Origin = 'COL_DESCANSO_TERCA'
      Size = 1
    end
    object fdqryTB_COLABORADORCOL_DESCANSO_QUARTA: TStringField
      FieldName = 'COL_DESCANSO_QUARTA'
      Origin = 'COL_DESCANSO_QUARTA'
      Size = 1
    end
    object fdqryTB_COLABORADORCOL_DESCANSO_QUINTA: TStringField
      FieldName = 'COL_DESCANSO_QUINTA'
      Origin = 'COL_DESCANSO_QUINTA'
      Size = 1
    end
    object fdqryTB_COLABORADORCOL_DESCANSO_SEXTA: TStringField
      FieldName = 'COL_DESCANSO_SEXTA'
      Origin = 'COL_DESCANSO_SEXTA'
      Size = 1
    end
    object fdqryTB_COLABORADORCOL_DESCANSO_SABADO: TStringField
      FieldName = 'COL_DESCANSO_SABADO'
      Origin = 'COL_DESCANSO_SABADO'
      Size = 1
    end
  end
  object dsLISTA_COL_OCOR: TDataSource
    DataSet = fdqryLISTA_COL_OCOR
    Left = 264
    Top = 272
  end
  object fdqryLISTA_COL_OCOR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = transColaborador
    SQL.Strings = (
      'select '
      '    tb_colaborador_ocorrencia.coc_empresa,'
      '    tb_colaborador_ocorrencia.coc_id,'
      '    tb_colaborador_ocorrencia.coc_descricao,'
      '    tb_colaborador_ocorrencia.coc_colaborador,'
      '    tb_colaborador_ocorrencia.coc_dt_emissao,'
      '    tb_colaborador_ocorrencia.coc_fator,'
      '    tb_colaborador_ocorrencia.coc_valor,'
      '    tb_colaborador_ocorrencia.coc_observacao,'
      '    tb_colaborador_ocorrencia.coc_status,'
      '    tb_colaborador_ocorrencia.coc_usuario,'
      '    tb_colaborador_ocorrencia.coc_tipo,'
      '    tb_colaborador_ocorrencia.coc_ocorrencia,'
      '    tb_colaborador_ocorrencia.coc_janeiro,'
      '    tb_colaborador_ocorrencia.coc_fevereiro,'
      '    tb_colaborador_ocorrencia.coc_marco,'
      '    tb_colaborador_ocorrencia.coc_abril,'
      '    tb_colaborador_ocorrencia.coc_maio,'
      '    tb_colaborador_ocorrencia.coc_junho,'
      '    tb_colaborador_ocorrencia.coc_julho,'
      '    tb_colaborador_ocorrencia.coc_agosto,'
      '    tb_colaborador_ocorrencia.coc_setembro,'
      '    tb_colaborador_ocorrencia.coc_outubro,'
      '    tb_colaborador_ocorrencia.coc_novembro,'
      '    tb_colaborador_ocorrencia.coc_dezembro,'
      '    tb_colaborador_ocorrencia.coc_repetir_anual,'
      '    tb_usuario.usu_nome'
      'from tb_colaborador_ocorrencia'
      
        '   left outer join tb_ocorrencia on (tb_colaborador_ocorrencia.c' +
        'oc_ocorrencia = tb_ocorrencia.oco_id)'
      
        '   left outer join tb_usuario on (tb_colaborador_ocorrencia.coc_' +
        'usuario = tb_usuario.usu_id)'
      'where '
      '   ('
      
        '      (tb_colaborador_ocorrencia.coc_colaborador = :coc_colabora' +
        'dor)'
      '     and'
      '      (tb_colaborador_ocorrencia.coc_status in('#39'F'#39', '#39'A'#39'))'
      '   )'
      'order by tb_colaborador_ocorrencia.coc_id')
    Left = 264
    Top = 224
    ParamData = <
      item
        Name = 'COC_COLABORADOR'
        DataType = ftString
        ParamType = ptInput
        Size = 1
        Value = Null
      end>
    object fdqryLISTA_COL_OCORCOC_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'COC_EMPRESA'
      Origin = 'COC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_COL_OCORCOC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'COC_ID'
      Origin = 'COC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_COL_OCORCOC_COLABORADOR: TIntegerField
      DisplayLabel = 'Colaborador'
      FieldName = 'COC_COLABORADOR'
      Origin = 'COC_COLABORADOR'
    end
    object fdqryLISTA_COL_OCORCOC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'COC_DT_EMISSAO'
      Origin = 'COC_DT_EMISSAO'
    end
    object fdqryLISTA_COL_OCORCOC_VALOR: TBCDField
      DisplayLabel = 'Valor '
      FieldName = 'COC_VALOR'
      Origin = 'COC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_COL_OCORCOC_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'COC_OBSERVACAO'
      Origin = 'COC_OBSERVACAO'
    end
    object fdqryLISTA_COL_OCORCOC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'COC_STATUS'
      Origin = 'COC_STATUS'
      Size = 1
    end
    object fdqryLISTA_COL_OCORCOC_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'COC_USUARIO'
      Origin = 'COC_USUARIO'
    end
    object fdqryLISTA_COL_OCORUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_COL_OCORCOC_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'COC_TIPO'
      Origin = 'COC_TIPO'
      Size = 1
    end
    object fdqryLISTA_COL_OCORCOC_OCORRENCIA: TIntegerField
      DisplayLabel = 'Ocorr'#234'ncia'
      FieldName = 'COC_OCORRENCIA'
      Origin = 'COC_OCORRENCIA'
    end
    object fdqryLISTA_COL_OCORCOC_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'COC_DESCRICAO'
      Origin = 'COC_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_COL_OCORCOC_FATOR: TStringField
      DisplayLabel = 'Fator'
      FieldName = 'COC_FATOR'
      Origin = 'COC_FATOR'
      Size = 10
    end
    object fdqryLISTA_COL_OCORCOC_JANEIRO: TStringField
      DisplayLabel = 'Janeiro'
      FieldName = 'COC_JANEIRO'
      Origin = 'COC_JANEIRO'
      Size = 1
    end
    object fdqryLISTA_COL_OCORCOC_FEVEREIRO: TStringField
      DisplayLabel = 'Fevereiro'
      FieldName = 'COC_FEVEREIRO'
      Origin = 'COC_FEVEREIRO'
      Size = 1
    end
    object fdqryLISTA_COL_OCORCOC_MARCO: TStringField
      DisplayLabel = 'Mar'#231'o'
      FieldName = 'COC_MARCO'
      Origin = 'COC_MARCO'
      Size = 1
    end
    object fdqryLISTA_COL_OCORCOC_ABRIL: TStringField
      DisplayLabel = 'Abril'
      FieldName = 'COC_ABRIL'
      Origin = 'COC_ABRIL'
      Size = 1
    end
    object fdqryLISTA_COL_OCORCOC_MAIO: TStringField
      DisplayLabel = 'Maio'
      FieldName = 'COC_MAIO'
      Origin = 'COC_MAIO'
      Size = 1
    end
    object fdqryLISTA_COL_OCORCOC_JUNHO: TStringField
      DisplayLabel = 'Junho'
      FieldName = 'COC_JUNHO'
      Origin = 'COC_JUNHO'
      Size = 1
    end
    object fdqryLISTA_COL_OCORCOC_JULHO: TStringField
      DisplayLabel = 'Julho'
      FieldName = 'COC_JULHO'
      Origin = 'COC_JULHO'
      Size = 1
    end
    object fdqryLISTA_COL_OCORCOC_AGOSTO: TStringField
      DisplayLabel = 'Agosto'
      FieldName = 'COC_AGOSTO'
      Origin = 'COC_AGOSTO'
      Size = 1
    end
    object fdqryLISTA_COL_OCORCOC_SETEMBRO: TStringField
      DisplayLabel = 'Setembro'
      FieldName = 'COC_SETEMBRO'
      Origin = 'COC_SETEMBRO'
      Size = 1
    end
    object fdqryLISTA_COL_OCORCOC_OUTUBRO: TStringField
      DisplayLabel = 'Outubro'
      FieldName = 'COC_OUTUBRO'
      Origin = 'COC_OUTUBRO'
      Size = 1
    end
    object fdqryLISTA_COL_OCORCOC_NOVEMBRO: TStringField
      DisplayLabel = 'Novembro'
      FieldName = 'COC_NOVEMBRO'
      Origin = 'COC_NOVEMBRO'
      Size = 1
    end
    object fdqryLISTA_COL_OCORCOC_DEZEMBRO: TStringField
      DisplayLabel = 'Dezembro'
      FieldName = 'COC_DEZEMBRO'
      Origin = 'COC_DEZEMBRO'
      Size = 1
    end
    object fdqryLISTA_COL_OCORCOC_REPETIR_ANUAL: TStringField
      DisplayLabel = 'Repetir Anualmente'
      FieldName = 'COC_REPETIR_ANUAL'
      Origin = 'COC_REPETIR_ANUAL'
      Size = 1
    end
  end
  object fdqryLISTA_FOLHA_PAG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = transColaborador
    SQL.Strings = (
      'select '
      '    tb_folha_pagamento.flp_empresa,'
      '    tb_folha_pagamento.flp_id,'
      '    tb_folha_pagamento.flp_status,'
      '    tb_folha_pagamento.flp_dt_emissao,'
      '    tb_folha_pagamento.flp_dt_pagamento,'
      '    tb_folha_pagamento.flp_colaborador,'
      '    tb_folha_pagamento.flp_usuario,'
      '    tb_folha_pagamento.flp_valor_total,'
      '    tb_folha_pagamento.flp_valor_debito,'
      '    tb_folha_pagamento.flp_valor_credito,'
      '    tb_folha_pagamento.flp_salario_base,'
      '    tb_folha_pagamento.flp_mes,'
      '    tb_folha_pagamento.flp_ano'
      'from tb_folha_pagamento'
      'where '
      '   ('
      '      (tb_folha_pagamento.flp_empresa = :flp_empresa)'
      '   and '
      '      (tb_folha_pagamento.flp_colaborador = :flp_colaborador)'
      '   )'
      'order by tb_folha_pagamento.flp_id desc')
    Left = 440
    Top = 104
    ParamData = <
      item
        Name = 'FLP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FLP_COLABORADOR'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_FOLHA_PAGFLP_EMPRESA: TIntegerField
      FieldName = 'FLP_EMPRESA'
      Origin = 'FLP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FOLHA_PAGFLP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'FLP_ID'
      Origin = 'FLP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FOLHA_PAGFLP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'FLP_STATUS'
      Origin = 'FLP_STATUS'
      Size = 1
    end
    object fdqryLISTA_FOLHA_PAGFLP_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'FLP_DT_EMISSAO'
      Origin = 'FLP_DT_EMISSAO'
    end
    object fdqryLISTA_FOLHA_PAGFLP_COLABORADOR: TIntegerField
      DisplayLabel = 'Colaborador'
      FieldName = 'FLP_COLABORADOR'
      Origin = 'FLP_COLABORADOR'
    end
    object fdqryLISTA_FOLHA_PAGFLP_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'FLP_USUARIO'
      Origin = 'FLP_USUARIO'
    end
    object fdqryLISTA_FOLHA_PAGFLP_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor total'
      FieldName = 'FLP_VALOR_TOTAL'
      Origin = 'FLP_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FOLHA_PAGFLP_VALOR_DEBITO: TBCDField
      DisplayLabel = 'Descontos'
      FieldName = 'FLP_VALOR_DEBITO'
      Origin = 'FLP_VALOR_DEBITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FOLHA_PAGFLP_VALOR_CREDITO: TBCDField
      DisplayLabel = 'Vencimentos'
      FieldName = 'FLP_VALOR_CREDITO'
      Origin = 'FLP_VALOR_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FOLHA_PAGFLP_SALARIO_BASE: TIntegerField
      DisplayLabel = 'Sal'#225'rio Base'
      FieldName = 'FLP_SALARIO_BASE'
      Origin = 'FLP_SALARIO_BASE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_FOLHA_PAGFLP_MES: TIntegerField
      DisplayLabel = 'M'#234's'
      FieldName = 'FLP_MES'
      Origin = 'FLP_MES'
    end
    object fdqryLISTA_FOLHA_PAGFLP_ANO: TIntegerField
      DisplayLabel = 'Ano'
      FieldName = 'FLP_ANO'
      Origin = 'FLP_ANO'
    end
    object fdqryLISTA_FOLHA_PAGFLP_DT_PAGAMENTO: TDateField
      DisplayLabel = 'Dt. Pagamento'
      FieldName = 'FLP_DT_PAGAMENTO'
      Origin = 'FLP_DT_PAGAMENTO'
    end
  end
  object dsLISTA_FOLHA_PAG: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_FOLHA_PAG
    Left = 440
    Top = 152
  end
  object fdqryIMPORTAR_OCORRENCIA: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_ocorrencia.oco_empresa,'
      '    tb_ocorrencia.oco_id,'
      '    tb_ocorrencia.oco_descricao,'
      '    tb_ocorrencia.oco_tipo,'
      '    tb_ocorrencia.oco_fator,'
      '    tb_ocorrencia.oco_valor,'
      '    tb_ocorrencia.oco_status,'
      '    tb_ocorrencia.oco_repetir_anual,'
      '    tb_ocorrencia.oco_todos_col,'
      '    tb_ocorrencia.oco_janeiro,'
      '    tb_ocorrencia.oco_fevereiro,'
      '    tb_ocorrencia.oco_marco,'
      '    tb_ocorrencia.oco_abril,'
      '    tb_ocorrencia.oco_maio,'
      '    tb_ocorrencia.oco_junho,'
      '    tb_ocorrencia.oco_julho,'
      '    tb_ocorrencia.oco_agosto,'
      '    tb_ocorrencia.oco_setembro,'
      '    tb_ocorrencia.oco_outubro,'
      '    tb_ocorrencia.oco_novembro,'
      '    tb_ocorrencia.oco_dezembro'
      'from tb_ocorrencia'
      'where '
      '   ('
      '      (tb_ocorrencia.oco_status = '#39'A'#39')'
      '    and'
      '      (tb_ocorrencia.oco_todos_col = '#39'S'#39')'
      '    and'
      '      (tb_ocorrencia.oco_id not in (select'
      
        '                                    tb_colaborador_ocorrencia.co' +
        'c_ocorrencia'
      '                                from tb_colaborador_ocorrencia'
      '                                where '
      '                                   ('
      
        '                                      (tb_colaborador_ocorrencia' +
        '.coc_colaborador = :coc_colaborador)'
      '                                   )'
      '                                )'
      '    )'
      '   )'
      'order by tb_ocorrencia.oco_descricao ')
    Left = 438
    Top = 224
    ParamData = <
      item
        Name = 'COC_COLABORADOR'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryIMPORTAR_OCORRENCIAOCO_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'OCO_EMPRESA'
      Origin = 'OCO_EMPRESA'
    end
    object fdqryIMPORTAR_OCORRENCIAOCO_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'OCO_ID'
      Origin = 'OCO_ID'
    end
    object fdqryIMPORTAR_OCORRENCIAOCO_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'OCO_DESCRICAO'
      Origin = 'OCO_DESCRICAO'
      Size = 100
    end
    object fdqryIMPORTAR_OCORRENCIAOCO_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'OCO_TIPO'
      Origin = 'OCO_TIPO'
      Size = 1
    end
    object fdqryIMPORTAR_OCORRENCIAOCO_FATOR: TStringField
      DisplayLabel = 'Fator'
      FieldName = 'OCO_FATOR'
      Origin = 'OCO_FATOR'
      Size = 1
    end
    object fdqryIMPORTAR_OCORRENCIAOCO_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'OCO_VALOR'
      Origin = 'OCO_VALOR'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_OCORRENCIAOCO_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'OCO_STATUS'
      Origin = 'OCO_STATUS'
      Size = 1
    end
    object fdqryIMPORTAR_OCORRENCIAOCO_REPETIR_ANUAL: TStringField
      FieldName = 'OCO_REPETIR_ANUAL'
      Origin = 'OCO_REPETIR_ANUAL'
      Size = 1
    end
    object fdqryIMPORTAR_OCORRENCIAOCO_TODOS_COL: TStringField
      FieldName = 'OCO_TODOS_COL'
      Origin = 'OCO_TODOS_COL'
      Size = 1
    end
    object fdqryIMPORTAR_OCORRENCIAOCO_JANEIRO: TStringField
      FieldName = 'OCO_JANEIRO'
      Origin = 'OCO_JANEIRO'
      Size = 1
    end
    object fdqryIMPORTAR_OCORRENCIAOCO_FEVEREIRO: TStringField
      FieldName = 'OCO_FEVEREIRO'
      Origin = 'OCO_FEVEREIRO'
      Size = 1
    end
    object fdqryIMPORTAR_OCORRENCIAOCO_MARCO: TStringField
      FieldName = 'OCO_MARCO'
      Origin = 'OCO_MARCO'
      Size = 1
    end
    object fdqryIMPORTAR_OCORRENCIAOCO_ABRIL: TStringField
      FieldName = 'OCO_ABRIL'
      Origin = 'OCO_ABRIL'
      Size = 1
    end
    object fdqryIMPORTAR_OCORRENCIAOCO_MAIO: TStringField
      FieldName = 'OCO_MAIO'
      Origin = 'OCO_MAIO'
      Size = 1
    end
    object fdqryIMPORTAR_OCORRENCIAOCO_JUNHO: TStringField
      FieldName = 'OCO_JUNHO'
      Origin = 'OCO_JUNHO'
      Size = 1
    end
    object fdqryIMPORTAR_OCORRENCIAOCO_JULHO: TStringField
      FieldName = 'OCO_JULHO'
      Origin = 'OCO_JULHO'
      Size = 1
    end
    object fdqryIMPORTAR_OCORRENCIAOCO_AGOSTO: TStringField
      FieldName = 'OCO_AGOSTO'
      Origin = 'OCO_AGOSTO'
      Size = 1
    end
    object fdqryIMPORTAR_OCORRENCIAOCO_SETEMBRO: TStringField
      FieldName = 'OCO_SETEMBRO'
      Origin = 'OCO_SETEMBRO'
      Size = 1
    end
    object fdqryIMPORTAR_OCORRENCIAOCO_OUTUBRO: TStringField
      FieldName = 'OCO_OUTUBRO'
      Origin = 'OCO_OUTUBRO'
      Size = 1
    end
    object fdqryIMPORTAR_OCORRENCIAOCO_NOVEMBRO: TStringField
      FieldName = 'OCO_NOVEMBRO'
      Origin = 'OCO_NOVEMBRO'
      Size = 1
    end
    object fdqryIMPORTAR_OCORRENCIAOCO_DEZEMBRO: TStringField
      FieldName = 'OCO_DEZEMBRO'
      Origin = 'OCO_DEZEMBRO'
      Size = 1
    end
  end
end
