object DMGerenciamento: TDMGerenciamento
  OldCreateOrder = False
  Height = 620
  Width = 1272
  object fdtrnsGerenciamento: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 69
    Top = 24
  end
  object fdqrySALDO_CAIXAS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGerenciamento
    SQL.Strings = (
      ' select     '
      
        '    sum((select coalesce(SUM(tb_movimento_caixa_debito.mov_valor' +
        '), 0) from tb_movimento_caixa as tb_movimento_caixa_debito     '
      
        '     where                                                      ' +
        '                                                           '
      '     (tb_movimento_caixa_debito.mov_empresa = :empresa)'
      
        '     and                                                        ' +
        '                                                           '
      '     (tb_movimento_caixa_debito.mov_especie_moeda = '#39'DN'#39')'
      
        '     and                                                        ' +
        '                                                               '
      '     (tb_movimento_caixa_debito.mov_status = '#39'P'#39')'
      
        '     and                                                        ' +
        '                                                           '
      '     (tb_movimento_caixa_debito.mov_debito_credito = '#39'C'#39')'
      '     and'
      '     (tb_movimento_caixa_debito.mov_caixa = tb_caixa.cax_id)'
      '     and'
      '     (tb_movimento_caixa_debito.mov_fechamento is null)'
      '     ) -'
      
        '     (select coalesce(SUM(tb_movimento_caixa_credito.mov_valor),' +
        ' 0) from tb_movimento_caixa as tb_movimento_caixa_credito  '
      
        '     where                                                      ' +
        '                                                           '
      '     (tb_movimento_caixa_credito.mov_empresa = :empresa)'
      
        '     and                                                        ' +
        '                                                           '
      '     (tb_movimento_caixa_credito.mov_especie_moeda = '#39'DN'#39')'
      
        '     and                                                        ' +
        '                                                               '
      '     (tb_movimento_caixa_credito.mov_status = '#39'P'#39')'
      '     and'
      '     (tb_movimento_caixa_credito.mov_debito_credito = '#39'D'#39')'
      '     and'
      '     (tb_movimento_caixa_credito.mov_caixa = tb_caixa.cax_id)'
      
        '     and                                                        ' +
        '                                                           '
      '     (tb_movimento_caixa_credito.mov_fechamento is null)'
      '     )) as SALDO_CAIXA'
      'from tb_caixa'
      
        'where                                                           ' +
        '                                                           '
      ' (tb_caixa.cax_empresa = :empresa)'
      
        ' and                                                            ' +
        '                                                           '
      ' (tb_caixa.cax_status = '#39'A'#39')')
    Left = 69
    Top = 71
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqrySALDO_CAIXASSALDO_CAIXA: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Saldo Caixa'
      FieldName = 'SALDO_CAIXA'
      Origin = 'SALDO_CAIXA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object fdqrySALDO_CONTA_BANCARIA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGerenciamento
    SQL.Strings = (
      '  select'
      
        '    sum((select coalesce(valor_saldo, 0) from sp_saldo_conta_ban' +
        'caria(tb_conta_bancaria.cbc_empresa,'
      
        '                                                                ' +
        'tb_conta_bancaria.cbc_banco,'
      
        '                                                                ' +
        'tb_conta_bancaria.cbc_banco_agencia,'
      
        '                                                                ' +
        'tb_conta_bancaria.cbc_numero_conta,'
      
        '                                                                ' +
        'current_date))) as VALOR_SALDO'
      'from tb_conta_bancaria'
      'where '
      '   ('
      '      (tb_conta_bancaria.cbc_empresa = :empresa)'
      '   )')
    Left = 237
    Top = 71
    ParamData = <
      item
        Name = 'EMPRESA'
        ParamType = ptInput
      end>
    object fdqrySALDO_CONTA_BANCARIAVALOR_SALDO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Caixa'
      FieldName = 'VALOR_SALDO'
      Origin = 'VALOR_SALDO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object fdqryVALOR_CHEQUES_RECEBER: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGerenciamento
    SQL.Strings = (
      'select'
      '    sum(tb_cheque_recebido.chr_valor_cheque) as CHEQUE_RECEBER'
      'from tb_cheque_recebido'
      'where'
      '   ('
      '      (tb_cheque_recebido.chr_empresa = :empresa)'
      '   and'
      '     (tb_cheque_recebido.chr_status = '#39'AB'#39')'
      '   and'
      
        '      (tb_cheque_recebido.chr_dt_vencimento between :dt_inicio a' +
        'nd :dt_fim)'
      '   )')
    Left = 237
    Top = 127
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_INICIO'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DT_FIM'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryVALOR_CHEQUES_RECEBERCHEQUE_RECEBER: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cheque '#224' Receber'
      FieldName = 'CHEQUE_RECEBER'
      Origin = 'CHEQUE_RECEBER'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object fdqryVALOR_CONTAS_RECEBER: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGerenciamento
    SQL.Strings = (
      'select'
      
        '    sum((select coalesce(valor_aberto, 0) from sp_recebimento_ab' +
        'erto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_' +
        'date))) as VALOR_ABERTO'
      'from tb_recebimento'
      'where'
      '   ('
      '      (tb_recebimento.rec_empresa = :empresa)'
      '   and'
      '     (tb_recebimento.rec_aberto = '#39'S'#39')'
      '   and'
      
        '     ((tb_recebimento.rec_boleto_antecipado <> '#39'S'#39') or (tb_receb' +
        'imento.rec_boleto_antecipado is null))'
      '   and'
      '     (tb_recebimento.rec_tipo in ('#39'DP'#39', '#39'JR'#39'))'
      '   and'
      
        '      (tb_recebimento.rec_dt_vencimento between :dt_inicio and :' +
        'dt_fim)'
      '   )')
    Left = 69
    Top = 127
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_INICIO'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DT_FIM'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryVALOR_CONTAS_RECEBERVALOR_ABERTO: TBCDField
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
  object fdmtbGerenciamento: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 237
    Top = 24
    object fdmtbGerenciamentoSALDO_BANCARIO: TCurrencyField
      FieldName = 'SALDO_BANCARIO'
    end
    object fdmtbGerenciamentoSALDO_CAIXA: TCurrencyField
      FieldName = 'SALDO_CAIXA'
    end
    object fdmtbGerenciamentoSALDO_TOTAL: TCurrencyField
      FieldName = 'SALDO_TOTAL'
    end
    object fdmtbGerenciamentoCONTAS_RECEBER: TCurrencyField
      FieldName = 'CONTAS_RECEBER'
    end
    object fdmtbGerenciamentoCHEQUES_RECEBER: TCurrencyField
      FieldName = 'CHEQUES_RECEBER'
    end
    object fdmtbGerenciamentoTOTAL_RECEBER: TCurrencyField
      FieldName = 'TOTAL_RECEBER'
    end
    object fdmtbGerenciamentoCONTAS_PAGAR: TCurrencyField
      FieldName = 'CONTAS_PAGAR'
    end
    object fdmtbGerenciamentoCHEQUES_PAGAR: TCurrencyField
      FieldName = 'CHEQUES_PAGAR'
    end
    object fdmtbGerenciamentoTOTAL_PAGAR: TCurrencyField
      FieldName = 'TOTAL_PAGAR'
    end
    object fdmtbGerenciamentoSALDO_PERIODO: TCurrencyField
      DisplayLabel = 'Saldo Per'#237'odo'
      DisplayWidth = 10
      FieldName = 'SALDO_PERIODO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbGerenciamentoPEDIDO_AB_QTDE: TIntegerField
      FieldName = 'PEDIDO_AB_QTDE'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdmtbGerenciamentoPEDIDO_AB_VALOR: TCurrencyField
      FieldName = 'PEDIDO_AB_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbGerenciamentoPEDIDO_AB_COM: TCurrencyField
      FieldName = 'PEDIDO_AB_COM'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbGerenciamentoPEDIDO_AB_VALOR_COM: TCurrencyField
      FieldName = 'PEDIDO_AB_VALOR_COM'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbGerenciamentoPEDIDO_AB_DESC: TCurrencyField
      FieldName = 'PEDIDO_AB_DESC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbGerenciamentoPEDIDO_AB_VALOR_DESC: TCurrencyField
      FieldName = 'PEDIDO_AB_VALOR_DESC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbGerenciamentoPEDIDO_FAT_QTDE: TIntegerField
      FieldName = 'PEDIDO_FAT_QTDE'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdmtbGerenciamentoPEDIDO_FAT_VALOR: TCurrencyField
      FieldName = 'PEDIDO_FAT_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbGerenciamentoPEDIDO_FAT_COM: TCurrencyField
      FieldName = 'PEDIDO_FAT_COM'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbGerenciamentoPEDIDO_FAT_VALOR_COM: TCurrencyField
      FieldName = 'PEDIDO_FAT_VALOR_COM'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbGerenciamentoPEDIDO_FAT_DESC: TCurrencyField
      FieldName = 'PEDIDO_FAT_DESC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbGerenciamentoPEDIDO_FAT_VALOR_DESC: TCurrencyField
      FieldName = 'PEDIDO_FAT_VALOR_DESC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbGerenciamentoPEDIDO_CANC_QTDE: TIntegerField
      FieldName = 'PEDIDO_CANC_QTDE'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdmtbGerenciamentoPEDIDO_CANC_VALOR: TCurrencyField
      FieldName = 'PEDIDO_CANC_VALOR'
    end
    object fdmtbGerenciamentoPEDIDO_BLOQ_QTDE: TIntegerField
      FieldName = 'PEDIDO_BLOQ_QTDE'
    end
    object fdmtbGerenciamentoPEDIDO_BLOQ_VALOR: TCurrencyField
      FieldName = 'PEDIDO_BLOQ_VALOR'
    end
    object fdmtbGerenciamentoPEDIDO_BLOQ_COM: TCurrencyField
      FieldName = 'PEDIDO_BLOQ_COM'
    end
    object fdmtbGerenciamentoPEDIDO_BLOQ_VALOR_COM: TCurrencyField
      FieldName = 'PEDIDO_BLOQ_VALOR_COM'
    end
    object fdmtbGerenciamentoPEDIDO_BLOQ_DESC: TCurrencyField
      FieldName = 'PEDIDO_BLOQ_DESC'
    end
    object fdmtbGerenciamentoPEDIDO_BLOQ_VALOR_DESC: TCurrencyField
      FieldName = 'PEDIDO_BLOQ_VALOR_DESC'
    end
    object fdmtbGerenciamentoBRINDE_QTDE: TIntegerField
      FieldName = 'BRINDE_QTDE'
    end
    object fdmtbGerenciamentoBRINDE_VALOR: TCurrencyField
      FieldName = 'BRINDE_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbGerenciamentoDEV_QTDE: TIntegerField
      FieldName = 'DEV_QTDE'
    end
    object fdmtbGerenciamentoDEV_VALOR: TCurrencyField
      FieldName = 'DEV_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
  end
  object dsGerenciamento: TDataSource
    AutoEdit = False
    DataSet = fdmtbGerenciamento
    Left = 301
    Top = 24
  end
  object fdqryVALOR_CHEQUES_PAGAR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGerenciamento
    SQL.Strings = (
      'select'
      '    sum(tb_cheque_emitido.che_valor_cheque) as CHEQUE_PAGAR'
      'from tb_cheque_emitido'
      'where'
      '   ('
      '      (tb_cheque_emitido.che_empresa = :empresa)'
      '   and'
      '     (tb_cheque_emitido.che_status = '#39'AB'#39')'
      '   and'
      
        '      (tb_cheque_emitido.che_dt_vencimento between :dt_inicio an' +
        'd :dt_fim)'
      '   )')
    Left = 421
    Top = 71
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_INICIO'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DT_FIM'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryVALOR_CHEQUES_PAGARCHEQUE_PAGAR: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cheques Descontaar'
      FieldName = 'CHEQUE_PAGAR'
      Origin = 'CHEQUE_PAGAR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryVALOR_CONTAS_PAGAR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGerenciamento
    SQL.Strings = (
      'select'
      
        '    sum((select coalesce(valor_aberto, 0) from sp_pagamento_aber' +
        'to(tb_pagamento.pag_empresa, tb_pagamento.pag_id, current_date))' +
        ') as VALOR_ABERTO'
      'from tb_pagamento'
      'where'
      '   ('
      '      (tb_pagamento.pag_empresa = :empresa)'
      '   and'
      '     (tb_pagamento.pag_aberto = '#39'S'#39')'
      '   and'
      '     (tb_pagamento.pag_tipo in ('#39'DP'#39', '#39'JR'#39'))'
      '   and'
      
        '      (tb_pagamento.pag_dt_vencimento between :dt_inicio and :dt' +
        '_fim)'
      '   )')
    Left = 421
    Top = 127
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_INICIO'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DT_FIM'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryVALOR_CONTAS_PAGARVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Contas '#224' Pagar'
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryLISTA_RECEBIMENTO_AB: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGerenciamento
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_tipo,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_cliente,'
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_dt_vencimento,'
      
        '    (current_date - tb_recebimento.rec_dt_vencimento) as DIAS_AT' +
        'RASO,'
      '    tb_recebimento.rec_dias_atraso,'
      '    tb_recebimento.rec_cobrar_juros,'
      '    tb_recebimento.rec_juros,'
      '    (select first 1 tb_recebimento_item.rit_dt_acao'
      '    from tb_recebimento_item'
      '    where '
      
        '          (tb_recebimento_item.rit_empresa = tb_recebimento.rec_' +
        'empresa)'
      '       and '
      
        '          (tb_recebimento_item.rit_recebimento = tb_recebimento.' +
        'rec_id)'
      '       and'
      '          (tb_recebimento_item.rit_acao = '#39'RC'#39')'
      
        '     order by tb_recebimento_item.rit_sequencial desc) as Data_U' +
        'lt_Rec,'
      '    tb_recebimento.rec_dt_lancamento,'
      '    tb_recebimento.rec_documento,'
      '    (coalesce(tb_recebimento.rec_valor, 0) '
      '     - coalesce(tb_recebimento.rec_valor_desc_cartao, 0) '
      '     - coalesce(tb_recebimento.rec_valor_desconto, 0) '
      '     + coalesce(tb_recebimento.rec_valor_acrescimo, 0) '
      
        '     + coalesce(iif(tb_recebimento.rec_cobrar_juros = '#39'S'#39' and cu' +
        'rrent_date > tb_recebimento.rec_dt_vencimento, tb_recebimento.re' +
        'c_valor_multa, 0), 0) +'
      
        '     (coalesce(tb_recebimento.rec_valor_juros, 0) + (select coal' +
        'esce(valor_juros, 0) from sp_rec_juros_aberto(tb_recebimento.rec' +
        '_empresa, tb_recebimento.rec_id, current_date)))'
      '     * iif(tb_recebimento.rec_tipo = '#39'CR'#39', -1, 1)   '
      '     ) as VALOR_TOTAL,'
      
        '    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto' +
        '(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date' +
        ')) * iif(tb_recebimento.rec_tipo = '#39'CR'#39', -1, 1)  as VALOR_ABERTO' +
        ','
      
        '    (select coalesce(valor_juros, 0) from sp_rec_juros_aberto(tb' +
        '_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)) ' +
        'as JUROS_ABERTO,   '
      
        '    (coalesce(tb_recebimento.rec_valor_juros, 0) + (select coale' +
        'sce(valor_juros, 0) from sp_rec_juros_aberto(tb_recebimento.rec_' +
        'empresa, tb_recebimento.rec_id, current_date))) as JUROS_TOTAL,'
      '    tb_recebimento.rec_valor,'
      '    tb_recebimento.rec_valor_desconto,'
      '    tb_recebimento.rec_valor_acrescimo,'
      
        '    coalesce(tb_recebimento.rec_valor_juros, 0) as rec_valor_jur' +
        'os,'
      
        '    coalesce(tb_recebimento.rec_valor_multa, 0) as rec_valor_mul' +
        'ta,'
      '    tb_recebimento.rec_observacao,'
      '    tb_recebimento.rec_usuario,'
      '    tb_recebimento.rec_aberto,'
      '    tb_recebimento.rec_selecionado,'
      '    tb_recebimento.rec_origem,'
      '    tb_recebimento.rec_plano_contas,'
      '    tb_recebimento.rec_id_origem,'
      '    tb_recebimento.rec_nosso_numero,'
      '    tb_recebimento.rec_multa,'
      '    tb_recebimento.rec_perc_comissao,'
      '    tb_recebimento.rec_valor_comissao,'
      '    tb_recebimento.rec_vendedor,'
      '    tb_vendedor.vdr_rsocial_nome,'
      '    tb_cliente.cli_rsocial_nome'
      'from tb_recebimento'
      
        '   left outer join tb_vendedor on (tb_recebimento.rec_empresa = ' +
        'tb_vendedor.vdr_empresa) and (tb_recebimento.rec_vendedor = tb_v' +
        'endedor.vdr_id)'
      
        '   left outer join tb_cliente on (tb_recebimento.rec_empresa = t' +
        'b_cliente.cli_empresa) and (tb_recebimento.rec_cliente = tb_clie' +
        'nte.cli_id)'
      
        '   left outer join tb_emp_conf_cadastros on (tb_recebimento.rec_' +
        'empresa = tb_emp_conf_cadastros.empc_empresa)'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '       (tb_recebimento.rec_status <> '#39'CN'#39')'
      '   and '
      '       (tb_recebimento.rec_aberto = '#39'S'#39')'
      '   and '
      
        '      (tb_recebimento.rec_dt_vencimento between :dt_inicial and ' +
        ':dt_final)'
      '   )'
      'order by tb_recebimento.rec_id desc')
    Left = 69
    Top = 182
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'DT_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DT_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_RECEBIMENTO_ABREC_EMPRESA: TIntegerField
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RECEBIMENTO_ABREC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_ABREC_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'REC_TIPO'
      Origin = 'REC_TIPO'
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_ABREC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RECEBIMENTO_ABREC_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryLISTA_RECEBIMENTO_ABREC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryLISTA_RECEBIMENTO_ABREC_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Dt. Vencto'
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryLISTA_RECEBIMENTO_ABVALOR_ABERTO: TBCDField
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
    object fdqryLISTA_RECEBIMENTO_ABREC_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryLISTA_RECEBIMENTO_ABCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_RECEBIMENTO_ABREC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'REC_DT_LANCAMENTO'
      Origin = 'REC_DT_LANCAMENTO'
    end
    object fdqryLISTA_RECEBIMENTO_ABREC_VALOR: TBCDField
      DisplayLabel = 'Valor Doc.'
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_ABREC_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'REC_VALOR_DESCONTO'
      Origin = 'REC_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_ABREC_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo'
      FieldName = 'REC_VALOR_ACRESCIMO'
      Origin = 'REC_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_ABREC_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'REC_USUARIO'
      Origin = 'REC_USUARIO'
    end
    object fdqryLISTA_RECEBIMENTO_ABREC_ABERTO: TStringField
      DisplayLabel = 'Aberto'
      FieldName = 'REC_ABERTO'
      Origin = 'REC_ABERTO'
      Size = 1
    end
    object fdqryLISTA_RECEBIMENTO_ABREC_SELECIONADO: TStringField
      FieldName = 'REC_SELECIONADO'
      Origin = 'REC_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_RECEBIMENTO_ABREC_OBSERVACAO: TBlobField
      FieldName = 'REC_OBSERVACAO'
      Origin = 'REC_OBSERVACAO'
    end
    object fdqryLISTA_RECEBIMENTO_ABREC_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Size = 30
    end
    object fdqryLISTA_RECEBIMENTO_ABREC_ID_ORIGEM: TIntegerField
      DisplayLabel = 'C'#243'd. Origem'
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
    object fdqryLISTA_RECEBIMENTO_ABREC_PLANO_CONTAS: TIntegerField
      DisplayLabel = 'Plano de Contas'
      FieldName = 'REC_PLANO_CONTAS'
      Origin = 'REC_PLANO_CONTAS'
    end
    object fdqryLISTA_RECEBIMENTO_ABREC_NOSSO_NUMERO: TIntegerField
      FieldName = 'REC_NOSSO_NUMERO'
      Origin = 'REC_NOSSO_NUMERO'
    end
    object fdqryLISTA_RECEBIMENTO_ABDATA_ULT_REC: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dt. Pagto'
      FieldName = 'DATA_ULT_REC'
      Origin = 'DATA_ULT_REC'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEBIMENTO_ABREC_JUROS: TBCDField
      DisplayLabel = 'Juros (%)'
      FieldName = 'REC_JUROS'
      Origin = 'REC_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_ABREC_COBRAR_JUROS: TStringField
      Alignment = taCenter
      DisplayLabel = 'Cobr.Juros'
      FieldName = 'REC_COBRAR_JUROS'
      Origin = 'REC_COBRAR_JUROS'
      Size = 1
    end
    object fdqryLISTA_RECEBIMENTO_ABREC_VALOR_JUROS: TBCDField
      DisplayLabel = 'Juros Rec.'
      FieldName = 'REC_VALOR_JUROS'
      Origin = 'REC_VALOR_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_ABREC_DIAS_ATRASO: TIntegerField
      DisplayLabel = 'Dias Atraso'
      FieldName = 'REC_DIAS_ATRASO'
      Origin = 'REC_DIAS_ATRASO'
    end
    object fdqryLISTA_RECEBIMENTO_ABJUROS_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Juros Aberto'
      FieldName = 'JUROS_ABERTO'
      Origin = 'JUROS_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_ABJUROS_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Juros'
      FieldName = 'JUROS_TOTAL'
      Origin = 'JUROS_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_ABREC_VALOR_MULTA: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Multa'
      FieldName = 'REC_VALOR_MULTA'
      Origin = 'REC_VALOR_MULTA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_ABREC_MULTA: TBCDField
      DisplayLabel = 'Multa(%)'
      FieldName = 'REC_MULTA'
      Origin = 'REC_MULTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_ABREC_PERC_COMISSAO: TBCDField
      DisplayLabel = 'Percentual Comiss'#227'o'
      FieldName = 'REC_PERC_COMISSAO'
      Origin = 'REC_PERC_COMISSAO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_ABREC_VALOR_COMISSAO: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'REC_VALOR_COMISSAO'
      Origin = 'REC_VALOR_COMISSAO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_ABREC_VENDEDOR: TIntegerField
      DisplayLabel = 'C'#243'd. Vendedor'
      FieldName = 'REC_VENDEDOR'
      Origin = 'REC_VENDEDOR'
    end
    object fdqryLISTA_RECEBIMENTO_ABVDR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Vendedor'
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_RECEBIMENTO_ABVALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Total'
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_ABDIAS_ATRASO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dias Atraso'
      FieldName = 'DIAS_ATRASO'
      Origin = 'DIAS_ATRASO'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsLISTA_RECEBIMENTO_AB: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_RECEBIMENTO_AB
    Left = 69
    Top = 234
  end
  object fdqryLISTA_CHEQUE_RECEBIDO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGerenciamento
    SQL.Strings = (
      'select '
      '    tb_cheque_recebido.chr_empresa,'
      '    tb_cheque_recebido.chr_id,'
      '    tb_cheque_recebido.chr_cliente,'
      '    tb_cheque_recebido.chr_status,'
      '    tb_cheque_recebido.chr_situacao,'
      '    tb_cheque_recebido.chr_numero_cheque,'
      '    tb_cheque_recebido.chr_banco,'
      '    tb_cheque_recebido.chr_numero_agencia,'
      '    tb_cheque_recebido.chr_numero_conta,'
      '    tb_cheque_recebido.chr_titular,'
      '    tb_cheque_recebido.chr_valor_cheque,'
      '    tb_cheque_recebido.chr_dt_emissao,'
      '    tb_cheque_recebido.chr_dt_vencimento,'
      '    iif(tb_cheque_recebido.chr_status = '#39'BX'#39','
      '          (select first 1'
      '                tb_cheque_recebido_item.chri_dt_acao'
      '            from tb_cheque_recebido_item'
      '            where '
      '               ('
      
        '                  (tb_cheque_recebido_item.chri_empresa = :chr_e' +
        'mpresa)'
      '               and '
      
        '                   not(tb_cheque_recebido_item.chri_acao in ('#39'CN' +
        #39', '#39'FC'#39', '#39'IN'#39'))'
      '               and '
      
        '                  (tb_cheque_recebido_item.chri_cheque_recebido ' +
        '= tb_cheque_recebido.chr_id)'
      '               )'
      
        '               order by tb_cheque_recebido_item.chri_sequencial ' +
        'desc'
      '          )'
      '        , null) as Data_baixa,'
      '    tb_cheque_recebido.chr_vencimento_original,'
      '    tb_cheque_recebido.chr_usuario,'
      '    tb_cheque_recebido.chr_dt_lancamento,'
      '    tb_cheque_recebido.chr_tipo_cheque,'
      '    tb_cheque_recebido.chr_origem,'
      '    tb_cheque_recebido.chr_id_origem,'
      '    tb_cheque_recebido.chr_bordero_deposito,'
      '    tb_cheque_recebido.chr_bordero_pagamento,'
      '    tb_cheque_recebido.chr_selecionado,'
      '    tb_cheque_recebido.chr_fechamento,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cheque_recebido.chr_caixa, '
      '    tb_caixa.cax_descricao'
      'from tb_cheque_recebido'
      
        '   left outer join tb_caixa on (tb_cheque_recebido.chr_empresa =' +
        ' tb_caixa.cax_empresa) and (tb_cheque_recebido.chr_caixa = tb_ca' +
        'ixa.cax_id)'
      
        '   left outer join tb_cliente on (tb_cheque_recebido.chr_empresa' +
        ' = tb_cliente.cli_empresa) and (tb_cheque_recebido.chr_cliente =' +
        ' tb_cliente.cli_id)'
      'where '
      '   ('
      '      (tb_cheque_recebido.chr_empresa = :chr_empresa)'
      '    and'
      '      (tb_cheque_recebido.chr_status <> '#39'CN'#39')'
      '    and'
      '      ('
      
        '       ((tb_cheque_recebido.chr_status = '#39'AB'#39') and (tb_cheque_re' +
        'cebido.chr_dt_vencimento between :dt_inicial and :dt_final))'
      '       or'
      
        '       ((tb_cheque_recebido.chr_status = '#39'BX'#39') and (  (select fi' +
        'rst 1'
      
        '                                                                ' +
        '    tb_cheque_recebido_item.chri_dt_acao'
      
        '                                                                ' +
        'from tb_cheque_recebido_item'
      
        '                                                                ' +
        'where '
      
        '                                                                ' +
        '   ('
      
        '                                                                ' +
        '      (tb_cheque_recebido_item.chri_empresa = :chr_empresa)'
      
        '                                                                ' +
        '   and '
      
        '                                                                ' +
        '       not(tb_cheque_recebido_item.chri_acao in ('#39'CN'#39', '#39'FC'#39', '#39'IN' +
        #39'))'
      
        '                                                                ' +
        '   and'
      ''
      
        '                                                                ' +
        '      (tb_cheque_recebido_item.chri_cheque_recebido = tb_cheque_' +
        'recebido.chr_id)'
      
        '                                                                ' +
        '   )'
      
        '                                                                ' +
        '   order by tb_cheque_recebido_item.chri_sequencial desc'
      
        '                                                        )  >= :d' +
        't_inicial'
      '                                                     )'
      
        '                                                and (  (select f' +
        'irst 1'
      
        '                                                                ' +
        '    tb_cheque_recebido_item.chri_dt_acao'
      
        '                                                                ' +
        'from tb_cheque_recebido_item'
      
        '                                                                ' +
        'where '
      
        '                                                                ' +
        '   ('
      
        '                                                                ' +
        '      (tb_cheque_recebido_item.chri_empresa = :chr_empresa)'
      
        '                                                                ' +
        '   and '
      
        '                                                                ' +
        '       not(tb_cheque_recebido_item.chri_acao in ('#39'CN'#39', '#39'FC'#39', '#39'IN' +
        #39'))'
      
        '                                                                ' +
        '   and '
      
        '                                                                ' +
        '      (tb_cheque_recebido_item.chri_cheque_recebido = tb_cheque_' +
        'recebido.chr_id)'
      
        '                                                                ' +
        '   )'
      
        '                                                                ' +
        '   order by tb_cheque_recebido_item.chri_sequencial desc'
      
        '                                                        )  <= :d' +
        't_final'
      '                                                     )'
      '       )'
      '      )'
      '   )'
      'order by tb_cheque_recebido.chr_id desc')
    Left = 421
    Top = 182
    ParamData = <
      item
        Name = 'CHR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DT_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_EMPRESA: TIntegerField
      FieldName = 'CHR_EMPRESA'
      Origin = 'CHR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CHR_ID'
      Origin = 'CHR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_CLIENTE: TIntegerField
      DisplayLabel = 'C'#243'd.Cliente'
      FieldName = 'CHR_CLIENTE'
      Origin = 'CHR_CLIENTE'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CHR_STATUS'
      Origin = 'CHR_STATUS'
      Size = 2
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_SITUACAO: TStringField
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'CHR_SITUACAO'
      Origin = 'CHR_SITUACAO'
      Size = 2
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE: TStringField
      DisplayLabel = 'N'#250'mero Cheque'
      FieldName = 'CHR_NUMERO_CHEQUE'
      Origin = 'CHR_NUMERO_CHEQUE'
      Size = 15
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'CHR_NUMERO_AGENCIA'
      Origin = 'CHR_NUMERO_AGENCIA'
      Size = 10
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_CONTA: TStringField
      DisplayLabel = 'N'#250'mero Conta'
      FieldName = 'CHR_NUMERO_CONTA'
      Origin = 'CHR_NUMERO_CONTA'
      Size = 14
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_TITULAR: TStringField
      DisplayLabel = 'Titular'
      FieldName = 'CHR_TITULAR'
      Origin = 'CHR_TITULAR'
      Size = 30
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'CHR_VALOR_CHEQUE'
      Origin = 'CHR_VALOR_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_DT_EMISSAO: TDateField
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'CHR_DT_EMISSAO'
      Origin = 'CHR_DT_EMISSAO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Vencimento'
      FieldName = 'CHR_DT_VENCIMENTO'
      Origin = 'CHR_DT_VENCIMENTO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_VENCIMENTO_ORIGINAL: TDateField
      DisplayLabel = 'Venc.Original'
      FieldName = 'CHR_VENCIMENTO_ORIGINAL'
      Origin = 'CHR_VENCIMENTO_ORIGINAL'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_USUARIO: TIntegerField
      FieldName = 'CHR_USUARIO'
      Origin = 'CHR_USUARIO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'CHR_DT_LANCAMENTO'
      Origin = 'CHR_DT_LANCAMENTO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_TIPO_CHEQUE: TStringField
      DisplayLabel = 'Tipo Cheque'
      FieldName = 'CHR_TIPO_CHEQUE'
      Origin = 'CHR_TIPO_CHEQUE'
      Size = 1
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_ORIGEM: TStringField
      FieldName = 'CHR_ORIGEM'
      Origin = 'CHR_ORIGEM'
      Size = 30
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_ID_ORIGEM: TIntegerField
      FieldName = 'CHR_ID_ORIGEM'
      Origin = 'CHR_ID_ORIGEM'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_SELECIONADO: TStringField
      FieldName = 'CHR_SELECIONADO'
      Origin = 'CHR_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_BANCO: TStringField
      DisplayLabel = 'Banco'
      FieldName = 'CHR_BANCO'
      Origin = 'CHR_BANCO'
      Size = 10
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_BORDERO_DEPOSITO: TIntegerField
      FieldName = 'CHR_BORDERO_DEPOSITO'
      Origin = 'CHR_BORDERO_DEPOSITO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_BORDERO_PAGAMENTO: TIntegerField
      FieldName = 'CHR_BORDERO_PAGAMENTO'
      Origin = 'CHR_BORDERO_PAGAMENTO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_FECHAMENTO: TIntegerField
      DisplayLabel = 'Fechamento'
      FieldName = 'CHR_FECHAMENTO'
      Origin = 'CHR_FECHAMENTO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_CAIXA: TIntegerField
      DisplayLabel = 'Caixa'
      FieldName = 'CHR_CAIXA'
      Origin = 'CHR_CAIXA'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCAX_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CAX_DESCRICAO'
      Origin = 'CAX_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_CHEQUE_RECEBIDODATA_BAIXA: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Data Baixa'
      FieldName = 'DATA_BAIXA'
      Origin = 'DATA_BAIXA'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsLISTA_CHEQUE_RECEBIDO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CHEQUE_RECEBIDO
    Left = 421
    Top = 234
  end
  object fdqryLISTA_PAGAMENTO_AB: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGerenciamento
    SQL.Strings = (
      'select '
      '    tb_pagamento.pag_id,'
      '    tb_pagamento.pag_empresa,'
      '    tb_pagamento.pag_tipo,'
      '    tb_pagamento.pag_status,'
      '    tb_pagamento.pag_fornecedor,'
      '    tb_pagamento.pag_dt_emissao,'
      '    tb_pagamento.pag_dt_vencimento,'
      '    tb_pagamento.pag_dt_lancamento,'
      '    tb_pagamento.pag_documento,'
      '    tb_pagamento.pag_valor,'
      '    tb_pagamento.pag_valor_desconto,'
      '    tb_pagamento.pag_valor_acrescimo,'
      
        '    ( coalesce(tb_pagamento.pag_valor, 0) - coalesce(tb_pagament' +
        'o.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acres' +
        'cimo, 0) * iif(tb_pagamento.pag_tipo = '#39'CR'#39', -1, 1) ) as VALOR_D' +
        'OCUMENTO,'
      
        '    (select coalesce(valor_aberto, 0) from sp_pagamento_aberto(t' +
        'b_pagamento.pag_empresa, tb_pagamento.pag_id, current_date)) * i' +
        'if(tb_pagamento.pag_tipo = '#39'CR'#39', -1, 1) as VALOR_ABERTO,'
      '    tb_pagamento.pag_usuario,'
      '    tb_pagamento.pag_aberto,'
      '    tb_pagamento.pag_selecionado,'
      '    tb_pagamento.pag_observacao,'
      '    tb_pagamento.pag_origem,'
      '    tb_pagamento.pag_plano_contas,'
      '    tb_pagamento.pag_id_origem,'
      '    tb_fornecedor.for_rsocial_nome,'
      '    tb_plano_conta.plc_codigo,'
      '    tb_plano_conta.plc_descricao'
      'from tb_pagamento'
      
        '   left outer join tb_plano_conta on (tb_pagamento.pag_empresa =' +
        ' tb_plano_conta.plc_empresa) and (tb_pagamento.pag_plano_contas ' +
        '= tb_plano_conta.plc_id)'
      
        '   left outer join tb_fornecedor on (tb_pagamento.pag_empresa = ' +
        'tb_fornecedor.for_empresa) and (tb_pagamento.pag_fornecedor = tb' +
        '_fornecedor.for_id)'
      'where '
      '   ('
      '      (tb_pagamento.pag_empresa = :pag_empresa)'
      '   and '
      '      (tb_pagamento.pag_status <> '#39'CN'#39')'
      '   and '
      '      (tb_pagamento.pag_aberto = '#39'S'#39')'
      '   and '
      
        '      (tb_pagamento.pag_dt_vencimento between :dt_inicial and :d' +
        't_final)'
      '   )'
      'order by tb_pagamento.pag_id desc')
    Left = 69
    Top = 285
    ParamData = <
      item
        Name = 'PAG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DT_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_PAGAMENTO_ABPAG_EMPRESA: TIntegerField
      FieldName = 'PAG_EMPRESA'
      Origin = 'PAG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PAGAMENTO_ABPAG_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PAG_STATUS'
      Origin = 'PAG_STATUS'
      Size = 2
    end
    object fdqryLISTA_PAGAMENTO_ABPAG_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'PAG_TIPO'
      Origin = 'PAG_TIPO'
      Size = 2
    end
    object fdqryLISTA_PAGAMENTO_ABPAG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PAG_ID'
      Origin = 'PAG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PAGAMENTO_ABPAG_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'PAG_DOCUMENTO'
      Origin = 'PAG_DOCUMENTO'
    end
    object fdqryLISTA_PAGAMENTO_ABPAG_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'PAG_DT_EMISSAO'
      Origin = 'PAG_DT_EMISSAO'
    end
    object fdqryLISTA_PAGAMENTO_ABPAG_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Dt. Vencto'
      FieldName = 'PAG_DT_VENCIMENTO'
      Origin = 'PAG_DT_VENCIMENTO'
    end
    object fdqryLISTA_PAGAMENTO_ABVALOR_DOCUMENTO: TBCDField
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
    object fdqryLISTA_PAGAMENTO_ABVALOR_ABERTO: TBCDField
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
    object fdqryLISTA_PAGAMENTO_ABPAG_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'PAG_FORNECEDOR'
      Origin = 'PAG_FORNECEDOR'
    end
    object fdqryLISTA_PAGAMENTO_ABFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PAGAMENTO_ABPAG_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'PAG_DT_LANCAMENTO'
      Origin = 'PAG_DT_LANCAMENTO'
    end
    object fdqryLISTA_PAGAMENTO_ABPAG_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'PAG_VALOR'
      Origin = 'PAG_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PAGAMENTO_ABPAG_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'PAG_VALOR_DESCONTO'
      Origin = 'PAG_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PAGAMENTO_ABPAG_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo'
      FieldName = 'PAG_VALOR_ACRESCIMO'
      Origin = 'PAG_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PAGAMENTO_ABPAG_USUARIO: TIntegerField
      FieldName = 'PAG_USUARIO'
      Origin = 'PAG_USUARIO'
    end
    object fdqryLISTA_PAGAMENTO_ABPAG_ABERTO: TStringField
      FieldName = 'PAG_ABERTO'
      Origin = 'PAG_ABERTO'
      Size = 1
    end
    object fdqryLISTA_PAGAMENTO_ABPAG_SELECIONADO: TStringField
      FieldName = 'PAG_SELECIONADO'
      Origin = 'PAG_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_PAGAMENTO_ABPAG_OBSERVACAO: TBlobField
      FieldName = 'PAG_OBSERVACAO'
      Origin = 'PAG_OBSERVACAO'
    end
    object fdqryLISTA_PAGAMENTO_ABPAG_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'PAG_ORIGEM'
      Origin = 'PAG_ORIGEM'
      Size = 30
    end
    object fdqryLISTA_PAGAMENTO_ABPAG_ID_ORIGEM: TIntegerField
      DisplayLabel = 'C'#243'digo Origem'
      FieldName = 'PAG_ID_ORIGEM'
      Origin = 'PAG_ID_ORIGEM'
    end
    object fdqryLISTA_PAGAMENTO_ABPAG_PLANO_CONTAS: TIntegerField
      FieldName = 'PAG_PLANO_CONTAS'
      Origin = 'PAG_PLANO_CONTAS'
    end
    object fdqryLISTA_PAGAMENTO_ABPLC_CODIGO: TStringField
      Alignment = taRightJustify
      AutoGenerateValue = arDefault
      DisplayLabel = 'Plano Contas'
      FieldName = 'PLC_CODIGO'
      Origin = 'PLC_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_PAGAMENTO_ABPLC_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Plano Contas'
      FieldName = 'PLC_DESCRICAO'
      Origin = 'PLC_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsLISTA_PAGAMENTO_AB: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PAGAMENTO_AB
    Left = 69
    Top = 334
  end
  object fdqryLISTA_CHEQUE_EMITIDO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGerenciamento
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
      '    tb_fornecedor.for_rsocial_nome,'
      '    tb_banco.bco_nome_banco,'
      '    tb_cheque_emitido.che_banco,'
      '    tb_cheque_emitido.che_banco_agencia'
      'from tb_cheque_emitido'
      
        '   left outer join tb_fornecedor on (tb_cheque_emitido.che_empre' +
        'sa = tb_fornecedor.for_empresa) and (tb_cheque_emitido.che_forne' +
        'cedor = tb_fornecedor.for_id)   '
      
        '   left outer join tb_banco on (tb_cheque_emitido.che_banco = tb' +
        '_banco.bco_codigo_banco)'
      'where '
      '   ('
      '      (tb_cheque_emitido.che_empresa = :che_empresa)'
      '  and'
      '      (tb_cheque_emitido.che_status <> '#39'C'#39')'
      '  and'
      '     ( '
      
        '       ((tb_cheque_emitido.che_status = '#39'AB'#39') and (tb_cheque_emi' +
        'tido.che_dt_vencimento between :dt_inicial and :dt_final))'
      '       or'
      
        '       ((tb_cheque_emitido.che_status = '#39'CP'#39') and (tb_cheque_emi' +
        'tido.che_dt_compesacao between :dt_inicial and :dt_final))'
      '     ) '
      '   )'
      'order by tb_cheque_emitido.che_id desc')
    Left = 421
    Top = 285
    ParamData = <
      item
        Name = 'CHE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DT_FINAL'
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
      DisplayLabel = 'Compensa'#231#227'o'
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
      FieldName = 'CHE_ORIGEM'
      Origin = 'CHE_ORIGEM'
      Size = 30
    end
    object fdqryLISTA_CHEQUE_EMITIDOCHE_ID_ORIGEM: TIntegerField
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
  end
  object dsLISTA_CHEQUE_EMITIDO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CHEQUE_EMITIDO
    Left = 421
    Top = 334
  end
  object fdqryLISTA_BOLETO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGerenciamento
    SQL.Strings = (
      'select '
      '    tb_boleto.bol_empresa,'
      '    tb_boleto.bol_id,'
      '    tb_boleto.bol_boleto_conf,'
      '    tb_boleto.bol_remessa,'
      '    tb_boleto.bol_selecionado,'
      '    tb_boleto.bol_status,'
      '    tb_boleto.bol_carteira,'
      '    tb_boleto.bol_documento,'
      '    tb_boleto.bol_parcela,'
      '    tb_boleto.bol_dt_documento,'
      '    tb_boleto.bol_dt_vencimento,'
      '    tb_boleto.bol_especie_doc,'
      '    tb_boleto.bol_dt_lancamento,'
      '    tb_boleto.bol_nosso_numero,'
      '    tb_boleto.bol_valor_documento,'
      '    tb_boleto.bol_sacado_nome,'
      '    tb_boleto.bol_sacado_cnpj_cpf,'
      '    tb_boleto.bol_sacado_endereco,'
      '    tb_boleto.bol_sacado_numero,'
      '    tb_boleto.bol_sacado_compl,'
      '    tb_boleto.bol_sacado_bairro,'
      '    tb_boleto.bol_sacado_cidade,'
      '    tb_boleto.bol_sacado_uf,'
      '    tb_boleto.bol_sacado_cep,'
      '    tb_boleto.bol_local_pag,'
      '    tb_boleto.bol_valor_abatimento,'
      '    tb_boleto.bol_codigo_mora,'
      '    tb_boleto.bol_valor_mora_juros,'
      '    tb_boleto.bol_valor_desconto,'
      '    tb_boleto.bol_percentual_multa,'
      '    tb_boleto.bol_dt_mora_juros,'
      '    tb_boleto.bol_dt_desconto,'
      '    tb_boleto.bol_dt_antecipacao,'
      '    tb_boleto.bol_dt_baixa,'
      '    tb_boleto.bol_dt_abatimento,'
      '    tb_boleto.bol_dt_protesto,'
      '    tb_boleto.bol_tipo_protesto,'
      '    tb_boleto.bol_mensagem,'
      '    tb_boleto.bol_remessa_canc,'
      '    tb_boleto.bol_recebimento,'
      '    tb_boleto_conf.bolc_banco,'
      '    tb_boleto_conf.bolc_banco_nome,'
      '    tb_boleto_conf.bolc_cedente_nome,'
      
        '    (tb_boleto_conf.bolc_cedente_agencia||'#39'-'#39'||tb_boleto_conf.bo' +
        'lc_cedente_agencia_dig) as Agencia,'
      
        '    (tb_boleto_conf.bolc_cedente_conta||'#39'-'#39'||tb_boleto_conf.bolc' +
        '_cedente_conta_dig) as Conta,'
      '    tb_recebimento.rec_cliente'
      'from tb_boleto'
      
        '   left outer join tb_boleto_conf on (tb_boleto.bol_empresa = tb' +
        '_boleto_conf.bolc_empresa) and (tb_boleto.bol_boleto_conf = tb_b' +
        'oleto_conf.bolc_id)'
      
        '   left outer join tb_recebimento on (tb_boleto.bol_empresa = tb' +
        '_recebimento.rec_empresa) and (tb_boleto.bol_recebimento = tb_re' +
        'cebimento.rec_id)'
      'where '
      '   ('
      '      (tb_boleto.bol_empresa = :bol_empresa)'
      '   and '
      '      (tb_boleto.bol_status <> '#39'C'#39')'
      '   and '
      '      ('
      
        '        ((tb_boleto.bol_status in ('#39'A'#39', '#39'E'#39')) and (tb_boleto.bol' +
        '_dt_vencimento between :dt_inicial and :dt_final))'
      '       or'
      
        '        ((tb_boleto.bol_status = '#39'B'#39') and (tb_boleto.bol_dt_baix' +
        'a between :dt_inicial and :dt_final))'
      '       or'
      
        '        ((tb_boleto.bol_status = '#39'T'#39') and (tb_boleto.bol_dt_ante' +
        'cipacao between :dt_inicial and :dt_final))'
      '      )'
      '   )'
      'order by tb_boleto.bol_recebimento desc')
    Left = 597
    Top = 182
    ParamData = <
      item
        Name = 'BOL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DT_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_BOLETOBOL_EMPRESA: TIntegerField
      FieldName = 'BOL_EMPRESA'
      Origin = 'BOL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BOLETOBOL_ID: TIntegerField
      FieldName = 'BOL_ID'
      Origin = 'BOL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BOLETOBOL_REMESSA: TIntegerField
      DisplayLabel = 'Remessa'
      FieldName = 'BOL_REMESSA'
      Origin = 'BOL_REMESSA'
    end
    object fdqryLISTA_BOLETOBOL_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'BOL_SELECIONADO'
      Origin = 'BOL_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_BOLETOBOL_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'BOL_DOCUMENTO'
      Origin = 'BOL_DOCUMENTO'
    end
    object fdqryLISTA_BOLETOBOL_PARCELA: TIntegerField
      DisplayLabel = 'Parc'
      FieldName = 'BOL_PARCELA'
      Origin = 'BOL_PARCELA'
    end
    object fdqryLISTA_BOLETOBOL_DT_DOCUMENTO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Documento'
      FieldName = 'BOL_DT_DOCUMENTO'
      Origin = 'BOL_DT_DOCUMENTO'
    end
    object fdqryLISTA_BOLETOBOL_DT_VENCIMENTO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt.Vencto'
      FieldName = 'BOL_DT_VENCIMENTO'
      Origin = 'BOL_DT_VENCIMENTO'
    end
    object fdqryLISTA_BOLETOBOL_ESPECIE_DOC: TStringField
      DisplayLabel = 'Esp'#233'cie Doc.'
      FieldName = 'BOL_ESPECIE_DOC'
      Origin = 'BOL_ESPECIE_DOC'
      Size = 4
    end
    object fdqryLISTA_BOLETOBOL_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Impress'#227'o'
      FieldName = 'BOL_DT_LANCAMENTO'
      Origin = 'BOL_DT_LANCAMENTO'
    end
    object fdqryLISTA_BOLETOBOL_VALOR_DOCUMENTO: TBCDField
      DisplayLabel = 'Valor Doc.'
      FieldName = 'BOL_VALOR_DOCUMENTO'
      Origin = 'BOL_VALOR_DOCUMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETOBOL_SACADO_NOME: TStringField
      DisplayLabel = 'Nome Sacado'
      FieldName = 'BOL_SACADO_NOME'
      Origin = 'BOL_SACADO_NOME'
      Size = 100
    end
    object fdqryLISTA_BOLETOBOL_SACADO_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ / CPF'
      FieldName = 'BOL_SACADO_CNPJ_CPF'
      Origin = 'BOL_SACADO_CNPJ_CPF'
      Size = 14
    end
    object fdqryLISTA_BOLETOBOL_SACADO_ENDERECO: TStringField
      FieldName = 'BOL_SACADO_ENDERECO'
      Origin = 'BOL_SACADO_ENDERECO'
      Size = 100
    end
    object fdqryLISTA_BOLETOBOL_SACADO_NUMERO: TStringField
      FieldName = 'BOL_SACADO_NUMERO'
      Origin = 'BOL_SACADO_NUMERO'
      Size = 10
    end
    object fdqryLISTA_BOLETOBOL_SACADO_COMPL: TStringField
      FieldName = 'BOL_SACADO_COMPL'
      Origin = 'BOL_SACADO_COMPL'
    end
    object fdqryLISTA_BOLETOBOL_SACADO_BAIRRO: TStringField
      FieldName = 'BOL_SACADO_BAIRRO'
      Origin = 'BOL_SACADO_BAIRRO'
      Size = 50
    end
    object fdqryLISTA_BOLETOBOL_SACADO_CIDADE: TStringField
      FieldName = 'BOL_SACADO_CIDADE'
      Origin = 'BOL_SACADO_CIDADE'
      Size = 80
    end
    object fdqryLISTA_BOLETOBOL_SACADO_UF: TStringField
      FieldName = 'BOL_SACADO_UF'
      Origin = 'BOL_SACADO_UF'
      Size = 2
    end
    object fdqryLISTA_BOLETOBOL_SACADO_CEP: TStringField
      FieldName = 'BOL_SACADO_CEP'
      Origin = 'BOL_SACADO_CEP'
      Size = 10
    end
    object fdqryLISTA_BOLETOBOL_LOCAL_PAG: TStringField
      FieldName = 'BOL_LOCAL_PAG'
      Origin = 'BOL_LOCAL_PAG'
      Size = 100
    end
    object fdqryLISTA_BOLETOBOL_VALOR_ABATIMENTO: TBCDField
      DisplayLabel = 'Valor Abat.'
      FieldName = 'BOL_VALOR_ABATIMENTO'
      Origin = 'BOL_VALOR_ABATIMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETOBOL_VALOR_MORA_JUROS: TBCDField
      DisplayLabel = 'Valor Mora Juros'
      FieldName = 'BOL_VALOR_MORA_JUROS'
      Origin = 'BOL_VALOR_MORA_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETOBOL_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'BOL_VALOR_DESCONTO'
      Origin = 'BOL_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETOBOL_PERCENTUAL_MULTA: TBCDField
      FieldName = 'BOL_PERCENTUAL_MULTA'
      Origin = 'BOL_PERCENTUAL_MULTA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETOBOL_DT_MORA_JUROS: TDateField
      FieldName = 'BOL_DT_MORA_JUROS'
      Origin = 'BOL_DT_MORA_JUROS'
    end
    object fdqryLISTA_BOLETOBOL_DT_DESCONTO: TDateField
      FieldName = 'BOL_DT_DESCONTO'
      Origin = 'BOL_DT_DESCONTO'
    end
    object fdqryLISTA_BOLETOBOL_DT_ABATIMENTO: TDateField
      FieldName = 'BOL_DT_ABATIMENTO'
      Origin = 'BOL_DT_ABATIMENTO'
    end
    object fdqryLISTA_BOLETOBOL_DT_PROTESTO: TDateField
      FieldName = 'BOL_DT_PROTESTO'
      Origin = 'BOL_DT_PROTESTO'
    end
    object fdqryLISTA_BOLETOBOL_MENSAGEM: TStringField
      DisplayWidth = 2000
      FieldName = 'BOL_MENSAGEM'
      Origin = 'BOL_MENSAGEM'
      Size = 2000
    end
    object fdqryLISTA_BOLETOBOLC_BANCO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Banco'
      FieldName = 'BOLC_BANCO'
      Origin = 'BOLC_BANCO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BOLETOBOLC_BANCO_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Banco'
      FieldName = 'BOLC_BANCO_NOME'
      Origin = 'BOLC_BANCO_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_BOLETOBOLC_CEDENTE_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Cedente'
      FieldName = 'BOLC_CEDENTE_NOME'
      Origin = 'BOLC_CEDENTE_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_BOLETOAGENCIA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'AGENCIA'
      Origin = 'AGENCIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 17
    end
    object fdqryLISTA_BOLETOCONTA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Conta'
      FieldName = 'CONTA'
      Origin = 'CONTA'
      ProviderFlags = []
      ReadOnly = True
      Size = 17
    end
    object fdqryLISTA_BOLETOBOL_RECEBIMENTO: TIntegerField
      DisplayLabel = 'C'#243'digo Rec.'
      FieldName = 'BOL_RECEBIMENTO'
      Origin = 'BOL_RECEBIMENTO'
    end
    object fdqryLISTA_BOLETOBOL_NOSSO_NUMERO: TStringField
      DisplayLabel = 'Nosso N'#250'mero'
      FieldName = 'BOL_NOSSO_NUMERO'
      Origin = 'BOL_NOSSO_NUMERO'
      Size = 100
    end
    object fdqryLISTA_BOLETOBOL_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'BOL_STATUS'
      Origin = 'BOL_STATUS'
      Size = 1
    end
    object fdqryLISTA_BOLETOBOL_CARTEIRA: TStringField
      Alignment = taCenter
      DisplayLabel = 'Carteira'
      FieldName = 'BOL_CARTEIRA'
      Origin = 'BOL_CARTEIRA'
      Size = 10
    end
    object fdqryLISTA_BOLETOBOL_REMESSA_CANC: TIntegerField
      DisplayLabel = 'Remessa Canc.'
      FieldName = 'BOL_REMESSA_CANC'
      Origin = 'BOL_REMESSA_CANC'
    end
    object fdqryLISTA_BOLETOBOL_CODIGO_MORA: TStringField
      DisplayLabel = 'C'#243'digo Mora'
      FieldName = 'BOL_CODIGO_MORA'
      Origin = 'BOL_CODIGO_MORA'
      Size = 1
    end
    object fdqryLISTA_BOLETOBOL_TIPO_PROTESTO: TStringField
      DisplayLabel = 'Tipo Protesto'
      FieldName = 'BOL_TIPO_PROTESTO'
      Origin = 'BOL_TIPO_PROTESTO'
      Size = 1
    end
    object fdqryLISTA_BOLETOBOL_DT_BAIXA: TDateField
      DisplayLabel = 'Dt. Baixa'
      FieldName = 'BOL_DT_BAIXA'
      Origin = 'BOL_DT_BAIXA'
    end
    object fdqryLISTA_BOLETOBOL_BOLETO_CONF: TIntegerField
      DisplayLabel = 'Config.'
      FieldName = 'BOL_BOLETO_CONF'
      Origin = 'BOL_BOLETO_CONF'
    end
    object fdqryLISTA_BOLETOREC_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'd. Sacado'
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BOLETOBOL_DT_ANTECIPACAO: TDateField
      DisplayLabel = 'Dt. Antec.'
      FieldName = 'BOL_DT_ANTECIPACAO'
      Origin = 'BOL_DT_ANTECIPACAO'
    end
  end
  object dsLISTA_BOLETO: TDataSource
    DataSet = fdqryLISTA_BOLETO
    Left = 597
    Top = 234
  end
  object fdqryLISTA_CONTA_BANCARIA: TFDQuery
    Active = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGerenciamento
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
      
        '    (select coalesce(valor_saldo, 0) from sp_saldo_conta_bancari' +
        'a(tb_conta_bancaria.cbc_empresa,'
      
        '                                                                ' +
        'tb_conta_bancaria.cbc_banco,'
      
        '                                                                ' +
        'tb_conta_bancaria.cbc_banco_agencia,'
      
        '                                                                ' +
        'tb_conta_bancaria.cbc_numero_conta,'
      
        '                                                                ' +
        'current_date)) as VALOR_SALDO,'
      '    tb_banco.bco_nome_banco,'
      
        '    (tb_conta_bancaria.cbc_numero_conta || '#39'-'#39' || tb_conta_banca' +
        'ria.cbc_banco  || '#39'-'#39' || tb_conta_bancaria.cbc_banco_agencia) as' +
        ' cbc_filtro'
      'from tb_conta_bancaria'
      
        '   left outer join tb_banco on (tb_conta_bancaria.cbc_banco = tb' +
        '_banco.bco_codigo_banco)'
      'where '
      '   ('
      '      (tb_conta_bancaria.cbc_empresa = :cbc_empresa)'
      '     and'
      '      (tb_conta_bancaria.cbc_status <> '#39'I'#39')'
      '   )'
      'order by tb_conta_bancaria.cbc_numero_conta')
    Left = 805
    Top = 71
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
    object fdqryLISTA_CONTA_BANCARIAVALOR_SALDO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Saldo'
      FieldName = 'VALOR_SALDO'
      Origin = 'VALOR_SALDO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONTA_BANCARIACBC_FILTRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CBC_FILTRO'
      Origin = 'CBC_FILTRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 42
    end
  end
  object dsLISTA_CONTA_BANCARIA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CONTA_BANCARIA
    Left = 805
    Top = 127
  end
  object fdqryLISTA_CONTA_BANCARIA_MOV: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGerenciamento
    SQL.Strings = (
      'select '
      '    tb_conta_bancaria_mov.cbcm_empresa,'
      '    tb_conta_bancaria_mov.cbcm_id,'
      '    tb_conta_bancaria_mov.cbcm_banco,'
      '    tb_conta_bancaria_mov.cbcm_banco_agencia,'
      '    tb_conta_bancaria_mov.cbcm_numero_conta,'
      '    tb_conta_bancaria_mov.cbcm_debito_credito,'
      '    tb_conta_bancaria_mov.cbcm_dt_emissao,'
      
        '    iif(tb_conta_bancaria_mov.cbcm_debito_credito = '#39'C'#39', tb_cont' +
        'a_bancaria_mov.cbcm_valor, tb_conta_bancaria_mov.cbcm_valor * -1' +
        ') as cbcm_valor, '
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
      
        '    case tb_conta_bancaria_mov.cbcm_status when '#39'A'#39' then '#39'AGENDA' +
        'DO'#39
      
        '                                           when '#39'P'#39' then '#39'COMPEN' +
        'SADO'#39
      
        '                                           when '#39'C'#39' then '#39'CANCEL' +
        'ADO'#39
      '    end as cbcm_status_descricao,'
      
        '    case tb_conta_bancaria_mov.cbcm_debito_credito when '#39'D'#39' then' +
        ' '#39'DEBITO'#39
      
        '                                                   when '#39'C'#39' then' +
        ' '#39'CREDITO'#39
      '    end as cbcm_tipo_descricao,'
      '    tb_usuario.usu_nome,'
      
        '    (tb_conta_bancaria_mov.cbcm_numero_conta || '#39'-'#39' || tb_conta_' +
        'bancaria_mov.cbcm_banco  || '#39'-'#39' || tb_conta_bancaria_mov.cbcm_ba' +
        'nco_agencia) as cbcm_filtro,'
      
        '    (coalesce(tb_bordero_recebimento.bdr_cliente, 0)) as rec_cli' +
        'ente,'
      '    (tb_cli_rec.cli_rsocial_nome) as rec_rsocial_nome,'
      
        '    (coalesce(tb_bordero_pagamento.bdp_fornecedor, 0)) as pag_fo' +
        'rnecedor,'
      '    (tb_for_pag.for_rsocial_nome) as pag_rsocial_nome,'
      '    tb_plano_conta.plc_descricao'
      'from tb_conta_bancaria_mov'
      
        '   left outer join tb_usuario on (tb_conta_bancaria_mov.cbcm_usu' +
        'ario = tb_usuario.usu_id)'
      ''
      
        '   left outer join tb_bordero_recebimento on (tb_conta_bancaria_' +
        'mov.cbcm_empresa = tb_bordero_recebimento.bdr_empresa) and'
      
        '                                     (tb_conta_bancaria_mov.cbcm' +
        '_id_origem = tb_bordero_recebimento.bdr_id) and'
      
        '                                     (tb_conta_bancaria_mov.cbcm' +
        '_origem = '#39'BD.REC'#39')'
      ''
      
        '   left outer join tb_cliente tb_cli_rec on (tb_bordero_recebime' +
        'nto.bdr_empresa = tb_cli_rec.cli_empresa) and (tb_bordero_recebi' +
        'mento.bdr_cliente = tb_cli_rec.cli_id)'
      ''
      
        '   left outer join tb_bordero_pagamento on (tb_conta_bancaria_mo' +
        'v.cbcm_empresa = tb_bordero_pagamento.bdp_empresa) and'
      
        '                                     (tb_conta_bancaria_mov.cbcm' +
        '_id_origem = tb_bordero_pagamento.bdp_id) and'
      
        '                                     (tb_conta_bancaria_mov.cbcm' +
        '_origem = '#39'BD.PAG'#39')'
      ''
      
        '   left outer join tb_fornecedor tb_for_pag on (tb_bordero_pagam' +
        'ento.bdp_empresa = tb_for_pag.for_empresa) and (tb_bordero_pagam' +
        'ento.bdp_fornecedor = tb_for_pag.for_id)'
      
        '   left outer join tb_plano_conta on (tb_conta_bancaria_mov.cbcm' +
        '_empresa = tb_plano_conta.plc_empresa) and (tb_conta_bancaria_mo' +
        'v.cbcm_plano_conta = tb_plano_conta.plc_id)'
      'where '
      '   ('
      '      (tb_conta_bancaria_mov.cbcm_empresa = :cbcm_empresa)'
      '   and '
      '     (tb_conta_bancaria_mov.cbcm_status <> '#39'C'#39')'
      '   and '
      '     ('
      
        '      ((tb_conta_bancaria_mov.cbcm_status = '#39'P'#39') and (tb_conta_b' +
        'ancaria_mov.cbcm_dt_compensado between :dt_inicial and :dt_final' +
        '))'
      '      or'
      
        '      ((tb_conta_bancaria_mov.cbcm_status = '#39'A'#39') and (tb_conta_b' +
        'ancaria_mov.cbcm_dt_agendado between :dt_inicial and :dt_final))'
      '     ) '
      '   )'
      
        'order by tb_conta_bancaria_mov.cbcm_numero_conta, tb_conta_banca' +
        'ria_mov.cbcm_id desc')
    Left = 805
    Top = 182
    ParamData = <
      item
        Name = 'CBCM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DT_FINAL'
        DataType = ftDate
        ParamType = ptInput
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
    object fdqryLISTA_CONTA_BANCARIA_MOVCBCM_FILTRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CBCM_FILTRO'
      Origin = 'CBCM_FILTRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 42
    end
    object fdqryLISTA_CONTA_BANCARIA_MOVCBCM_STATUS_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CBCM_STATUS_DESCRICAO'
      Origin = 'CBCM_STATUS_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 10
    end
    object fdqryLISTA_CONTA_BANCARIA_MOVCBCM_TIPO_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CBCM_TIPO_DESCRICAO'
      Origin = 'CBCM_TIPO_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 7
    end
    object fdqryLISTA_CONTA_BANCARIA_MOVREC_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_CONTA_BANCARIA_MOVREC_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CONTA_BANCARIA_MOVPAG_FORNECEDOR: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_FORNECEDOR'
      Origin = 'PAG_FORNECEDOR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_CONTA_BANCARIA_MOVPAG_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CONTA_BANCARIA_MOVPLC_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PLC_DESCRICAO'
      Origin = 'PLC_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsLISTA_CONTA_BANCARIA_MOV: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CONTA_BANCARIA_MOV
    Left = 805
    Top = 234
  end
  object fdqryLISTA_RECEBIMENTO_BX: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGerenciamento
    SQL.Strings = (
      'select'
      '    tb_recebimento_item.rit_sequencial, '
      '    tb_recebimento_item.rit_dt_acao,'
      
        '    (tb_recebimento_item.rit_valor * iif(tb_recebimento.rec_tipo' +
        ' = '#39'CR'#39', -1, 1)) as rit_valor,'
      '    tb_recebimento_item.rit_historico,'
      '    tb_recebimento_item.rit_origem_movimento,'
      '    tb_recebimento_item.rit_origem_numero,'
      '    tb_recebimento_item.rit_usuario,'
      '    tb_recebimento_item.rit_especie_moeda,'
      '    tb_recebimento_item.rit_caixa,'
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_tipo,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_cliente,'
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_dt_vencimento,'
      
        '    (current_date - tb_recebimento.rec_dt_vencimento) as DIAS_AT' +
        'RASO,'
      '    tb_recebimento.rec_dias_atraso,'
      '    tb_recebimento.rec_cobrar_juros,'
      '    tb_recebimento.rec_juros,'
      '    tb_recebimento.rec_dt_lancamento,'
      '    tb_recebimento.rec_documento,'
      '    (coalesce(tb_recebimento.rec_valor, 0) '
      '     - coalesce(tb_recebimento.rec_valor_desc_cartao, 0) '
      '     - coalesce(tb_recebimento.rec_valor_desconto, 0) '
      '     + coalesce(tb_recebimento.rec_valor_acrescimo, 0) '
      
        '     + coalesce(iif(tb_recebimento.rec_cobrar_juros = '#39'S'#39' and cu' +
        'rrent_date > tb_recebimento.rec_dt_vencimento, tb_recebimento.re' +
        'c_valor_multa, 0), 0) +'
      
        '     (coalesce(tb_recebimento.rec_valor_juros, 0) + (select coal' +
        'esce(valor_juros, 0) from sp_rec_juros_aberto(tb_recebimento.rec' +
        '_empresa, tb_recebimento.rec_id, current_date)))'
      '     * iif(tb_recebimento.rec_tipo = '#39'CR'#39', -1, 1)   '
      '     ) as VALOR_TOTAL,'
      
        '    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto' +
        '(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date' +
        ')) * iif(tb_recebimento.rec_tipo = '#39'CR'#39', -1, 1)  as VALOR_ABERTO' +
        ','
      
        '    (select coalesce(valor_juros, 0) from sp_rec_juros_aberto(tb' +
        '_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)) ' +
        'as JUROS_ABERTO,   '
      
        '    (coalesce(tb_recebimento.rec_valor_juros, 0) + (select coale' +
        'sce(valor_juros, 0) from sp_rec_juros_aberto(tb_recebimento.rec_' +
        'empresa, tb_recebimento.rec_id, current_date))) as JUROS_TOTAL,'
      '    tb_recebimento.rec_valor,'
      '    tb_recebimento.rec_valor_desconto,'
      '    tb_recebimento.rec_valor_acrescimo,'
      
        '    coalesce(tb_recebimento.rec_valor_juros, 0) as rec_valor_jur' +
        'os,'
      
        '    coalesce(tb_recebimento.rec_valor_multa, 0) as rec_valor_mul' +
        'ta,'
      '    tb_recebimento.rec_usuario,'
      '    tb_recebimento.rec_aberto,'
      '    tb_recebimento.rec_selecionado,'
      '    tb_recebimento.rec_origem,'
      '    tb_recebimento.rec_plano_contas,'
      '    tb_recebimento.rec_id_origem,'
      '    tb_recebimento.rec_nosso_numero,'
      '    tb_recebimento.rec_multa,'
      '    tb_recebimento.rec_perc_comissao,'
      '    tb_recebimento.rec_valor_comissao,'
      '    tb_recebimento.rec_vendedor,'
      '    tb_vendedor.vdr_rsocial_nome,'
      '    tb_cliente.cli_rsocial_nome'
      'from tb_recebimento_item'
      
        '   left outer join tb_recebimento on  (tb_recebimento_item.rit_e' +
        'mpresa = tb_recebimento.rec_empresa) and (tb_recebimento_item.ri' +
        't_recebimento = tb_recebimento.rec_id)'
      
        '   left outer join tb_vendedor on (tb_recebimento.rec_empresa = ' +
        'tb_vendedor.vdr_empresa) and (tb_recebimento.rec_vendedor = tb_v' +
        'endedor.vdr_id)'
      
        '   left outer join tb_cliente on (tb_recebimento.rec_empresa = t' +
        'b_cliente.cli_empresa) and (tb_recebimento.rec_cliente = tb_clie' +
        'nte.cli_id)'
      
        '   left outer join tb_emp_conf_cadastros on (tb_recebimento.rec_' +
        'empresa = tb_emp_conf_cadastros.empc_empresa)'
      'where '
      '   ('
      '      (tb_recebimento_item.rit_empresa = :rit_empresa)'
      '   and '
      '      (tb_recebimento_item.rit_acao = '#39'RC'#39')'
      '   and '
      
        '      (tb_recebimento_item.rit_dt_acao between :dt_inicial and :' +
        'dt_final)'
      '   )')
    Left = 237
    Top = 182
    ParamData = <
      item
        Name = 'RIT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DT_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_RECEBIMENTO_BXRIT_SEQUENCIAL: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'RIT_SEQUENCIAL'
      Origin = 'RIT_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RECEBIMENTO_BXRIT_DT_ACAO: TDateField
      DisplayLabel = 'Dt. Recebimento'
      FieldName = 'RIT_DT_ACAO'
      Origin = 'RIT_DT_ACAO'
    end
    object fdqryLISTA_RECEBIMENTO_BXRIT_ESPECIE_MOEDA: TStringField
      Alignment = taCenter
      DisplayLabel = 'Esp'#233'cie Moeda'
      FieldName = 'RIT_ESPECIE_MOEDA'
      Origin = 'RIT_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_BXRIT_VALOR: TBCDField
      DisplayLabel = 'Valor Recebido'
      FieldName = 'RIT_VALOR'
      Origin = 'RIT_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_BXRIT_HISTORICO: TStringField
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'RIT_HISTORICO'
      Origin = 'RIT_HISTORICO'
      Size = 80
    end
    object fdqryLISTA_RECEBIMENTO_BXRIT_ORIGEM_MOVIMENTO: TStringField
      DisplayLabel = 'Origem Mov.'
      FieldName = 'RIT_ORIGEM_MOVIMENTO'
      Origin = 'RIT_ORIGEM_MOVIMENTO'
      Required = True
    end
    object fdqryLISTA_RECEBIMENTO_BXRIT_ORIGEM_NUMERO: TIntegerField
      DisplayLabel = 'C'#243'digo Movimento'
      FieldName = 'RIT_ORIGEM_NUMERO'
      Origin = 'RIT_ORIGEM_NUMERO'
      Required = True
    end
    object fdqryLISTA_RECEBIMENTO_BXRIT_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'RIT_USUARIO'
      Origin = 'RIT_USUARIO'
    end
    object fdqryLISTA_RECEBIMENTO_BXRIT_CAIXA: TIntegerField
      FieldName = 'RIT_CAIXA'
      Origin = 'RIT_CAIXA'
    end
    object fdqryLISTA_RECEBIMENTO_BXREC_ID: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo'
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEBIMENTO_BXREC_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEBIMENTO_BXREC_TIPO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo'
      FieldName = 'REC_TIPO'
      Origin = 'REC_TIPO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_BXREC_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_BXREC_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cliente'
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEBIMENTO_BXREC_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dt Emiss'#227'o'
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEBIMENTO_BXREC_DT_VENCIMENTO: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dt. Vencto'
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEBIMENTO_BXDIAS_ATRASO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dias Atraso'
      FieldName = 'DIAS_ATRASO'
      Origin = 'DIAS_ATRASO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEBIMENTO_BXREC_DIAS_ATRASO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REC_DIAS_ATRASO'
      Origin = 'REC_DIAS_ATRASO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEBIMENTO_BXREC_COBRAR_JUROS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cobrar Juros'
      FieldName = 'REC_COBRAR_JUROS'
      Origin = 'REC_COBRAR_JUROS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_RECEBIMENTO_BXREC_JUROS: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Juros (%)'
      FieldName = 'REC_JUROS'
      Origin = 'REC_JUROS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_BXREC_DT_LANCAMENTO: TSQLTimeStampField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'REC_DT_LANCAMENTO'
      Origin = 'REC_DT_LANCAMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEBIMENTO_BXREC_DOCUMENTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Documento'
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEBIMENTO_BXVALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Total'
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_BXVALOR_ABERTO: TBCDField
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
    object fdqryLISTA_RECEBIMENTO_BXJUROS_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Juros Aberto'
      FieldName = 'JUROS_ABERTO'
      Origin = 'JUROS_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_BXJUROS_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Total Juros'
      FieldName = 'JUROS_TOTAL'
      Origin = 'JUROS_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_BXREC_VALOR: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Doc.'
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_BXREC_VALOR_DESCONTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Desconto'
      FieldName = 'REC_VALOR_DESCONTO'
      Origin = 'REC_VALOR_DESCONTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_BXREC_VALOR_ACRESCIMO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Acr'#233'scimo'
      FieldName = 'REC_VALOR_ACRESCIMO'
      Origin = 'REC_VALOR_ACRESCIMO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_BXREC_VALOR_JUROS: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Juros Rec.'
      FieldName = 'REC_VALOR_JUROS'
      Origin = 'REC_VALOR_JUROS'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_BXREC_VALOR_MULTA: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Multa'
      FieldName = 'REC_VALOR_MULTA'
      Origin = 'REC_VALOR_MULTA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_BXREC_USUARIO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'REC_USUARIO'
      Origin = 'REC_USUARIO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEBIMENTO_BXREC_ABERTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_ABERTO'
      Origin = 'REC_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_RECEBIMENTO_BXREC_SELECIONADO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_SELECIONADO'
      Origin = 'REC_SELECIONADO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_RECEBIMENTO_BXREC_ORIGEM: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Origem'
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_RECEBIMENTO_BXREC_PLANO_CONTAS: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REC_PLANO_CONTAS'
      Origin = 'REC_PLANO_CONTAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEBIMENTO_BXREC_ID_ORIGEM: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo Origem'
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEBIMENTO_BXREC_NOSSO_NUMERO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REC_NOSSO_NUMERO'
      Origin = 'REC_NOSSO_NUMERO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEBIMENTO_BXREC_MULTA: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Multa(%)'
      FieldName = 'REC_MULTA'
      Origin = 'REC_MULTA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_BXREC_PERC_COMISSAO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Comiss'#227'o(%)'
      FieldName = 'REC_PERC_COMISSAO'
      Origin = 'REC_PERC_COMISSAO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_BXREC_VALOR_COMISSAO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'REC_VALOR_COMISSAO'
      Origin = 'REC_VALOR_COMISSAO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTO_BXREC_VENDEDOR: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REC_VENDEDOR'
      Origin = 'REC_VENDEDOR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEBIMENTO_BXVDR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome Vendedor'
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_RECEBIMENTO_BXCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome Cliente'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_RECEBIMENTO_BX: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_RECEBIMENTO_BX
    Left = 237
    Top = 234
  end
  object dsLISTA_PAGAMENTO_BX: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PAGAMENTO_BX
    Left = 237
    Top = 334
  end
  object fdqryLISTA_PAGAMENTO_BX: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGerenciamento
    SQL.Strings = (
      'select '
      '    tb_pagamento_item.pit_empresa,'
      '    tb_pagamento_item.pit_pagamento,'
      '    tb_pagamento_item.pit_sequencial,'
      '    tb_pagamento_item.pit_acao,'
      '    tb_pagamento_item.pit_dt_acao,'
      
        '    (tb_pagamento_item.pit_valor * iif(tb_pagamento.pag_tipo = '#39 +
        'CR'#39', -1, 1)) as pit_valor,'
      '    tb_pagamento_item.pit_historico,'
      '    tb_pagamento_item.pit_dt_lancamento,'
      '    tb_pagamento_item.pit_origem_movimento,'
      '    tb_pagamento_item.pit_origem_numero,'
      '    tb_pagamento_item.pit_usuario,'
      '    tb_pagamento_item.pit_especie_moeda,'
      '    tb_pagamento.pag_id,'
      '    tb_pagamento.pag_empresa,'
      '    tb_pagamento.pag_tipo,'
      '    tb_pagamento.pag_status,'
      '    tb_pagamento.pag_fornecedor,'
      '    tb_pagamento.pag_dt_emissao,'
      '    tb_pagamento.pag_dt_vencimento,'
      '    tb_pagamento.pag_dt_lancamento,'
      '    tb_pagamento.pag_documento,'
      
        '    (tb_pagamento.pag_valor * iif(tb_pagamento.pag_tipo = '#39'CR'#39', ' +
        '-1, 1)) as pag_valor,'
      '    tb_pagamento.pag_valor_desconto,'
      '    tb_pagamento.pag_valor_acrescimo,'
      
        '    ( (coalesce(tb_pagamento.pag_valor, 0) - coalesce(tb_pagamen' +
        'to.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acre' +
        'scimo, 0)) * iif(tb_pagamento.pag_tipo = '#39'CR'#39', -1, 1)) as VALOR_' +
        'DOCUMENTO,'
      
        '    (select coalesce(valor_aberto, 0) from sp_pagamento_aberto(t' +
        'b_pagamento.pag_empresa, tb_pagamento.pag_id, current_date)) * i' +
        'if(tb_pagamento.pag_tipo = '#39'CR'#39', -1, 1) as VALOR_ABERTO,'
      '    tb_pagamento.pag_usuario,'
      '    tb_pagamento.pag_aberto,'
      '    tb_pagamento.pag_selecionado,'
      '    tb_pagamento.pag_observacao,'
      '    tb_pagamento.pag_origem,'
      '    tb_pagamento.pag_plano_contas,'
      '    tb_pagamento.pag_id_origem,'
      '    tb_fornecedor.for_rsocial_nome,'
      '    tb_plano_conta.plc_codigo,'
      '    tb_plano_conta.plc_descricao'
      'from tb_pagamento_item'
      
        '   left outer join tb_pagamento on (tb_pagamento_item.pit_empres' +
        'a = tb_pagamento.pag_empresa) and (tb_pagamento_item.pit_pagamen' +
        'to = tb_pagamento.pag_id)'
      
        '   left outer join tb_plano_conta on (tb_pagamento.pag_empresa =' +
        ' tb_plano_conta.plc_empresa) and (tb_pagamento.pag_plano_contas ' +
        '= tb_plano_conta.plc_id)'
      
        '   left outer join tb_fornecedor on (tb_pagamento.pag_empresa = ' +
        'tb_fornecedor.for_empresa) and (tb_pagamento.pag_fornecedor = tb' +
        '_fornecedor.for_id)'
      'where '
      '   ('
      '      (tb_pagamento_item.pit_empresa = :pit_empresa)'
      '   and'
      '      (tb_pagamento_item.pit_acao = '#39'PG'#39')'
      '   and '
      
        '      (tb_pagamento_item.pit_dt_acao between :dt_inicial and :dt' +
        '_final)'
      '   )')
    Left = 237
    Top = 285
    ParamData = <
      item
        Name = 'PIT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DT_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_PAGAMENTO_BXPIT_EMPRESA: TIntegerField
      FieldName = 'PIT_EMPRESA'
      Origin = 'PIT_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PAGAMENTO_BXPIT_PAGAMENTO: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PIT_PAGAMENTO'
      Origin = 'PIT_PAGAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PAGAMENTO_BXPIT_SEQUENCIAL: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PIT_SEQUENCIAL'
      Origin = 'PIT_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PAGAMENTO_BXPIT_ACAO: TStringField
      DisplayLabel = 'A'#231#227'o'
      FieldName = 'PIT_ACAO'
      Origin = 'PIT_ACAO'
      Size = 2
    end
    object fdqryLISTA_PAGAMENTO_BXPIT_DT_ACAO: TDateField
      DisplayLabel = 'Dt. A'#231#227'o'
      FieldName = 'PIT_DT_ACAO'
      Origin = 'PIT_DT_ACAO'
    end
    object fdqryLISTA_PAGAMENTO_BXPIT_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'PIT_VALOR'
      Origin = 'PIT_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PAGAMENTO_BXPIT_HISTORICO: TStringField
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'PIT_HISTORICO'
      Origin = 'PIT_HISTORICO'
      Size = 80
    end
    object fdqryLISTA_PAGAMENTO_BXPIT_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'PIT_DT_LANCAMENTO'
      Origin = 'PIT_DT_LANCAMENTO'
    end
    object fdqryLISTA_PAGAMENTO_BXPIT_ORIGEM_MOVIMENTO: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'PIT_ORIGEM_MOVIMENTO'
      Origin = 'PIT_ORIGEM_MOVIMENTO'
      Required = True
      Size = 10
    end
    object fdqryLISTA_PAGAMENTO_BXPIT_ORIGEM_NUMERO: TIntegerField
      DisplayLabel = 'C'#243'digo Origem'
      FieldName = 'PIT_ORIGEM_NUMERO'
      Origin = 'PIT_ORIGEM_NUMERO'
      Required = True
    end
    object fdqryLISTA_PAGAMENTO_BXPIT_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'PIT_USUARIO'
      Origin = 'PIT_USUARIO'
    end
    object fdqryLISTA_PAGAMENTO_BXPIT_ESPECIE_MOEDA: TStringField
      DisplayLabel = 'Esp'#233'cie Moeda'
      FieldName = 'PIT_ESPECIE_MOEDA'
      Origin = 'PIT_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryLISTA_PAGAMENTO_BXPAG_ID: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PAG_ID'
      Origin = 'PAG_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PAGAMENTO_BXPAG_TIPO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo'
      FieldName = 'PAG_TIPO'
      Origin = 'PAG_TIPO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_PAGAMENTO_BXPAG_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      FieldName = 'PAG_STATUS'
      Origin = 'PAG_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_PAGAMENTO_BXPAG_FORNECEDOR: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Fonecedor'
      FieldName = 'PAG_FORNECEDOR'
      Origin = 'PAG_FORNECEDOR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PAGAMENTO_BXPAG_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'PAG_DT_EMISSAO'
      Origin = 'PAG_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PAGAMENTO_BXPAG_DT_VENCIMENTO: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dt. Vencto'
      FieldName = 'PAG_DT_VENCIMENTO'
      Origin = 'PAG_DT_VENCIMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PAGAMENTO_BXPAG_DOCUMENTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Documento'
      FieldName = 'PAG_DOCUMENTO'
      Origin = 'PAG_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PAGAMENTO_BXPAG_VALOR: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Doc.'
      FieldName = 'PAG_VALOR'
      Origin = 'PAG_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PAGAMENTO_BXPAG_VALOR_DESCONTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Desconto'
      FieldName = 'PAG_VALOR_DESCONTO'
      Origin = 'PAG_VALOR_DESCONTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PAGAMENTO_BXPAG_VALOR_ACRESCIMO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Acr'#233'scimo'
      FieldName = 'PAG_VALOR_ACRESCIMO'
      Origin = 'PAG_VALOR_ACRESCIMO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PAGAMENTO_BXVALOR_DOCUMENTO: TBCDField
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
    object fdqryLISTA_PAGAMENTO_BXVALOR_ABERTO: TBCDField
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
    object fdqryLISTA_PAGAMENTO_BXPAG_USUARIO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'PAG_USUARIO'
      Origin = 'PAG_USUARIO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PAGAMENTO_BXPAG_ABERTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_ABERTO'
      Origin = 'PAG_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_PAGAMENTO_BXPAG_SELECIONADO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Sel.'
      FieldName = 'PAG_SELECIONADO'
      Origin = 'PAG_SELECIONADO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_PAGAMENTO_BXPAG_PLANO_CONTAS: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_PLANO_CONTAS'
      Origin = 'PAG_PLANO_CONTAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PAGAMENTO_BXPAG_ID_ORIGEM: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo Origem'
      FieldName = 'PAG_ID_ORIGEM'
      Origin = 'PAG_ID_ORIGEM'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PAGAMENTO_BXFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PAGAMENTO_BXPLC_CODIGO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo Plano Contas'
      FieldName = 'PLC_CODIGO'
      Origin = 'PLC_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_PAGAMENTO_BXPLC_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Plano Contas'
      FieldName = 'PLC_DESCRICAO'
      Origin = 'PLC_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object fdqryLISTA_PEDIDO_VENDA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGerenciamento
    SQL.Strings = (
      'select '
      '    tb_pedido_venda.pev_empresa,'
      '    tb_pedido_venda.pev_id,'
      '    tb_pedido_venda.pev_natureza_operacao,'
      '    tb_pedido_venda.pev_dt_emissao,'
      '    tb_pedido_venda.pev_cliente,'
      '    tb_pedido_venda.pev_vendedor,'
      '    tb_pedido_venda.pev_observacao,'
      '    tb_pedido_venda.pev_dt_lancamento,'
      '    tb_pedido_venda.pev_dt_entrega,'
      '    tb_pedido_venda.pev_dt_faturamento,'
      '    tb_pedido_venda.pev_usuario,'
      '    tb_pedido_venda.pev_sub_total,'
      '    tb_pedido_venda.pev_valor_total,'
      '    tb_pedido_venda.pev_valor_desconto,'
      '    tb_pedido_venda.pev_valor_acrescimo,'
      '    tb_pedido_venda.pev_status,'
      '    tb_pedido_venda.pev_forma_pagamento,'
      '    tb_pedido_venda.pev_qtde_itens,'
      '    tb_pedido_venda.pev_valor_comissao,'
      '    tb_pedido_venda.pev_cod_ped_cliente,'
      '    tb_pedido_venda.pev_cod_ped_vendedor,'
      '    tb_pedido_venda.pev_nota_fiscal,'
      '    tb_pedido_venda.pev_conferente,'
      '    tb_pedido_venda.pev_pedido_tablet,'
      '    tb_pedido_venda.pev_embalador,'
      '    tb_pedido_venda.pev_caixa,'
      '    tb_pedido_venda.pev_carga,'
      '    tb_forma_pagto.fpg_descricao,'
      '    tb_vendedor.vdr_rsocial_nome,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_natureza_operacao.nop_descricao,'
      'tb_nota_fiscal.nf_numero'
      'from tb_pedido_venda'
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_pedido_venda.pev_cliente = tb_cl' +
        'iente.cli_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_empresa =' +
        ' tb_vendedor.vdr_empresa) and (tb_pedido_venda.pev_vendedor = tb' +
        '_vendedor.vdr_id)'
      
        '   left outer join tb_forma_pagto on (tb_pedido_venda.pev_empres' +
        'a = tb_forma_pagto.fpg_empresa) and (tb_pedido_venda.pev_forma_p' +
        'agamento = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_natureza_operacao on (tb_pedido_venda.pev_' +
        'empresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_venda' +
        '.pev_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_nota_fiscal on (tb_pedido_venda.pev_empres' +
        'a = tb_nota_fiscal.nf_empresa) and (tb_pedido_venda.pev_nota_fis' +
        'cal = tb_nota_fiscal.nf_id)'
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      '      ('
      
        '        ((tb_pedido_venda.pev_status in ('#39'A'#39', '#39'G'#39', '#39'B'#39')) and (tb' +
        '_pedido_venda.pev_dt_emissao between :dt_inicial and :dt_final))'
      '       or'
      
        '        ((tb_pedido_venda.pev_status = '#39'F'#39') and (tb_pedido_venda' +
        '.pev_dt_faturamento between :dt_inicial and :dt_final))'
      '       or'
      
        '        ((tb_pedido_venda.pev_status = '#39'C'#39') and (tb_pedido_venda' +
        '.pev_dt_cancelamento between :dt_inicial and :dt_final))'
      '      )'
      '   )'
      'order by tb_pedido_venda.pev_id desc')
    Left = 597
    Top = 285
    ParamData = <
      item
        Name = 'PEV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DT_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_PEDIDO_VENDAPEV_EMPRESA: TIntegerField
      FieldName = 'PEV_EMPRESA'
      Origin = 'PEV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PEV_STATUS'
      Origin = 'PEV_STATUS'
      Required = True
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_DT_EMISSAO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'PEV_DT_EMISSAO'
      Origin = 'PEV_DT_EMISSAO'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'PEV_VENDEDOR'
      Origin = 'PEV_VENDEDOR'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'PEV_OBSERVACAO'
      Origin = 'PEV_OBSERVACAO'
      Size = 2000
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'PEV_DT_LANCAMENTO'
      Origin = 'PEV_DT_LANCAMENTO'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'PEV_USUARIO'
      Origin = 'PEV_USUARIO'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'PEV_SUB_TOTAL'
      Origin = 'PEV_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'PEV_VALOR_DESCONTO'
      Origin = 'PEV_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Valor Acr'#233'scimo'
      FieldName = 'PEV_VALOR_ACRESCIMO'
      Origin = 'PEV_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_FORMA_PAGAMENTO: TIntegerField
      DisplayLabel = 'Forma Pagto'
      FieldName = 'PEV_FORMA_PAGAMENTO'
      Origin = 'PEV_FORMA_PAGAMENTO'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_QTDE_ITENS: TIntegerField
      DisplayLabel = 'Qtde Itens'
      FieldName = 'PEV_QTDE_ITENS'
      Origin = 'PEV_QTDE_ITENS'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_COMISSAO: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'PEV_VALOR_COMISSAO'
      Origin = 'PEV_VALOR_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_COD_PED_CLIENTE: TStringField
      DisplayLabel = 'C'#243'd. Pedido Cliente'
      FieldName = 'PEV_COD_PED_CLIENTE'
      Origin = 'PEV_COD_PED_CLIENTE'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_COD_PED_VENDEDOR: TStringField
      DisplayLabel = 'C'#243'd. Pedido Vendedor'
      FieldName = 'PEV_COD_PED_VENDEDOR'
      Origin = 'PEV_COD_PED_VENDEDOR'
    end
    object fdqryLISTA_PEDIDO_VENDAFPG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Forma Pagamento'
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDAVDR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome Vendedor'
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDACLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome do Cliente'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_NATUREZA_OPERACAO: TIntegerField
      DisplayLabel = 'Nat.Op'
      FieldName = 'PEV_NATUREZA_OPERACAO'
      Origin = 'PEV_NATUREZA_OPERACAO'
    end
    object fdqryLISTA_PEDIDO_VENDANOP_DESCRICAO: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Natureza Opera'#231#227'o'
      FieldName = 'NOP_DESCRICAO'
      Origin = 'NOP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_NOTA_FISCAL: TIntegerField
      DisplayLabel = 'Nota Fiscal'
      FieldName = 'PEV_NOTA_FISCAL'
      Origin = 'PEV_NOTA_FISCAL'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_CONFERENTE: TIntegerField
      FieldName = 'PEV_CONFERENTE'
      Origin = 'PEV_CONFERENTE'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_EMBALADOR: TIntegerField
      FieldName = 'PEV_EMBALADOR'
      Origin = 'PEV_EMBALADOR'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_PEDIDO_TABLET: TIntegerField
      DisplayLabel = 'Pedido Tablet'
      FieldName = 'PEV_PEDIDO_TABLET'
      Origin = 'PEV_PEDIDO_TABLET'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_DT_ENTREGA: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Entrega'
      FieldName = 'PEV_DT_ENTREGA'
      Origin = 'PEV_DT_ENTREGA'
    end
    object fdqryLISTA_PEDIDO_VENDANF_NUMERO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nr Nota Fiscal'
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_DT_FATURAMENTO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Faturamento'
      FieldName = 'PEV_DT_FATURAMENTO'
      Origin = 'PEV_DT_FATURAMENTO'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_CAIXA: TIntegerField
      DisplayLabel = 'Caixa'
      FieldName = 'PEV_CAIXA'
      Origin = 'PEV_CAIXA'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_CARGA: TIntegerField
      DisplayLabel = 'Carga'
      FieldName = 'PEV_CARGA'
      Origin = 'PEV_CARGA'
    end
  end
  object dsLISTA_PEDIDO_VENDA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PEDIDO_VENDA
    Left = 597
    Top = 334
  end
  object fdqryLISTA_MOVIMENTO_CAIXA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGerenciamento
    SQL.Strings = (
      'select '
      '    tb_movimento_caixa.mov_empresa,'
      '    tb_movimento_caixa.mov_id,'
      '    tb_movimento_caixa.mov_caixa,'
      '    tb_movimento_caixa.mov_debito_credito,'
      '    tb_movimento_caixa.mov_dt_emissao,'
      
        '    case tb_movimento_caixa.mov_debito_credito when '#39'C'#39' then tb_' +
        'movimento_caixa.mov_valor'
      
        '                                               when '#39'D'#39' then tb_' +
        'movimento_caixa.mov_valor * -1'
      '                                               end as mov_valor,'
      '    tb_movimento_caixa.mov_compensado,'
      '    tb_movimento_caixa.mov_fechamento,'
      '    tb_movimento_caixa.mov_dt_compensado,'
      '    tb_movimento_caixa.mov_dt_agendado,'
      '    tb_movimento_caixa.mov_usuario,'
      '    tb_movimento_caixa.mov_dt_lancamento,'
      '    tb_movimento_caixa.mov_historico,'
      '    tb_movimento_caixa.mov_observacao,'
      '    tb_movimento_caixa.mov_status,'
      '    tb_movimento_caixa.mov_plano_conta,'
      '    tb_movimento_caixa.mov_especie_moeda,'
      '    tb_movimento_caixa.mov_origem,'
      '    tb_movimento_caixa.mov_id_origem,'
      '    tb_plano_conta.plc_codigo,'
      '    tb_plano_conta.plc_descricao,'
      '    tb_caixa.cax_descricao,'
      '    tb_usuario.usu_nome,'
      '    case tb_movimento_caixa.mov_status when '#39'A'#39' then '#39'AGENDADO'#39
      
        '                                       when '#39'P'#39' then '#39'COMPENSADO' +
        #39
      '                                       when '#39'C'#39' then '#39'CANCELADO'#39
      '    end as mov_status_descricao,'
      
        '    case tb_movimento_caixa.mov_debito_credito when '#39'D'#39' then '#39'DE' +
        'BITO'#39
      
        '                                               when '#39'C'#39' then '#39'CR' +
        'EDITO'#39
      '    end as mov_tipo_descricao,'
      
        '    (coalesce(tb_bordero_recebimento.bdr_cliente, 0)) as rec_cli' +
        'ente,'
      '    (tb_cli_rec.cli_rsocial_nome) as rec_rsocial_nome,'
      
        '    (coalesce(tb_bordero_pagamento.bdp_fornecedor, 0)) as pag_fo' +
        'rnecedor,'
      '    (tb_for_pag.for_rsocial_nome) as pag_rsocial_nome'
      'from tb_movimento_caixa'
      
        '   left outer join tb_plano_conta on (tb_movimento_caixa.mov_emp' +
        'resa = tb_plano_conta.plc_empresa) and (tb_movimento_caixa.mov_p' +
        'lano_conta = tb_plano_conta.plc_id)'
      
        '   left outer join tb_caixa on (tb_movimento_caixa.mov_empresa =' +
        ' tb_caixa.cax_empresa) and (tb_movimento_caixa.mov_caixa = tb_ca' +
        'ixa.cax_id)'
      
        '   left outer join tb_usuario on (tb_movimento_caixa.mov_usuario' +
        ' = tb_usuario.usu_id)'
      ''
      
        '   left outer join tb_bordero_recebimento on (tb_movimento_caixa' +
        '.mov_empresa = tb_bordero_recebimento.bdr_empresa) and'
      
        '                                     (tb_movimento_caixa.mov_id_' +
        'origem = tb_bordero_recebimento.bdr_id) and'
      
        '                                     (tb_movimento_caixa.mov_ori' +
        'gem = '#39'BD.REC'#39')'
      ''
      
        '   left outer join tb_cliente tb_cli_rec on (tb_bordero_recebime' +
        'nto.bdr_empresa = tb_cli_rec.cli_empresa) and (tb_bordero_recebi' +
        'mento.bdr_cliente = tb_cli_rec.cli_id)'
      ''
      
        '   left outer join tb_bordero_pagamento on (tb_movimento_caixa.m' +
        'ov_empresa = tb_bordero_pagamento.bdp_empresa) and'
      
        '                                     (tb_movimento_caixa.mov_id_' +
        'origem = tb_bordero_pagamento.bdp_id) and'
      
        '                                     (tb_movimento_caixa.mov_ori' +
        'gem = '#39'BD.PAG'#39')'
      ''
      
        '   left outer join tb_fornecedor tb_for_pag on (tb_bordero_pagam' +
        'ento.bdp_empresa = tb_for_pag.for_empresa) and (tb_bordero_pagam' +
        'ento.bdp_fornecedor = tb_for_pag.for_id)'
      'where'
      '   ('
      '      (tb_movimento_caixa.mov_empresa = :mov_empresa)'
      '     and'
      '      ('
      
        '        ((tb_movimento_caixa.mov_status = '#39'P'#39') and (tb_movimento' +
        '_caixa.mov_dt_compensado between :dt_inicial and :dt_final))'
      '        or'
      
        '        ((tb_movimento_caixa.mov_status = '#39'A'#39') and (tb_movimento' +
        '_caixa.mov_dt_agendado between :dt_inicial and :dt_final))'
      '      ) '
      '   )'
      
        '   order by tb_caixa.cax_descricao, tb_movimento_caixa.mov_id de' +
        'sc')
    Left = 995
    Top = 182
    ParamData = <
      item
        Name = 'MOV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DT_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_EMPRESA: TIntegerField
      FieldName = 'MOV_EMPRESA'
      Origin = 'MOV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'MOV_ID'
      Origin = 'MOV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_CAIXA: TIntegerField
      DisplayLabel = 'Caixa'
      FieldName = 'MOV_CAIXA'
      Origin = 'MOV_CAIXA'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_DEBITO_CREDITO: TStringField
      DisplayLabel = 'Tipo Movimento'
      FieldName = 'MOV_DEBITO_CREDITO'
      Origin = 'MOV_DEBITO_CREDITO'
      Size = 1
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'MOV_DT_EMISSAO'
      Origin = 'MOV_DT_EMISSAO'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'MOV_VALOR'
      Origin = 'MOV_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_COMPENSADO: TStringField
      DisplayLabel = 'Compensado'
      FieldName = 'MOV_COMPENSADO'
      Origin = 'MOV_COMPENSADO'
      Size = 1
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_DT_COMPENSADO: TDateField
      DisplayLabel = 'Dt. Compensa'#231#227'o'
      FieldName = 'MOV_DT_COMPENSADO'
      Origin = 'MOV_DT_COMPENSADO'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_DT_AGENDADO: TDateField
      DisplayLabel = 'Dt. Agendamento'
      FieldName = 'MOV_DT_AGENDADO'
      Origin = 'MOV_DT_AGENDADO'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'MOV_USUARIO'
      Origin = 'MOV_USUARIO'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data hora lan'#231'amento'
      FieldName = 'MOV_DT_LANCAMENTO'
      Origin = 'MOV_DT_LANCAMENTO'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_HISTORICO: TStringField
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'MOV_HISTORICO'
      Origin = 'MOV_HISTORICO'
      Size = 100
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'MOV_OBSERVACAO'
      Origin = 'MOV_OBSERVACAO'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'MOV_STATUS'
      Origin = 'MOV_STATUS'
      Size = 1
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_PLANO_CONTA: TIntegerField
      DisplayLabel = 'Plano de Contas'
      FieldName = 'MOV_PLANO_CONTA'
      Origin = 'MOV_PLANO_CONTA'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAPLC_CODIGO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Plano de Contas'
      FieldName = 'PLC_CODIGO'
      Origin = 'PLC_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_MOVIMENTO_CAIXAPLC_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Plano de Contas'
      FieldName = 'PLC_DESCRICAO'
      Origin = 'PLC_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_MOVIMENTO_CAIXACAX_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Caixa'
      FieldName = 'CAX_DESCRICAO'
      Origin = 'CAX_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_MOVIMENTO_CAIXAUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_ESPECIE_MOEDA: TStringField
      Alignment = taCenter
      DisplayLabel = 'Esp'#233'cie Moeda'
      FieldName = 'MOV_ESPECIE_MOEDA'
      Origin = 'MOV_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'MOV_ORIGEM'
      Origin = 'MOV_ORIGEM'
      Size = 30
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_ID_ORIGEM: TIntegerField
      DisplayLabel = 'C'#243'd. Origem'
      FieldName = 'MOV_ID_ORIGEM'
      Origin = 'MOV_ID_ORIGEM'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_FECHAMENTO: TIntegerField
      DisplayLabel = 'Fechamento'
      FieldName = 'MOV_FECHAMENTO'
      Origin = 'MOV_FECHAMENTO'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_STATUS_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'MOV_STATUS_DESCRICAO'
      Origin = 'MOV_STATUS_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 10
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_TIPO_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'MOV_TIPO_DESCRICAO'
      Origin = 'MOV_TIPO_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 7
    end
    object fdqryLISTA_MOVIMENTO_CAIXAREC_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_MOVIMENTO_CAIXAREC_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_MOVIMENTO_CAIXAPAG_FORNECEDOR: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_FORNECEDOR'
      Origin = 'PAG_FORNECEDOR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_MOVIMENTO_CAIXAPAG_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PAG_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_MOVIMENTO_CAIXA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_MOVIMENTO_CAIXA
    Left = 995
    Top = 234
  end
  object fdqryLISTA_CAIXA: TFDQuery
    Active = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGerenciamento
    SQL.Strings = (
      'select '
      '    tb_caixa.cax_empresa,'
      '    tb_caixa.cax_id,'
      '    tb_caixa.cax_descricao,'
      '    tb_caixa.cax_status,'
      '    tb_caixa.cax_tipo,'
      '    tb_caixa.cax_usuario,'
      '    tb_usuario.usu_nome,'
      
        '    (select coalesce(valor_saldo, 0) from sp_saldo_caixa(tb_caix' +
        'a.cax_empresa, tb_caixa.cax_id, current_date)) as VALOR_SALDO'
      'from tb_caixa'
      
        '   left outer join tb_usuario on (tb_caixa.cax_usuario = tb_usua' +
        'rio.usu_id)'
      'where '
      '   ('
      '      (tb_caixa.cax_empresa = :mov_empresa)'
      '   )'
      'order by tb_caixa.cax_descricao')
    Left = 995
    Top = 71
    ParamData = <
      item
        Name = 'MOV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_CAIXACAX_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'CAX_EMPRESA'
      Origin = 'CAX_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
    object fdqryLISTA_CAIXACAX_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CAX_ID'
      Origin = 'CAX_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CAIXACAX_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Conta'
      FieldName = 'CAX_DESCRICAO'
      Origin = 'CAX_DESCRICAO'
      Size = 50
    end
    object fdqryLISTA_CAIXACAX_STATUS: TStringField
      Alignment = taCenter
      DisplayLabel = 'Status'
      FieldName = 'CAX_STATUS'
      Origin = 'CAX_STATUS'
      Size = 1
    end
    object fdqryLISTA_CAIXACAX_TIPO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Tipo'
      FieldName = 'CAX_TIPO'
      Origin = 'CAX_TIPO'
      Size = 1
    end
    object fdqryLISTA_CAIXACAX_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'CAX_USUARIO'
      Origin = 'CAX_USUARIO'
    end
    object fdqryLISTA_CAIXAUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_CAIXAVALOR_SALDO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Saldo Caixa'
      FieldName = 'VALOR_SALDO'
      Origin = 'VALOR_SALDO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_CAIXA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CAIXA
    Left = 995
    Top = 127
  end
  object fdqryVALOR_PEDIDO_VENDA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGerenciamento
    SQL.Strings = (
      'select '
      '    coalesce(count(tb_pedido_venda.pev_id) ,0) as qtde_pedido,'
      
        '    coalesce(sum(coalesce(tb_pedido_venda.pev_valor_total, 0)), ' +
        '0) as pev_valor_total,'
      
        '    coalesce(sum(coalesce(tb_pedido_venda.pev_sub_total, 0)), 0)' +
        ' as pev_sub_total,'
      
        '    coalesce(sum(coalesce(tb_pedido_venda.pev_sub_total - tb_ped' +
        'ido_venda.pev_valor_total, 0)), 0) as pev_valor_desconto,'
      
        '    coalesce(sum(coalesce(tb_pedido_venda.pev_valor_comissao, 0)' +
        '), 0) as pev_valor_comissao'
      'from tb_pedido_venda'
      
        '  left outer join tb_natureza_operacao on (tb_pedido_venda.pev_e' +
        'mpresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_venda.' +
        'pev_natureza_operacao = tb_natureza_operacao.nop_id)'
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :empresa)'
      '   and'
      '      ('
      
        '        ( (:Status = '#39'A'#39') and (tb_pedido_venda.pev_status in ('#39'A' +
        #39', '#39'G'#39')) and (tb_pedido_venda.pev_dt_emissao between :dt_inicio ' +
        'and :dt_final) )'
      '       or'
      
        '        ( (:Status = '#39'F'#39') and (tb_pedido_venda.pev_status = '#39'F'#39')' +
        ' and (tb_pedido_venda.pev_dt_faturamento between :dt_inicio and ' +
        ':dt_final) and (tb_natureza_operacao.nop_gera_financeiro = '#39'S'#39') ' +
        ')'
      '       or'
      
        '        ( (:Status = '#39'N'#39') and (tb_pedido_venda.pev_status = '#39'F'#39')' +
        ' and (tb_pedido_venda.pev_dt_faturamento between :dt_inicio and ' +
        ':dt_final) and (tb_natureza_operacao.nop_gera_financeiro = '#39'N'#39') ' +
        ')'
      '       or'
      
        '        ( (:Status = '#39'C'#39') and (tb_pedido_venda.pev_status = '#39'C'#39')' +
        ' and (tb_pedido_venda.pev_dt_cancelamento between :dt_inicio and' +
        ' :dt_final) )'
      '       or'
      
        '        ( (:Status = '#39'B'#39') and (tb_pedido_venda.pev_status = '#39'B'#39')' +
        ' and (tb_pedido_venda.pev_dt_emissao between :dt_inicio and :dt_' +
        'final) )'
      '      )'
      '   )')
    Left = 597
    Top = 71
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'STATUS'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
      end
      item
        Name = 'DT_INICIO'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DT_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryVALOR_PEDIDO_VENDAQTDE_PEDIDO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'QTDE_PEDIDO'
      Origin = 'QTDE_PEDIDO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryVALOR_PEDIDO_VENDAPEV_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryVALOR_PEDIDO_VENDAPEV_VALOR_DESCONTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_VALOR_DESCONTO'
      Origin = 'PEV_VALOR_DESCONTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryVALOR_PEDIDO_VENDAPEV_VALOR_COMISSAO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_VALOR_COMISSAO'
      Origin = 'PEV_VALOR_COMISSAO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryVALOR_PEDIDO_VENDAPEV_SUB_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_SUB_TOTAL'
      Origin = 'PEV_SUB_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryVALOR_DEVOLUCAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGerenciamento
    SQL.Strings = (
      'select '
      '   coalesce(count(tb_devolucao.dev_id), 0) as qtde,'
      
        '   coalesce(sum(coalesce(tb_devolucao.dev_total_devolucao, 0)), ' +
        '0) as dev_total_devolucao'
      'from tb_devolucao'
      'where '
      '   ('
      '      (tb_devolucao.dev_empresa = :empresa)'
      '   and '
      
        '      (tb_devolucao.dev_dt_emissao between :dt_inicial and :dt_f' +
        'inal)'
      '   and '
      '      (tb_devolucao.dev_status <> '#39'C'#39')'
      '   )')
    Left = 597
    Top = 127
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DT_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryVALOR_DEVOLUCAODEV_TOTAL_DEVOLUCAO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'DEV_TOTAL_DEVOLUCAO'
      Origin = 'DEV_TOTAL_DEVOLUCAO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryVALOR_DEVOLUCAOQTDE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'QTDE'
      Origin = 'QTDE'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqryLISTA_MOVIMENTO_CONTA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGerenciamento
    SQL.Strings = (
      'select '
      '    tb_movimento_conta.mov_empresa,'
      '    tb_movimento_conta.mov_id,'
      '    tb_movimento_conta.mov_conta_debito,'
      '    tb_movimento_conta.mov_conta_credito,'
      '    tb_movimento_conta.mov_dt_emissao,'
      '    tb_movimento_conta.mov_valor,'
      '    tb_movimento_conta.mov_compensado,'
      '    tb_movimento_conta.mov_dt_compensado,'
      '    tb_movimento_conta.mov_dt_agendado,'
      '    tb_movimento_conta.mov_usuario,'
      '    tb_movimento_conta.mov_dt_lancamento,'
      '    tb_movimento_conta.mov_historico,'
      '    tb_movimento_conta.mov_observacao,'
      '    tb_movimento_conta.mov_status,'
      '    tb_movimento_conta.mov_origem,'
      '    tb_movimento_conta.mov_id_origem,'
      '    tb_usuario.usu_nome,'
      '    tb_plano_conta_debito.plc_codigo as plc_codigo_db,'
      '    tb_plano_conta_debito.plc_descricao as plc_descricao_db,'
      '    tb_plano_conta_credito.plc_codigo as plc_codigo_cr,'
      '    tb_plano_conta_credito.plc_descricao as plc_descricao_cr'
      'from tb_movimento_conta'
      
        '   left outer join tb_usuario on (tb_movimento_conta.mov_usuario' +
        ' = tb_usuario.usu_id)'
      
        '   left outer join tb_plano_conta tb_plano_conta_debito on (tb_m' +
        'ovimento_conta.mov_empresa = tb_plano_conta_debito.plc_empresa) ' +
        'and (tb_movimento_conta.mov_conta_debito = tb_plano_conta_debito' +
        '.plc_id)'
      
        '   left outer join tb_plano_conta tb_plano_conta_credito on (tb_' +
        'movimento_conta.mov_empresa = tb_plano_conta_credito.plc_empresa' +
        ') and (tb_movimento_conta.mov_conta_credito = tb_plano_conta_cre' +
        'dito.plc_id)'
      'where'
      '   ('
      '      (tb_movimento_conta.mov_empresa = :mov_empresa)'
      '     and'
      '      (tb_movimento_conta.mov_dt_emissao = :mov_dt_emissao)'
      '   )'
      '   order by tb_movimento_conta.mov_id desc')
    Left = 1175
    Top = 71
    ParamData = <
      item
        Name = 'MOV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MOV_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_MOVIMENTO_CONTAMOV_EMPRESA: TIntegerField
      FieldName = 'MOV_EMPRESA'
      Origin = 'MOV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'MOV_ID'
      Origin = 'MOV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'MOV_DT_EMISSAO'
      Origin = 'MOV_DT_EMISSAO'
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'MOV_VALOR'
      Origin = 'MOV_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_COMPENSADO: TStringField
      DisplayLabel = 'Compensado'
      FieldName = 'MOV_COMPENSADO'
      Origin = 'MOV_COMPENSADO'
      Size = 1
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_DT_COMPENSADO: TDateField
      DisplayLabel = 'Dt. Compensa'#231#227'o'
      FieldName = 'MOV_DT_COMPENSADO'
      Origin = 'MOV_DT_COMPENSADO'
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_DT_AGENDADO: TDateField
      DisplayLabel = 'Dt. Agendamento'
      FieldName = 'MOV_DT_AGENDADO'
      Origin = 'MOV_DT_AGENDADO'
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'MOV_USUARIO'
      Origin = 'MOV_USUARIO'
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data hora lan'#231'amento'
      FieldName = 'MOV_DT_LANCAMENTO'
      Origin = 'MOV_DT_LANCAMENTO'
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_HISTORICO: TStringField
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'MOV_HISTORICO'
      Origin = 'MOV_HISTORICO'
      Size = 100
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'MOV_OBSERVACAO'
      Origin = 'MOV_OBSERVACAO'
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'MOV_STATUS'
      Origin = 'MOV_STATUS'
      Size = 1
    end
    object fdqryLISTA_MOVIMENTO_CONTAUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'MOV_ORIGEM'
      Origin = 'MOV_ORIGEM'
      Size = 30
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_ID_ORIGEM: TIntegerField
      DisplayLabel = 'C'#243'd. Origem'
      FieldName = 'MOV_ID_ORIGEM'
      Origin = 'MOV_ID_ORIGEM'
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_CONTA_DEBITO: TIntegerField
      DisplayLabel = 'Conta D'#233'bito'
      FieldName = 'MOV_CONTA_DEBITO'
      Origin = 'MOV_CONTA_DEBITO'
    end
    object fdqryLISTA_MOVIMENTO_CONTAMOV_CONTA_CREDITO: TIntegerField
      DisplayLabel = 'Conta Cr'#233'dito'
      FieldName = 'MOV_CONTA_CREDITO'
      Origin = 'MOV_CONTA_CREDITO'
    end
    object fdqryLISTA_MOVIMENTO_CONTAPLC_CODIGO_DB: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'd. Conta D'#233'bito'
      FieldName = 'PLC_CODIGO_DB'
      Origin = 'PLC_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_MOVIMENTO_CONTAPLC_DESCRICAO_DB: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Conta D'#233'bito'
      FieldName = 'PLC_DESCRICAO_DB'
      Origin = 'PLC_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_MOVIMENTO_CONTAPLC_CODIGO_CR: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'd. Conta Cr'#233'dito'
      FieldName = 'PLC_CODIGO_CR'
      Origin = 'PLC_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_MOVIMENTO_CONTAPLC_DESCRICAO_CR: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Conta Cr'#233'dito'
      FieldName = 'PLC_DESCRICAO_CR'
      Origin = 'PLC_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsLISTA_MOVIMENTO_CONTA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_MOVIMENTO_CONTA
    Left = 1175
    Top = 127
  end
  object fdqryLISTA_PLANO_CONTAS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGerenciamento
    FetchOptions.AssignedValues = [evRowsetSize]
    FetchOptions.RowsetSize = 10
    SQL.Strings = (
      'select'
      '       sp_plano_contas.conta_id,'
      '       sp_plano_contas.conta_codigo,'
      '       sp_plano_contas.conta_desc,'
      '       sp_plano_contas.conta_pai, '
      '       sp_plano_contas.conta_tipo, '
      '       sp_plano_contas.saldo_ant,'
      '       sp_plano_contas.debito,'
      '       sp_plano_contas.credito,'
      '       sp_plano_contas.saldo_periodo'
      'from sp_plano_contas(:empresa, :dt_inicial, :dt_final)')
    Left = 421
    Top = 386
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DT_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_PLANO_CONTASCONTA_ID: TIntegerField
      DisplayLabel = 'Id.'
      FieldName = 'CONTA_ID'
      Origin = 'CONTA_ID'
    end
    object fdqryLISTA_PLANO_CONTASCONTA_CODIGO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CONTA_CODIGO'
      Origin = 'CONTA_CODIGO'
      Size = 30
    end
    object fdqryLISTA_PLANO_CONTASCONTA_DESC: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CONTA_DESC'
      Origin = 'CONTA_DESC'
      Size = 80
    end
    object fdqryLISTA_PLANO_CONTASSALDO_ANT: TBCDField
      DisplayLabel = 'Saldo Anterior'
      FieldName = 'SALDO_ANT'
      Origin = 'SALDO_ANT'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PLANO_CONTASDEBITO: TBCDField
      DisplayLabel = 'D'#233'bito'
      FieldName = 'DEBITO'
      Origin = 'DEBITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PLANO_CONTASCREDITO: TBCDField
      DisplayLabel = 'Cr'#233'dito'
      FieldName = 'CREDITO'
      Origin = 'CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PLANO_CONTASSALDO_PERIODO: TBCDField
      DisplayLabel = 'Saldo Per'#237'odo'
      FieldName = 'SALDO_PERIODO'
      Origin = 'SALDO_PERIODO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PLANO_CONTASCONTA_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'CONTA_TIPO'
      Origin = 'CONTA_TIPO'
      Size = 1
    end
    object fdqryLISTA_PLANO_CONTASCONTA_PAI: TStringField
      DisplayLabel = 'Pai'
      FieldName = 'CONTA_PAI'
      Origin = 'CONTA_PAI'
      Size = 30
    end
  end
  object dsLISTA_PLANO_CONTAS: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PLANO_CONTAS
    Left = 421
    Top = 434
  end
  object fdqryANALISE_VENDEDOR: TFDQuery
    OnCalcFields = fdqryANALISE_VENDEDORCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGerenciamento
    SQL.Strings = (
      'select tb_vendedor.vdr_id,'
      '       tb_vendedor.vdr_fantasia_apelido,'
      '       (select'
      '            coalesce(count(ClientesAtivos.cli_id), 0)'
      '        from tb_cliente as ClientesAtivos'
      '        where '
      '           ('
      '              (ClientesAtivos.cli_empresa = :empresa)'
      '           and'
      '              (ClientesAtivos.cli_status = '#39'A'#39')'
      '           and '
      '              (ClientesAtivos.cli_vendedor = tb_vendedor.vdr_id)'
      '           )'
      '       ) as Clientes_Ativos,'
      
        '       (select coalesce(count(distinct tb_pedido_venda.pev_clien' +
        'te), 0)'
      '           from tb_pedido_venda'
      '        where'
      '           ('
      '                (tb_pedido_venda.pev_empresa = :empresa)'
      '            and'
      '                (tb_pedido_venda.pev_status <> '#39'C'#39')'
      '            and'
      
        '                (tb_pedido_venda.pev_vendedor = tb_vendedor.vdr_' +
        'id)'
      '            and'
      
        '                (tb_pedido_venda.pev_dt_emissao between :dt_inic' +
        'ial and :dt_final)'
      '            )'
      '        )as Clientes_Atendidos,'
      
        '        (select coalesce(sum(tb_pedido_venda.pev_valor_total), 0' +
        ')'
      '           from tb_pedido_venda'
      '        where'
      '           ('
      '                (tb_pedido_venda.pev_empresa = :empresa)'
      '            and'
      '                (tb_pedido_venda.pev_status <> '#39'C'#39')'
      '            and'
      
        '                (tb_pedido_venda.pev_vendedor = tb_vendedor.vdr_' +
        'id)'
      '            and'
      
        '                (tb_pedido_venda.pev_dt_emissao between :dt_inic' +
        'ial and :dt_final)'
      '            )'
      '        )as Valor_Vendido,'
      
        '        (select coalesce(sum(tb_devolucao.dev_total_devolucao), ' +
        '0)'
      '           from tb_devolucao'
      '        where'
      '           ('
      '                (tb_devolucao.dev_empresa = :empresa)'
      '            and'
      '                (tb_devolucao.dev_status <> '#39'C'#39')'
      '            and'
      '                (tb_devolucao.dev_vendedor = tb_vendedor.vdr_id)'
      '            and'
      
        '                (tb_devolucao.dev_dt_emissao between :dt_inicial' +
        ' and :dt_final)'
      '            )'
      '        )as Valor_Devolvido,'
      
        '        (select coalesce(sum(coalesce(tb_pedido_venda.pev_saldo_' +
        'flex, 0)), 0)'
      '           from tb_pedido_venda'
      '        where'
      '           ('
      '                (tb_pedido_venda.pev_empresa = :empresa)'
      '            and'
      '                (tb_pedido_venda.pev_status <> '#39'C'#39')'
      '            and'
      
        '                (tb_pedido_venda.pev_vendedor = tb_vendedor.vdr_' +
        'id)'
      '            and'
      
        '                (tb_pedido_venda.pev_dt_emissao between :dt_inic' +
        'ial and :dt_final)'
      '            )'
      '        )as Saldo_Flex'
      ''
      'from tb_vendedor'
      'where'
      '(tb_vendedor.vdr_empresa = :empresa)'
      'and'
      '(tb_vendedor.vdr_status = '#39'A'#39')'
      'order by tb_vendedor.vdr_fantasia_apelido')
    Left = 1175
    Top = 182
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DT_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryANALISE_VENDEDORVDR_ID: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'VDR_ID'
      Origin = 'VDR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryANALISE_VENDEDORVDR_FANTASIA_APELIDO: TStringField
      DisplayLabel = 'Nome Vendedor'
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryANALISE_VENDEDORCLIENTES_ATIVOS: TIntegerField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Clientes Ativos'
      FieldName = 'CLIENTES_ATIVOS'
      Origin = 'CLIENTES_ATIVOS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryANALISE_VENDEDORCLIENTES_ATENDIDOS: TIntegerField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Clientes Atendidos'
      FieldName = 'CLIENTES_ATENDIDOS'
      Origin = 'CLIENTES_ATENDIDOS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryANALISE_VENDEDORVALOR_VENDIDO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Total Pedidos'
      FieldName = 'VALOR_VENDIDO'
      Origin = 'VALOR_VENDIDO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryANALISE_VENDEDORVALOR_DEVOLVIDO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Total Devolvido'
      FieldName = 'VALOR_DEVOLVIDO'
      Origin = 'VALOR_DEVOLVIDO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryANALISE_VENDEDORSALDO_FLEX: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Saldo Flex'
      FieldName = 'SALDO_FLEX'
      Origin = 'SALDO_FLEX'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryANALISE_VENDEDORFC_RESUMO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Resumo'
      FieldKind = fkInternalCalc
      FieldName = 'FC_RESUMO'
    end
    object fdqryANALISE_VENDEDORFC_ATENDIMENTO: TCurrencyField
      DisplayLabel = 'Atendimento(%)'
      FieldKind = fkInternalCalc
      FieldName = 'FC_ATENDIMENTO'
      DisplayFormat = ',0.00 %'
      EditFormat = ',0.00'
    end
    object fdqryANALISE_VENDEDORFC_TOTAL: TCurrencyField
      DisplayLabel = 'Saldo Pedido'
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
  end
  object fdqryANALISE_VENDEDOR_CIDADE: TFDQuery
    OnCalcFields = fdqryANALISE_VENDEDOR_CIDADECalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGerenciamento
    SQL.Strings = (
      'select'
      '    tb_pedido_venda.pev_vendedor,'
      '    tb_cidade.cid_id,'
      '    tb_cidade.cid_nome,'
      
        '    coalesce(count(distinct tb_pedido_venda.pev_cliente), 0) as ' +
        'clientes_atendidos,'
      '    (select'
      '            coalesce(count(ClientesAtivos.cli_id), 0)'
      '        from tb_cliente as ClientesAtivos'
      '        where '
      '           ('
      '              (ClientesAtivos.cli_empresa = :empresa)'
      '           and'
      '              (ClientesAtivos.cli_status = '#39'A'#39')'
      '           and'
      
        '              (ClientesAtivos.cli_vendedor = tb_pedido_venda.pev' +
        '_vendedor)'
      '           and'
      '              (ClientesAtivos.cli_cidade = tb_cidade.cid_id)'
      '           )'
      '       ) as Clientes_Ativos,'
      ''
      
        '    coalesce(sum(coalesce(tb_pedido_venda.pev_valor_total, 0)), ' +
        '0) as valor_total,'
      '    (select coalesce(sum(tb_devolucao.dev_total_devolucao), 0)'
      '       from tb_devolucao'
      
        '       left outer join tb_cliente on (tb_devolucao.dev_empresa =' +
        ' tb_cliente.cli_empresa) and (tb_devolucao.dev_cliente = tb_clie' +
        'nte.cli_id)'
      '    where'
      '       ('
      '            (tb_devolucao.dev_empresa = :empresa)'
      '        and'
      '            (tb_devolucao.dev_status <> '#39'C'#39')'
      '        and'
      
        '            (tb_devolucao.dev_vendedor = tb_pedido_venda.pev_ven' +
        'dedor)'
      '        and'
      '            (tb_cliente.cli_cidade = tb_cidade.cid_id)'
      '        and'
      
        '            (tb_devolucao.dev_dt_emissao between :dt_inicial and' +
        ' :dt_final)'
      '        ))as Valor_Devolvido,'
      ''
      '    tb_vendedor.vdr_fantasia_apelido'
      'from tb_pedido_venda'
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_pedido_venda.pev_cliente = tb_cl' +
        'iente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_empresa =' +
        ' tb_vendedor.vdr_empresa) and (tb_pedido_venda.pev_vendedor = tb' +
        '_vendedor.vdr_id)'
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :empresa)'
      '   and '
      '      (tb_pedido_venda.pev_status <> '#39'C'#39')'
      '   and '
      
        '      (tb_pedido_venda.pev_dt_emissao between :dt_inicial and :d' +
        't_final)'
      '   )'
      '   group by tb_pedido_venda.pev_vendedor,'
      '            tb_vendedor.vdr_fantasia_apelido,'
      '    tb_cidade.cid_id,'
      '    tb_cidade.cid_nome'
      '   order by tb_vendedor.vdr_fantasia_apelido,'
      '            tb_pedido_venda.pev_vendedor,'
      '            tb_cidade.cid_nome')
    Left = 1175
    Top = 285
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DT_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryANALISE_VENDEDOR_CIDADEPEV_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'PEV_VENDEDOR'
      Origin = 'PEV_VENDEDOR'
    end
    object fdqryANALISE_VENDEDOR_CIDADECID_ID: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade'
      FieldName = 'CID_ID'
      Origin = 'CID_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryANALISE_VENDEDOR_CIDADECID_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Cidade'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryANALISE_VENDEDOR_CIDADECLIENTES_ATENDIDOS: TIntegerField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Clientes Atendidos'
      FieldName = 'CLIENTES_ATENDIDOS'
      Origin = 'CLIENTES_ATENDIDOS'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryANALISE_VENDEDOR_CIDADECLIENTES_ATIVOS: TIntegerField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Clientes Ativos'
      FieldName = 'CLIENTES_ATIVOS'
      Origin = 'CLIENTES_ATIVOS'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryANALISE_VENDEDOR_CIDADEVALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Total Pedidos'
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryANALISE_VENDEDOR_CIDADEFC_RESUMO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Resumo'
      FieldKind = fkInternalCalc
      FieldName = 'FC_RESUMO'
    end
    object fdqryANALISE_VENDEDOR_CIDADEFC_ATENDIMENTO: TCurrencyField
      DisplayLabel = 'Atendimento(%)'
      FieldKind = fkInternalCalc
      FieldName = 'FC_ATENDIMENTO'
      DisplayFormat = ',0.00 %'
      EditFormat = ',0.00'
    end
    object fdqryANALISE_VENDEDOR_CIDADEVALOR_DEVOLVIDO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Total Devolvido'
      FieldName = 'VALOR_DEVOLVIDO'
      Origin = 'VALOR_DEVOLVIDO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryANALISE_VENDEDOR_CIDADEVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryANALISE_VENDEDOR_CIDADEFC_TOTAL: TCurrencyField
      DisplayLabel = 'Saldo Pedido'
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
  end
  object dsANALISE_VENDEDOR: TDataSource
    AutoEdit = False
    DataSet = fdqryANALISE_VENDEDOR
    Left = 1175
    Top = 234
  end
  object dsANALISE_VENDEDOR_CIDADE: TDataSource
    AutoEdit = False
    DataSet = fdqryANALISE_VENDEDOR_CIDADE
    Left = 1175
    Top = 334
  end
  object fdqryCOMPARATIVO_MENSAL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGerenciamento
    SQL.Strings = (
      'select tb_vendedor.vdr_id,'
      '       tb_vendedor.vdr_fantasia_apelido,'
      '       ((select'
      '            coalesce(sum(tb_pedido_venda.pev_valor_total), 0)'
      '        from tb_pedido_venda'
      '        where'
      '           ('
      '              (tb_pedido_venda.pev_empresa = :empresa)'
      '           and '
      '              (tb_pedido_venda.pev_status = '#39'F'#39')'
      '           and'
      
        '              (tb_pedido_venda.pev_vendedor = tb_vendedor.vdr_id' +
        ')'
      '           and '
      
        '              (extract(month from tb_pedido_venda.pev_dt_faturam' +
        'ento) = extract(month from cast(:dt_base as Date)))'
      '           )) -'
      '           (select'
      '            coalesce(sum(tb_devolucao.dev_total_devolucao), 0)'
      '        from tb_devolucao'
      '        where'
      '           ('
      '              (tb_devolucao.dev_empresa = :empresa)'
      '           and '
      '              (tb_devolucao.dev_status <> '#39'C'#39')'
      '           and'
      '              (tb_devolucao.dev_vendedor = tb_vendedor.vdr_id)'
      '           and '
      
        '              (extract(month from tb_devolucao.dev_dt_emissao) =' +
        ' extract(month from cast(:dt_base as Date)))'
      '           ))) as valor_mes_1,'
      '        ((select'
      '            coalesce(sum(tb_pedido_venda.pev_valor_total), 0)'
      '        from tb_pedido_venda'
      '        where'
      '           ('
      '              (tb_pedido_venda.pev_empresa = :empresa)'
      '           and '
      '              (tb_pedido_venda.pev_status = '#39'F'#39')'
      '           and'
      
        '              (tb_pedido_venda.pev_vendedor = tb_vendedor.vdr_id' +
        ')'
      '           and '
      
        '              (extract(month from tb_pedido_venda.pev_dt_faturam' +
        'ento) = extract(month from (dateadd(-1 month to cast(:dt_base as' +
        ' Date)))))'
      '           )) -'
      '           (select'
      '            coalesce(sum(tb_devolucao.dev_total_devolucao), 0)'
      '        from tb_devolucao'
      '        where'
      '           ('
      '              (tb_devolucao.dev_empresa = :empresa)'
      '           and '
      '              (tb_devolucao.dev_status <> '#39'C'#39')'
      '           and'
      '              (tb_devolucao.dev_vendedor = tb_vendedor.vdr_id)'
      '           and '
      
        '              (extract(month from tb_devolucao.dev_dt_emissao) =' +
        ' extract(month from (dateadd(-1 month to cast(:dt_base as Date))' +
        ')))'
      '           ))) as valor_mes_2,'
      ''
      '        ((select'
      '            coalesce(sum(tb_pedido_venda.pev_valor_total), 0)'
      '        from tb_pedido_venda'
      '        where'
      '           ('
      '              (tb_pedido_venda.pev_empresa = :empresa)'
      '           and '
      '              (tb_pedido_venda.pev_status = '#39'F'#39')'
      '           and'
      
        '              (tb_pedido_venda.pev_vendedor = tb_vendedor.vdr_id' +
        ')'
      '           and '
      
        '              (extract(month from tb_pedido_venda.pev_dt_faturam' +
        'ento) = extract(month from (dateadd(-2 month to cast(:dt_base as' +
        ' Date)))))'
      '           )) -'
      '           (select'
      '            coalesce(sum(tb_devolucao.dev_total_devolucao), 0)'
      '        from tb_devolucao'
      '        where'
      '           ('
      '              (tb_devolucao.dev_empresa = :empresa)'
      '           and '
      '              (tb_devolucao.dev_status <> '#39'C'#39')'
      '           and'
      '              (tb_devolucao.dev_vendedor = tb_vendedor.vdr_id)'
      '           and '
      
        '              (extract(month from tb_devolucao.dev_dt_emissao) =' +
        ' extract(month from (dateadd(-2 month to cast(:dt_base as Date))' +
        ')))'
      '           ))) as valor_mes_3,'
      '    '
      '        ((select'
      '            coalesce(sum(tb_pedido_venda.pev_valor_total), 0)'
      '        from tb_pedido_venda'
      '        where'
      '           ('
      '              (tb_pedido_venda.pev_empresa = :empresa)'
      '           and '
      '              (tb_pedido_venda.pev_status = '#39'F'#39')'
      '           and'
      
        '              (tb_pedido_venda.pev_vendedor = tb_vendedor.vdr_id' +
        ')'
      '           and '
      
        '              (extract(month from tb_pedido_venda.pev_dt_faturam' +
        'ento) = extract(month from (dateadd(-3 month to cast(:dt_base as' +
        ' Date)))))'
      '           )) -'
      '           (select'
      '            coalesce(sum(tb_devolucao.dev_total_devolucao), 0)'
      '        from tb_devolucao'
      '        where'
      '           ('
      '              (tb_devolucao.dev_empresa = :empresa)'
      '           and '
      '              (tb_devolucao.dev_status <> '#39'C'#39')'
      '           and'
      '              (tb_devolucao.dev_vendedor = tb_vendedor.vdr_id)'
      '           and '
      
        '              (extract(month from tb_devolucao.dev_dt_emissao) =' +
        ' extract(month from (dateadd(-3 month to cast(:dt_base as Date))' +
        ')))'
      '           ))) as valor_mes_4,'
      '    '
      '        ((select'
      '            coalesce(sum(tb_pedido_venda.pev_valor_total), 0)'
      '        from tb_pedido_venda'
      '        where'
      '           ('
      '              (tb_pedido_venda.pev_empresa = :empresa)'
      '           and '
      '              (tb_pedido_venda.pev_status = '#39'F'#39')'
      '           and'
      
        '              (tb_pedido_venda.pev_vendedor = tb_vendedor.vdr_id' +
        ')'
      '           and '
      
        '              (extract(month from tb_pedido_venda.pev_dt_faturam' +
        'ento) = extract(month from (dateadd(-4 month to cast(:dt_base as' +
        ' Date)))))'
      '           )) -'
      '           (select'
      '            coalesce(sum(tb_devolucao.dev_total_devolucao), 0)'
      '        from tb_devolucao'
      '        where'
      '           ('
      '              (tb_devolucao.dev_empresa = :empresa)'
      '           and '
      '              (tb_devolucao.dev_status <> '#39'C'#39')'
      '           and'
      '              (tb_devolucao.dev_vendedor = tb_vendedor.vdr_id)'
      '           and '
      
        '              (extract(month from tb_devolucao.dev_dt_emissao) =' +
        ' extract(month from (dateadd(-4 month to cast(:dt_base as Date))' +
        ')))'
      '           ))) as valor_mes_5'
      'from tb_vendedor'
      'where'
      '  (tb_vendedor.vdr_empresa = :empresa)'
      'and'
      '  (tb_vendedor.vdr_id in (select tb_pedido_venda.pev_vendedor'
      '                          from tb_pedido_venda'
      '                          where'
      
        '                            (tb_pedido_venda.pev_empresa = :empr' +
        'esa)'
      '                          and'
      '                            (tb_pedido_venda.pev_status = '#39'F'#39')'
      '                          and'
      
        '                            (extract(month from tb_pedido_venda.' +
        'pev_dt_faturamento) between (extract(month from (dateadd(-4 mont' +
        'h to cast(:dt_base as Date))))) and extract(month from cast(:dt_' +
        'base as Date)))'
      ''
      '                        )'
      ')'
      'order by tb_vendedor.vdr_fantasia_apelido')
    Left = 69
    Top = 386
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_BASE'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryCOMPARATIVO_MENSALVDR_ID: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'VDR_ID'
      Origin = 'VDR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryCOMPARATIVO_MENSALVDR_FANTASIA_APELIDO: TStringField
      DisplayLabel = 'Nome Vendedor'
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryCOMPARATIVO_MENSALVALOR_MES_1: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'M'#234's 1'
      FieldName = 'VALOR_MES_1'
      Origin = 'VALOR_MES_1'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryCOMPARATIVO_MENSALVALOR_MES_2: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'M'#234's 2'
      FieldName = 'VALOR_MES_2'
      Origin = 'VALOR_MES_2'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryCOMPARATIVO_MENSALVALOR_MES_3: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'M'#234's 3'
      FieldName = 'VALOR_MES_3'
      Origin = 'VALOR_MES_3'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryCOMPARATIVO_MENSALVALOR_MES_4: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'M'#234's 4'
      FieldName = 'VALOR_MES_4'
      Origin = 'VALOR_MES_4'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryCOMPARATIVO_MENSALVALOR_MES_5: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'M'#234's 5'
      FieldName = 'VALOR_MES_5'
      Origin = 'VALOR_MES_5'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsCOMPARATIVO_MENSAL: TDataSource
    DataSet = fdqryCOMPARATIVO_MENSAL
    Left = 69
    Top = 442
  end
  object fdqryCOMPARATIVO_MENSAL_CIDADE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGerenciamento
    SQL.Strings = (
      'select distinct'
      '      tb_pedido_venda.pev_vendedor,'
      '      tb_cliente.cli_cidade,'
      '      tb_cidade.cid_nome,'
      '      (select '
      '            coalesce(sum(ped.pev_valor_total), 0)'
      '        from tb_pedido_venda ped'
      
        '          join tb_cliente cli on (ped.pev_empresa = cli.cli_empr' +
        'esa) and (ped.pev_cliente = cli.cli_id)'
      '        where'
      '           ('
      '              (ped.pev_empresa = :empresa)'
      '           and '
      '              (ped.pev_status = '#39'F'#39')'
      '           and'
      '              (ped.pev_vendedor = tb_pedido_venda.pev_vendedor)'
      '           and'
      '              (cli.cli_cidade = tb_cliente.cli_cidade)'
      '           and '
      
        '              (extract(month from ped.pev_dt_faturamento) = extr' +
        'act(month from cast(:dt_base as Date)))'
      '           )) as valor_mes_1,'
      '       (select '
      '            coalesce(sum(ped.pev_valor_total), 0)'
      '        from tb_pedido_venda ped'
      
        '          join tb_cliente cli on (ped.pev_empresa = cli.cli_empr' +
        'esa) and (ped.pev_cliente = cli.cli_id)'
      '        where'
      '           ('
      '              (ped.pev_empresa = :empresa)'
      '           and '
      '              (ped.pev_status = '#39'F'#39')'
      '           and'
      '              (ped.pev_vendedor = tb_pedido_venda.pev_vendedor)'
      '           and'
      '              (cli.cli_cidade = tb_cliente.cli_cidade)'
      '           and '
      
        '              (extract(month from ped.pev_dt_faturamento) = extr' +
        'act(month from (dateadd(-1 month to cast(:dt_base as Date)))))'
      '           )) as valor_mes_2,'
      '       (select '
      '            coalesce(sum(ped.pev_valor_total), 0)'
      '        from tb_pedido_venda ped'
      
        '          join tb_cliente cli on (ped.pev_empresa = cli.cli_empr' +
        'esa) and (ped.pev_cliente = cli.cli_id)'
      '        where'
      '           ('
      '              (ped.pev_empresa = :empresa)'
      '           and '
      '              (ped.pev_status = '#39'F'#39')'
      '           and'
      '              (ped.pev_vendedor = tb_pedido_venda.pev_vendedor)'
      '           and'
      '              (cli.cli_cidade = tb_cliente.cli_cidade)'
      '           and '
      
        '              (extract(month from ped.pev_dt_faturamento) = extr' +
        'act(month from (dateadd(-2 month to cast(:dt_base as Date)))))'
      '           )) as valor_mes_3,'
      '       (select '
      '            coalesce(sum(ped.pev_valor_total), 0)'
      '        from tb_pedido_venda ped'
      
        '          join tb_cliente cli on (ped.pev_empresa = cli.cli_empr' +
        'esa) and (ped.pev_cliente = cli.cli_id)'
      '        where'
      '           ('
      '              (ped.pev_empresa = :empresa)'
      '           and '
      '              (ped.pev_status = '#39'F'#39')'
      '           and'
      '              (ped.pev_vendedor = tb_pedido_venda.pev_vendedor)'
      '           and'
      '              (cli.cli_cidade = tb_cliente.cli_cidade)'
      '           and '
      
        '              (extract(month from ped.pev_dt_faturamento) = extr' +
        'act(month from (dateadd(-3 month to cast(:dt_base as Date)))))'
      '           )) as valor_mes_4,'
      '       (select '
      '            coalesce(sum(ped.pev_valor_total), 0)'
      '        from tb_pedido_venda ped'
      
        '          join tb_cliente cli on (ped.pev_empresa = cli.cli_empr' +
        'esa) and (ped.pev_cliente = cli.cli_id)'
      '        where'
      '           ('
      '              (ped.pev_empresa = :empresa)'
      '           and '
      '              (ped.pev_status = '#39'F'#39')'
      '           and'
      '              (ped.pev_vendedor = tb_pedido_venda.pev_vendedor)'
      '           and'
      '              (cli.cli_cidade = tb_cliente.cli_cidade)'
      '           and '
      
        '              (extract(month from ped.pev_dt_faturamento) = extr' +
        'act(month from (dateadd(-4 month to cast(:dt_base as Date)))))'
      '           )) as valor_mes_5'
      ''
      'from tb_pedido_venda'
      
        '  join tb_cliente on (tb_pedido_venda.pev_empresa = tb_cliente.c' +
        'li_empresa) and (tb_pedido_venda.pev_cliente = tb_cliente.cli_id' +
        ')'
      '  join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id)'
      
        '  join tb_vendedor on (tb_pedido_venda.pev_empresa = tb_vendedor' +
        '.vdr_empresa) and (tb_pedido_venda.pev_vendedor = tb_vendedor.vd' +
        'r_id)'
      'where'
      '  (tb_pedido_venda.pev_empresa = :empresa)'
      '  and'
      '  (tb_pedido_venda.pev_status = '#39'F'#39')'
      '  and'
      
        '  (extract(month from tb_pedido_venda.pev_dt_faturamento) betwee' +
        'n (extract(month from (dateadd(-4 month to cast(:dt_base as Date' +
        '))))) and extract(month from cast(:dt_base as Date)))'
      'order by tb_vendedor.vdr_fantasia_apelido, tb_cidade.cid_nome')
    Left = 237
    Top = 386
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'DT_BASE'
        DataType = ftDate
        ParamType = ptInput
        Value = 42607d
      end>
    object fdqryCOMPARATIVO_MENSAL_CIDADECLI_CIDADE: TIntegerField
      DisplayLabel = 'Cidade'
      FieldName = 'CLI_CIDADE'
      Origin = 'CLI_CIDADE'
    end
    object fdqryCOMPARATIVO_MENSAL_CIDADECID_NOME: TStringField
      DisplayLabel = 'Nome Cidade'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      Size = 80
    end
    object fdqryCOMPARATIVO_MENSAL_CIDADEPEV_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'PEV_VENDEDOR'
      Origin = 'PEV_VENDEDOR'
    end
    object fdqryCOMPARATIVO_MENSAL_CIDADEVALOR_MES_1: TBCDField
      FieldName = 'VALOR_MES_1'
      Origin = 'VALOR_MES_1'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryCOMPARATIVO_MENSAL_CIDADEVALOR_MES_2: TBCDField
      FieldName = 'VALOR_MES_2'
      Origin = 'VALOR_MES_2'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryCOMPARATIVO_MENSAL_CIDADEVALOR_MES_3: TBCDField
      FieldName = 'VALOR_MES_3'
      Origin = 'VALOR_MES_3'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryCOMPARATIVO_MENSAL_CIDADEVALOR_MES_4: TBCDField
      FieldName = 'VALOR_MES_4'
      Origin = 'VALOR_MES_4'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryCOMPARATIVO_MENSAL_CIDADEVALOR_MES_5: TBCDField
      FieldName = 'VALOR_MES_5'
      Origin = 'VALOR_MES_5'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsCOMPARATIVO_MENSAL_CIDADE: TDataSource
    AutoEdit = False
    DataSet = fdqryCOMPARATIVO_MENSAL_CIDADE
    Left = 237
    Top = 442
  end
  object frxdbdtstREL_POSITIVACAO: TfrxDBDataset
    UserName = 'frxDBPOSITIVACAO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'VDR_ID=VDR_ID'
      'VDR_FANTASIA_APELIDO=VDR_FANTASIA_APELIDO'
      'CLIENTES_ATIVOS=CLIENTES_ATIVOS'
      'CLIENTES_ATENDIDOS=CLIENTES_ATENDIDOS'
      'VALOR_VENDIDO=VALOR_VENDIDO'
      'VALOR_DEVOLVIDO=VALOR_DEVOLVIDO'
      'SALDO_FLEX=SALDO_FLEX'
      'FC_RESUMO=FC_RESUMO'
      'FC_ATENDIMENTO=FC_ATENDIMENTO'
      'FC_TOTAL=FC_TOTAL')
    DataSet = fdqryANALISE_VENDEDOR
    BCDToCurrency = False
    Left = 421
    Top = 24
  end
  object frxREL_POSITIVACAO: TfrxReport
    Version = '5.3.16'
    ParentReport = 'Repositorio\Minas Rio\Source\View\Rel\RelatorioPadraoRetrato.fr3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42016.732355763900000000
    ReportOptions.LastChange = 42627.466142013890000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      '                                             '
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;  '
      'end;'
      ''
      
        'procedure Memo23OnBeforePrint(Sender: TfrxComponent);           ' +
        '           '
      'begin'
      
        '                                                                ' +
        '                            '
      'end;    '
      ''
      ''
      'procedure Memo3OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '                                    '
      'end;'
      ''
      'procedure Memo17OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '                                                                ' +
        '   '
      'end;'
      ''
      'procedure GroupFooter1OnBeforePrint(Sender: TfrxComponent);'
      'begin                                           '
      
        '                                                                ' +
        '         '
      'end;'
      ''
      
        'procedure Footer1OnBeforePrint(Sender: TfrxComponent);          ' +
        '  '
      
        'begin                                                           ' +
        '                 '
      'end;'
      ''
      'begin                                                     '
      ''
      'end.')
    Left = 805
    Top = 24
    Datasets = <
      item
        DataSet = frxdbdtstREL_POSITIVACAO
        DataSetName = 'frxDBPOSITIVACAO'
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
        Name = 'vSituacao'
        Value = Null
      end
      item
        Name = 'vDescPeriodo'
        Value = Null
      end
      item
        Name = ' Variav'#233'is Internas'
        Value = Null
      end
      item
        Name = 'vQtdeClientesAtivo'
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
    object RelGerenciamentoPositivacao: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 18.897637800000000000
        Top = 177.637910000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstREL_POSITIVACAO
        DataSetName = 'frxDBPOSITIVACAO'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          LineSpacing = 3.000000000000000000
          ParentFont = False
        end
        object frxDBClienteCLI_ID: TfrxMemoView
          Left = 0.952380950000000000
          Top = 1.889763780000010000
          Width = 49.133850940000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO."VDR_ID"]')
          ParentFont = False
        end
        object frxDBClienteCLI_RSOCIAL_NOME: TfrxMemoView
          Left = 52.605924260000000000
          Top = 1.889763780000010000
          Width = 177.465368100000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO."VDR_FANTASIA_APELIDO"]')
          ParentFont = False
        end
        object frxDBClienteCLI_FANTASIA_APELIDO: TfrxMemoView
          Left = 233.803030950000000000
          Top = 1.889763780000010000
          Width = 71.473717140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO."CLIENTES_ATIVOS"]')
          ParentFont = False
        end
        object frxDBClienteCLI_LIMITE_CREDITO: TfrxMemoView
          Left = 431.984230950000000000
          Top = 1.889763780000010000
          Width = 82.812307140000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO."VALOR_VENDIDO"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 306.986085240000000000
          Top = 1.889763780000010000
          Width = 82.812307140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO."CLIENTES_ATENDIDOS"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 392.598640000000000000
          Top = 1.889763780000010000
          Width = 37.457947140000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2f%'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO."FC_ATENDIMENTO"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 692.079160000000000000
          Top = 2.000000000000000000
          Width = 60.135127140000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO."SALDO_FLEX"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 518.134199999999900000
          Top = 1.889763780000010000
          Width = 82.812307140000000000
          Height = 15.118110240000000000
          DataField = 'VALOR_DEVOLVIDO'
          DataSet = frxdbdtstREL_POSITIVACAO
          DataSetName = 'frxDBPOSITIVACAO'
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO."VALOR_DEVOLVIDO"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 605.063390000000000000
          Top = 1.889763780000010000
          Width = 82.812307140000000000
          Height = 15.118110240000000000
          DataField = 'FC_TOTAL'
          DataSet = frxdbdtstREL_POSITIVACAO
          DataSetName = 'frxDBPOSITIVACAO'
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBPOSITIVACAO."FC_TOTAL"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 18.897632910000000000
        Top = 302.362400000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          Top = 1.889763780000010000
          Width = 419.527830000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 680.315400000000000000
          Top = 1.889763780000010000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 219.212740000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'Footer1OnBeforePrint'
        object Memo1: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 306.986085240000000000
          Top = 3.779529999999994000
          Width = 82.812307140000000000
          Height = 15.118110240000000000
          OnBeforePrint = 'Memo17OnBeforePrint'
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '[SUM(<frxDBPOSITIVACAO."CLIENTES_ATENDIDOS">,MasterData1)]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 392.598640000000000000
          Top = 3.779529999999994000
          Width = 37.457947140000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2f%'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '[AVG(<frxDBPOSITIVACAO."FC_ATENDIMENTO">,MasterData1)]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 5.559060000000000000
          Top = 3.779530000000022000
          Width = 71.473717140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 431.984230950000000000
          Top = 3.779529999999994000
          Width = 82.812307140000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBPOSITIVACAO."VALOR_VENDIDO">,MasterData1)]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 692.079160000000000000
          Top = 3.779529999999994000
          Width = 60.135127140000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBPOSITIVACAO."SALDO_FLEX">,MasterData1)]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 233.803030950000000000
          Top = 3.779529999999994000
          Width = 71.473717140000000000
          Height = 15.118110240000000000
          OnBeforePrint = 'Memo17OnBeforePrint'
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '[SUM(<frxDBPOSITIVACAO."CLIENTES_ATIVOS">,MasterData1)]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 518.134199999999900000
          Top = 3.779529999999994000
          Width = 82.812307140000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBPOSITIVACAO."VALOR_DEVOLVIDO">,MasterData1)]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 605.063390000000000000
          Top = 3.779529999999994000
          Width = 82.812307140000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBPOSITIVACAO."FC_TOTAL">,MasterData1)]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 99.779534880000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo23: TfrxMemoView
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'An'#225'lise Vendedores - Positiva'#231#227'o')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 1.779530000000000000
          Top = 55.252010000000000000
          Width = 147.401670000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Emiss'#227'o: [Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo29: TfrxMemoView
          Left = 153.740260000000000000
          Top = 55.252053939999990000
          Width = 124.724490000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Hora: [Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo30: TfrxMemoView
          Left = -51.220470000000000000
          Top = 79.543294880000000000
          Width = 805.039890000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 0.952380950000000000
          Top = 81.252010000000000000
          Width = 49.133850940000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 52.605924260000000000
          Top = 81.118149290000000000
          Width = 177.465368100000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Nome Vendedor')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 233.803030950000000000
          Top = 81.252010000000000000
          Width = 71.473717140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Clientes Ativos')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 431.984230950000000000
          Top = 81.252010000000000000
          Width = 82.812307140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Pedido')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 306.897960000000000000
          Top = 81.397031430000000000
          Width = 82.812307139999990000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Atendidos')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 392.598640000000000000
          Top = 81.397031430000000000
          Width = 37.457947140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '(%)')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 391.850650000000000000
          Width = 359.055350000000000000
          Height = 68.031540000000010000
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
        object Memo8: TfrxMemoView
          Left = 1.779530000000000000
          Top = 33.133890000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo2: TfrxMemoView
          Left = 692.079160000000000000
          Top = 81.488250000000000000
          Width = 60.135127140000030000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Saldo Flex')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 518.134199999999900000
          Top = 81.252010000000000000
          Width = 82.812307140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Devolvido')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 605.063390000000000000
          Top = 81.252010000000000000
          Width = 82.812307140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Saldo Pedido')
          ParentFont = False
        end
      end
    end
  end
  object frxdbdtstREL_POSITIVACAO_CIDADE: TfrxDBDataset
    UserName = 'frxDBPOSITIVACAO_ATIVOS'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PEV_VENDEDOR=PEV_VENDEDOR'
      'CID_ID=CID_ID'
      'CID_NOME=CID_NOME'
      'CLIENTES_ATENDIDOS=CLIENTES_ATENDIDOS'
      'CLIENTES_ATIVOS=CLIENTES_ATIVOS'
      'VALOR_TOTAL=VALOR_TOTAL'
      'FC_RESUMO=FC_RESUMO'
      'FC_ATENDIMENTO=FC_ATENDIMENTO')
    DataSet = fdqryANALISE_VENDEDOR_CIDADE
    BCDToCurrency = False
    Left = 597
    Top = 24
  end
  object frxdbdtstREL_COMPARATIVO_MENSAL: TfrxDBDataset
    UserName = 'frxDBCOMPARATIVO_MENSAL'
    CloseDataSource = False
    DataSet = fdqryCOMPARATIVO_MENSAL
    BCDToCurrency = False
    Left = 995
    Top = 24
  end
  object frxREL_COMPRATIVO_MENSAL: TfrxReport
    Version = '5.3.16'
    ParentReport = 'Repositorio\Minas Rio\Source\View\Rel\RelatorioPadraoRetrato.fr3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42016.732355763900000000
    ReportOptions.LastChange = 42618.456121886570000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      '                                             '
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;  '
      'end;'
      ''
      
        'procedure Memo23OnBeforePrint(Sender: TfrxComponent);           ' +
        '           '
      'begin'
      
        '                                                                ' +
        '                            '
      'end;    '
      ''
      ''
      'procedure Memo3OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '                                    '
      'end;'
      ''
      'procedure Memo17OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '                                                                ' +
        '   '
      'end;'
      ''
      'procedure GroupFooter1OnBeforePrint(Sender: TfrxComponent);'
      'begin                                           '
      
        '                                                                ' +
        '         '
      'end;'
      ''
      
        'procedure Footer1OnBeforePrint(Sender: TfrxComponent);          ' +
        '  '
      
        'begin                                                           ' +
        '                 '
      'end;'
      ''
      'procedure PageHeader1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  mmoMes1.Text := <frxDBCOMPARATIVO_MENSAL."VALOR_MES_1">       ' +
        '                         '
      'end;'
      ''
      'begin                                                     '
      ''
      'end.')
    Left = 1175
    Top = 24
    Datasets = <
      item
        DataSet = frxdbdtstREL_COMPARATIVO_MENSAL
        DataSetName = 'frxDBCOMPARATIVO_MENSAL'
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
        Name = 'vSituacao'
        Value = Null
      end
      item
        Name = 'vDescPeriodo'
        Value = Null
      end
      item
        Name = 'vMes1'
        Value = ''
      end
      item
        Name = 'vMes2'
        Value = ''
      end
      item
        Name = 'vMes3'
        Value = ''
      end
      item
        Name = 'vMes4'
        Value = ''
      end
      item
        Name = 'vMes5'
        Value = ''
      end
      item
        Name = ' Variav'#233'is Internas'
        Value = Null
      end
      item
        Name = 'vQtdeClientesAtivo'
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
    object RelGerenciamentoPositivacao: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 18.897637800000000000
        Top = 177.637910000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstREL_COMPARATIVO_MENSAL
        DataSetName = 'frxDBCOMPARATIVO_MENSAL'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          DataSet = frxdbdtstREL_COMPARATIVO_MENSAL
          DataSetName = 'frxDBCOMPARATIVO_MENSAL'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          LineSpacing = 3.000000000000000000
          ParentFont = False
        end
        object frxDBClienteCLI_ID: TfrxMemoView
          Left = 0.952380950000000000
          Top = 1.889763780000010000
          Width = 49.133850940000000000
          Height = 15.118110240000000000
          DataField = 'VDR_ID'
          DataSet = frxdbdtstREL_COMPARATIVO_MENSAL
          DataSetName = 'frxDBCOMPARATIVO_MENSAL'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBCOMPARATIVO_MENSAL."VDR_ID"]')
          ParentFont = False
        end
        object frxDBClienteCLI_RSOCIAL_NOME: TfrxMemoView
          Left = 52.605924260000000000
          Top = 1.889763780000010000
          Width = 200.142548100000000000
          Height = 15.118110240000000000
          DataField = 'VDR_FANTASIA_APELIDO'
          DataSet = frxdbdtstREL_COMPARATIVO_MENSAL
          DataSetName = 'frxDBCOMPARATIVO_MENSAL'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBCOMPARATIVO_MENSAL."VDR_FANTASIA_APELIDO"]')
          ParentFont = False
        end
        object frxDBClienteCLI_FANTASIA_APELIDO: TfrxMemoView
          Left = 256.803030950000000000
          Top = 1.889763780000010000
          Width = 97.930427140000000000
          Height = 15.118110240000000000
          DataField = 'VALOR_MES_5'
          DataSet = frxdbdtstREL_COMPARATIVO_MENSAL
          DataSetName = 'frxDBCOMPARATIVO_MENSAL'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBCOMPARATIVO_MENSAL."VALOR_MES_5"]')
          ParentFont = False
        end
        object frxDBClienteCLI_LIMITE_CREDITO: TfrxMemoView
          Left = 556.018012740000000000
          Top = 1.889763780000010000
          Width = 97.930427140000000000
          Height = 15.118110240000000000
          DataField = 'VALOR_MES_2'
          DataSet = frxdbdtstREL_COMPARATIVO_MENSAL
          DataSetName = 'frxDBCOMPARATIVO_MENSAL'
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBCOMPARATIVO_MENSAL."VALOR_MES_2"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 356.541358210000000000
          Top = 1.889763780000010000
          Width = 97.930427140000000000
          Height = 15.118110240000000000
          DataField = 'VALOR_MES_4'
          DataSet = frxdbdtstREL_COMPARATIVO_MENSAL
          DataSetName = 'frxDBCOMPARATIVO_MENSAL'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBCOMPARATIVO_MENSAL."VALOR_MES_4"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 456.279685470000000000
          Top = 1.889763780000010000
          Width = 97.930427140000000000
          Height = 15.118110240000000000
          DataField = 'VALOR_MES_3'
          DataSet = frxdbdtstREL_COMPARATIVO_MENSAL
          DataSetName = 'frxDBCOMPARATIVO_MENSAL'
          DisplayFormat.FormatStr = '%2.2f%'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBCOMPARATIVO_MENSAL."VALOR_MES_3"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 655.756340000000000000
          Top = 2.000000000000000000
          Width = 97.930427140000000000
          Height = 15.118110240000000000
          DataField = 'VALOR_MES_1'
          DataSet = frxdbdtstREL_COMPARATIVO_MENSAL
          DataSetName = 'frxDBCOMPARATIVO_MENSAL'
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBCOMPARATIVO_MENSAL."VALOR_MES_1"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 18.897632910000000000
        Top = 302.362400000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          Top = 1.889763780000010000
          Width = 419.527830000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 680.315400000000000000
          Top = 1.889763780000010000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 219.212740000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'Footer1OnBeforePrint'
        object Memo1: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 356.541358210000000000
          Top = 3.779534880000000000
          Width = 97.930427140000000000
          Height = 15.118110240000000000
          OnBeforePrint = 'Memo17OnBeforePrint'
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBCOMPARATIVO_MENSAL."VALOR_MES_4">,MasterData1)]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 456.279685470000000000
          Top = 3.779534880000000000
          Width = 97.930427140000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBCOMPARATIVO_MENSAL."VALOR_MES_3">,MasterData1)]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 111.346526670000000000
          Top = 3.779534880000000000
          Width = 71.473717140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 556.018012740000000000
          Top = 3.779534880000000000
          Width = 97.930427140000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBCOMPARATIVO_MENSAL."VALOR_MES_2">,MasterData1)]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 655.756340000000000000
          Top = 3.779534880000000000
          Width = 97.930427140000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBCOMPARATIVO_MENSAL."VALOR_MES_1">,MasterData1)]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 256.803030950000000000
          Top = 3.779534880000000000
          Width = 97.930427140000000000
          Height = 15.118110240000000000
          OnBeforePrint = 'Memo17OnBeforePrint'
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBCOMPARATIVO_MENSAL."VALOR_MES_5">,MasterData1)]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 99.779534880000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'PageHeader1OnBeforePrint'
        object Memo23: TfrxMemoView
          Width = 419.527830000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'An'#225'lise Vendedores - Comparativo Mensal')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 1.779530000000000000
          Top = 55.252010000000000000
          Width = 147.401670000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Emiss'#227'o: [Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo29: TfrxMemoView
          Left = 153.740260000000000000
          Top = 55.252053939999990000
          Width = 124.724490000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Hora: [Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo30: TfrxMemoView
          Top = 79.543294880000000000
          Width = 759.685530000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 0.952380950000000000
          Top = 81.252010000000000000
          Width = 49.133850940000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 52.605924260000000000
          Top = 81.118149290000000000
          Width = 200.142548100000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Nome Vendedor')
          ParentFont = False
        end
        object mmoMes5: TfrxMemoView
          Left = 256.803030950000000000
          Top = 81.488250000000000000
          Width = 97.930427140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[vMes5]')
          ParentFont = False
        end
        object mmoMes2: TfrxMemoView
          Left = 556.018012740000000000
          Top = 81.488250000000000000
          Width = 97.930427140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[vMes2]')
          ParentFont = False
        end
        object mmoMes4: TfrxMemoView
          Left = 356.541358210000000000
          Top = 81.488250000000000000
          Width = 97.930427140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[vMes4]')
          ParentFont = False
        end
        object mmoMes3: TfrxMemoView
          Left = 456.279685470000000000
          Top = 81.488250000000000000
          Width = 97.930427140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[vMes3]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 427.850650000000000000
          Width = 321.260049999999700000
          Height = 68.031540000000010000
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
        object Memo8: TfrxMemoView
          Left = 1.779530000000000000
          Top = 33.133890000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object mmoMes1: TfrxMemoView
          Left = 655.756340000000000000
          Top = 81.488250000000000000
          Width = 97.930427140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[vMes1]')
          ParentFont = False
        end
      end
    end
  end
  object frxdbREL_CONTA_BANCARIA: TfrxDBDataset
    UserName = 'frxDBREL_CONTA_BANCARIA'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CBC_EMPRESA=CBC_EMPRESA'
      'CBC_STATUS=CBC_STATUS'
      'CBC_DT_ABERTURA=CBC_DT_ABERTURA'
      'CBC_BANCO_AGENCIA=CBC_BANCO_AGENCIA'
      'CBC_NUMERO_CONTA=CBC_NUMERO_CONTA'
      'CBC_BANCO=CBC_BANCO'
      'BCO_NOME_BANCO=BCO_NOME_BANCO'
      'CBC_TITULAR=CBC_TITULAR'
      'CBC_LIMITE=CBC_LIMITE'
      'CBC_DT_LANCAMENTO=CBC_DT_LANCAMENTO'
      'VALOR_SALDO=VALOR_SALDO'
      'CBC_FILTRO=CBC_FILTRO')
    DataSet = fdqryLISTA_CONTA_BANCARIA
    BCDToCurrency = False
    Left = 805
    Top = 285
  end
  object frxdbREL_CONTA_BANCARIA_MOV: TfrxDBDataset
    UserName = 'frxDBREL_CONTA_BANCARIA_MOV'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CBCM_EMPRESA=CBCM_EMPRESA'
      'CBCM_ID=CBCM_ID'
      'CBCM_BANCO=CBCM_BANCO'
      'CBCM_BANCO_AGENCIA=CBCM_BANCO_AGENCIA'
      'CBCM_NUMERO_CONTA=CBCM_NUMERO_CONTA'
      'CBCM_DEBITO_CREDITO=CBCM_DEBITO_CREDITO'
      'CBCM_DT_EMISSAO=CBCM_DT_EMISSAO'
      'CBCM_DT_LANCAMENTO=CBCM_DT_LANCAMENTO'
      'CBCM_VALOR=CBCM_VALOR'
      'CBCM_COMPENSADO=CBCM_COMPENSADO'
      'CBCM_DT_COMPENSADO=CBCM_DT_COMPENSADO'
      'CBCM_DT_AGENDADO=CBCM_DT_AGENDADO'
      'CBCM_USUARIO=CBCM_USUARIO'
      'CBCM_HISTORICO=CBCM_HISTORICO'
      'CBCM_OBSERVACAO=CBCM_OBSERVACAO'
      'CBCM_ORIGEM=CBCM_ORIGEM'
      'CBCM_ID_ORIGEM=CBCM_ID_ORIGEM'
      'USU_NOME=USU_NOME'
      'CBCM_STATUS=CBCM_STATUS'
      'FC_VALOR=FC_VALOR'
      'CBCM_FILTRO=CBCM_FILTRO'
      'CBCM_STATUS_DESCRICAO=CBCM_STATUS_DESCRICAO'
      'CBCM_TIPO_DESCRICAO=CBCM_TIPO_DESCRICAO'
      'REC_CLIENTE=REC_CLIENTE'
      'REC_RSOCIAL_NOME=REC_RSOCIAL_NOME'
      'PAG_FORNECEDOR=PAG_FORNECEDOR'
      'PAG_RSOCIAL_NOME=PAG_RSOCIAL_NOME'
      'PLC_DESCRICAO=PLC_DESCRICAO')
    DataSet = fdqryLISTA_CONTA_BANCARIA_MOV
    BCDToCurrency = False
    Left = 805
    Top = 333
  end
  object frxdbREL_CAIXA: TfrxDBDataset
    UserName = 'frxDBREL_CAIXA'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CAX_EMPRESA=CAX_EMPRESA'
      'CAX_ID=CAX_ID'
      'CAX_DESCRICAO=CAX_DESCRICAO'
      'CAX_STATUS=CAX_STATUS'
      'CAX_TIPO=CAX_TIPO'
      'CAX_USUARIO=CAX_USUARIO'
      'USU_NOME=USU_NOME'
      'VALOR_SALDO=VALOR_SALDO')
    DataSet = fdqryLISTA_CAIXA
    BCDToCurrency = False
    Left = 995
    Top = 285
  end
  object frxdbREL_CAIXA_MOV: TfrxDBDataset
    UserName = 'frxDBREL_CAIXA_MOV'
    CloseDataSource = False
    FieldAliases.Strings = (
      'MOV_EMPRESA=MOV_EMPRESA'
      'MOV_ID=MOV_ID'
      'MOV_CAIXA=MOV_CAIXA'
      'MOV_DEBITO_CREDITO=MOV_DEBITO_CREDITO'
      'MOV_DT_EMISSAO=MOV_DT_EMISSAO'
      'MOV_VALOR=MOV_VALOR'
      'MOV_COMPENSADO=MOV_COMPENSADO'
      'MOV_DT_COMPENSADO=MOV_DT_COMPENSADO'
      'MOV_DT_AGENDADO=MOV_DT_AGENDADO'
      'MOV_USUARIO=MOV_USUARIO'
      'MOV_DT_LANCAMENTO=MOV_DT_LANCAMENTO'
      'MOV_HISTORICO=MOV_HISTORICO'
      'MOV_OBSERVACAO=MOV_OBSERVACAO'
      'MOV_STATUS=MOV_STATUS'
      'MOV_PLANO_CONTA=MOV_PLANO_CONTA'
      'PLC_CODIGO=PLC_CODIGO'
      'PLC_DESCRICAO=PLC_DESCRICAO'
      'CAX_DESCRICAO=CAX_DESCRICAO'
      'USU_NOME=USU_NOME'
      'MOV_ESPECIE_MOEDA=MOV_ESPECIE_MOEDA'
      'MOV_ORIGEM=MOV_ORIGEM'
      'MOV_ID_ORIGEM=MOV_ID_ORIGEM'
      'MOV_FECHAMENTO=MOV_FECHAMENTO'
      'MOV_STATUS_DESCRICAO=MOV_STATUS_DESCRICAO'
      'MOV_TIPO_DESCRICAO=MOV_TIPO_DESCRICAO'
      'REC_CLIENTE=REC_CLIENTE'
      'REC_RSOCIAL_NOME=REC_RSOCIAL_NOME'
      'PAG_FORNECEDOR=PAG_FORNECEDOR'
      'PAG_RSOCIAL_NOME=PAG_RSOCIAL_NOME')
    DataSet = fdqryLISTA_MOVIMENTO_CAIXA
    BCDToCurrency = False
    Left = 995
    Top = 333
  end
  object frxREL_CONTA_BANCARIA: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43301.686187442130000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      ''
      'procedure DetailData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '    mmoLinha.Color := $00EBEBEB'
      '  else'
      '    mmoLinha.Color := clWhite;'
      ''
      '  if (<frxDBREL_CONTA_BANCARIA_MOV."REC_CLIENTE"> > 0) then'
      
        '    mmDestinatario.Text := <frxDBREL_CONTA_BANCARIA_MOV."REC_RSO' +
        'CIAL_NOME">                                                     ' +
        '                                  '
      '  else'
      '  if (<frxDBREL_CONTA_BANCARIA_MOV."PAG_FORNECEDOR"> > 0) then'
      
        '    mmDestinatario.Text := <frxDBREL_CONTA_BANCARIA_MOV."PAG_RSO' +
        'CIAL_NOME">                                                     ' +
        '                               '
      '  else              '
      
        '    mmDestinatario.Text := <frxDBREL_CONTA_BANCARIA_MOV."CBCM_HI' +
        'STORICO">;'
      'end;        '
      '      '
      
        'procedure RelGerenciamentoContaBancariaOnBeforePrint(Sender: Tfr' +
        'xComponent);'
      'begin'
      
        '  mmConta.Text := '#39'Ag'#234'ncia: '#39' + <frxDBREL_CONTA_BANCARIA."CBC_BA' +
        'NCO_AGENCIA"> +'
      
        '                  '#39' / N'#250'mero Conta: '#39' + <frxDBREL_CONTA_BANCARIA' +
        '."CBC_NUMERO_CONTA"> +'
      
        '                  '#39' / Banco: '#39' + <frxDBREL_CONTA_BANCARIA."BCO_N' +
        'OME_BANCO">;  '
      'end;'
      ''
      'procedure mmSaldoOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  mmConta.Text := '#39'Ag'#234'ncia: '#39' + <frxDBREL_CONTA_BANCARIA."CBC_BA' +
        'NCO_AGENCIA"> +'
      
        '                  '#39' / N'#250'mero Conta: '#39' + <frxDBREL_CONTA_BANCARIA' +
        '."CBC_NUMERO_CONTA"> +'
      
        '                  '#39' / Banco: '#39' + <frxDBREL_CONTA_BANCARIA."BCO_N' +
        'OME_BANCO"> +'
      '                  '#39' / Saldo: '#39' + mmSaldo.Text;'
      'end;'
      ''
      'begin'
      '  '
      'end.')
    Left = 805
    Top = 386
    Datasets = <
      item
        DataSet = frxdbREL_CONTA_BANCARIA
        DataSetName = 'frxDBREL_CONTA_BANCARIA'
      end
      item
        DataSet = frxdbREL_CONTA_BANCARIA_MOV
        DataSetName = 'frxDBREL_CONTA_BANCARIA_MOV'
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
        Name = 'vQualData'
        Value = Null
      end
      item
        Name = 'vQualTitulo'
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
    object RelGerenciamentoContaBancaria: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      OnBeforePrint = 'RelGerenciamentoContaBancariaOnBeforePrint'
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 17.763779530000000000
        Top = 381.732530000000000000
        Width = 1084.725110000000000000
        object Memo4: TfrxMemoView
          Top = 1.000000000000000000
          Width = 994.016390000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 1009.134510000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 52.897650000000000000
        Top = 177.637910000000000000
        Width = 1084.725110000000000000
        DataSet = frxdbREL_CONTA_BANCARIA
        DataSetName = 'frxDBREL_CONTA_BANCARIA'
        RowCount = 0
        object Memo24: TfrxMemoView
          Align = baClient
          Width = 1084.725110000000000000
          Height = 52.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object mmConta: TfrxMemoView
          Width = 1084.725110000000000000
          Height = 29.440940000000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
        object Memo2: TfrxMemoView
          Left = 1.559060000000000000
          Top = 33.243969999999990000
          Width = 90.708676060000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Status')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 166.299320000000000000
          Top = 33.243969999999990000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Tipo')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 588.669450000000000000
          Top = 33.243969999999990000
          Width = 282.708658980000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Hist'#243'rico')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 463.669450000000000000
          Top = 33.243969999999990000
          Width = 122.834645670000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Movimento')
          ParentFont = False
        end
        object mmTitulo: TfrxMemoView
          Left = 94.811070000000000000
          Top = 33.243969999999990000
          Width = 68.031496060000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Left = 230.000000000000000000
          Top = 33.487940000000010000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Dt. Emiss'#227'o')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 308.000000000000000000
          Top = 33.487940000000010000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Dt. Baixado')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 386.000000000000000000
          Top = 33.487940000000010000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Dt. Agendado')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 873.000000000000000000
          Top = 33.243969999999990000
          Width = 209.763835670000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Plano de Contas')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 75.590551181102400000
        Top = 18.897650000000000000
        Width = 1084.725110000000000000
        object Memo3: TfrxMemoView
          Align = baClient
          Width = 1084.725110000000000000
          Height = 75.590551181102400000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 1.559060000000000000
          Top = 3.779530000000001000
          Width = 680.315400000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Listagem de Movimento Banc'#225'rio')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 1.559060000000000000
          Top = 36.015770000000010000
          Width = 680.315400000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          Left = 1.559060000000000000
          Top = 59.031540000000010000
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
          Top = 59.031583940000000000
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
          Top = 59.031583940000000000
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
          Left = 723.653977800000000000
          Top = 6.779530000000001000
          Width = 359.055118110000000000
          Height = 64.251997800000000000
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
          Top = 59.031540000000010000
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
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Top = 154.960730000000000000
        Width = 1084.725110000000000000
        Condition = '<frxDBREL_CONTA_BANCARIA."CBC_FILTRO">'
        StartNewPage = True
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 302.362400000000000000
        Width = 1084.725110000000000000
        object mmQtdeReg: TfrxMemoView
          Left = 1.559060000000000000
          Top = 1.779530000000022000
          Width = 136.063080000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Total Reg.: [<Line>]')
          ParentFont = False
        end
        object mmSaldo: TfrxMemoView
          Left = 465.669450000000000000
          Top = 1.779530000000022000
          Width = 122.834645670000000000
          Height = 15.118110240000000000
          OnBeforePrint = 'mmSaldoOnBeforePrint'
          DataSet = frxdbREL_CONTA_BANCARIA_MOV
          DataSetName = 'frxDBREL_CONTA_BANCARIA_MOV'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBREL_CONTA_BANCARIA_MOV."CBCM_VALOR">,DetailData1)]')
          ParentFont = False
        end
      end
      object DetailData1: TfrxDetailData
        FillType = ftBrush
        Height = 24.677180000000000000
        Top = 253.228510000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'DetailData1OnBeforePrint'
        DataSet = frxdbREL_CONTA_BANCARIA_MOV
        DataSetName = 'frxDBREL_CONTA_BANCARIA_MOV'
        Filter = 
          '<frxDBREL_CONTA_BANCARIA."CBC_FILTRO"> = <frxDBREL_CONTA_BANCARI' +
          'A_MOV."CBCM_FILTRO">'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 1084.725110000000000000
          Height = 24.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object mmEmissao: TfrxMemoView
          Left = 2.559060000000000000
          Top = 4.299009999999981000
          Width = 90.708676060000000000
          Height = 15.118110240000000000
          DataField = 'CBCM_STATUS_DESCRICAO'
          DataSet = frxdbREL_CONTA_BANCARIA_MOV
          DataSetName = 'frxDBREL_CONTA_BANCARIA_MOV'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBREL_CONTA_BANCARIA_MOV."CBCM_STATUS_DESCRICAO"]')
          ParentFont = False
        end
        object mmNumero: TfrxMemoView
          Left = 167.299320000000000000
          Top = 4.299009999999981000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          DataField = 'CBCM_TIPO_DESCRICAO'
          DataSet = frxdbREL_CONTA_BANCARIA_MOV
          DataSetName = 'frxDBREL_CONTA_BANCARIA_MOV'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_CONTA_BANCARIA_MOV."CBCM_TIPO_DESCRICAO"]')
          ParentFont = False
        end
        object mmDestinatario: TfrxMemoView
          Left = 588.669450000000000000
          Top = 4.299009999999981000
          Width = 282.708658980000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_CONTA_BANCARIA_MOV
          DataSetName = 'frxDBREL_CONTA_BANCARIA_MOV'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          ParentFont = False
        end
        object mmValor: TfrxMemoView
          Left = 464.669450000000000000
          Top = 4.299009999999981000
          Width = 122.834645670000000000
          Height = 15.118110240000000000
          DataField = 'CBCM_VALOR'
          DataSet = frxdbREL_CONTA_BANCARIA_MOV
          DataSetName = 'frxDBREL_CONTA_BANCARIA_MOV'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_CONTA_BANCARIA_MOV."CBCM_VALOR"]')
          ParentFont = False
        end
        object mmData: TfrxMemoView
          Left = 95.811070000000000000
          Top = 4.299009999999981000
          Width = 68.031496060000000000
          Height = 15.118110240000000000
          DataField = 'CBCM_ID'
          DataSet = frxdbREL_CONTA_BANCARIA_MOV
          DataSetName = 'frxDBREL_CONTA_BANCARIA_MOV'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBREL_CONTA_BANCARIA_MOV."CBCM_ID"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 231.000000000000000000
          Top = 4.299009999999981000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataField = 'CBCM_DT_EMISSAO'
          DataSet = frxdbREL_CONTA_BANCARIA_MOV
          DataSetName = 'frxDBREL_CONTA_BANCARIA_MOV'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_CONTA_BANCARIA_MOV."CBCM_DT_EMISSAO"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 309.000000000000000000
          Top = 4.299009999999981000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataField = 'CBCM_DT_COMPENSADO'
          DataSet = frxdbREL_CONTA_BANCARIA_MOV
          DataSetName = 'frxDBREL_CONTA_BANCARIA_MOV'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_CONTA_BANCARIA_MOV."CBCM_DT_COMPENSADO"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 387.000000000000000000
          Top = 4.299009999999981000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataField = 'CBCM_DT_AGENDADO'
          DataSet = frxdbREL_CONTA_BANCARIA_MOV
          DataSetName = 'frxDBREL_CONTA_BANCARIA_MOV'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_CONTA_BANCARIA_MOV."CBCM_DT_AGENDADO"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 873.000000000000000000
          Top = 4.771490000000000000
          Width = 209.763835670000000000
          Height = 15.118110240000000000
          DataField = 'PLC_DESCRICAO'
          DataSet = frxdbREL_CONTA_BANCARIA_MOV
          DataSetName = 'frxDBREL_CONTA_BANCARIA_MOV'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBREL_CONTA_BANCARIA_MOV."PLC_DESCRICAO"]')
          ParentFont = False
        end
      end
    end
  end
  object frxREL_CAIXA: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43301.686038912030000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      ''
      'procedure DetailData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '    mmoLinha.Color := $00EBEBEB'
      '  else'
      '    mmoLinha.Color := clWhite;'
      ''
      '  if (<frxDBREL_CAIXA_MOV."REC_CLIENTE"> > 0) then'
      
        '    mmDestinatario.Text := <frxDBREL_CAIXA_MOV."REC_RSOCIAL_NOME' +
        '">                                                              ' +
        '            '
      '  else'
      '  if (<frxDBREL_CAIXA_MOV."PAG_FORNECEDOR"> > 0) then'
      
        '    mmDestinatario.Text := <frxDBREL_CAIXA_MOV."PAG_RSOCIAL_NOME' +
        '">                                                              ' +
        '                         '
      '  else'
      
        '    mmDestinatario.Text := <frxDBREL_CAIXA_MOV."MOV_HISTORICO">;' +
        '                   '
      'end;'
      ''
      'begin'
      '  '
      'end.')
    Left = 995
    Top = 386
    Datasets = <
      item
        DataSet = frxdbREL_CAIXA
        DataSetName = 'frxDBREL_CAIXA'
      end
      item
        DataSet = frxdbREL_CAIXA_MOV
        DataSetName = 'frxDBREL_CAIXA_MOV'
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
        Name = 'vQualData'
        Value = Null
      end
      item
        Name = 'vQualTitulo'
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
    object RelGerenciamentoCaixa: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 17.763779530000000000
        Top = 381.732530000000000000
        Width = 1084.725110000000000000
        object Memo4: TfrxMemoView
          Top = 1.000000000000000000
          Width = 994.016390000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 1009.134510000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 52.897650000000000000
        Top = 177.637910000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbREL_CAIXA
        DataSetName = 'frxDBREL_CAIXA'
        RowCount = 0
        object Memo24: TfrxMemoView
          Align = baClient
          Width = 1084.725110000000000000
          Height = 52.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object frxDBDatasetREL_NOTA_FISCALNF_TIPO_NOTA: TfrxMemoView
          Width = 1084.725110000000000000
          Height = 29.440940000000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Memo.UTF8W = (
            'Caixa: [frxDBREL_CAIXA."CAX_DESCRICAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo2: TfrxMemoView
          Left = 1.559060000000000000
          Top = 33.243969999999990000
          Width = 90.708676060000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Status')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 166.299320000000000000
          Top = 33.243969999999990000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Tipo')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 524.669450000000000000
          Top = 33.243969999999990000
          Width = 326.614348980000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Hist'#243'rico')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 399.669450000000000000
          Top = 33.243969999999990000
          Width = 122.834645670000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Movimento')
          ParentFont = False
        end
        object mmTitulo: TfrxMemoView
          Left = 94.811070000000000000
          Top = 33.243969999999990000
          Width = 68.031496060000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 229.000000000000000000
          Top = 33.487940000000010000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Dt. Compensado')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 322.000000000000000000
          Top = 33.487940000000010000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Dt. Agendado')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 853.000000000000000000
          Top = 33.243969999999990000
          Width = 229.795275590000000000
          Height = 15.118110240000000000
          DataSetName = 'frxDBDatasetREL_NOTA_FISCAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Plano de Contas')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 75.590551181102400000
        Top = 18.897650000000000000
        Width = 1084.725110000000000000
        object Memo3: TfrxMemoView
          Align = baClient
          Width = 1084.725110000000000000
          Height = 75.590551181102400000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 1.559060000000000000
          Top = 3.779530000000001000
          Width = 680.315400000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Listagem Movimento de Caixa')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 1.559060000000000000
          Top = 36.015770000000010000
          Width = 680.315400000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          Left = 1.559060000000000000
          Top = 59.031540000000010000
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
          Top = 59.031583940000000000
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
          Top = 59.031583940000000000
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
          Left = 723.653977800000000000
          Top = 6.779530000000001000
          Width = 359.055118110000000000
          Height = 64.251997800000000000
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
          Top = 59.031540000000010000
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
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Top = 154.960730000000000000
        Width = 1084.725110000000000000
        Condition = '<frxDBREL_CAIXA."CAX_ID">'
        StartNewPage = True
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 302.362400000000000000
        Width = 1084.725110000000000000
        object mmQtdeReg: TfrxMemoView
          Left = 1.559060000000000000
          Top = 1.779530000000022000
          Width = 136.063080000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Total Reg.: [<Line>]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Left = 400.669450000000000000
          Top = 1.779530000000022000
          Width = 122.834645670000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_CAIXA_MOV
          DataSetName = 'frxDBREL_CAIXA_MOV'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBREL_CAIXA_MOV."MOV_VALOR">,DetailData1)]')
          ParentFont = False
        end
      end
      object DetailData1: TfrxDetailData
        FillType = ftBrush
        Height = 24.677180000000000000
        Top = 253.228510000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'DetailData1OnBeforePrint'
        DataSet = frxdbREL_CAIXA_MOV
        DataSetName = 'frxDBREL_CAIXA_MOV'
        Filter = '<frxDBREL_CAIXA."CAX_ID"> = <frxDBREL_CAIXA_MOV."MOV_CAIXA">'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 1084.725110000000000000
          Height = 24.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object mmEmissao: TfrxMemoView
          Left = 2.559060000000000000
          Top = 4.299009999999981000
          Width = 90.708676060000000000
          Height = 15.118110240000000000
          DataField = 'MOV_STATUS_DESCRICAO'
          DataSet = frxdbREL_CAIXA_MOV
          DataSetName = 'frxDBREL_CAIXA_MOV'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBREL_CAIXA_MOV."MOV_STATUS_DESCRICAO"]')
          ParentFont = False
        end
        object mmNumero: TfrxMemoView
          Left = 167.299320000000000000
          Top = 4.299009999999981000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          DataField = 'MOV_TIPO_DESCRICAO'
          DataSet = frxdbREL_CAIXA_MOV
          DataSetName = 'frxDBREL_CAIXA_MOV'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_CAIXA_MOV."MOV_TIPO_DESCRICAO"]')
          ParentFont = False
        end
        object mmDestinatario: TfrxMemoView
          Left = 524.669450000000000000
          Top = 4.299009999999981000
          Width = 326.614348980000000000
          Height = 15.118110240000000000
          DataSet = frxdbREL_CAIXA_MOV
          DataSetName = 'frxDBREL_CAIXA_MOV'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          ParentFont = False
        end
        object mmValor: TfrxMemoView
          Left = 400.669450000000000000
          Top = 4.299009999999981000
          Width = 122.834645670000000000
          Height = 15.118110240000000000
          DataField = 'MOV_VALOR'
          DataSet = frxdbREL_CAIXA_MOV
          DataSetName = 'frxDBREL_CAIXA_MOV'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_CAIXA_MOV."MOV_VALOR"]')
          ParentFont = False
        end
        object mmData: TfrxMemoView
          Left = 95.811070000000000000
          Top = 4.299009999999981000
          Width = 68.031496060000000000
          Height = 15.118110240000000000
          DataField = 'MOV_ID'
          DataSet = frxdbREL_CAIXA_MOV
          DataSetName = 'frxDBREL_CAIXA_MOV'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBREL_CAIXA_MOV."MOV_ID"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 230.000000000000000000
          Top = 4.299009999999981000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          DataField = 'MOV_DT_COMPENSADO'
          DataSet = frxdbREL_CAIXA_MOV
          DataSetName = 'frxDBREL_CAIXA_MOV'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_CAIXA_MOV."MOV_DT_COMPENSADO"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 322.000000000000000000
          Top = 4.299009999999981000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataField = 'MOV_DT_AGENDADO'
          DataSet = frxdbREL_CAIXA_MOV
          DataSetName = 'frxDBREL_CAIXA_MOV'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_CAIXA_MOV."MOV_DT_AGENDADO"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 853.000000000000000000
          Top = 4.299009999999981000
          Width = 229.795275590000000000
          Height = 15.118110240000000000
          DataField = 'PLC_DESCRICAO'
          DataSet = frxdbREL_CAIXA_MOV
          DataSetName = 'frxDBREL_CAIXA_MOV'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBREL_CAIXA_MOV."PLC_DESCRICAO"]')
          ParentFont = False
        end
      end
    end
  end
end
