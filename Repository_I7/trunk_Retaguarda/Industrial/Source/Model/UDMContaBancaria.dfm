object DMContaBancaria: TDMContaBancaria
  OldCreateOrder = False
  Height = 418
  Width = 601
  object fdtrnsContaBancaria: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 56
    Top = 32
  end
  object fdqryLISTA_CONTA_BANCARIA: TFDQuery
    Connection = DMBase.fdconBase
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
      'where'
      '  (tb_conta_bancaria.cbc_empresa = :cbc_empresa)'
      '')
    Left = 88
    Top = 112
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
    object fdqryLISTA_CONTA_BANCARIACBC_LIMITE: TBCDField
      FieldName = 'CBC_LIMITE'
      Origin = 'CBC_LIMITE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONTA_BANCARIACBC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'CBC_DT_LANCAMENTO'
      Origin = 'CBC_DT_LANCAMENTO'
    end
  end
  object fdqryTB_CONTA_BANCARIA: TFDQuery
    Connection = DMBase.fdconBase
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
      '    tb_conta_bancaria.cbc_ultimo_cheque,'
      '    tb_conta_bancaria.cbc_valor_cheque,'
      '    tb_conta_bancaria.cbc_status,'
      '    tb_conta_bancaria.cbc_plano_contas,'
      '    tb_conta_bancaria.cbc_plano_contas_padrao,'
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
      '   and'
      '      (tb_conta_bancaria.cbc_banco = :cbc_banco)'
      '   and '
      '      (tb_conta_bancaria.cbc_banco_agencia = :cbc_banco_agencia)'
      '   and '
      '      (tb_conta_bancaria.cbc_numero_conta = :cbc_numero_conta)'
      '   )')
    Left = 288
    Top = 112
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
        Value = Null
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
    object fdqryTB_CONTA_BANCARIACBC_ULTIMO_CHEQUE: TIntegerField
      DisplayLabel = #218'ltimo Cheque'
      FieldName = 'CBC_ULTIMO_CHEQUE'
      Origin = 'CBC_ULTIMO_CHEQUE'
    end
    object fdqryTB_CONTA_BANCARIACBC_VALOR_CHEQUE: TBCDField
      DisplayLabel = 'Valor Cheque'
      FieldName = 'CBC_VALOR_CHEQUE'
      Origin = 'CBC_VALOR_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONTA_BANCARIACBC_SISTEMA: TStringField
      FieldName = 'CBC_SISTEMA'
      Origin = 'CBC_SISTEMA'
      Size = 1
    end
  end
  object dsLISTA_CONTA_BANCARIA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CONTA_BANCARIA
    Left = 88
    Top = 176
  end
  object dsTB_CONTA_BANCARIA: TDataSource
    DataSet = fdqryTB_CONTA_BANCARIA
    Left = 288
    Top = 176
  end
  object fdqryPESQUISA_CONTA_BANCARIA: TFDQuery
    Connection = DMBase.fdconBase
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
      '     (tb_conta_bancaria.cbc_empresa = :cbc_empresa)'
      '   and '
      '      (tb_conta_bancaria.cbc_status = '#39'A'#39')'
      '   )')
    Left = 88
    Top = 248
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
    Left = 88
    Top = 304
  end
  object fdqryLISTA_CONTA_BANCARIA_MOV: TFDQuery
    OnCalcFields = fdqryLISTA_CONTA_BANCARIA_MOVCalcFields
    Connection = DMBase.fdconBase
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
      '   and '
      '      (tb_conta_bancaria_mov.cbcm_status <> '#39'C'#39')'
      '   )'
      'order by tb_conta_bancaria_mov.cbcm_id desc')
    Left = 288
    Top = 248
    ParamData = <
      item
        Name = 'CBCM_EMPRESA'
        ParamType = ptInput
      end
      item
        Name = 'CBCM_BANCO'
        DataType = ftString
        ParamType = ptInput
        Size = 10
        Value = Null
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
    Top = 304
  end
  object fdqryTB_CONTA_BANCARIA_MOV: TFDQuery
    Connection = DMBase.fdconBase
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
      '    tb_conta_bancaria_mov.cbcm_plano_conta,'
      '    tb_conta_bancaria_mov.cbcm_conta_banco,'
      '    tb_conta_bancaria_mov.cbcm_sac_ced_nome,'
      '    tb_conta_bancaria_mov.cbcm_sac_ced_cnpj_cpf,'
      '    tb_conta_bancaria_mov.cbcm_sac_ced_conta,'
      '    tb_conta_bancaria_mov.cbcm_sac_ced_agencia,'
      '    tb_conta_bancaria_mov.cbcm_sac_ced_banco,'
      '    tb_conta_bancaria_mov.cbcm_cliente,'
      '    tb_conta_bancaria_mov.cbcm_fornecedor,'
      '    tb_conta_bancaria_mov.cbcm_conta_dest,'
      '    tb_conta_bancaria_mov.cbcm_agencia_dest,'
      '    tb_conta_bancaria_mov.cbcm_banco_dest,'
      '    tb_conta_bancaria_mov.cbcm_caixa_dest'
      'from tb_conta_bancaria_mov'
      'where '
      '   ('
      '      (tb_conta_bancaria_mov.cbcm_empresa = :cbcm_empresa)'
      '    and'
      '      (tb_conta_bancaria_mov.cbcm_id = :cbcm_id)'
      '  '
      '   )'
      '')
    Left = 472
    Top = 112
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
        Value = Null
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
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_CONTA_DEST: TStringField
      DisplayLabel = 'Conta Destino'
      FieldName = 'CBCM_CONTA_DEST'
      Origin = 'CBCM_CONTA_DEST'
      Size = 15
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_AGENCIA_DEST: TStringField
      DisplayLabel = 'Ag'#234'ncia Destino'
      FieldName = 'CBCM_AGENCIA_DEST'
      Origin = 'CBCM_AGENCIA_DEST'
      Size = 15
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_BANCO_DEST: TStringField
      DisplayLabel = 'Banco Destino'
      FieldName = 'CBCM_BANCO_DEST'
      Origin = 'CBCM_BANCO_DEST'
      Size = 10
    end
    object fdqryTB_CONTA_BANCARIA_MOVCBCM_CAIXA_DEST: TIntegerField
      DisplayLabel = 'Caixa Destino'
      FieldName = 'CBCM_CAIXA_DEST'
      Origin = 'CBCM_CAIXA_DEST'
    end
  end
  object ds_TB_CONTA_BANCARIA_MOV: TDataSource
    DataSet = fdqryTB_CONTA_BANCARIA_MOV
    Left = 472
    Top = 168
  end
end
