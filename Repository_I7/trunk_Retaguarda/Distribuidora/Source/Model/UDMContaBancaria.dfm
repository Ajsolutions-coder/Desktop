object DMContaBancaria: TDMContaBancaria
  Height = 418
  Width = 850
  object fdtrnsContaBancaria: TFDTransaction
    Left = 94
    Top = 32
  end
  object fdqryLISTA_CONTA_BANCARIA: TFDQuery
    Transaction = fdtrnsContaBancaria
    SQL.Strings = (
      'select '
      '    tb_conta_bancaria.cbc_empresa,'
      '    tb_conta_bancaria.cbc_banco,'
      '    tb_conta_bancaria.cbc_banco_agencia,'
      '    tb_conta_bancaria.cbc_numero_conta,'
      '    tb_conta_bancaria.cbc_dt_lancamento,'
      '    tb_conta_bancaria.cbc_dt_abertura,'
      '    tb_conta_bancaria.cbc_titular,'
      '    tb_conta_bancaria.cbc_limite,'
      '    tb_conta_bancaria.cbc_status,'
      '    tb_banco.bco_nome_banco,'
      
        '    (select coalesce(valor_saldo, 0) from sp_saldo_conta_bancari' +
        'a(tb_conta_bancaria.cbc_empresa,'
      
        '                                                                ' +
        'tb_conta_bancaria.cbc_banco,'
      
        '                                                                ' +
        'tb_conta_bancaria.cbc_banco_agencia,'
      
        '                                                                ' +
        'tb_conta_bancaria.cbc_numero_conta,'
      
        '                                                                ' +
        'current_date)) as VALOR_SALDO'
      'from tb_conta_bancaria'
      
        '   left outer join tb_banco on (tb_conta_bancaria.cbc_banco = tb' +
        '_banco.bco_codigo_banco)'
      'where '
      '   ('
      '      (tb_conta_bancaria.cbc_empresa = :cbc_empresa)'
      '   )')
    Left = 94
    Top = 81
    ParamData = <
      item
        Name = 'CBC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_CONTA_BANCARIACBC_EMPRESA: TIntegerField
      FieldName = 'CBC_EMPRESA'
      Origin = 'CBC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONTA_BANCARIACBC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CBC_STATUS'
      Origin = 'CBC_STATUS'
      Size = 1
    end
    object fdqryLISTA_CONTA_BANCARIACBC_DT_ABERTURA: TDateField
      DisplayLabel = 'Data Abertura'
      FieldName = 'CBC_DT_ABERTURA'
      Origin = 'CBC_DT_ABERTURA'
    end
    object fdqryLISTA_CONTA_BANCARIACBC_BANCO_AGENCIA: TStringField
      DisplayLabel = 'N'#250'mero Ag'#234'ncia'
      FieldName = 'CBC_BANCO_AGENCIA'
      Origin = 'CBC_BANCO_AGENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 15
    end
    object fdqryLISTA_CONTA_BANCARIACBC_NUMERO_CONTA: TStringField
      DisplayLabel = 'N'#250'mero Conta'
      FieldName = 'CBC_NUMERO_CONTA'
      Origin = 'CBC_NUMERO_CONTA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 15
    end
    object fdqryLISTA_CONTA_BANCARIACBC_BANCO: TStringField
      DisplayLabel = 'C'#243'digo Banco'
      FieldName = 'CBC_BANCO'
      Origin = 'CBC_BANCO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 10
    end
    object fdqryLISTA_CONTA_BANCARIABCO_NOME_BANCO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Banco'
      FieldName = 'BCO_NOME_BANCO'
      Origin = 'BCO_NOME_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_CONTA_BANCARIACBC_TITULAR: TStringField
      DisplayLabel = 'Titlular'
      FieldName = 'CBC_TITULAR'
      Origin = 'CBC_TITULAR'
      Size = 80
    end
    object fdqryLISTA_CONTA_BANCARIACBC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'CBC_DT_LANCAMENTO'
      Origin = 'CBC_DT_LANCAMENTO'
    end
    object fdqryLISTA_CONTA_BANCARIACBC_LIMITE: TFMTBCDField
      FieldKind = fkCalculated
      FieldName = 'CBC_LIMITE'
      Origin = 'CBC_LIMITE'
      Precision = 18
      Size = 2
      Calculated = True
    end
    object fdqryLISTA_CONTA_BANCARIAVALOR_SALDO: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_SALDO'
      Origin = 'VALOR_SALDO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryTB_CONTA_BANCARIA: TFDQuery
    Transaction = fdtrnsContaBancaria
    SQL.Strings = (
      'select  '
      '    tb_conta_bancaria.cbc_empresa,'
      '    tb_conta_bancaria.cbc_banco,'
      '    tb_conta_bancaria.cbc_banco_agencia,'
      '    tb_conta_bancaria.cbc_numero_conta,'
      '    tb_conta_bancaria.cbc_dt_lancamento,'
      '    tb_conta_bancaria.cbc_dt_abertura,'
      '    tb_conta_bancaria.cbc_titular,'
      '    tb_conta_bancaria.cbc_limite,'
      '    tb_conta_bancaria.cbc_status,'
      '    tb_conta_bancaria.cbc_plano_contas,'
      '    tb_conta_bancaria.cbc_plano_contas_padrao,'
      '    tb_conta_bancaria.cbc_plano_contas_pg,'
      '    tb_conta_bancaria.cbc_plano_contas_padrao_pg,'
      '    tb_conta_bancaria.cbc_conta_ativo,'
      '    tb_conta_bancaria.cbc_conta_boletos,'
      '    tb_conta_bancaria.cbc_conta_despesas,'
      '    tb_conta_bancaria.cbc_conta_desconto,'
      '    tb_conta_bancaria.cbc_sistema,'
      
        '    (select coalesce(valor_saldo, 0) from sp_saldo_conta_bancari' +
        'a(tb_conta_bancaria.cbc_empresa,'
      
        '                                                                ' +
        'tb_conta_bancaria.cbc_banco,'
      
        '                                                                ' +
        'tb_conta_bancaria.cbc_banco_agencia,'
      
        '                                                                ' +
        'tb_conta_bancaria.cbc_numero_conta,'
      
        '                                                                ' +
        'current_date)) as VALOR_SALDO'
      'from tb_conta_bancaria'
      'where '
      '   ('
      '      (tb_conta_bancaria.cbc_empresa = :cbc_empresa)'
      '   and '
      '      (tb_conta_bancaria.cbc_banco = :cbc_banco)'
      '   and '
      '      (tb_conta_bancaria.cbc_banco_agencia = :cbc_banco_agencia)'
      '   and '
      '      (tb_conta_bancaria.cbc_numero_conta = :cbc_numero_conta)'
      '   )')
    Left = 288
    Top = 81
    ParamData = <
      item
        Name = 'CBC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CBC_BANCO'
        DataType = ftString
        ParamType = ptInput
        Size = 10
      end
      item
        Name = 'CBC_BANCO_AGENCIA'
        DataType = ftString
        ParamType = ptInput
        Size = 15
      end
      item
        Name = 'CBC_NUMERO_CONTA'
        DataType = ftString
        ParamType = ptInput
        Size = 15
      end>
    object fdqryTB_CONTA_BANCARIACBC_EMPRESA: TIntegerField
      FieldName = 'CBC_EMPRESA'
      Origin = 'CBC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CONTA_BANCARIACBC_BANCO: TStringField
      DisplayLabel = 'Banco'
      FieldName = 'CBC_BANCO'
      Origin = 'CBC_BANCO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 10
    end
    object fdqryTB_CONTA_BANCARIACBC_BANCO_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'CBC_BANCO_AGENCIA'
      Origin = 'CBC_BANCO_AGENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 15
    end
    object fdqryTB_CONTA_BANCARIACBC_NUMERO_CONTA: TStringField
      DisplayLabel = 'N'#250'mero Conta'
      FieldName = 'CBC_NUMERO_CONTA'
      Origin = 'CBC_NUMERO_CONTA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 15
    end
    object fdqryTB_CONTA_BANCARIACBC_DT_ABERTURA: TDateField
      DisplayLabel = 'Data Abertura'
      FieldName = 'CBC_DT_ABERTURA'
      Origin = 'CBC_DT_ABERTURA'
    end
    object fdqryTB_CONTA_BANCARIACBC_TITULAR: TStringField
      DisplayLabel = 'Titular'
      FieldName = 'CBC_TITULAR'
      Origin = 'CBC_TITULAR'
      Size = 80
    end
    object fdqryTB_CONTA_BANCARIACBC_LIMITE: TBCDField
      DisplayLabel = 'Limite'
      FieldName = 'CBC_LIMITE'
      Origin = 'CBC_LIMITE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONTA_BANCARIACBC_DT_LANCAMENTO: TSQLTimeStampField
      Alignment = taCenter
      DisplayLabel = 'Data Lan'#231'amento'
      FieldName = 'CBC_DT_LANCAMENTO'
      Origin = 'CBC_DT_LANCAMENTO'
    end
    object fdqryTB_CONTA_BANCARIACBC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CBC_STATUS'
      Origin = 'CBC_STATUS'
      Size = 1
    end
    object fdqryTB_CONTA_BANCARIAVALOR_SALDO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Saldo'
      FieldName = 'VALOR_SALDO'
      Origin = 'VALOR_SALDO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONTA_BANCARIACBC_PLANO_CONTAS: TStringField
      FieldName = 'CBC_PLANO_CONTAS'
      Origin = 'CBC_PLANO_CONTAS'
      Size = 60
    end
    object fdqryTB_CONTA_BANCARIACBC_PLANO_CONTAS_PADRAO: TIntegerField
      FieldName = 'CBC_PLANO_CONTAS_PADRAO'
      Origin = 'CBC_PLANO_CONTAS_PADRAO'
    end
    object fdqryTB_CONTA_BANCARIACBC_CONTA_ATIVO: TIntegerField
      DisplayLabel = 'Plano Contas'
      FieldName = 'CBC_CONTA_ATIVO'
      Origin = 'CBC_CONTA_ATIVO'
    end
    object fdqryTB_CONTA_BANCARIACBC_CONTA_DESPESAS: TIntegerField
      DisplayLabel = 'Conta Despesas'
      FieldName = 'CBC_CONTA_DESPESAS'
      Origin = 'CBC_CONTA_DESPESAS'
    end
    object fdqryTB_CONTA_BANCARIACBC_CONTA_DESCONTO: TIntegerField
      DisplayLabel = 'Conta Desconto'
      FieldName = 'CBC_CONTA_DESCONTO'
      Origin = 'CBC_CONTA_DESCONTO'
    end
    object fdqryTB_CONTA_BANCARIACBC_CONTA_BOLETOS: TIntegerField
      DisplayLabel = 'Conta Boletos'
      FieldName = 'CBC_CONTA_BOLETOS'
      Origin = 'CBC_CONTA_BOLETOS'
    end
    object fdqryTB_CONTA_BANCARIACBC_SISTEMA: TStringField
      FieldName = 'CBC_SISTEMA'
      Origin = 'CBC_SISTEMA'
      Size = 1
    end
    object fdqryTB_CONTA_BANCARIACBC_PLANO_CONTAS_PG: TStringField
      FieldName = 'CBC_PLANO_CONTAS_PG'
      Origin = 'CBC_PLANO_CONTAS_PG'
      Size = 60
    end
    object fdqryTB_CONTA_BANCARIACBC_PLANO_CONTAS_PADRAO_PG: TIntegerField
      FieldName = 'CBC_PLANO_CONTAS_PADRAO_PG'
      Origin = 'CBC_PLANO_CONTAS_PADRAO_PG'
    end
  end
  object dsLISTA_CONTA_BANCARIA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CONTA_BANCARIA
    Left = 94
    Top = 127
  end
  object dsTB_CONTA_BANCARIA: TDataSource
    DataSet = fdqryTB_CONTA_BANCARIA
    Left = 288
    Top = 127
  end
  object fdqryPESQUISA_CONTA_BANCARIA: TFDQuery
    Transaction = fdtrnsContaBancaria
    SQL.Strings = (
      'select '
      '    tb_conta_bancaria.cbc_empresa,'
      '    tb_conta_bancaria.cbc_banco,'
      '    tb_conta_bancaria.cbc_banco_agencia,'
      '    tb_conta_bancaria.cbc_numero_conta,'
      '    tb_conta_bancaria.cbc_dt_lancamento,'
      '    tb_conta_bancaria.cbc_dt_abertura,'
      '    tb_conta_bancaria.cbc_titular,'
      '    tb_conta_bancaria.cbc_limite,'
      '    tb_conta_bancaria.cbc_status,'
      '    tb_banco.bco_nome_banco'
      'from tb_conta_bancaria'
      
        '   left outer join tb_banco on (tb_conta_bancaria.cbc_banco = tb' +
        '_banco.bco_codigo_banco)'
      'where '
      '   ('
      '      (tb_conta_bancaria.cbc_empresa = :cbc_empresa)'
      '     and'
      '      (tb_conta_bancaria.cbc_status = '#39'A'#39')'
      '   )')
    Left = 94
    Top = 173
    ParamData = <
      item
        Name = 'CBC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_CONTA_BANCARIACBC_EMPRESA: TIntegerField
      FieldName = 'CBC_EMPRESA'
      Origin = 'CBC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
    object fdqryPESQUISA_CONTA_BANCARIACBC_NUMERO_CONTA: TStringField
      DisplayLabel = 'Conta'
      FieldName = 'CBC_NUMERO_CONTA'
      Origin = 'CBC_NUMERO_CONTA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 15
    end
    object fdqryPESQUISA_CONTA_BANCARIACBC_BANCO_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'CBC_BANCO_AGENCIA'
      Origin = 'CBC_BANCO_AGENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 15
    end
    object fdqryPESQUISA_CONTA_BANCARIACBC_BANCO: TStringField
      DisplayLabel = 'Banco'
      FieldName = 'CBC_BANCO'
      Origin = 'CBC_BANCO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 10
    end
    object fdqryPESQUISA_CONTA_BANCARIABCO_NOME_BANCO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Banco'
      DisplayWidth = 40
      FieldName = 'BCO_NOME_BANCO'
      Origin = 'BCO_NOME_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryPESQUISA_CONTA_BANCARIACBC_TITULAR: TStringField
      DisplayLabel = 'Titular'
      DisplayWidth = 40
      FieldName = 'CBC_TITULAR'
      Origin = 'CBC_TITULAR'
      Size = 80
    end
  end
  object dsPESQUISA_CONTA_BANCARIA: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_CONTA_BANCARIA
    Left = 94
    Top = 223
  end
  object fdqryLISTA_CONTA_BANCARIA_MOV: TFDQuery
    OnCalcFields = fdqryLISTA_CONTA_BANCARIA_MOVCalcFields
    Transaction = fdtrnsContaBancaria
    SQL.Strings = (
      'select '
      '    tb_conta_bancaria_mov.cbcm_empresa,'
      '    tb_conta_bancaria_mov.cbcm_id,'
      '    tb_conta_bancaria_mov.cbcm_banco,'
      '    tb_conta_bancaria_mov.cbcm_banco_agencia,'
      '    tb_conta_bancaria_mov.cbcm_numero_conta,'
      '    tb_conta_bancaria_mov.cbcm_debito_credito,'
      '    tb_conta_bancaria_mov.cbcm_dt_emissao,'
      '    tb_conta_bancaria_mov.cbcm_valor,'
      '    tb_conta_bancaria_mov.cbcm_compensado,'
      '    tb_conta_bancaria_mov.cbcm_dt_compensado,'
      '    tb_conta_bancaria_mov.cbcm_dt_agendado,'
      '    tb_conta_bancaria_mov.cbcm_usuario,'
      '    tb_conta_bancaria_mov.cbcm_dt_lancamento,'
      '    tb_conta_bancaria_mov.cbcm_historico,'
      '    tb_conta_bancaria_mov.cbcm_observacao,'
      '    tb_conta_bancaria_mov.cbcm_origem,'
      '    tb_conta_bancaria_mov.cbcm_id_origem,'
      '    tb_conta_bancaria_mov.cbcm_status,'
      '    tb_usuario.usu_nome'
      'from tb_conta_bancaria_mov'
      
        '   left outer join tb_usuario on (tb_conta_bancaria_mov.cbcm_usu' +
        'ario = tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_conta_bancaria_mov.cbcm_empresa = :cbcm_empresa)'
      '   and '
      '      (tb_conta_bancaria_mov.cbcm_banco = :cbcm_banco)'
      '   and '
      
        '      (tb_conta_bancaria_mov.cbcm_banco_agencia = :cbcm_banco_ag' +
        'encia)'
      '   and '
      
        '      (tb_conta_bancaria_mov.cbcm_numero_conta = :cbcm_numero_co' +
        'nta)'
      '   )'
      'order by tb_conta_bancaria_mov.cbcm_id desc')
    Left = 288
    Top = 173
    ParamData = <
      item
        Name = 'CBCM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CBCM_BANCO'
        DataType = ftString
        ParamType = ptInput
        Size = 10
      end
      item
        Name = 'CBCM_BANCO_AGENCIA'
        DataType = ftString
        ParamType = ptInput
        Size = 15
      end
      item
        Name = 'CBCM_NUMERO_CONTA'
        DataType = ftString
        ParamType = ptInput
        Size = 15
      end>
    object fdqryLISTA_CONTA_BANCARIA_MOVCBCM_EMPRESA: TIntegerField
      FieldName = 'CBCM_EMPRESA'
      Origin = 'CBCM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONTA_BANCARIA_MOVCBCM_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CBCM_ID'
      Origin = 'CBCM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONTA_BANCARIA_MOVCBCM_BANCO: TStringField
      FieldName = 'CBCM_BANCO'
      Origin = 'CBCM_BANCO'
      Size = 10
    end
    object fdqryLISTA_CONTA_BANCARIA_MOVCBCM_BANCO_AGENCIA: TStringField
      FieldName = 'CBCM_BANCO_AGENCIA'
      Origin = 'CBCM_BANCO_AGENCIA'
      Size = 10
    end
    object fdqryLISTA_CONTA_BANCARIA_MOVCBCM_NUMERO_CONTA: TStringField
      FieldName = 'CBCM_NUMERO_CONTA'
      Origin = 'CBCM_NUMERO_CONTA'
      Size = 10
    end
    object fdqryLISTA_CONTA_BANCARIA_MOVCBCM_DEBITO_CREDITO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'CBCM_DEBITO_CREDITO'
      Origin = 'CBCM_DEBITO_CREDITO'
      Size = 1
    end
    object fdqryLISTA_CONTA_BANCARIA_MOVCBCM_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'CBCM_DT_EMISSAO'
      Origin = 'CBCM_DT_EMISSAO'
    end
    object fdqryLISTA_CONTA_BANCARIA_MOVCBCM_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Lan'#231'amento'
      FieldName = 'CBCM_DT_LANCAMENTO'
      Origin = 'CBCM_DT_LANCAMENTO'
    end
    object fdqryLISTA_CONTA_BANCARIA_MOVCBCM_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'CBCM_VALOR'
      Origin = 'CBCM_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONTA_BANCARIA_MOVCBCM_COMPENSADO: TStringField
      DisplayLabel = 'Compensado'
      FieldName = 'CBCM_COMPENSADO'
      Origin = 'CBCM_COMPENSADO'
      Size = 1
    end
    object fdqryLISTA_CONTA_BANCARIA_MOVCBCM_DT_COMPENSADO: TDateField
      DisplayLabel = 'Dt. Compensa'#231#227'o'
      FieldName = 'CBCM_DT_COMPENSADO'
      Origin = 'CBCM_DT_COMPENSADO'
    end
    object fdqryLISTA_CONTA_BANCARIA_MOVCBCM_DT_AGENDADO: TDateField
      DisplayLabel = 'Dt. Agendamento'
      FieldName = 'CBCM_DT_AGENDADO'
      Origin = 'CBCM_DT_AGENDADO'
    end
    object fdqryLISTA_CONTA_BANCARIA_MOVCBCM_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'CBCM_USUARIO'
      Origin = 'CBCM_USUARIO'
    end
    object fdqryLISTA_CONTA_BANCARIA_MOVCBCM_HISTORICO: TStringField
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'CBCM_HISTORICO'
      Origin = 'CBCM_HISTORICO'
      Size = 100
    end
    object fdqryLISTA_CONTA_BANCARIA_MOVCBCM_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      DisplayWidth = 1000
      FieldName = 'CBCM_OBSERVACAO'
      Origin = 'CBCM_OBSERVACAO'
      Size = 1000
    end
    object fdqryLISTA_CONTA_BANCARIA_MOVCBCM_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'CBCM_ORIGEM'
      Origin = 'CBCM_ORIGEM'
      Size = 30
    end
    object fdqryLISTA_CONTA_BANCARIA_MOVCBCM_ID_ORIGEM: TIntegerField
      DisplayLabel = 'C'#243'digo Origem'
      FieldName = 'CBCM_ID_ORIGEM'
      Origin = 'CBCM_ID_ORIGEM'
    end
    object fdqryLISTA_CONTA_BANCARIA_MOVUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_CONTA_BANCARIA_MOVCBCM_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CBCM_STATUS'
      Origin = 'CBCM_STATUS'
      Size = 1
    end
    object fdqryLISTA_CONTA_BANCARIA_MOVFC_VALOR: TCurrencyField
      DisplayLabel = 'Valor'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
  end
  object dsLISTA_CONTA_BANCARIA_MOV: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CONTA_BANCARIA_MOV
    Left = 288
    Top = 223
  end
  object fdqryTB_CONTA_BANCARIA_MOV: TFDQuery
    Transaction = fdtrnsContaBancaria
    SQL.Strings = (
      'select *    '
      'from tb_conta_bancaria_mov'
      'where '
      '   ('
      '      (tb_conta_bancaria_mov.cbcm_empresa = :cbcm_empresa)'
      '   and '
      '      (tb_conta_bancaria_mov.cbcm_id = :cbcm_id)'
      '   '
      '   )'
      '')
    Left = 493
    Top = 81
    ParamData = <
      item
        Name = 'CBCM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CBCM_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_EMPRESA: TIntegerField
      FieldName = 'CBCM_EMPRESA'
      Origin = 'CBCM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CBCM_ID'
      Origin = 'CBCM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_BANCO: TStringField
      DisplayLabel = 'Banco'
      FieldName = 'CBCM_BANCO'
      Origin = 'CBCM_BANCO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 10
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_BANCO_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'CBCM_BANCO_AGENCIA'
      Origin = 'CBCM_BANCO_AGENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 15
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_NUMERO_CONTA: TStringField
      DisplayLabel = 'Conta'
      FieldName = 'CBCM_NUMERO_CONTA'
      Origin = 'CBCM_NUMERO_CONTA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 15
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_DEBITO_CREDITO: TStringField
      DisplayLabel = 'D'#233'bito/Cr'#233'dito'
      FieldName = 'CBCM_DEBITO_CREDITO'
      Origin = 'CBCM_DEBITO_CREDITO'
      Size = 1
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt.Emiss'#227'o'
      FieldName = 'CBCM_DT_EMISSAO'
      Origin = 'CBCM_DT_EMISSAO'
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'CBCM_VALOR'
      Origin = 'CBCM_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_COMPENSADO: TStringField
      DisplayLabel = 'Compensado'
      FieldName = 'CBCM_COMPENSADO'
      Origin = 'CBCM_COMPENSADO'
      Size = 1
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_DT_COMPENSADO: TDateField
      DisplayLabel = 'Dt. Compensa'#231#227'o'
      FieldName = 'CBCM_DT_COMPENSADO'
      Origin = 'CBCM_DT_COMPENSADO'
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_DT_AGENDADO: TDateField
      DisplayLabel = 'Dt. Agendamento'
      FieldName = 'CBCM_DT_AGENDADO'
      Origin = 'CBCM_DT_AGENDADO'
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_USUARIO: TIntegerField
      FieldName = 'CBCM_USUARIO'
      Origin = 'CBCM_USUARIO'
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_DT_LANCAMENTO: TSQLTimeStampField
      Alignment = taCenter
      FieldName = 'CBCM_DT_LANCAMENTO'
      Origin = 'CBCM_DT_LANCAMENTO'
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_HISTORICO: TStringField
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'CBCM_HISTORICO'
      Origin = 'CBCM_HISTORICO'
      Size = 100
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'CBCM_OBSERVACAO'
      Origin = 'CBCM_OBSERVACAO'
      Size = 1000
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_ORIGEM: TStringField
      FieldName = 'CBCM_ORIGEM'
      Origin = 'CBCM_ORIGEM'
      Size = 30
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_ID_ORIGEM: TIntegerField
      FieldName = 'CBCM_ID_ORIGEM'
      Origin = 'CBCM_ID_ORIGEM'
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CBCM_STATUS'
      Origin = 'CBCM_STATUS'
      Size = 1
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_SAC_CED_NOME: TStringField
      DisplayLabel = 'Nome Sacado/Cedente'
      FieldName = 'CBCM_SAC_CED_NOME'
      Origin = 'CBCM_SAC_CED_NOME'
      Size = 100
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_SAC_CED_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ/CPF Sacado/Cedente'
      FieldName = 'CBCM_SAC_CED_CNPJ_CPF'
      Origin = 'CBCM_SAC_CED_CNPJ_CPF'
      Size = 14
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_SAC_CED_CONTA: TStringField
      DisplayLabel = 'Conta Sacado/Cedente'
      FieldName = 'CBCM_SAC_CED_CONTA'
      Origin = 'CBCM_SAC_CED_CONTA'
      Size = 15
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_SAC_CED_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia Sacado/Cedente'
      FieldName = 'CBCM_SAC_CED_AGENCIA'
      Origin = 'CBCM_SAC_CED_AGENCIA'
      Size = 15
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_SAC_CED_BANCO: TStringField
      DisplayLabel = 'Banco Sacado/Cedente'
      FieldName = 'CBCM_SAC_CED_BANCO'
      Origin = 'CBCM_SAC_CED_BANCO'
      Size = 10
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'CBCM_CLIENTE'
      Origin = 'CBCM_CLIENTE'
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'CBCM_FORNECEDOR'
      Origin = 'CBCM_FORNECEDOR'
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_PLANO_CONTA: TIntegerField
      DisplayLabel = 'Plano Contas'
      FieldName = 'CBCM_PLANO_CONTA'
      Origin = 'CBCM_PLANO_CONTA'
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_CONTA_BANCO: TIntegerField
      DisplayLabel = 'Plano de Contas Banco'
      FieldName = 'CBCM_CONTA_BANCO'
      Origin = 'CBCM_CONTA_BANCO'
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_TIPO_OPERACAO: TStringField
      FieldName = 'CBCM_TIPO_OPERACAO'
      Origin = 'CBCM_TIPO_OPERACAO'
      Size = 1
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_CONTA_DEST: TStringField
      FieldName = 'CBCM_CONTA_DEST'
      Origin = 'CBCM_CONTA_DEST'
      Size = 15
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_AGENCIA_DEST: TStringField
      FieldName = 'CBCM_AGENCIA_DEST'
      Origin = 'CBCM_AGENCIA_DEST'
      Size = 15
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_BANCO_DEST: TStringField
      FieldName = 'CBCM_BANCO_DEST'
      Origin = 'CBCM_BANCO_DEST'
      Size = 10
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_CAIXA_DEST: TIntegerField
      FieldName = 'CBCM_CAIXA_DEST'
      Origin = 'CBCM_CAIXA_DEST'
    end
  end
  object ds_TB_CONTA_BANCARIA_MOV: TDataSource
    DataSet = fdqryTB_CONTA_BANCARIA_MOV
    Left = 493
    Top = 127
  end
  object fdqryREL_CONTA_BANCARIA_MOV: TFDQuery
    OnCalcFields = fdqryLISTA_CONTA_BANCARIA_MOVCalcFields
    Transaction = fdtrnsContaBancaria
    SQL.Strings = (
      
        ' select                                                         ' +
        '                             '
      
        '     tb_conta_bancaria_mov.cbcm_empresa,                        ' +
        '                             '
      
        '     tb_conta_bancaria_mov.cbcm_id,                             ' +
        '                             '
      
        '     tb_conta_bancaria_mov.cbcm_debito_credito,                 ' +
        '                             '
      
        '     tb_conta_bancaria_mov.cbcm_dt_emissao,                     ' +
        '                             '
      
        '     tb_conta_bancaria_mov.cbcm_valor,                          ' +
        '                             '
      
        '     tb_conta_bancaria_mov.cbcm_compensado,                     ' +
        '                             '
      
        '     tb_conta_bancaria_mov.cbcm_dt_compensado,                  ' +
        '                             '
      
        '     case when tb_conta_bancaria_mov.cbcm_origem = '#39'BD.DEP'#39' then' +
        ' '#39'BORDERO DEPOSITO'#39
      
        '          when tb_conta_bancaria_mov.cbcm_origem = '#39'BD.PAG'#39' then' +
        ' '#39'BORDERO PAGAMENTO'#39'     '
      
        '          when tb_conta_bancaria_mov.cbcm_origem = '#39'BD.REC'#39' then' +
        ' '#39'BORDERO RECEBIMENTO'#39'   '
      
        '          when tb_conta_bancaria_mov.cbcm_origem = '#39'CHQ.EMIT'#39' th' +
        'en '#39'CHEQUES EMITIDOS'#39'    '
      
        '          when tb_conta_bancaria_mov.cbcm_origem = '#39'CHQ.REC'#39' the' +
        'n '#39'CHEQUES RECEBIDOS'#39'    '
      
        '          when tb_conta_bancaria_mov.cbcm_origem = '#39'BOLETO'#39' then' +
        ' '#39'BOLETOS'#39'               '
      
        '          when tb_conta_bancaria_mov.cbcm_origem = '#39'MANUAL'#39' then' +
        ' '#39'MANUAL'#39'                '
      
        '     end as cbcm_origem,                                        ' +
        '                             '
      
        '     tb_conta_bancaria_mov.cbcm_id_origem,                      ' +
        '                             '
      
        '     tb_conta_bancaria_mov.cbcm_status,                         ' +
        '                             '
      
        '     case when tb_conta_bancaria_mov.cbcm_tipo_operacao = '#39'P'#39' th' +
        'en '#39'PIX'#39'                 '
      
        '          when tb_conta_bancaria_mov.cbcm_tipo_operacao = '#39'T'#39' th' +
        'en '#39'TED'#39'                 '
      
        '                                                              el' +
        'se '#39'BOL'#39
      
        '     end as cbcm_tipo_operacao,                                 ' +
        '                             '
      
        '     tb_conta_bancaria_mov.cbcm_cliente,                        ' +
        '                             '
      
        '     tb_conta_bancaria_mov.cbcm_fornecedor,                     ' +
        '                             '
      
        '     case when tb_conta_bancaria_mov.cbcm_origem = '#39'BOLETO'#39' then' +
        ' tb_rec_cli.cli_rsocial_nome'
      
        '                                                            else' +
        ' tb_conta_bancaria_mov.cbcm_sac_ced_nome'
      '     end as cbcm_sac_ced_nome,'
      '     tb_rec_cli.cli_cnpj_cpf,'
      '     tb_pdv.pdv_nota_fiscal'
      ' from tb_conta_bancaria_mov'
      
        '    left outer join tb_recebimento on (tb_conta_bancaria_mov.cbc' +
        'm_empresa = tb_recebimento.rec_empresa) and'
      
        '                                      (tb_conta_bancaria_mov.cbc' +
        'm_id_origem = tb_recebimento.rec_id)'
      
        '    left outer join tb_pdv on (tb_recebimento.rec_empresa = tb_p' +
        'dv.pdv_empresa) and'
      
        '                                      (tb_recebimento.rec_id_ori' +
        'gem = tb_pdv.pdv_id) and'
      
        '                                      (tb_recebimento.rec_origem' +
        ' = '#39'PDV'#39')'
      ''
      
        '    left outer join tb_cliente tb_rec_cli on (tb_recebimento.rec' +
        '_empresa = tb_rec_cli.cli_empresa) and'
      
        '                                             (tb_recebimento.rec' +
        '_cliente = tb_rec_cli.cli_id)'
      'where '
      '   ('
      '      (tb_conta_bancaria_mov.cbcm_empresa = :cbcm_empresa)'
      '    and'
      '      not(tb_conta_bancaria_mov.cbcm_status = '#39'C'#39')'
      '   )'
      'order by tb_conta_bancaria_mov.cbcm_origem,'
      '         tb_conta_bancaria_mov.cbcm_dt_compensado,'
      '         tb_conta_bancaria_mov.cbcm_dt_emissao'
      ''
      ''
      '')
    Left = 493
    Top = 173
    ParamData = <
      item
        Name = 'CBCM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryREL_CONTA_BANCARIA_MOVCBCM_EMPRESA: TIntegerField
      FieldName = 'CBCM_EMPRESA'
      Origin = 'CBCM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_CONTA_BANCARIA_MOVCBCM_ID: TIntegerField
      FieldName = 'CBCM_ID'
      Origin = 'CBCM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_CONTA_BANCARIA_MOVCBCM_DEBITO_CREDITO: TStringField
      FieldName = 'CBCM_DEBITO_CREDITO'
      Origin = 'CBCM_DEBITO_CREDITO'
      Size = 1
    end
    object fdqryREL_CONTA_BANCARIA_MOVCBCM_DT_EMISSAO: TDateField
      FieldName = 'CBCM_DT_EMISSAO'
      Origin = 'CBCM_DT_EMISSAO'
    end
    object fdqryREL_CONTA_BANCARIA_MOVCBCM_VALOR: TBCDField
      FieldName = 'CBCM_VALOR'
      Origin = 'CBCM_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryREL_CONTA_BANCARIA_MOVCBCM_COMPENSADO: TStringField
      FieldName = 'CBCM_COMPENSADO'
      Origin = 'CBCM_COMPENSADO'
      Size = 1
    end
    object fdqryREL_CONTA_BANCARIA_MOVCBCM_DT_COMPENSADO: TDateField
      FieldName = 'CBCM_DT_COMPENSADO'
      Origin = 'CBCM_DT_COMPENSADO'
    end
    object fdqryREL_CONTA_BANCARIA_MOVCBCM_ORIGEM: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CBCM_ORIGEM'
      Origin = 'CBCM_ORIGEM'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 19
    end
    object fdqryREL_CONTA_BANCARIA_MOVCBCM_ID_ORIGEM: TIntegerField
      FieldName = 'CBCM_ID_ORIGEM'
      Origin = 'CBCM_ID_ORIGEM'
    end
    object fdqryREL_CONTA_BANCARIA_MOVCBCM_STATUS: TStringField
      FieldName = 'CBCM_STATUS'
      Origin = 'CBCM_STATUS'
      Size = 1
    end
    object fdqryREL_CONTA_BANCARIA_MOVCBCM_TIPO_OPERACAO: TStringField
      AutoGenerateValue = arDefault
      DisplayWidth = 20
      FieldName = 'CBCM_TIPO_OPERACAO'
      Origin = 'CBCM_TIPO_OPERACAO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
    end
    object fdqryREL_CONTA_BANCARIA_MOVCBCM_CLIENTE: TIntegerField
      FieldName = 'CBCM_CLIENTE'
      Origin = 'CBCM_CLIENTE'
    end
    object fdqryREL_CONTA_BANCARIA_MOVCBCM_FORNECEDOR: TIntegerField
      FieldName = 'CBCM_FORNECEDOR'
      Origin = 'CBCM_FORNECEDOR'
    end
    object fdqryREL_CONTA_BANCARIA_MOVCBCM_SAC_CED_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CBCM_SAC_CED_NOME'
      Origin = 'CBCM_SAC_CED_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_CONTA_BANCARIA_MOVCLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryREL_CONTA_BANCARIA_MOVPDV_NOTA_FISCAL: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PDV_NOTA_FISCAL'
      Origin = 'PDV_NOTA_FISCAL'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object frxdbREL_CONTA_BANCARIA_MOV: TfrxDBDataset
    UserName = 'frxDBDatasetREL_CONTA_BANCARIA_MOV'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CBCM_EMPRESA=CBCM_EMPRESA'
      'CBCM_ID=CBCM_ID'
      'CBCM_DEBITO_CREDITO=CBCM_DEBITO_CREDITO'
      'CBCM_DT_EMISSAO=CBCM_DT_EMISSAO'
      'CBCM_VALOR=CBCM_VALOR'
      'CBCM_COMPENSADO=CBCM_COMPENSADO'
      'CBCM_DT_COMPENSADO=CBCM_DT_COMPENSADO'
      'CBCM_ORIGEM=CBCM_ORIGEM'
      'CBCM_ID_ORIGEM=CBCM_ID_ORIGEM'
      'CBCM_STATUS=CBCM_STATUS'
      'CBCM_TIPO_OPERACAO=CBCM_TIPO_OPERACAO'
      'CBCM_CLIENTE=CBCM_CLIENTE'
      'CBCM_FORNECEDOR=CBCM_FORNECEDOR'
      'CBCM_SAC_CED_NOME=CBCM_SAC_CED_NOME'
      'CLI_CNPJ_CPF=CLI_CNPJ_CPF'
      'PDV_NOTA_FISCAL=PDV_NOTA_FISCAL')
    DataSet = fdqryREL_CONTA_BANCARIA_MOV
    BCDToCurrency = False
    DataSetOptions = []
    Left = 493
    Top = 223
  end
  object frxREL_CONTA_BANCARIA_MOV: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 45058.456634143520000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;  '
      'end;'
      '       '
      ''
      'procedure mmTipoOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  if (<frxDBDatasetREL_CONTA_BANCARIA_MOV."CBCM_DEBITO_CREDITO">' +
        ' = '#39'D'#39') then'
      '    begin                 '
      '      mmTipo.Font.Color := clRed;'
      '      mmDoc.Font.Color := clRed;  '
      '      mmDtCompensado.Font.Color := clRed;  '
      '      mmValor.Font.Color := clRed;  '
      '      mmNF.Font.Color := clRed;  '
      '      mmCedente.Font.Color := clRed;'
      '      mmCNPJ.Font.Color := clRed;          '
      '    end              '
      '    else'
      '    begin'
      '      mmTipo.Font.Color := clBlack;'
      '      mmDoc.Font.Color := clBlack;  '
      '      mmDtCompensado.Font.Color := clBlack;  '
      '      mmValor.Font.Color := clBlack;  '
      '      mmNF.Font.Color := clBlack;  '
      '      mmCedente.Font.Color := clBlack;'
      '      mmCNPJ.Font.Color := clBlack;'
      '    end                            '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 493
    Top = 272
    Datasets = <
      item
        DataSet = frxdbREL_CONTA_BANCARIA_MOV
        DataSetName = 'frxDBDatasetREL_CONTA_BANCARIA_MOV'
      end>
    Variables = <
      item
        Name = ' Variav'#233'is Externas'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end
      item
        Name = 'vDescFiltros'
        Value = Null
      end
      item
        Name = 'vNomeBanco'
        Value = Null
      end
      item
        Name = 'vAgencia'
        Value = Null
      end
      item
        Name = 'vConta'
        Value = Null
      end>
    Style = <
      item
        Name = 'Title'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelConciliacaoBancaria: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 124.724399690000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Top = 78.842610000000000000
          Width = 1046.929810000000000000
          Height = 46.110236220472400000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 3.779530000000000000
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Movimenta'#231#227'o Conta Banc'#225'ria')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 37.015770000000000000
          Width = 389.291590000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 61.031540000000000000
          Width = 374.173470000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: [Date] [Time]     P'#225'gina: [Page]')
          ParentFont = False
          VAlign = vaBottom
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 390.850637800000000000
          Top = 3.779530000000000000
          Width = 355.275588110000000000
          Height = 71.811057800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 3.000000000000000000
          Top = 81.149660000000000000
          Width = 529.134200000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Banco: [vNomeBanco]')
          ParentFont = False
          WordWrap = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 3.000000000000000000
          Top = 104.047310000000000000
          Width = 389.291590000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Conta: [vAgencia] - [vConta]')
          ParentFont = False
          WordWrap = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637800000000000
        Top = 268.346630000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbREL_CONTA_BANCARIA_MOV
        DataSetName = 'frxDBDatasetREL_CONTA_BANCARIA_MOV'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmDoc: TfrxMemoView
          AllowVectorExport = True
          Left = 64.756030000000000000
          Top = 1.889763780000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          DataField = 'CBCM_ID_ORIGEM'
          DataSet = frxdbREL_CONTA_BANCARIA_MOV
          DataSetName = 'frxDBDatasetREL_CONTA_BANCARIA_MOV'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_CONTA_BANCARIA_MOV."CBCM_ID_ORIGEM"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmDtCompensado: TfrxMemoView
          AllowVectorExport = True
          Left = 136.055350000000000000
          Top = 1.889763780000000000
          Width = 71.811016300000000000
          Height = 15.118120000000000000
          DataField = 'CBCM_DT_COMPENSADO'
          DataSet = frxdbREL_CONTA_BANCARIA_MOV
          DataSetName = 'frxDBDatasetREL_CONTA_BANCARIA_MOV'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_CONTA_BANCARIA_MOV."CBCM_DT_COMPENSADO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmValor: TfrxMemoView
          AllowVectorExport = True
          Left = 210.913730000000000000
          Top = 1.889763780000000000
          Width = 86.929190000000000000
          Height = 15.118120000000000000
          DataField = 'CBCM_VALOR'
          DataSet = frxdbREL_CONTA_BANCARIA_MOV
          DataSetName = 'frxDBDatasetREL_CONTA_BANCARIA_MOV'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_CONTA_BANCARIA_MOV."CBCM_VALOR"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmCedente: TfrxMemoView
          AllowVectorExport = True
          Left = 385.528140000000000000
          Top = 1.889763780000000000
          Width = 266.456705120000000000
          Height = 15.118110240000000000
          DataField = 'CBCM_SAC_CED_NOME'
          DataSet = frxdbREL_CONTA_BANCARIA_MOV
          DataSetName = 'frxDBDatasetREL_CONTA_BANCARIA_MOV'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_CONTA_BANCARIA_MOV."CBCM_SAC_CED_NOME"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmTipo: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 1.889763780000000000
          Width = 60.472409210000000000
          Height = 15.118120000000000000
          OnBeforePrint = 'mmTipoOnBeforePrint'
          DataField = 'CBCM_TIPO_OPERACAO'
          DataSet = frxdbREL_CONTA_BANCARIA_MOV
          DataSetName = 'frxDBDatasetREL_CONTA_BANCARIA_MOV'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_CONTA_BANCARIA_MOV."CBCM_TIPO_OPERACAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmNF: TfrxMemoView
          AllowVectorExport = True
          Left = 300.716760000000000000
          Top = 1.889763780000000000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          DataField = 'PDV_NOTA_FISCAL'
          DataSet = frxdbREL_CONTA_BANCARIA_MOV
          DataSetName = 'frxDBDatasetREL_CONTA_BANCARIA_MOV'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_CONTA_BANCARIA_MOV."PDV_NOTA_FISCAL"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmCNPJ: TfrxMemoView
          AllowVectorExport = True
          Left = 654.520100000000000000
          Top = 1.889763780000000000
          Width = 98.267780000000000000
          Height = 15.118120000000000000
          DataField = 'CLI_CNPJ_CPF'
          DataSet = frxdbREL_CONTA_BANCARIA_MOV
          DataSetName = 'frxDBDatasetREL_CONTA_BANCARIA_MOV'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_CONTA_BANCARIA_MOV."CLI_CNPJ_CPF"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 40.236240000000000000
        Top = 204.094620000000000000
        Width = 755.906000000000000000
        Condition = '<frxDBDatasetREL_CONTA_BANCARIA_MOV."CBCM_DT_COMPENSADO">'
        object Memo25: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 40.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Memo.UTF8W = (
            
              'Data Compensa'#231#227'o: [frxDBDatasetREL_CONTA_BANCARIA_MOV."CBCM_DT_C' +
              'OMPENSADO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 64.756030000000000000
          Top = 19.456710000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'N'#186' Dcto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 136.055350000000000000
          Top = 19.456710000000000000
          Width = 71.811016300000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Compensado')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 210.913730000000000000
          Top = 19.456710000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Documento')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 385.528140000000000000
          Top = 19.456710000000000000
          Width = 266.456705120000000000
          Height = 18.897640240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Cedente')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 300.716760000000000000
          Top = 19.456710000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Nota Fiscal')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 19.456710000000000000
          Width = 60.472409210000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Tipo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 654.520100000000000000
          Top = 18.897650000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          DataSetName = 'frxDBDatasetREL_BORDERO_REC_ITEM'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'CPF/CNPJ')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 309.921460000000000000
        Width = 755.906000000000000000
        object Memo30: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 3.000000000000000000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Qtde registro(s):')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 95.165430000000000000
          Top = 3.000000000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[COUNT(MasterData1)]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 173.118430000000000000
          Top = 3.000000000000000000
          Width = 124.724490000000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              'Total: [SUM(<frxDBDatasetREL_CONTA_BANCARIA_MOV."CBCM_VALOR">,Ma' +
              'sterData1)]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 393.071120000000000000
        Width = 755.906000000000000000
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 1.716760000000000000
          Top = 3.779530000000020000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Qtde registro(s):')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 95.165430000000000000
          Top = 3.779530000000020000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[COUNT(MasterData1)]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 173.118430000000000000
          Top = 3.779530000000000000
          Width = 124.724490000000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              'Total: [SUM(<frxDBDatasetREL_CONTA_BANCARIA_MOV."CBCM_VALOR">,Ma' +
              'sterData1)]')
          ParentFont = False
        end
      end
    end
  end
end
