object DMChequeEmitido: TDMChequeEmitido
  OldCreateOrder = False
  Height = 442
  Width = 875
  object fdtrnsChequeEmitido: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 82
    Top = 32
  end
  object fdqryLISTA_CHEQUE_EMITIDO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsChequeEmitido
    SQL.Strings = (
      'select '
      '    tb_cheque_emitido.che_empresa,'
      '    tb_cheque_emitido.che_id,'
      '    tb_cheque_emitido.che_fornecedor,'
      '    tb_cheque_emitido.che_status,'
      '    tb_cheque_emitido.che_situacao,'
      '    tb_cheque_emitido.che_numero_cheque,'
      '    tb_cheque_emitido.che_conta_bancaria,'
      '    tb_cheque_emitido.che_valor_cheque,'
      '    tb_cheque_emitido.che_dt_lancamento,'
      '    tb_cheque_emitido.che_dt_emissao,'
      '    tb_cheque_emitido.che_dt_vencimento,'
      '    tb_cheque_emitido.che_dt_compesacao,'
      '    tb_cheque_emitido.che_observacao,'
      '    tb_cheque_emitido.che_nominal,'
      '    tb_cheque_emitido.che_impresso,'
      '    tb_cheque_emitido.che_origem,'
      '    tb_cheque_emitido.che_id_origem,'
      '    tb_cheque_emitido.che_bordero_pagamento,'
      '    tb_cheque_emitido.che_usuario,'
      '    tb_cheque_emitido.che_sistema,'
      '    tb_fornecedor.for_rsocial_nome,'
      '    tb_banco.bco_nome_banco,'
      '    tb_cheque_emitido.che_banco,'
      '    tb_cheque_emitido.che_banco_agencia,'
      '    tb_cheque_emitido.che_selecionar'
      'from tb_cheque_emitido'
      
        '   left outer join tb_fornecedor on (tb_cheque_emitido.che_forne' +
        'cedor = tb_fornecedor.for_id)   '
      
        '   left outer join tb_banco on (tb_cheque_emitido.che_banco = tb' +
        '_banco.bco_codigo_banco)'
      'where '
      '   ('
      '      (tb_cheque_emitido.che_empresa = :che_empresa)'
      '   and'
      '      (tb_cheque_emitido.che_dt_emissao = :che_dt_emissao)'
      '   )'
      'order by tb_cheque_emitido.che_id desc')
    Left = 82
    Top = 96
    ParamData = <
      item
        Name = 'CHE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CHE_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_CHEQUE_EMITIDOCHE_EMPRESA: TIntegerField
      FieldName = 'CHE_EMPRESA'
      Origin = 'CHE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CHE_STATUS'
      Origin = 'CHE_STATUS'
      Size = 2
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_ID: TIntegerField
      DisplayLabel = 'C'#243'digo '
      FieldName = 'CHE_ID'
      Origin = 'CHE_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_CONTA_BANCARIA: TStringField
      DisplayLabel = 'Conta '
      FieldName = 'CHE_CONTA_BANCARIA'
      Origin = 'CHE_CONTA_BANCARIA'
      Size = 15
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_BANCO_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'CHE_BANCO_AGENCIA'
      Origin = 'CHE_BANCO_AGENCIA'
      Size = 15
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_BANCO: TStringField
      DisplayLabel = 'Banco'
      FieldName = 'CHE_BANCO'
      Origin = 'CHE_BANCO'
      Size = 10
    end
    object fdqryLISTA_CHEQUE_EMITIDOBCO_NOME_BANCO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Banco'
      FieldName = 'BCO_NOME_BANCO'
      Origin = 'BCO_NOME_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_DT_EMISSAO: TDateField
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'CHE_DT_EMISSAO'
      Origin = 'CHE_DT_EMISSAO'
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Vencimento'
      FieldName = 'CHE_DT_VENCIMENTO'
      Origin = 'CHE_DT_VENCIMENTO'
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_VALOR_CHEQUE: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'CHE_VALOR_CHEQUE'
      Origin = 'CHE_VALOR_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_FORNECEDOR: TIntegerField
      DisplayLabel = 'C'#243'd. Forn.'
      FieldName = 'CHE_FORNECEDOR'
      Origin = 'CHE_FORNECEDOR'
    end
    object fdqryLISTA_CHEQUE_EMITIDOFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_SITUACAO: TStringField
      FieldName = 'CHE_SITUACAO'
      Origin = 'CHE_SITUACAO'
      Size = 2
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'CHE_DT_LANCAMENTO'
      Origin = 'CHE_DT_LANCAMENTO'
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_DT_COMPESACAO: TDateField
      FieldName = 'CHE_DT_COMPESACAO'
      Origin = 'CHE_DT_COMPESACAO'
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_OBSERVACAO: TBlobField
      FieldName = 'CHE_OBSERVACAO'
      Origin = 'CHE_OBSERVACAO'
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_NOMINAL: TStringField
      FieldName = 'CHE_NOMINAL'
      Origin = 'CHE_NOMINAL'
      Size = 80
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_IMPRESSO: TStringField
      FieldName = 'CHE_IMPRESSO'
      Origin = 'CHE_IMPRESSO'
      Size = 1
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'CHE_ORIGEM'
      Origin = 'CHE_ORIGEM'
      Size = 30
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_ID_ORIGEM: TIntegerField
      DisplayLabel = 'Origem Id'
      FieldName = 'CHE_ID_ORIGEM'
      Origin = 'CHE_ID_ORIGEM'
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_BORDERO_PAGAMENTO: TIntegerField
      FieldName = 'CHE_BORDERO_PAGAMENTO'
      Origin = 'CHE_BORDERO_PAGAMENTO'
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_USUARIO: TIntegerField
      FieldName = 'CHE_USUARIO'
      Origin = 'CHE_USUARIO'
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_NUMERO_CHEQUE: TStringField
      DisplayLabel = 'N'#237'mero Cheque'
      DisplayWidth = 10
      FieldName = 'CHE_NUMERO_CHEQUE'
      Origin = 'CHE_NUMERO_CHEQUE'
      Size = 15
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_SISTEMA: TStringField
      DisplayLabel = 'Sistema'
      FieldName = 'CHE_SISTEMA'
      Origin = 'CHE_SISTEMA'
      Size = 1
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_SELECIONAR: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'CHE_SELECIONAR'
      Origin = 'CHE_SELECIONAR'
      Size = 1
    end
  end
  object fdqryTB_CHEQUE_EMITIDO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsChequeEmitido
    SQL.Strings = (
      'select '
      '    tb_cheque_emitido.che_empresa,'
      '    tb_cheque_emitido.che_id,'
      '    tb_cheque_emitido.che_fornecedor,'
      '    tb_cheque_emitido.che_status,'
      '    tb_cheque_emitido.che_situacao,'
      '    tb_cheque_emitido.che_numero_cheque,'
      '    tb_cheque_emitido.che_banco,'
      '    tb_cheque_emitido.che_banco_agencia,'
      '    tb_cheque_emitido.che_conta_bancaria,'
      '    tb_cheque_emitido.che_valor_cheque,'
      '    tb_cheque_emitido.che_dt_lancamento,'
      '    tb_cheque_emitido.che_dt_emissao,'
      '    tb_cheque_emitido.che_dt_vencimento,'
      '    tb_cheque_emitido.che_dt_compesacao,'
      '    tb_cheque_emitido.che_observacao,'
      '    tb_cheque_emitido.che_nominal,'
      '    tb_cheque_emitido.che_impresso,'
      '    tb_cheque_emitido.che_origem,'
      '    tb_cheque_emitido.che_id_origem,'
      '    tb_cheque_emitido.che_bordero_pagamento,'
      '    tb_cheque_emitido.che_usuario,'
      '    tb_cheque_emitido.che_caixa,'
      '    tb_cheque_emitido.che_cmc7,'
      '    tb_cheque_emitido.che_conta_credito,'
      '    tb_cheque_emitido.che_conta_debito,'
      '    tb_cheque_emitido.che_sistema'
      'from tb_cheque_emitido'
      'where '
      '   ('
      '      (tb_cheque_emitido.che_empresa = :che_empresa)'
      '   and'
      '      (tb_cheque_emitido.che_id = :che_id)'
      '   )'
      'order by tb_cheque_emitido.che_id desc')
    Left = 243
    Top = 96
    ParamData = <
      item
        Name = 'CHE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CHE_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CHEQUE_EMITIDOCHE_EMPRESA: TIntegerField
      FieldName = 'CHE_EMPRESA'
      Origin = 'CHE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CHEQUE_EMITIDOCHE_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CHE_ID'
      Origin = 'CHE_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CHEQUE_EMITIDOCHE_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'CHE_FORNECEDOR'
      Origin = 'CHE_FORNECEDOR'
    end
    object fdqryTB_CHEQUE_EMITIDOCHE_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CHE_STATUS'
      Origin = 'CHE_STATUS'
      Size = 2
    end
    object fdqryTB_CHEQUE_EMITIDOCHE_SITUACAO: TStringField
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'CHE_SITUACAO'
      Origin = 'CHE_SITUACAO'
      Size = 2
    end
    object fdqryTB_CHEQUE_EMITIDOCHE_BANCO: TStringField
      DisplayLabel = 'Banco'
      FieldName = 'CHE_BANCO'
      Origin = 'CHE_BANCO'
      Size = 10
    end
    object fdqryTB_CHEQUE_EMITIDOCHE_BANCO_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'CHE_BANCO_AGENCIA'
      Origin = 'CHE_BANCO_AGENCIA'
      Size = 15
    end
    object fdqryTB_CHEQUE_EMITIDOCHE_CONTA_BANCARIA: TStringField
      DisplayLabel = 'Conta'
      FieldName = 'CHE_CONTA_BANCARIA'
      Origin = 'CHE_CONTA_BANCARIA'
      Size = 15
    end
    object fdqryTB_CHEQUE_EMITIDOCHE_VALOR_CHEQUE: TBCDField
      DisplayLabel = 'Valor Cheque'
      FieldName = 'CHE_VALOR_CHEQUE'
      Origin = 'CHE_VALOR_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CHEQUE_EMITIDOCHE_DT_LANCAMENTO: TSQLTimeStampField
      Alignment = taCenter
      DisplayLabel = 'Data Lan'#231'amento'
      FieldName = 'CHE_DT_LANCAMENTO'
      Origin = 'CHE_DT_LANCAMENTO'
    end
    object fdqryTB_CHEQUE_EMITIDOCHE_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'CHE_DT_EMISSAO'
      Origin = 'CHE_DT_EMISSAO'
    end
    object fdqryTB_CHEQUE_EMITIDOCHE_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Data Vencimento'
      FieldName = 'CHE_DT_VENCIMENTO'
      Origin = 'CHE_DT_VENCIMENTO'
    end
    object fdqryTB_CHEQUE_EMITIDOCHE_DT_COMPESACAO: TDateField
      DisplayLabel = 'Data Compensa'#231#227'o'
      FieldName = 'CHE_DT_COMPESACAO'
      Origin = 'CHE_DT_COMPESACAO'
    end
    object fdqryTB_CHEQUE_EMITIDOCHE_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'CHE_OBSERVACAO'
      Origin = 'CHE_OBSERVACAO'
    end
    object fdqryTB_CHEQUE_EMITIDOCHE_NOMINAL: TStringField
      DisplayLabel = 'Nominal'
      FieldName = 'CHE_NOMINAL'
      Origin = 'CHE_NOMINAL'
      Size = 80
    end
    object fdqryTB_CHEQUE_EMITIDOCHE_IMPRESSO: TStringField
      DisplayLabel = 'Impresso'
      FieldName = 'CHE_IMPRESSO'
      Origin = 'CHE_IMPRESSO'
      Size = 1
    end
    object fdqryTB_CHEQUE_EMITIDOCHE_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'CHE_ORIGEM'
      Origin = 'CHE_ORIGEM'
      Size = 30
    end
    object fdqryTB_CHEQUE_EMITIDOCHE_ID_ORIGEM: TIntegerField
      DisplayLabel = 'C'#243'digo Origem'
      FieldName = 'CHE_ID_ORIGEM'
      Origin = 'CHE_ID_ORIGEM'
    end
    object fdqryTB_CHEQUE_EMITIDOCHE_BORDERO_PAGAMENTO: TIntegerField
      DisplayLabel = 'Border'#244' Pagamento'
      FieldName = 'CHE_BORDERO_PAGAMENTO'
      Origin = 'CHE_BORDERO_PAGAMENTO'
    end
    object fdqryTB_CHEQUE_EMITIDOCHE_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'CHE_USUARIO'
      Origin = 'CHE_USUARIO'
    end
    object fdqryTB_CHEQUE_EMITIDOCHE_CMC7: TStringField
      DisplayLabel = 'CMC7'
      DisplayWidth = 34
      FieldName = 'CHE_CMC7'
      Origin = 'CHE_CMC7'
      Size = 34
    end
    object fdqryTB_CHEQUE_EMITIDOCHE_NUMERO_CHEQUE: TStringField
      DisplayLabel = 'N'#250'mero Cheque'
      FieldName = 'CHE_NUMERO_CHEQUE'
      Origin = 'CHE_NUMERO_CHEQUE'
      Size = 15
    end
    object fdqryTB_CHEQUE_EMITIDOCHE_CAIXA: TIntegerField
      DisplayLabel = 'Caixa'
      FieldName = 'CHE_CAIXA'
      Origin = 'CHE_CAIXA'
    end
    object fdqryTB_CHEQUE_EMITIDOCHE_CONTA_CREDITO: TIntegerField
      DisplayLabel = 'Conta Cr'#233'dito'
      FieldName = 'CHE_CONTA_CREDITO'
      Origin = 'CHE_CONTA_CREDITO'
    end
    object fdqryTB_CHEQUE_EMITIDOCHE_CONTA_DEBITO: TIntegerField
      DisplayLabel = 'Conta D'#233'bito'
      FieldName = 'CHE_CONTA_DEBITO'
      Origin = 'CHE_CONTA_DEBITO'
    end
    object fdqryTB_CHEQUE_EMITIDOCHE_SISTEMA: TStringField
      DisplayLabel = 'Sistema'
      FieldName = 'CHE_SISTEMA'
      Origin = 'CHE_SISTEMA'
      Size = 1
    end
  end
  object dsLISTA_CHEQUE_EMITIDO: TDataSource
    DataSet = fdqryLISTA_CHEQUE_EMITIDO
    Left = 82
    Top = 145
  end
  object dsTB_CHEQUE_EMITIDO: TDataSource
    DataSet = fdqryTB_CHEQUE_EMITIDO
    Left = 251
    Top = 145
  end
  object dsLISTA_CHEQUE_EMITIDO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CHEQUE_EMITIDO_ITEM
    Left = 424
    Top = 145
  end
  object fdqryLISTA_CHEQUE_EMITIDO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsChequeEmitido
    SQL.Strings = (
      'select '
      '    tb_cheque_emitido_item.chei_empresa,'
      '    tb_cheque_emitido_item.chei_cheque_emitido,'
      '    tb_cheque_emitido_item.chei_sequencial,'
      '    tb_cheque_emitido_item.chei_acao,'
      '    tb_cheque_emitido_item.chei_dt_acao,'
      '    tb_cheque_emitido_item.chei_historico,'
      '    tb_cheque_emitido_item.chei_dt_lancamento,'
      '    tb_cheque_emitido_item.chei_origem_movimento,'
      '    tb_cheque_emitido_item.chei_origem_numero,'
      '    tb_cheque_emitido_item.chei_usuario,'
      '    tb_usuario.usu_nome'
      'from tb_cheque_emitido_item'
      
        '   left outer join tb_usuario on (tb_cheque_emitido_item.chei_us' +
        'uario = tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_cheque_emitido_item.chei_empresa = :chei_empresa)'
      '   and '
      
        '      (tb_cheque_emitido_item.chei_cheque_emitido = :chei_cheque' +
        '_emitido)'
      '   )'
      'order by tb_cheque_emitido_item.chei_sequencial desc')
    Left = 424
    Top = 96
    ParamData = <
      item
        Name = 'CHEI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CHEI_CHEQUE_EMITIDO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CHEQUE_EMITIDO_ITEMCHEI_EMPRESA: TIntegerField
      FieldName = 'CHEI_EMPRESA'
      Origin = 'CHEI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_EMITIDO_ITEMCHEI_CHEQUE_EMITIDO: TIntegerField
      FieldName = 'CHEI_CHEQUE_EMITIDO'
      Origin = 'CHEI_CHEQUE_EMITIDO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_EMITIDO_ITEMCHEI_SEQUENCIAL: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'CHEI_SEQUENCIAL'
      Origin = 'CHEI_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_EMITIDO_ITEMCHEI_ACAO: TStringField
      DisplayLabel = 'A'#231#227'o'
      FieldName = 'CHEI_ACAO'
      Origin = 'CHEI_ACAO'
      Size = 2
    end
    object fdqryLISTA_CHEQUE_EMITIDO_ITEMCHEI_DT_ACAO: TDateField
      DisplayLabel = 'Data A'#231#227'o'
      FieldName = 'CHEI_DT_ACAO'
      Origin = 'CHEI_DT_ACAO'
    end
    object fdqryLISTA_CHEQUE_EMITIDO_ITEMCHEI_HISTORICO: TStringField
      DisplayLabel = 'Historico'
      FieldName = 'CHEI_HISTORICO'
      Origin = 'CHEI_HISTORICO'
      Size = 200
    end
    object fdqryLISTA_CHEQUE_EMITIDO_ITEMCHEI_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data Hora Lan'#231'amento'
      FieldName = 'CHEI_DT_LANCAMENTO'
      Origin = 'CHEI_DT_LANCAMENTO'
    end
    object fdqryLISTA_CHEQUE_EMITIDO_ITEMCHEI_ORIGEM_MOVIMENTO: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'CHEI_ORIGEM_MOVIMENTO'
      Origin = 'CHEI_ORIGEM_MOVIMENTO'
      Required = True
      Size = 10
    end
    object fdqryLISTA_CHEQUE_EMITIDO_ITEMCHEI_ORIGEM_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero Origem'
      FieldName = 'CHEI_ORIGEM_NUMERO'
      Origin = 'CHEI_ORIGEM_NUMERO'
      Required = True
    end
    object fdqryLISTA_CHEQUE_EMITIDO_ITEMCHEI_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'CHEI_USUARIO'
      Origin = 'CHEI_USUARIO'
    end
    object fdqryLISTA_CHEQUE_EMITIDO_ITEMUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object fdqryRel_Cheque_Emitido: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select'
      
        '    tb_cheque_emitido.che_id,                                   ' +
        '                                                                ' +
        '                       '
      
        '    tb_cheque_emitido.che_fornecedor,                           ' +
        '                                                                ' +
        '                       '
      
        '    case tb_cheque_emitido.che_status when '#39'AB'#39' then '#39'ABERTO'#39'   ' +
        '                                                                ' +
        '                   '
      
        '                                      when '#39'CP'#39' then '#39'COMPENSADO' +
        #39'                                                               ' +
        '                   '
      
        '                                      when '#39'CN'#39' then '#39'CANCELADO'#39 +
        '                                                                ' +
        '                   '
      
        '    end as chr_status ,                                         ' +
        '                                                                ' +
        '                       '
      '    case tb_cheque_emitido.che_sistema when '#39'S'#39' then '#39'S'#39
      '                                                else '#39'N'#39
      '    end as che_sistema,'
      
        '    tb_cheque_emitido.che_numero_cheque,                        ' +
        '                                                                ' +
        '                       '
      
        '    tb_cheque_emitido.che_banco_agencia,                        ' +
        '                                                                ' +
        '                       '
      
        '    tb_cheque_emitido.che_conta_bancaria,                       ' +
        '                                                                ' +
        '                       '
      
        '    tb_cheque_emitido.che_banco,                                ' +
        '                                                                ' +
        '                       '
      
        '    tb_cheque_emitido.che_valor_cheque,                         ' +
        '                                                                ' +
        '                       '
      
        '    tb_cheque_emitido.che_dt_emissao,                           ' +
        '                                                                ' +
        '                       '
      
        '    tb_cheque_emitido.che_dt_vencimento,                        ' +
        '     '
      
        '    tb_cheque_emitido.che_dt_compesacao,                        ' +
        '                                                          '
      '    tb_cheque_emitido.che_nominal,'
      
        '    (tb_cheque_emitido.che_dt_vencimento - tb_cheque_emitido.che' +
        '_dt_emissao) AS PrazoCheque,                                    ' +
        '                       '
      
        '    tb_fornecedor.for_rsocial_nome,                             ' +
        '                                                                ' +
        '                       '
      
        '    case :Tipo_Data when '#39'E'#39' then tb_cheque_emitido.che_dt_emiss' +
        'ao                                                              ' +
        '                     '
      
        '                    when '#39'V'#39' then tb_cheque_emitido.che_dt_venci' +
        'mento                                                           ' +
        '                     '
      
        '                    when '#39'C'#39' then tb_cheque_emitido.che_dt_compe' +
        'sacao'
      '    end as chr_data_quebra,'
      '    (upper(tb_banco.bco_nome_banco)) as bco_nome_banco'
      
        'from tb_cheque_emitido                                          ' +
        '                                                                ' +
        '                      '
      
        '    left outer join tb_fornecedor on (tb_cheque_emitido.che_forn' +
        'ecedor = tb_fornecedor.for_id) '
      
        '    left outer join tb_banco on (tb_cheque_emitido.che_banco = t' +
        'b_banco.bco_codigo_banco)'
      'where '
      '   ('
      '      (tb_cheque_emitido.che_empresa = :che_empresa)'
      '   )')
    Left = 610
    Top = 96
    ParamData = <
      item
        Name = 'TIPO_DATA'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 2
        Value = Null
      end
      item
        Name = 'CHE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryRel_Cheque_EmitidoCHE_ID: TIntegerField
      FieldName = 'CHE_ID'
      Origin = 'CHE_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Cheque_EmitidoCHE_FORNECEDOR: TIntegerField
      FieldName = 'CHE_FORNECEDOR'
      Origin = 'CHE_FORNECEDOR'
    end
    object fdqryRel_Cheque_EmitidoCHR_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_STATUS'
      Origin = 'CHR_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 10
    end
    object fdqryRel_Cheque_EmitidoCHE_NUMERO_CHEQUE: TStringField
      FieldName = 'CHE_NUMERO_CHEQUE'
      Origin = 'CHE_NUMERO_CHEQUE'
      Size = 15
    end
    object fdqryRel_Cheque_EmitidoCHE_BANCO_AGENCIA: TStringField
      FieldName = 'CHE_BANCO_AGENCIA'
      Origin = 'CHE_BANCO_AGENCIA'
      Size = 15
    end
    object fdqryRel_Cheque_EmitidoCHE_CONTA_BANCARIA: TStringField
      FieldName = 'CHE_CONTA_BANCARIA'
      Origin = 'CHE_CONTA_BANCARIA'
      Size = 15
    end
    object fdqryRel_Cheque_EmitidoCHE_BANCO: TStringField
      FieldName = 'CHE_BANCO'
      Origin = 'CHE_BANCO'
      Size = 10
    end
    object fdqryRel_Cheque_EmitidoCHE_VALOR_CHEQUE: TBCDField
      FieldName = 'CHE_VALOR_CHEQUE'
      Origin = 'CHE_VALOR_CHEQUE'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Cheque_EmitidoCHE_DT_EMISSAO: TDateField
      FieldName = 'CHE_DT_EMISSAO'
      Origin = 'CHE_DT_EMISSAO'
    end
    object fdqryRel_Cheque_EmitidoCHE_DT_VENCIMENTO: TDateField
      FieldName = 'CHE_DT_VENCIMENTO'
      Origin = 'CHE_DT_VENCIMENTO'
    end
    object fdqryRel_Cheque_EmitidoPRAZOCHEQUE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRAZOCHEQUE'
      Origin = 'PRAZOCHEQUE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRel_Cheque_EmitidoFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRel_Cheque_EmitidoCHR_DATA_QUEBRA: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_DATA_QUEBRA'
      Origin = 'CHR_DATA_QUEBRA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRel_Cheque_EmitidoBCO_NOME_BANCO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BCO_NOME_BANCO'
      Origin = 'BCO_NOME_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryRel_Cheque_EmitidoCHE_DT_COMPESACAO: TDateField
      FieldName = 'CHE_DT_COMPESACAO'
      Origin = 'CHE_DT_COMPESACAO'
    end
    object fdqryRel_Cheque_EmitidoCHE_SISTEMA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CHE_SISTEMA'
      Origin = 'CHE_SISTEMA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 3
    end
    object fdqryRel_Cheque_EmitidoCHE_NOMINAL: TStringField
      FieldName = 'CHE_NOMINAL'
      Origin = 'CHE_NOMINAL'
      Size = 80
    end
  end
  object frxdbdtstRel_Cheque_Emitido: TfrxDBDataset
    UserName = 'frxDBDatasetRel_Cheque_Emitido'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CHE_ID=CHE_ID'
      'CHE_FORNECEDOR=CHE_FORNECEDOR'
      'CHR_STATUS=CHR_STATUS'
      'CHE_NUMERO_CHEQUE=CHE_NUMERO_CHEQUE'
      'CHE_BANCO_AGENCIA=CHE_BANCO_AGENCIA'
      'CHE_CONTA_BANCARIA=CHE_CONTA_BANCARIA'
      'CHE_BANCO=CHE_BANCO'
      'CHE_VALOR_CHEQUE=CHE_VALOR_CHEQUE'
      'CHE_DT_EMISSAO=CHE_DT_EMISSAO'
      'CHE_DT_VENCIMENTO=CHE_DT_VENCIMENTO'
      'PRAZOCHEQUE=PRAZOCHEQUE'
      'FOR_RSOCIAL_NOME=FOR_RSOCIAL_NOME'
      'CHR_DATA_QUEBRA=CHR_DATA_QUEBRA'
      'BCO_NOME_BANCO=BCO_NOME_BANCO'
      'CHE_DT_COMPESACAO=CHE_DT_COMPESACAO'
      'CHE_SISTEMA=CHE_SISTEMA'
      'CHE_NOMINAL=CHE_NOMINAL')
    DataSet = fdqryRel_Cheque_Emitido
    BCDToCurrency = False
    Left = 610
    Top = 145
  end
  object frxrprtRel_Cheque_Emitido: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43161.350691782410000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;'
      ''
      
        '  if (<frxDBDatasetRel_Cheque_Emitido."CHE_FORNECEDOR"> > 0) the' +
        'n'
      
        '    memoCliente.Text := IntToStr(<frxDBDatasetRel_Cheque_Emitido' +
        '."CHE_FORNECEDOR">) +'
      '                        '#39' - '#39' +'
      
        '                        <frxDBDatasetRel_Cheque_Emitido."FOR_RSO' +
        'CIAL_NOME">'
      '  else                                  '
      
        '    memoCliente.Text := <frxDBDatasetRel_Cheque_Emitido."CHE_NOM' +
        'INAL">;                                 '
      '     '
      'end;'
      '  '
      'procedure vQualTituloOnBeforePrint(Sender: TfrxComponent);'
      'begin                                      '
      
        '  if (<vQualQuebra> = '#39'E'#39') then vQualTitulo.Text := '#39'Vencimento'#39 +
        ';'
      
        '  if (<vQualQuebra> = '#39'V'#39') then vQualTitulo.Text := '#39'Dt Emiss'#227'o'#39 +
        ';'
      
        '  if (<vQualQuebra> = '#39'C'#39') then vQualTitulo.Text := '#39'Vencimento'#39 +
        ';                       '
      'end;'
      ''
      'procedure GroupHeader1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  if (<vQualQuebra> = '#39'E'#39') then vQualTituloQuebra.Text := '#39'Emiti' +
        'do em: '#39' + DateToStr(<frxDBDatasetRel_Cheque_Emitido."CHR_DATA_Q' +
        'UEBRA">);'
      
        '  if (<vQualQuebra> = '#39'V'#39') then vQualTituloQuebra.Text := '#39'Venci' +
        'mento em: '#39' + DateToStr(<frxDBDatasetRel_Cheque_Emitido."CHR_DAT' +
        'A_QUEBRA">);'
      
        '  if (<vQualQuebra> = '#39'C'#39') then vQualTituloQuebra.Text := '#39'Compe' +
        'nsado em: '#39' + DateToStr(<frxDBDatasetRel_Cheque_Emitido."CHR_DAT' +
        'A_QUEBRA">);'
      'end;'
      ''
      'procedure memoStatusOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  if (<frxDBDatasetRel_Cheque_Emitido."CHE_DT_VENCIMENTO"> < Dat' +
        'e) And ((<frxDBDatasetRel_Cheque_Emitido."CHR_STATUS"> = '#39'ABERTO' +
        #39')) then'
      '    begin                 '
      '      memoStatus.Font.Color := clRed;'
      '      vQualData.Font.Color := clRed;  '
      '      memoNrCheque.Font.Color := clRed;  '
      '      memoVlrCheque.Font.Color := clRed;  '
      '      memoCliente.Font.Color := clRed;'
      '      memoPrazo.Font.Color := clRed;'
      '      memoAgencia.Font.Color := clRed;'
      '      memoBanco.Font.Color := clRed;'
      '      memoSistema.Font.Color := clRed;          '
      '    end              '
      '    else'
      '    begin'
      '      memoStatus.Font.Color := clBlack;'
      '      vQualData.Font.Color := clBlack;  '
      '      memoNrCheque.Font.Color := clBlack;  '
      '      memoVlrCheque.Font.Color := clBlack;  '
      '      memoCliente.Font.Color := clBlack;'
      '      memoPrazo.Font.Color := clBlack;'
      '      memoAgencia.Font.Color := clBlack;'
      '      memoBanco.Font.Color := clBlack;'
      '      memoSistema.Font.Color := clBlack;          '
      '    end              '
      'end;'
      ''
      'procedure vQualDataOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  if (<vQualQuebra> = '#39'E'#39') then vQualData.Text := <frxDBDatasetR' +
        'el_Cheque_Emitido."CHE_DT_VENCIMENTO">;     '
      
        '  if (<vQualQuebra> = '#39'V'#39') then vQualData.Text := <frxDBDatasetR' +
        'el_Cheque_Emitido."CHE_DT_EMISSAO">;            '
      
        '  if (<vQualQuebra> = '#39'C'#39') then vQualData.Text := <frxDBDatasetR' +
        'el_Cheque_Emitido."CHE_DT_VENCIMENTO">;'
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 610
    Top = 193
    Datasets = <
      item
        DataSet = frxdbdtstRel_Cheque_Emitido
        DataSetName = 'frxDBDatasetRel_Cheque_Emitido'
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
        Name = 'vTituloRelatorio'
        Value = Null
      end
      item
        Name = 'vDescFiltros'
        Value = Null
      end
      item
        Name = 'vEndEmpresa1'
        Value = Null
      end
      item
        Name = 'vEndEmpresa2'
        Value = Null
      end
      item
        Name = 'vQualQuebra'
        Value = Null
      end
      item
        Name = 'vQualTitulo'
        Value = Null
      end
      item
        Name = 'vQualData'
        Value = Null
      end
      item
        Name = 'vQualTituloQuebra'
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
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelChequeEmitido: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 3.000000000000000000
      BottomMargin = 3.000000000000000000
      OnBeforePrint = 'Page1OnBeforePrint'
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 389.291590000000000000
        Width = 1046.929810000000000000
        object Memo4: TfrxMemoView
          Width = 377.000000000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 971.339210000000100000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 226.771800000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRel_Cheque_Emitido
        DataSetName = 'frxDBDatasetRel_Cheque_Emitido'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 1046.929810000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object memoStatus: TfrxMemoView
          Left = 1.559060000000000000
          Top = 2.000000000000000000
          Width = 109.606370000000000000
          Height = 15.118120000000000000
          OnBeforePrint = 'memoStatusOnBeforePrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRel_Cheque_Emitido."CHR_STATUS"]')
          ParentFont = False
        end
        object memoNrCheque: TfrxMemoView
          Left = 490.685220000000000000
          Top = 2.000000000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRel_Cheque_Emitido."CHE_NUMERO_CHEQUE"]')
          ParentFont = False
        end
        object memoVlrCheque: TfrxMemoView
          Left = 551.055350000000000000
          Top = 2.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRel_Cheque_Emitido."CHE_VALOR_CHEQUE"]')
          ParentFont = False
        end
        object memoCliente: TfrxMemoView
          Left = 657.740355200000000000
          Top = 2.000000000000000000
          Width = 388.267750710000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetRel_Cheque_Emitido."CHE_FORNECEDOR">] - [<frxDBDat' +
              'asetRel_Cheque_Emitido."FOR_RSOCIAL_NOME">]')
          ParentFont = False
        end
        object vQualData: TfrxMemoView
          Left = 110.858380000000000000
          Top = 2.000000000000000000
          Width = 83.149591650000000000
          Height = 15.118120000000000000
          OnBeforePrint = 'vQualDataOnBeforePrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'MostraData')
          ParentFont = False
        end
        object memoPrazo: TfrxMemoView
          Left = 193.685220000000000000
          Top = 2.000000000000000000
          Width = 30.236240000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRel_Cheque_Emitido."PRAZOCHEQUE"]')
          ParentFont = False
        end
        object memoBanco: TfrxMemoView
          Left = 224.000000000000000000
          Top = 2.000000000000000000
          Width = 195.236240000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetRel_Cheque_Emitido."BCO_NOME_BANCO"]')
          ParentFont = False
        end
        object memoAgencia: TfrxMemoView
          Left = 419.000000000000000000
          Top = 2.000000000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRel_Cheque_Emitido."CHE_BANCO_AGENCIA"]')
          ParentFont = False
        end
        object memoSistema: TfrxMemoView
          Left = 627.425480000000000000
          Top = 2.228199999999987000
          Width = 30.236240000000000000
          Height = 15.118120000000000000
          DataField = 'CHE_SISTEMA'
          DataSet = frxdbdtstRel_Cheque_Emitido
          DataSetName = 'frxDBDatasetRel_Cheque_Emitido'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRel_Cheque_Emitido."CHE_SISTEMA"]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 181.417440000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'GroupHeader1OnBeforePrint'
        Condition = 'frxDBDatasetRel_Cheque_Emitido."CHR_DATA_QUEBRA"'
        object vQualTituloQuebra: TfrxMemoView
          Left = 1.559060000000000000
          Top = 1.889763780000010000
          Width = 608.323130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'TitulodaQuebra')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 18.897637800000000000
        Top = 347.716760000000000000
        Width = 1046.929810000000000000
        object Memo8: TfrxMemoView
          Left = 445.567100000000000000
          Top = 1.889763780000010000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total:')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 520.819110000000000000
          Top = 1.889763780000010000
          Width = 105.826840000000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRel_Cheque_Emitido."CHE_VALOR_CHEQUE">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 1.559060000000000000
          Top = 2.283239999999978000
          Width = 133.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde de cheque(s) emitido(s):')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 135.252010000000000000
          Top = 2.283239999999978000
          Width = 105.826840000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[COUNT(MasterData1)]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 268.346630000000000000
        Width = 1046.929810000000000000
        object Memo24: TfrxMemoView
          Align = baClient
          Width = 1046.929810000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 445.567100000000000000
          Top = 1.889763780000010000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total do dia:')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 520.819110000000000000
          Top = 1.889763780000010000
          Width = 105.826840000000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRel_Cheque_Emitido."CHE_VALOR_CHEQUE">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 1.559060000000000000
          Top = 1.653369999999995000
          Width = 133.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde de cheque(s) emitido(s):')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 135.252010000000000000
          Top = 1.653369999999995000
          Width = 105.826840000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[COUNT(MasterData1)]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 99.944960000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Top = 81.047310000000000000
          Width = 1047.583180000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 1.559060000000000000
          Width = 702.992580000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 1.559060000000000000
          Top = 32.236240000000000000
          Width = 702.992580000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordBreak = True
        end
        object Memo14: TfrxMemoView
          Left = 1.559060000000000000
          Top = 64.252010000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo15: TfrxMemoView
          Left = 153.519790000000000000
          Top = 64.252053940000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo16: TfrxMemoView
          Left = 66.590600000000000000
          Top = 64.252053940000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo18: TfrxMemoView
          Left = 709.630167800000000000
          Width = 336.377938110000000000
          Height = 61.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 194.315090000000000000
          Top = 64.252010000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo6: TfrxMemoView
          Left = 1.559060000000000000
          Top = 83.047310000000000000
          Width = 109.606370000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Status')
          ParentFont = False
        end
        object vQualTitulo: TfrxMemoView
          Left = 110.858380000000000000
          Top = 83.047310000000000000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          OnBeforePrint = 'vQualTituloOnBeforePrint'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'MostraTitulo')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 490.685220000000000000
          Top = 82.826840000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Nro Cheque')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 551.055350000000000000
          Top = 82.826840000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Cheque')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 657.740355200000000000
          Top = 82.826840000000000000
          Width = 388.267750710000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Raz'#227'o Social')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 193.685220000000000000
          Top = 82.826840000000000000
          Width = 30.236240000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Prazo')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 224.000000000000000000
          Top = 82.826840000000000000
          Width = 195.236240000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Nome do Banco')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 419.000000000000000000
          Top = 82.826840000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Ag'#234'ncia')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 627.425480000000000000
          Top = 82.826840000000000000
          Width = 32.125984250000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Tipo')
          ParentFont = False
        end
      end
    end
  end
  object fdmtbCHEQUES: TFDMemTable
    FieldDefs = <>
    IndexDefs = <>
    IndexFieldNames = 'CHQ_NUMERO'
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 82
    Top = 193
    object fdmtbCHEQUESCHQ_VALOR: TCurrencyField
      DisplayLabel = 'Valor'
      FieldName = 'CHQ_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbCHEQUESCHQ_DT_VENCTO: TDateField
      DisplayLabel = 'Dt. Vencimento'
      FieldName = 'CHQ_DT_VENCTO'
    end
    object fdmtbCHEQUESCHQ_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'CHQ_NUMERO'
    end
    object fdmtbCHEQUESCHQ_SISTEMA: TStringField
      DisplayLabel = 'Sistema'
      FieldName = 'CHQ_SISTEMA'
    end
    object fdmtbCHEQUESCHQ_NOMINAL: TStringField
      DisplayWidth = 80
      FieldName = 'CHQ_NOMINAL'
      Size = 80
    end
    object fdmtbCHEQUESCHQ_OBS: TBlobField
      FieldName = 'CHQ_OBS'
      Size = 80
    end
  end
  object dsCHEQUES: TDataSource
    DataSet = fdmtbCHEQUES
    Left = 82
    Top = 244
  end
  object fdqryIMPRIMIR_CHEQUE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsChequeEmitido
    SQL.Strings = (
      'select'
      
        '    tb_cheque_emitido.che_id,                                   ' +
        '                                                                ' +
        '                       '
      
        '    tb_cheque_emitido.che_numero_cheque,                        ' +
        '                                                                ' +
        '                       '
      
        '    tb_cheque_emitido.che_banco_agencia,                        ' +
        '                                                                ' +
        '                       '
      
        '    tb_cheque_emitido.che_conta_bancaria,                       ' +
        '                                                                ' +
        '                       '
      
        '    tb_cheque_emitido.che_banco,                                ' +
        '                                                                ' +
        '                       '
      
        '    tb_cheque_emitido.che_valor_cheque,                         ' +
        '                                                                ' +
        '                       '
      
        '    tb_cheque_emitido.che_dt_emissao,                           ' +
        '                                                                ' +
        '                       '
      
        '    tb_cheque_emitido.che_dt_vencimento,                        ' +
        '     '
      
        '    tb_cheque_emitido.che_dt_compesacao,                        ' +
        '                                                          '
      
        '    tb_cheque_emitido.che_nominal,                              ' +
        '                                                    '
      
        '    (tb_cheque_emitido.che_dt_vencimento - tb_cheque_emitido.che' +
        '_dt_emissao) AS PrazoCheque,                                    ' +
        '                       '
      
        '    tb_fornecedor.for_rsocial_nome,                             ' +
        '                                                                ' +
        '                       '
      '    (upper(tb_banco.bco_nome_banco)) as bco_nome_banco,'
      '    tb_cheque_emitido.che_observacao'
      
        'from tb_cheque_emitido                                          ' +
        '                                                                ' +
        '                      '
      
        '    left outer join tb_fornecedor on (tb_cheque_emitido.che_forn' +
        'ecedor = tb_fornecedor.for_id) '
      
        '    left outer join tb_banco on (tb_cheque_emitido.che_banco = t' +
        'b_banco.bco_codigo_banco)'
      'where '
      '   ('
      '      (tb_cheque_emitido.che_empresa = :che_empresa)'
      '    and'
      '      (tb_cheque_emitido.che_selecionar = '#39'S'#39')'
      '   )')
    Left = 768
    Top = 96
    ParamData = <
      item
        Name = 'CHE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMPRIMIR_CHEQUECHE_ID: TIntegerField
      FieldName = 'CHE_ID'
      Origin = 'CHE_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_CHEQUECHE_NUMERO_CHEQUE: TStringField
      FieldName = 'CHE_NUMERO_CHEQUE'
      Origin = 'CHE_NUMERO_CHEQUE'
      Size = 15
    end
    object fdqryIMPRIMIR_CHEQUECHE_BANCO_AGENCIA: TStringField
      FieldName = 'CHE_BANCO_AGENCIA'
      Origin = 'CHE_BANCO_AGENCIA'
      Size = 15
    end
    object fdqryIMPRIMIR_CHEQUECHE_CONTA_BANCARIA: TStringField
      FieldName = 'CHE_CONTA_BANCARIA'
      Origin = 'CHE_CONTA_BANCARIA'
      Size = 15
    end
    object fdqryIMPRIMIR_CHEQUECHE_BANCO: TStringField
      FieldName = 'CHE_BANCO'
      Origin = 'CHE_BANCO'
      Size = 10
    end
    object fdqryIMPRIMIR_CHEQUECHE_VALOR_CHEQUE: TBCDField
      FieldName = 'CHE_VALOR_CHEQUE'
      Origin = 'CHE_VALOR_CHEQUE'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_CHEQUECHE_DT_EMISSAO: TDateField
      FieldName = 'CHE_DT_EMISSAO'
      Origin = 'CHE_DT_EMISSAO'
    end
    object fdqryIMPRIMIR_CHEQUECHE_DT_VENCIMENTO: TDateField
      FieldName = 'CHE_DT_VENCIMENTO'
      Origin = 'CHE_DT_VENCIMENTO'
    end
    object fdqryIMPRIMIR_CHEQUECHE_DT_COMPESACAO: TDateField
      FieldName = 'CHE_DT_COMPESACAO'
      Origin = 'CHE_DT_COMPESACAO'
    end
    object fdqryIMPRIMIR_CHEQUEPRAZOCHEQUE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRAZOCHEQUE'
      Origin = 'PRAZOCHEQUE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMPRIMIR_CHEQUEFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIMIR_CHEQUEBCO_NOME_BANCO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BCO_NOME_BANCO'
      Origin = 'BCO_NOME_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryIMPRIMIR_CHEQUECHE_OBSERVACAO: TBlobField
      FieldName = 'CHE_OBSERVACAO'
      Origin = 'CHE_OBSERVACAO'
    end
    object fdqryIMPRIMIR_CHEQUECHE_NOMINAL: TStringField
      FieldName = 'CHE_NOMINAL'
      Origin = 'CHE_NOMINAL'
      Size = 80
    end
  end
  object frxdbIMPRIMIR_CHEQUE: TfrxDBDataset
    UserName = 'frxDBDatasetREL_IMP_CHEQUE'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CHE_ID=CHE_ID'
      'CHE_NUMERO_CHEQUE=CHE_NUMERO_CHEQUE'
      'CHE_BANCO_AGENCIA=CHE_BANCO_AGENCIA'
      'CHE_CONTA_BANCARIA=CHE_CONTA_BANCARIA'
      'CHE_BANCO=CHE_BANCO'
      'CHE_VALOR_CHEQUE=CHE_VALOR_CHEQUE'
      'CHE_DT_EMISSAO=CHE_DT_EMISSAO'
      'CHE_DT_VENCIMENTO=CHE_DT_VENCIMENTO'
      'CHE_DT_COMPESACAO=CHE_DT_COMPESACAO'
      'PRAZOCHEQUE=PRAZOCHEQUE'
      'FOR_RSOCIAL_NOME=FOR_RSOCIAL_NOME'
      'BCO_NOME_BANCO=BCO_NOME_BANCO'
      'CHE_OBSERVACAO=CHE_OBSERVACAO'
      'CHE_NOMINAL=CHE_NOMINAL')
    DataSet = fdqryIMPRIMIR_CHEQUE
    BCDToCurrency = False
    Left = 768
    Top = 145
  end
  object frxIMPRIMIR_CHEQUE: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43448.612500254630000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 768
    Top = 193
    Datasets = <
      item
        DataSet = frxdbIMPRIMIR_CHEQUE
        DataSetName = 'frxDBDatasetREL_IMP_CHEQUE'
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
        Name = 'vTituloRelatorio'
        Value = Null
      end
      item
        Name = 'vDescFiltros'
        Value = Null
      end
      item
        Name = 'vExtenso'
        Value = Null
      end
      item
        Name = 'vDataCheque'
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
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelImprimirChequeEmitido: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      OnBeforePrint = 'Page1OnBeforePrint'
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 291.440940000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        DataSet = frxdbIMPRIMIR_CHEQUE
        DataSetName = 'frxDBDatasetREL_IMP_CHEQUE'
        RowCount = 0
        object Memo1: TfrxMemoView
          Left = 1.889763780000000000
          Top = 3.102350000000001000
          Width = 752.370130000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Empresa: [vNomeEmpresa]')
        end
        object Memo2: TfrxMemoView
          Left = 2.000000000000000000
          Top = 22.102350000000000000
          Width = 767.488250000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            
              'Banco: [frxDBDatasetREL_IMP_CHEQUE."CHE_BANCO"] - [frxDBDatasetR' +
              'EL_IMP_CHEQUE."BCO_NOME_BANCO"]')
        end
        object Memo3: TfrxMemoView
          Left = 2.000000000000000000
          Top = 41.102350000000000000
          Width = 752.370130000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            
              'Ag'#234'ncia: [frxDBDatasetREL_IMP_CHEQUE."CHE_BANCO_AGENCIA"]       ' +
              '                               Conta: [frxDBDatasetREL_IMP_CHEQU' +
              'E."CHE_CONTA_BANCARIA"]')
        end
        object Memo4: TfrxMemoView
          Left = 2.000000000000000000
          Top = 60.102350000000000000
          Width = 752.370130000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Cheque: [frxDBDatasetREL_IMP_CHEQUE."CHE_NUMERO_CHEQUE"]')
        end
        object Memo6: TfrxMemoView
          Left = 2.000000000000000000
          Top = 88.102350000000000000
          Width = 752.370130000000000000
          Height = 64.118120000000000000
          Memo.UTF8W = (
            '[vExtenso]'
            ''
            '[frxDBDatasetREL_IMP_CHEQUE."CHE_NOMINAL"]')
        end
        object Memo7: TfrxMemoView
          Left = 2.000000000000000000
          Top = 186.102350000000000000
          Width = 752.370130000000000000
          Height = 103.425170000000000000
          DataSet = frxdbIMPRIMIR_CHEQUE
          DataSetName = 'frxDBDatasetREL_IMP_CHEQUE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            '[frxDBDatasetREL_IMP_CHEQUE."CHE_OBSERVACAO"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 2.000000000000000000
          Top = 158.102350000000000000
          Width = 658.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[vDataCheque]')
          ParentFont = False
        end
      end
    end
  end
end
